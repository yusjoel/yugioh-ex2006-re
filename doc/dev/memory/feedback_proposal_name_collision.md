---
name: Proposed name collision with existing live function name
description: Executor must grep naming-proposals.csv (or PROGRESS.md named list) for the proposed_name before submitting; duplicate names across batches silently pass executor self-check but cause Ghidra rename collisions and require a fixer pass to add _alt or other qualifier.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
Within a single batch the executor's field of view covers only the current batch's proposals. Across batches, a proposed name can silently duplicate a name already committed to `naming-proposals.csv` or to Ghidra. The collision is not caught by R1 (name form check) or by any reviewer heuristic — it only surfaces when fixer attempts the Ghidra rename and finds the symbol already occupied, or when PROGRESS.md is audited.

The resolution is mechanical: append `_alt` (or a more precise disambiguating qualifier such as `_field6_v2`, `_by_player`) to the new proposal. But the correct prevention is a pre-submission grep.

**Why**: two instances in separate batches, each requiring a one-function re-fix:
- 0x080ff4f0, batch ~8 (2026-05-02): proposed `reset_card_list_scene_state` already live on 0x080fe2b4; caught by fixer during Ghidra rename; renamed to `reset_card_list_scene_state_alt`.
- 0x08034020, batch #20 #14 (2026-05-08): proposed `count_hand_cards_by_field6` already assigned to 0x08033e70 in the same batch (different memory offsets: 0x1c/0x5d0 vs 0x14/0x418); caught during fixer PROGRESS.md audit; renamed to `count_hand_cards_by_field6_alt`.

**How to apply**:
- executor: after drafting `proposed_name`, run `grep -r "<proposed_name>" doc/dev/eval/PROGRESS.md` (and optionally `naming-proposals.csv`) before finalising the proposal. If a match exists, add a disambiguating qualifier derived from the structural difference (e.g. different data offsets, different field dimension, different player scope) rather than a bare `_alt`.
- reviewer: when evaluating R1, also check whether the proposed name appears in PROGRESS.md named list. A collision is an R1 deduction (name uniqueness is part of the naming constraint).
- fixer: when a collision is discovered at Ghidra rename time, derive the qualifier from the asm diff (compare offsets, loop bounds, callee used) rather than using a bare `_alt`; update PROGRESS.md named column and CSV accordingly.

**First observed**: scope=0x080ff4f0, date=2026-05-02
**Re-confirmed**: scope=0x08034020, date=2026-05-08
**Re-confirmed**: scope=0x080a5498, date=2026-05-08 — batch #21: proposed `check_equip_slot_pair_can_activate` collided with 0x080a533c (named in same campaign batch #19); both functions check equip-slot activation eligibility via different traversal paths; resolution: append `_v2` or a structural qualifier distinguishing the two traversal strategies. Three-instance pattern confirms executor pre-submission grep is not being applied consistently; reviewer must now treat name-collision check as an R1 gating step.
**Re-confirmed**: scope=0x080c00f0, date=2026-05-09 — batch #24: executor initially proposed `draw_card_name_label_to_vram` which collided with an existing live name; self-corrected to `draw_card_name_to_bg_tile_vram` after grepping PROGRESS.md; confirms the pre-submission grep is effective when applied, but requires deliberate execution on every proposal.
**Re-confirmed**: scope=0x080a02e8, date=2026-05-16 — batch #65: executor proposed `advance_display_slot_if_zone_active` which was already the live name of 0x080a02a0 (landed in batch #64 the same session); the naming eval for 0x080a02e8 only flagged R3 (missing r4 callsite asm) and PASSED without catching the name collision — fixer discovered it post-PASSED during CSV audit and renamed to `advance_effect_card_slot_display_if_zone_active`; fifth instance confirms the pre-submission grep is systematically skipped.
**Re-confirmed**: scope=0x080aeeb0, date=2026-05-17 — batch #99: executor proposed a name from the same name family as 0x080af070 (already live); R1 did not catch it during review; detected only when fixer attempted Ghidra rename and found the symbol occupied; resolution: add disambiguating qualifier derived from the structural difference between the two functions. Sixth instance.
**Re-confirmed**: scope=0x08051e94, date=2026-05-21 (batch #126, Phase 3) — executor proposed `check_equip_slot_eligible_by_opposite_side_and_prereqs` which was already the live name of 0x08051614 (committed in batch #125 the previous batch). Both functions are members of the large equip-eligibility cluster (30+ siblings spanning multiple batches); the collision occurred because executor did not grep PROGRESS.md before proposing a qualifier in a high-density sibling cluster. **Sub-rule extension for large sibling clusters**: when working within a cluster spanning ≥2 batches, executor MUST enumerate already-named cluster members at batch start (grep PROGRESS.md for the cluster prefix, e.g. `check_equip_slot_eligible_`) and review all existing qualifiers before proposing any new qualifier for the current batch. Seventh instance; first in Phase 3.
