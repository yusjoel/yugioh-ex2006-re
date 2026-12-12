---
name: refine-finds-naming-phase-misnomers
description: p5 细化阶段是发现并订正命名阶段(batch-1等)系统性误名的关键环节；函数体操作的全局/结构与函数名矛盾即误名信号
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 53100c72-770b-4563-b9bc-b984b7148b35
---

p5 细化（逐函数符号化/注释）时，**主动把"函数体实际操作的全局/结构"与"函数名暗示的语义"对照**——不一致就是命名阶段的误名信号，应当场改名 + 订正所有相关 plate，不要将就。

**Why:** 本会话（2026-06-06，b2~b9）命中 **3 次** batch-1 系统性误名：
- `0x02023480` 被多个 plate 误称 `gDemoState`（实为 GL blend state，gDemoState=0x02029EC0）→ b2 订正为 gGlBlendState。
- `clear_demo_sprite_enable_bits`（0x1469c）实际复位 gGlBlendState +8 控制字、与 demo sprite 无关 → b2 改名 `reset_gl_blend_transition_state`。
- `gl_clear_frame_callbacks`（0x156ac）实际清 3 个 IG2D used-count 计数器、与帧回调无关 → b6 改名 `reset_ig2d_load_counters`。
命名阶段（自底向上、上下文有限）容易据"调用场景/相邻函数"误判语义；细化阶段读全函数体 + 全局引用，是纠错的最佳时机。

**How to apply:** (1) 命名 data/全局前先读消费者代码确认语义（[[refine-carve-rom-tables-immediately]] 同源原则）；(2) 函数名含 X 但体内只碰 Y 结构 → 警惕；(3) 确认误名后走 [[rename-function-ripple-checklist]] 改名流程；(4) plate 里"误称某全局"也要全 ROM 扫订正（误称往往被多个 plate 复制传播）。
