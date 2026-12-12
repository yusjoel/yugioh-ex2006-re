---
name: sibling-cluster-batch-executor-r7-caller-r4
description: 当 batch 中含大型兄弟簇时，executor 复制结构模板但漏填 batch.json 中已存在的 addr+tags+role（R7）和 callee 的 0/1 语义（R4），导致整批 NEEDS_FIX；触发条件：同一 batch >=5 个函数共享同一 caller hub 且均为薄包装 stub
metadata: 
  node_type: memory
  type: feedback
  originSessionId: b226875b-c174-49b3-ac79-3370bfeffd1b
---

当一个 batch 包含多个结构高度相似的 sibling stub 函数（共享同一 caller hub，函数体仅为 load + bl + b 三步），executor 容易进入"模板复制模式"：为第一个函数写好框架后，对后续函数机械复制结构，但跳过了从 batch.json/callgraph 中逐个提取具体数据的步骤。这导致两个固定违规同批大规模出现：

**违规 A — R7 vague placeholder**：caller 字段写成 "(由装备场景 dispatch 体系调用)" / "(由 hub 调用)" / "(场景调用)" 等描述性短语，而非形式 (b) 的 `addr 0x0xxxxxxx (tags: ...; role: 一句描述)`。这些短语与"待确认"等同——reviewer 视同空缺，R7=0。

**违规 B — R4 透传无语义**：薄包装函数写 "透传 callee_X 返回值" 而不附被调函数的 0/1 路径语义。当 callee_X 已在前序 proposal/eval 中记录了 0=命中/1=未命中 等具体含义，stub 的 R4 必须复制该语义，写成 "透传 callee_X 返回值 (0=命中并处理, 1=未命中)" 形式。仅写 callee 名称 = R4 缺语义注，R4=0。

两个违规的根本原因相同：**template-copy 时省略了"查数据"步骤**。所有数据在 batch.json 和前序 eval 中已存在，executor 未使用。

**Why**: batch #53 中 20 个函数为装备激活场景下以 card_id 为 qualifier 的 scan_*_for_equip_activation_by_card_<name> sibling cluster；13 个函数（全部为该 cluster 的 stub）R7 使用 "(由装备场景 dispatch 体系调用)" 占位符；7 个函数 R4 仅写 "透传 X 返回值" 无 0/1 路径语义。所有 caller（0x0809d984、0x0809fb16）均在 batch.json 中列出，callee 语义在前序 proposal 中已记录。13 + 7 次 NEEDS_FIX 均可静态预防，无需 runtime 验证。

**How to apply**:
- **executor**: 在 sibling cluster batch 中，对每个函数独立执行以下两步，**不可省略**：
  1. R7 caller 填写前：grep batch.json 或 prompt 中该函数地址对应的 caller 列表，取第一个（或前两个）caller 的 8 位 hex 地址 + tags + 角色描述，按形式 (b) 逐字填写；禁止用场景名/体系名代替地址。
  2. R4 "透传"填写后：立即在 batch 的前序 proposal 或 eval 中查找被调 callee 的 R4 记录，将其 0/1 路径语义复制到括号内；若 callee 尚未命名或无记录，写 "透传 callee 返回值 (含义待确认)" + 置信度 med，而非留空。
  **自检 grep（Phase 4）**：对每个 proposal grep `dispatch 体系\|场景调用\|hub 调用\|透传.*返回值[^(]`；任一命中表示模板复制盲点触发，必须返回修正。
- **reviewer**: 在 batch 评分时，若 R7 含 "体系" / "场景" / "dispatch 体系" 等描述词而无 `addr 0x` 前缀 → R7=0；R4 含 "透传" 但无括号语义注 → R4=0。这两个规则不设豁免。
- **fixer**: 当修复清单同时列出 R7 + R4 缺失，且涉及 >=5 个 sibling 函数，优先确认 caller hub 地址（grep callgraph.csv），批量替换所有 R7 caller 行；再从 callee eval 文件提取 R4 语义，批量补入所有透传行；最后统一重提交，不逐函数单提。

**First observed**: scope=batch-53 (13 R7 + 7 R4 regressions across 0x0809d4fc cluster), date=2026-05-15
**Re-confirmed**: — (same batch, two independent patterns share same root cause; promoted directly due to >=13 hit count in single batch)
**Re-confirmed (plate-internal label not renamed from sibling template)**: scope=0x0804bf88 (batch #86), date=2026-05-17 — function proposed_name was correctly updated to `check_card_id_is_equip_set_d` but executor left the Constants block labels as `SET_B_*` and R4 description reading "set B"; reviewer caught the mismatch (R4=0); root cause: executor copied the set_b sibling proposal and updated only the function name, skipping a full-text find-replace of the distinguishing qualifier inside the plate comment. Rule extension: template copy self-check must grep the plate comment body for the old sibling qualifier (e.g. "SET_B", "set_b", "_b_") after renaming the proposed_name field and replace all occurrences before submission.
