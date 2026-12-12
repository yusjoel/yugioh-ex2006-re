---
name: med/low 置信度提案必须包含独立"置信度/升级路径"节
description: med 或 low 置信度提案必须包含"## 置信度 / 升级路径"独立节, 列出每个待验证项的具体解决路径; 缺此节或路径为空白/模糊即 R8=0
type: feedback
originSessionId: 27279668-4298-4028-8cf8-003e76f8374d
---
当 executor 将置信度标为 med 或 low 时, 提案必须包含独立的 `## 置信度 / 升级路径` 节(不能将升级路径混入"调用图"或"行级注释"段)。该节要求:

1. 逐条列出所有待验证项(标为 `[待验证]` 或 `[pending runtime trace]`)。
2. 每个待验证项必须附一条**可操作的**解决路径, 例如: "在 0xADDR 处设断点, 观察 r0 寄存器值" 或 "Read caller 0xBBBB 第 N 行确认参数构造"。
3. 不得将多个待验证项与已确认项混在同一无结构文本块内。

若上述任一条件不满足, reviewer 直接扣 R8 到 0; executor 须补写独立节再重提。

**Why**: 两次不同批次的 batch 函数因此被扣 R8:
- scope=0x08100b70 (batch #11): med 置信度有"待验证项"字样但无解决路径, R8=0。
- scope=0x081033c4 (batch #12, 2026-05-02): med 置信度独立置信度节缺失, 待验证项和已确认证据混排在其他段落, reviewer 无法评估提案的可操作性, R8=0。

**How to apply**:
- executor: 每次标 med 或 low 后, 必须新建 `## 置信度 / 升级路径` 节; 在 Phase 4 自检中 grep proposal 是否包含该节标题, 缺失则立即补写。
- reviewer: 见 med/low 置信度但无独立 `## 置信度 / 升级路径` 节, 或该节内容为空/无可操作路径, 直接 R8=0 并在清单中要求 executor 补写。
- fixer: 无动作; 此问题在 executor->reviewer 循环中自行解决。

**Sub-rule — static-vs-runtime distinction**: 升级路径节中，"待验证"标签必须仅用于真正无法静态确认的项（需 runtime breakpoint 或 caller trace）。对于可由 asm 静态推导出的值（已知的 VRAM 地址、已可计算的 bit-field 写入目标、已有 Ghidra label 的常量），必须直接写明数值或标注"已静态确认"。将已知静态证据写为"待验证"属于升级路径质量不足，导致 reviewer 无法区分"真正需要运行时确认"与"executor 未读完 asm"，仍触发 R8=0。

**First observed**: scope=0x08100b70, date=2026-05-02
**Re-confirmed**: scope=0x081033c4, date=2026-05-02
**Re-confirmed (static evidence mislabeled as 待验证)**: scope=0x080c9374 + 0x080c9ac8, date=2026-05-08 — batch #20 #15; both functions had VRAM address and bit-field write targets that were statically determinable from the asm, but executor labeled them "[待验证]" in the upgrade path; reviewer scored R8=0 for both; fix required re-reading asm and replacing "待验证" with resolved static values.
