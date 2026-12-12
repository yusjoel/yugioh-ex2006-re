---
name: r1
description: "proposed_name 第一个词必须是动词词根（verb_object[_qualifier] 形式）；以名词或形容词开头（如 epilogue_/slot_/result_）是 R1 零分违规，与双动词禁止规则并列。"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: b226875b-c174-49b3-ac79-3370bfeffd1b
---

函数名命名形式硬约束 `verb_object[_qualifier]` 的 "verb" 要求第一个词必须是动词词根。当 executor 按功能模块或结构位置命名时，容易将名词（epilogue、slot、result、entry）放在首位，从而触发 R1 扣分。

**违规模式**：
- `epilogue_callee_high_regs_restore` — `epilogue` 是名词，描述函数在调用图中的位置，不是动词
- `slot_search_with_result_exit` — `slot` 是名词，描述操作对象，不是动词
- 一般化：`<noun>_<verb>_<object>` 形式，名词在前描述"这是什么类型的函数" — 违规

**正确方式**：选函数体内最主要的动作作为首词：
- `epilogue_callee_high_regs_restore` → `restore_callee_high_regs_from_frame`（主要动作是 restore）
- `slot_search_with_result_exit` → `exit_slot_search_with_result`（主要动作是 exit）

**与双动词规则的关系**：`feedback_r1_dual_verb_in_name` 处理 `_and_/_or_/_then_` 连接两个动词的情况；本规则处理的是更基础的"首词词性"问题，两条规则独立检查，executor Phase 4 自检须同时执行。

**Why**:
- 0x080aec7a (batch #43): `slot_search_with_result_exit` — `slot` 开头为名词; reviewer R1=0; renamed `exit_slot_search_with_result`; NEEDS_FIX->PASSED.
- 0x0809b14e (batch #61): `epilogue_callee_high_regs_restore` — `epilogue` 开头为名词; reviewer R1=0 (35/45 total); renamed `restore_callee_high_regs_from_frame`; NEEDS_FIX->PASSED.

**How to apply**:
- executor: Phase 4 自检 R1 步骤须明确包含"首词词性检查"：取 proposed_name 第一个下划线前的词，确认它是动词原形（init/set/get/load/find/check/run/apply/dispatch/tick/render/advance/restore/enqueue 等），而非名词（epilogue/slot/result/entry/handler/helper）或形容词。如非动词，立即重命名。
- reviewer: proposed_name 首词若为名词/形容词/分词 → R1=0，列具体首词及违规类型在 R1 证据列中。
- fixer: 识别主要动作动词 → 重排为 `<verb>_<object>[_qualifier]`。

**First observed**: scope=0x080aec7a, date=2026-05-13
**Re-confirmed**: scope=0x0809b14e, date=2026-05-15
