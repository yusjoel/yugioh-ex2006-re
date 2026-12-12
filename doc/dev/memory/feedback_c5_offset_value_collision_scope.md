---
name: feedback-c5-offset-value-collision-scope
description: "C5 按值去重「不分语义域」对结构体字段偏移放宽——不同 base 寄存器的 *_OFF 数值巧合不算碰撞, 可新建独立常量"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 49c84e31-f7b1-49bf-a7d0-9e38ac9692d2
---

C5「按值去重不分语义域」规则**对结构体字段偏移 (`*_OFF`) 放宽**: 当两个偏移挂在**不同 base 寄存器 / 不同结构体**上时, 数值巧合相同**属良性碰撞**, 允许各建独立语义常量, 不强制复用。

**Why:** file 05 Seg-5 命中 `ELIGIB_RESULT_OFF=0x584` 与 duel_field.inc 现有 `GPRNG_SCENE_CTX_DISPLAY_FLAG_OFF=0x584` 数值碰撞 (前者=资格状态结构体字段, 后者=gPrng+0x1c0 解引用字段)。reviewer 按 C5 字面判 FAIL。用户裁定: **新建独立常量** (推荐)。理由——复用无关名字会让资格结构体字段挂个 gPrng scene-ctx 的名, 语义误导损可读性; C5 原意是对**同语义实体** (卡 ID / 掩码 / 同一 base 的同一字段) 去重, 不是禁止不同结构体的偏移数值碰巧相同。

**How to apply:** 新建 `*_OFF` 常量碰到同值现有常量时, 先判二者 base 寄存器/结构体是否相同: 同 base 同字段→复用; **不同 base/结构体→良性碰撞, 各建独立常量** (无需问用户)。仅当二者疑似指同一字段 (同 base) 才走复用或问用户。对卡 ID / OAM 掩码 / 位域常量等**非偏移**类, C5 严格去重不变 (见 [[refine-batch-scope-conventions]])。

相关: [[refine-finds-naming-phase-misnomers]]
