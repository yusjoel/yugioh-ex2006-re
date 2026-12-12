---
name: sibling-cluster-naming-format-must-match-exactly
description: 命名簇内已有 >=1 个已命名 sibling 时，新提案必须 grep PROGRESS.md 取得完整名称并精确匹配前缀/格式（含 opNN vs _0xNN 等微格式），不得缩写、省略前缀或改变数字表示法。
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 50af281a-573b-41ee-9199-692ca2f3bfc2
---

When a cluster of sibling functions already has at least one named member in PROGRESS.md, every new member's name must exactly match the established prefix and micro-format. Two distinct failure modes have been observed:

**Failure A — prefix truncation**: Executor drops the cluster prefix entirely (e.g. proposes `op31_sub8` instead of the full `invoke_card_display_op_0x31_sub8`). The result is a standalone name that does not belong to the cluster visually and breaks any grep-based discovery.

**Failure B — number notation mismatch**: Executor uses a different notation for the opcode integer within a cluster that has already settled on one form. In the tick_*_display_seq cluster, the established form is `op<NN>` (e.g. `op3b`, `op3c`, `op3e`, `op38`, `op41`) — no `0x` prefix, no leading underscore before the digits. Writing `_0x3c_` (with `0x` prefix) breaks the cluster's sorted lexicographic ordering and fails R1 even though the rest of the name is correct.

The canonical rule: before writing any name for a function whose cluster has >=1 named sibling, grep PROGRESS.md for the sibling's full proposed_name and extract: (a) the shared prefix verbatim, (b) the integer notation used for the distinguishing index/opcode, (c) any mandatory suffix. Copy those tokens exactly; do not convert `op3b` to `0x3b` or vice versa.

**Why**:
- 0x080934e4 (batch #61): executor proposed `op31_sub8`; existing sibling from batch #46 was `invoke_card_display_op_0x31_sub1`; dropped the 20-character prefix; reviewer R1=0; fix: `invoke_card_display_op_0x31_sub8`.
- 0x08040b04 (batch #74): executor proposed `tick_ui_effect_0x3c_display_seq`; sibling cluster (tick_card_display_seq_op3b, tick_card_display_op3e_seq, etc.) uses `opNN` form without `0x`; reviewer R1=0 for "裸 hex `_0x3c_` 含 0x 前缀 违规"; fix: `tick_ui_effect_op3c_display_seq`.

**How to apply**:
- executor: Phase 4 self-check step — after drafting a name for any function where PROGRESS.md already has a sibling, grep PROGRESS.md for the sibling's exact name. Extract the notation for the distinguishing token (opcode, index, letter). Verify your name uses the identical notation. This check must happen before submission, not after reviewer feedback.
- reviewer: if R1 is in question for a cluster member, grep PROGRESS.md for siblings and compare prefix + number notation character by character. A single notation mismatch (e.g. `_0x3c_` vs `op3c`) is R1=0 regardless of semantic correctness.
- fixer: rename to match existing sibling format exactly; update proposal's proposed_name field.

**First observed**: scope=0x080934e4, date=2026-05-15
**Re-confirmed**: scope=0x08040b04, date=2026-05-16
**Re-confirmed**: scope=batch#95 (18-function trigger_card_display_op_0xNN cluster, hub FUN_08080ea0), date=2026-05-17 — all 18 stubs correctly used `_op_0xNN` format matching the established `invoke_card_display_op_0xNN_subN` sibling cluster notation; zero format violations; first 100%-first-shot batch to exercise this rule across a large cluster without error
**Re-confirmed**: scope=0x080b5bac batch#100, date=2026-05-17 — `score_slot_summon_restriction_clear` lacked `_by_` prefix required by the score_slot_by_<qualifier> cluster; renamed to `score_slot_by_no_summon_restriction`; Failure C=missing `_by_` dispatch-qualifier separator that all 4 siblings carry
