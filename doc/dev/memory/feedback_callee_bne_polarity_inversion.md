---
name: callee-driven-bne-polarity-inversion-skip-when-nonzero-means-function-processes-the-zero-case
description: "After `bl predicate; bne LAB_skip`, the function processes slots/items where the predicate returns 0, NOT where it returns nonzero; executor must narrate the passing condition, not the callee's true-condition."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: b226875b-c174-49b3-ac79-3370bfeffd1b
---

When a function calls a boolean predicate and then uses `bne LAB_skip` to gate the remainder of the loop body, the branch-taken direction is "skip when nonzero". This means the function's main logic executes only for items where the predicate returns **0 (false/zero)**. Executor's recurring error: reading `check_slot_palette_nonzero` → `bne skip` and then writing plate prose like "skip inactive (palette==0) slots, process active (palette!=0) slots" — but the `bne` does the opposite: it **skips** when nonzero (active), and **falls through** to process when zero (empty).

The inversion propagates into three places simultaneously:
1. **Plate prose** — narrates the passing condition backwards (says "active" instead of "empty")
2. **Function name** — uses `_active_` or `count_active_` when the domain semantic is `_empty_`
3. **Return-value interpretation** — if the loop counts only the passing items, the count is of the empty/zero-case items, not the active ones

**Rule**: After any `bl predicate; bne LAB_skip` pattern, explicitly write the passing case as "predicate returns 0 → fall through → process." Never write "predicate returns 1 → process." Verify the callee's name matches the branch direction: `check_slot_palette_nonzero` returning nonzero → bne skips → function processes palette==0 slots.

**Why**: In batch #42, three sibling functions in the monster-slot scanning cluster all required extra iterations due to this inversion:
- 0x080adf40: plate stated active/inactive logic inverted (v1→v2, R2 fix)
- 0x080ade48: plate active/inactive inverted (v1→v2), then name `_active_` semantically wrong after plate was fixed (v2→v3)
- 0x080ade8c: same root plus compounding errors in beq direction and return type (v1→v4, 4 iterations total)

**How to apply**:
- executor: After writing any `bl P; bne LAB_skip` analysis, re-read the plate and confirm every occurrence of "process" refers to the **zero-return** case of the predicate. Self-check: does the callee name contain a positive word (nonzero/active/valid)? If yes, the bne skips those — the function processes the opposite case.
- reviewer: Grep plate for callee name (e.g. `check_slot_palette_nonzero`) and verify that the plate's subject matches the branch-not-taken direction. If the plate says "process nonzero" when bne follows, R2=0.
- fixer: When renaming, strip any `_active_` qualifier that was derived from a misread bne; trace the predicate name and replace with the antonym qualifier (`_empty_`, `_inactive_`, `_zero_`).

**First observed**: scope=0x080adf40, date=2026-05-13
**Re-confirmed**: scope=0x080ade48, date=2026-05-13
**Re-confirmed**: scope=0x080ade8c, date=2026-05-13
**Re-confirmed**: scope=0x0802ec3c (batch #75), date=2026-05-16
**Re-confirmed**: scope=0x08047990, date=2026-05-16 (batch #84) — check_card_equip_eligible_for_slot: plate described the beq branch direction inverted; function processes slots where the equip predicate returns 0 (not eligible) rather than 1 (eligible); beq falls through on zero, bne would skip; plate prose said "process eligible" but asm confirms opposite. R2=0; fix required inverting the path description and adjusting qualifier from _eligible_ to _ineligible_ or restructuring the narrative around the zero-return path.
