---
name: feedback-refine-loop-continuous
description: "refine-loop 跑批时做完一段不要停, 自动推进下一段直到文件/总目标完成或遇真红线"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: a1bdfce6-ecb8-45e5-9ffb-12dd9926ac0e
---

用户指令 (2026-06-07): refine-loop "做完一个批次就继续执行下一个，不要停"。

**Why**: 用户希望 refine 25 文件总目标无人值守连续推进, 不要每段完成后停下等确认。

**How to apply**: 一段 (Seg-N) 经 executor→reviewer→fixer 落地 + byte-identical + commit 后, 立即按
`doc/dev/refine-progress.md` 自动推进协议取下一段 (同文件地址序下一段; 文件全 ✅ 则跳下一文件先拆段),
直接启动下一轮 3-agent, **不汇报等待**。仅在以下情况停下问用户:
- byte-identical 红线失败 (SHA1 != 9689337d) 且回滚后仍无法定位
- 真正低置信语义 BLOCKED 且 driver 无法静态解决 (如 Seg-5d 那种可静态查证 orphan/0-ref 的不算, 自己解)
- 用户显式中断

简短进度汇报可以发, 但发完继续下一段, 不要把"下一段要不要做"当问题抛回。
参见 [[refine-batch-scope-conventions]] [[refine-carve-rom-tables-immediately]]。
