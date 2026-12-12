---
name: R3 参数角色对调 — 必须追踪 first meaningful use 确定寄存器语义
description: executor 按语义猜测分配 r0-r3 参数角色时易发生寄存器对调（如 pointer 和 value 互换）；必须对每个寄存器追踪第一条有意义的 use 指令（first ldr/str/cmp/bl）由指令用途确定角色，不得凭猜测。
type: feedback
originSessionId: 143fa6ef-2082-438c-b8f7-9c93d842bbc2
---
## 问题

函数含多个参数时，executor 容易以"语义猜测"而非"first-use 追踪"分配寄存器角色，导致参数角色互换。典型表现：

- r1 被标注为"值类型参数"（如 card_id），但 asm 中 r1 的 first-use 是 `ldr rN,[r1,#offset]`（解引用 = 指针）
- r2 被标注为"指针参数"，但 asm 中 r2 的 first-use 是 `cmp r2,rN`（比较值 = 非指针）

结果：r1/r2 角色完全互换，R3 = 0。

## 正确方法：first meaningful use 追踪

对每个参数寄存器 r0-r3，找到函数体内第一条实际使用该寄存器的指令：

| 第一条 use 指令形式 | 角色结论 |
|--------------------|---------|
| `ldr/ldrh/ldrb [rN, #offset]` | rN = 指针（被解引用） |
| `cmp rN, rM` / `cmp rN, #IMM` | rN = 比较值（标量/索引/枚举） |
| `mov/add/str` 作为目标 | rN 被立即覆盖 = 非参数（void 或 clobber） |
| `bl callee` 前 `mov r0, rN` | rN 作为传递给 callee 的参数 |

**禁止**：凭参数位置（"r0 通常是第一参数"）或 game-domain 惯例（"第二参数通常是 card_id"）猜测角色，不查 asm。

## Why

两次独立复现：

- 0x08037434 (`check_zone_slot_equip_eligible`)：batch #35；v1 将 r1/r2 角色对调（zone_slot_ptr 标为 r2、card_id 标为 r1），但 asm 中 r1 first-use 是 `ldr [r1,#offset]`（r1 是指针），r2 first-use 是 `cmp r2,rN`（r2 是值）；NEEDS_FIX -> PASSED after swap
- 0x080ed858 (`write_sprite_row_to_vram_buffer`)：batch #36；r2 被错误标注（misattribution），追踪 r2 first-use 后确认正确角色；NEEDS_FIX -> PASSED

**How to apply**:
- executor: Phase 4 写完 R3 参数签名后，对每个 r0-r3 参数执行 first-use 检查：在 asm 中找第一条实际读取该寄存器的指令，确认指令形式（deref / cmp / pass-to-callee）与标注的角色一致；不一致则立即纠正。
- reviewer: 见到参数为"pointer + scalar"对时，检查 asm 中哪个寄存器先被 deref（`ldr [rN,#N]`）——那个就是指针；另一个是值；与提案对比，不匹配则 R3 = 0。
- fixer: 对照 asm 交换两个寄存器的角色描述，并确认范围标注（pointer 无需范围，scalar 需补 [lo..hi]）。

**First observed**: scope=0x08037434, date=2026-05-10 (batch #35, pool entry r3-param-role-swap-from-asm-skim)
**Re-confirmed (intra-APCS-repositioning sub-case)**: scope=0x0810db94, date=2026-05-31 (Phase 4 batch#195, final batch) — function opens with `adds r1,r2,#0` at entry: r2 (volume_raw) is being repositioned into r1 before the first `bl` to align the argument to r1 for the callee call, while the original r1 (loop_count) was already spilled to r5 in the prologue. Executor declared r2 as "unused (void slot)" and listed r1 as a dual-role param carrying both loop_count and volume semantics. Correct: r2 is a distinct APCS input parameter (volume_raw) that is moved into r1 to satisfy callee calling convention; the move instruction at entry EXPOSES r2 as a param, not ERASES it. **Intra-APCS-repositioning sub-rule**: when `adds rLo, rHi, #0` (or `mov rLo, rHi`) appears at entry and rHi is a higher-numbered APCS register (r1/r2/r3) than rLo, rHi is NOT void — it is a distinct APCS input parameter that is being repositioned. The source register (rHi) must be listed as a parameter; the destination (rLo) becomes the working copy for callee calls. Compare with entry-instruction-param-clobber where a LOWER reg is overwritten by an INTERNAL load — that erases the caller's value; here the opposite: a HIGHER reg's caller value is preserved by being moved to a lower reg. (pool entry: r3-entry-intra-apcs-repositioning-hides-param, 2026-05-31)
**POSITIVE VALIDATION (intra-APCS-repositioning rule applied correctly first-shot, Phase 5 batch#197)**: scope=0x08061688, date=2026-05-31 — after the bidirectional intra-APCS-repositioning rule was promoted (batch#195 + batch#196 = 4 instances), batch#197's 0x08061688 opened with `.hword 0x464f = mov r7,r9` / `.hword 0x4646 = mov r6,r8` followed by `adds r7,r0` / `adds r6,r1`. Executor correctly identified r9/r8 as parent-frame callee-save aliases (NOT APCS params) and r0/r1 as the true APCS inputs (the `adds r7,r0`/`adds r6,r1` accumulate the APCS values into the saved registers). This is the FIRST positive validation of the rule applied first-shot with zero R3 failures in the entire batch. Confirms the discriminator works as designed: a `mov rLo,rHigh` where rHigh is a HIGH register (r8/r9, NOT r0-r3) is a callee-save restore, distinct from the `mov rHigh,rAPCS` repositioning form (batch#196) where the source is an APCS register; the source-register class (APCS r0-r3 vs high r8-r11) is the load-bearing discriminator. No new sub-rule.

**Re-confirmed**: scope=0x080ed858, date=2026-05-10 (batch #36, R3 r2 misattribution, NEEDS_FIX->PASSED)
**Re-confirmed (domain-label bias sub-case)**: scope=0x0804a334, date=2026-05-13 (batch #41, render_monster_slot_card_with_lp_bar); v1 labelled r2 as `card_slot_ptr` (pointer) based on expected domain context (card rendering commonly takes a slot pointer); callsite FUN_0806c828 shows `movs r2,#0x0` and FUN_08095d84 passes `player_id [0..1]`, and the function body uses `ands r0,#0x1; lsls r0,r0,#0xe` (bit-extract) on the value — proving r2 is a `u8 player_flag [0..1]`, not a pointer. Swapped in v2 after dual-callsite trace; PASSED. Sub-rule: when the body applies a bit-mask or shift to a parameter register (e.g. `ands rN,#1` or `lsls rN,rN,#K`), that register is a scalar/flag value — not a pointer — regardless of domain expectations.
**Re-confirmed**: scope=0x080ac028, date=2026-05-15 (batch #59); v1 swapped r1 (activation_gate scalar) and r2 (loop_limit scalar); both params are scalars so the bit-mask sub-rule did not apply, but first-use tracing (cmp r1,rN vs adds r2,r2,#1 loop counter) resolves them unambiguously; R3=0 in v1; swapped in iter1 fix; PASSED.
**Re-confirmed (r0-vs-r1 sub-case)**: scope=0x0806d2d0, date=2026-05-17 (batch #94); v1 labelled r0 as "unused, clobbered" (non-parameter) and r1 as "effect_node ptr" (APCS input pointer); but asm first-use of r0 is a genuine read for the primary operation, making r0 the true APCS input; r1's role was actually an internal alias derived after entry. Sub-rule: when executor judges r0 "unused/clobbered", they must verify the entry instruction actually overwrites r0 before any read — if the first instruction reads r0 (even indirectly as a load base), r0 IS a parameter; NEEDS_FIX → PASSED after swap.
**Re-confirmed (r1 misread as col_width when actual first-use is row_index — Phase 4 batch #172)**: scope=0x08019f78, date=2026-05-30 — name_input BG render cluster; v1 labelled r1 as `col_width` (scalar, assumed from context of adjacent column-oriented sibling functions); actual first meaningful use of r1 in the function body is as a row-dimension index driving a loop bound, making r1 `row_index`. Co-occurred with a `0xbd<<5=0x1780` arithmetic error (correct: `0x17a0`) in the same function's Constants block; the two errors are independent. Fix: trace first meaningful use of r1 (loop counter initialization vs range cmp) to distinguish row vs col semantic. The "domain-induction" sub-case: when several adjacent sibling functions in a batch process column-related operations, executor infers new parameters are also column-qualified without checking asm; first-use tracing is mandatory per-function regardless of sibling context.

**Re-confirmed (intra-APCS-repositioning — bidirectional generalization, Phase 5 batch#196, 3 instances)**: scope=0x08019fe4 + 0x0801d208 + 0x08050eac, date=2026-05-31 — the entry-repositioning sub-case (first seen batch#195 0x0810db94) reproduced three times in a single Phase 5 batch, now spanning BOTH copy directions and the `adds` spill form. Per-function detail: (a) **0x08019fe4** — entry `.hword 0x4680 = mov r8,r0`: r0 (direction_flag, an APCS param) is saved into r8; executor wrongly declared r0 "internally clobbered → void". r0 IS a param; the entry mov merely preserves it in a callee-save register. (b) **0x0801d208** — entry `mov r9,r2` (`.hword 0x4691`) and `mov r8,r3` (`.hword 0x4698`): r2 and r3 (genuine APCS params) are repositioned into high registers r9/r8; executor mislabeled them as "non-APCS caller-preset high registers". This is the **inverse of internal_load**: the high register is fed FROM an APCS param, so the APCS source register IS a param and the high register is merely its alias. (c) **0x08050eac** — entry `adds r4,r1,#0` / `adds r5,r2,#0`: APCS r1/r2 spilled into r4/r5 (the `adds rSpill,rAPCS` form, same as batch#195's `adds r1,r2,#0`); executor missed r1/r2 as params (also co-failed R5 with a missed `strh [equip_slot_ptr+0x8]` external write — independent). **Bidirectional decision rule for any entry `mov rD,rS` / `adds rD,rS,#0`**: the SOURCE register `rS` carries the caller's value and IS a parameter (if rS ∈ {r0,r1,r2,r3}); the DESTINATION `rD` is only an internal alias/working copy and must NOT be listed as a param, NOR used to declare rS void. Contrast with `entry-instruction-param-clobber`, where an entry instruction OVERWRITES a register with an INTERNAL load/immediate (`ldr rX,DAT` / `movs rX,#IMM`) — that erases the caller's value (void); here a register-to-register move PRESERVES it. The discriminator: does the entry instruction's source come from another register (preserve → src is param) or from memory/immediate (clobber → dst is void)?
