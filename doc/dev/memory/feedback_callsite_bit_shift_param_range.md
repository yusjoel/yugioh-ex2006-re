---
name: Caller-side bit-shift extraction narrows parameter range
description: When the caller constructs an argument register via bit-shift instructions before bl, the parameter range is exactly the extractable bit-width; executor must statically compute and write [lo..hi] in R3.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
Before a `bl` to the target function, the caller sometimes extracts a sub-field from a wider value using shift instructions. Two common forms:

**Form A — paired isolate (low bits)**:
```
lsls rX, rN, #S
lsrs rX, rX, #S
```
Extracts the low `(32 - S)` bits. Range: `[0 .. 2^(32-S) - 1]`.
Example: `lsls r0,r1,#0x1d; lsrs r0,r0,#0x1d` → low 3 bits → `[0..7]`.

**Form B — single shift (high bit / sign bit)**:
```
lsrs rX, rX, #S
```
Extracts only bit `(32-S)` (or the top-S bits shifted to LSB). Most common with `#0x1f` to extract bit31 as a 0/1 flag.
Example: `lsrs r0,r0,#0x1f` → bit31 → `[0..1]` (typically used as player_id).

In both cases the resulting parameter range is mathematically derivable from the shift constant alone — no runtime required.

**Why**: Two callee functions had parameter ranges that could only be determined by reading caller shift sequences:
- 0x0801c74c: caller used Form A (`lsls r0,r1,#0x1d; lsrs r0,r0,#0x1d`), range [0..7]; executor first guessed "tile index" without range.
- 0x08033bf4: caller used Form B (`lsrs r0,r0,#0x1f`), range [0..1] = player_id; executor initially labeled r0 as `card_id [0..0x1fff]` (wrong type and range), R3=0.

**How to apply**:
- executor: when tracing a parameter back to the caller, check for shift sequences in the 5-10 instructions before `bl`. If found, apply the formula above to compute the exact range and write it in R3. Changing the parameter name to reflect the semantic (e.g. `player_id` instead of `card_id`) is mandatory when the shift reveals a completely different type.
- reviewer: if R3 contains a numeric parameter with no [lo..hi] range, and the caller is accessible (grep `asm/all.s`), check for shift-extract sequences. If a shift pattern is present and the range was not computed, deduct R3.
- fixer: read the bl callsite, identify the shift form, compute the range, and update parameter name + range in R3.

**First observed**: scope=0x0801c74c, date=2026-05-07 (Form A, lsls+lsrs, range [0..7])
**Re-confirmed**: scope=0x08033bf4, date=2026-05-08 (Form B, single lsrs #0x1f, range [0..1] player_id; R3=0 on initial proposal)
