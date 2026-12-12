---
name: inline-exit-fragment-with-parent-frame-callee-save-registers
description: "Functions that are inline exit fragments within a parent's frame carry parent-frame callee-save registers (r4/r5/r7/r8 etc.) that are NOT independent APCS inputs; executor must identify these via callsite asm and annotate as non-APCS caller-frame inputs."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 6b8ae6d0-6ee9-4299-ad3c-46cb07a909c4
---

Some functions are not true standalone callee leaves but are **inline exit fragments** — short code blocks that Ghidra disassembles as separate functions but that share the parent's stack frame and callee-save registers. The key signatures are:

1. The function has no `push {rX, lr}` prologue of its own (or pushes nothing useful).
2. Its `r4`/`r5`/`r7` registers are populated by the parent before the `bl`, not by the caller's APCS contract.
3. The function's exit path (`b LAB_xxx` or `pop {r0}; bx r0`) terminates in a shared tail within the parent's epilogue.
4. The callee operates on parent-frame state (e.g., `gP1LifePoints` pointer preloaded into `r4` at a specific callsite instruction).

For such fragments, the R3 section must:
- List the parent-frame registers as **non-APCS inputs**, not as independent APCS parameters.
- Provide the **callsite asm evidence**: the specific instruction address and opcode in the parent function that populates each register before the `bl`.
- State explicitly that the function carries no independent APCS r0/r1/r2 inputs (or identifies which ones are genuine APCS).

**Why**: Two inline exit fragments in the same call tree (both children of 0x0809f9cc) required R3 fixes because the executor listed parent-frame registers as standalone APCS parameters:

- 0x080a02a0 (batch #64): r4/r1/r7 are parent-frame registers; r4=gP1LifePoints base set by `ldr r4, PTR_gP1LifePoints_0809fa4c` at 0x0809fa14 in parent 0x0809f9cc. Executor omitted the callsite asm provenance. R3 deducted; fixed in v2.
- 0x080a02e8 (batch #65): same parent 0x0809f9cc, same r4 pattern; R3 v1 deducted for missing callsite asm evidence; v2 fixed by supplying "由 parent 0x0809f9cc 在 0x0809fa14: ldr r4, PTR_gP1LifePoints_0809fa4c=0x0201c4e0 设置后经 bl 0x0809fab0 传递".

**How to apply**:
- executor: when a function has no meaningful prologue and r4/r5/r7 appear pre-populated without any load at function entry, scan the immediate callsite in the parent for `ldr rN, PTR_xxx` or `mov rN, rM` instructions before the `bl`. Annotate each such register in R3 as "non-APCS input from parent frame" with the instruction address. Do not list them as APCS parameters (r0=..., r1=...).
- reviewer: if R3 lists r4/r5/r7 as standard parameters without callsite asm provenance, and the function shows no self-contained load of those values, deduct R3 and request callsite evidence.
- fixer: read the parent function's asm around the `bl` target; find the `ldr`/`mov` instructions that set the register before the call; supply the address and opcode in the R3 non-APCS section.

**Cluster sub-rule (batch #92, 5 functions same parent)**: When multiple inline exit fragments share the same parent function, the parent's register-setup code at the top of the parent serves the entire fragment cluster. Executor should trace the parent prologue ONCE, document each register's origin (instruction address + opcode), then apply that mapping to all sibling fragments without re-tracing per fragment. For the batch #92 cluster (parent FUN_08064880): r4 set at 0x08064886, r7 set at 0x08064888, r6 set at 0x08064896, r8 set at 0x0806489e — all five fragment proposals must cite these same four callsite lines. Failure to do so on any one fragment triggers R3=0 on that fragment. The review checkpoint is: for each high register appearing in a fragment's body without a body-internal load, confirm the callsite asm evidence entry references the parent's instruction address (not the fragment's own entry).

**First observed**: scope=0x080a02a0, date=2026-05-16
**Re-confirmed**: scope=0x080a02e8, date=2026-05-16
**Re-confirmed (batch #92, 5-function cluster — largest single-batch instance)**: scope=0x08064880-cluster (5 inline exit fragments of parent FUN_08064880), date=2026-05-17 — all five fragments had R3=0 in v1 because executor listed parent-frame callee-save registers (r4/r6/r7/r8) as independent APCS parameters without callsite asm provenance. Fixer traced the single parent prologue and extracted four register-origin instructions. All five fixed in v2 using the same four callsite lines. This is the largest single-batch cluster for this rule and the first confirmed case of a shared-parent fragment cluster.
