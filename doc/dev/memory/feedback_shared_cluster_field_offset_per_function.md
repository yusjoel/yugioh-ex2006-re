---
name: shared-cluster-field-offset-must-be-per-function-verified
description: "In a large sibling cluster sharing a common base address, every field offset used in str/ldr must be read from the function's own DAT pool — never copied from a sibling's proposal."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 50af281a-573b-41ee-9199-692ca2f3bfc2
---

When a cluster of functions all share the same EWRAM base address (e.g., 0x0201bcc0 for the tick_*_display_seq cluster), the per-function field offsets differ. Executor's recurring failure: assume that because sibling A writes [base+0x810], sibling B — which also touches the same base — also uses 0x810. The offsets are loaded from individual DAT pool entries (DAT_xxxxxxxx: .word 0xNNNN) that differ per function. In this cluster, the two critical fields are:

- [base+0x810]: step counter (monotonically incremented by +1 each frame tick)
- [base+0x80c]: state flag (cleared to 0 to signal sequence completion)

Conflating 0x80c with 0x810 — or omitting the [+0x80c]:=0 write entirely — caused 9/11 NEEDS_FIX in batch #75. Specific failure modes observed:
- Writing 0x810 in both the Side effects and Constants blocks when the function's DAT pool actually contains 0x80c
- Describing the [+0x80c] write as "step counter" (wrong semantic) instead of "state flag clear"
- Completely omitting the [+0x80c]:=0 write because it was not visible in the sibling's template

**Why**: Two batches of failures across the same dispatcher hub (FUN_0803be4c callees):
- Batch #74: 0x08040d14 (wrote sibling offset 0x1d38, own DAT=0x0000080c); 0x08042544 v1 wrote 0x814 instead of 0x80c, missing [+0x10dc] and [+0x2c] writes entirely
- Batch #75 (9 functions): 0x0804074c, 0x08040b4c, 0x0803c564, 0x08040968, 0x08041768, 0x08041b70, 0x0803f580, 0x08041790 — all conflated 0x80c/0x810 in R5 Side effects or R6 Constants

**How to apply**:
- executor: For every str/ldr involving the shared base, execute three steps: (a) identify the DAT label that loaded the offset (e.g., `ldr r3, DAT_08040d24`), (b) read the .word value at that DAT address, (c) confirm the final write target = base + that .word value. Do not reuse offset values from a sibling's proposal. In the tick_*_display_seq cluster specifically: after locating [+0x810] and [+0x80c] accesses, label them correctly (step_counter vs state_flag) based on whether the write is +1 increment or :=0 clear.
- reviewer: When reviewing any function whose base address matches a known cluster (e.g., 0x0201bcc0), grep the function's own asm for `DAT_xxxxxxxx: .word` entries adjacent to the str instructions and verify each offset in R5 and R6 Constants matches the function's own DAT pool values, not a sibling's.
- fixer: After a field-offset correction, also check whether the semantic label in the plate comment matches (step_counter=+1 increments, state_flag=cleared to 0). Correct both the hex value and the label simultaneously.

**First observed**: scope=0x08040d14+0x08042544 (batch #74), date=2026-05-16
**Re-confirmed**: scope=0x0804074c+0x08040b4c+0x0803c564+0x08040968+0x08041768+0x08041b70+0x0803f580+0x08041790 (batch #75, 9 functions), date=2026-05-16
**Re-confirmed (Constants block value copy — pixel-transform cluster, batch#192)**: scope=0x080ddad8 + 0x080ddb64, date=2026-05-31 — `scale_pixel_brightness` and `scale_pixel_saturation` are siblings of `rotate_pixel_hue_in_buffer`. Both scale functions copied HUE_CYCLE=0x168 from the rotate sibling's Constants block into their own Constants blocks, even though neither scale function uses the hue rotation operation or the 0x168 constant. The correct Constants entry for each scale function is BRIGHT_FULL / SAT_FULL = 0x100 (the 100% saturation/brightness sentinel from the function's own `cmp #0x100` instruction). **Rule extension to Constants VALUES**: the per-function verification rule applies to Constants block value semantics, not only to field offsets. A sibling's Constants block value (HUE_CYCLE=0x168) is not a valid source for a different sibling's Constants entry even when the functions are in the same pixel-transform cluster. The rule is now: **every entry in the Constants block must be derived from the CURRENT function's own asm literals (cmp #N, movs #N, lsls #N) — never copied or inherited from a sibling's proposal**. This extends the original rule (field offset per-function verification) to cover symbolic constant values, confirming the same mechanical error (template copy without per-function verification) can corrupt either offsets or semantic constants.
