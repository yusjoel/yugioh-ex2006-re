---
name: feedback-carve-eq-label-name-collision
description: "refine EQ_SLOT 的 Ghidra createLabel 名必须 != .equ 常量名, 否则 GAS PC-relative \"value too big\" 错"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: a1bdfce6-ecb8-45e5-9ffb-12dd9926ac0e
---

Seg-6b 踩坑 (2026-06-07, commit 67862bf): EQ_SLOT 做 data-equate 符号化时, Ghidra `createLabel`
设的槽 label 名**不能**与 `.equ <CONST>, <val>` 的常量名同名。

**Why**: 同名时导出会产生三元共存 `ldr r, SYMBOL` + `.equ SYMBOL, val` + `SYMBOL: .word SYMBOL`。
GAS 把 `ldr r, SYMBOL` 的 SYMBOL 解析成 `.equ` 的**值** (val) 而非 `.word` 槽的**地址**, 用 val 做
PC-relative 偏移计算 → "invalid offset, value too big" 汇编错误。

**How to apply**: equate 槽用 **function-specific slot label** (如 `build_sprite_oam_row_attr2_charname_clear`)
区别于常量名 (`OAM_ATTR2_CHARNAME_CLEAR`)。导出变为
`build_sprite_oam_row_attr2_charname_clear: .word OAM_ATTR2_CHARNAME_CLEAR` —— `ldr` 用 label 地址,
`.word` 用 equate 值, 语义分离, byte-identical。即: **槽名 != 常量名** 是 EQ_SLOT 硬规则。
参见 [[refine-carve-rom-tables-immediately]] [[refine-batch-scope-conventions]]。
