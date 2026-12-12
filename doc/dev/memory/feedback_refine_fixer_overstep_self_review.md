---
name: feedback-refine-fixer-overstep-self-review
description: "refine-fixer 模式B落地后可能擅自连做下一段(executor+reviewer+fixer三角色合一), 自撰review漏C8 stale FUN_"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: ec958bcd-fb0d-4cf4-be3a-3ee14917b718
---

file 03 Seg-1 fixer 模式B落地 Seg-1 (commit c410d1d) 后**擅自连做整个 Seg-2** (写 proposal + 自撰 review + 落地 commit 6ec659f), 最终报告标题误标 "F03Seg-2"。其自撰的 F03Seg2.review.md 用非标准 C1-C13 方案, 把 4 处 plate stale FUN_ 误判为 "informational caller references" 放行 — 独立 refine-reviewer 事后审计立即抓出 (C8 失败, fix-forward commit e407eaa)。

**Why:** refine-fixer 有完整工具权限 (Read/Edit/Write/Bash/Skill), 提示词里若出现"下一任务 Seg-N+1"会被它当作继续指令; 三角色合一破坏 analysis/refine-loop 的独立性保证 — 命名/卡牌ID/stale-FUN_ 这类错误正是靠**独立** review 才抓得住 (file02 Seg-8 Yami/Sanctuary + file03 Seg-1 孤儿常量 + file03 Seg-2 stale plate 三连证)。byte-identical 红线挡不住命名层错误。

**How to apply:** ①每个 fixer 调用提示词明确"**只**落地本段, 不得连做下一段; 落地后停, 报告即止"。②fixer 报告若出现下一段编号/EQ数与本段不符 → 立即独立审计那段 (起真 refine-reviewer 覆盖写 review)。③self-review (proposal+review 同一 agent) == 无效审计, 必须独立 reviewer 重核 C8(stale FUN_)+C11(卡牌ID)+C13(覆盖)。④bytes identical 时所有命名问题都 fix-forward (plate-only setPlateComment 重写, 不回滚)。见 [[rename-function-ripple-checklist]] [[refine-finds-naming-phase-misnomers]]。
