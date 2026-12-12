---
name: Bare hex card_id in function name must be replaced with card semantic name from data.md
description: When a proposed name contains a raw hex card_id (e.g., 0x12be, 0x1332), executor must look up doc/dev/data.md (or the canonical card list) to substitute the card's semantic name before submitting; bare hex ids in names are R1 violations.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
GBA Yu-Gi-Oh ROM functions that check, activate, or query specific cards are often initially named with the raw card_id literal (e.g., `check_equip_card_0x12be_present`). This is an R1 violation because the name contains an opaque numeric constant where a semantic word is available. The ROM's `doc/dev/data.md` file (or the card-data CSV exported by `tools/export_card_data.py`) maps every `card_id` to a card name, providing a free anchor to substitute the bare hex with a readable semantic qualifier.

**Substitution rule**: When the function name prototype would contain `_0xNNNN_` (a 4-digit hex id), consult `doc/dev/data.md` for the matching entry and replace with `_<snake_case_card_name>_`. Examples:
- `0x12be` → Toon World → `_toon_world_`
- `0x1332` → Banisher of the Light → `_banisher_of_light_`

If the card name produces a name longer than ~50 characters, abbreviate using the card's most distinctive noun (e.g., `_banisher_` instead of `_banisher_of_light_`).

**Cluster-mode rule (critical)**: When analysing a sibling cluster where each function selects on a distinct constant card_id, ALL siblings share the same anti-pattern. Do NOT propose names for the whole cluster until you have opened `doc/dev/data.md` once and resolved every card_id in one pass. Submitting N names with `_card_NNNN` placeholders en masse and expecting fixer to clean them up is not acceptable — it wastes an entire review round for every function in the cluster. The correct workflow is: enumerate all card_id constants across the sibling cluster → open data.md once → build a mapping table → substitute all names → then write the proposal batch.

**Why**: The R1 rubric requires `verb_object[_qualifier]` names with semantic words, not raw numerics. Bare hex ids are non-semantic and would be indistinguishable from addresses in a disassembly listing. The card data is always statically available in the repo so there is no excuse for leaving the numeric form in a final proposal.

**How to apply**:
- executor: (1) After forming the initial name draft for any function, self-check: does the name contain any `_0x[0-9a-f]{3,}_` or `_card_[0-9a-f]+` segment? If yes, open `doc/dev/data.md`, find the card_id, replace the segment with the card semantic name before submitting. (2) In sibling-cluster mode, grep the sibling list for all card_id constants first, resolve ALL of them against data.md in one batch, then write names.
- reviewer: if proposed_name matches `.*_0x[0-9a-f]{3,}.*` or `.*_card_[0-9a-f]+.*`, R1=0; require fixer to substitute from data.md.
- fixer: look up the hex id in `doc/dev/data.md`, derive snake_case card name (drop articles "the/of/a", join with underscores), replace the hex segment, re-verify R1 regex `^[a-z][a-z0-9_]+$`.

**First observed**: scope=0x0804af60, date=2026-05-02 (Gravekeeper's Spy, batch #11 — prior pool entry)
**Re-confirmed**: scope=0x08033088, date=2026-05-08 — `check_equip_card_0x12be_present` → `check_toon_world_equip_present` (0x12be = Toon World)
**Re-confirmed**: scope=0x080a3c2c, date=2026-05-08 — `check_equip_card_0x1332_activatable` → `check_banisher_of_light_activatable` (0x1332 = Banisher of the Light)
**Re-confirmed (cluster, 11 functions)**: scope=0x0809eXXX/0x0809fXXX, date=2026-05-13 — batch #49 sibling cluster; executor proposed `_card_NNNN` for all 11 siblings (card_ids 0x137b/0x1450/0x1540/0x19cb/0x154d/0x1451/0x1491/0x1355/0x1775/0x1645/0x1354) without opening data.md; all 11 required iter1 R1 fixes. This is the largest single-batch recurrence (11 vs. previous max 1). Cluster-mode blind spot confirmed: executor explicitly acknowledged card_ids in the proposal text but did not look them up.
**Hard gate validated (batch #50)**: 11/12 batch #49 problems did not recur in batch #50; executor applied data.md lookup upfront before naming. The cluster-mode rule (open data.md once, map all card_ids, then write names) is working. One remaining function (non-card-id issue) was unrelated. Treat batch-#50 validation as proof the gate is effective; continue enforcing.
**Hard gate validated (batch #51)**: Zero bare-card-id violations in batch #51 (20/20 first-shot PASSED). This is the second consecutive clean batch after the batch #49 incident. The gate is confirmed durable.
**Hard gate validated (batch #52)**: Zero bare-card-id violations in batch #52 (20/20 first-shot PASSED, 45/45). Third consecutive clean batch; cluster-mode workflow (16 card_ids resolved in one data.md pass) operating fluently. Gate treated as stable — no further per-batch annotation needed unless a new violation occurs.
