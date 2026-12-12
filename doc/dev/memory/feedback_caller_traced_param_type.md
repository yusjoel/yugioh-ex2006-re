---
name: caller-traced parameter type — resolve unknown params by reading caller setup
description: When a parameter is listed as "unknown" or typed incorrectly, read the caller's argument-construction code to determine the exact type, range, and semantic before writing the proposal.
type: feedback
originSessionId: 27279668-4298-4028-8cf8-003e76f8374d
---
When the executor cannot determine a parameter's type or meaning from the callee alone, the caller's argument-construction sequence is the authoritative source. In practice this means: locate the call site in `asm/all.s`, read the instructions that load each argument register (r0–r3) immediately before the `bl`, and trace the value back to its origin (a return value, a struct field load, a literal, etc.).

Common situations where this is necessary:
- A callee's r0–r3 looks like a generic integer but the caller loads it from a named callee (return value), a table lookup, or a computed stride formula.
- The callee passes the register straight to a sub-callee without inspecting it, making the type invisible from inside the callee.
- The Ghidra decompiler leaves the parameter typed as `int` or `undefined4` with no further annotation.

The resolved parameter must appear in R3 with: type (`s32`/`ptr`/`u16`/…), name, origin (e.g. "return value of `lookup_level_glyph_index`"), and range or usage note (e.g. "[0..12]" or "directly forwarded to `write_tile_row_to_vram` r3").

**Why**: Two functions in back-to-back batches lost R3 points for leaving a parameter as "unknown" or incorrectly typed, and were only promoted after the executor re-read the caller's setup:
- 0x0801d830 (`render_card_level_text_to_buf`): r0 initially described as `card_index`; caller showed it was `level_index` [0..12] (return value of `lookup_level_glyph_index`).
- 0x080ee010 (`load_pack_tile_and_map_to_vram`): r3 left as "unknown"; caller showed it was `tile_map_struct_ptr` passed straight through to the inner loop callee.

**How to apply**:
- executor: whenever a parameter register is "unknown" or typed as a bare integer with no note — pause, find the call site in `asm/all.s`, read the 5–10 instructions before `bl <addr>`, and document what you find. Do not submit a proposal with any parameter left as "unknown".
- reviewer: if R3 contains any parameter with type "unknown", "undefined", or a bare numeric type with no semantic note — deduct R3 to 0 regardless of other quality; request caller-trace before re-review.
- fixer: no special action; the loop naturally forces re-execution when R3 fails.

**First observed**: scope=0x0801d830, date=2026-05-02
**Re-confirmed**: scope=0x080ee010, date=2026-05-02
**Re-confirmed**: scope=0x08033bf4, date=2026-05-08 — r0 initially labeled `card_id [0..0x1fff]`; caller trace revealed `lsrs r0,r0,#0x1f` (bit31 extraction) → actual type `player_id [0..1]`, requiring function name change to `find_first_available_monster_slot_for_player`; name suffix `_for_player` added to signal single-player-id parameter.
**Re-confirmed**: scope=0x08034a58, date=2026-05-08 — batch #22; r2 described as "role unclear" without a caller trace; reviewer deducted R3; fix required reading caller asm to determine r2 type, range, and semantic origin. Pattern is identical to prior cases: executor submitted without exhausting the caller-trace step for an ambiguous parameter.
**Re-confirmed**: scope=batch-28 (0x080bf2d0 + 0x080f609c + 0x080f6adc + 0x080f64dc + 0x080f6ccc), date=2026-05-09 — 5 of 6 NEEDS_FIX functions in batch #28 failed R3 due to skipped caller-trace; all fixed after executor read caller arg-construction sequences. 55% failure rate within a single batch is the highest observed concentration; reinforces mandatory caller-trace before submission.
**Re-confirmed**: scope=batch-40 (0x0808f3b0 + 0x08046bd0 + 0x08047218), date=2026-05-10 — 3 of 4 NEEDS_FIX functions in batch #40 (20 fn batch, 16 first-shot PASSED) failed R3 with placeholder/vague param names: 0x0808f3b0 used `state_param_a/b`, 0x08046bd0 used `packed_param`, 0x08047218 left multiple registers without caller-trace evidence. All resolved after fixer iter 2 by reading caller arg-construction. Pattern: even in high first-shot-pass batches, the residual NEEDS_FIX cases concentrate on this single failure mode (caller-trace skipped for ambiguous params). Sub-rule reinforcement: `state_param_a/b/c` letter-suffixed placeholder names are equivalent to "unknown" — they signal the executor declined to trace; reviewer must deduct R3.
**Re-confirmed (indeg=0 fallback sub-rule, batch #110)**: scope=0x080f5af8, date=2026-05-20 — function `blend_palette_entries_with_factor`; indeg=0 (no static callsite reachable); R3 v1 listed r3 as "具体含义待确认" — equivalent to "unknown". Fix: when callsite trace is impossible (indeg=0 or fn-ptr only), the fallback is body-static-derivation: read every instruction that consumes the parameter register and reconstruct its type and range from the mechanical operations (bit-masks, shifts, arithmetic). In this case r3 bits[31:16] are used as a Q16 fixed-point base in a multiply path, derivable entirely from the body's `lsrs`/`muls` sequence. Sub-rule: "indeg=0" is NOT a valid excuse for leaving a parameter as "待确认"; it changes the method (caller-trace → body-static-derivation) but not the obligation to resolve the parameter before submitting.

**Re-confirmed ("由 callee 决定" placeholder — batch#192)**: scope=0x080dddb4, date=2026-05-31 — pack-scene pixel transform cluster. Executor wrote r0 description as "由 callee 决定" (determined by callee) — a placeholder equivalent to "unknown". Actual source: body contains `ldr rN, [DWORD_fn_table]` loading a function-table pointer; r0 is the fn_table_ptr loaded internally. The "由 callee 决定" phrasing is a hallmark of the executor declining to trace — it describes the output of a callee rather than the input to the current function. The correct R3 form must identify the TYPE and SOURCE of r0 from the current function's own entry or body (here: r0 = fn_table_ptr from internal ldr). **Rule extension**: any parameter entry containing phrases like "由 callee 决定" / "取决于子函数" / "dependent on callee return" is treated as an "unknown" placeholder violation and requires the same remediation as explicit "unknown" labels — trace the parameter from the function's own asm before submitting.
