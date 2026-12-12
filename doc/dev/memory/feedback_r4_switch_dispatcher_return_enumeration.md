---
name: switch-dispatcher-r4-requires-per-path-exit-address-enumeration
description: "For switch/dispatch functions, R4 return value must enumerate at least (a) the out-of-range sentinel path with a concrete LAB_ address, (b) the shared exit path semantics, and (c) any fixed-return cases; \"各 case 决定\" is R4=0."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 6b8ae6d0-6ee9-4299-ad3c-46cb07a909c4
---

When a function is a switch dispatcher (sparse switch table, multiple case branches), executor frequently writes the R4 return value as a vague placeholder such as:

- "各 case 返回语义依各 case 代码"
- "各 case 决定"
- "各 case 返回值由 case 代码决定"

These phrases provide zero information and trigger R4=0. Switch dispatchers always have at least two statically traceable exit paths:

1. **Out-of-range sentinel**: the `cmp r0, #N; bhi LAB_xxx` guard exits with a fixed return value (often 0 or 1) via a `movs r0, #V` at `LAB_xxx`. This is always static.
2. **Shared exit tail**: many case branches converge on a single `LAB_yyy` that pops and returns; the return value flowing into this tail is set by individual cases, but the semantics of the dominant case (e.g., case 0) can be stated.
3. **Default case**: the `switchD_...__caseD_N` default handler often has a fixed return value.

R4 for a switch dispatcher must enumerate at minimum:
- The out-of-range path with the LAB_ address and fixed return value.
- The semantics of the most informative in-range case (case 0 or the dominant case).
- If applicable, the default case return.

**Why**: Three switch dispatcher functions in batch #65 all received R4=0 for the same vague placeholder, requiring v2 fixes:

- 0x080a5f7c (34-case sparse switch): v1 wrote "各 case 返回语义依各 case 代码"; v2 fixed to "1=case 0 equip placement eval 完成 [080a6052: movs r0,#1; b LAB_080a64fc]; -1=超出 range 或默认 case [switchD_080a5fa2__caseD_1 @ 080a64f8: movs r0,#1; rsbs r0,r0,#0 = -1]; 其他 case 通过 LAB_080a64fc 以各自设定的 r0 值返回".
- 0x080a7788 (3-case switch): v1 wrote "各 case 决定"; v2 fixed to enumerate case 0=0 [LAB_080a7856], case 1/>=2 transparently via bl FUN_080a5f7c exit.
- 0x080aa120 (10-case switch): v1 wrote "各 case 返回值由 case 代码决定"; v2 fixed to enumerate out-of-range=1 [LAB_080aa768], in-range via FUN_080aba7a shared exit.

**How to apply**:
- executor: for any function with a `switchD_` table or `cmp rN, #MAX; bhi LAB_sentinel` guard, locate (a) the sentinel LAB_ and its `movs r0, #V` instruction, (b) the dominant case (case 0) exit path and its r0 value, (c) the default/caseD handler. Write all three in R4. Use concrete addresses (`LAB_xxxxxxxx` or `0x8xxxxxxx`).
- reviewer: if R4 for a switch function contains any placeholder phrase ("各 case 决定" / "依 case 代码"), R4=0. Accept only descriptions that cite at least two concrete exit paths with addresses.
- fixer: disassemble the function's epilogue: find the `bhi` guard target (`movs r0, #V`), the `switchD_...__caseD` default target, and the `LAB_` shared exit tail; enumerate them in R4.

**First observed**: scope=0x080a5f7c, date=2026-05-16
**Re-confirmed**: scope=0x080a7788, date=2026-05-16
**Re-confirmed**: scope=0x080aa120, date=2026-05-16
**Re-confirmed (batch #67, 6 functions)**: scope=0x080a6e74+0x080a71e4+0x080a7b78+0x080a87ec+0x080a0840+0x08090900, date=2026-05-16 — equip phase tick family: all 6 v1 proposals wrote "各 case 内部设置" or gave only one return path; v2 fixed by enumerating out-of-range sentinel LAB_ address + dominant case semantics; note that when a dispatcher hub's callee cluster is named in the same batch, the R4 placeholder error propagates laterally across all siblings
**Re-confirmed (batch #68)**: scope=0x0808611c, date=2026-05-16 — dispatch_equip_slot_state_by_index: 11-entry jump table; v1 described only the in-range callee passthrough path but omitted the out-of-range sentinel (`movs r0,#0x1 @ LAB_0808641a, asm/all.s:205155`); v2 added the concrete sentinel path with address; R4=40/45 in v1
**Re-confirmed (batch #162)**: scope=0x080de924 (`dispatch_pack_card_list_scene`), date=2026-05-29 — wrote "由各 case 子函数决定; 参见 cases at 0x080de96c..0x080df078"; reviewer scored R4=0; this is the function-table dispatch variant (indexed via FUNC_TABLE rather than raw switch jump table) but the R4 rule applies identically — any vague per-case deferral phrase triggers R4=0 regardless of whether the dispatch mechanism is a direct switch or a function-pointer table. Fix: enumerate (a) out-of-bounds sentinel path (state>TERMINAL_STATE=5 → store_pack_selection_to_state is called, then case returns a fixed value), (b) at least one in-range case exit with concrete return value and LAB_ address.
**Re-confirmed (batch #79)**: scope=0x0802be08, date=2026-05-16 — switch hub; v1 wrote "各 case 路径写入 r0" generic phrase with no concrete exit-path enumeration (missing out-of-range sentinel address and dominant case semantics); v2 fixed by enumerating at least two concrete exit paths with LAB_ addresses; same pattern as batch #65/#67/#68 — vague placeholder triggers R4=0 regardless of how the sentinel phrasing differs
