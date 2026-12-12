---
name: campaign-step-handler-index-qualifier
description: campaign scene handler 的 switch case 函数命名格式 run_campaign_step<NN>_<verb_obj>；NN 为十进制 2 位补零 case 索引，semantic_suffix 从该 step 主操作推导；与 numbered_index_sibling_cluster（纯对称兄弟）严格区分
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 50af281a-573b-41ee-9199-692ca2f3bfc2
---

## 规则

campaign scene dispatcher 的每个 switch case callee 命名格式为：

```
run_campaign_step<NN>_<verb_obj>
```

- `NN`：switch case 值，十进制，2 位补零（如 03、07、31）
- `<verb_obj>`：该 step 的主操作，从函数体推导的语义动词+对象（如 `load_assets`、`check_result`、`duel_fadein_tick`、`reward_and_fadein_tick`）

### 与 numbered_index_sibling_cluster 的区分

`numbered_index_sibling_cluster` 适用于 N 个**完全对称**函数，唯一差异为整数索引（如 get_bg0/1/2/3）。

本规则适用于各 step **语义差异大**的 campaign step handler：

- NN 是定位索引，帮助快速定位 switch case
- `<verb_obj>` 才是命名核心，必须反映该 step 的具体语义动作
- 各 step 之间结构/副作用/调用链各不相同，不可用纯序号替代语义后缀

### plate comment 中 sibling 引用必须 grep 核实

campaign step cluster 函数之间可能相互引用（如 plate 正文写"参见 run_campaign_stepXX_..."），引用名称必须机械 grep PROGRESS.md 核实，不得凭记忆写入。单字符差异（如 `_lp_` 遗漏、`tick2` vs `reward_and_fadein_tick`）无法通过视觉检测，只有机械 grep 才可靠。

**Why**:

- **batch #79**（7 函数）：run_campaign_step03_load_assets、run_campaign_step07_check_result 等，均从 campaign_scene_handler 的 switch table 分派，全部 PASSED；首次确立命名格式。
- **batch #80**（10 函数）：同一格式，第 2 个 campaign 场景簇复现，17 实例跨 2 批次。  
  - 0x0802bdc4 v1 R2=0：plate 引用 `run_campaign_step31_duel_fadein_tick`，漏 `_lp_`，正确名为 `run_campaign_step31_lp_duel_fadein_tick`
  - 0x0802bde4 v1 R2=0：plate 引用 `run_campaign_step31_*tick2`，正确名为 `run_campaign_step31_reward_and_fadein_tick`（此处 `_and_` 连接两名词 reward + fadein，合法）

**How to apply**:

- executor: 遇到 campaign_scene_handler 或同类场景分派器时，先确认已有 sibling 的完整名称格式（prefix、NN 补零规则、semantic_suffix 推导方式）；对 plate/置信度节中每个 `run_campaign_step<NN>_*` 引用，机械 grep PROGRESS.md 后写入，禁止凭记忆。
- reviewer: R1 验证 `run_campaign_step\d{2}_[a-z]` 格式；R2 验证 plate 中 sibling 引用均存在于 PROGRESS.md；名称中 `_and_` 需检查两侧词性（名词+名词合法，动词+动词违规）。
- fixer: 从 PROGRESS.md 查取正确 sibling 名后替换，或删除引用改用 addr 形式。

**First observed**: scope=batch-79 (7 functions), date=2026-05-16
**Re-confirmed**: scope=batch-80 (10 functions), date=2026-05-16 — same format cluster in a second campaign scene, plus 2 plate-references-nonexistent-sibling hits within the cluster (0x0802bdc4 + 0x0802bde4 one-letter-off / missing-segment variants)
