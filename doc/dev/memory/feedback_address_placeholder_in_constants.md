---
name: Address placeholder in plate Constants block is R6 violation
description: Constants blocks that contain "xx"/"NN"/"??" address wildcards instead of resolved literals (or explicit static-unknown notes) cause R6=0; executor must resolve all address arithmetic before submitting.
type: feedback
originSessionId: 143fa6ef-2082-438c-b8f7-9c93d842bbc2
---
A plate comment Constants block that writes `0x0986_75xx` or `0x0a??` as a stand-in for "some address in this family" is an incomplete data item treated as a fact. Reviewers deduct R6 to 0 on sight because the block is meant to be a lookup table of resolved symbolic values, not a research placeholder.

Two distinct root causes produce the same symptom:

| Cause | Example | Fix |
|-------|---------|-----|
| Runtime-indexed family: base is known, index is caller-supplied | `0x09867500 + N*stride` (pack banner atlas, N unknown) | Write `PACK_BANNER_ATLAS_BASE = 0x09867500` + note "element stride TBD at runtime" |
| Static arithmetic not carried out: intermediate constant is in a DAT literal, final value requires subtraction/addition | `DAT=0x0a1b, subs #0x17 -> 0x0a04` (card list EWRAM offset) | Carry out `0x0a1b - 0x17 = 0x0a04` statically; write `Y_ADJ_OFFSET = 0x0a04` |

In both cases the executor stopped short of the final resolved value and used a wildcard. The correct forms are:
- Fully resolved: `CONSTANT_NAME = 0xNNNNNNNN`
- Genuinely runtime-only: `CONSTANT_NAME = BASE + runtime_index (base 0xXXXXXXXX, stride 0xYY)`

**Why**: four functions across two batches produced R6=0 for this same error:

- **0x080c9030** (`tick_campaign_banner_slide_state_machine`, batch #29): Constants block wrote `0x098675xx` for pack banner atlas address family; reviewer required either the complete known address or a "base + runtime_index" annotation.
- **0x080d05e4** (`render_card_list_oam_row_by_pack_slot`, batch #32): wrote `0x0a??` for a card-list EWRAM Y-adjust offset; fix traced `DAT_080d0638 = 0x0a1b`, then `subs #0x17` to reach `Y_ADJ_OFFSET = 0x0a04`.
- **0x080ce2f4** (`render_card_list_oam_row_by_type_icon`, batch #32): same `0x0a??` wildcard; fix traced `DAT_080ce3e4 = 0x00000a04` directly — no arithmetic needed.
- **0x080cd0dc** (`render_card_list_oam_row_by_cost_bar`, batch #32): same `0x0a??` wildcard; fix traced `DAT_080cd130 = 0x0a1b`, `subs #0x17` -> `Y_ADJUST_OFFSET = 0x0a04`.

**How to apply**:
- executor: before submitting, scan the Constants block for any character in {`x`, `?`, `N`, `#`} used as a hex-digit placeholder; for each hit, either (a) trace the DAT literal through any arithmetic to produce the resolved constant, or (b) write a runtime-index annotation with an explicit base address.
- reviewer: any Constants entry containing `xx`, `??`, `NN`, or similar wildcard digit → R6=0 immediately; request that executor trace DAT arithmetic or supply a proper "base + runtime_index" form.
- fixer: locate the DAT label in asm/all.s, read its `.word` value, apply any `adds`/`subs`/`lsls` transforms in the function body, and write the final result into the Constants block.

**First observed**: scope=0x080c9030, date=2026-05-09
**Re-confirmed**: scope=0x080d05e4 + 0x080ce2f4 + 0x080cd0dc (batch #32), date=2026-05-10
**Re-confirmed (batch #78)**: scope=0x0802d1a0, date=2026-05-16 — Constants block wrote `opponent_top_tilemap_base = 0x??` (unresolved wildcard); executor stopped before tracing the DAT literal through tilemap base arithmetic; fix required: read the DAT value for the tilemap base and compute the final resolved address before submitting.
**Re-confirmed (batch #135, bare-card-id-placeholder sub-rule)**: scope=0x0805f784, date=2026-05-23 — Constants block wrote `CARD_ID_0x1694` using the raw hex address as the symbol name instead of the resolved card name from doc/dev/data.md. This is a special form of placeholder: the literal value is present (0x1694 is a valid card icid) but the symbol remains a bare hex label rather than a resolved semantic name. Sub-rule: any Constants block entry of the form `CARD_ID_0x<hex>` or `card_<hex>_<anything>` is an address-placeholder violation; executor must cross-reference doc/dev/data.md for the card name and write `<CARD_NAME>_ICID = 0x<hex>` (e.g., `DARK_MAGICIAN_ICID = 0x1694`). Distinct from bare-card-id-in-name (R1 violation about the function name itself) — this sub-rule applies to the Constants block symbol names.
**Re-confirmed (batch #156, bare-? sub-rule)**: scope=multiple tick_* equip-phase functions (0x08097114 region), date=2026-05-29 — Constants block entries contained bare `?` as a value placeholder (e.g. `CONSTANT_NAME = 0x14be?` or `VALUE = ?`). A bare `?` is a placeholder-digit violation identical to `xx`/`NN` — it signals that the executor stopped before resolving the arithmetic. **New bare-? sub-rule**: any `?` character appearing in a Constants block value field (whether trailing after partial hex, standalone, or mid-formula) triggers R6=0 immediately. The fix is identical to other placeholder forms: trace the DAT literal through any arithmetic to the resolved value, or write `BASE + runtime_index (base 0xXXXXXXXX)` if genuinely runtime-determined. Note: this co-occurred in batch #156 with an arithmetic error (0x17be written instead of the asm-verified 0x14be), confirming that unverified arithmetic is the root cause of both `?` placeholders and wrong constants — mandatory python verification prevents both.

**Re-confirmed (batch #144, formula-TBD sub-rule)**: scope=0x0806b31c, date=2026-05-23 — Constants block wrote `LP_CHAIN_ENTRY_SIZE = formula TBD` as a placeholder for a derivation that the executor could not complete at submission time. The word "TBD" is a different surface form of the same placeholder violation: the symbol name is present but the value is deferred. Sub-rule: any Constants block entry whose value field contains a word from the set {`TBD`, `TODO`, `unknown`, `pending`, `see comments`, `formula TBD`, `runtime unknown`} is an address-placeholder violation regardless of whether the symbol name looks complete. Executor encountering an unresolvable derivation at submission time must instead write `raw literal DWORD_<ADDR>=0x<value>` (reading the DAT value directly from the literal pool without performing the derivation) or `CONSTANT_NAME = BASE + runtime_index (base 0xXXXXXXXX, stride 0xYY)` if the value is genuinely runtime-determined. A deferred "formula TBD" form is never acceptable — the reviewer has no way to verify what the executor intended.
**Re-confirmed (batch #170, bare-? co-occurring with arithmetic error — 2 instances)**: scope=0x0810d04c + 0x0810d4b4, date=2026-05-29 — sound engine channel init cluster. Both functions: Constants block contained bare `?` in value fields alongside wrong numeric values (POS_OFF=`?` at 0x0810d04c; ENTRY_STRIDE formula containing `?` at 0x0810d4b4). This is the third batch (#156 first, #170 second among deduplicated batches) where bare `?` co-occurs with an arithmetic error in the same function. **Correlation pattern confirmed**: unverified hand-calculation produces BOTH the wrong value AND a `?` placeholder as outputs of the same underlying failure mode — the executor is uncertain, stops before python-verifying, and marks uncertainty with `?` while simultaneously writing a wrong numeric guess. The fix is identical: mandatory python verification eliminates both symptoms at once. Prevention: any `?` in a Constants block value is not merely a formatting error — it is a signal that python verification was skipped; treat it as a mandatory python-verify trigger. If the value cannot be resolved statically, write `BASE + runtime_index (base 0xXXXXXXXX)` — never leave a `?`.
