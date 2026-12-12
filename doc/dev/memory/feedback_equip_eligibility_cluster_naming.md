---
name: equip-eligibility-cluster-naming
description: equip-slot-eligibility 区域函数命名格式 check_equip_slot_eligible_<qualifier>；qualifier 为名词短语，_and_ 连接名词时合规（非 dual-verb）；reviewer 须接受此格式
metadata: 
  node_type: memory
  type: feedback
  originSessionId: bf13b0d7-329e-43db-88f5-c5170f73d8aa
---

函数名格式固定为:

```
check_equip_slot_eligible_<qualifier>
```

其中 `check_equip_slot_eligible` 是单一动词短语前缀（check = 动词，equip_slot_eligible = 对象），`<qualifier>` 是区分变体的名词短语。

## qualifier 词汇表

以下 qualifier 已在 batch#124+#125 中被 reviewer 接受（全部满分 R1）:

| qualifier | 含义 |
|-----------|------|
| `with_owner_and_type` | 检查 owner_bit + card_type 两个条件 |
| `by_owner_and_prereqs` | 以 owner + 前置条件组合为键 |
| `with_whitelist_and_type` | 白名单 card_id 集合 + type 检查 |
| `by_card_id_and_prereqs` | 以 card_id + 前置条件为键 |
| `triple_predicate` | 三重谓词（三个独立条件 AND） |
| `type_only` | 仅检查 card_type |
| `with_field6_score` | field6 位 + score 阈值 |
| `with_score_bound` | score 上/下界约束 |
| `with_field6_and_pair` | field6 位 + 配对槽约束 |
| `type_and_card_match` | type 匹配 + card_id 精确匹配 |

## _and_ 在 qualifier 中是否合规

`_and_` 连接 qualifier 内的名词短语时**合规**，不触发 R1 dual-verb 违规。理由：

- `feedback_r1_dual_verb_in_name` 针对的是函数名中**两个动词**通过 `_and_` 连接的情形（如 `apply_and_tag`、`check_and_activate`）。
- 此处 `check_equip_slot_eligible` 是单一动词+对象前缀，qualifier 后缀中的 `_and_` 连接的是两个**名词/形容词**（owner、type、prereqs、score 等），不是第二个动词。
- reviewer 须在 R1 评分时识别该模式，不得以 `_and_` 存在为由扣 R1。

**Why**:

equip-slot-eligibility 区域（ROM 地址约 0x0804f440–0x08050c00 附近）包含 30+ 个谓词函数，均为单一动词短语 `check_equip_slot_eligible` + 区分 qualifier 的结构。batch#124 首次系统性命名约 10 个成员，batch#125 延续同簇命名约 20 个成员，共计 30+ 实例。

- **batch#124 (first observed)**: ~10 函数，命名格式在 reviewer 处通过 R1 满分；同批发现 SLOT_IDX_MAX=4 漏延续（constants_block_arithmetic_verification 子规则）和 owner_bit beq 极性误读（独立 pool 条目）。
- **batch#125 (re-confirmed)**: ~20 函数延续同簇，90% first-shot PASSED（Phase 3 最佳），0 R1 违规，confirm qualifier 词汇表在 20+ 实例中稳定。

**How to apply**:
- executor: 遇到 equip-slot-eligibility 区域函数时，先 grep PROGRESS.md 确认已有命名成员，匹配 `check_equip_slot_eligible_` 前缀；qualifier 从函数谓词的关键操作数（owner_bit、type 字段、score 阈值、card_id whitelist）直接推导，用名词组合，不用序号；qualifier 中 `_and_` 连接名词是合规的。
- reviewer: 见 `check_equip_slot_eligible_<qualifier>` 格式 R1 满分；`_and_` 出现在 qualifier 名词短语内不触发 dual-verb 扣分；仅当 qualifier 本身含第二个动词原形（如 `eligible_check_and_activate`）才触发 R1=0。
- fixer: 若 qualifier 词选择有歧义，优先与已命名 sibling 的 qualifier 词汇表对齐（见上表）；若新 qualifier 与表中已有条目重名，须扩展 qualifier 以消歧（如 `with_owner_and_type_strict`）。

**First observed**: scope=batch#124 (~10 functions, 0x0804f440 cluster), date=2026-05-21
**Re-confirmed**: scope=batch#125 (~20 functions, same cluster continued), date=2026-05-21
**Re-confirmed**: scope=batch#126+#127 (~30+ additional functions, same cluster continued), date=2026-05-21 — batches #124+#125+#126+#127 cumulative total 80+ instances; zero R1 violations on check_equip_slot_eligible_ prefix across all four batches; qualifier vocabulary stable and expanding; first-shot rate recovery batch#127 (80%) vs batch#126 (60%) confirms cluster pattern internalized; remaining failures in batch#127 were card_id lookup (R6) and R3 range (not R1 naming format).
**Re-confirmed**: scope=batch#128+#129 (~20 additional functions, same cluster continued), date=2026-05-22 — cumulative total now 120+ instances across 6 batches (#124-#129); zero R1 violations on check_equip_slot_eligible_ prefix in batch#129 (17/20 first-shot PASSED = 85%, Phase 3 high watermark); remaining 3 NEEDS_FIX were r7_caller_callee_inversion plate-body sub-case (2 fn) and r5_stack_local (1 fn), not R1 naming format; qualifier vocabulary continues to expand, cluster naming pattern fully stable across 6 consecutive batches.
**Re-confirmed (CLUSTER CLOSED)**: scope=batch#130 sub-region A (7 functions, 0x080551bc..0x080557e0), date=2026-05-22 — final 7 functions of equip-slot-eligibility cluster; all 7 PASSED; cumulative total 127+ instances across 7 batches (#124-#130); zero R1 naming format violations across all 7 batches; batch#130 first-shot 95% (Phase 3 new high). **This cluster is now COMPLETE — no further equip-slot-eligibility region functions remain.** Future batches should NOT apply this naming pattern by default; only reactivate if a new equip-eligibility region is identified by address range + predicate-chain fingerprint.
**Re-confirmed (POST-CLOSED extension)**: scope=batch#131..#138 (0x08061244..0x08061c90 region), date=2026-05-23 — after the batch#130 CLOSED declaration, an additional contiguous equip-eligibility region was discovered beginning at 0x08061xxx; batches #131-#138 collectively contributed ~120 additional instances, bringing the cumulative total to 240+  across 14 batches (#124-#138); all post-closed instances used the same `check_equip_slot_eligible_<qualifier>` format with zero R1 naming violations; the cluster naming pattern has proven stable across 240+ instances and 13 consecutive batches; **revised guidance**: the CLOSED label applies to the original 0x0804f440-0x080557e0 sub-region; when a new equip-eligibility sub-region is detected (same predicate-chain fingerprint at a new address range), reactivate this naming pattern immediately without requiring a new feedback promotion cycle.
**Re-confirmed (POST-CLOSED extension continued)**: scope=batch#139 (0x08061d78..0x08062dfc region), date=2026-05-23 — batch#139 contributed 20 additional instances, bringing the cumulative total to 260+ across 15 batches (#124-#139); all 20 PASSED 45/45; zero R1 naming format violations; 17/20 first-shot (85%), consistent with HARD GATE v1.4 + orchestrator grep-verification 4-batch sustained stability (#136=90%, #137=90%, #138=95%, #139=85%); the 3 NEEDS_FIX were entirely R6 shift-pair arithmetic errors (constants_block_arithmetic_verification), not R1 naming format; cluster naming pattern confirmed stable across 260+ instances and 15 consecutive batches.
