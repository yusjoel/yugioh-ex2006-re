---
name: plate-path-description-contradicts-asm-facts
description: "Plate prose describing any LAB branch path must be based on a full scan of that path's instructions from LAB entry to convergence — never inferred backward from the path's final outcome."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 50af281a-573b-41ee-9199-692ca2f3bfc2
---

When a function has multiple named LAB paths, executor sometimes infers a path's behavior from its final action (e.g., "clears a state flag") and backwards-concludes the entire path is a "no-op" or "skip branch." This leads to plate descriptions that contradict the actual asm: the path may contain substantial computation, callee calls, or external writes before reaching that final action.

Failure pattern: executor sees that a branch path ends with `strh r0,[r5,#0]` (zeroing a state flag) and writes "this path is a no-op / auxiliary path" without scanning the instructions that precede that store in the same path. Those preceding instructions may include struct lookups, predicate calls, dispatch calls, and counter increments — all of which must appear in both the plate prose and R5 Side effects.

**Why**:
- Batch #74: 0x0803f948 — plate described LAB_0803f998 as "no-op / no operation," but that LAB contained: gDuelFieldSlots zone_slot lookup + check_card_id_is_equip_set_a call + dispatch_card_display_op(0x23) dispatch + step counter increment — 4 substantive operations. Result: R2=0, R5 severe deduction (25/45). Required full plate rewrite in v2.
- Batch #75: 0x0803f580 — state=1 vs state=2 path semantics inverted. Executor described the state=1 path as the "main completion path" when asm showed state=2 was the actual completion branch (writing [+0x80c]:=0). Plate narrated the wrong path as primary, inverting the function's documented behavior.

The two error sub-types:
- Sub-type A (batch #74): path described as "no-op" when it contains real operations
- Sub-type B (batch #75): primary/secondary path roles swapped — wrong path labelled as the completion path

**How to apply**:
- executor: For every LAB label in the function, read all instructions from the LAB entry point to where that path rejoins the main flow or exits. Write the plate description of that path only after this full scan. Do not infer path content from its exit instruction alone. Self-check question: "Did I read every instruction between LAB_X and the next merge/exit?"
- reviewer: When the plate describes a branch path with words like "no-op," "skip," "auxiliary," or "no operation," independently verify by scanning the asm from that LAB's address to its convergence. Any str/strh/bl instruction in that segment that is absent from the plate description is a R2 deduction. Also verify that path state labels (state=1 / state=2) match the actual branch predicate and write targets.
- fixer: When correcting a path description, rewrite the entire plate prose for that path from scratch based on asm re-read. Do not patch individual sentences — the inversion typically causes multiple sentences to be wrong simultaneously.

**First observed**: scope=0x0803f948 (batch #74), date=2026-05-16
**Re-confirmed**: scope=0x0803f580 (batch #75, state=1 vs state=2 path inversion), date=2026-05-16
**Re-confirmed (Phase 4 batch#178 — return-polarity inversion in BOTH plate body and line annotation)**: scope=0x08062640, date=2026-05-30 — plate body stated "effect>4 returns 1" but asm returns 0 in that branch; additionally, a line-44 annotation also stated the wrong polarity independently. Fixer corrected the plate body in the first pass but the residual line-44 annotation persisted, causing the reviewer to catch a second violation in the same function requiring a second fix pass. **New sub-rule (multi-location annotation fix)**: when a path-polarity inversion is present, executor/fixer must search for ALL annotation instances of the wrong polarity across the ENTIRE file (plate body + every line annotation), not only the first occurrence; any annotation line that asserts a conditional outcome must be checked against the asm branch at that line. Sub-type A (path described as wrong outcome) extended: covers not just plate prose but also line-level comments.
