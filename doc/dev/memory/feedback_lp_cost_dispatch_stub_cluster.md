---
name: LP cost dispatch case-stub cluster — compute_lp_cost_by_<dim>_<scale> naming pattern
description: Sibling stub functions that each handle one case of a large LP-cost dispatch hub share a fixed naming convention compute_lp_cost_by_<dimension>_<scale_factor>; the dispatcher-case-stub pattern (fixed framework regs r6/r7/r8/r9 + shared tail branch) is reliable enough for high confidence without runtime trace.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
The ROM area around 0x08038xxx contains a large LP-cost evaluation dispatch hub (`eval_slot_score_entry_full` at 0x08037ec0, indeg=21). The hub calls ~12 sibling case-stub functions, each handling one dimension of LP-cost computation. Each stub follows a rigid 3-5 instruction template:

```asm
push {lr}
ldr  r0, [sp, #0x3c]     ; load player_side from stack frame
bl   <domain-specific getter>
b    LAB_shared_scale_path ; jump to shared scale/accumulate tail
```

The shared tail is part of a sibling function; the stub itself has **no independent epilogue** and no `bx lr` of its own. `r6/r7/r8/r9` carry persistent framework values (field pointer, slot pointer, accumulator, player context) set by the hub before each `bl`.

**Naming convention**: `compute_lp_cost_by_<dimension>_<scale_factor>`

- `<dimension>`: the field or zone attribute being evaluated (e.g., `zone_field5`, `hand_count`, `equip_chain`, `graveyard_type`)
- `<scale_factor>`: the multiplier constant applied at the shared tail (e.g., `x100`, `x200`, `x500`)

Example siblings:
- `compute_lp_cost_by_zone_field5_x100` — 0x08038dd4
- `compute_lp_cost_by_zone_field5_x200` — 0x08038dea

**Shared-tail pattern vs. void return**: A stub that ends with `b LAB_xxx` into a sibling's epilogue has **no independent return value**. Its R4 return type is `void` — not the LP cost value (that is accumulated into a framework register as a side effect). Executor must not list both a return-value type and "void" simultaneously; `b LAB_xxx` without a preceding `mov r0,rX` means the function never writes r0 and R4 = void.

**Why**: Three batches independently named functions from this same cluster:
- batch #13 (batch-20-#13): named 8 case stubs from the `eval_slot_score_entry_full` hub using the `compute_lp_cost_by_<dim>_<scale>` convention
- batch #14 (0x08038dd4): `compute_lp_cost_by_zone_field5_x100` — named using same convention; one-shot PASSED
- batch #15 (0x08038dea): `compute_lp_cost_by_zone_field5_x200` — initially had contradictory R4 description (listed both LP cost value and void); fixed to void after reviewer catch; PASSED round 2

**How to apply**:
- executor: when encountering a function in the 0x08038xxx range that ends with `b LAB_xxx` to a sibling's tail, classify immediately as a dispatch case-stub of `eval_slot_score_entry_full`; apply `compute_lp_cost_by_<dimension>_<scale_factor>` naming; mark R4 return as void (no independent r0 write); set confidence high based on framework-register pattern + sibling cluster.
- reviewer: for any function with body = `push + ldr r0,[sp,#0x3c] + bl + b LAB`, verify the naming follows `compute_lp_cost_by_<dim>_<scale>`; if R4 shows any return value other than void, deduct R4 (the `b LAB` makes independent return impossible).
- fixer: if R4 contradicts void, find the `b LAB_xxx` instruction confirming no independent epilogue, remove the non-void return description, mark void.

**First observed**: scope=batch-20-#13, date=2026-05-08 (pool entry lp-cost-dispatch-case-stub-cluster)
**Re-confirmed**: scope=0x08038dd4, date=2026-05-08 (batch #14 — one-shot PASSED)
**Re-confirmed**: scope=0x08038dea, date=2026-05-08 (batch #15 — R4 void confusion fixed)
