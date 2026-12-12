---
name: r3-missing-parameter-push-rx-ry-rz-count-reveals-minimum-apcs-input-count
description: "When a Thumb function opens with push{r4,r5,r6} or push{r5,r6,r7}, that saves 3 callee-save regs, implying r0/r1/r2 are all live inputs; executor must count distinct callee-save regs in the prologue push to set a floor on how many APCS params to document."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: b226875b-c174-49b3-ac79-3370bfeffd1b
---

## Problem

A Thumb function's prologue `push{rA,rB,rC}` (3 callee-save regs) signals that the function uses r0, r1, and r2 as live inputs — otherwise it would not need to free three scratch registers for internal work. Executor occasionally documents only r0 and forgets to trace r1 and r2, causing R3 deduction for missing parameters.

The push-count heuristic provides a *minimum floor* — not a ceiling — for the number of APCS parameters:

| Saved callee regs in push | Minimum APCS params implied |
|--------------------------|----------------------------|
| push{r4} (1 reg) | r0 used, r1..r3 may be unused |
| push{r4,r5} (2 regs) | r0+r1 likely used |
| push{r4,r5,r6} or push{r5,r6,r7} (3 regs) | r0+r1+r2 likely all used |
| push{r4,r5,r6,r7} or push{r4..r7,lr} (4+ regs) | r0..r3 all potentially used |

The key check is then: for each implied parameter register (r0, r1, r2 ...), find the `mov rSaved, rN` instruction in the prologue that spills it — this confirms the parameter was live at entry.

## Correct method

1. Read the prologue push instruction and count distinct callee-save registers.
2. For each saved slot, find the corresponding `mov rHi, rLo` or `mov rCalleeSaved, rAPCS` spill instruction — this links an APCS param register to its preserved copy.
3. If the push saves N callee-save regs but only N-1 APCS params appear in the proposal, go back and find the missing one.
4. Confirm that `mov rSaved, rN` at entry is a *save* (rN is not overwritten immediately before this instruction) vs. an *alias of an internal load* (rN came from `ldr rN, DAT_xxx`).

## Why

Two independent reproductions where push count was the definitive missing-param signal:

- **0x08102494**: proposal listed only 1 parameter (r0) when asm uses r1 as a second input (`r1 & 0xfff` used as search_key); reviewer caught via line-level asm trace. First pool observation.
- **0x0805b990** (`scan_equip_zone_candidates_with_snapshot`, batch #41): prologue `push{r5,r6,r7}` saves 3 callee regs; prologue then shows `mov r6,r1` (spills APCS r1 = slot_idx) and `mov r7,r2` (spills APCS r2 = zone_flags); v1 proposal listed only r0 (duel_field_ctx), omitting r1 and r2; R3 deducted; v2 added r1 `[0..0xa]` and r2 `[0..0xF]` with callsite evidence; PASSED.

**How to apply**:
- executor: immediately after reading the prologue, count the callee-save regs in the push instruction; for N saved regs, expect at least N APCS inputs (r0..rN-1); scan the prologue for `mov rSaved, rN` pairs to identify which APCS regs are spilled; if fewer params than expected, re-read and find the missing spill.
- reviewer: if R3 lists fewer parameters than the number of callee-save regs in the prologue push, deduct R3 and cite the push instruction with its count.
- fixer: read the prologue, find missing `mov rSaved, rAPCS` spill instructions, trace each un-spilled APCS register to its first use, add the missing parameter rows with [lo..hi] ranges.

**First observed**: scope=0x08102494, date=2026-05-02
**Re-confirmed**: scope=0x0805b990, date=2026-05-13 (batch #41, push{r5,r6,r7} implied r0+r1+r2, v1 only listed r0)
**Re-confirmed (high-reg spill via .hword opcode)**: scope=0x080aef1c, date=2026-05-15 (batch #59); r3 parameter was missing entirely from v1; prologue contains `.hword 0x469a` = `mov r10,r2` (spills APCS r2 into r10) and a separate `.hword` encodes `mov r10,r3`-equivalent saving r3; v1 only listed r0/r1/r2, omitting r3; the .hword opcode form of high-reg spill (`0x46xx`) is the same signal as `mov rSaved,rN` prose — executor must decode .hword opcodes in prologues to count all APCS spills; R3=0 in v1; r3 added in iter1 fix with callsite evidence; PASSED.
**Re-confirmed (batch#188, `adds rSaved,rAPCS,#0` entry-spill triple — 0x08082770)**: scope=0x08082770, date=2026-05-31 — function opens with `adds r5,r0,#0` + `adds r6,r1,#0` + `adds r7,r2,#0` at entry — three consecutive `adds rCalleeSaved,rAPCS,#0` instructions spilling r0/r1/r2 into callee-save regs r5/r6/r7. Executor listed only r0 (mislabeling r5 as "caller-frame inherited"), missing r1 and r2 entirely. **New spill form**: `adds rCalleeSaved,rAPCS,#0` is a zero-add spill idiom equivalent to `mov rCalleeSaved,rAPCS` — it copies APCS reg to callee-save reg for longevity, and each participating rAPCS is a live APCS input parameter. The push-count heuristic independently confirms: `push{r5,r6,r7,lr}` saves 3 callee regs → expect r0+r1+r2 as APCS inputs. Both signals (push count and spill sequence) converged; executor must recognize `adds rX,rN,#0` at entry positions as an APCS spill, not a "caller-frame inherited" value. R3=0 in v1; corrected to 3-param signature in iter-1 NEEDS_FIX → PASSED.
