---
name: R5 sp-relative (stack-local) writes must not appear in external side-effects list
description: Writes to [sp+N] or via mov rN,sp are stack-local; they must be explicitly excluded from R5's external side-effects list; listing them as EWRAM/VRAM writes causes R5=0
type: feedback
originSessionId: 143fa6ef-2082-438c-b8f7-9c93d842bbc2
---
GBA Thumb functions often open a stack frame and use it as a temporary scratchpad:

```asm
push {r4..r7, lr}
sub  sp, #0x10        ; allocate 16 bytes of local stack storage
...
mov  r0, sp           ; .hword 0x4668 = mov r0,sp
stmia r0!, {...}      ; write card metadata to sp+0 .. sp+N  (stack-local)
...
str  r2, [sp, #0x4]   ; another sp-relative store (stack-local)
```

These writes are stack-local. They are deallocated on return and visible only within this call frame. They are NOT external side effects (EWRAM, VRAM, IO, OAM).

The THUMB `.hword 0x4668` encoding is `mov r0, sp` (NOT `mov r8, r13`). The high-reg MOV encoding is `0x4600 | (Rd-8)<<3 | Rs` only when both registers are r8-r15. When one operand is sp (r13) and the target is r0 (low register), the encoding is `0x4668` which decodes as `mov r0, sp`. Misreading this as `mov r8, r13` causes the executor to think r8 carries sp's value and then misidentify subsequent writes as going to some external address.

**R5 rule**: The external side-effects list must contain only writes that survive the function return — writes to named EWRAM structs, VRAM, IO registers, OAM. Stack-local writes ([sp+N], or via mov rN,sp + stmia) must be explicitly called out as "stack-local, not external" if mentioned at all, and excluded from the numbered side-effect entries.

**Why**:
Three functions in batch #33 (one region, one session) all failed R5 v1 for the same reason:

- **0x080d3830** (`render_zone_slot_card_icon_tile`): `.hword 0x4668` (= `mov r0,sp`) followed by `stmia r0! {card_meta_fields}` was misread as writing to a computed external address; v1 listed this as an external VRAM write. Fix: decode `.hword 0x4668` as `mov r0,sp`, annotate "stack-local card metadata write, not external side effect".
- **0x080d0818** (`dispatch_zone_card_display_by_mode`): Stack frame writes via `str rN,[sp,#N]` (display_mode temp storage) were included in the R5 external list alongside the real external write to `0x02023130+8`. Fix: remove sp-relative writes, retain only the EWRAM strh.
- **0x080cad78** (`render_zone_card_jp_text_panel`): sp-relative intermediate buffer writes mixed into the external list alongside real BG VRAM and EWRAM writes; v1 listed stack writes as if they were additional external destinations. Fix: strip stack-local entries, retain 0x06006340 (BG VRAM) and EWRAM card_info_ctx writes.

**How to apply**:
- executor: Before filling R5, scan every `str`/`strh`/`strb`/`stmia` instruction and categorize each write target: (a) `[sp+N]` or `[rN+offset]` where rN was loaded from sp via `mov rN,sp` = stack-local, exclude; (b) all others = external, include. If any stack-local write is relevant to understanding the function, add a parenthetical "(stack-local: not an external side effect)" comment in R5 after the external list.
- reviewer: If R5 lists a write whose address resolves to a sp-relative offset or to the result of `mov rN,sp`, mark R5=0 and request removal of those entries.
- fixer: Remove the stack-local entries; if the write target was computed via `.hword 0x4668` (`mov r0,sp`), explicitly correct the decoding in the line-level annotation.

**Re-confirmed (Phase 4 batch#190, 2 functions)**: scope=0x080b4970 + 0x080badf4, date=2026-05-31 — both functions listed sp-relative writes ([sp+0]/[sp+4]) as external side-effects in R5. In 0x080b4970, the function computes an LP delta sign via `lsrs r0,r0,#0x1f` and stores intermediate values on stack before returning the sign bit; executor listed [sp+0] and [sp+4] writes as external side-effects. In 0x080badf4, a stack scratch struct write was included in R5 alongside genuine external writes. Both bodies also contain real external writes to EWRAM LP fields; the co-occurrence of sp-local and external writes in one function is the persistent highest-risk scenario. Single-round fix confirmed for both. This is the twelfth and thirteenth recurrence. The [sp+0]/[sp+4] write form (direct sp-relative stores, not via mov rN,sp indirection) is the simplest possible stack-local write yet still triggers R5 misclassification — executor must scan the base register of every str/strh/strb and classify sp-relative immediately, not after listing all writes.

**First observed**: scope=0x080d3830, date=2026-05-10
**Re-confirmed**: scope=0x080d0818, date=2026-05-10
**Re-confirmed**: scope=0x080cad78, date=2026-05-10
**Re-confirmed**: scope=0x08047e20, date=2026-05-14 — `strb rX, [sp+0x2]` misclassified as `[r2+0x2]` external write; corrected once sp-relative addressing was recognized.
**Re-confirmed (Sub-case: str/ldr direction confusion, batch #78)**: scope=0x08023fd4, date=2026-05-16 — executor described `str rX,[sp+0x0]` as if it were a load (ldr read), misidentifying a stack-local write as a read side-effect; `str` at `[sp+N]` is always a stack-local store (not external); verify opcode direction (str=write, ldr=read) before classifying any sp-relative memory operation.
**Re-confirmed (Phase 3 batch #123, 2 functions)**: scope=0x0803a994 + 0x08047c78, date=2026-05-21 — both functions listed sp-relative writes ([sp+N]) in the R5 external side-effects list. In 0x0803a994, a `sub sp, #M; str rX, [sp, #N]` sequence was included as an external EWRAM write; in 0x08047c78, a `mov rN, sp` + stmia sequence was included as an external OAM write. Iter1 fixer correctly identified both as stack-local and removed them from R5. This is the sixth and seventh recurrence of this pattern across Phase 1+2+3. Pattern persists despite repeated Re-confirmed entries, indicating that executor consistently misidentifies sp-relative writes as external when the function also performs real external writes in the same body — the co-occurrence of stack-local and external writes in one function is the highest-risk scenario for this misclassification.
**Re-confirmed (Phase 3 batch #129, 1 function)**: scope=0x080548ec, date=2026-05-22 — 6 sp-derived strb/strh instructions (stack frame built via sub sp,#N; writes via [sp+M]) were included in the R5 external side-effects list. Function body contains both genuine external writes (EWRAM struct fields) and a stack-local scratch buffer; executor included all 6 sp-relative stores alongside the real external writes, yielding R5=0. Single-round fix confirmed. This is the eighth recurrence. The highest-risk scenario (body contains true external writes AND sp-local writes co-located) continues to be the primary trigger; executor must categorize every str/strh/strb instruction source register before filling R5 rather than listing all observed stores.
**Re-confirmed (Phase 3 batch #149, 1 function)**: scope=0x08075668, date=2026-05-24 — `[sp+0..0x17]: 临時结构 (memset 清零後写入 player_id/zone_type 字段)` was listed in R5 as a side-effect entry. The function allocates a stack scratch struct (sub sp,#0x18), writes fields via sp-relative stores, then passes sp to callees. The body also performs real external writes via enqueue callees. Executor included the stack-local struct write alongside the valid external callee delegations, yielding R5=0. Single-round fix (remove sp-relative entry, retain only callee-delegated external writes) confirmed. This is the ninth recurrence. Pattern: function uses sp-local struct as a temporary assembly buffer before passing it to an enqueue callee — the enqueue callee owns the external write, the sp-local writes are invisible outside the frame.
**Re-confirmed (Phase 4 batch #193, 1 function)**: scope=0x080e2224, date=2026-05-31 — duel puzzle score/unlock region. Executor listed `[sp+0x0]` as an external side-effect write. The function opens a stack frame and uses `[sp+0x0]` as a local scratch slot; there are no callers that read this slot after the function returns. R5=0. Single-round fix: remove the sp-relative entry, retain only the genuine external EWRAM/IO writes. Twelfth recurrence; same co-occurrence pattern (function also performs real external writes, causing the sp-local to be swept up).
**Re-confirmed (Phase 3 batch #153, 2 functions — callee-output-ptr sub-variant)**: scope=0x08086634 + 0x080872e4, date=2026-05-29 — both functions passed sp[0]/sp[4] to callee `get_card_evolution_target_ids` as an output buffer pointer; executor listed "通过 get_card_evolution_target_ids: sp[0]/sp[4] 填写 (局部栈)" as a side-effect entry in R5. Even though the annotation included "(局部栈)" as a parenthetical disclaimer, the entry still triggered R5=0 — a sp-relative write must not appear in the R5 external list AT ALL, even with a disclaimer. Both bodies also contain genuine external writes (to gDuelEffectZones via write_equip_zone_entry_by_substate). This is the tenth and eleventh recurrence. **New sub-variant**: callee-output-ptr pattern — when a function allocates local stack space and passes a pointer to it as a callee output buffer (sp-local output param), that sp-relative write is callee-owned but still stack-local and still excluded from R5. The disclaimer "(局部栈)" is not a loophole; the entry must be deleted entirely.
