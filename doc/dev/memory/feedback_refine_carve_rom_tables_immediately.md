---
name: refine-carve-rom-tables-immediately
description: p5 细化遇到引用的 ROM 数据表，当场 carve 进 rom.s（label+结构化数据），不留待办、不用 data-equate 凑合
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 53100c72-770b-4563-b9bc-b984b7148b35
---

p5 函数/数据细化时，遇到被代码引用的 ROM 数据表（trig 表、查找表、断言串等），**当场 carve 出表体**——切 `.incbin` 成 `label: + .hword/.asciz/.word` 结构化数据，代码侧切换为 GAS label 引用（resolve_word_symbol，单一命名源）。**不要**留「专项 carve 待办」，也不要只用 data-equate 把引用地址符号化了事。

**Why:** 用户明确要求（2026-06-06，batch-7 trig_table/assert_expr_zero）：「不要待办，细化的是当场就 carve 出来」。data-equate 只让引用地址可读，表体仍是 incbin 黑盒；carve 后表体本身在反汇编里可读+可验证语义。

**How to apply:** (1) 定位 `.incbin start,len` 覆盖区，算前缀/表体/后缀三段偏移；(2) 生成结构化数据并 **round-trip 验证** 重打包 == 原字节；(3) rom.s 改成 `incbin前缀 + label:+数据 + incbin后缀`；(4) Ghidra createLabel(目标)+槽加 DATA ref+删旧 data-equate（参 `CarveTrigTableAssertZero.py` / batch-1 LabelSwitch）；(5) 删冗余 .inc equate（单一命名源）；(6) 重导出+build+byte-identical。carve 块落在 assert-carve 同区时，注意 [[assert-carve-byte-identical-gate]]（截断同名碰撞）。
