---
name: function-body-boundary-misread-executor-must-delimit-start-next-label-before-reading-asm-body
description: "Executor must establish the exact function boundary [start_label .. next_function_label) before reading bl/callee/literal targets from the asm body; running past the end into the next function produces an entirely wrong proposal."
metadata: 
  node_type: memory
  type: feedback
  originSessionId: f35abd73-33b3-40ea-b50d-320727cda4cd
---

## 规则正文

Executor 在读任何函数的 asm body 之前，必须先确定两个锚点：

1. **起始锚点**: 目标函数在 `asm/all.s` 中的标签行（`@ 0807c388` 等）
2. **终止锚点**: 紧随其后的下一个函数标签行（`@ 0807c474` 等），作为上界（不含）

所有 `bl`/callee 目标、literal pool 引用、状态机路径枚举，都必须 **严格限定在 [起始锚点, 终止锚点) 之内**。读到或越过终止锚点的任何指令都属于相邻函数，不得引用。

**实践步骤**（在 Phase 1 读函数体时）：

```
1. Grep "@ <ADDR>" asm/all.s — 定位起始行号 LINE_START
2. 从 LINE_START 向下 grep 下一个 "^ *FUN_[0-9a-f]" 或 "@ 0[89][0-9a-f]{6}$" 标签 — 得到 LINE_END
3. Read asm/all.s offset=LINE_START limit=(LINE_END - LINE_START)
4. 所有 bl/callee 分析只使用上述范围内的行
```

**次生问题——错误的 callee 导致名称完全错误**：如果 executor 偷跑到下一个函数的 bl 目标，会把 neighboring 函数的 callee 当成本函数的 callee 列入 R5/R2/调用图，进而推导出错误的 proposed_name + plate，得分通常 10-25/45（最低分区间）。整个 proposal 必须从头重写；不能只修 callee 列表。

**Sub-variant A — asm-line-offset-disconnect（batch#167）**：读取的行号范围整体偏移 ~600 行，从头读错（batch#167: 0x080f9e20/080f9ed4 读到了完全不同的函数）。解法相同：先 grep 精确锚点行号。

**Sub-variant B — past-end overrun（batch#187）**：起始行号正确，但未建立终止锚点，读完目标函数后继续读入下一函数体。批#187 三函数：0807c388（越界到 FUN_0807c474 的 callees）、0807c7f0（边界 0807c7f0..0807c878，仅 2 callee，executor 描述了不同函数）、0807d59c（包含了 FUN_0807d69c 的 LP indicator callees 0807d6ae/d6ce/d6e2，这些在真实边界 0807d59c..0807d658 之外）。

两个子变体的共同根因：executor 没有在 Phase 1 建立终止锚点，只有起始锚点。

**Why**: 被烫的故事

- batch#167 (2026-05-29): 0x080f9e20 + 0x080f9ed4 — 读错行号 ~600 行，两份 proposal 完全错误（BG tilemap vs. 实际 OAM VRAM init），得分极低。
- batch#187 (2026-05-31): 0x0807c388 + 0x0807c7f0 + 0x0807d59c — 读过函数末尾进入相邻函数，proposed_name/plate/callee/R4 全部基于错误 asm，分别得 15/45、10/45、25/45（批次最低）。

**How to apply**:
- executor: Phase 1 读函数体时，Grep 定位起始行号后，立即再向下 grep 找下一个函数标签行作为终止锚点；Read 只传 [LINE_START..LINE_END) 范围；提交前对 bl 目标逐条确认其地址 >= ADDR_START 且 < ADDR_END（越界 bl 地址是 past-end overrun 的直接信号）。
- reviewer: 若 R2/R3/R5/调用图中出现的 bl 目标地址与 batch 列出的函数边界范围不符（bl 目标 > ADDR_END），直接判定 boundary misread，全项扣分。
- fixer: 确认边界后完整重读函数体，不得复用已有 proposal 结构（callee 列表错误时其他所有 R 均受影响）。

**First observed**: scope=0x080f9e20/080f9ed4 (batch#167 Sub-variant A asm-line-offset), date=2026-05-29
**Re-confirmed**: scope=0x0807c388/0x0807c7f0/0x0807d59c (batch#187 Sub-variant B past-end-overrun), date=2026-05-31
**POSITIVE VALIDATION (batch#188 — HARD GATE first-deployment success, zero boundary overruns)**: scope=region 0x0807f974..0x08083e14 (equip slot eligibility predicate + tick equip activation/LP/placement display state machine cluster), date=2026-05-31 — The BOUNDARY DELIMITATION HARD GATE (Phase 1 pre-read [start..next_label) step) was injected into analysis-executor.md after batch#187's 3 past-end overrun failures. Batch#188 is the first deployment of this gate. Result: ZERO boundary-overrun proposals out of 20 functions (vs 3/20 in batch#187). All bl targets in all 20 proposals fell within the correct [ADDR_START..ADDR_END) window. The gate worked on first deployment, confirming the pre-read step is both feasible and sufficient to eliminate the Sub-variant B past-end overrun failure mode. This is the same pattern as other structural HARD GATEs in this project: first-deployment after a batch-scale failure immediately closes the failure mode.

**NEW SUB-VARIANT C — L1-evidence-line-range-cites-wrong-function (batch#194)**: scope=0x080fb134 (`init_pack_card_info_page`), date=2026-05-31 — the function boundary misread failure class extends beyond bl/callee reads into R8 L1 evidence citation. Executor wrote L1 asm line range 438510-438610, but line 438510 is the START of the adjacent function `tick_pack_fadein_with_stats`; the correct body of `init_pack_card_info_page` is lines 437881-438509. The boundary delimitation discipline (grep `@ <ADDR>` to find LINE_START, then grep next function label to find LINE_END) must be applied BOTH when reading the function body for proposal content AND when writing the L1 evidence line range in R8. A mismatched L1 line range invalidates the R8 high confidence claim. **Rule extension**: after establishing [LINE_START..LINE_END) in Phase 1, record those exact numbers; reuse them verbatim when writing R8 L1 — do not re-derive by memory or approximation.

**POSITIVE VALIDATION (batch#189 — 2nd consecutive clean, WIDE SPREAD confirmed)**: scope=region 0x08083f4c..0x080b40d8 (equip activation/LP/target display tick + hydrogeddon/tribe equip dispatch + zone pair hit count hub indeg=15 + best target slot scoring + puzzle text render), date=2026-05-31 — BOUNDARY DELIMITATION HARD GATE held for 2nd consecutive batch, including the indeg=15 hub 0x0809077c with many callees. All bl targets across all 20 functions fell within their correct [ADDR_START..ADDR_END) windows — including the hub function whose many outgoing calls to its callee list were correctly bounded. 2-batch clean run (#188 + #189) after batch#187's 3-overrun failure confirms the gate is stable beyond first deployment.

**POSITIVE VALIDATION (batches #190-#194 — 5-batch sustained clean run, scattered region confirmed)**: scope=batches #190+#191+#192+#193+#194 (wide scattered region 0x080b41b4..0x0810d404 covering pack-scene, equip, banlist, SIO, sound engine sub-regions), date=2026-05-31 — BOUNDARY DELIMITATION HARD GATE held continuously for 5 more batches across a highly scattered code region (multiple sub-systems, non-contiguous addresses). Zero past-end overrun failures across all 100 functions in these 5 batches. Note: batch#194 did produce a boundary-related failure (Sub-variant C: L1 evidence line range cited wrong function body), demonstrating the gate must also cover R8 L1 citation, not only bl/callee reads. The bl/callee boundary gate is fully stable; the L1-evidence-range extension (Sub-variant C rule above) addresses the remaining gap.

**Re-confirmed Sub-variant C (Phase 5 batch#203)**: scope=0x080fdd3c, date=2026-06-02 — challenge/puzzle unlock applier + scattered region. R8 L1 evidence line range cited as 442526-442700, but function ends at asm line 442596 (bx r1 epilogue); the range overran 104 lines into subsequent functions. Correct range: 442526-442596. Fix: after establishing LINE_END by grepping the next function label, verify that the R8 L1 line range upper bound does not exceed LINE_END. This is the second occurrence of Sub-variant C (first: batch#194 0x080fb134), confirming the L1-evidence-range boundary discipline is a persistent gap that must be addressed by the same pre-read step: record LINE_END from Phase 1, use it as a hard upper bound for R8 L1 citations.

**Re-confirmed Sub-variant C x2 (Phase 6 batch#205)**: scope=0x0801fec0 + 0x080563cc, date=2026-06-02 — scattered banlist/name-input + equip activation cluster. (a) 0x0801fec0: L1 line range cited as 25548-68931 (43,383 lines); true function end is line 26089; overran 42,842 lines into FUN_080392da and far beyond. The 43,383-line span is extreme — triggered by a large jump-table function where executor apparently misjudged the function length by orders of magnitude. (b) 0x080563cc: L1 line range cited as 128172-128452; true end is 128358; overran 94 lines. Both fixed by establishing LINE_END anchor first, then capping L1 range at LINE_END. **Pattern note**: large functions with big jump tables are high-risk for extreme L1 overruns — the executor may try to encompass the entire table range without anchoring the function's own epilogue. KEY RULE reinforced: for any large/complex function, the function's own bx/pop epilogue address is the LINE_END hard cap regardless of how many jump table entries exist after it. Cumulative: Sub-variant C now has 4 confirmed instances across batches #194, #203, #205 (x2).

**Re-confirmed Sub-variant C (Phase 6 batch#206)**: scope=0x080b5d98 (`restore_equip_dispatch_frame`), date=2026-06-03 — equip-target AI hub + pack-card-display tick/render cluster. L1 line range cited up to line 304244 which is the label `restore_equip_dispatch_frame:` (a separately named function); true end of the current function is line 304239. Overrun of 5 lines — small in magnitude but still the wrong function body. Cumulative: Sub-variant C now has **5 confirmed instances** across batches #194 (#1), #203 (#2), #205 x2 (#3+#4), #206 (#5).

**STRONGER GATE PROPOSAL (5-instance threshold reached)**: With 5 Sub-variant C instances across 6 batches, the existing rule (establish LINE_END from Phase 1 and reuse verbatim in R8 L1) has not fully closed the failure mode. The proposed additional executor step is: after writing the R8 L1 line range, grep the asm listing for the first function-label line AT OR AFTER the cited L1 end (`grep -n "^[a-zA-Z_]" asm/all.s | awk -F: '$2 > LINE_END_CITED {print; exit}'`) and assert that the grep result's line number is strictly GREATER than the cited L1 end — if the grep finds a label line AT the cited end (i.e., the cited end line IS a function label), the L1 range is overrunning into the next function and must be reduced by 1. This mechanical check adds one grep + one comparison and would have caught all 5 Sub-variant C instances. **Recommended action**: inject this as a mandatory executor self-check step in analysis-executor.md Phase 1 sub-step for R8 L1 citation, adjacent to the existing BOUNDARY DELIMITATION HARD GATE.
