---
name: refine-loop
description: Drive the address-ordered per-segment refinement loop for an already-named disassembly module (asm/NN_*.s). Symbolizes constants/labels/data, carves inter-function ROM_INCBIN, disassembles mislabeled code, fixes comments — all byte-identical. Use when the user says "继续细化" / "细化 Seg-N" / "/refine-loop" / wants to refine a code segment to eliminate DAT_/ROM_INCBIN residue.
---
<!-- 由 tools/agent-sync/sync_codex.py 从 .claude/skills/refine-loop/SKILL.md 生成，请改源文件后重新同步 -->

# Refine Loop Driver Skill (slim)

驱动**已命名**模块的逐段内部细化循环。本 skill 仅给主线程调度纲领；完整方法论在
`doc/dev/methodology/refine-loop.md`，活动文件的进度+路线图在 `doc/dev/p5-refine-<file>.md`。
与 `analysis-loop` 互补：命名给函数起名，细化打磨函数体内与函数之间的一切。

## 入口

```
/refine-loop                 # 从 doc/dev/refine-progress.md "下一任务" 字段读 (当前文件下一未 ✅ 段)
/refine-loop Seg-6           # 显式段号 (当前文件)
/refine-loop 0x16344         # 显式起始地址 (落在某 Seg 内)
```

**总进度镜像 `doc/dev/refine-progress.md`** (25 文件总表 + 当前文件/下一任务 + 自动推进协议) 是入口的
单一真源。Step 0 先读它确定当前文件 + 下一段。

### 自动跨文件推进 (refine-progress.md §三)
```
当前段完成 → 同文件下一段 (地址序不跳号)
当前文件全段 ✅ → refine-progress 标 ✅ → 跳下一文件 (NN+1):
   1) 建活动 doc doc/dev/refine/<NN_name>.md (模板抄 00 文件)
   2) 先按地址拆分: push-prologue 抽函数入口, 均分 ~10 段 (边界=函数结束处), 写 §五 路线图
   3) 再逐批处理: Seg-1 起 executor→reviewer→fixer
全 25 文件 ✅ → 总目标达成
```
文件地址边界见 `tools/asm-regen/split_manifest.tsv`。

## 三条硬规则 (违反即停)

1. **严格地址序**：按 Seg 序号执行，段内低→高，**不回头不跳号**。不按子系统/难度。
2. **函数间数据必处理**：段内 `ROM_INCBIN`/`.byte` 块**不留**——被引用代码 → R4 disasm；被引用数据 → R7 carve 进 rom.s。
3. **唯一例外**：`python tools/asm-regen/ref_scan.py scan` 判 ZERO (BL/B、标签按名引用、全 ROM word raw+THUMB|1 四类全空) → §5.1 登记留待。

## 3-agent 体系 (executor → reviewer → fixer)

每段经 3 个 sub-agent (位于 `.codex/agents/refine-*.toml`), 角色分离防自评污染:

```
1. refine-executor → doc/dev/refine/<Seg-N>.proposal.md
     测绘段 + ref-scan 分类数据块 + 读消费者 + 符号化/carve/disasm/§5.1 计划。不动 Ghidra。
2. refine-reviewer → doc/dev/refine/<Seg-N>.review.md (C1-C13 自主复核, 重跑 ref-scan)
3. 状态判定:
     PASS      → fixer 模式 B 落地 → 当前用户已授权时提交
     NEEDS_FIX → fixer 模式 A 改 proposal → 回 step 2 (max-iter=3)
     BLOCKED   → §5.1 登记 / 求助用户
     P0_FAILED → 退回 executor
4. refine-fixer 模式 B 落地 phase:
     备份 .rep → 按 ghidra-scripting.md 在 output/ghidra-runs/<段>/ 生成执行脚本 (equate/ref/rename/plate) + rom.s carve + disasm
     → ghidra-export-range 080000c0 084c7637 → inject_modes → split_all_s → build
     → byte-identical SHA1 → §5.1/文档更新 → (改名才) CSV sync → commit → MEMORY 续接
```

byte-identical = 红线; 失败立即 abort + 回滚 .rep。段大可拆 Seg-Na/Nb (地址序不回头)。
轻量段 (无数据块/纯 §5.1 登记) 可由主线程直接处理, 不必起全 3-agent。

## R1-R9 细化清单 (逐项过, 详见方法论)

R1 常量 equate (先查现有 inc 复用) · R2 自动名→语义名 · R3 USER-label+DATA-ref 接通 ·
R4 误标代码 disasm · R5 注释用现名+订正误名 · R6 先读消费者 · R7 数据 carve 进 rom.s ·
R8 图形目视核对 · R9 byte-identical + 备份。

## 红线 (任一触发 → abort 求助用户)

1. byte-identical SHA1 != `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`
2. Ghidra EOL/plate 写入含 **CJK** (Jython 双重 UTF-8 mojibake) —— Ghidra 注释一律 ASCII, 中文走 doc/
3. 数据块臆造语义 (无 file:line 证据 + 置信度) / 出现"似乎/可能/大概"
4. ROM_INCBIN 被引用却 §5.1 登记 (规则 2/3 误判)

## 关键技法 (一次性参考)

- **carve THUMB 指针表**: `.word <fn> + 1` (ROM 存 addr|1, 漏 +1 → 字节失配)。
- **R4 跳转表目标块**: 逐 stub `DisassembleCommand` (单次整 range 只 disasm 首 stub); 重跑前先 `clearListing` 整 range 再 `setTMode` (否则 ContextChangeException)。
- **R3 接通**: `createLabel(target,USER)` + `addMemoryReference(slot,target,DATA)` + 槽改名 → `resolve_word_symbol` 导出 `.word <name>`。
- **ref-scan 孤儿判定**: 一律用 `python tools/asm-regen/ref_scan.py scan` (不再手写 `d.count`); NEEDS_REVIEW 默认按真引用, 排除须命中已登记压缩区间。
- **残留门**: fixer 落地前 `python tools/asm-regen/ref_scan.py snapshot`, 落地后 `python tools/asm-regen/ref_scan.py diff`; 新增/起止变化的 ROM_INCBIN 必须本段补分类, 退出码 0 才算完成。
- **per-slot 安全**: equate/ref 只作用该槽, 同值字面量别处不受影响 → 跨段安全。

## 关键路径

| 文件 | 用途 |
|------|------|
| `doc/dev/refine-progress.md` | **跨文件总进度** (25 文件总表 + 当前文件/下一任务 + 自动推进) — 入口真源 |
| `.codex/agents/refine-{executor,reviewer,fixer}.toml` | 3 sub-agent prompt |
| `doc/dev/refine/<Seg-N>.{proposal,review}.md` | 每段 proposal + review 留痕 |
| `doc/dev/methodology/refine-loop.md` | 完整方法论 (按需读) |
| `doc/dev/p5-refine-<file>.md` | 活动文件进度 + §五 Seg 路线图 + §5.1 登记 |
| `doc/dev/methodology/symbolization.md` | 字面量池符号化细节 |
| `tools/asm-regen/{ghidra-run-script,ghidra-export-range}.bat` | Ghidra 脚本 / 重导出 |
| `doc/dev/methodology/ghidra-scripting.md` | 脚本模板、API 和验收；逐段脚本写入 output/ghidra-runs/ |
| `tools/ghidra-labeling/DisassembleHiddenFuncs.py` | R4 disasm 参考实现 |
