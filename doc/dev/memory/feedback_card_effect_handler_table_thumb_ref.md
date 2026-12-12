---
name: feedback-card-effect-handler-table-thumb-ref
description: "refine §5.1 孤儿判定陷阱: 0x09e4xxxx 卡效果 handler dispatch table 用 THUMB+1 指针引用代码段谓词, 别当压缩偶合"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 49c84e31-f7b1-49bf-a7d0-9e38ac9692d2
---

refine ref-scan 把函数间 ROM_INCBIN 块判 §5.1 孤儿前, **THUMB+1 在 `0x09e4xxxx` 区的命中不能一律当"压缩资源偶合"忽略** —— 该区有一张 **card effect handler dispatch table** (FS 运行时加载), 格式 `CID_word + fn_ptr1(+1) [+ fn_ptr2(+1)...] + zero_pad`, 会用 THUMB|1 指针引用**代码段**里的 equip-eligibility 谓词函数。命中=真引用→规则 2 必 **R4 disasm**, 不能 §5.1。

**Why:** file 06 Seg-2 executor 把 ROM_INCBIN 0x08054614/0x48 判 §5.1 (称 THUMB+1 唯一命中 @0x09e421d4 是压缩区偶合)。reviewer 独立验证 0x09e421d4 周边是 `CID=0x17b4(Desert Sunlight) + fn_ptr1=0x08079595 + fn_ptr2=0x08054615(=本块+1)` 的 handler table 真实条目, 块内是 Desert Sunlight 的 equip 谓词代码。误判会把被引用代码当死代码留 incbin。这是 [[refine-batch-scope-conventions]] 里"压缩资产偶合 raw 值不算真引用"规则的**反例边界**: raw 偶合可忽略, 但 `0x09e4xxxx` 的 **THUMB|1** 命中要去核周边是不是 `CID+fn_ptr` table 结构。泛化自 file 05 Seg-6 的 case-stub 级联 disasm 教训 (表/指针可达的"孤儿"其实被引用)。

**How to apply:** ref-scan 判 §5.1 前, 对每个 THUMB|1 命中**核命中点周边 ROM**: 若前 4/8 字节是合法 CID (`data/card-stats.s` 有对应 slot) + 命中是 `<块>+1` 对齐 fn_ptr → 是 handler table 引用 → **disasm 不 §5.1**。disasm 后块字节不变 (incbin→THUMB 仅重表达), byte-identical 不受影响; plate 注明 "reached via card effect handler dispatch table 0x09e4xxxx (<CardName> CID 0xXXXX)"。executor 别轻易给 THUMB+1 命中贴"压缩偶合"标签, reviewer 必独立验证周边结构。
