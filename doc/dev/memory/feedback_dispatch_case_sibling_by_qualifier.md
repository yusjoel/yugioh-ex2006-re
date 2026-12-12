---
name: Dispatch-case sibling cluster qualifier 取 dispatch key 语义词
description: hub dispatch 的 N 个 case 分支函数命名时，qualifier _by_<X> 中的 X 直接取各 case 的区分变量/枚举名，不得用序号后缀
type: feedback
originSessionId: 143fa6ef-2082-438c-b8f7-9c93d842bbc2
---
当一个 dispatch hub 函数通过 switch 或跳转表对 N 个子函数做一对一分派时，这 N 个子函数构成一个"dispatch-case sibling 簇"。每个 case 的区分依据（mode/flag/state-bit/nibble 路径）直接给出了该 callee 的 qualifier。

命名格式：`<verb>_<object>_by_<dispatch_key>`

- LP dispatch hub 0x08037ec0：8 case → `compute_lp_cost_by_occupied_monster_zones` / `compute_lp_cost_by_hand_field6` / `compute_lp_cost_by_extra_deck_card_id` / `compute_lp_cost_by_zone_field5_both_players` 等
- card list OAM hub 0x080cd5ec：8 case → `render_card_list_oam_row_by_lp_counter` / `render_card_list_oam_row_by_nibble_rotate` / `render_card_list_oam_row_by_flag_check` / `render_card_list_oam_row_by_lp_nibble` / `render_card_list_oam_row_by_slot_advance` / `render_card_list_oam_row_by_stat_display` / `render_card_list_oam_row_by_lp_init` / `render_card_list_oam_row_by_slot_nibble`

**Why**: 两个 hub（LP cost + card list OAM row writer）的 8 个 case 分支均通过 dispatch key 区分语义，用序号后缀（_case0/_v1 等）会丢失 case 的区分维度信息，且与 numbered-index-sibling-cluster 的"唯一差异是整数索引"条件不符（各 case 语义不同）。

**How to apply**:
- executor: 命名 dispatch hub 的 callee 时，先确认 hub 的 dispatch key（switch 变量名/flag bit/nibble 路径），再将该 key 的语义词作为 qualifier；若 hub 未命名，先命名 hub 再回推 callee qualifier
- reviewer: 见 dispatch hub callee 使用序号后缀（_a/_b/_v1/_case0 等）时检查是否有语义 qualifier 可用；若 dispatch key 已知则要求替换
- fixer: 若 qualifier 含序号但真实区分维度已知，直接以语义词替换

**First observed**: scope=batch-20-13-lp-cost (hub 0x08037ec0), date=2026-05-08
**Re-confirmed**: scope=batch-31 render_card_list_oam_row_by_* cluster (hub 0x080cd5ec, 8 siblings), date=2026-05-10
**Re-confirmed**: scope=batch#95 trigger_card_display_op_0xNN cluster (hub FUN_08080ea0, 18 siblings), date=2026-05-17 — hex op code (0xNN from dispatch table case index) used as the qualifier; each stub sets r2=op_code then branches to shared tail LAB_080818e0; largest single-cluster reproduction to date (18 siblings, 0 errors)
