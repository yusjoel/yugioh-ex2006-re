---
name: campaign-card-select-handler-cluster
description: campaign card-select scene handler switch callee 命名格式 run_campaign_card_select_handler_<N>；N=十进制 case 索引（无零填充，无语义后缀）；与 campaign_step_handler_index_qualifier 区分
metadata: 
  node_type: memory
  type: feedback
  originSessionId: batch122-lesson-keeper
---

## 规则

campaign card-select scene 的 jump table case handler 函数命名格式：

```
run_campaign_card_select_handler_<N>
```

其中 N 是十进制 case 索引（与 jump table 中的 case 位置对应），具有以下约束：

1. **无零填充**：N 使用原始十进制值（`1`、`2`、`13` 等），不得零填充为 `01`、`02`、`13`。
2. **无语义后缀**：case body 是纯 lookup/invoke stub（查表 + 调用固定 callee），没有可区分的语义动词，不得附加 `_<verb_obj>` 后缀。
3. **索引可跳跃**：jump table 中部分 case index（如 7、8、12）指向不同 handler 函数，这些 gap 不代表命名错误，兄弟簇命名只覆盖实际属于该 handler 函数的 case。

## 与 campaign_step_handler_index_qualifier 的区分

| 维度 | campaign_card_select_handler | campaign_step_handler |
|------|-----------------------------|-----------------------|
| 命名格式 | `run_campaign_card_select_handler_<N>` | `run_campaign_step<NN>_<verb_obj>` |
| 索引格式 | 十进制，无零填充 | 十进制，2 位零填充（01、02…）|
| 语义后缀 | 无（stub 无可区分操作） | 有（从 step 主操作推导） |
| case body 结构 | 纯 lookup/invoke stub（3-8 条指令） | 实质业务逻辑（10-50 条指令） |

当 batch 内的函数同时属于两种模式时，先确认调用 hub 的 jump table 类型（card-select scene vs campaign step scene）再选择格式。

## 大型簇结束函数

card-select scene 还包含一个独立的帧完成函数，命名为：

```
finalize_campaign_card_select_frame
```

该函数在 card-select sequence 结束时由 hub 调用，负责清理状态或触发场景转换，不属于 case-indexed 系列。

**Why**:

- **batch #121** (2026-05-21): run_campaign_card_select_handler_{1,2,3,4,5,6,9} — 7 个 case stubs；首次确立命名格式；indices 7 和 8 对应不同 handler，形成 gap。
- **batch #122** (2026-05-21): run_campaign_card_select_handler_{10,11,13,14,15} + finalize_campaign_card_select_frame — 6 个函数；indices 12 同样 gap；命名格式完全延续 batch#121；跨两批次 13 实例确认规则稳定。

**How to apply**:
- executor: 遇到 campaign card-select scene jump table case handler 时，直接用 `run_campaign_card_select_handler_<N>` 格式，N 从 jump table case index 读取；不添加语义后缀；sibling 引用须机械 grep PROGRESS.md 确认已有命名成员并精确匹配格式。
- reviewer: 见 `run_campaign_card_select_handler_` 前缀函数时检查：(1) 无零填充；(2) 无语义后缀；(3) 索引对应 jump table case；若有 sibling 已命名则格式须一致。
- fixer: 若命名带有语义后缀或错误格式，截断至 `run_campaign_card_select_handler_<N>` 形式；核实 N 与 jump table 对应关系。

**First observed**: scope=batch#121 (7 functions: handler_{1,2,3,4,5,6,9}), date=2026-05-21
**Re-confirmed**: scope=batch#122 (6 functions: handler_{10,11,13,14,15} + finalize_campaign_card_select_frame), date=2026-05-21
**Re-confirmed (Phase 4 batch#173)**: scope=batch#173 campaign_card_select_handler cluster (0x0801xxxx region), date=2026-05-30 — Phase 4 entry batch contained additional run_campaign_card_select_handler_N instances in the banlist/campaign region; naming format applied without R1 violations; confirms the cluster pattern persists across Phase 3→Phase 4 boundary. All batch#173 handler functions were indeg=0 form(c) and named correctly first-shot.
