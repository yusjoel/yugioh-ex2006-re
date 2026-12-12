---
name: R7 topo 顺序下 pending caller 的合法形式（in-closure addr+tags+role）
description: topo 排序保证 callee 先于 caller 命名；当所有 caller 均为 FUN_* 未命名时，R7 不得扣分只要 plate 包含 addr+tags+一句角色描述；reviewers 和 rubric 强制要求"已命名 caller"会导致 R7 在闭包内大面积结构性扣分
type: feedback
originSessionId: 88a4beba-8248-4a2b-b514-7a786b7dd45d
---
R7（caller 上下文锚定）的原始写法要求 plate 含"已命名 caller"。这在 topo 排序命名体系下存在结构性矛盾：topo 排序保证 callee 先于 caller 命名，因此**非根函数的所有 caller 在 callee 被命名时大概率尚未命名**（它们在 topo 队列的后续位置）。若严格要求"已命名 caller"，则绝大多数非根函数的 R7 在第一轮 review 时就必然扣 0 分——这与 R7 "锚定 caller 上下文"的原意背离，只是机械检查符号表是否同步。

**正确的 R7 三种合法形式（已写入 SKILL.md）**：

- **(a) 已命名 caller** — `main_dispatch_loop`、`enter_deck_edit_page` 等语义名（首选，当 caller 已命名）
- **(b) In-closure pending caller** — `addr 0x0xxxxxxx`（8 位 hex）+ naming-proposals.csv 中该函数的 `tags`（`;` 分隔）+ 一句简述调用角色。这是当 caller 是同一 closure 内待命名函数（topo 后续位）时的标准形式。
- **(c) Indirect dispatch** — 通过 fn_ptr 表间接调用时，注明表地址 + entry 序号 + 触发根函数。

形式 (b) 的完整示例：
```
调用方 addr 0x08018774（tags: font_jp;name_input，调用 1 次，name_input 字符高亮渲染，待命名）
```

**Why**: 此规则演化经过两次循环才完整确认：

- **0x08014470** (`copy_str_unbounded`, 2026-05-02): 首次发现 R7 规则与 topo 排序不兼容的迹象——caller 是模块前缀列表而非具名符号；pool 条目 `rubric-role-boundary` 记录"评分标准若要求 executor 执行角色边界外的动作则首轮 PASSED 在结构上不可能"。问题已感知但尚无 R7 具体解法。
- **0x080183d0** (`render_jp_text_to_vram_obj`, 2026-05-02): 直接触发 R7 结构性缺陷。两个 caller（0x08017b44、0x08018774）均为 topo 后续待命名函数。v1 fixer 按旧规则补写 addr+tags+role，但 v2 reviewer 仍按旧规则扣 R7=0（"两 caller 均为 FUN_*，无语义名可用"）。用户 mid-loop 介入：放宽 R7 接受形式 (b)；v3 以形式 (b) 满足所有要求，R7 从 0 升至 5 并 PASSED。pool 条目 `rubric-role-boundary` 晋升为本 feedback。

**How to apply**:
- **reviewer**: 检查 R7 时，若 plate 含 `addr 0x0xxxxxxx` + tags + 一句角色描述，且 tags 可通过 `naming-proposals.csv` 验证 → R7 = 5 分（形式 (b) 满足），不得以"caller 未命名"为由扣分。验证步骤：grep `naming-proposals.csv` 确认该地址的 tags 列与 plate 所写一致。
- **fixer**: 当清单项 #N 要求修复 R7 且所有 caller 均未命名时，直接写形式 (b)：从 `temp/complete_callgraph.csv` 取 caller 地址，再 grep `naming-proposals.csv` 取 tags，写一句描述 caller 的角色（几次调用、什么场景）。不要等 caller 先命名再回头修 R7。
- **executor**: 在 Phase 3 写 plate 时，若 caller 均为 FUN_*，主动使用形式 (b)，不要留空、不写"调用方未知"、不写"待确认"。"待确认"是未完成占位符，reviewer 视同空缺扣 R7=0。预期 reviewer 以形式 (b) 通过 R7；若 reviewer 仍扣分，这是 rubric 实现的 bug，应停下求助用户。

**First observed**: scope=0x08014470, date=2026-05-02 (rubric-role-boundary pool)
**Re-confirmed**: scope=0x080183d0, date=2026-05-02 (R7 mid-loop rule evolution)
**Re-confirmed**: scope=0x080f61e4 + 0x080f6578, date=2026-05-02 (batch #4: executor wrote "待确认" in caller role field for all callers → R7 deducted; fix required concrete static-derived role per caller even when caller is unnamed FUN_*)
**Re-confirmed**: scope=0x08102538 + 0x08102620 + 0x081031a4, date=2026-05-02 (batch #7: 3 functions used "待确认" as caller role placeholder; Phase 4 self-check did not include an explicit R7 pending-caller scan)
**Re-confirmed**: scope=0x080e8b6c, date=2026-05-06 (campaign-6: executor wrote "未命名调用者" as the role field — semantically equivalent to no role; form (b) requires a functional description of what the caller does, not a label for the caller's naming state; "未命名调用者" = R7=0)
**Re-confirmed (batch-parallel all-callers-missing-role)**: scope=0x0803b5c0 + 0x080eef0c, date=2026-05-08 — batch #20 #13; executor listed callers with addr but no role description (wrote only the address or "addr ~" placeholder); reviewer deducted R7 for both; fix: for each FUN_* caller, read caller asm at the bl site and write one concrete sentence: what the caller does and why it calls this function. "addr ~" or addr with no role sentence = R7=0.
**Re-confirmed (indeg=1 caller with tags but no hex addr)**: scope=0x080cf3b0 + 0x080cd33c, date=2026-05-08 — batch #20 #16; both functions have indeg=1; executor wrote form "(唯一 caller, indeg=1, tags: card_display vram font_jp)" with no hex address; reviewer deducted R7=0 for both; fix: always include the concrete 8-digit hex address of the callsite instruction (e.g. `0x080c824e`) even when indeg=1 — "唯一 caller" is not a substitute for the address. Tags alone do not constitute form (b).
**Re-confirmed (self-reference addr)**: scope=0x0805b164, date=2026-05-08 — executor wrote the function's own address (0x0805b164) as the caller address in R7, creating a self-reference loop; this is a mechanical transcription error. A function cannot call itself in this pattern — any addr matching the function under analysis in the caller field is invalid regardless of the tags or role description written alongside it. Reviewer must verify caller addr != function addr before awarding R7 points.
**Re-confirmed (self-reference addr + sibling-as-caller)**: scope=0x0803b910 + 0x0803b980, date=2026-05-08 — two distinct R7 caller-identity errors in the same batch: (a) 0x0803b910 executor again wrote the function's own address as its caller (same self-reference pattern as 0x0805b164); (b) 0x0803b980 executor listed sibling function 0x0803b910 as a caller when that sibling does not actually call 0x0803b980 — the confusion arose from both functions being adjacent in address space and sharing similar tags. Rule extension: before writing any caller addr in R7 form (b), executor must (1) confirm addr != self, and (2) confirm the listed addr appears as a bl target leading to this function in callgraph data, not merely as a nearby sibling.
**Re-confirmed (sibling-description copy-pasted as caller + approximate addr)**: scope=0x080a4134 + 0x080a4058, date=2026-05-08 — (a) 0x080a4134 executor copied the caller role description verbatim from sibling 0x080a422c (describing 0x080a422c's semantics rather than the function under analysis), and the callsite addr listed (0x080a42c4) is the bl from 0x080a42b0 to sibling 0x080a422c, not a bl to 0x080a4134; role description and callsite addr must both be derived from the actual bl that calls the function under analysis, not from a sibling. (b) 0x080a4058 executor wrote "约 0x080a4040" using the approximation character 约 — form (b) requires an exact 8-digit lowercase hex address; 约/~/≈/range expressions are treated as absent and R7=0. Combined rule: any approximation or derivation from a sibling's callsite in a R7 caller field = R7=0.
**Re-confirmed (self-reference, third independent instance)**: scope=0x080a3ae8, date=2026-05-08 — batch #21 executor wrote the function's own address 0x080a3ae8 as the caller addr in R7; this is the third independent self-reference error (previous: 0x0805b164 batch #17, 0x0803b910 batch #18). Pattern is now structurally recurrent. Executor self-check gate must include: assert caller_addr != function_addr before writing R7 caller line. Reviewer must catch this mechanically — three occurrences confirm it is not being caught in review either; reviewer R7 check step must include explicit addr-inequality verification.
**Re-confirmed (vague reasoning prose instead of addr)**: scope=0x080bb35c, date=2026-05-15 (batch #59); executor wrote "(基于推测...)" as the R7 caller field — a reasoning-prose placeholder; rule: any parenthesised reasoning phrase or hedged language in place of a concrete 8-digit hex addr is treated as absent; R7=0; fix required replacing the phrase with form (b): caller addr + tags + one-sentence role description.
**Re-confirmed (batch-parallel sibling-cluster placeholder bulk)**: scope=batch-53 13 functions (0x0809d4fc, 0x0809ed00, 0x0809f704, 0x0809cf08, 0x0809d50c, 0x0809ed10, 0x0809d914, 0x0809d718, 0x0809d51c, 0x0809f71c, 0x0809ed20, 0x0809cd24, 0x0809d324), date=2026-05-15 — all 13 functions in a single batch used the vague phrase "(由装备场景 dispatch 体系调用)" as the R7 caller field instead of form (b). All callers (0x0809d984, 0x0809fb16) were present in batch.json — executor had the data but did not use it. This is a template-copy regression: when a batch contains a large sibling cluster sharing the same caller hub, executor copies the structural template but forgets to fill concrete addr+tags+role from the input data. Rule extension: before submitting any R7 caller field in a sibling cluster batch, executor must grep batch.json for each function's callers and confirm the written addr matches; "dispatch 体系" / "场景调用" / "hub 调用" are vague-placeholder phrases equivalent to empty and must trigger the same R7=0 penalty as "待确认".
