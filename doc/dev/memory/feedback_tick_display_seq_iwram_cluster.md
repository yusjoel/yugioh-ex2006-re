---
name: tick-display-seq-iwram-frame-driven-state-machine-naming-cluster
description: "IWRAM state machine functions with ldr-DAT void param + pop{r0};bx r0 void return + step_lock/step_counter writes should be named tick_<event_noun>_display_seq; event_noun derived from callee names or dispatch op_code."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 6b8ae6d0-6ee9-4299-ad3c-46cb07a909c4
---

A recurring GBA display-sequencer pattern produces functionally identical frame-driven state machine functions. When all four fingerprints below are present, the naming format is `tick_<event_noun>_display_seq`:

1. **Void parameter**: entry instruction is `ldr r0, DAT_xxx` (hardcoded IWRAM base address overwriting r0 before any use) — R3 must be void.
2. **Void return**: exit is `pop {...}; pop {r0}; bx r0` (Pattern B tail-jump, r4_exit_mechanism_voids_return) — R4 must be void.
3. **Step machine writes**: body writes `[base+0x80c] = 0` (step_lock clear) and `[base+0x810] += 1` (step_counter increment), often alongside event-specific callee calls.
4. **Function name format**: `tick_<event_noun>_display_seq` where `event_noun` is derived from the display event being sequenced (e.g. `hand_zone_insert`, `equip_link`, `zone_card_remove`, `player_hand_shuffle`, `card_flip_reveal`).

The `event_noun` is derived from:
- Named callees within the function body (preferred — e.g. `shuffle_player_hand_list` → `player_hand_shuffle`)
- The dispatch op_code or zone-type constant used to select this tick function

**Why**: batch #72 established 8 instances of this pattern (0x0803d478 + 0x0803de90 + 0x0803e474 + 0x0803ccac + 0x0803f89c + 0x080400a8 + 0x0804029c + 0x08040894), all first-shot 45/45. Batch #73 confirmed 7 more instances (0x0803caec + 0x0803e0c4 + 0x080404c4 + 0x080410c4 + 0x08040ebc + 0x080422c4 + 0x08041ef0), again all PASSED.

**How to apply**:
- executor: when encountering a function whose entry is `ldr r0, DAT_xxx` (IWRAM base) and exit is `pop{...};pop{r0};bx r0`, immediately check for step_lock/step_counter writes to confirm the pattern; then derive `event_noun` from callee names; name as `tick_<event_noun>_display_seq`; set R3=void and R4=void.
- reviewer: if these four fingerprints are all present but the name does not follow `tick_*_display_seq`, dock R1. If R3/R4 are not void despite the fingerprints, dock accordingly.
- fixer: rename to `tick_<event_noun>_display_seq`; confirm R3 void (ldr-DAT clobber) and R4 void (pop{r0};bx r0 Pattern B).

**First observed**: scope=batch-72 (0x0803d478 + 7 siblings), date=2026-05-16
**Re-confirmed**: scope=batch-73 (0x0803caec + 0x0803e0c4 + 0x080404c4 + 0x080410c4 + 0x08040ebc + 0x080422c4 + 0x08041ef0), date=2026-05-16
