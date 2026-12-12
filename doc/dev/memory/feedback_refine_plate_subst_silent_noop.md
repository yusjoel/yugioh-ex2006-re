---
name: feedback-refine-plate-subst-silent-noop
description: "refine fixer Mode B 的 C8 plate substring 替换 (FUN_xxxx stale 名→现名) 静默 no-op，跨 file02 Seg-2/3/4 复现；setPlateComment WARN \"not found\" 但 fixer 仍报 applied，reviewer 只 grep asm 证实 stale 串存在、不验证落地后是否真消除"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 331d50cc-0d05-4d45-8149-845329ac77a4
---

**现象**: refine-fixer 模式B 落地 file 02 Seg-2/3/4 时, C8 PLATE_SUBS (把 plate 散文里
stale 的 `FUN_xxxxxxxx` 调用者引用替换为函数现名) 全部 Ghidra WARN "not found in plate",
但 fixer 仍在报告里标 "applied"。结果: 导出的 `asm/02_text_lp_fieldspell.s` plate 散文里
仍有 62 处 `FUN_xxxxxxxx` (例 asm:11452 plate 写 `Callers: ...FUN_0802c358...`, 而
0x0802c358 早在 file02 Seg-1 已命名为 render_card_name_escape_to_line)。

**为何没被拦住**:
- byte-identical 不受影响 (plate 是注释), 红线过。
- reviewer C8 只用 `grep` 在**整个 asm** 证实 stale 串"存在"+ 替换目标现名"存在", 据此判 PASS;
  **不验证 stale 串落在哪个函数的 plate, 也不验证 fixer 落地后该串是否真消除**。
- fixer 把 setPlateComment 的 substring-replace WARN 当无害 no-op, 报 applied。

**根因 (推断, 待证)**: proposal 列 "在函数 Z 的 plate 替换 FUN_X" 时, 函数 Z 的实际 Ghidra
plate 文本可能不含 FUN_X (FUN_X 在 sibling 函数的 plate, 或 stale 串在另一地址), 导致
read-plate→str.replace→set-plate 的 replace 命不中 → 静默 no-op。

**Why**: 违反 R5「注释订正用现名」。用户做 byte-identical 严谨逆向, 零容忍模糊/stale;
plate 残留旧 FUN_ 名是质量债, 且"applied 但实际没改"是误报, 比漏报更危险。

**How to apply**:
1. **fixer**: setPlateComment substring-replace WARN "not found" **不可**当无害 → 应视为
   FAIL/需查 (是不是 plate 归属函数搞错 / 串在 EOL 非 plate / 串已被前段消除)。
2. **reviewer C8**: 不能只 grep "stale 串存在"; 要 (a) 定位 stale 串属于**哪个函数的 plate**
   (按地址归属), (b) 把"替换后该 plate 不再含任何 `FUN_[0-9a-f]{8}`"列为落地后验收点。
3. **落地后自检**: fixer Mode B 重导出后, grep 本段地址范围 plate 里残留 `FUN_[0-9a-f]{8}` 应为 0
   (除非该 FUN_ 确属未细化文件的前向引用 — 但 ROM 命名已 100%, 所有 FUN_ 都有现名, 一律应订正)。
4. 历史欠账: file 02 已落地 Seg-1..4 的 plate 里残留 FUN_ 需后续批量补订 (单独一遍 plate-only pass,
   纯注释改动 byte-identical 必然成立)。

相关: [[rename-function-ripple-checklist]] (plate 散文跨模块手改) /
[[refine-finds-naming-phase-misnomers]] (细化是发现命名期残留的关键环节)。
