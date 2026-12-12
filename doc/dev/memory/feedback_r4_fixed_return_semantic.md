---
name: R4 固定返回值必须携带语义标注（success/failure path / enum / invariant）
description: 返回值 r0 固定为某个常量（如 0、1）时，不得仅写数值；必须注明该常量的语义含义 + 是否存在失败路径，否则 R4 扣 0 分。
type: feedback
originSessionId: 27279668-4298-4028-8cf8-003e76f8374d
---
当函数体分析显示 r0 始终返回相同常量（最常见：`movs r0, #1` 作为最后一条指令，或函数只有一条路径且无条件分支），executor 容易写出 "r0: u32 (固定返回 1)" 这类描述。这**不满足 R4 要求**：返回值字段必须回答"该常量的业务含义是什么"以及"是否存在返回其他值的失败路径"。

正确格式（三要素：类型 + 含义 + 路径说明）：

- `r0: u32 status (固定 1; 成功标志，无失败路径)` — 最常见的 GBA 工具函数模式
- `r0: u32 result (固定 0; 空集/无匹配，调用方按 0 分支)` — 空查询函数
- `r0: u32 flag (固定 1; release build 消音 stub，debug 有断言路径)` — release no-op
- `r0: void` + "无返回值，仅副作用" — 当 r0 确实无返回语义时，直接用 void

若静态无法确认"是否存在失败路径"（函数体只有一条路径但 caller 检查返回值），置信度注为 med + 列"返回值路径待 runtime 验证"。

**Why**: 批次 #8（15 个函数）中 11/15 在首轮因 R4 描述不完整被扣 0 分。共同特征：函数体末尾 `movs r0, #1` / `movs r0, #0`，proposal 仅写 "returns 1" 或 "r0 = 1（固定）"，没有说明该常量是 success 标志还是别的语义。reviewer 统一以"返回值含义不明确"扣 R4。

例子（部分，更多见 batch #8 eval 文件）：

- 多个 `setup_*`/`init_*` 包装函数：末尾 `movs r0, #1` → 应为 "u32 status (固定 1; 成功标志，无失败路径)"
- 多个 `draw_*/render_*` 函数：无返回值语义 → 应标 "void（无返回，仅副作用）"

**How to apply**:
- executor: **写完参数签名后立即做 R4 自检 gate（禁止跳过）**——
  1. 找到 asm 最后一条写 r0 的指令；若是 `movs r0, #N`，问自己"N 的业务含义是什么？"
  2. 若 N 含义明确（如 success/void wrapper/stub）：写 `r0: <type> <meaning> (固定 N; <含义>; <路径说明>)`
  3. 若 caller 不使用返回值（查 callee caller 全部不做分支）：写 `r0: void (无返回语义; caller 均不使用返回值)`
  4. 若含义不确定：写 `r0: u32 result (固定 N; 含义待 runtime 验证)` + 置信度 med
  5. **禁止**: `r0 = u32 N (固定返回 N)` 或 `returns N` 单行无语义注
  - Re-confirmed 3 次后追加: 0xf0 填充函数 `zero_struct_36bytes` v1 仍漏了语义注，说明自检须作为 Phase 结束前的强制 gate
- reviewer: R4 对"固定返回值"的最低要求：类型 + 含义 + 路径说明；仅写数字或仅写"固定 N"而无语义注 → R4 = 0
- fixer: 找到 asm 末尾 `movs r0, #N`，判断 N 的含义（查 caller 如何使用返回值），补写完整语义行

**First observed**: scope=batch-8-bulk（11 functions），date=2026-05-02
**Re-confirmed**: scope=batch-8-bulk（11 functions），date=2026-05-02 — promoted directly due to 11/15 hit rate in single batch
**Re-confirmed**: scope=0x08015fc8 (`zero_struct_36bytes`)，date=2026-05-05 — v1 R4=0 因 "r0 = u32 0 (固定返回 0)" 缺语义含义与路径说明；v2 补充 "void wrapper; caller indeg=13 均不使用; 固定无意义 0" 后满分；第 3 次复现（场景 init 清零包装函数）
**Re-confirmed**: scope=0x080c8fd8 (`init_window_regs_for_campaign_banner`)，date=2026-05-09 — batch #29; v1 R4 缺路径说明（仅写 "r0: u32 result" 无含义），NEEDS_FIX；v2 补充固定返回值语义（success flag / void wrapper）后 PASSED；第 4 次复现（banner init 类初始化函数）
**Re-confirmed**: scope=0x080d4478 (`tick_zone_card_list_state_machine`)，date=2026-05-10 — batch #36; v1 R4 缺语义含义（tick 状态机函数的固定返回值标注仅为数值），NEEDS_FIX->PASSED after adding semantic annotation; 第 5 次复现
**Re-confirmed**: scope=0x0804d1e4 (`dispatch_sprite_row_anim_by_state`)，date=2026-05-10 — batch #39; v1 R4 用 "通常为处理状态码" 一类含糊措辞描述固定返回值，未给具体业务含义/路径说明，NEEDS_FIX->PASSED after replacing vague phrasing with concrete success/dispatch-result semantic; 第 6 次复现，rule extension: "通常为xx" / "一般用于xx" / "可能是xx" 等模糊措辞与单纯数值描述同样视为 R4 缺语义注，reviewer 直接扣 0
**Re-confirmed (sibling-cluster 透传语义 bulk)**: scope=batch-53 7 functions (0x0809d4fc, 0x0809ed00, 0x0809f704, 0x0809d50c, 0x0809ed10, 0x0809f71c, 0x0809ed20), date=2026-05-15 — all 7 thin-wrapper stub functions in a sibling cluster wrote "透传 X 返回值" without specifying the 0/1 semantic. The wrapped sibling functions (scan_*_for_equip_activation_by_card) already had documented 0=match/1=no-match semantics. Rule extension: when a stub "透传" a callee whose R4 is already documented in a prior proposal or eval, the stub's R4 must copy the concrete semantic (e.g. "透传 callee 返回值 (0=命中并处理, 1=未命中)"), not merely name the callee. "透传 X 返回值" alone without the parenthesised 0/1 path description = R4=0. Self-check gate: after writing "透传" in any R4 line, executor must immediately look up the callee's documented R4 and append its semantic in parentheses.
**Re-confirmed (batch #86, fixed return 1 numeric only)**: scope=0x0804f1dc, date=2026-05-17 — v1 R4 described return value as numeric "1" only, without semantic meaning or path explanation. Function body ends with a single-exit `movs r0,#1` after the callee-save spill prologue. v2 correctly added "固定 1; success/completion indicator, no failure path". R4=0 in v1; cumulative count reconfirmed across sibling cluster batch context.
**Re-confirmed (batch #152, sibling pair fixed-1)**: scope=0x08081d9c + 0x08081db0, date=2026-05-28 — both functions are symmetric siblings (push_effect_slot_by_player_from_node / push_effect_slot_by_opponent_from_node); both v1 proposals wrote R4 as numeric "1" without semantic explanation; reviewer deducted R4=0 on both; v2 corrected to "r0=u32 (1=always; 表示 push 操作已执行, 供调用方推进状态使用)". Sibling pair pattern: when two symmetric siblings both fix a fixed return value in the same batch, both typically carry the same defect — executor should apply the semantic annotation to all siblings simultaneously rather than fixing one and copying the template to the other.
**Re-confirmed (multi-path return missing -1 and 0/1 semantics, batch #157)**: scope=0x080b1400 (`select_activation_placement_slot`), date=2026-05-29 — R4 wrote `r0 = u32 result -- 0 或 1 (激活资格+放置优先级结果)` which is incomplete in two respects: (1) the function has a -1 early-exit path when `check_card_activation_eligible_by_id` returns -1 (propagated as r7=-1 and returned early); (2) the 0/1 semantic was described as a combined formula without distinguishing what each value means (0 = sp[0x18] placement score >= sp[0x1c]; 1 = sp[0x1c] score is strictly higher). Rule extension: when a function has an early-exit sentinel path (typically -1 or 0 from a predicate callee), that path MUST be enumerated in R4 separately from the nominal 0/1 paths; writing only the nominal range without the sentinel is R4=0. Also the distinction between each non-sentinel return code (0 vs 1) must be stated in domain terms, not structural terms.
**Re-confirmed (batch #153, 3 functions fixed-1 in equip zone region)**: scope=0x080850d8 + 0x0808527c + 0x080852cc, date=2026-05-29 — three functions (enqueue_effect_slot_attr_from_bb and two equip zone sprite pair siblings) all wrote `r0 = u32 1 (固定)` with no semantic meaning; all three R4=0; v2 corrected to include done/completion/dispatch-confirmed semantic with path explanation. Note: even when the function is a minimal leaf wrapper (~12 asm lines), the fixed-1 semantic annotation gate is still mandatory — short function body does not exempt executor from the three-element format.
**Re-confirmed (batch#188, incomplete multi-path enumeration — 0x08081b84)**: scope=0x08081b84 (equip state machine dispatch), date=2026-05-31 — EPILOGUE PRESCAN correctly classified this function as Sub-case E (pop{r1};bx r1). However, the R4 section listed only "0=in-progress" as the return value, missing two additional paths: (1) 1=complete from path LAB_08081c4a; (2) -1=dispatch-fail from the `rsbs r0,r0,#0` negation path. This is the multi-path enumeration failure: prescan correctly identifies Sub-case E and correctly finds "exit movs r0,#N" on the main path, but executor stops after finding the first path instead of enumerating ALL structurally distinct code paths. The -1 path via `rsbs r0,r0,#0` (which negates a non-zero value to -1) is the -1 sentinel covered by the batch#157 rule extension (must enumerate early-exit sentinel paths separately). **Rule re-confirmed**: all structurally distinct return code paths must be enumerated in R4; finding the first path via PRESCAN Step B does not complete the R4 analysis. For multi-path state machines, trace every code path to its exit and record the `movs r0,#N` or `rsbs r0,...` value on each path.

**Re-confirmed (batch #160, pack shop indirect-table case stub)**: scope=0x080db4e4 (`clear_pack_shop_scene_step`), date=2026-05-29 — v1 R4 wrote `r0 = u32 1 (固定)` without semantic explanation. The function is an indirect_table case stub (caller 0x080dc884) that resets a state field and confirms completion. Correct R4: `r0 = u8 固定返回 1 (reset done, step cleared — 向 indirect_table dispatcher 确认复位完成)`. Three-element rule applies to indirect-table stubs exactly as to any other fixed-return function: type + meaning + path explanation. Self-check gate: the indirect_table caller context does NOT exempt the semantic annotation — dispatcher callers rely on the documented return value to advance their state machine.

**Re-confirmed (multi-path return with ambiguous "或" — batch#192)**: scope=0x080e0510, date=2026-05-31 — pack-scene duel puzzle region. Executor wrote `r0: u32 result (0 或 1)` with "或" connecting two values but no path description separating them. This is the ambiguous-multi-path pattern: the "或" form collapses Path A (r0=0) and Path B (r0=1) into a single entry without stating which path corresponds to which return value or what the values mean. Fixed to: `r0: u32 (Path A: 0 = <semantic>, Path B: 1 = <semantic>)` with per-path enumeration. Also Re-confirmed: 0x080dafc4 wrong-passthrough sub-variant — executor described exit r0 as `max_stat_value` (from the passthrough model) but actual exit sets r0 to the final comparison result; cross-reference: `adds r5,r0,#0` at entry causes r0 at exit to reflect the function's actual computed value, not the input. The R4 "passthrough" assumption requires proof that r0 was never overwritten after the clobber — if r0 is written at any point in the body before exit, exit r0 is that written value. Rule extension: the word "passthrough" in R4 is only valid if the entire function body contains NO instruction that writes r0 after entry. Cumulative instances confirmed for batch#192.
