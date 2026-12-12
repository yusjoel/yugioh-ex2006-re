---
name: R5 missed external write — every strh/strb/str to a pointer+offset must be enumerated
description: executor frequently omits one or more `strh/strb/str [rPtr,#offset]` external memory writes from the R5 side-effects list, especially in equip-activation functions that write multiple struct fields; reviewer deducts R5 for any external store not listed.
type: feedback
originSessionId: cfc56d45-dd66-4a81-accb-94a825231607
---
## 问题

R5 (external side-effects) 要求枚举函数对外部内存（EWRAM/VRAM/IO struct）的**全部**写入。executor 常只列出"主"写入而漏掉同一函数体内其余的 `strh/strb/str [rPtr,#offset]`，尤其在 equip-activation / LP-field 更新类函数中——这类函数往往连续写多个 struct field（如 `strh [equip_slot_ptr+0x8]`、`[equip_slot_a+0xc]`、`[lp_struct+0x1d40]`），漏一条即 R5=0。

这与 `r5_stack_local_write_as_external`（错把栈局部写当外部写）是**相反**方向：那里是多写（sp-local 不该列），这里是漏写（外部 store 必须列）。两者都查同一红线（R5 list 必须 == 函数体内全部且仅外部 store）。

## 正确方法：external-store 全扫

写完 R5 后，对函数体执行一次穷举扫描：grep 所有 `str` / `strh` / `strb` 指令，逐条判定基址寄存器：

| store 基址来源 | 归类 |
|---------------|------|
| `[rPtr,#offset]` 其中 rPtr 来自参数 / DAT 全局地址 / IO base | **外部写 → 必须列入 R5** |
| `[sp,#N]` 或 `mov rN,sp` 后写 rN | 栈局部 → 不列（见 r5_stack_local_write_as_external） |

每一条外部 store 都要给出 `[符号化基址+offset]` 形式，并在 Constants 块为非平凡 offset 命名（如 `LP_FIELD_OFFSET=0x1d40`）。漏列与 offset 未命名常同时发生（R5+R6 双扣）。

## Why

跨批次复现（>=2）：

- 0x08054b80 (Phase 4 batch#174)：单函数漏 1 条 strh 外部写；R5=0，单轮修复。
- Phase 5 batch#196 4 函数：0x08050eac（漏 `strh [equip_slot_ptr+0x8]`）、0x08056bc4（漏 `strh [equip_slot_a+0xc]`，并 2 张卡名错）、0x0805715c（漏 4 条外部写 + 4 个常量缺失含 `LP_FIELD_OFFSET=0x1d40`）、0x08057470（漏 2 条外部写 + `LP_FIELD_OFFSET=0x1d40` 缺失）。equip-activation region (0x0805xxxx) 是高发区：连续写多个 equip_slot/LP struct field，executor 列了主写漏了其余，R5+R6 同时触发。

**How to apply**:
- executor: 写完 R5 后强制 grep 函数体全部 `str/strh/strb`，逐条确认基址是参数/全局/IO（外部）还是 sp（局部）；外部的每一条都进 R5，对应非平凡 offset 进 Constants 块。equip-activation 多 field 写函数是最高风险场景。
- reviewer: 见 R5 只列 1 条但函数体有 >=2 条外部 store → R5=0；同时检查每条 offset 是否在 Constants 块命名（漏命名 R6 同扣）。0x0805xxxx equip region 进入后逐函数硬扫。
- fixer: 补全所有漏列的外部 store，符号化基址+offset，并把 `LP_FIELD_OFFSET=0x1d40` 等复现 offset 加入 Constants 块。

**First observed**: scope=0x08054b80, date=2026-05-30 (Phase 4 batch#174, single strh miss)
**Re-confirmed**: scope=0x08050eac + 0x08056bc4 + 0x0805715c + 0x08057470, date=2026-05-31 (Phase 5 batch#196, 4 functions, equip-activation region; LP_FIELD_OFFSET=0x1d40 recurring across 0805715c+08057470)
**Re-confirmed (Phase 5 batch#203)**: scope=0x080ed550, date=2026-06-02 — SIO deck-sync + scattered region (challenge/puzzle unlock appliers + banlist trampolines). Function wrote three external stores to gPrng_sio_base: [+0x460], [+0x464], and [+0x468]; executor listed only the first two, omitting `str r0,[r2]` at 0x080ed602 which writes `round_index:=(round_index+1)&0x3f` to gPrng_sio_base+0x468. **Sub-domain note**: SIO state-machine multi-field write is a new high-risk sub-domain distinct from equip-activation (0x0805xxxx) and pack_ui_state (0x080dxxxx): SIO functions write index/counter/state fields into a base address (gPrng_sio_base) in sequential branches; the last branch's store is structurally the easiest to miss because it often appears after a conditional increment expression that the executor summarizes in prose rather than enumerating as a dedicated store. Rule reinforcement: after identifying the base pointer (e.g., r2 = gPrng_sio_base), enumerate ALL `str/strh/strb [r2,#N]` instructions across ALL branches of the function, not only the ones in the "main path."

**Re-confirmed (Phase 5 batch#202, 6 functions, pack_ui_state multi-field write cluster)**: scope=0x080db4f4 + 0x080e063c + 0x080e06d8 + 0x080e0858 + 0x080e08a4 + 0x080e0d40 + 0x080e0f08, date=2026-06-02. Seven distinct R5 failure modes in the pack_ui_state (0x03005850) cluster: (a) 0x080db4f4: side-effect value misdescribed — executor wrote "0x6f4 offset" but actual is `str [0x02029eb0]` (EWRAM absolute address, not a relative pack_ui_state offset); (b) 0x080e063c + 0x080e06d8: both omitted `strh [pack_ui_state+0x10c]` reset (same elapsed=0 branch as already-listed `[+0x10e]`, two consecutive field writes co-located in a single branch); (c) 0x080e0858 + 0x080e08a4: write target wrong by +0xc — executor wrote `[pack_ui_state+0xc+0x…]` treating r6/r2 as pack_ui_state+0xc base, but r6/r2 = pack_ui_state directly (actual offsets are +0 not +0xc); (d) 0x080e0d40: omitted conditional `strb [pack_ui_state+0x140]` bit4-clear in tick step=1 branch; (e) 0x080e0f08: omitted 8× strh zero-fill loop entirely. **pack_ui_state is now the second confirmed high-risk zone** (alongside equip-activation 0x0805xxxx): state machine tick functions writing multiple consecutive fields (tick step N → write [+0x10c],[+0x10e] / [+0x140] / zero-fill loops) are systematically under-enumerated when fields share the same branch or are inside inner loops.

**Re-confirmed (Phase 5 batch#204, 2 functions, 2 NEW sub-notes)**: scope=0x0810b310 + 0x0810bc10, date=2026-06-02.

**(a) Pre-store register mutation (0x0810b310)**: Two R5 errors in same function: (1) DMA2SAD written-value wrong — executor read literal `0x030055c0` but `adds r2,#0x20` executes BEFORE `str r2,[r1]`, so actual value stored is `0x030055e0`; (2) missing DMA2CNT 32-bit write `str r4,[r1,#0x8]` to 0x040000d0 before the strh H-overwrite. **New sub-note (pre-store register mutation)**: when `adds/subs/orrs/bics rN,#IMM` appears at any point before a `str rN,[rBase,#off]`, the value stored is the POST-mutation value, not the pre-mutation literal; executor must trace rN's value at the store instruction, not at its last literal-load site. This is the R5 counterpart of the R6 shift-not-multiply sub-rule: both involve reading a pre-instruction value instead of the post-instruction value. After identifying any store instruction, scan backward to find the last modification of the source register — if any arithmetic intervenes, apply it before writing the Constants entry.

**(b) Large-HUB bulk-omission (0x0810bc10)**: ~1952-line sound-engine HUB function with ~208 store instructions across ~50+ distinct external write targets (per-channel sprite fields, playback state, DMA config, VRAM table entries). Executor enumerated ~6 "interesting" writes and silently skipped the bulk per-slot/per-channel/per-table-entry stores. **New sub-note (large-function-bulk-omission)**: NO large-function R5 exemption exists. Functions >1000 lines are EXTREME R5-omission risk because the executor enumerates semantically salient writes but skips structural/repetitive bulk writes. Rule: when function length exceeds ~500 lines, treat R5 as a mandatory exhaustive-grep exercise — run `grep -n "str[bh]\?\s" <asm_lines>` over the full function range and count distinct base-register+offset combinations. A hub that writes per-slot entries N times still has N distinct offset values that must be enumerated. The large-function size itself is the trigger, not the semantic interest of individual stores. This sub-note is distinct from: per-branch-conditional-omission (batch#202 SIO, conditional store in one branch overlooked) and multi-field-consecutive-omission (batch#196/#202, consecutive struct fields in the same branch overlooked).

**Re-confirmed (Phase 7 batch#210, 1 function, conditional-branch-arm write)**: scope=0x08018884, date=2026-06-03 — banlist name-input region. Function missed `strb [gState+0x314]` in the key_type_outer==0 / inner==3 conditional branch arm; executor enumerated the writes on the main path but skipped the write on this less-traveled branch arm. Classic per-branch-conditional-omission sub-variant (same family as batch#202 0x080e0d40 `strb [pack_ui_state+0x140]` on tick step=1 branch). Rule reinforcement: after listing all stores from the "main path," executor must separately enumerate conditional branch arms (each beq/bne-guarded path) to check for additional stores. Co-occurred with R2 plate overflow and R6 bit-field error in the same function.

**Re-confirmed (Phase 6 batch#206, 3 functions, NEW wrong-target sub-variant)**: scope=0x08086cdc + 0x080d5a08 + 0x080d7cd8, date=2026-06-03. Three distinct R5 failure modes across equip-target AI hub + pack-card-display tick cluster:

**(a) 0x08086cdc (multi-field bulk omission)**: function writes `strh [r7+0x8]` three times and `str [gDuelState+r4]` four times; executor omitted all seven external writes. Classic bulk-omission pattern in a high-density equip state machine function. Rule reinforcement: equip-target AI hub functions in the 0x0808xxxx region are a new confirmed high-risk sub-domain alongside equip-activation (0x0805xxxx), pack_ui_state (0x080dxxxx), and SIO (0x080exxxx).

**(b) 0x080d5a08 (WRONG-TARGET sub-variant — base-register misread)**: executor identified the strb write but cited the WRONG target address: wrote `[pack_ui_state+0x724]` when the actual target is `[pack_ui_state+0x0]` because r4 = pack_ui_state (the base register itself, not pack_ui_state+0x724). This is a NEW sub-variant — not a pure omission but a misidentification of the store target. Distinguishable from multi-field-consecutive-omission (write found but other writes missed) and pre-store-register-mutation (arithmetic changes the stored value). Here: the error is in the base-register resolution (`r4` was read as if it held `pack_ui_state+0x724` when it actually holds `pack_ui_state+0x0`). **New sub-rule (wrong-target via base-register misread)**: after identifying any `str/strh/strb [rBase, #N]`, executor must trace rBase's current value (not its initial load address) to compute effective_address = rBase_value + N. If rBase was modified by any arithmetic (adds/subs/ldr) between its initial load and the store instruction, the effective address changes accordingly.

**(c) 0x080d7cd8 (conditional-branch-arm writes)**: two writes on the purchase-limit-denied branch (`[pack_ui_state+0xc+0x1a]:=2` and `[+0xc+0x18]:=col_index`) were missed; executor only enumerated the writes on the success path. The `+0xc` base bias pattern recurs (same cluster as batch#202 0x080e0d40 fixer-base-register-bias). Rule reinforcement: pack_ui_state functions with `r_base = pack_ui_state+0xc` require special attention — all conditional branches must be enumerated independently, including denial/fallback arms.
