---
name: Numbered-index sibling cluster — qualifier is the integer itself, not a semantic word
description: When N functions are fully symmetric and differ only in a 0..N-1 integer index, the name qualifier is that number directly (bgN, layerN); inventing a semantic word for a bare index is a R1 violation.
type: feedback
originSessionId: 20fa327a-a5e0-466d-8b05-caf014f75c9c
---
When a set of N sibling functions are structurally identical — same algorithm, same register usage, same return-value semantics — and the only difference is a compile-time integer constant (BG channel 0-3, layer 0-1, slot 0-7, etc.), the naming pattern is:

```
<verb>_<object><N>_<scope_qualifier>
```

where `<N>` is the literal integer. Do not invent a semantic word for a bare hardware index.

Examples from this ROM:
- `get_bg0_char_vram_addr`, `get_bg1_char_vram_addr`, `get_bg2_char_vram_addr`, `get_bg3_char_vram_addr`
- `copy_to_bg0_char_tiles`, `copy_to_bg1_char_tiles`, `copy_to_bg2_char_tiles`, `copy_to_bg3_char_tiles`
- `get_bg0_screen_vram_addr` … `get_bg3_screen_vram_addr`

Contrast with the `card-stat-label-drawer-cluster` pattern where siblings differ by a meaningful field name (`atk`, `def`, `level`) — in that case the qualifier IS the field name. The distinguishing question: "Is the differentiator a named concept or a bare ordinal?" Bare ordinal → use the number.

**Why**: batch-2 produced 8 functions across two sub-clusters (get_bg{0..3}_char_vram_addr + copy_to_bg{0..3}_char_tiles). The get_bg{0..3}_screen_vram_addr sub-cluster (0x08014b8c–0x08014bec) was identified in batch-1 as the first observation. Both batches converge on the same rule.

**How to apply**:
- executor: when a group of functions shares the same body structure and only a numeric constant differs, name them `<verb>_<obj>N_<qualifier>` for N in 0..last. Do not alias 0→"primary", 1→"secondary", etc.
- reviewer: if a numbered cluster uses non-numeric qualifiers where bare indices would suffice, deduct R1 (non-idiomatic qualifier choice obscures the symmetric nature).
- fixer: rename the non-numeric qualifier to the literal index number.

**First observed**: scope=0x08014b8c (get_bg0_screen_vram_addr cluster, 4 functions), date=2026-05-05
**Re-confirmed**: scope=0x08014a10 (get_bg0_char_vram_addr cluster, 4 functions) + 0x08014c14 (copy_to_bg0_char_tiles cluster, 4 functions), date=2026-05-05
**Re-confirmed**: scope=0x080eedf8 (get_card_extended_stat_field{5,6,7,9} cluster, 5 siblings with 0x080eeea8 field8), date=2026-05-07 — card domain, field index is bare ordinal not a named concept
**Re-confirmed**: scope=0x080d03b0 + 0x080cceb8 (init_choice_label_vram_case1 + init_choice_label_vram_case8), date=2026-05-08 — state machine case number is the integer qualifier; both functions have identical body structure (zero + init triple of the same VRAM region), differing only in the switch-case index; both passed first-shot as `init_choice_label_vram_caseN`
**Re-confirmed (letter-qualifier variant)**: scope=0x0804c014 (check_card_is_equip_set_c), date=2026-05-08 — set_a / set_b (batch #15) + set_c (batch #20) form a three-element sibling cluster where the only difference is the letter ordinal (a/b/c); the rule extends naturally to letter qualifiers: when siblings differ only in a sequential letter index with no independent semantic meaning, the letter IS the qualifier (set_a, set_b, set_c), not a synonym for a concept. Do not replace _a/_b/_c with semantic words when the letter is the only differentiator.
**Re-confirmed (letter-qualifier OAM step variant)**: scope=0x080c6268 (tick_card_sprite_oam_step_b) + 0x080c6490 (tick_card_sprite_oam_step_c), date=2026-05-09 (batch #26) — step_a (batch #25) + step_b + step_c form a three-phase sequential OAM animation cluster; the phase letter (a/b/c) is the sole differentiator across otherwise-symmetric tick functions. Confirms the letter-qualifier variant applies across domains (equip-set predicates AND OAM animation phase tickers).
**Re-confirmed (letter-qualifier four-element AOB ctx init cluster)**: scope=0x080bc794/0x080c2880/0x080c4ea0/0x080c40e0 (init_aob_ctx_a/b/c/d), date=2026-05-10 (batch #37) — four AOB context initializer siblings named _a/_b/_c/_d, all first-shot PASSED; extends the letter-qualifier variant to a 4-element cluster, confirming the rule scales beyond 3-element sets.
**Re-confirmed (letter-qualifier display step lock trio)**: scope=0x08040c74/0x08040c88/0x08040c9c (clear_display_step_lock_a/b/c), date=2026-05-16 (batch #72) — three micro-stubs (4 instructions each: ldr DAT + movs r1,#0 + str + bx lr) differing only in DAT literal pool address; same target effective address (0x0201c4cc = base+0x80c); letter qualifier _a/_b/_c is the only differentiator; all first-shot 45/45 PASSED. Confirms the letter-qualifier variant applies to sub-4-instruction stubs with identical side-effect targets.
**Re-confirmed (letter-qualifier display step lock d/e/f/g/h)**: scope=0x08040cb0/0x08040cc4/0x08040cd8/0x08040cec/0x08040d00 (clear_display_step_lock_d/e/f/g/h), date=2026-05-16 (batch #73) — five additional micro-stubs in the same cluster; same 4-instruction body structure; letters d through h assigned sequentially by address order; all first-shot 45/45 PASSED. Combined with batch #72 a/b/c = 8-element letter-qualifier cluster, the largest single-cluster demonstration of the letter-qualifier variant to date.
