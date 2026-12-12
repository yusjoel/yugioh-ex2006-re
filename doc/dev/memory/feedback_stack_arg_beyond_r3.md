---
name: stack-arg-beyond-r3-detectable-by-push-frame-size
description: "When a function's prologue push saves N words (N*4 bytes), any ldr rX,[sp,#N*4] in the body reads a pre-call stack argument (caller-pushed 5th+ param), not a local variable; executor must compute push frame size and scan for sp-relative loads at or above that offset."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: b226875b-c174-49b3-ac79-3370bfeffd1b
---

## Problem

ARM APCS passes the first four arguments in r0-r3. A 5th or later argument is passed on the stack by the caller *before* the bl. Inside the callee, after the prologue `push {r4,r5,r6,r7,lr}` (5 words = 0x14 bytes), the stack pointer has moved down by exactly that amount. Any `ldr rN,[sp,#0x14]` instruction then reads the word that the caller placed at sp+0x14 *before* the push -- i.e., the 5th argument.

Executor frequently misses this because:
- The load address equals the push frame size, which makes it look like a "local" offset rather than a parameter slot.
- push{r4,r5,r6,r7,lr} already signals 4 APCS inputs (r0-r3); the 5th slot lies beyond the pushed frame and is easy to overlook.

## Correct detection method

1. Identify the prologue push instruction. Count the number of registers in the list (including lr if present). Multiply by 4 to get the push frame size F.
2. Scan the full function body for any `ldr rN,[sp,#M]` where M >= F. Each such load reads a pre-call stack argument. M - F gives the stack argument slot offset relative to the caller's sp (0 = 5th arg, 4 = 6th arg, etc.).
3. Trace each such `ldr` to its first meaningful use to determine type, range, and role.
4. Note: `ldr rN,[sp,#M]` where M < F is a local variable (allocated in the prologue sub sp or in the push frame itself). Only M >= F is a caller-passed argument.

## Why

Two independent reproductions where the stack argument was the definitive missing-param signal:

- **0x08015954** (batch #25): function with `push {r4,r5,r6,r7,lr}` (F=0x14) plus `sub sp,#0x30` had 5 stack args at [sp+0x44]/[sp+0x48]/[sp+0x50]/[sp+0x54]/[sp+0x58]; executor described all 5 as "stack arg" placeholders without tracing the unique caller FUN_08015a8c to confirm type+range; R3 deducted for vague signatures.
- **0x080431f4** (batch #55, `enqueue_sprite_attr_for_chain_node_check`): prologue `push {r4,r5,r6,r7,lr}` (F=0x14); body contains `ldr r3,[sp,#0x14]` -- exactly at F -- reading the 5th caller-set argument `extra_attr_byte`; executor v1 listed only r0-r3 (4 params), omitting the stack arg entirely; R3 = 35/45 (10-pt deduction); fix: added `[sp+0x14]: u8 extra_attr_byte [0..0xff]` with callsite trace; PASSED 45/45.

**How to apply**:
- executor: immediately after reading the prologue push, compute F = (count of regs in push list) * 4; then scan the body for `ldr rN,[sp,#M]` with M >= F; each hit is a stack argument row to add to R3; trace the unique caller to confirm type and [lo..hi] range.
- reviewer: if R3 param count < (callee-save regs in push) AND the body contains `ldr rN,[sp,#F]` or larger, deduct R3 and cite the specific ldr instruction with its offset.
- fixer: read the prologue push, compute F, grep `[sp,#` in the body, collect all M >= F, trace the unique caller's pre-call str instructions to determine what was pushed.

**First observed**: scope=0x08015954, date=2026-05-06
**Re-confirmed**: scope=0x080431f4, date=2026-05-15 (batch #55, push{r4..r7,lr} F=0x14, ldr r3,[sp,#0x14] = 5th arg extra_attr_byte)
**Re-confirmed**: scope=0x0801a49c, date=2026-05-16 (batch #83) — 4 stack params at [sp+0x40]/[sp+0x44]/[sp+0x48]/[sp+0x4c] all missed in v1 R3; executor listed only r0-r3 (4 APCS params) and omitted the stack argument rows entirely; fix required computing push frame size F from prologue and scanning all `ldr rN,[sp,#M]` with M >= F.
