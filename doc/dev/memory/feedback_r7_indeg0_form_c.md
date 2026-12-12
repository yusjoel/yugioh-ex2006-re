---
name: r7-indeg-0-form-c-grep-bl
description: "callgraph indeg=0 函数的 R7 不得写 form(b) caller addr，必须用 form(c) 格式附显式 grep 无 fn-ptr 引用证据；同时禁止在 indeg=0 旁声称'仅被 bl 调用'（自相矛盾）。"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 50af281a-573b-41ee-9199-692ca2f3bfc2
---

## 规则

callgraph indeg=0 表示在 Ghidra 分析的静态调用图中没有已知 bl 指令直接调用该函数。此时 R7 有且仅有两种合法处理方式：

**Form (c) — search-not-found（推荐）**:
```
R7 caller: indeg=0 (Ghidra callgraph). Searched `.word 0x<ADDR+1>` (Thumb fn-ptr)
in ROM data sections — not found. Function may be dead code or reachable only via
a runtime-constructed pointer not visible to static analysis.
```

form (c) 的三要素:
1. 明确声明 indeg=0
2. 附 grep/search 命令或结果（`.word 0x<ADDR+1>` 未命中 = Thumb 函数指针未找到）
3. 结论句（dead code / runtime fn-ptr 不可见）

**禁止写法 — 自相矛盾**:

任何同时出现 "indeg=0" 和 "仅被 bl 调用" / "caller: 0xXXXX bl 指令" 的组合是逻辑矛盾：
- 如果 indeg=0，callgraph 中不存在 bl 调用者，不能声称"被 bl 调用"
- 如果有 bl 调用者，indeg 不可能为 0
- 此矛盾直接导致 R7=0

```
# 违规（自相矛盾）
R7: indeg=0 in callgraph，BUT 仅被 FUN_0802ff34 以 bl 调用
# → R7=0，两个命题互斥

# 合规（form(c)）
R7: indeg=0 (Ghidra callgraph). grep `.word 0x0802ff35` in ROM → not found.
Likely dead code or runtime fn-ptr not visible to static analysis.
```

## indeg=0 与形式 (b) 的兼容性

form (b)（addr+tags+role）适用于静态 callgraph 中存在已知 caller 的情况。indeg=0 时不存在已知 caller，form (b) 不适用。若执行 grep 后找到函数指针引用（`.word ADDR+1` 命中），则恢复为 form (b) 用该指针表条目所在的 caller 上下文描述。

## Why

- **batch #82** (2026-05-16): 5 个函数（0x08015fc4 set_scrollbar_cur_pos + 4 个 scrollbar-page siblings）均 indeg=0；v1 proposal 以普通 form(b) 尝试写 caller（或跳过 R7 节）；reviewer 要求补 form(c) 含 grep 证据；v2 补入后满分。首次进入 pool。
- **batch #83** (2026-05-16): 12 个函数（0x0802ff34/0x0802ff58/0x0802ff84/0x0802ffb0/0x0802ffd0 cluster + 0x08024868 + 6 others）；其中 6 个函数 v1 同时声明 "indeg=0 in callgraph" 与 "仅被 bl 调用"，reviewer 指出自相矛盾；剩余函数未提供 grep 证据；全部要求重写为 form(c)。17 实例跨 2 批次，确认为系统性盲点。

## How to apply

- **executor**: Phase 4 step 14 自检 R7 时：先检查 callgraph indeg。若 indeg=0 → 必须用 form(c)；禁止同一行出现 indeg=0 + 任何 caller 地址；附 grep `.word 0x<ADDR+1>` 结果（found → form(b) with fn-ptr context；not found → form(c) dead-code/runtime-ptr 结论）。
- **reviewer**: 见 R7 节同时含 "indeg=0" 和 bl 调用声明 → 自相矛盾，R7=0；见 indeg=0 但无 grep 证据 → R7=0（缺 form(c) 要素 2）。
- **fixer**: 执行 `grep -r "$(printf '\\x%02x\\x%02x\\x%02x\\x%02x' ...)" ROM` 或在 Ghidra 搜索 `.word 0x<ADDR+1>` 数据引用；记录结果（found/not found）并按 form(c) 格式填入 R7 节。

## Plate body internal consistency (sub-rule)

When the R7 callgraph section is corrected from form(b) to form(c) (indeg=0), the plate body opening sentence must also be updated. A plate body that says "本函数被 `hub_function` 调用" while the callgraph section says indeg=0 is an internal contradiction that triggers R2=0. Fixer must search the plate body for "被.*调用" / "called by" / directional caller references and remove or rewrite them when form(c) is applied.

**First observed**: scope=0x08015fc4 + batch#82 (5 functions), date=2026-05-16
**Re-confirmed**: scope=0x0802ff34+0x0802ff58+0x0802ff84+0x0802ffb0+0x0802ffd0+0x08024868 + batch#83 (12 functions), date=2026-05-16
**Re-confirmed**: scope=0x08037894+0x080379d0+0x0804440c, date=2026-05-16 (batch #84) — reviewer initially rejected form(c) compliance and required user intervention to force re-review; root cause: reviewer reverted to form(a/b) strict interpretation even for documented indeg=0 functions; reinforced: see reviewer trigger table entry for explicit acceptance rule.
**Re-confirmed**: scope=batch#90 (16 functions), date=2026-05-17 — worst single-batch cluster recorded: 16/20 functions were indeg=0 (fn-ptr dispatch region), executor wrote "通过函数指针表分派" (via fn-ptr table dispatch) as prose description but stopped short of the explicit grep evidence line (`grep .word 0x<ADDR+1> -> not found`); form(c) three-element template was approximated in prose but the mechanical grep-result line was absent in all 16 cases; R7=0 on all 16; this batch had 5% first-shot PASSED rate (1/20), the lowest since early Phase 1. Root cause: when a full region is dominated by fn-ptr dispatch (>=50% indeg=0 density), executor must treat form(c) as the DEFAULT template for the batch rather than a per-function check, and include the explicit grep evidence line mechanically for every indeg=0 function before submission.
**Re-confirmed (plate-body-caller-reference sub-rule, batch #169)**: scope=0x080ffe38, date=2026-05-29 — R7 callgraph section correctly declared indeg=0 with form(c) grep evidence, but plate body contained the directional caller reference "由 FUN_080ffbec 调用" (called by FUN_080ffbec). This is a direct reproduction of the plate-body-internal-consistency sub-rule: when R7 is form(c), the plate body must contain zero directional caller references of any form. The specific phrase pattern "由 X 调用" (called by X) is the Chinese-language surface of the same violation previously seen in "被 X 调用" and "called by" forms. Fix: remove or rewrite the directional caller sentence in the plate body.

**Re-confirmed (plate-body sub-rule)**: scope=batch#99 (6 functions), date=2026-05-17 — after fixer corrected R7 section from form(b) to form(c) in iter 2, iter 3 was still required because plate body opening sentences contained "被 X 调用" phrasing that contradicted the corrected form(c) callgraph section; R2=0 on all 6 in iter 2; resolution in iter 3: strip all directional caller references from plate body. Confirms the plate-body-internal-consistency sub-rule (added above) is a systematic second-pass failure mode whenever form(b)→form(c) correction is applied.
**Re-confirmed (plate-body fabricated caller addr, batch #111)**: scope=0x080f8f78, date=2026-05-20 — R7 callgraph section correctly declared indeg=0 with form(c) grep evidence, but the plate comment body cited `0x080d88a8` as a concrete caller address. Reviewer grepped asm for `bl.*0x080f8f78` in `0x080d88a8`'s body — no match. The plate caller claim was fabricated and contradicted the form(c) indeg=0 declaration; R2=0. This is a stricter variant of the plate-body sub-rule: the contradiction is not just a vague "被 X 调用" phrase but a specific hex address asserted as a caller without asm verification. Sub-rule extension: any concrete address cited as a caller in the plate body must be verified by `grep "bl.*<SELF_ADDR>" asm/all.s` (or equivalent) before writing; if no match → remove the address from plate body and use addr-only form `(potential caller FUN_XXXXXXXX — unverified)` or omit entirely. When R7 is form(c), the plate body must contain zero directional caller references of any form (phrase or specific address).
**Re-confirmed (positive validation, Phase 3 batch #118)**: scope=batch#118 18 functions (indeg=0 cluster), date=2026-05-20 — 18/20 functions in Phase 3 first batch were indeg=0; all 18 passed R7 first-shot with correct form(c) (indeg=0 declaration + grep .word 0xADDR+1 not-found evidence + dead-code/runtime-ptr conclusion). Zero R7 violations from form(c) in this batch. This is the first Phase 3 batch and confirms that form(c) is now a stable, internalized executor capability: after batch#82 (5 violations) → batch#83 (12 violations) → batch#90 (16 violations) → batch#99 (6 violations) → batch#118 (0 violations), the rule is fully absorbed. The 2 NEEDS_FIX in batch#118 were from r7_caller_tags_empty_list (form(b) named-caller-empty-tags), not from form(c) failures.

## form(c) 两种子情况 (Sub-types A and B)

grep `.word 0x<ADDR+1>` 的结果决定 form(c) 子类型：

**Sub-type A (0 hits — 无 fn-ptr 引用)**:
```
R7 caller: indeg=0 (Ghidra callgraph). grep `.word 0x<ADDR+1>` in data/ asm/all.s → 0 hits.
Likely dead code or reachable only via runtime-constructed pointer not visible to static analysis.
```

**Sub-type B (1+ hits — 跳转表 / fn-ptr 表赋值)**:
```
R7 caller: indeg=0 (Ghidra callgraph). grep `.word 0x<ADDR+1>` in data/ asm/all.s → 1 hit:
  data/xxx.s:<offset> .word 0x<ADDR+1>  @ fn-ptr slot in gMenuState+0x234 jump table
Function is reachable as a fn-ptr table entry; no direct bl caller found.
```

Sub-type B is equally valid: the grep evidence is present and honest. Reviewer must accept both sub-types at full R7 score as long as all three form(c) elements are present (indeg=0 declaration + grep result line with hit count + conclusion sentence).

**HARD GATE — grep evidence required (batch #121, 9 instances)**:
Executor must actually run the grep and record the result. Writing "appears to have no references" or "not directly called" without a concrete grep result line (even 0 hits) violates element 2 and forces R7=0. The grep must be mechanically executed and the hit count recorded verbatim.

**Re-confirmed (Phase 3 batch #121, 9 functions)**: scope=batch#121 campaign_card_select_handler cluster + scene step table functions, date=2026-05-21 — 9 NEEDS_FIX from form(c) missing grep evidence. Executor wrote form(c) declarations ("indeg=0, no direct caller") but omitted the explicit grep result line in all 9 cases. Reviewer required the mechanical grep line. Fixer ran grep for each and reported either 0 hits (Sub-type A) or 1 hit (fn-ptr table slot in gMenuState+0x234 — Sub-type B); reviewer accepted both as R7 full score. This is the largest single-batch form(c)-grep-evidence failure recorded. **Root cause**: executor treated form(c) as a textual description pattern rather than a mechanical grep step; the grep execution was skipped. Reinforcement: form(c) is a two-phase procedure — (1) declare indeg=0, (2) run grep and write the result line. Step 2 cannot be inferred or approximated; it must be executed.
**Re-confirmed (positive validation, Phase 3 batch #122, 16 indeg=0 functions)**: scope=batch#122, date=2026-05-21 — 16/20 functions in batch#122 were indeg=0; all 16 executed the 3-step form(c) procedure (indeg=0 declaration + grep `.word 0x<ADDR+1>` with recorded hit count + dead-code/fn-ptr-table conclusion) with zero R7 violations. This is a direct positive validation of the HARD GATE v2 (batch#121 upgrade): after 9 form(c)-grep failures in batch#121 → 0 failures in batch#122. The HARD GATE v2 upgrade (executor must actually run grep and record the result) has been fully absorbed. The 6 NEEDS_FIX in batch#122 were from R6 shift arithmetic (4x) and R3 range identifiers (2x), not from any form(c) failure.
**Re-confirmed (plate-body-caller-reference sub-rule, Phase 4 batch #173)**: scope=0x0801ac28, date=2026-05-30 — banlist scroll region; R7 callgraph section correctly declared indeg=0 with form(c) grep evidence, but the plate body contained the directional caller reference "FUN_0801aa54 调用" (called by FUN_0801aa54). This is the same violation as batch#169 (0x080ffe38, "由 FUN_080ffbec 调用") — Chinese directional caller phrase in plate body while form(c) applies. The sub-rule is clear: when R7 is form(c), the plate body must contain zero directional caller references of any form. Co-occurred with an R6 bare-literals violation (0xf/0x7f unnamed in Constants block). Both fixed in single iteration. Phase 4 entry: confirms plate-body sub-rule recurs across phase boundaries.

## Sub-type C: WRONG-GREP-SOURCE — fn-ptr `.word` grep is NOT a substitute for the authoritative callgraph callee-column grep

form(c) Sub-type A relies on `grep .word 0x<ADDR+1>` (Thumb fn-ptr) returning 0 hits as evidence the function has no fn-ptr table reference. But **this grep only covers fn-ptr table assignments — it does NOT detect direct `bl` callers**. A function can have `.word 0x<ADDR+1>` = 0 hits (no fn-ptr slot) AND still have multiple direct `bl` in-edges. Declaring indeg=0 form(c) on the strength of the fn-ptr grep alone is a false-indeg=0 error.

**The authoritative indeg comes from the callgraph CSV callee-column, not from the fn-ptr grep.** Before writing any form(c), executor must run:

```bash
grep ",0x<SELF_ADDR>" temp/ghidra-funcs-callgraph.csv | wc -l   # callee_addr column = SELF → count of direct bl callers
```

The CSV columns are `caller_addr,callee_addr`. A row where the SECOND column = SELF is a direct `bl` caller. If this count is > 0 → form(b) with those callers, NOT form(c). The fn-ptr `.word` grep is a SECONDARY check (distinguishes Sub-type A from Sub-type B WITHIN a genuine indeg=0 function); it is never the primary indeg determination.

**Decision order (mandatory)**:
1. `grep ",0x<SELF_ADDR>" temp/ghidra-funcs-callgraph.csv | wc -l` → if N>0, form(b) with N callers. STOP.
2. Only if N=0 → run `grep .word 0x<ADDR+1>` to distinguish Sub-type A (0 hits) from Sub-type B (1+ hits fn-ptr slot).

**Re-confirmed (Phase 5 batch#198 — fn-ptr-grep-only false-indeg=0, 2 functions)**: scope=0x08064654 + 0x080659e8, date=2026-05-31 — region 0x08063d04..0x08071d64 (equip/effect-node sprite-display + neo_daedalus eligibility + tick state machine cluster). Both functions declared indeg=0 form(c) on the basis of `.word 0x<ADDR+1>` fn-ptr grep returning 0 hits. The authoritative callgraph `grep ",0x08064654" temp/ghidra-funcs-callgraph.csv` returns 4 direct `bl` callers (0x0806882c/0x0806d3d8/0x0807158c/0x0807c750); `grep ",0x080659e8"` returns 4 callers (0x080690dc/0x08072ce4/0x08074770/0x0807c590). Both are true indeg=4, NOT indeg=0. Root cause: executor used the fn-ptr `.word` grep as the indeg determination instead of the authoritative callgraph callee-column grep — the fn-ptr grep correctly returned 0 (no fn-ptr table slot) but missed the 4 direct bl callers each. This is the same family as batch#188 "grep-count-default-to-zero" and batch#190 "render-helper-multi-caller" (executor declaring indeg=0 without reading the authoritative callee-column count), here surfacing as a WRONG-GREP-SOURCE sub-variant: the executor ran A grep, but the wrong one. Both resolved in single iteration to form(b) with verified callers. **Hard rule**: the callgraph callee-column grep is the authoritative indeg source; the fn-ptr `.word` grep only sub-classifies a confirmed indeg=0 function (A vs B). Never invert the order.
