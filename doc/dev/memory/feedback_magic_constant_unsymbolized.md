---
name: Non-trivial magic constants and implicit cmp values must be symbolized in plate comment Constants block
description: Every non-obvious literal in the function body (cmp operands, enum bit-flags, computed constants) must appear in the plate comment Constants: block with a domain name; unlisted constants trigger R6 deductions.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
Any literal value in a function that is not a trivially obvious small integer (0, 1, 2) must be given a symbolic name in the `Constants:` block of the plate comment. This covers three common failure modes:

1. **Named enum bit-flags used as cmp/and operands** (e.g. `0x40`, `0x80` as zone-state flags) — these must be given names like `ZONE_FLAG_OCCUPIED=0x40`, not left as bare hex.

2. **Computed/implicit cmp values** — when a constant is derived from `base - offset` in source (e.g. 0x172f - 0xf9 = 0x1636) but only the final result 0x1636 appears in the asm `cmp` instruction, the executor must back-derive the semantic identity (e.g. `CARD_ID_EXODIA_HEAD=0x1636`) and list it. Leaving the implicit operand unnamed is the same failure as leaving an explicit constant unnamed.

3. **Upper-bound / domain-range literals** — literals that encode the size of an array, the max index of a slot pool, or a format-code ceiling (e.g. `0x3b` = format count - 1) must be named with context (e.g. `CARD_FORMAT_MAX=0x3b`, `ZONE_SLOT_COUNT=10`).

The `oam-attr-magic-constant-naming` feedback covers the specific case of OAM/IO register bit-fields; this feedback covers the general case across all function domains.

**Why**:
- **0x08105784** (`render_card_format_bitmap`): literals `0x3b` (format range upper bound) and an IWRAM base address were absent from `Constants:` — R6 deducted.
- **0x08030aa4** (card whitelist checker): `cmp` instruction used `0x1636` but the semantically meaningful constant is `CARD_ID_EXODIA_HEAD`; the value is implicitly derived as `0x172f - 0xf9`; executor left 0x1636 unnamed and also omitted the other two whitelist IDs 0x172f and 0x1809 — R6 deducted.
- **0x0803b618** (zone slot accessor): bit-flags `0x40` and `0x80` used in `cmp` to select a register-write path were not listed in `Constants:` — R6 deducted.

**How to apply**:
- executor: after writing the plate comment, scan every `cmp`, `and`, `orr`, `mov`, `ldr` literal in the function body. For each literal >2 that lacks an obvious meaning, add a `Constants:` line `SYM_NAME=value // explanation`. Pay extra attention to `cmp` operands that may be the tail of a multi-step arithmetic derivation — trace back to the original base to confirm the identity.
- reviewer: if any non-trivial literal in the function body is missing from `Constants:`, deduct R6. Implicit `cmp` operands (values that appear only at a branch, not at the load site) are equally required.
- fixer: add the `Constants:` block lines; for computed values, include a `// = BASE - OFFSET` comment so the derivation is self-documenting.

**First observed**: scope=0x08105784, date=2026-05-02
**Re-confirmed**: scope=0x08030aa4, date=2026-05-07 — implicit cmp constant 0x1636 (= 0x172f - 0xf9) plus two explicit whitelist IDs left unnamed
**Re-confirmed**: scope=0x0803b618, date=2026-05-07 — zone-state bit-flags 0x40 / 0x80 used in cmp path-select left unnamed
**Re-confirmed**: scope=0x0808dab0 + 0x0808da68, date=2026-05-08 — ROM table pointer 0x09e5a128 (effect record array used for binary search) loaded via ldr but absent from Constants: block; ldr-loaded ROM data addresses are non-trivial literals and must be named (e.g. EFFECT_RECORD_TABLE=0x09e5a128)
**Re-confirmed (batch-21 duel-field bulk, 8/20 functions)**: scope=0x080a4af4+0x0809058c+0x0804c05c+0x0803b738+0x080968f4+0x08096864+0x08032d1c+0x080a3d74, date=2026-05-08 — systemic R6 Constants block omission across duel-field region: (a) card_id values without card names from data.md (card_id must be looked up and named, not left as bare hex); (b) EWRAM offsets (e.g. DUEL_ACTIVATION_FLAG_OFFSET=0x1d00, ACTIVE_ZONE_PLAYER_FIELD_OFFSET=0x1d64) without field semantic names; (c) effect/mode flag enumerants (e.g. MODE_ACTIVATABLE, FLAG_ZONE_ACTIVATABLE=0x8, effect_query_flags 0x30) without symbolic names; (d) zone case offsets without field names. Duel-field functions must treat every EWRAM offset, card_id, and flag bit as a non-trivial literal requiring Constants: coverage.
**Re-confirmed**: scope=0x08030bac, date=2026-05-16 (batch #70) — increment_player_chain_counter v1 R6=0: upper-bound constant CHAIN_COUNTER_MAX=0x7f (127, chain_id index upper bound) and wrap sentinel +2 absent from Constants: block; v2 added CHAIN_COUNTER_MAX=0x7f + wrap_start_id=+2 and passed; confirms type-3 upper-bound/domain-range literals must be symbolized even for small-function single-counter logic.
**Re-confirmed**: scope=0x0801bad0, date=2026-05-16 (batch #83) — literal `0xfffffe01` (a large negative-looking mask constant) left unnamed in Constants: block; R6 deducted; fix required naming it as a domain mask (e.g., MASK_FFFFFE01) with field decomposition; confirms that large hex literals, including those that appear as negative-valued masks in unsigned arithmetic, must be symbolized.
