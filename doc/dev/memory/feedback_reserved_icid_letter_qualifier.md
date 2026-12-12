---
name: reserved-icid-stubs-use-reserved-icid-letter-sequential-qualifier
description: "When a case-stub's hard-coded icid constant maps to cid=0xFFFF (card not released in-game), name it _reserved_icid_<letter> with letters assigned sequentially in ascending address order within the stub cluster."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: b226875b-c174-49b3-ac79-3370bfeffd1b
---

Equip-activation scan clusters contain case stubs that pass a fixed icid (internal card id) constant to a shared callee. When the icid-to-cid lookup returns 0xFFFF, the card is a placeholder not present in the release ROM card pool. These stubs have no semantic card name to use as a qualifier (unlike named siblings such as `_limiter_removal` or `_karate_man`).

The correct qualifier is `_reserved_icid_<letter>` where the letter (a, b, c, d, ...) is assigned by ascending ROM address within the same stub cluster. This preserves the sibling ordering visible in the disassembly and avoids inventing a card name that does not exist.

The qualifier prefix `reserved_icid` distinguishes this from numbered-index-sibling-cluster (integers only, fully symmetric) and from named-card stubs (which use the card semantic name from doc/dev/data.md).

**Why**: Four stubs across two consecutive batches (#50-#51) used this pattern: `scan_monster_zone_for_equip_activation_reserved_icid_a` (0x0809f85c, icid=0x1069), `..._b` (0x0809f86c, icid=0x1069 variant), `..._c` (0x0809f88c, icid=0x1147), `scan_monster_zone_slots_for_equip_activation_reserved_icid_d` (0x0809caa4, icid=0x11cf). All 4 passed first-shot at 45/45.

**How to apply**:
- executor: When a case-stub loads a fixed icid constant and the corresponding cid resolves to 0xFFFF via the icid table, use `_reserved_icid_<next_letter>` as the qualifier; assign letters a/b/c/... in ascending ROM address order across the cluster; do NOT invent a card name or use `_0xNNNN` hex form.
- reviewer: If a stub's icid maps to cid=0xFFFF and the proposal uses `_reserved_icid_<letter>`, accept this as valid R1 form; the letter assignment should be consistent with sibling address ordering.
- fixer: Verify icid-to-cid resolution via the icid table (typically a word-pair table in ROM); confirm cid=0xFFFF before accepting the `_reserved_icid_` prefix.

**First observed**: scope=0x0809f85c+0x0809f86c (batch #50), date=2026-05-14
**Re-confirmed**: scope=0x0809f88c+0x0809caa4 (batch #51), date=2026-05-15
