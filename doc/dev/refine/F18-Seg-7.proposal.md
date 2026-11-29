# Refine Proposal: F18-Seg-7 [0x080db7c4..0x080dc6bc)

日期: 2026-11-28. 状态: 冻结提案,待独立语义复核;非实施/保存授权.

实际Before: output/refine-run-20261128-f18/f18-seg7-full-before-final-v1.json / 12bb99aea348abb97e4bcdbf9cf4fe722698fb5c726baba77d70312e4b2e9705.

Scope a8a4eb1e688396a282fea2697a05e89afacc2679a31534ff42587ebc9a39f9a3, Roles 575cd51764babb40bc6a992335df52b664a138ddac382436e56be90ba14aacb4, 只读独审 12d543bb6f1b8042f4519f04db0387ba8eee889e47d181678bd3f230e2ed77fd. 全部before由Root实际三树返回,不合成None/身份/Properties rows.

## 段测绘

3832B =3296B指令+476B词+16B原始块+44B padding.37Fn/119word/119DEFAULT源,72LAB保持.89非分支高寄存器操作与37BX分栏保持,22处padding44B保持.

| 入口 | before函数 | after候选 |
| --- | --- | --- |
| 0x080db7c4 | enforce_pack_purchase_limit | enforce_pack_purchase_limit |
| 0x080db850 | reset_pack_scene_and_bg_scroll | reset_pack_scene_and_bg_scroll |
| 0x080db860 | pack_banner_tile_copy | copy_pack_banner_tiles |
| 0x080db910 | copy_card_medium_frame_to_obj_vram | copy_card_medium_frame_tiles |
| 0x080db9fc | load_pack_detail_bg3_tileset | load_pack_detail_bg3_tileset |
| 0x080dba64 | render_pack_draw_counter_to_sprite_vram | render_pack_dp_balance_tiles |
| 0x080dbb80 | write_pack_name_oam_tile_sequence | write_pack_dp_bg_tile_map |
| 0x080dbbb0 | zero_fill_pack_obj_vram_region | clear_pack_name_tile_buffer |
| 0x080dbbc0 | pack_name_text_render | render_pack_name_tiles |
| 0x080dbc88 | write_pack_obj_tile_strip | write_pack_name_bg_tile_strip |
| 0x080dbcec | zero_fill_pack_obj_vram_region_alt | clear_pack_card_name_tile_buffer |
| 0x080dbcfc | render_pack_card_name_to_sprite | render_pack_card_name_tiles |
| 0x080dbe14 | fill_pack_bg_tile_row_with_palette | fill_pack_bg_tile_row_with_palette |
| 0x080dbe78 | generate_hsv_palette_strip | generate_hsv_palette_strip |
| 0x080dbebc | fill_pack_palette_hue_gradient | fill_pack_palette_hue_gradient |
| 0x080dbf30 | zero_fill_pack_obj_vram_row_a | clear_pack_price_tile_buffer |
| 0x080dbf40 | render_pack_label_name_to_sprite_vram | render_pack_price_tiles |
| 0x080dc058 | fill_pack_obj_tile_region_13col | write_pack_price_bg_tile_map |
| 0x080dc088 | zero_fill_pack_obj_vram_row_b | clear_pack_owned_percentage_tile_buffer |
| 0x080dc098 | render_pack_card_count_to_sprite_vram | render_pack_owned_percentage_tiles |
| 0x080dc1b8 | fill_pack_obj_tile_region_13col_b | write_pack_owned_percentage_bg_tile_map |
| 0x080dc1e8 | zero_fill_pack_info_obj_vram | clear_pack_total_dp_tile_buffer |
| 0x080dc1f8 | render_pack_card_stat_byte_to_sprite | render_pack_total_dp_tiles |
| 0x080dc32c | fill_pack_obj_tile_region_17col | write_pack_total_dp_bg_tile_map |
| 0x080dc35c | fill_pack_obj_tile_row_17col_leaf | clear_pack_total_dp_bg_tile_map |
| 0x080dc378 | load_pack_card_tile_row_to_obj_vram | load_pack_new_badge_obj_tiles |
| 0x080dc3b8 | load_pack_card_tile_row_to_obj_vram_b | load_pack_paging_arrow_obj_tiles |
| 0x080dc3f8 | load_pack_card_tile_row_to_obj_vram_c | load_pack_ok_marker_obj_tiles |
| 0x080dc438 | load_pack_multi_card_tiles_to_obj_vram | load_pack_r_button_hint_obj_tiles |
| 0x080dc48c | dispatch_pack_card_aob_by_type | dispatch_pack_card_aob_by_type |
| 0x080dc4b0 | init_pack_card_slot_aob_from_ptn | init_pack_card_slot_aob_from_ptn |
| 0x080dc4ec | write_pack_card_tile_rows_to_obj_vram | write_pack_card_tile_rows_to_obj_vram |
| 0x080dc534 | tick_pack_card_aob_frame | tick_pack_card_aob_frame |
| 0x080dc558 | render_pack_label_to_bg_tile_vram | render_pack_centered_label_tiles |
| 0x080dc5ec | copy_pack_card_palette_to_obj_pal | copy_pack_card_palette_to_obj_pal |
| 0x080dc60c | render_pack_label_text_a_to_bg_vram | render_pack_details_label_obj_tiles |
| 0x080dc664 | render_pack_label_text_b_to_bg_vram | render_pack_price_label_obj_tiles |

### 残留自动名槽

| 槽 | before主名 | ROM u32 |
| --- | --- | --- |
| 080db824 | DAT_080db824 | 0x03005850 |
| 080db828 | PTR_pack_info_table_080db828 | 0x09e5e2e8 |
| 080db82c | DAT_080db82c | 0x00005fff |
| 080db830 | DAT_080db830 | 0x0010001e |
| 080db834 | DAT_080db834 | 0x000013f5 |
| 080db838 | PTR_game_str_pointer_table_080db838 | 0x08000f40 |
| 080db83c | DAT_080db83c | 0x02000000 |
| 080db840 | DAT_080db840 | 0x00006c2c |
| 080db844 | PTR_game_str_ja_080db844 | 0x09db9c10 |
| 080db8b4 | PTR_pack_banner_ptr_table_080db8b4 | 0x09cce960 |
| 080db8b8 | DAT_080db8b8 | 0x000003ff |
| 080db990 | PTR_card_image_index_080db990 | 0x095b5c00 |
| 080db994 | DAT_080db994 | 0x080000ae |
| 080db998 | DAT_080db998 | 0x02000000 |
| 080db99c | DAT_080db99c | 0x00006c2c |
| 080db9a0 | PTR_card_medium_frame_tile_data_080db9a0 | 0x08fbc080 |
| 080db9a4 | DAT_080db9a4 | 0x000002ff |
| 080dba30 | PTR_BG3CNT_080dba30 | 0x0400000e |
| 080dba34 | DAT_080dba34 | 0x00001f0f |
| 080dba38 | DAT_080dba38 | 0x0600c000 |
| 080dba3c | DAT_080dba3c | 0x09cce2b0 |
| 080dba40 | DAT_080dba40 | 0x0600c020 |
| 080dba44 | DAT_080dba44 | 0x09cce2d0 |
| 080dba48 | DAT_080dba48 | 0x0600f800 |
| 080dba4c | DAT_080dba4c | 0x050001c0 |
| 080dba50 | DAT_080dba50 | 0x09cce2c0 |
| 080dbb54 | DAT_080dbb54 | 0x02000000 |
| 080dbb58 | DAT_080dbb58 | 0x00006c38 |
| 080dbb5c | DAT_080dbb5c | 0x05f5e0ff |
| 080dbb60 | DAT_080dbb60 | 0x02006ed0 |
| 080dbb64 | PTR_font_jp_base_table_080dbb64 | 0x09e5f854 |
| 080dbb68 | DAT_080dbb68 | 0x00008108 |
| 080dbb6c | DAT_080dbb6c | 0x00000107 |
| 080dbb70 | DAT_080dbb70 | 0x0000138f |
| 080dbb74 | PTR_game_str_pointer_table_080dbb74 | 0x08000f40 |
| 080dbb78 | DAT_080dbb78 | 0x00006c2c |
| 080dbb7c | PTR_game_str_ja_080dbb7c | 0x09db9c10 |
| 080dbc64 | PTR_pack_info_table_080dbc64 | 0x09e5e2e8 |
| 080dbc68 | PTR_game_str_pointer_table_080dbc68 | 0x08000f40 |
| 080dbc6c | DAT_080dbc6c | 0x02000000 |
| 080dbc70 | DAT_080dbc70 | 0x00006c2c |
| 080dbc74 | PTR_game_str_ja_080dbc74 | 0x09db9c10 |
| 080dbc78 | DAT_080dbc78 | 0x02006ed0 |
| 080dbc7c | PTR_font_jp_base_table_080dbc7c | 0x09e5f854 |
| 080dbc80 | DAT_080dbc80 | 0x00008108 |
| 080dbc84 | DAT_080dbc84 | 0x00000107 |
| 080dbd7c | DAT_080dbd7c | 0x02000000 |
| 080dbd80 | DAT_080dbd80 | 0x00006c2c |
| 080dbd84 | DAT_080dbd84 | 0x02006ed0 |
| 080dbd88 | PTR_font_jp_base_table_080dbd88 | 0x09e5f854 |
| 080dbd8c | DAT_080dbd8c | 0x00008108 |
| 080dbe10 | DAT_080dbe10 | 0x09e49538 |
| 080dbeb4 | DAT_080dbeb4 | 0x09ccd290 |
| 080dbeb8 | DAT_080dbeb8 | 0x00007fff |
| 080dbf08 | DAT_080dbf08 | 0x00007fff |
| 080dbf94 | DAT_080dbf94 | 0x000013f9 |
| 080dbf98 | PTR_game_str_pointer_table_080dbf98 | 0x08000f40 |
| 080dbf9c | DAT_080dbf9c | 0x02000000 |
| 080dbfa0 | DAT_080dbfa0 | 0x00006c2c |
| 080dbfa4 | PTR_game_str_ja_080dbfa4 | 0x09db9c10 |
| 080dbfa8 | PTR_pack_info_table_080dbfa8 | 0x09e5e2e8 |
| 080dbfac | DAT_080dbfac | 0x02006ed0 |
| 080dbfb0 | PTR_font_jp_base_table_080dbfb0 | 0x09e5f854 |
| 080dc0e8 | DAT_080dc0e8 | 0x000013ee |
| 080dc0ec | PTR_game_str_pointer_table_080dc0ec | 0x08000f40 |
| 080dc0f0 | DAT_080dc0f0 | 0x02000000 |
| 080dc0f4 | DAT_080dc0f4 | 0x00006c2c |
| 080dc0f8 | PTR_game_str_ja_080dc0f8 | 0x09db9c10 |
| 080dc1b0 | DAT_080dc1b0 | 0x02006ed0 |
| 080dc1b4 | PTR_font_jp_base_table_080dc1b4 | 0x09e5f854 |
| 080dc300 | DAT_080dc300 | 0x03005850 |
| 080dc304 | DAT_080dc304 | 0x000013ef |
| 080dc308 | PTR_game_str_pointer_table_080dc308 | 0x08000f40 |
| 080dc30c | DAT_080dc30c | 0x02000000 |
| 080dc310 | DAT_080dc310 | 0x00006c2c |
| 080dc314 | PTR_game_str_ja_080dc314 | 0x09db9c10 |
| 080dc318 | DAT_080dc318 | 0x0000138f |
| 080dc31c | DAT_080dc31c | 0x02006ed0 |
| 080dc320 | PTR_font_jp_base_table_080dc320 | 0x09e5f854 |
| 080dc324 | DAT_080dc324 | 0x00008108 |
| 080dc328 | DAT_080dc328 | 0x00000107 |
| 080dc3a8 | DAT_080dc3a8 | 0x06010000 |
| 080dc3ac | DAT_080dc3ac | 0x09ce822c |
| 080dc3b0 | DAT_080dc3b0 | 0x05000200 |
| 080dc3b4 | DAT_080dc3b4 | 0x09ce824c |
| 080dc3e8 | DAT_080dc3e8 | 0x06010000 |
| 080dc3ec | DAT_080dc3ec | 0x09ce822c |
| 080dc3f0 | DAT_080dc3f0 | 0x05000200 |
| 080dc3f4 | DAT_080dc3f4 | 0x09ce824c |
| 080dc428 | DAT_080dc428 | 0x06010000 |
| 080dc42c | DAT_080dc42c | 0x09ce822c |
| 080dc430 | DAT_080dc430 | 0x05000200 |
| 080dc434 | DAT_080dc434 | 0x09ce824c |
| 080dc47c | DAT_080dc47c | 0x09ce822c |
| 080dc480 | DAT_080dc480 | 0x06010000 |
| 080dc484 | DAT_080dc484 | 0x05000200 |
| 080dc488 | DAT_080dc488 | 0x09ce824c |
| 080dc4e8 | DAT_080dc4e8 | 0x09ce826c |
| 080dc524 | DAT_080dc524 | 0x06010000 |
| 080dc528 | DAT_080dc528 | 0x09ce822c |
| 080dc52c | DAT_080dc52c | 0x05000200 |
| 080dc530 | DAT_080dc530 | 0x09ce824c |
| 080dc5e0 | DAT_080dc5e0 | 0x02006ed0 |
| 080dc5e4 | PTR_font_jp_base_table_080dc5e4 | 0x09e5f854 |
| 080dc5e8 | DAT_080dc5e8 | 0x00000107 |
| 080dc604 | DAT_080dc604 | 0x05000200 |
| 080dc608 | DAT_080dc608 | 0x09ccd290 |
| 080dc64c | DAT_080dc64c | 0x06010000 |
| 080dc650 | DAT_080dc650 | 0x000013f8 |
| 080dc654 | PTR_game_str_pointer_table_080dc654 | 0x08000f40 |
| 080dc658 | DAT_080dc658 | 0x02000000 |
| 080dc65c | DAT_080dc65c | 0x00006c2c |
| 080dc660 | PTR_game_str_ja_080dc660 | 0x09db9c10 |
| 080dc6a4 | DAT_080dc6a4 | 0x06010000 |
| 080dc6a8 | DAT_080dc6a8 | 0x000013f9 |
| 080dc6ac | PTR_game_str_pointer_table_080dc6ac | 0x08000f40 |
| 080dc6b0 | DAT_080dc6b0 | 0x02000000 |
| 080dc6b4 | DAT_080dc6b4 | 0x00006c2c |
| 080dc6b8 | PTR_game_str_ja_080dc6b8 | 0x09db9c10 |

## 数据块分类 (Rule2/3)

| 块 | ref-scan raw/THUMB|1 | 判定 | 证据 |
| --- | --- | --- | --- |
| 080dba54..080dba64 /16B | 所有16byte入口0/0 | SECTION5_1 KEEP | 25模块incoming B/BL/LDR/ADR全0,实际Native无代码/数据/owner/xref |
| 09e49538..09e49558 /32B | base raw1@080dbe10,odd0;其它byte入口0/0 | R7 source carve | DBDE0..DE6每tile16halfword AND,已有READ至9538/953A |

14B匿名清零包装+2B padding仅记录字节形态,不创建Function/指令/名称.独立raw证据: output/refine-run-20261128-f18/f18-seg7-raw16-refscan-review-partial-v1.json / 128c947b26d98ec5153fa552b630e56b00bd95324737b3472c4c080a19990f28.

## 符号化计划 (R1/R2/R3)

35EQ/52REF_ADD/32REF_PRESERVE.119源DEFAULT替换USER;5目标由4DEFAULT替换和1EMPTY创建组成.共124newUSER/123DEFAULT+1EMPTY.26Function改名,Native dtype0/newDEFAULT0/odd0.

### EQ_SLOTS

| 值 | 常量 | inc | 策略 |
| --- | --- | --- | --- |
| 0x00000107 | PACK_TEXT_FOREGROUND_PARAM | constants/card_info.inc | NEW |
| 0x000002ff | CARD_MEDIUM_FRAME_LAST_HALFWORD_INDEX | constants/card_info.inc | NEW |
| 0x000003ff | PACK_BANNER_LAST_HALFWORD_INDEX | constants/card_info.inc | NEW |
| 0x0000138f | GAME_STR_DP_SUFFIX_ID | constants/card_info.inc | NEW |
| 0x000013ee | GAME_STR_PACK_COLLECTED_PERCENT_FORMAT_ID | constants/card_info.inc | NEW |
| 0x000013ef | GAME_STR_TOTAL_LABEL_ID | constants/card_info.inc | NEW |
| 0x000013f5 | GAME_STR_PACK_EXCHANGE_LIMIT_WARNING_ID | constants/card_info.inc | NEW |
| 0x000013f9 | GAME_STR_PACK_PRICE_FORMAT_ID | constants/card_info.inc | NEW |
| 0x00005fff | PACK_PURCHASE_CARD_TOTAL_LIMIT | constants/card_info.inc | NEW |
| 0x00006c38 | MONEY_DP_EWRAM_OFFSET | constants/card_info.inc | NEW |
| 0x00008108 | PACK_TEXT_OUTLINE_PARAM | constants/card_info.inc | NEW |
| 0x05f5e0ff | PACK_DP_DISPLAY_MAX | constants/card_info.inc | NEW |
| 0x000013f8 | GAME_STR_PACK_DETAILS_ID | constants/card_info.inc | REUSE |
| 0x00001f0f | BANLIST_PASS_BG3CNT_VAL | constants/name_input.inc | REUSE |
| 0x00006c2c | GSETTINGS_OFFSET | constants/name_input.inc | REUSE |
| 0x00007fff | BGR555_WHITE | constants/duel_field.inc | REUSE |
| 0x0010001e | PACK_SAVING_TEXT_DIMENSIONS | constants/card_info.inc | REUSE |

6817个现有constant全部AST求值.0x3ff/0x2ff是1024/768 halfword循环末索引,不是tile mask/OAM offset;string ID不复用同值card ID.12new native Equate名字由完整2724字典缺键证明,不为178selected键添None.5reuse对象和旧引用全集保持,只加当前operand0引用.

### REF_SLOTS / RENAME_SLOTS

119槽的source label/EOL/consumer详见slots.md与primitive words.52新增DATA均在当前119池中,不把新引用扩到pattern的NULL字段或field7.全部source label小写,21既有USER目标不改名/ID/type.

| 目标 | before | after |
| --- | --- | --- |
| 0600c000 | DAT_0600c000 | vram_bg_charblock3_base |
| 0600c020 | DAT_0600c020 | vram_bg_charblock3_first_data_tile |
| 0600f800 | DAT_0600f800 | vram_bg_screenblock31_base |
| 09ce826c | EMPTY | pack_ui_obj_pattern_resource_ptrs |
| 09e49538 | DAT_09e49538 | pack_card_name_color_mask |

### FUNC_RENAME

| 入口 | before | after | 实际incoming |
| --- | --- | --- | --- |
| 080db860 | pack_banner_tile_copy | copy_pack_banner_tiles | 4 |
| 080db910 | copy_card_medium_frame_to_obj_vram | copy_card_medium_frame_tiles | 2 |
| 080dba64 | render_pack_draw_counter_to_sprite_vram | render_pack_dp_balance_tiles | 2 |
| 080dbb80 | write_pack_name_oam_tile_sequence | write_pack_dp_bg_tile_map | 2 |
| 080dbbb0 | zero_fill_pack_obj_vram_region | clear_pack_name_tile_buffer | 2 |
| 080dbbc0 | pack_name_text_render | render_pack_name_tiles | 2 |
| 080dbc88 | write_pack_obj_tile_strip | write_pack_name_bg_tile_strip | 4 |
| 080dbcec | zero_fill_pack_obj_vram_region_alt | clear_pack_card_name_tile_buffer | 1 |
| 080dbcfc | render_pack_card_name_to_sprite | render_pack_card_name_tiles | 1 |
| 080dbf30 | zero_fill_pack_obj_vram_row_a | clear_pack_price_tile_buffer | 2 |
| 080dbf40 | render_pack_label_name_to_sprite_vram | render_pack_price_tiles | 2 |
| 080dc058 | fill_pack_obj_tile_region_13col | write_pack_price_bg_tile_map | 2 |
| 080dc088 | zero_fill_pack_obj_vram_row_b | clear_pack_owned_percentage_tile_buffer | 2 |
| 080dc098 | render_pack_card_count_to_sprite_vram | render_pack_owned_percentage_tiles | 2 |
| 080dc1b8 | fill_pack_obj_tile_region_13col_b | write_pack_owned_percentage_bg_tile_map | 2 |
| 080dc1e8 | zero_fill_pack_info_obj_vram | clear_pack_total_dp_tile_buffer | 2 |
| 080dc1f8 | render_pack_card_stat_byte_to_sprite | render_pack_total_dp_tiles | 2 |
| 080dc32c | fill_pack_obj_tile_region_17col | write_pack_total_dp_bg_tile_map | 2 |
| 080dc35c | fill_pack_obj_tile_row_17col_leaf | clear_pack_total_dp_bg_tile_map | 1 |
| 080dc378 | load_pack_card_tile_row_to_obj_vram | load_pack_new_badge_obj_tiles | 3 |
| 080dc3b8 | load_pack_card_tile_row_to_obj_vram_b | load_pack_paging_arrow_obj_tiles | 1 |
| 080dc3f8 | load_pack_card_tile_row_to_obj_vram_c | load_pack_ok_marker_obj_tiles | 1 |
| 080dc438 | load_pack_multi_card_tiles_to_obj_vram | load_pack_r_button_hint_obj_tiles | 1 |
| 080dc558 | render_pack_label_to_bg_tile_vram | render_pack_centered_label_tiles | 11 |
| 080dc60c | render_pack_label_text_a_to_bg_vram | render_pack_details_label_obj_tiles | 0 |
| 080dc664 | render_pack_label_text_b_to_bg_vram | render_pack_price_label_obj_tiles | 0 |

37Function入口raw/even和odd全ROM引用0;26改名无现有odd身份/namespace后裔,不造PTR/odd自动名.全25ASM扫描命中26定义/56BL/21注释行,仅17/18含这些旧token;所有56caller PC均有actual完整owner.其它模块不据此扩语义动作.

### PLATE (R5)

51条完整after与DOC_ONLY签名见plates.md.37owned+14必要external,最长383ASCII.51PLATE+119EOL=170comments;其它注释保留.所有Fn body/ABI/原symbolID和未批准refs保持.

## carve计划 (R7)

仅[09e49538,09e49558)32B生成16u16,前9534 DWORD4与后9558 DWORD4完整守卫.源码原incbin7D4改为mask32B+后继incbin7B4;逆变换恢复原文.

```text
.global pack_card_name_color_mask
pack_card_name_color_mask:
    .hword 0xbc9a,0xbc9a,0xc9ab,0xc9ab,0x9abc,0x9abc,0xabc9,0xabc9,0xbc9a,0xbc9a,0xc9ab,0xc9ab,0x9abc,0x9abc,0xabc9,0xabc9
	.incbin "roms/2343.gba", 0x1E49558, 0x7B4
```

Native类型单列:9538/953A两个已有undefined2保持;其它14个u16头data_at/containing=None保持.新WORD/DWORD/array均0.9538 DEFAULT换USER,953A独立DAT_09e4953a/ID4611686018593363258和Main全部字段完整保留,不按base+2改名;Tiny仅incoming[0].source_function.name按DBCFC批准改名投影render_pack_card_name_tiles,其余全部键/值/顺序保持.既有DBDE0 READ ANALYSIS到9538(primaryTrue)/953A(primaryFalse)核心不变.

pattern资源按已有tile/palette组处理:base826C USER+GNU+当前C4E8 DATA,不另切graphic/blob.7NULL dtypeNone保持;首NULL/base新增该DATA incoming,其它六NULL inbound空.8288独立DAT/ID4611686018591916680及undefined4/C4B8 READ ANALYSIS op1 primaryTrue完整保持;8fields outgoing refs全部为空,不增加field7 DATA/USER/类型.

## disasm计划 (R4)

无.全部Native InstructionAt/body/ranges/TMode与raw原态保持.

## 新增constants/全局

GNU16=12numeric+4address,另structured ROM label1.3VRAM使用中性物理角色名,全6817定义中这些地址无可复用GNU.历史429pins完整tuple/order前缀和66ANALYSIS/CAMP2投影分栏继承.新pin数等semantic PASS后的实际完整exporter AST,不估数.

## SECTION5_1登记 (Rule3)

080dba54..080dba64 /16B.全ROM所有byte入口raw/odd与直接代码消费者均0;保原.byte与Native状态,不创建函数.本段仅新增登记1块,有引用的mask不进入此栏.

## 消费者证据 (R6)

| 消费者 | file:line / PC | 实证/置信度 |
| --- | --- | --- |
| DP余额 | asm/18_pack_card_info.s:12004 / BA64..BB52 | u32 EWRAM+6C38,本地cap99,999,999;high |
| Banner/frame | asm/18_pack_card_info.s:11709/11814 | 2048/1536bytes,非零halfword加色,连续/stride1024;high |
| BG3 | asm/18_pack_card_info.s:11943 / DB9FC..BA30 | SWI12 LZ77 VRAM;tileC020/mapF800/32palettebytes bank14;high |
| Mask | asm/18_pack_card_info.s:12444..12466 / DBDCA..DE6 | 2row,每tile重置16halfword AND;unsignedstyle>3;high |
| Total DP | asm/18_pack_card_info.s:13020..13132 / DC1F8..C2EC | scene+0x18(03005868)完整u32,Total+数值+DP;high |
| PTN | asm/18_pack_card_info.s:13424..13446 / C4B0..E4 | packed输入经F7DA4后tile被r0覆盖,palette=r0&15;high |
| Glyph参数 | asm/20_anim_jp_tileblit.s:18838..18844 / F2C2C | r2截u16;F21F4..F2988保存并传glyph参数;high |
| Stride | asm/21_font_title_scene.s:7670..7722 / F7528..758A | u16cols*32byte/u16rows,dststride1024,fifth srcstrideTiles*32;high |

R8原PNG是完整256x160 ROM map,右16px是map原数据;mask仅indexed9..12色号,不称运行RGB.6logical文本均记录6语言原bytes/terminator/remap. Total尾空格保留.背景资源和旧图形资产未改.

## 全量保护

544Fn/2787word/26968Main slots/26997allstates/477targets. Properties56456只含defined指令;3694nullable由实际None/getter拒定义保持,不伪造None rows. Tiny44026rows/2320edges/22289incoming/26969seed.

prior17 segment/extra_units40824B/module_symbols2683全exact;1666 module_comments只D4D5C/D4E48/D508C/D50E4四PLATE的text/characters/sha256投影,其它1662及这四行address/type/ascii/owner/顺序/键集全KEEP.同4PLATE同步544Fn,其它body/ABI/metadata全保.所有旧ID及typed拓扑核心保持.

## 求助

无未决低置信项.此提案不宣称模型/POST/回滚/保存/Java5/源码/49资产/33554432B ROM验证或commit已运行.这些仅由Root依后续实际门禁执行.

## Executor Report: F18-Seg-7

- 槽: EQ=35 REF_ADD=52 REF_PRESERVE=32 SOURCE_RENAME=119 FUNC_RENAME=26 PLATE=51.
- carve=1/32B disasm=0 SECTION5_1=1/16B Native_type=0.
- 新增: GNU12numeric+4address,structured ROM label1.
- 求助: none.
- proposal: doc/dev/refine/F18-Seg-7.proposal.md.
