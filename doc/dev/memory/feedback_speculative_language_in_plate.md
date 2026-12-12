---
name: plate comment 禁止主观推测词 — 必须以 callsite 事实替代
description: plate comment 中出现"推测/可能/大概/似乎/应该是"等主观推测表述 → R2=0；必须替换为具体 callsite 引用或 asm 字面量证据。
type: feedback
originSessionId: 143fa6ef-2082-438c-b8f7-9c93d842bbc2
---
plate comment（函数描述正文）是 reviewer 评估 R2（Plate quality）的直接依据。其中出现任何主观推测词即视为"描述质量不合格"：

禁止词列表（同 R9 零容忍词表，适用范围扩展至 plate 正文）：
- 推测、可能、大概、似乎、应该是、我认为、我觉得、可能是、**疑为**
- "可能代表 X"、"推测该值为 Z"、"应该是 Y 函数调用"、"疑为 Z"

**修复策略（caller-tag 事实替换）**：

当 executor 对某个参数值或行为无法静态确认时，正确做法是：

1. 找到一个 callsite（caller 的 bl 指令地址）
2. 追踪该 callsite 传入的实际参数值（静态可见的立即数或寄存器来源）
3. 将推测表述改写为事实引用：

```
# 违规（R2 = 0）
推测 r0 代表 LP counter 索引

# 合规（R2 满分）
caller_08096f20 静态传入 r0=0（LP 计数器索引 0，player 侧）
```

若多个 callsite 传入不同值，枚举各 callsite 的传入值：

```
# 合规（枚举形式）
callsite_08031380: r1=flag=0x01（类型 A）
callsite_0803142c: r1=flag=0x02（类型 B）
```

若真正无法静态确认（全局状态、运行时条件），使用"待 runtime 验证"格式并列入置信度 / 升级路径节，**不要在 plate 正文中写推测**。

**Why**: batch #26 中两个函数 0x08096ecc (zero_duel_lp_display_counters) 和 0x08031348 (find_lp_entry_by_flag_and_type) 的初版 plate 分别包含"推测"表述，reviewer 判 R2=0（NEEDS_FIX）。fixer 将推测替换为具体 caller-tag 引用后两函数均 PASSED。

**How to apply**:
- executor: Phase 4 自检时扫 plate 正文是否含禁止词列表中任一词；命中 → 找 1 个 callsite → 改写为"caller_XXXXXXXX 静态传入 rN=V"形式，再删除推测表述。
- reviewer: plate 正文（非置信度节）出现推测词 → R2=0，要求 NEEDS_FIX 替换为 callsite 事实。
- fixer: 优先从 Ghidra callgraph 取第一个 callsite 地址，追 bl 前 2-3 条指令确定参数值，改写后提交。

**First observed**: scope=0x08096ecc, date=2026-05-09
**Re-confirmed**: scope=0x08031348, date=2026-05-09 (同 batch #26)
**Re-confirmed**: scope=0x08095b3c, date=2026-05-10 (batch #38, get_lp_display_state_word, "可能代表" → caller cmp/bne evidence)
**Re-confirmed**: scope=0x080195fc, date=2026-05-16 (batch #82) — plate contained "可能通过函数指针..." describing an indirect call mechanism; fix: replaced with callsite static evidence showing the fn-ptr table lookup path; same root cause (static analysis incomplete, executor wrote speculation instead of tracing the actual callsite).
**Re-confirmed**: scope=0x0801a7d0+0x0801c710+0x0801e294, date=2026-05-16 (batch #83) — 3 functions contained speculative language in plate bodies; all ruled R2=0 by reviewer; same root cause pattern (new Phase 2 region, executor reverted to speculation when static evidence was incomplete rather than tracing callsites). Third batch in Phase 2 entry where this failure mode concentrated in a new address cluster.
**Re-confirmed**: scope=0x080432a8+0x080436e8, date=2026-05-16 (batch #84) — 2 functions used "可能" in plate body; R9 auto-triggered (zero-tolerance word); fix required replacing speculation with callsite-traced facts. Note: "可能" is both R9-zero-tolerance (CLAUDE.md list) and R2=0 (speculative language); both deductions apply simultaneously.
**Re-confirmed (fix-introduced speculative language)**: scope=0x080618d4+0x080619f0, date=2026-05-17 (batch #91) — both functions were originally NEEDS_FIX for R7 reasons; during iter-1 fixes executor added form(c) indeg=0 documentation and inserted speculative phrases "可能由运行时函数指针分发触发" (0x080618d4) and "可能修改效果链状态" (0x080619f0) in the plate body; reviewer scored R2=0 in iter-2 on both. Root cause: when executor adds required documentation (form(c) indeg=0 runtime dispatch explanation) it reverts to speculative phrasing rather than using factual templates. Sub-rule: when documenting form(c) runtime dispatch, use the factual fixed template "reachable only via runtime fn-ptr dispatch (grep bl 0xADDR = 0 direct callers)" — NOT "可能由运行时分发触发" or any equivalent speculative phrasing. The indeg=0 fact itself (confirmed by grep) is the evidence; no speculation is needed or permitted.
**Re-confirmed**: scope=0x0810d128, date=2026-05-20 (batch #114, sound engine cluster) — plate body contained "推测" language describing a parameter role or behavior; reviewer scored R2=0. Root cause: in a new address cluster (sound engine / freq slot), executor lacked static callsite evidence and fell back to speculation instead of tracing a callsite. Same fix pattern: locate one callsite bl, trace 2-3 preceding instructions for literal param values, replace speculative phrase with "caller_XXXXXXXX 静态传入 rN=V" form. This is a recurring cross-cluster failure: speculation appears whenever executor enters an unfamiliar subsystem and static evidence is sparse.
**Re-confirmed**: scope=0x080e0ff0, date=2026-05-29 (batch #162) — `find_standard_challenge_index`: plate body contained "故推测为 dead code 或通过函数指针间接调用" to explain indeg=0; reviewer scored R2=0 AND R9=0 (双扣: speculative_language_in_plate + zero-tolerance word "推测"); fix template for form(c) indeg=0: write "callgraph indeg=0; grep `.word 0x080e0ff1` asm/all.s -> 0 hits, dead code." — the grep result IS the evidence, no speculation needed. Sub-rule: when a function is indeg=0 and the plate must explain why it lacks callers, ALWAYS use the grep-evidence-only template without any "推测/可能/possibly/presumably" framing. The form(c) documentation in R7 already handles the technical explanation; the plate body should simply state the observable fact.
**Re-confirmed**: scope=0x08061988, date=2026-05-23 (batch #138, equip-eligibility cluster) — plate body contained "(如特定游戏阶段或计数条件)" parenthetical; "如" introduces a speculative exemplar list rather than a concrete callsite fact. Reviewer scored R2=0. Root cause: executor used an illustrative parenthetical to soften an uncertain condition description instead of either (a) tracing a callsite to confirm the concrete condition name, or (b) omitting the parenthetical entirely and stating the asm-observable predicate directly. Sub-note: this failure occurred in an otherwise high-quality batch (19/20 first-shot, 95%), showing the pattern surfaces even in high-performance batches as a low-frequency residual; it is not cluster-fatigue but single-instance precision failure.
**Re-confirmed (fixer-introduced "疑为" while fixing "或为", batch #167)**: scope=0x080fa3a8, date=2026-05-29 — v1 plate contained "或为辅助函数" (speculative); reviewer scored R2=0. Fixer v2 replaced that phrase but introduced **"疑为"** (also forbidden, added to list in batch#165) in the same revision — scoring R2=0 again, reaching P0_FAILED. v3 deleted all speculative language and passed. **New sub-rule: fixer-introduces-new-forbidden-word**: when fixer edits a plate to remove a speculative word, it must grep the resulting plate body against the full forbidden-words list (推测/可能/大概/似乎/应该是/我认为/我觉得/可能是/疑为) before submitting the fix. Simply substituting one speculative phrase for another is not a fix; it restarts the NEEDS_FIX cycle and risks P0_FAILED. Prevention: fixer's plate-edit step must end with `grep -E "推测|可能|大概|似乎|应该是|我认为|我觉得|疑为" <proposal>` and confirm 0 hits before submitting.

**Re-confirmed (new word "疑为", batch #165)**: scope=0x080f0134, date=2026-05-29 — plate body contained "疑为" (literally "suspected to be") as a speculative hedge for an uncertain behavior; reviewer scored R2=0. "疑为" is a new Chinese speculative word not previously listed explicitly in the forbidden-words list; semantically equivalent to "推测" / "可能是" (both mean "suspected to be / probably is"). Fix: replace "疑为 X" with a callsite-traced fact "caller_XXXXXXXX 静态传入 rN=V" or a direct asm-literal citation. **Forbidden-list update**: "疑为" added as an explicit banned word. The complete Chinese speculative cluster now covers: 推测/可能/大概/似乎/应该是/我认为/我觉得/可能是/疑为. Region: format-text cluster (0x080f0xxx), SIO deck-sync + glyph rendering area. Single-function miss in a 60% first-shot batch; confirms the pattern is not cluster-fatigue.
**Re-confirmed (Phase 4 batch #193)**: scope=0x080f9b58, date=2026-05-31 — SIO deck-sync / banlist region. Plate body contained `可能` as a hedge for an uncertain state-machine path behavior; reviewer scored R2=0. Fix: replace with the static asm-observable predicate (direct cmp/bcc branch condition). Confirms the pattern persists in Phase 4 pure-predicate clusters; "no side effects" functions are not immune to speculative language in the description of their logic paths. Fourteenth independent recurrence.
**Re-confirmed (Phase 4 batch #172, 2 instances — "推测清屏" and "推测含 assert")**: scope=0x0801722c, date=2026-05-30 — Phase 4 first batch, name_input / banlist password-input region; plate body contained "推测清屏" and "推测含 assert" to describe two path behaviors; reviewer scored R2=0 on both phrases. Root cause: executor encountered a function with opaque callee semantics (indeg=0, region-entry batch) and defaulted to speculative hedging instead of tracing one callsite. Both are static paths: "清屏" is asm-visible (BG tile write), "assert" is asm-visible (bl assert_addr). Fix: replace with literal asm observation "asm lines X-Y: bl <zero_bg_tiles> / bl <assert_fn>". Region: 0x0801722c (decode/encode char to vram cluster). Confirms the pattern persists at Phase 4 start, consistent with prior "new-region-entry" observations (batch#82 Phase 2 start, batch#118/#124 Phase 3 start).
**Re-confirmed (Phase 5 batch #203)**: scope=0x080ed52c, date=2026-06-02 — challenge/puzzle unlock applier + SIO deck sync + scattered region. Plate body contained `可能` inside the R7 form(c) indeg=0 justification text ("可能通过更高层间接调用链到达"); reviewer scored R2=0. **Locus pattern**: the R7 indeg=0 justification prose is a recurring insertion point for speculative hedging — executor correctly reports callgraph indeg=0 by grep evidence but then adds a speculative "可能…" clause trying to explain why (instead of simply relying on the grep fact). **Sub-rule**: the form(c) factual template ("callgraph indeg=0; grep output = 0 direct callers") is self-sufficient — no "可能由…" explanatory clause is needed or permitted. Fifteenth independent recurrence.
