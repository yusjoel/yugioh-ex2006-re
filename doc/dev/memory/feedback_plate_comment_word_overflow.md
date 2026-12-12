---
name: Plate comment exceeding 500-word R2 limit — executor must self-check word count before submit
description: Plate comments over 500 words cause automatic R2 deduction; executor must count or budget each section before submitting.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
The plate comment in a proposal has a hard 500-word ceiling enforced at R2. Exceeding it is a mechanical error that triggers an automatic deduction regardless of content quality. Three common causes:

1. **Verbose side-effect attribution** — prose describing why each write happens rather than just what and where. Side-effect entries should be one clause: `[addr] := value_or_expr // purpose`.
2. **Repeated zone/field prose** — re-explaining the same enum or data layout multiple times across Function:, Params:, and Constants: sections.
3. **Multi-callee init function expansion** — functions in `init_*` / `apply_*` / `load_*` / `tick_*` families that call ≥4 callees tend to overflow when the executor lists per-callee parameter details inline. These functions must enter **compressed mode** immediately: write the plate in 3-sentence form (what the function does, what state it initializes, what it delegates to), without expanding individual callee arguments.

**Budget rule of thumb** (total 500 words across all sections):
- `Function:` — 2-4 sentences, ≤60 words
- `Params:` — one line per param, ≤15 words each
- `Side effects:` — one clause per entry, ≤20 words each
- `Constants:` — one line per constant, `NAME=value // meaning`, ≤12 words each
- Leave no room for mid-analysis reasoning text — that belongs in the proposal body, not the plate.

**Pre-draft callee count gate**: before writing the plate, count distinct `bl` targets in the function body. If ≥4 callees, switch immediately to compressed-mode plate: 3 sentences in `Function:`, no per-callee argument expansion in `Side effects:`, Constants: entries only (no prose). This gate alone eliminates the multi-callee init overflow pattern.

**Self-check step**: after drafting the plate, count words (or estimate: 500 words ≈ 35-40 lines at ~13 words/line). If over budget, compress prose in Side effects: first (highest density source of overrun), then Constants:.

**Why**:
- **0x0803b9f4** (batch #20 #18): plate reached 522 words; the overrun came from verbose zone-type attribution prose duplicated across the side-effect and constants sections.
- **0x080a4490** (batch #20 #18): plate reached 576 words; function has many callee delegations and the executor included full callee descriptions inline rather than just the delegation target address.

**How to apply**:
- executor: (1) count `bl` targets before writing — if ≥4, enter compressed-mode plate immediately. (2) After completing the plate draft, estimate word count. If it exceeds 500, prune Side effects: entries to one-clause form and collapse Constants: to `NAME=value // one-word purpose`. Do NOT include in-line analysis of why a constant has a given value — that goes in the proposal body.
- reviewer: if plate word count is visibly long (>35 dense lines), count it. If >500, deduct R2. Do not accept "the content is high quality" as mitigation — the limit is absolute. Flag multi-callee init functions (≥4 bl) as highest-risk category.
- fixer: shorten the plate in place; move any explanatory prose to the proposal body's analysis section. Resubmit.

**First observed**: scope=0x0803b9f4, date=2026-05-08
**Re-confirmed**: scope=0x080a4490, date=2026-05-08
**Re-confirmed**: scope=0x08015384, date=2026-05-16 (batch #82) — 555-word plate in a scrollbar-context init function (GL/GL_Scrollbar.c cluster); overrun source: verbose per-field commentary in Side effects: and duplicate layout explanation in Constants:; same root cause as prior occurrences.
**Re-confirmed**: scope=0x080f9ca8+6 others, date=2026-05-20 (batch #112) — single-batch record: 7 functions simultaneously (0x080f9ca8/732w, 0x080fae24/545w, 0x080fbea0/553w, 0x080fbf18/820w, 0x080fd3a0/638w, 0x080fd678/625w, 0x080fd890/528w); all in title_ex init / pack scene OAM cluster; root cause: multi-callee init functions (each calling ≥4 callees) where executor expanded per-callee argument details inline; **new sub-rule added**: ≥4 bl targets → compressed-mode plate mandatory, no per-callee parameter expansion.
**Re-confirmed**: scope=0x080dfcb0..0x080e0b3c + 0x081085d0 + others (batch#208, 11 functions), date=2026-06-03 — second single-batch record: 11 functions exceeded 500 chars (533-972 chars; worst: 0x081085d0=972, 0x080e0b3c=934). High-risk class: complex orchestrators + multi-branch step-machine handlers over-documented with per-branch flowcharts. Fixer compressed all to 383-490 chars keeping 3 anchors (trigger / mechanism / side-effects), no per-branch flowcharts. **New high-risk class note**: step-machine handlers (functions in a step-table cluster with ≥3 conditional paths each) are as dangerous as ≥4-callee init functions; treat them as compressed-mode plate candidates from the outset. Per-branch flowchart prose is the dominant overflow vector in this class.
**Re-confirmed**: scope=0x08018f7c+0x0805663c+0x08057f98+0x08059448+0x0807fde8+0x08081c54+0x08082510+0x0808263c+0x08018884 (batch#210, 9 functions), date=2026-06-03 — third consecutive high-volume batch (after batch#208 11 fn). Word ranges: 584–749 chars (worst 0x0808263c=749). All compressed to 361–486. **Pattern reinforced**: state-machine/dispatch handlers with multiple branches AND big switch dispatchers are now the dominant structural class triggering overflow; both appear in equip-activation + banlist name-input cross-region batches. GATE CANDIDATE: executor pre-submit char-count self-check (grep plate body, count chars, compress BEFORE submit) would eliminate the dominant iter-1 failure mode for the last 3 batches. Gate proposal: treat any function with ≥3 conditional branch paths OR ≥4 bl targets as MUST-compress-mode; self-check word count before writing R7/R8 (not just after full plate draft). No new sub-rule beyond the step-machine-handler class note from batch#208; this entry records the recurrence.
**GATE VALIDATED (batch#211, 2026-06-03)**: executor prompt added an explicit pre-submit char-count self-check; ALL 12 proposals came in at 309-498 chars with ZERO R2 failures. Strong A/B validation (batch#210 9 failures without gate → batch#211 0 failures with gate). The pre-submit char-count gate has been promoted to a HARD GATE in analysis-executor.md Phase 4 self-check. Structural rule baked in: any function with ≥3 conditional branch paths OR ≥4 bl targets must be flagged as MUST-compress-mode from draft; plate char count must be self-checked before submitting (not only after the full proposal is complete).
