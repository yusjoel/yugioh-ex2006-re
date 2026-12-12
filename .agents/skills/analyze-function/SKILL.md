---
name: analyze-function
description: Use this skill when the user asks to analyze a specific function in the GBA ROM disassembly, e.g. "分析FUN_080d6290", "分析 0x080d6290", "analyze FUN_xxxxxxxx", "深入分析 FUN_xxxxxxxx". Performs static analysis on the function in asm/all.s, proposes a name + plate comment + parameter signature + line-level annotations + related data labels, then walks the full Ghidra write-back pipeline (rename, label, refs, comments, asm regen, byte-identical verify, CSV sync). Skip for casual mentions or when only naming needed without deep analysis.
---
<!-- 由 tools/agent-sync/sync_codex.py 从 .claude/skills/analyze-function/SKILL.md 生成，请改源文件后重新同步 -->

# 分析单函数 + 写入 Ghidra 标准流程

把对一个 `FUN_xxxxxxxx` 的深入分析沉淀到 Ghidra 工程，并保持 ROM byte-identical。完整覆盖 `doc/dev/methodology/build-pipeline.md` §三。

## 触发示例

- `分析FUN_080d6290`
- `分析 0x080dd53c`
- `analyze FUN_080f4e18`
- `深入分析 FUN_xxxxxxxx`

## 启动检查（每次必做）

1. 解析参数：从用户输入提取 `FUN_xxxxxxxx` 或 `0xXXXXXXXX` 形式的 8 位 hex 地址（小写）。
2. 验证地址在 ROM 主代码段：`0x080000c0 ≤ addr ≤ 0x084c7637`。否则停下问用户。
3. 在 `asm/all.s` 内 grep `^FUN_<addr>:` 或 `^<funcname>:` 确认存在。

---

## 阶段 A：分析（不写任何东西）

### A1. 读函数体

```bash
LINE=$(grep -n "^FUN_<addr>:\|^<known_name>:" asm/all.s | head -1 | cut -d: -f1)
sed -n "$((LINE-3)),$((LINE+80))p" asm/all.s
```

包含：函数 label / 完整指令 / 紧随的 literal pool（DAT_/PTR_）。

### A2. 提取关键信息

按以下要点逐个落实：

- **入参**：r0/r1/r2/r3 在函数早期被 `push` 保存还是直接用？识别参数语义（id / 指针 / flag / size）。
- **literal pool**：每个 `DAT_xxx: .word 0xNNNNNNNN`、`PTR_xxx_xxxxxxxx: .word <symbol>`。值是地址要分类：
  - `0x08000XXX..0x084C7637` → ROM code/data 指针
  - `0x09000000..0x09FFFFFF` → ROM data 指针（卡数据/字符串/调色板等）
  - `0x02000000..0x0203FFFF` → EWRAM
  - `0x03000000..0x03007FFF` → IWRAM
  - `0x04000000..0x040003FF` → IO MMIO
  - `0x05000000..0x07000400` → PALRAM/VRAM/OAM
  - 小整数 (< 0x10000) → 可能是 logical id / size / flag / coord
- **callees**：每个 `bl <target>`。已命名的（如 `bl game_str_id_to_row`）说明调用链已知；`bl FUN_xxx` 不要立刻标 `(TODO)`，先做下面的 callee tag 反推。
- **callee tag 反推**（重要：能在不深入 callee 函数体的情况下得到粗略业务方向）：

  对每个 `bl FUN_xxx` 的 callee，去 `doc/dev/naming-proposals.csv` 查 `(proposed_name, score, tags)` 四元组：

  ```bash
  for addr in <callee1> <callee2> <callee3> ...; do
    grep "^0x$addr," doc/dev/naming-proposals.csv
  done
  ```

  解读约定：
  - **proposed_name**（如 `hud_080cc904` / `game_str_080cbf0c` 带 module 前缀的占位名）→ callee 已被某个方法（label refs / FID / 状态表 / 字符串锚）锚定到具体模块。score=5 强证据 / 4-3 中证据 / 2 弱启发。
  - **tags** 单 module token → 业务专属；多 module → 跨模块 helper / dispatcher（4+ 个 module 几乎没业务信息）。
  - **IO family tag**（`vram` / `bg` / `palette` / `display` / `blend` / `window` / `sprite` / `dma` / `sio` / `timer`）是横切信号，看业务 module 才是关键。
  - **frame_counter / prng / settings** 几乎到处出现，弱信号。

  **叠加多个 callee 的 tag → 当前函数的业务推断**。例：6-state 顺序调度器，sub-handler tag 分别是 `frame_counter`(sync) / `bg;palette` / `fs` / `demo;fs` / `hud;duel_field;game_str` / `frame_counter`(sync) → 这是一个**决斗场景加载序列**（同步等待 → BG/调色板 → 资源加载 → 动画 → HUD/文本渲染 → 同步收尾）。

  caveat：
  - tag 是 `propagate_label_tags.py` 沿 callgraph 扩散来的，sync/util helper 容易被沾上调用方的 module tag → 单一 callee 的单一 tag 容易误导。
  - **多个 callee 的 tag 一致性高才是可信信号**。一个 sub-handler 的弱 tag 不要单独采信，要看整体 pattern。
  - score 列空白但 tags 非空：仅是 propagate 的扩散结果，比 score=2 还弱。

- **callers**：`grep -n "bl FUN_<addr>" asm/all.s | wc -l` 看调用频率，`head` 看几个 caller 的地址。
- **state writes**：`strh/strb/str rN, [rM, #imm]` 写到 EWRAM/IWRAM 地址 → 全局状态机变量。
- **返回值**：函数末尾 `movs r0, #N; pop {pc}` 模式 → 返回值。

### A3. 输出分析报告（给 user 看）

报告格式（控制台输出）：

```
## FUN_<addr> 功能分析

**反汇编**（asm/all.s:<line>+）：
<关键代码段, 多行带注释解释>

**语义**：
| 阶段 | 动作 |
|---|---|
| 1 | <step 1 说明> |
| 2 | <step 2 说明> |
...

**触发场景**：<什么时候被调用>

**建议命名**：
- `FUN_<addr>` → **`<proposed_name>`**（命名理由）
- 数据 label：`<addr>` → **`<label_name>`**（如有）
- 参数（如有特定 calling convention）：`<func>(arg1: type1, arg2: type2, ...)`

要写入 Ghidra 吗？或先验证 caller 行为再批量命名？
```

**关键：在 user 确认前不写任何东西。** user 可能会调整命名 / 否决整体或者要补充验证。

---

## 阶段 B：user 确认后写入

### B0. 备份 .rep（必做，先备份再写）

```bash
TS=$(date +%Y%m%d-%H%M%S)
cp -r "ghidra/Yu-Gi-Oh WCT 2006.rep" "ghidra/Yu-Gi-Oh WCT 2006.rep.bak-${TS}-pre-<funcname>"
```

`<funcname>` 用本次新命名（如 `pack-ui-dialog`、`game-str-id-to-row`），简短 kebab-case。

### B1. 按统一规范准备落地计划

阅读 `doc/dev/methodology/ghidra-scripting.md`。使用评审通过的地址、旧名、原字节、新名和 ASCII plate，先预检所有条目。批量命名使用 `RenameFromCSV.py` 的 CSV/plate 协议；它读取正式 CSV，只有 `dry` 为检查模式，默认会写入。

### B2. 参数、注释、数据标签与引用

需要专属操作时生成 `output/ghidra-runs/<任务>/apply.py`，模板和 API 检查项见统一规范。不要添加固定批次脚本到 `tools/ghidra-labeling/`。EOL/plate 全部 ASCII；中文解释留在 doc/。IWRAM/EWRAM 标签同时同步相应 constants 文件。

### B3. 先只读检查，再落地

```bat
tools\asm-regen\ghidra-run-script.bat --read-only output\ghidra-runs\TASK\apply.py check
rem 确认全量预检通过，并按 B0 备份后执行
tools\asm-regen\ghidra-run-script.bat output\ghidra-runs\TASK\apply.py apply
```

检查脚本成功标记、条目数和回读结果；进程退出码和 Save succeeded 不足以单独证明成功。

### B4. 重导源码、候选常量与整 ROM 验证

严格按统一规范的验收顺序执行：重导 listing → 去掉已有 mode 行 → inject_modes 显式输入/输出 → split_all_s → ROM 标签候选 → verify_rom_labels 验证准入 → 统一资源导出 → build → fc /b、长度和 SHA1 检查。

原 ROM SHA1 为 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。失败时关闭所有 JVM，恢复完整 .rep 备份及本任务源码，记录失败偏移，不能宣告落地完成。不得重建四份人工校对字符表。

### B5. Ghidra 名字同步回 CSV（必跑）

```bash
tools/asm-regen/ghidra-run-script.bat --read-only ExportFunctionInventory.py
python tools/ad-hoc/sync_ghidra_names_to_proposals.py
```

把 Ghidra 真名拷回 `doc/dev/naming-proposals.csv` 的 name 列，proposed/score 一律清空。

### B6. 注释备份导出（推荐）

```bash
tools/asm-regen/ghidra-run-script.bat --read-only ExportComments.py
```

输出 `temp/ghidra-comments.csv`（plate / pre / post / eol / func_repeatable 全部）。

---

## 阶段 C：完成报告 + commit 提议

向 user 报告：

```
## 完成

**Ghidra 改动**（byte-identical SHA1 ✓）：
- 函数 rename: FUN_<addr> -> <proposed_name>
- plate comment: <一句话语义>
- 参数签名: <func>(arg1: type1, ...)  (如有)
- 行级 EOL 注释: N 条覆盖关键指令
- 数据 label: <addr> -> <label_name>  (如有)

**文件改动**：
- ghidra/<rep>.bak-<ts>-pre-<task>     (新)
- output/ghidra-runs/<任务>/apply.py                  (临时执行脚本，可清理)
- constants/iwram.inc 或 ewram.inc                   (+N .equ)  (如有 IWRAM/EWRAM)
- asm/all.s                                          (重生)
- constants/rom_data.inc                             (重生, 可能没动)
- doc/dev/naming-proposals.csv                       (sync, name 列更新)
- temp/ghidra-comments.csv                           (注释备份)

要 git commit 吗？(按 AGENTS.md 我不主动 commit)
```

---

## 关键约束（AGENTS.md）

- **byte-identical 是硬门槛** —— sha1 不一致就回滚
- **ASCII 注释** —— Ghidra EOL/plate 只写 ASCII，中文解释保存在文档
- **Don't auto-commit** —— `git add` OK，但必须 user 明确要求才 `git commit`
- **NOPAUSE=1** —— bash harness 下 build 必须设
- **inject_modes 必跑** —— GAS 不接受 raw Ghidra 反汇编
- **scope 围栏** —— 本流程只动当前分析的函数，不顺手做其它

## 何时**不**用此 skill

- **猜测性命名**：函数大致用途清楚但细节不确定 → 写 `naming-proposals.csv` 提案，不写 Ghidra
- **批量 FID match**：用 `tools/ghidra-labeling/ApplyNamingProposals.py` 走 score=5 通道
- **数据 label 不属任何模块**：只标 label 不命名，留 `DAT_xxx` 自动名

## 工具职责矩阵速查

| 工具 | 作用 | 写 .rep | 改 asm/all.s | 改其它 |
|---|---|:---:|:---:|---|
| RenameFromCSV.py | CSV 驱动命名 + ASCII plate | ✓ | 间接 | — |
| output/ghidra-runs/<任务>/apply.py | 评审通过的专属操作 | apply 模式 | 间接 | — |
| AddLiteralPoolReferences.py | 字面量池 DATA ref | ✓ | 间接 | — |
| ExportRomLabelsToInc.py | label → .equ | — | — | output/ 下候选；验证器准入后覆盖 |
| ghidra-export-range.bat (ExportRangeToGas.py) | 反汇编导出 | — | ✓ 全文 | — |
| inject_modes.py | mode + s 后缀补 | — | ✓ 原地 | — |
| ExportFunctionInventory.py | 函数清单 | — | — | temp/ghidra-functions.csv |
| sync_ghidra_names_to_proposals.py | Ghidra → CSV name | — | — | doc/dev/naming-proposals.csv |
| ExportComments.py | 注释导出 | — | — | temp/ghidra-comments.csv |
| build.bat | 汇编链接 | — | — | output/2343.gba |
