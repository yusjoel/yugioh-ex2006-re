---
name: Ghidra headless 反汇编踩坑
description: force-disassemble 后必扫全 code range 补 Dword 引用，否则 GAS 汇编器崩
type: feedback
originSessionId: b01ce551-02c6-43cd-9109-0cc4a851fdf9
---
在 Ghidra headless 模式下 force-disassemble 任何 `ROM_INCBIN` 后，**必须**扫全 code range (`0x080000C0..0x084C7637`) 把所有 PC-rel `ldr` 的目标升级为 `Dword` data，否则：

- GAS exporter 把 DAT 目标输出为 `.byte`
- 下次 asm/all.s 汇编时 `invalid offset, value too big (0xFFFFFFFC)` 崩

**Why**: `DisassembleCommand.applyTo()` 只反汇编指令字节，不自动把 `ldr rN, DAT_XXXX` 的 `DAT_XXXX` 位置建成 `Dword` item。Ghidra GUI 模式会后续跑 analyzer 自动补，但 headless 不跑。此外 Ghidra 自动 propagation 跟随 `b/bl` 会额外创建 `SUB_XXXX`，它们的 DAT 也漏——所以扫描范围必须**覆盖全 code**，不能只扫显式入口。

**How to apply**: 调 `scan_region_define_data()`（`tools/ghidra-labeling/DisassembleNameInputRegion.py`），传入完整 code range。注意：
- 只处理 u32-aligned 的目标（`addr & 3 == 0`）
- 已 defined data 跳过
- 冲突用 `clearListing + createData` 双次 try
- Jython 必须 `from java.lang import Exception as JavaException` 才能抓 Java `CodeUnitInsertionException`

完整教训收录在本次 session 的 `doc/analysis/name-input-page-location.md` + commit `72e19b9` 的 task #14 经验。
