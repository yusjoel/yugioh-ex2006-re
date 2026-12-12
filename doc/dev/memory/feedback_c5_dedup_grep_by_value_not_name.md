---
name: feedback-c5-dedup-grep-by-value-not-name
description: "refine C5 去重必须按 VALUE grep 不按 NAME — CID/常量常以更长/缩写/不同名已存在, name-grep 漏判 New"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 49c84e31-f7b1-49bf-a7d0-9e38ac9692d2
---

refine C5 双向去重核 **必须用 VALUE grep** (`grep -iE '0x0*<hex>\b' constants/card_info.inc`) **不能只 name grep** —— 同一卡 ID/常量在 card_info.inc 里常以**更长名/缩写名/不同命名**已存在, executor 拟的短名 name-grep=0 命中就误判 New, 实际值已存在。

**Why:** file 08 Seg-2 一段内 name-grep 连续漏判 **12+ 个**已存在 CID: BROWW_HUNTSMAN→`BROWW_HUNTSMAN_OF_DARK_WORLD_CID` / SATURN_AGENT→`AGENT_OF_JUDGMENT_SATURN_CID` / KOZAKY_SDB→`KOZAKYS_SELF_DESTRUCT_CID` / CORPSE_YATA→`CORPSE_OF_YATA_GARASU_CID` / ELEMENTAL_HERO_BUBBLEMAN→`EHERO_BUBBLEMAN_CID` + MASKED_SORCERER/TOON_MASKED_SORCERER/APPROPRIATE/ROYAL_MAGICAL_LIBRARY/ULTRA_EVOLUTION_PILL/MARSHMALLON/GREED/CYBER_ARCHFIEND。reviewer name-grep 也漏, 拖到 iter-3 按值核才净。重复 .equ 同值会 build 失败或留冗余。这是 [[feedback-c5-offset-value-collision-scope]] 的执行面补充。

**How to apply:** executor + reviewer 的 C5 双向核**一律按值**: ①标 **New** 的每个 CID/常量 → `grep -iE '0x0*<hex>\b' constants/*.inc` 必 **0 命中** (除良性跨域碰撞如 card_id vs LP 阈值/sprite param, 读消费者裁定保留 New); ②标 **Reuse** 的 → 按值 grep **确命中** + 用命中行的**现有名** (不是 executor 拟的短名)。命中即移 Reuse 用现有名。**良性碰撞例外**: 同值不同语义实体 (PRECIOUS_CARDS_FROM_BEYOND 0x1662 vs CARD_STAT_LP_THRESHOLD_5730) → 各建独立 equate, 落地不替换现有行 (类比 SANGA/0x1119)。

**再确认 (file 11 Seg-4a, 2026-06-25)**: executor **声称**已按值 grep 仍漏判 **11 个** false-NEW (POLYMERIZATION_CID=0x12e5/cid_10e2/ICID_RESERVED_D=0x144c/ICID_RESERVED_E=0x1452/BUBONIC_VERMIN/HYDROGEDDON/GILASAURUS/DECAYED_COMMANDER/VAMPIRE_ORCHIS/CONTRACT_WITH_EXODIA/DON_TURTLE) —— "声称按值"≠真按值, executor 的单次/批量 grep 不可信。**真正的门是 reviewer 独立逐值 re-grep + 主线程落地前再独立 value-grep 全 NEW 列表** (本会话主线程 python re-grep 全 21 NEW 确 0 命中才放行)。这条与 [[project-file11-giant-incbin-hidden-handlers]] 同会话: Seg-4 的 ~185 个隐藏 handler 每子段都涉大量 CID, C5 误判风险高, 每子段落地前必主线程独立 value-grep 兜底。
