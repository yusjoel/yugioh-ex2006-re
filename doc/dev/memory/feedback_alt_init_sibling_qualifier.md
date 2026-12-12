---
name: _alt and _init qualifiers for sibling variant functions sharing the same semantic operation
description: When two sibling functions perform the same logical operation but differ in resource path, initialization state, or entry precondition, use _alt (variant with different resource path) or _init (entry-point / reset-state variant) as qualifier; prioritize semantic words when available, fall back to _alt/_init only when no more precise term exists.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
GBA ROM equip/field logic frequently has pairs of sibling functions that perform the same scan or check operation but target different starting states or resource paths. When no precise semantic qualifier exists (such as a specific resource name or a mode enum value), the canonical qualifiers are:

- `_init` — the variant that resets or initializes the scan state before performing the operation (entry-point form)
- `_alt` — the variant that uses an alternative resource path, different parameter set, or higher-parameterization form of the same operation

**Priority order for qualifier selection**:
1. Precise semantic term from domain (`_by_card_id`, `_by_set_code`, `_for_ai`)
2. Memory region / resource path (`_from_file`, `_obj_vram`, `_bg_vram`)
3. State indicator (`_init` for reset-before-scan, `_guarded` for skip-flag form)
4. `_alt` as last resort when no distinguishing semantic word exists

`_alt` should NOT be used if the two functions differ only in an integer index (use the index directly) or if a domain term clearly describes the difference.

**Why**: Two recurring fixes in batch #19: 0x080a3a80 `scan_activatable_equip_slots_init` vs 0x080a3d0c `scan_activatable_equip_slots_alt` — the _init form resets state before scanning; the _alt form is the scan variant after initialization. Earlier in campaign-3 batch: 0x08013578 `setup_demo_sprite_entry` vs 0x08013680 `setup_demo_sprite_entry_alt` — the _alt version uses `demo_id` to address a different resource path. In both cases _alt/_init were accepted by reviewer as R1-compliant after confirming no better semantic word was available.

**How to apply**:
- executor: when drafting a sibling pair, first attempt to name the distinguishing factor precisely; only use `_alt` after exhausting semantic options. Use `_init` specifically when the variant performs state reset prior to the core operation.
- reviewer: `_alt` and `_init` are R1-compliant qualifiers for sibling functions; do not deduct R1 solely because these qualifiers appear "vague" — verify no more precise term is available first.
- fixer: if a proposal uses sequence suffixes (`_a`, `_b`, `_2`) for a sibling pair, check whether `_alt` or `_init` applies before accepting.

**First observed**: scope=0x08013578 + 0x08013680, date=2026-05-05 — `setup_demo_sprite_entry` vs `_alt` (pool entry `alt-qualifier-for-variant-sibling`, campaign-3 batch)
**Re-confirmed**: scope=0x080a3a80 + 0x080a3d0c, date=2026-05-08 — `scan_activatable_equip_slots_init` vs `scan_activatable_equip_slots_alt` (batch #19); also 0x080a533c (`check_equip_slot_pair_can_activate`) vs 0x080a57b8 (`_alt`) same batch
**Re-confirmed**: scope=0x080d1bb4 + 0x080d2a08, date=2026-05-10 — `dispatch_zone_card_anim_by_type` vs `dispatch_zone_card_anim_by_type_alt` (batch #34); `_alt` distinguishes gDuelCtx row offset variant (+0x2f56/58 vs +0x2f53/54), accepted by reviewer as R1-compliant after confirming no more precise semantic word was available.
