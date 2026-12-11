# Refine Proposal: F21-Seg-5 [080f83a4..080f93c0)

基线 HEAD c5f6b3c7。范围依照 doc/dev/refine/21_font_title_scene.md §五。本提案覆盖现有 17 个函数、68 个四字节槽和 11 处对齐。对相邻段只核实错名的既有消费者和同名随动，不分析下一段的其他对象。

## 段测绘

从 asm/21_font_title_scene.s 的 080f83a4 首指令至 080f93be 的 bx，重拼 4124 B，与 roms/2343.gba 的原区间相同。080f93c0 是下一段现有函数的首指令，保留此边界。当前原生函数对象、函数体地址集合、存储类型和签名均保留。记录的 94 条直接 BL 与原 ROM 的 Thumb BL 解码和现有原生入口引用逐条一致。全部 17 个奇址入口无原生入边，无物理入口值命中。

|函数入口|原生旧名|落地名|直接 BL|
|---|---|---|---:|
|080f83a4|render_aob_sprite_with_rot_scale|render_aob_sprite_with_rot_scale|0|
|080f8a24|render_aob_sprite_with_scale_diag|render_aob_sprite_with_flips|0|
|080f8ef4|tick_prng_lcg_rand15|tick_prng_lcg_rand15|24|
|080f8f1c|accrue_money_with_cap|accrue_money_with_cap|9|
|080f8f50|deduct_money_clamped|deduct_money_clamped|1|
|080f8f78|set_money_direct|set_money_direct|0|
|080f8f94|count_active_hand_oam_entries|count_player_card_inventory|0|
|080f8fd0|apply_delta_to_hand_oam_entries|add_all_player_card_quantities|0|
|080f9054|apply_delta_to_hand_oam_entry|add_player_card_quantity|6|
|080f90a8|apply_delta_to_hand_oam_entry|subtract_player_card_quantity|1|
|080f90e0|set_active_flag_all_hand_oam_slots|mark_all_player_card_inventory_entries|0|
|080f9114|clear_oam_active_flags_in_hand_range|clear_player_card_inventory_flag_bits|5|
|080f914c|count_card_in_full_deck|count_card_in_full_deck|3|
|080f9208|count_card_in_main_extra_deck|count_card_in_main_extra_deck|43|
|080f9288|copy_deck_slot_data|copy_deck_slot_data|0|
|080f9310|clear_deck_slot_data|clear_deck_slot_counts|0|
|080f934c|count_card_in_slot_hand|count_card_in_slot_deck_zone_c|2|

68 字槽中有 64 个自动名和 4 个具名断言文件名槽。对应的 74 条 PC 相对 LDR 均以原指令重算槽地址，和原生 READ 入边全相同。共 1892 条带地址的指令行。段内无 ROM_INCBIN、.byte 或未定义裸块。

11 处保留的 2 B 零对齐地址为 080f84de、080f8796、080f8cfa、080f8f0e、080f8f32、080f8f8a、080f9052、080f9092、080f91e6、080f9272、080f93a6。逐填充字节做 32 MiB 物理 little-endian raw 和 Thumb OR1 扫描，0 命中。421830 条已识别 Thumb 和 375 条 ARM 指令中，直接控制流、ADR、PC 相对读均无对齐区入边。ARM 从 F00 首指令开始识别，并排除 08000240 的已知数据。原生 22 个填充字节均无指令、已定义单元、引用或符号。保留全部现有 .zero。

全段物理 raw/Thumb 窗口命中六组，08745d6f->080f8586、087ecc1a->080f8e38、088d2708->080f91f9、08c28220->080f8d62、08f372d3->080f8ffa、08f493b5->080f8e04。其源全部落在 asm/rom.s 的 card-image-tiles.s 6bpp 资产域 [08510640,08fbc080)，均无原生指针、控制流或表消费者，与连续卡图 tile payload 相合。奇值 080f91f9 清 bit0 落到既有池字 080f91f8 内部。六组都分类为资产偶合，保留原字节。

## 数据块分类与 R4/R7

|对象|全 ROM raw/Thumb 物理命中|本段真实字槽|裁定与证据|
|---|---:|---|---|
|段内裸块|0|无|无 R4 或段内 R7。对齐属于现有填充。|
|095b7cca|22/0|080f8fc8,080f9024,080f910c,080f9144|现成 data/card-image-index.s 的末行第二个 u16，值 0x0820。前半字 0x0831，后接 095b7ccc cards-ids-array。既有常量 card_catalog_last_id_u16 已对应此精确半字，保留资产和原生符号。|
|098169b8|98/0|080f91f0,080f927c|已结构化的 data/card-stats.s 首地址。现有 ELF 同址还包含首条的 card_0000。本段计算行号，统一保留整表名称 card_stats_table。|
|09e4f4b8|8/0|080f862c,080f88f8,080f8c10,080f8ee8|asm/rom.s:2191 已有 s_opdobj_c_filename。字节为字符串 system/s_opdobj.c 加 NUL 与后继对齐零。四处都以 r0 参数传给 suppress_assert_report，既有 DATA 保留。|
|09e4f564|5/0|080f8630,080f8900,080f8c18,080f8eec|上一段已结构化的断言表达式 aob_invalid_shape_assert_zero。四字节 30 00 00 00，四处都从 r2 传入 suppress_assert_report。|
|09e5f8f0|10/0|080f8720,080f8960|Seg-2 既有 rom_sin_table_q8。四条 LDR 后按两个有界相位读半字，步长为 2，索引按 0x7f 掩码限定 0..127，无须重新 carve。|

扫描次数为物理匹配窗口数，不等同原生目标入引用计数。段内真边均从配套 LDR 和消费者验证。四个外部资产及 card_image_index 内部锚保留其现有结构、边和字节。无新 carve、无新反汇编、无 §5.1 块。

## 64 个自动槽的执行账本

REF_ADD 共 26 槽。只在该字槽 operand 0 增加主 USER_DEFINED DATA 边到已存在的目标标签。REF_REUSE 共 6 槽。保留现有 DATA 边的 from/to/type/source/operand/primary 属性。两类都生成 USER 槽名及 ASCII EOL，GNU 换成给定精确符号。入口 READ、对象宽度和原生 data type 不变。EQ_REUSE 20 槽复用既有同值原生 equate。EQ_NEW 12 槽应用 8 个新 equate。EQ 槽以 operand 0 绑定，不创建地址引用。若原生导出把未定义类型槽导为数字，GNU 只按此表定位地址、旧值及新槽名回填表达式。不得重类型或改段外同值字槽。

|槽地址|原生旧主名|u32|动作|目标|GNU 表达式|新槽名|LDR PC|ASCII EOL|
|---|---|---|---|---|---|---|---|---|
|080f84e0|PTR_gPrng_080f84e0|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_84e0|080f8418|IWRAM base holding the OBJ shadow pointer at offset 0x1bc.|
|080f84e4|DAT_080f84e4|0x00000401|EQ_REUSE|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_reset_marker_offset_84e4|080f8422|Byte offset of the next affine matrix index in the OBJ shadow buffer.|
|080f8630|DAT_080f8630|0x09e4f564|REF_ADD|09e4f564|aob_invalid_shape_assert_zero|lit_aob_invalid_shape_assert_zero_8630|080f8588|Existing ASCII zero expression for an invalid AOB shape and size code.|
|080f8634|DAT_080f8634|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_8634|080f85f2|Destination VRAM base for OBJ tile uploads in 32-byte tile units.|
|080f86c0|DAT_080f86c0|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_86c0|080f8646|Destination VRAM base for OBJ tile uploads in 32-byte tile units.|
|080f8720|DAT_080f8720|0x09e5f8f0|REF_REUSE|09e5f8f0|rom_sin_table_q8|lit_rom_sin_table_q8_8720|080f86ce,080f86de|Signed Q8 sine samples indexed by phase and phase plus 0x20 modulo 128.|
|080f8798|DAT_080f8798|0x000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_8798|080f876a|Keep the low nine bits of the OBJ attr1 X coordinate.|
|080f88fc|DAT_080f88fc|0x00000263|EQ_NEW|-|AOB_ROT_SCALE_SHAPE_ASSERT_LINE_263|lit_aob_rot_scale_shape_assert_line_263_88fc|080f88b6|Source line 0x263 passed to suppress_assert_report.|
|080f8900|DAT_080f8900|0x09e4f564|REF_ADD|09e4f564|aob_invalid_shape_assert_zero|lit_aob_invalid_shape_assert_zero_8900|080f88b8|Existing ASCII zero expression for an invalid AOB shape and size code.|
|080f8960|DAT_080f8960|0x09e5f8f0|REF_REUSE|09e5f8f0|rom_sin_table_q8|lit_rom_sin_table_q8_8960|080f890e,080f891e|Signed Q8 sine samples indexed by phase and phase plus 0x20 modulo 128.|
|080f8a20|DAT_080f8a20|0x000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_8a20|080f89e2|Keep the low nine bits of the OBJ attr1 X coordinate.|
|080f8c14|DAT_080f8c14|0x000002d3|EQ_NEW|-|AOB_FLIP_SHAPE_ASSERT_LINE_2D3|lit_aob_flip_shape_assert_line_2d3_8c14|080f8b76|Source line 0x2d3 passed to suppress_assert_report.|
|080f8c18|DAT_080f8c18|0x09e4f564|REF_ADD|09e4f564|aob_invalid_shape_assert_zero|lit_aob_invalid_shape_assert_zero_8c18|080f8b78|Existing ASCII zero expression for an invalid AOB shape and size code.|
|080f8c1c|DAT_080f8c1c|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_8c1c|080f8be2|Destination VRAM base for OBJ tile uploads in 32-byte tile units.|
|080f8cfc|DAT_080f8cfc|0x06010000|REF_ADD|06010000|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_8cfc|080f8c2e|Destination VRAM base for OBJ tile uploads in 32-byte tile units.|
|080f8d00|DAT_080f8d00|0x000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_8d00|080f8cd0|Keep the low nine bits of the OBJ attr1 X coordinate.|
|080f8eec|DAT_080f8eec|0x09e4f564|REF_ADD|09e4f564|aob_invalid_shape_assert_zero|lit_aob_invalid_shape_assert_zero_8eec|080f8dfe|Existing ASCII zero expression for an invalid AOB shape and size code.|
|080f8ef0|DAT_080f8ef0|0x000001ff|EQ_REUSE|-|OAM_ATTR1_X_MASK|lit_oam_attr1_x_mask_8ef0|080f8eac|Keep the low nine bits of the OBJ attr1 X coordinate.|
|080f8f10|PTR_gPrng_080f8f10|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_8f10|080f8ef4|Address of the u32 LCG seed at gPrng offset zero.|
|080f8f14|DAT_080f8f14|0x000343fd|EQ_REUSE|-|LCG_MUL_343FD|lit_lcg_mul_343fd_8f14|080f8ef8|Multiplier applied to the u32 seed before the halfword exchange.|
|080f8f18|DAT_080f8f18|0x00269ec3|EQ_REUSE|-|LCG_INC_269EC3|lit_lcg_inc_269ec3_8f18|080f8efc|Increment applied to the LCG product before the halfword exchange.|
|080f8f34|DAT_080f8f34|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_8f34|080f8f1e|Base for the save-backed DP balance at offset 0x6c38.|
|080f8f38|DAT_080f8f38|0x00006c38|EQ_REUSE|-|MONEY_DP_EWRAM_OFFSET|lit_money_dp_ewram_offset_8f38|080f8f20|Offset of the current u32 DP balance from EWRAM_BASE.|
|080f8f3c|DAT_080f8f3c|0x05f5e0fe|EQ_NEW|-|MONEY_DP_CAP_COMPARE_MAX|lit_money_dp_cap_compare_max_8f3c|080f8f28|Unsigned DP sum comparison limit of 99999998.|
|080f8f4c|DAT_080f8f4c|0x05f5e0ff|EQ_REUSE|-|PACK_DP_DISPLAY_MAX|lit_pack_dp_display_max_8f4c|080f8f40|Maximum stored DP value of 99999999, also used by DP display.|
|080f8f64|DAT_080f8f64|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_8f64|080f8f54|Base for the save-backed DP balance at offset 0x6c38.|
|080f8f68|DAT_080f8f68|0x00006c38|EQ_REUSE|-|MONEY_DP_EWRAM_OFFSET|lit_money_dp_ewram_offset_8f68|080f8f56|Offset of the current u32 DP balance from EWRAM_BASE.|
|080f8f8c|DAT_080f8f8c|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_8f8c|080f8f7a|Base for the save-backed DP balance at offset 0x6c38.|
|080f8f90|DAT_080f8f90|0x00006c38|EQ_REUSE|-|MONEY_DP_EWRAM_OFFSET|lit_money_dp_ewram_offset_8f90|080f8f7c|Offset of the current u32 DP balance from EWRAM_BASE.|
|080f8fc8|DAT_080f8fc8|0x095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_8fc8|080f8f9a|Existing catalog tail halfword with inclusive final normal card ID 2080.|
|080f8fcc|DAT_080f8fcc|0x02000006|REF_ADD|02000006|player_card_inventory_base|lit_player_card_inventory_base_8fcc|080f8fa2|Two-byte per-card inventory records indexed by card ID.|
|080f9024|DAT_080f9024|0x095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_9024|080f8fda|Existing catalog tail halfword with inclusive final normal card ID 2080.|
|080f9028|DAT_080f9028|0x02000006|REF_ADD|02000006|player_card_inventory_base|lit_player_card_inventory_base_9028|080f8fec|Two-byte per-card inventory records indexed by card ID.|
|080f9094|DAT_080f9094|0x02000006|REF_ADD|02000006|player_card_inventory_base|lit_player_card_inventory_base_9094|080f905a|Two-byte per-card inventory records indexed by card ID.|
|080f90d0|DWORD_080f90d0|0x02000006|REF_ADD|02000006|player_card_inventory_base|lit_player_card_inventory_base_90d0|080f90ae|Two-byte per-card inventory records indexed by card ID.|
|080f910c|DWORD_080f910c|0x095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_910c|080f90e4|Existing catalog tail halfword with inclusive final normal card ID 2080.|
|080f9110|DWORD_080f9110|0x02000006|REF_ADD|02000006|player_card_inventory_base|lit_player_card_inventory_base_9110|080f90ec|Two-byte per-card inventory records indexed by card ID.|
|080f9144|DWORD_080f9144|0x095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_9144|080f9118|Existing catalog tail halfword with inclusive final normal card ID 2080.|
|080f9148|DWORD_080f9148|0x02000006|REF_ADD|02000006|player_card_inventory_base|lit_player_card_inventory_base_9148|080f9120|Two-byte per-card inventory records indexed by card ID.|
|080f91e8|DAT_080f91e8|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_91e8|080f9152|Base to which the save-backed deck storage offset is added.|
|080f91ec|DAT_080f91ec|0x00001150|EQ_REUSE|-|DECK_RULE_LIST_A_COUNT_OFFSET|lit_deck_rule_list_a_count_offset_91ec|080f9154|Main-deck list count byte relative to EWRAM_BASE.|
|080f91f0|PTR_card_stats_table_080f91f0|0x098169b8|REF_REUSE|098169b8|card_stats_table|lit_card_stats_table_91f0|080f9160,080f918e,080f91bc|Resolve each internal-card index through the first halfword of its 22-byte card-stat row.|
|080f91f4|DAT_080f91f4|0x00001154|EQ_REUSE|-|DECK_RULE_LIST_A_ICIDS_OFFSET|lit_deck_rule_list_a_icids_offset_91f4|080f9164|Main-deck list of u16 internal-card indexes.|
|080f91f8|DAT_080f91f8|0x00001151|EQ_REUSE|-|DECK_SIDE_COUNT_OFFSET|lit_deck_side_count_offset_91f8|080f9184|Side-deck list count byte relative to EWRAM_BASE.|
|080f91fc|DAT_080f91fc|0x000011f4|EQ_REUSE|-|DECK_SIDE_ICIDS_OFFSET|lit_deck_side_icids_offset_91fc|080f9192|Side-deck list of u16 internal-card indexes.|
|080f9200|DAT_080f9200|0x00001152|EQ_REUSE|-|DECK_RULE_LIST_B_COUNT_OFFSET|lit_deck_rule_list_b_count_offset_9200|080f91b2|Extra-deck list count byte relative to EWRAM_BASE.|
|080f9204|DAT_080f9204|0x00001212|EQ_REUSE|-|DECK_RULE_LIST_B_ICIDS_OFFSET|lit_deck_rule_list_b_icids_offset_9204|080f91be|Extra-deck list of u16 internal-card indexes.|
|080f9274|DAT_080f9274|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9274|080f920e|Base to which the save-backed deck storage offset is added.|
|080f9278|DAT_080f9278|0x00001150|EQ_REUSE|-|DECK_RULE_LIST_A_COUNT_OFFSET|lit_deck_rule_list_a_count_offset_9278|080f9210|Main-deck list count byte relative to EWRAM_BASE.|
|080f927c|PTR_card_stats_table_080f927c|0x098169b8|REF_REUSE|098169b8|card_stats_table|lit_card_stats_table_927c|080f921a,080f9248|Resolve each internal-card index through the first halfword of its 22-byte card-stat row.|
|080f9280|DAT_080f9280|0x00001152|EQ_REUSE|-|DECK_RULE_LIST_B_COUNT_OFFSET|lit_deck_rule_list_b_count_offset_9280|080f923e|Extra-deck list count byte relative to EWRAM_BASE.|
|080f9284|DAT_080f9284|0x00001212|EQ_REUSE|-|DECK_RULE_LIST_B_ICIDS_OFFSET|lit_deck_rule_list_b_icids_offset_9284|080f924a|Extra-deck list of u16 internal-card indexes.|
|080f92fc|DAT_080f92fc|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_92fc|080f928a|Base to which the save-backed deck storage offset is added.|
|080f9300|DAT_080f9300|0x00001268|EQ_NEW|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_9300|080f92a4|Zone A count byte relative to EWRAM_BASE plus the slot index times 280.|
|080f9304|DAT_080f9304|0x00001269|EQ_NEW|-|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|lit_puzzle_deck_zone_b_count_offset_9304|080f92ae|Zone B count byte relative to EWRAM_BASE plus the slot index times 280.|
|080f9308|DAT_080f9308|0x0000126a|EQ_NEW|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_9308|080f92b8|Zone C count byte relative to EWRAM_BASE plus the slot index times 280.|
|080f930c|DAT_080f930c|0x0000130c|EQ_NEW|-|PUZZLE_DECK_ZONE_B_CARD_IDS_OFFSET|lit_puzzle_deck_zone_b_card_ids_offset_930c|080f92ca,080f92d2|Zone B u16 card ID list. The copy loop also transfers a third stream 0x1e bytes later.|
|080f933c|DAT_080f933c|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_933c|080f9312|Base to which the save-backed deck storage offset is added.|
|080f9340|DAT_080f9340|0x00001268|EQ_NEW|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_9340|080f9320|Zone A count byte relative to EWRAM_BASE plus the slot index times 280.|
|080f9344|DAT_080f9344|0x00001269|EQ_NEW|-|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|lit_puzzle_deck_zone_b_count_offset_9344|080f9328|Zone B count byte relative to EWRAM_BASE plus the slot index times 280.|
|080f9348|DAT_080f9348|0x0000126a|EQ_NEW|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_9348|080f932e|Zone C count byte relative to EWRAM_BASE plus the slot index times 280.|
|080f93a8|DAT_080f93a8|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_93a8|080f9360|Base to which the save-backed deck storage offset is added.|
|080f93ac|DAT_080f93ac|0x0000126a|EQ_NEW|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_93ac|080f936e|Zone C count byte relative to EWRAM_BASE plus the slot index times 280.|
|080f93b0|DAT_080f93b0|0x0000132a|EQ_NEW|-|PUZZLE_DECK_ZONE_C_CARD_IDS_OFFSET|lit_puzzle_deck_zone_c_card_ids_offset_93b0|080f9378|Zone C u16 card ID list relative to EWRAM_BASE plus the slot index times 280.|

### 4 个已命名断言槽基线

|槽地址|原生基线名|u32|GNU 表达式|LDR PC|原生 EOL|
|---|---|---|---|---|---|
|080f862c|render_aob_sprite_with_rot_scale_s_opdobj_c_filename|0x09e4f4b8|s_opdobj_c_filename|080f8582|system/s_opdobj.c|
|080f88f8|render_aob_sprite_with_rot_scale_s_opdobj_c_filename_8f8|0x09e4f4b8|s_opdobj_c_filename|080f88b4|system/s_opdobj.c|
|080f8c10|render_aob_sprite_with_scale_diag_s_opdobj_c_filename|0x09e4f4b8|s_opdobj_c_filename|080f8b74|system/s_opdobj.c|
|080f8ee8|render_aob_sprite_with_scale_diag_s_opdobj_c_filename_ee8|0x09e4f4b8|s_opdobj_c_filename|080f8df8|system/s_opdobj.c|

只更改 080f8a24 的两处派生槽主标签名。保留两槽既有 USER 符号 ID，operand 0 的 USER_DEFINED DATA 和全部 READ/单位/EOL 不变。账本不把这两槽计入 64 个自动槽。080f862c 和 080f88f8 所有属性原样保留。以下槽的 LDR 同址更新源操作数，登记在 tools/ghidra-labeling/assert_slots.csv 原地址行只改名称栏。

两处依赖的 GNU LDR PC 为 080f8b74 和 080f8df8，分别对应断言登记第 457 和 458 行。

|已有槽地址|旧 USER 槽名|新 USER 槽名|
|---|---|---|
|080f8c10|render_aob_sprite_with_scale_diag_s_opdobj_c_filename|render_aob_sprite_with_flips_s_opdobj_c_filename|
|080f8ee8|render_aob_sprite_with_scale_diag_s_opdobj_c_filename_ee8|render_aob_sprite_with_flips_s_opdobj_c_filename_ee8|

### 既有原生目标

只复用这些 USER 目标，保留 ID、单位、主名称、其他既有边。包括四个断言旧槽的目标，以及已具名的 RAM/VRAM 地点。无新全局和段外地址 target rename。

|地址|原生主名|执行后主名|基线入边数|
|---|---|---|---:|
|02000000|EWRAM_BASE|EWRAM_BASE|312|
|02000006|player_card_inventory_base|player_card_inventory_base|28|
|03000040|gPrng|gPrng|475|
|06010000|OBJ_TILE_VRAM_BASE|OBJ_TILE_VRAM_BASE|70|
|095b7cca|card_catalog_last_id_u16|card_catalog_last_id_u16|44|
|098169b8|card_stats_table|card_stats_table|310|
|09e4f4b8|s_opdobj_c_filename|s_opdobj_c_filename|17|
|09e4f564|aob_invalid_shape_assert_zero|aob_invalid_shape_assert_zero|6|
|09e5f8f0|rom_sin_table_q8|rom_sin_table_q8|31|

### 新增 equate

新增两个断言行号、一个 DP 比较限值和五个拼图卡组结构偏移，名称在 GNU ELF、全部 constants 源文件和原生 equate 库没有既有同名。0x0263、0x02d3 作为断言 r1 行号读取。0x05f5e0fe 用于无符号整数比较。0x1268、0x1269、0x126a 的消费者为三条 count 字节访问，0x130c、0x132a 为卡 ID 半字流坐标。0x130c 重值 ROBBINS_GOBLIN_CID 和 0x132a 重值 THE_RELIABLE_GUARDIAN_CID 属于卡号域，保各自定义。

|常量名|值|定义路径|
|---|---|---|
|AOB_ROT_SCALE_SHAPE_ASSERT_LINE_263|0x00000263|constants/card_info.inc|
|AOB_FLIP_SHAPE_ASSERT_LINE_2D3|0x000002d3|constants/card_info.inc|
|MONEY_DP_CAP_COMPARE_MAX|0x05f5e0fe|constants/card_info.inc|
|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|0x00001268|constants/card_info.inc|
|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|0x00001269|constants/card_info.inc|
|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|0x0000126a|constants/card_info.inc|
|PUZZLE_DECK_ZONE_B_CARD_IDS_OFFSET|0x0000130c|constants/card_info.inc|
|PUZZLE_DECK_ZONE_C_CARD_IDS_OFFSET|0x0000132a|constants/card_info.inc|

### 复用 equate

以下名称与值在 GNU ELF 及原生 equate 库均已存在。两处 LCG 值直接参与乘加。0x401 复用同一 OBJ 隐形/仿射缓冲的控制字节偏移，沿用其他仿射分配点已建立的符号。0x1ff 是 attr1 的 X 位宽。0x05f5e0ff 复用同一 DP 余额现有的显示限值常量，当前函数把该上限存回余额。其同值 SURVIVAL_LP_DISPLAY_MAX 属于 LP 域。上述 DP 常量的高位前缀不作地址，实际数值均超出调色板 RAM，原生无候选入边。

|常量名|值|既有定义路径|基线原生绑定数|
|---|---|---|---:|
|OBJ_SHADOW_RESET_MARKER_OFFSET|0x00000401|constants/card_info.inc|10|
|OAM_ATTR1_X_MASK|0x000001ff|constants/oam_attr.inc|27|
|LCG_MUL_343FD|0x000343fd|constants/prng.inc|2|
|LCG_INC_269EC3|0x00269ec3|constants/prng.inc|2|
|MONEY_DP_EWRAM_OFFSET|0x00006c38|constants/card_info.inc|5|
|PACK_DP_DISPLAY_MAX|0x05f5e0ff|constants/card_info.inc|2|
|DECK_RULE_LIST_A_COUNT_OFFSET|0x00001150|constants/card_info.inc|37|
|DECK_RULE_LIST_A_ICIDS_OFFSET|0x00001154|constants/card_info.inc|29|
|DECK_SIDE_COUNT_OFFSET|0x00001151|constants/card_info.inc|1|
|DECK_SIDE_ICIDS_OFFSET|0x000011f4|constants/card_info.inc|1|
|DECK_RULE_LIST_B_COUNT_OFFSET|0x00001152|constants/card_info.inc|25|
|DECK_RULE_LIST_B_ICIDS_OFFSET|0x00001212|constants/card_info.inc|19|

## 函数误名与随动

只按入口地址复核并原位更新九个现有 USER Function；全部对象、签名、地址范围和传入边不变。同步 doc/dev/naming-proposals.csv 对应地址的九个名称字段，保留其他列与历史 proposal/review/eval 评分文档。080f9054 原生 Function ID 3712 和 080f90a8 ID 17034 的现有同名是两个对象，CSV 基线 4535、4536 也是同名。旧 GNU 普通名落 080f9054，后缀 __080f90a8 专供后一入口。以地址落地新的两个独立名称，不可用全局旧词替换。

|入口|原生旧名|新名|直接 BL / 奇地址 DATA|理由|
|---|---|---|---|---|
|080f8a24|render_aob_sprite_with_scale_diag|render_aob_sprite_with_flips|0 BL / 0 odd DATA|080f8a32..080f8a7e takes four inputs. The attr1 paths use flip bits 12 and 13, with no scale inputs, divisions or matrix writes.|
|080f8f94|count_active_hand_oam_entries|count_player_card_inventory|0 BL / 0 odd DATA|080f8fa2..080f8fb8 polls inventory quantities and either counts nonzero cards or totals copies.|
|080f8fd0|apply_delta_to_hand_oam_entries|add_all_player_card_quantities|0 BL / 0 odd DATA|080f8fda..080f9044 walks every catalog ID and adds to each inventory quantity.|
|080f9054|apply_delta_to_hand_oam_entry|add_player_card_quantity|6 BL / 0 odd DATA|080f905e..080f90a4 adds to the inventory nibble, caps the positive result at9 and sets high-byte bit4 on a previously empty entry.|
|080f90a8|apply_delta_to_hand_oam_entry|subtract_player_card_quantity|1 BL / 0 odd DATA|080f90ae..080f90dc subtracts from the inventory nibble or clears it, unlike the same-named Ghidra addition leaf.|
|080f90e0|set_active_flag_all_hand_oam_slots|mark_all_player_card_inventory_entries|0 BL / 0 odd DATA|080f90e4..080f9104 sets bit4 in each inventory record high byte.|
|080f9114|clear_oam_active_flags_in_hand_range|clear_player_card_inventory_flag_bits|5 BL / 0 odd DATA|080f9118..080f913c clears bit4 in each inventory record high byte.|
|080f9310|clear_deck_slot_data|clear_deck_slot_counts|0 BL / 0 odd DATA|080f9320..080f9334 zeroes the three count bytes and refreshes the checksum.|
|080f934c|count_card_in_slot_hand|count_card_in_slot_deck_zone_c|2 BL / 0 odd DATA|080f936e..080f9390 reads the third saved-deck count/array pair used by 080f94de..080f9500.|

### 14 处已有 BL 的 GNU 随动

各条仅换其已存在的 BL 操作数，原指令和新目标地址不变。无 Thumb 指针或须改的回调槽。080f942c、080f94a8 是 Seg-6 的两个既有消费者，这次只同步现有调用和其相邻原生注释中的同名叙述。

|BL PC|旧 GNU 操作数|新 GNU 操作数|基线来源|
|---|---|---|---|
|0801f9f2|clear_oam_active_flags_in_hand_range|clear_player_card_inventory_flag_bits|asm/01_vija_scene_text.s:6185|
|08020a22|clear_oam_active_flags_in_hand_range|clear_player_card_inventory_flag_bits|asm/01_vija_scene_text.s:8305|
|08023422|clear_oam_active_flags_in_hand_range|clear_player_card_inventory_flag_bits|asm/01_vija_scene_text.s:13269|
|08027540|clear_oam_active_flags_in_hand_range|clear_player_card_inventory_flag_bits|asm/01_vija_scene_text.s:22038|
|080282a6|apply_delta_to_hand_oam_entry|add_player_card_quantity|asm/01_vija_scene_text.s:23915|
|080282b2|apply_delta_to_hand_oam_entry__080f90a8|subtract_player_card_quantity|asm/01_vija_scene_text.s:23928|
|080282dc|apply_delta_to_hand_oam_entry|add_player_card_quantity|asm/01_vija_scene_text.s:23958|
|0802a4f4|clear_oam_active_flags_in_hand_range|clear_player_card_inventory_flag_bits|asm/01_vija_scene_text.s:28340|
|080d8c28|apply_delta_to_hand_oam_entry|add_player_card_quantity|asm/18_pack_card_info.s:5896|
|080e0e28|apply_delta_to_hand_oam_entry|add_player_card_quantity|asm/19_pack_eligibility_anim.s:3487|
|080f4506|apply_delta_to_hand_oam_entry|add_player_card_quantity|asm/21_font_title_scene.s:517|
|080f942c|count_card_in_slot_hand|count_card_in_slot_deck_zone_c|asm/21_font_title_scene.s:11536|
|080f94a8|count_card_in_slot_hand|count_card_in_slot_deck_zone_c|asm/21_font_title_scene.s:11618|
|080fbbf8|apply_delta_to_hand_oam_entry|add_player_card_quantity|asm/21_font_title_scene.s:16737|

### 原生及 GNU EOL 随动

080282ec 仅作为 080282dc 库存调用所在循环的依赖同步。旧 EOL 为 '0x095b7cca: campaign hand OAM array; target in card-image-index.s'。保持该外段槽原标签、数值、单位与所有原生边。没有其他段外 EOL 更改。

|地址|新 ASCII EOL|
|---|---|
|080282ec|Existing catalog last-ID halfword used as this loop bound.|

### R6 消费证据

|部位|原始指令及交叉证据|置信度|
|---|---|---|
|AOB 旋转 080f83a4|080f83b2 是第五参数位置，080f842a..080f8432 解两个半字，080f8436/080f843e 分别检查矩阵索引上限和零比例，080f8444..080f844e 分配矩阵并调用 write_obj_affine_rot_scale。两路 080f86c4..080f86f0、080f8904..080f8930 使用 128×s16 Q8 表，0/32/64/96 值为 0/256/0/-256。080f85ee..080f8604 和 080f8638..080f8684 分别作连续及行递进 OBJ VRAM 目标写入。080f876a..080f8774 与 080f89e2..080f89ec 读取 X 掩码并写 attr1。|high|
|AOB 翻转 080f8a24|080f8a32..080f8a4a 只读取四个寄存器参数。080f8c76..080f8c98 由 r2 低两位对有符号图块偏移取反，080f8cc0..080f8cda 写 attr1 翻转和 X。另一支在 080f8e06..080f8eb6 同类操作。080f8bd6..080f8bf4 写连续 tile，080f8c20..080f8c64 写行递进 VRAM。没有比例输入、除法或矩阵写入。四个 assert 的 r1 实值分别为 0x1ee、0x263、0x2d3、0x330，源码读 r2 零字符串。保留所有现有 shape 分支和参数寄存器。|high|
|LCG 080f8ef4|080f8ef6 读 gPrng 头一个 u32，080f8efa..080f8efe 以 32 位乘加，080f8f00..080f8f06 交换两半字保存。080f8f08..080f8f0a 的 (swapped << 1) >> 17 返回交换后 bits 30:16，即乘加原值低 15 位。24 条直接调用。|high|
|DP 080f8f1c..080f8f93|080f8f22..080f8f2e 对 32 位和作无符号比较，超限路径 080f8f40..080f8f42 写 99999999。080f8f5c..080f8f70 无符号比较余额和扣费，余额不大于扣费时存零。080f8f7e..080f8f82 无上限检查而写实参。三个入口都调用现有 checksum 例程。|high|
|收藏库存 080f8f94..080f9148|080f8fa4 从库存条目 1 开始，080f8fa6..080f8fb6 以 r0 初值选择有货种类计数或实际数量求和。字段契约由 F18 的 080d8614/080d8688 槽、开局 deck 的 080f4500..080f4506、卡包购买 080d8c20..080d8c28 和密码购卡 080e0e24..080e0e28 交叉证明。080f9054 增量 r1，080f90a8 减量 r1，均先截断卡号为 u16。080f9000/080f9068 在旧量为零时设置高字节 bit4，之后写低字节低半 nibble。080f9100/080f9138 循环界均来自末卡 ID 半字。080f9122..080f9124 得 -0x11，低字节为 0xef，只清高字节 bit4。|high|
|现用卡组 080f914c/080f9208|080f9164..080f9174、080f9192..080f91a2、080f91be..080f91ce 和另一路同类访问，按三个计数遍历 u16 内部索引，每条以 index×22 取 card_stats_table 首半字与来参比较。按已有 DECK_RULE_LIST_A/B 和 DECK_SIDE 命名保原卡组区语义。080f9208 只读 A/B 两组。|high|
|拼图卡组 080f9288/080f9310/080f934c|080f928c..080f92a2 与 080f9314..080f931e 展开为 n×280。080f92a4..080f92c0 复制 1268..126a 三计数字节。080f92d8..080f92f0 的 80 次迭代为半字流 [126c,130c)、[130c,13ac)、[132a,13ca)，后两条相交，第三条超过 1268+0x118；记录实际范围，不把它压成单一区。080f9320..080f9332 只清计数，不清卡数组。080f936e/080f9378、080f938e 证第三组存直接卡 ID。既有写入消费者 080f94de..080f9500 也用 126a 和 132a；两个 caller 的超界分支传原 slot，080f9358..080f935a 直接返回零。|high|

## PLATE

全部新原生 plate 和 EOL 为 ASCII。下列段内 17 份 plate 包括无更名的 AOB/PRNG/DP/卡组入口，修正直接影响本段字槽解释的旧叙述。段外 7 份为 0802752c、080282a0、080282ac、080282c2、080f93c0、080f943c、080fbb60，仅因本段的实际函数依赖同步。原生 plate 更新时同址已有 .plate.txt 一并更新。另有两份纯 eval plate 的旧名/误义，单独列出，不写回对应正确的原生 plate。没有签名改动。

### 080f83a4 render_aob_sprite_with_rot_scale

```text
Render an AOB frame into OBJ shadow OAM. r0 is the AOB context, r1 packs X in its low half and Y in its high half, r2 supplies byte-sized flags with flip axes in bits 0 and 1, and the low byte of r3 supplies bits shifted left by 10 into attr2. The fifth argument packs phase in the low half and scale in the high half. Load the OBJ shadow pointer from gPrng+0x1bc. Return 0 if its next affine matrix index is 0x20 or scale is zero. Otherwise advance the index and write the affine matrix. The upload path copies pattern tiles to OBJ VRAM in a contiguous span or with a 0x400-byte destination stride between rows. The other path uses the pattern tile information already in the context. Apply scale, masked Q8 phase lookup and flips to the pattern offsets, form OBJ attributes and append each entry. The invalid shape paths pass the system/s_opdobj.c filename and the zero expression to suppress_assert_report. Return the number of 32-byte tiles accumulated on the upload path or 0 on the already loaded path.
```

### 080f8a24 render_aob_sprite_with_flips

```text
Render an AOB frame into OBJ shadow OAM with per-axis flips. r0 is the AOB context, r1 packs X and Y in its low and high halves, r2 supplies flags with horizontal and vertical flips in bits 0 and 1, and the low byte of r3 supplies bits shifted left by 10 into attr2. Use the frame pattern records and their signed X/Y offsets. Depending on the AOB flags, use existing tile information or upload the OBJ tile payload at OBJ_TILE_VRAM_BASE in a contiguous span or with a 0x400-byte destination stride between rows. Encode the translated X/Y, flips, size and tile attributes and append the shadow entries. The function has no scale parameter or affine matrix write. Its invalid shape paths report source lines 0x2d3 and 0x330 in system/s_opdobj.c with the zero expression. Return the number of 32-byte tiles accumulated on the upload path or 0 on the already loaded path.
```

### 080f8ef4 tick_prng_lcg_rand15

```text
Read the u32 seed at gPrng and compute seed * LCG_MUL_343FD + LCG_INC_269EC3 modulo 2^32. Exchange the high and low halfwords of this result and store the exchanged word at gPrng. Return bits 30:16 of the stored word, which are the low 15 bits of the original multiply-add result. No caller-supplied seed is needed.
```

### 080f8f1c accrue_money_with_cap

```text
Add r0 to the saved Duel Points balance at EWRAM_BASE + MONEY_DP_EWRAM_OFFSET using 32-bit arithmetic. Store the unsigned sum if it is at most 99999998, or store 99999999 if it is higher. Call init_puzzle_wram_and_checksum afterward. Existing reward consumers include tick_theme_duel_page. No separate status is returned.
```

### 080f8f50 deduct_money_clamped

```text
Deduct the unsigned amount in r0 from the saved Duel Points balance at EWRAM_BASE + MONEY_DP_EWRAM_OFFSET. Write zero if the original balance is at most the deduction. Otherwise store their difference. Call init_puzzle_wram_and_checksum. The pack purchase finalization path uses this operation.
```

### 080f8f78 set_money_direct

```text
Store r0 directly into the u32 Duel Points balance at EWRAM_BASE + MONEY_DP_EWRAM_OFFSET and call init_puzzle_wram_and_checksum. There is no range check or separate status result.
```

### 080f8f94 count_player_card_inventory

```text
Read each two-byte card inventory record from ID 1 through card_catalog_last_id_u16. If r0 is zero, return the number of IDs whose quantity nibble is nonzero. Otherwise return the sum of all quantity nibbles. A zero catalog bound yields zero. This leaf only reads the inventory.
```

### 080f8fd0 add_all_player_card_quantities

```text
For each catalog card ID from 1 through card_catalog_last_id_u16, add r0 to the low nibble of its inventory record. If the previous quantity was zero, first set bit 4 of that record's high byte. Store 9 if the signed sum exceeds 8, or store its low four bits otherwise. Preserve the high nibble of the low byte. Call init_puzzle_wram_and_checksum after the loop, including when the catalog bound is zero.
```

### 080f9054 add_player_card_quantity

```text
Index the two-byte player inventory by the low 16 bits of r0. If its current quantity nibble is zero, set bit 4 of the high byte. Add r1 to the quantity and preserve the high nibble of the low byte. Store 9 if the signed sum exceeds 8, or store its low four bits otherwise. The starter deck, pack deal and password acquisition paths use this leaf. It performs no checksum update.
```

### 080f90a8 subtract_player_card_quantity

```text
Index the two-byte player inventory by the low 16 bits of r0. Compare the current quantity nibble with r1 as signed values. If the quantity is greater, store the difference modulo 16 in that nibble. Otherwise clear the nibble. Preserve the other bits of the record. The campaign card-select case 12 calls this leaf with r1=1. It performs no checksum update.
```

### 080f90e0 mark_all_player_card_inventory_entries

```text
For every card ID from 1 through card_catalog_last_id_u16, set bit 4 of the high byte in its two-byte player inventory record. Leave the quantity nibble and all other flags intact. There is no input, output count or checksum update.
```

### 080f9114 clear_player_card_inventory_flag_bits

```text
For every card ID from 1 through card_catalog_last_id_u16, clear bit 4 of the high byte in its two-byte player inventory record. The negated 0x11 provides byte mask 0xef. Preserve all other bits, including the quantity nibble and high-byte bit 0. There is no checksum update.
```

### 080f914c count_card_in_full_deck

```text
Return the count of r0's catalog card ID across the current main, side and extra deck lists. Read each byte count and its corresponding u16 internal-card indexes at EWRAM_BASE+0x1150/0x1154, +0x1151/0x11f4 and +0x1152/0x1212. Resolve every index through the first halfword of its 22-byte card_stats_table row. Compare that resolved ID with r0. No memory is written.
```

### 080f9208 count_card_in_main_extra_deck

```text
Return the count of r0's catalog card ID across the current main and extra deck lists. Read their byte counts and u16 internal-card indexes at EWRAM_BASE+0x1150/0x1154 and +0x1152/0x1212. Resolve each internal index through the first halfword of its 22-byte card_stats_table row before comparing it with r0. No memory is written.
```

### 080f9288 copy_deck_slot_data

```text
Use EWRAM_BASE plus slot index times 280 for r0's destination slot and r1's source slot. Copy count bytes at offsets 0x1268, 0x1269 and 0x126a. Each of 80 iterations copies one halfword from each of the three streams starting at 0x126c, 0x130c and 0x132a. Preserve this exact interleaved order. The last two copied ranges overlap and the third extends beyond the 280-byte distance between slot starts. Call init_puzzle_wram_and_checksum after copying.
```

### 080f9310 clear_deck_slot_counts

```text
Use EWRAM_BASE plus r0 times 280 as the indexed slot base. Zero the three deck-zone count bytes at offsets 0x1268, 0x1269 and 0x126a. Leave the card arrays in place and call init_puzzle_wram_and_checksum.
```

### 080f934c count_card_in_slot_deck_zone_c

```text
Return zero if the unsigned slot index in r0 is greater than 59. For a valid slot use EWRAM_BASE plus r0 times 280. Read that slot's zone C count byte at offset 0x126a. Return the number of matching entries in its u16 card ID array at offset 0x132a, comparing directly with the low 16 bits of r1. No memory is written.
```

### 0802752c run_campaign_step26_init_duel_puzzle_scene

```text
Run campaign step 26, selected by bits 13:6 of gPrng+0x202. Call tick_aob_display_with_fadein. If it returns zero, the shared tail at 0x08026714 sets r0 to 0x100 and the epilogue at 0x08027c82 restores the dispatcher frame and returns immediately. Otherwise clear DISPCNT, call clear_player_card_inventory_flag_bits, zero 0x10 bytes at 0x02029e90, clear bit 0 of gPrng+0x23f and clear the duel scene display buffers. Mask the word at 0x02023130+0x220 with 0xfffc03ff. Look up the card index and call tick_prng_lcg_rand15. Zero-extend the low halfword of its result and store it as a word at 0x0201e2a0. Populate the display entries and initialize the duel puzzle field, hand and VRAM. Write floor((byte[0x02023362] & 31)/5)+9 to bits 9:2 of the halfword at 0x02023130+0x220. Increment bits 13:6 of gPrng+0x202 and return 0x100 through the shared epilogue.
```

### 080282a0 run_campaign_card_select_handler_11

```text
Campaign card-select dispatch case 11. Read the parent frame halfword at sp+2 as the catalog card ID and call add_player_card_quantity with an increment of 1. Continue to the shared tail at 080282b6 for init_puzzle_wram_then_copy, sprite row type 8 and frame finalization.
```

### 080282ac run_campaign_card_select_handler_12

```text
Campaign card-select dispatch case 12. Read the parent frame halfword at sp+2 as the catalog card ID and call subtract_player_card_quantity with a deduction of 1. Continue to the shared tail at 080282b6 for init_puzzle_wram_then_copy, sprite row type 8 and frame finalization.
```

### 080282c2 run_campaign_card_select_handler_13

```text
Campaign card-select dispatch case 13. Refresh sprite row type 8. Read the catalog last-ID halfword at 0x095b7cca. If nonzero, visit indexes starting at 0 and strictly below that halfword, calling add_player_card_quantity with an increment of 1 for each. This caller uses an exclusive bound and includes index 0. Branch to finalize_campaign_card_select_frame.
```

### 080f93c0 count_card_in_slot_deck_zone_a

```text
Count matching card IDs in deck zone A of the indexed puzzle slot. For an unsigned slot index r0 in 0..59, use 0x02000000 + r0 * 280 as the slot base. Read the u8 count at offset 0x1268 and compare each u16 entry of the array at offset 0x126c with the low 16 bits of r1. For r0 greater than 59, call count_card_in_slot_deck_zone_c with that same slot index and the truncated card ID. The zone C counter returns 0 for that slot.
```

### 080f943c count_card_in_slot_deck_zone_b

```text
Count matching card IDs in deck zone B of the indexed puzzle slot. For an unsigned slot index r0 in 0..59, use 0x02000000 + r0 * 280 as the slot base. Read the u8 count at offset 0x1269 and compare each u16 entry of the array at offset 0x130c with the low 16 bits of r1. For r0 greater than 59, call count_card_in_slot_deck_zone_c with that same slot index and the truncated card ID. The zone C counter returns 0 for that slot.
```

### 080fbb60 build_starter_deck_display_entry

```text
Build a starter deck display row for deck index r0 in 0..5. Read the preset deck pointer and slot count from the eight-byte records at 0x09e5fd54. Clear 0x118 bytes at 0x02001138, copy the selected charset from 0x02006c2c to byte 0x17 and use string ID 0x5e7 plus the deck index for the localized deck name. Copy up to 0x16 bytes of the name. For each packed deck entry, convert its internal ID to a catalog card ID, add the packed two-bit quantity via add_player_card_quantity and write that ID to the display card slots once per copy. Copy 0x118 bytes to 0x02001368 and set bit 1 at destination plus 0x4088.
```

### eval 080d8be0

```text
Commit the sampled pack purchase. Walk requested descriptors and their sampled card entries, call add_player_card_quantity for each obtained catalog ID and set high-byte bit 4 of its inventory record when entry bit 3 is set. Deduct the scene DP total with floor 0, update the save checksum and write save data. Reset the reveal index and read cursor to the list base, set the countdown to 60 and display step to 5, tick the overlay and return 1.
```

### eval 080e0d40

```text
Animate BG2 scale and blending using the UI+0x10c countdown. If UI+0x140 bit 4 is clear when the count reaches zero, disable BG2, mark the UI+0x24 card as password-acquired and call add_player_card_quantity with that catalog ID and 1. Subtract UI+0x28 DP and refresh the checksum and DP display. Expand acquired-card template 0x138e with the localized card name, create the overlay and choose substep 27. Advance the overlay with trigger 1 when latched, clear the latch only on result 1 and always draw password OAM. Return the acquisition completion flag.
```

## 验收与范围

- R1-R3 按上述 64 槽、4 已命名槽、9 复用目标、8 新常量和 9 原位函数更名逐址核对。所有数据词保持原 u32 和奇偶位。14 条 GNU BL 保原目标地址、指令字节和引用。
- R4/R7 无裸块或未结构化真引用对象。四个正式 ROM 资产以及 card_image_index 尾锚不作变更。全部物理窗口和 LDR 核查见 executor-evidence.json，该临时证据不入库。
- R5 只更新本页列出的原生 plate、既有同址 eval plate、两份纯 eval plate、一处跨段 EOL 和两项断言槽登记。段外正常的同值数据、安全审阅历史及其他符号保持现状。
- R6/R8 以精确指令地址、图块目录和既有保存数据消费者为证，未更动画面、音频或导出资产。SB-OAM 运行时 bit 13 的历史未决项保留，不把静态位域推为未观察的画面行为。
- R9 验证所有新标签语法与唯一性、实际写入的 ASCII、槽表达式和原字节、两个同名入口按地址区分。落地后的 ROM 逐字节验证由后续角色执行。

求助事项无。executor 只生成此提案和 ignored 证据，未写 Ghidra、未构建、未提交。
