---
name: feedback-refine-partial-disasm-residue-gate
description: refine R4 disasm 的隐性残留陷阱 — byte-identical 不能捕获未反汇编的 stub 体; 必须 per-stub DisassembleCommand + 段后 ROM_INCBIN/.byte grep=0 作为落地门
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 1c4174a7-2371-439d-a825-7e2d98310233
---

refine 反汇编 dispatch sub-stub / fn_eligible stub 块时，**单次对整 range 的 `DisassembleCommand` 会在第一个无条件 `b` 处停止**，把后续 sub-stub 体留作 `ROM_INCBIN`/`.byte`（含真 THUMB 操作码的代码尾）。这是 file 09 Seg-1/2/4/5/8 系统性发生的「部分反汇编残留」(2026-06 会话发现，4+ 段复现)。

**Why it slips through**: byte-identical 红线**捕获不到**这种残留 —— `ROM_INCBIN` 原样保留字节，build 仍 byte-identical。reviewer 的 C2「块已分类为 disasm」也只确认了 disposition，不验证**整块每个字节都被解码**。所以两道常规门都漏。

**How to apply** (已并入后续段 + 应贯穿 file 10..24):
- **每个 sub-stub 入口单独 `DisassembleCommand`**（跳表的每个 unique target 逐个），不要指望一次 DC 覆盖整块；`b` 会截断。大 stub 用无上界 `clearListing` + `DisassembleCommand(lo, None, True)`。
- **落地后必跑残留 grep 作为门**：段地址区间内 `ROM_INCBIN` 与 `.byte`-code 必须 == 0（literal-pool `.word` 允许）。这是 byte-identical 之外的**独立验收门**。完成整文件后再跑全文件 grep=0。
- **跳表 target 完整枚举**：reviewer 复核必须独立重数 unique dispatch targets（file 09 Seg-9b/10a 抓到漏 target + mid-BL 假 target；如 0x0807841c 在 BL 中间，DC 会损坏相邻 stub）。
- **fn_eligible 真入口 = FS 表 THUMB+1 目标**（CID 在 fn_ptr-0xc），不是跳表里的 sub-stub 地址（file 09 Seg-10a B4 教训：proposal 写的 0x79148 其实是 sub-stub，真 fn_eligible 在 0x792f8）。
- **literal-pool createDWord 须先于 DisassembleCommand**（dispatch `.word` 表否则被当代码）；pool label 不得与 `.equ` 常量同名（GAS 自引用，file 09 Seg-4 LP_CARD_TRACK_BASE_OFF 教训）。

补救成本：file 09 需专门 remediation 阶段（用户裁定「Pause, remediate now」）重开 Seg-1/4/5/8，per-stub 补全。后续文件从 Seg-1 起就按上述门执行，避免事后补救。

关联 [[refine-carve-rom-tables-immediately]] [[feedback-card-effect-handler-table-thumb-ref]] [[assert-carve-byte-identical-gate]]。
