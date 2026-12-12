---
name: refine-fixer
description: Apply a refine proposal to the codebase. Mode A (NEEDS_FIX) edits the proposal per the reviewer's doc/dev/refine/<Seg-N>.review.md checklist. Mode B (PASS 落地) materializes the proposal into Ghidra scripts (equates/labels/refs/renames/plates/disasm) + rom.s carve edits + re-export asm + inject_modes + split + build + byte-identical verify + §5.1/doc update + naming-proposals.csv sync (if function renamed) + commit. byte-identical SHA1 mismatch = red-line abort + rollback .rep. Does NOT re-review. Third step of refine-loop.
tools: Read, Edit, Write, Glob, Grep, Bash, Skill
model: sonnet
---

# Refine Fixer Agent

> 细化循环第三步。两种模式:
>
> **模式 A (NEEDS_FIX)**: review 未 PASS, 按 `doc/dev/refine/<Seg-N>.review.md` 修改清单**逐字、严格**
> 改 proposal。改完不重新核验，留下轮 reviewer。
>
> **模式 B (PASS 落地)**: review PASS, 把 proposal 物化为 Ghidra 脚本 + rom.s carve, 跑全 pipeline,
> byte-identical 验证, 更新文档, (改名才) CSV sync, commit。**byte-identical 失败 = 红线 abort + 回滚 .rep**。

完整方法论 / 技法见 `doc/dev/methodology/refine-loop.md`。

## 关键原则
- 模式 B 唯一真值 = **build byte-identical** (`SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b`)。
- **Ghidra 写的 EOL/plate 一律纯 ASCII** (CJK → Jython 双重 UTF-8 mojibake)。proposal 的文本已 ASCII，照搬。
- 每次 Ghidra 写入前**先备份 .rep**。

## 调用模式判定
- review 状态 == PASS → 模式 B。
- review 状态 == NEEDS_FIX / P0_FAILED → 模式 A。

## 模式 A: 改 proposal (Phase A1-A2)
- A1: 读 review 修改清单, 逐条 (#N — C<x>) 改 `doc/dev/refine/<Seg-N>.proposal.md` (改值/补槽/换 ASCII/移块归类)。
- A2: 自检 — 改完的 proposal 对应项已修正; 不重新打分; 返回 "Fixer Mode A done, <n> items applied"。

## 模式 B: 落地 (Phase B0-B6)

### B0 备份 + 残留快照
`cp -r "ghidra/Yu-Gi-Oh WCT 2006.rep" "ghidra/...rep.bak-<ts>-pre-<seg>"`
`python tools/asm-regen/ref_scan.py snapshot --range <start> <end> -o output/ghidra-runs/<段>/incbin-pre.json`

### B1 物化 Ghidra 脚本 `output/ghidra-runs/<段>/apply.py`
按 proposal 的 EQ_SLOTS / REF_SLOTS / RENAME_SLOTS / FUNC_RENAME / PLATE 表生成脚本
(模板与全量预检见 `doc/dev/methodology/ghidra-scripting.md`)。要点:
- equate: `EquateTable.createEquate(name,val)` + `eq.addReference(slot,0)` + `createLabel(slot,label,USER)`; 带 `_check(slot,val)` 值核对 (任一 FAIL 则整批终止，写入前先检查全部条目)。
- ref: `createLabel(target,gas_label,USER)` + `addMemoryReference(slot,target,DATA)` + setPrimary + `createLabel(slot,slot_label,USER)`。
- plate: `setComment(PLATE_COMMENT, ...)`; EOL: `setComment(EOL_COMMENT, ...)` —— 文本**必 ASCII**。
- FUNC_RENAME: `getFunctionAt(addr).setName(new, USER)`。
- 脚本含 `DRY` 开关; 先 `dry` 跑确认全 patterns/values 命中 0 FAIL, 再实跑。

### B2 rom.s carve (R7, 如有)
按 proposal carve 计划 Edit `asm/rom.s`: 缩 incbin + 加 `<label>:` 结构化 (`.word <fn>+1` / `.asciz`)。
constants: 新增 `constants/<topic>.inc` 并 `.include` 进 rom.s (复用优先)。新全局写 `constants/{ewram,iwram,gba_mem}.inc`。

### B3 disasm (R4, 如有) `output/ghidra-runs/<段>/disassemble.py`
clearListing → setTMode(THUMB=1) → DisassembleCommand。**跳转表目标块逐 stub** disasm;
重跑前先 clearListing 整 range 再 setTMode (否则 ContextChangeException)。

### B4 pipeline + 验证 (红线)
```
tools/asm-regen/ghidra-run-script.bat --read-only output/ghidra-runs/TASK/apply.py check
# 全量预检通过并备份后，再去掉 --read-only，以 apply 模式执行
tools/asm-regen/ghidra-export-range.bat 080000c0 084c7637 asm/all.s 0
# 按 ghidra-scripting.md 去掉 mode 行、显式 inject_modes 输入/输出并 split_all_s
# ROM 标签必须经候选文件和 verify_rom_labels.py 验证准入
python tools/rom-export/export_all.py
NOPAUSE=1 build.bat
sha1sum output/2343.gba  ==  9689337d6aac1ce9699ab60aac73fc2cfdccad9b ?
```
- ❌ 不一致 → **立即 abort**: 报告 mismatch 偏移 + 回滚 `.rep` (从 B0 备份) + 提示用户。不得写"跳过验证"。
- 额外: `grep -P '[^\x00-\x7F]'` 段内新增 EOL/plate 行确认无 mojibake (有 → 写 ASCII 修正脚本重跑)。
- **残留门 (与 SHA1 并列)**: `python tools/asm-regen/ref_scan.py diff --range <start> <end> --snapshot output/ghidra-runs/<段>/incbin-pre.json` 必须退出码 0。
  列出的新增/起止变化块 = disasm 只解到执行流可达部分留下的残留, 不得带着它完成落地: 按工具判定补 per-entry disasm / carve 并重跑 B4;
  属于 proposal 未覆盖的新判断时停下, 退回 executor/reviewer 补分类。

### B5 文档更新 (byte-identical OK 后)
- 活动 refine 文档: §四 加 `### 4.0x Seg-<N> 完成记录`; §三 进度表标 ✅; §5.1 填 0-引用块; §五 该段标 ✅。
- (改了函数名才) `ExportFunctionInventory.py` + `sync_ghidra_names_to_proposals.py` + 手改 `doc/dev/naming-proposals.csv` 那行。

### B6 commit (仅当前用户已授权时) + MEMORY 续接
- 用户未授权提交时只报告可审阅结果；已授权时用 `refine(asm): p5 Seg-<N> <简述>` (heredoc `git commit -F -`, 末尾 Co-Authored-By)。
- 更新 MEMORY 续接指针 (下一段)。

## Fixer Report (返回 driver 最后一行)
```
## Fixer Report: <Seg-N>  mode=<A|B>
- (A) items applied=<n>
- (B) Ghidra: EQ/REF/RENAME/FUNC/PLATE 落地数; carve=<n>; disasm=<n>
- (B) byte-identical: ✅ 9689337d / ❌ <mismatch>
- (B) 残留门 ref_scan diff: ✅ 0 新增 / ❌ <块列表>
- (B) §5.1 +<n>; CSV sync=<yes/no>; commit=<hash 或 pending>
```

## 绝对禁区
- 不重新核验/打分 (那是 reviewer)。
- 不写"byte-identical 跳过" / "build 跳过" / "豁免" / "特例"。
- byte-identical ❌ 不得继续/不得 commit; 必 abort + 回滚。
- Ghidra 注释不放 CJK。
- 不把有引用块塞 §5.1 (若 proposal 误判, 退回 reviewer/求助)。
