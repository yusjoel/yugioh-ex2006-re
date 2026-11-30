# Refine Proposal: F19-Seg-1 [080df368..080e02c8)

日期: 2026-11-30. 状态: 第一版语义提案, 待独立审查. 本文不是模型或落地授权.

## 实际前态与范围

- P1: output/refine-run-20261130-f19/f19-seg1-semantic-primitives-v1.json / SHA256 e3c895b9d21a7997eebe8df611e56e00f018852ae2c190f0ca7c0fe72d973918.
- FullBefore: 79110d7c78f4ae874d3857ab6bb7a2cc89e4b7c1b5ea22ebefb1955add656577; Scope: 56bed8f611a3d2e1fa82dc543d8055f8a2922613bc44aaa780160c56f0a5cc73.
- 独立 scope 审查: d7dabcd0f27dc669790b79ac90be182bc9109df0d1cac58f541de17bccdd303c, PASS / finding_count=0.
- 所有 before/effective_before 直接取当前五观测与七角色; 无 R4 中间态, 不合成缺键或 None.
- 当前完整观测: 723 Function, 4510 word, 49650 Main slot, 906 target; Properties 71779; Tiny 72596 rows / 2589 edges / 26948 incoming.
- Source baseline 347 文件与 DB15 已由 Root 完整守护; 本文不声称最终源文件或数据库已修改.

## 段测绘

本段 3936 B, 25 个已存在 Function, 76 个 .word / 76 个 DEFAULT 源槽.
本段 ROM_INCBIN=0, .byte=0. 22 个已结构化 .zero 共44 B 保持, 不登记新的 section5.1.

| 入口 | before_name | proposed_name | actual incoming_even |
|---|---|---|---:|
| 080df368 | copy_card_list_tile_rows_to_vram | load_card_ui_obj_tile_pairs | 1 |
| 080df3f0 | render_pack_card_list_text_header | render_card_action_labels_to_obj_vram | 1 |
| 080df5c4 | tick_pack_oam_slots_and_overlay | render_password_digits_and_side_overlays | 22 |
| 080df664 | tick_pack_anim_slot_oam | render_password_moving_digit_oam | 1 |
| 080df6e8 | tick_pack_card_row_oam | render_password_ejected_digits_oam | 1 |
| 080df7bc | tick_pack_slot_cover_oam | render_password_digit_cursor_oam | 7 |
| 080df884 | render_pack_slot_brightness_blend | render_password_selection_focus_oam | 6 |
| 080dfa04 | render_overlay_sprite_pack_cover_left | render_left_ui_obj_overlay | 2 |
| 080dfa24 | render_overlay_sprite_pack_cover_right | render_right_ui_obj_overlay | 2 |
| 080dfa44 | render_pack_slot_cover_oam_sprite | render_password_return_action_oam | 9 |
| 080dfaa8 | render_pack_slot_overlay_oam0 | render_password_digit_row_overlay | 4 |
| 080dfae4 | render_pack_slot_overlay_oam1 | render_password_yes_action_oam | 2 |
| 080dfb08 | render_pack_slot_overlay_oam2 | render_password_no_action_oam | 2 |
| 080dfb2c | render_pack_slot_overlay_oam3 | render_password_detail_action_oam | 2 |
| 080dfb50 | init_pack_scene_oam_structs | init_password_ui_animation_state | 0 |
| 080dfc18 | init_pack_card_list_scene_display | init_password_entry_display | 1 |
| 080dfc74 | tick_pack_slot_cover_fadein | tick_password_display_fadein | 0 |
| 080dfcb0 | tick_pack_card_select_slot_init_step | tick_password_keypad_input | 0 |
| 080dffdc | tick_pack_card_select_overlay_scroll_step | tick_password_digit_cursor_slide | 0 |
| 080e0074 | tick_pack_card_select_anim_frame_step | tick_password_selection_focus_motion | 0 |
| 080e00ac | tick_pack_card_select_oam_attrs_step | tick_password_digit_insertion | 0 |
| 080e0134 | tick_pack_card_select_card_row_step | tick_password_digit_ejection | 0 |
| 080e01a8 | tick_pack_card_select_fadein_step | tick_password_display_shutdown | 0 |
| 080e01e8 | tick_pack_card_select_frame_count_step | tick_password_return_action_scroll | 0 |
| 080e0238 | init_pack_slot_structs | commit_password_digits_to_packed_value | 0 |

## 数据块分类与 R7

| 外部块 | 结构与消费者 | 计划 |
|---|---|---|
| 09e495f4..09e49670 /124 B | 30 Function+1 与 NULL; E0FB8 用 UI+4 u16 索引 | 源码31word, Native dtype全KEEP |
| 09e49670..09e49684 /20 B | 五组双 variant 资源索引 | 源码10hword, Native dtype全KEEP |
| 09e49684..09e49698 /20 B | 五组双 variant OBJ起始tile | 源码10hword, Native dtype全KEEP |
| 09e49698..09e496ac /20 B | 五组 width/height, 单位8pixel tile | 源码10hword, Native dtype全KEEP |

全ROM逐byte地址 raw / address|1 扫描见 output/refine-run-20261130-f19/f19-seg1-r7-fullspan-refscan-v1.json / 7ef62684bafe404f54b8ac6c57bb864ad4fbe202faa1805fb701d2397a7d7dae.
明确池引用: 95F4<-E0FE0, 9670<-DF3E8, 9684<-DF3E0/DFA00/DFAE0, 9698<-DF3D8/DF9FC/DFADC, 969A<-DF3DC.
另 raw 值09E49634出现于08D153D4; 此项仅记录存储值命中, 不据此新增 Native 引用或动作, 不作零引用结论.
R7原物理preimage为 asm/rom.s 的 incbin offset01E495F4,size0718; 仅结构化前184 B, 尾部续 offset01E496AC,size0660.
30回调值必须写 fn+1, NULL写0. 本段11个回调Fn随批准改名, 其余19个保持当前函数名.
三张u16表实际有10个undefined2头, 969C有既有DWORD4, 其余19个DataAt=None; 969E的Containing为969C DWORD4. 全部按逐字节实际DTO保持.
966C NULL不新建DWORD; 9672/9686/9688/9696/969C/96A8/96AA独立DEFAULT身份不按base+offset重命.
95F0与96AC..96AF边界完整保护. 全192个Main/Tiny原始包装在P1.R7内.

CEBF3C..64 的40B十资源指针属于既有graphics/font整块来源. 仅资源base USER+GNU及当前literal DATA引用, 不重复切blob或遍历重型子资源.
CEBF78->CEDC1C为本段已真实补观测完整typed边; 其child既有DWORD4保持. 十资源child及图形原字节不改类型.
既有E1 CEBF64->CED65C整对象WHOLE_KEEP; 该独立组件不伪称原Tiny已有.

## 符号化计划 R1/R2/R3

29个EQ均为新增slot绑定: 17新数值名, 8复用名, 25个unique名称. 先查6873个GNU定义与完整2766 Native equate字典.
21 owned DATA新增 + E0FE0外部DATA新增1 =22; 26条owned引用完整保留. 76源USER +11target USER=87, 替换86DEFAULT, 填充1空primary.
CEBF3C只有primary为空, 其既有pointer类型/出边保持; 不把整个DataAt状态称空.

| source | value | kind | GNU表达式 | 新槽名 | ASCII EOL |
|---|---|---|---|---|---|
| 080df3d8 | 09e49698 | REF_ADD | card_ui_obj_tile_pair_dimensions | password_tile_pair_dimensions_080df3d8 | Five u16 width/height pairs, measured in8pixel tiles. |
| 080df3dc | 09e4969a | REF_ADD | card_ui_obj_tile_pair_heights | password_tile_pair_heights_080df3dc | First height member, stride4; independent existing DEFAULT/undefined2, not an invented offcut. |
| 080df3e0 | 09e49684 | REF_ADD | card_ui_obj_tile_pair_tile_starts | password_tile_pair_start_tiles_080df3e0 | Ten OBJ first-tile indices, two variants per part. |
| 080df3e4 | 06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | password_obj_tile_vram_base_080df3e4 | Reuse existing OBJ_TILE_VRAM_BASE target; preserve its identity/type/reference core. |
| 080df3e8 | 09e49670 | REF_ADD | card_ui_obj_tile_pair_resource_indices | password_tile_pair_resource_indices_080df3e8 | Ten resource indices, two variants per part. |
| 080df3ec | 09cebf3c | REF_ADD | card_ui_obj_tile_pair_resource_ptrs | password_tile_pair_resources_080df3ec | Ten existing graphics pointers selected by the reviewed index table; no pixel/child type/name changes. |
| 080df500 | 060103a0 | REF_ADD | vram_obj_tile_base_103a0 | password_left_overlay_obj_tiles_080df500 | Physical OBJ tile destination060103A0; current left-side overlay resource. |
| 080df504 | 09cebf64 | REF_ADD | card_ui_tile_resource_ptrs | password_card_ui_resource_group_080df504 | Reuse existing card_ui_tile_resource_ptrs target; preserve its identity/type/reference core. |
| 080df508 | 06010ba0 | REF_ADD | vram_obj_tile_base_10ba0 | password_right_overlay_obj_tiles_080df508 | Physical OBJ tile destination06010BA0; current right-side overlay resource. |
| 080df50c | 06011200 | REF_ADD | vram_obj_tile_base_11200 | password_return_backing_obj_tiles_080df50c | Physical OBJ tile destination06011200; current13x2 Return backing. |
| 080df510 | 02006ed0 | REF_ADD | gFontJpCtx | password_font_context_080df510 | Reuse existing gFontJpCtx target; preserve its identity/type/reference core. |
| 080df514 | 09e5f854 | REF_PRESERVE | font_jp_base_table | password_font_base_table_080df514 | Reuse existing font_jp_base_table target; preserve its identity/type/reference core. |
| 080df518 | 00001390 | EQ | PACK_ACTION_RETURN_STRING_ID | password_return_string_id_080df518 | Localized Return action ID; remap row1074. |
| 080df51c | 08000f40 | REF_PRESERVE | game_str_pointer_table | password_localized_pointer_table_080df51c | Reuse existing game_str_pointer_table target; preserve its identity/type/reference core. |
| 080df520 | 02000000 | REF_ADD | EWRAM_BASE | password_settings_ewram_base_080df520 | Reuse existing EWRAM_BASE target; preserve its identity/type/reference core. |
| 080df524 | 00006c2c | EQ | GSETTINGS_OFFSET | password_settings_offset_080df524 | Offset from EWRAM_BASE to settings; low3 language bits are read. |
| 080df528 | 09db9c10 | REF_PRESERVE | game_str_ja | password_localized_string_base_080df528 | Reuse existing game_str_ja target; preserve its identity/type/reference core. |
| 080df52c | 00000107 | EQ | PACK_TEXT_FOREGROUND_PARAM | password_foreground_glyph_param_080df52c | Packed glyph-render parameter0107, not a width or BG control. |
| 080df530 | 06011260 | REF_ADD | vram_obj_tile_base_11260 | password_return_text_obj_tiles_080df530 | Physical OBJ tile destination06011260; current Return glyph buffer commit. |
| 080df534 | 06012800 | REF_ADD | shared_obj_text_tiles_12800 | password_shared_footer_obj_tiles_080df534 | Reuse existing shared_obj_text_tiles_12800 target; preserve its identity/type/reference core. |
| 080df538 | 09cebf78 | REF_ADD | card_action_text_backing_tile_resource_ptr | password_footer_backing_resource_080df538 | Existing pointer to09CEDC1C copied as9x2 backing before localized footer text. Preserve full edge/child core. |
| 080df540 | 000007d2 | EQ | PACK_DIALOG_YES_STRING_ID | password_yes_string_id_080df540 | Localized YES action ID; remap row817. |
| 080df548 | 000007d3 | EQ | PACK_DIALOG_NO_STRING_ID | password_no_string_id_080df548 | Localized NO action ID; remap row818. |
| 080df5c0 | 000007ee | EQ | PACK_ACTION_DETAIL_STRING_ID | password_detail_string_id_080df5c0 | Localized DETAIL action ID; remap row825. |
| 080df660 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080df660 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080df6e4 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080df6e4 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080df74c | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080df74c | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080df818 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080df818 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080df81c | 0000209d | EQ | PASSWORD_DIGIT_CURSOR_TILE_PALETTE | password_digit_cursor_tile_palette_080df81c | Digit cursor OAM tile157/palette2; caller priority is ORed separately. |
| 080df880 | 0000209d | EQ | PASSWORD_DIGIT_CURSOR_TILE_PALETTE | password_digit_cursor_tile_palette_080df880 | Digit cursor OAM tile157/palette2; caller priority is ORed separately. |
| 080df8ec | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080df8ec | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080df8f0 | 09cebf30 | REF_ADD | pack_slot_obj_palette_resource_ptrs | password_obj_palette_resources_080df8f0 | Reuse existing pack_slot_obj_palette_resource_ptrs target; preserve its identity/type/reference core. |
| 080df8f4 | 05000220 | EQ | OBJ_PAL_SLOT_1 | password_obj_palette_bank1_080df8f4 | Existing exact hardware OBJ PALRAM bank1; reuse this equate and preserve its DEFAULT target identity. |
| 080df9fc | 09e49698 | REF_ADD | card_ui_obj_tile_pair_dimensions | password_tile_pair_dimensions_080df9fc | Five u16 width/height pairs, measured in8pixel tiles. |
| 080dfa00 | 09e49684 | REF_ADD | card_ui_obj_tile_pair_tile_starts | password_tile_pair_start_tiles_080dfa00 | Ten OBJ first-tile indices, two variants per part. |
| 080dfa18 | 0032001a | EQ | PASSWORD_LEFT_OVERLAY_PACKED_XY | password_left_overlay_xy_080dfa18 | Packed OBJ position X26/Y50. |
| 080dfa1c | 00020003 | EQ | PASSWORD_SIDE_OVERLAY_TILE_DIMENSIONS | password_side_overlay_dimensions_080dfa1c | Tiled OBJ rectangle width3/height2, in8pixel tiles. |
| 080dfa20 | 0002001d | EQ | PASSWORD_LEFT_OVERLAY_TILE_PALETTE | password_left_overlay_tile_palette_080dfa20 | Starting OBJ tile29/palette2. |
| 080dfa38 | 003200c0 | EQ | PASSWORD_RIGHT_OVERLAY_PACKED_XY | password_right_overlay_xy_080dfa38 | Packed OBJ position X192/Y50. |
| 080dfa3c | 00020003 | EQ | PASSWORD_SIDE_OVERLAY_TILE_DIMENSIONS | password_side_overlay_dimensions_080dfa3c | Tiled OBJ rectangle width3/height2, in8pixel tiles. |
| 080dfa40 | 0002005d | EQ | PASSWORD_RIGHT_OVERLAY_TILE_PALETTE | password_right_overlay_tile_palette_080dfa40 | Starting OBJ tile93/palette2. |
| 080dfa7c | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080dfa7c | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080dfaa0 | 0002000d | EQ | PACK_ACTION_LABEL_TILE_DIMENSIONS | password_return_dimensions_080dfaa0 | Return action rectangle width13/height2, same reviewed action-label domain. |
| 080dfaa4 | 00020090 | EQ | PASSWORD_RETURN_LABEL_TILE_PALETTE | password_return_tile_palette_080dfaa4 | Return backing starts at OBJ tile144/palette2. |
| 080dfad8 | 0002000a | EQ | PASSWORD_DIGIT_ROW_OVERLAY_OFFSET_XY | password_digit_row_overlay_xy_offset_080dfad8 | Add X10/Y2 to packed row-slot0 coordinate. |
| 080dfadc | 09e49698 | REF_ADD | card_ui_obj_tile_pair_dimensions | password_tile_pair_dimensions_080dfadc | Five u16 width/height pairs, measured in8pixel tiles. |
| 080dfae0 | 09e49684 | REF_ADD | card_ui_obj_tile_pair_tile_starts | password_tile_pair_start_tiles_080dfae0 | Ten OBJ first-tile indices, two variants per part. |
| 080dfb00 | 00020009 | EQ | PASSWORD_FOOTER_ACTION_TILE_DIMENSIONS | password_footer_action_dimensions_080dfb00 | YES/NO/DETAIL rectangle width9/height2. |
| 080dfb04 | 00020140 | EQ | PASSWORD_YES_LABEL_TILE_PALETTE | password_yes_tile_palette_080dfb04 | YES action starts at OBJ tile320/palette2. |
| 080dfb24 | 00020009 | EQ | PASSWORD_FOOTER_ACTION_TILE_DIMENSIONS | password_footer_action_dimensions_080dfb24 | YES/NO/DETAIL rectangle width9/height2. |
| 080dfb28 | 00020149 | EQ | PASSWORD_NO_LABEL_TILE_PALETTE | password_no_tile_palette_080dfb28 | NO action starts at OBJ tile329/palette2. |
| 080dfb48 | 00020009 | EQ | PASSWORD_FOOTER_ACTION_TILE_DIMENSIONS | password_footer_action_dimensions_080dfb48 | YES/NO/DETAIL rectangle width9/height2. |
| 080dfb4c | 00020152 | EQ | PASSWORD_DETAIL_LABEL_TILE_PALETTE | password_detail_tile_palette_080dfb4c | DETAIL action starts at OBJ tile338/palette2. |
| 080dfc10 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080dfc10 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080dfc14 | 0200af20 | REF_ADD | gFsDecompBuf | password_overlay_work_buffer_080dfc14 | Reuse existing gFsDecompBuf target; preserve its identity/type/reference core. |
| 080dfc64 | 04000008 | REF_PRESERVE | BG0CNT | password_bg0_control_register_080dfc64 | Reuse existing BG0CNT target; preserve its identity/type/reference core. |
| 080dfc68 | 00001f02 | EQ | PASSWORD_BG0_CONTROL | password_bg0_control_080dfc68 | BG0 control at04000008; DEMO_BG2CNT_INIT is a different register/context. |
| 080dfc6c | 00001c07 | EQ | PASSWORD_BG1_CONTROL | password_bg1_control_080dfc6c | BG1 control at0400000A. |
| 080dfc70 | 00005d89 | EQ | PASSWORD_BG2_CONTROL | password_bg2_control_080dfc70 | BG2 control at0400000C. |
| 080dfcac | 00001301 | EQ | PASSWORD_ACTIVE_DISPLAY_CONTROL | password_active_display_control_080dfcac | DISPCNT mode1 with BG0/BG1/OBJ enabled. |
| 080dfd0c | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080dfd0c | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080dfd10 | 03000040 | REF_PRESERVE | gPrng | password_input_global_state_base_080dfd10 | Reuse existing gPrng target; preserve its identity/type/reference core. |
| 080dfe24 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080dfe24 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080dfe70 | 00010005 | EQ | PASSWORD_KEYPAD_RIGHT_LOWER_SELECTION_XY | password_lower_right_selection_xy_080dfe70 | Raw selector u32 X5/Y1; not encoded selection type/data or hardware OAM flags. |
| 080dfe74 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080dfe74 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080dfec4 | 03000040 | REF_PRESERVE | gPrng | password_input_global_state_base_080dfec4 | Reuse existing gPrng target; preserve its identity/type/reference core. |
| 080dff14 | 03000040 | REF_PRESERVE | gPrng | password_input_global_state_base_080dff14 | Reuse existing gPrng target; preserve its identity/type/reference core. |
| 080dff54 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080dff54 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080e0050 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080e0050 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080e0054 | 03000040 | REF_PRESERVE | gPrng | password_input_global_state_base_080e0054 | Reuse existing gPrng target; preserve its identity/type/reference core. |
| 080e00a8 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080e00a8 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080e0100 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080e0100 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080e016c | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080e016c | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080e01e4 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080e01e4 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080e0214 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080e0214 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |
| 080e02c4 | 03005850 | REF_PRESERVE | pack_ui_state | password_ui_state_base_080e02c4 | Reuse existing pack_ui_state target; preserve its identity/type/reference core. |

### 外部单槽 linkage

- 080e0fe0 -> 09e495f4 = password_entry_step_callbacks; 新增DATA与EOL, source原DEFAULT名/ID/namespace/type及symbol bag完整KEEP.

    Fixed password-entry callback table base; the driver reads u16 UI+4 as index and returns1 on NULL.


### target USER与定义域

| 地址 | native/GNU名 | 定义域 | primary转移 |
|---|---|---|---|
| 060103a0 | vram_obj_tile_base_103a0 | GNU_ADDRESS_HARDWARE | DEFAULT_TO_USER |
| 06010ba0 | vram_obj_tile_base_10ba0 | GNU_ADDRESS_HARDWARE | DEFAULT_TO_USER |
| 06011200 | vram_obj_tile_base_11200 | GNU_ADDRESS_HARDWARE | DEFAULT_TO_USER |
| 06011260 | vram_obj_tile_base_11260 | GNU_ADDRESS_HARDWARE | DEFAULT_TO_USER |
| 09cebf3c | card_ui_obj_tile_pair_resource_ptrs | GNU_ADDRESS_RESOURCE_BASE | EMPTY_TO_USER |
| 09cebf78 | card_action_text_backing_tile_resource_ptr | GNU_ADDRESS_RESOURCE_BASE | DEFAULT_TO_USER |
| 09e495f4 | password_entry_step_callbacks | R7_GLOBAL_ROM_LABEL | DEFAULT_TO_USER |
| 09e49670 | card_ui_obj_tile_pair_resource_indices | R7_GLOBAL_ROM_LABEL | DEFAULT_TO_USER |
| 09e49684 | card_ui_obj_tile_pair_tile_starts | R7_GLOBAL_ROM_LABEL | DEFAULT_TO_USER |
| 09e49698 | card_ui_obj_tile_pair_dimensions | R7_GLOBAL_ROM_LABEL | DEFAULT_TO_USER |
| 09e4969a | card_ui_obj_tile_pair_heights | R7_GLOBAL_ROM_LABEL | DEFAULT_TO_USER |

### GNU新增与复用

新增数值17和地址6, 共23; R7的5个结构标签直接在rom.s定义, 不再建立同值equate.

- PASSWORD_ACTIVE_DISPLAY_CONTROL = 0x00001301.
- PASSWORD_BG0_CONTROL = 0x00001f02.
- PASSWORD_BG1_CONTROL = 0x00001c07.
- PASSWORD_BG2_CONTROL = 0x00005d89.
- PASSWORD_DETAIL_LABEL_TILE_PALETTE = 0x00020152.
- PASSWORD_DIGIT_CURSOR_TILE_PALETTE = 0x0000209d.
- PASSWORD_DIGIT_ROW_OVERLAY_OFFSET_XY = 0x0002000a.
- PASSWORD_FOOTER_ACTION_TILE_DIMENSIONS = 0x00020009.
- PASSWORD_KEYPAD_RIGHT_LOWER_SELECTION_XY = 0x00010005.
- PASSWORD_LEFT_OVERLAY_PACKED_XY = 0x0032001a.
- PASSWORD_LEFT_OVERLAY_TILE_PALETTE = 0x0002001d.
- PASSWORD_NO_LABEL_TILE_PALETTE = 0x00020149.
- PASSWORD_RETURN_LABEL_TILE_PALETTE = 0x00020090.
- PASSWORD_RIGHT_OVERLAY_PACKED_XY = 0x003200c0.
- PASSWORD_RIGHT_OVERLAY_TILE_PALETTE = 0x0002005d.
- PASSWORD_SIDE_OVERLAY_TILE_DIMENSIONS = 0x00020003.
- PASSWORD_YES_LABEL_TILE_PALETTE = 0x00020140.
- vram_obj_tile_base_103a0 = 0x060103a0.
- vram_obj_tile_base_10ba0 = 0x06010ba0.
- vram_obj_tile_base_11200 = 0x06011200.
- vram_obj_tile_base_11260 = 0x06011260.
- card_ui_obj_tile_pair_resource_ptrs = 0x09cebf3c.
- card_action_text_backing_tile_resource_ptr = 0x09cebf78.

复用的完整Native旧对象/全部旧refs见P1.numeric_equates_native_before; 仅追加本段29个slot绑定.

- PACK_ACTION_RETURN_STRING_ID = 0x00001390.
- GSETTINGS_OFFSET = 0x00006c2c.
- PACK_TEXT_FOREGROUND_PARAM = 0x00000107.
- PACK_DIALOG_YES_STRING_ID = 0x000007d2.
- PACK_DIALOG_NO_STRING_ID = 0x000007d3.
- PACK_ACTION_DETAIL_STRING_ID = 0x000007ee.
- OBJ_PAL_SLOT_1 = 0x05000220.
- PACK_ACTION_LABEL_TILE_DIMENSIONS = 0x0002000d.

继承483个numeric pins完整前缀/顺序, 79个ANALYSIS投影, CAMP别名2与OPP别名1单列; 本段新pins总数只由Root实际formatter AST终审计算.
旧117个manualword和32个halfword逐字节保持; R7新31word/30halfword单列.

## 函数注释 R5

25个owned误名候选见入口表. 所有Native ABI/body/hash/types/context/ns与未批准引用保持.
41条PLATE写入=owned24 +外部17; DFC18的F18正确PLATE整串保持. 外部17不改函数名.
以下每条after全文ASCII且不超过500字节; R5只改这里明确列出的PLATE.

### 080df368 load_card_ui_obj_tile_pairs [OWNED]

    Load five pairs of OBJ tile rectangles. For each part and variant, index09CEBF3C using u16 at09E49670+4*part+2*variant. Copy width/height from09E49698+4*part into06010000+32*u16(09E49684+4*part+2*variant). Destination row stride is1024 bytes. Caller inputs are ignored.

### 080df3f0 render_card_action_labels_to_obj_vram [OWNED]

    Generate OBJ tiles for localized Return and YES/NO/DETAIL actions. Copy3x2,3x2,13x2 resources at060103A0/06010BA0/06011200; render Return with0108/0107 glyph parameters and commit at06011260. For each action, copy9x2 backing tiles at06012800+288*i, center text using signed(68-pixelWidth)>>1, render two glyph passes and commit. Update the existing font-context flags/base.

### 080df5c4 render_password_digits_and_side_overlays [OWNED]

    Append eight digit OAM entries from u16 values at UI+10 with2byte stride. Each uses packed row XY, attr1 upper bits40, tile256+2*digit and palette2; OR caller r0<<10 as priority. The outer loop executes once. If UI+110/+112 is nonzero, draw the corresponding right/left side overlay with priority1 and decrement that timer. No caller context pointer is used.

### 080df664 render_password_moving_digit_oam [OWNED]

    Render the digit-motion state at UI+58 when signed duration(+C) is nonzero. Interpolate each stored XY endpoint pair using signed remaining(+E)/duration through bios_div. Use tile256+2*u16(+10), palette2 and caller r0<<10 priority with attr1 bits40. This renderer does not decrement the remaining field and consumes no caller context pointer.

### 080df6e8 render_password_ejected_digits_oam [OWNED]

    Visit eight20byte digit-motion records at UI+6C. Skip zero signed duration. Interpolate X with elapsed=duration-remaining and compute the two-phase vertical path from fields+0/+2 through triangular ratios and bios_div. Emit tile256+2*u16(+10), palette2 and caller r0<<10 priority, using attr1 bits40. Do not tick or clear the records here.

### 080df7bc render_password_digit_cursor_oam [OWNED]

    Render the digit cursor from UI+30. With zero duration, increment the signed blink phase, emit packed row-slot XY for phases<=19, and reduce phases>39 by40 until in range. Otherwise interpolate stored XY with signed remaining/duration. OR caller r0<<10 with209D for attr2 and use attr1 bits40. The coordinate helper returns XY, not tile attributes.

### 080df884 render_password_selection_focus_oam [OWNED]

    Render the selection focus from UI+44 using the five ROM width/height and tile-start pairs. With zero duration, advance a40phase pulse and whiten seven OBJ palette1 colors at05000232..23E toward31 per RGB channel. Otherwise interpolate stored XY with signed remaining/duration. Select the appropriate tile variant and forward caller r0 as OAM priority. No caller context pointer is consumed.

### 080dfa04 render_left_ui_obj_overlay [OWNED]

    Draw a3x2-tile OBJ overlay at packed X26/Y50 using starting tile29 and palette2. Forward caller r0 as the tiled-OAM helper priority.

### 080dfa24 render_right_ui_obj_overlay [OWNED]

    Draw a3x2-tile OBJ overlay at packed X192/Y50 using starting tile93 and palette2. Forward caller r0 as the tiled-OAM helper priority.

### 080dfa44 render_password_return_action_oam [OWNED]

    Draw the13x2-tile Return action generated at06011200, using tile144/palette2 and the type2 target XY. If UI+10E is nonzero, interpolate X from143 toward240 using UI+10C/UI+10E while Y stays145. Forward caller r0 as tiled-OAM priority. This is the Return text backing and not an unspecified card cover.

### 080dfaa8 render_password_digit_row_overlay [OWNED]

    Draw the ROM-selected14x2-tile row overlay at row-slot0 XY plus X10/Y2. Use width/height from09E49698+10/+12, tile start from09E49684+12 and palette1. Forward caller r0 as tiled-OAM priority; do not interpret it as a context pointer or infer the graphic content from the legacy slot0 name.

### 080dfae4 render_password_yes_action_oam [OWNED]

    Draw the9x2-tile YES action at preview-slot0 XY X8/Y146 with tile320/palette2. These tiles are generated by the localized07D2 pass at06012800. Forward caller r0 as tiled-OAM priority, not a context pointer.

### 080dfb08 render_password_no_action_oam [OWNED]

    Draw the9x2-tile NO action at preview-slot1 XY X88/Y146 with tile329/palette2. These tiles are generated by the localized07D3 pass at06012920. Forward caller r0 as tiled-OAM priority, not a context pointer.

### 080dfb2c render_password_detail_action_oam [OWNED]

    Draw the9x2-tile DETAIL action at preview-slot2 XY X168/Y146 with tile338/palette2. These tiles are generated by the localized07EE pass at06012A40. Forward caller r0 as tiled-OAM priority, not a context pointer.

### 080dfb50 init_password_ui_animation_state [OWNED]

    Zero exactly312 bytes at UI+0C, then reset display/OBJ resources. Clear the digit row and cursor/focus motion fields. Initialize the overlay at UI+118 with gFsDecompBuf, tile384, palette15 and fifth flags6. Clear timers UI+10C..112 and low4 mode bits at UI+140. Return1. The zero-fill count is bytes, not halfwords; no caller inputs are used.

### 080dfc74 tick_password_display_fadein [OWNED]

    Set DISPCNT=1301: mode1 with BG0/BG1/OBJ enabled. Advance the existing blend by delta4 and return1 exactly when its helper returns1. Always render the digit cursor, selection focus, Return action and digit row with their stated priorities. Do not alter the Native signature or treat1301 as BG0+BG3.

### 080dfcb0 tick_password_keypad_input [OWNED]

    Handle key masks from u16(gPrng+148) using the selection at UI+44 and digit cursor at UI+30. B/A paths choose keypad, clear-row, confirmation or return transitions; directional keys initialize selection motion, and shoulder keys move the digit cursor. Update UI+4 substeps and motion records, then draw cursor/focus/Return/digits. Return whether a transition began.00010005 compares raw selector X5/Y1, not an encoded selection target.

### 080dffdc tick_password_digit_cursor_slide [OWNED]

    Decrement remaining at UI+30+E. On zero, clear stored XY/duration fields, select UI+4=2 and report completion. If key bit0 is set, set UI+140 bit3. Draw cursor/Return/digits; choose the right or left side overlay by startX versus endX and set UI+110 or UI+112 to5. These side fields are countdowns, not OAM pointers.

### 080e0074 tick_password_selection_focus_motion [OWNED]

    Call tick_pack_slot_anim_frame for the existing selection-motion state. If it returns1, set UI+4=2 and return1; otherwise return0. Always draw the digit cursor, selection focus, Return action and digit row. Keep the delegated historical helper name and its Native ABI/body unchanged.

### 080e00ac tick_password_digit_insertion [OWNED]

    Decrement remaining in the digit-motion record at UI+58. On zero, store its digit into UI+10+2*column+16*row and clear motion fields. For column<=6 start the next digit cursor and choose substep3; otherwise start selection(5,1) and choose substep4. Draw cursor/moving digit/Return/digits and return the completion flag.

### 080e0134 tick_password_digit_ejection [OWNED]

    Visit all eight digit-motion records at UI+6C, stride20. Decrement positive signed remaining counts and clear fields+4..+10 when each reaches0. When all records finish, clear UI+30 and select UI+4=2. Draw cursor/ejected digits/Return/digits and return the all-finished flag. The loop is eight records, not seven.

### 080e01a8 tick_password_display_shutdown [OWNED]

    Advance the existing blend helper with4. Once it returns1, disable DISPCNT, choose UI+4=28 and return1; otherwise return0. Always draw cursor/focus/Return/digits. The completion behavior is display shutdown, and is not inferred from the delegated helper historical fadein name.

### 080e01e8 tick_password_return_action_scroll [OWNED]

    Increment elapsed UI+10C. At unsigned elapsed>=UI+10E, clear both fields and return1. Otherwise render the Return action scrolling toward X240, and draw the digit row only when the signed remainder of elapsed/12 is<=5. Return0 while the scroll is in progress.

### 080e0238 commit_password_digits_to_packed_value [OWNED]

    Build the password word from eight u16 digits at UI+10..1E. Clear UI+20/+24/+26/+28; read the last digit first and add each value shifted by0,4,...,28 into UI+20, without inserting an extra nibble mask. Set UI+2C=1 and substep UI+4=10, then return1. The outer loop executes once and caller inputs are ignored.

### 080e0448 tick_pack_slot_overlay_anim_frame [EXTERNAL_R5_ONLY]

    Advance u16 UI+10C and compare it with UI+10E. At the target, clear both counts, call render_password_digit_row_overlay(2), choose substep12 and return1. Otherwise draw that row overlay only when the signed remainder of elapsed/12 is greater than5, then return0. Caller inputs are ignored.

### 080e049c create_pack_purchase_text_overlay [EXTERNAL_R5_ONLY]

    Create the localized138A text overlay at X30/Y20, clear UI+140 bit4, and call render_password_digit_row_overlay(2). Set substep UI+4=13 and return1. Caller inputs are ignored; the localized string remains selected through the existing language table.

### 080e0510 tick_pack_overlay_animation_step [EXTERNAL_R5_ONLY]

    Determine the overlay trigger from u16(*(gPrng+1D0)+1C), UI+140 bit4 and key bit0. For state4, clear bit4, set UI+10C/UI+10E=30, disable DISPCNT OBJ and select substep14. Always advance the overlay with the computed trigger and call render_password_digit_row_overlay(2). Return1 for the state4 branch, otherwise0.

### 080e05c4 tick_pack_card_select_cover_hide_step [EXTERNAL_R5_ONLY]

    Decrement u16 UI+10C and call render_password_return_action_oam(1). When the count reaches0, clear UI+10C/UI+10E, choose substep2 and return1. Always call render_password_digits_and_side_overlays(2); return0 while the count remains nonzero. Caller inputs are ignored.

### 080e0604 tick_pack_card_list_step [EXTERNAL_R5_ONLY]

    Call render_card_preview_step for the u16 card ID at UI+24. If its result is exactly1, set UI+10C and UI+10E to20 and UI+4 to16. Always call render_password_digits_and_side_overlays(2), then return the preview-helper result. The UI+24 field supplies a card ID, not a pointer to a card list.

### 080e063c tick_pack_cover_scroll_anim [EXTERNAL_R5_ONLY]

    Enable DISPCNT OBJ, decrement UI+10C and recompute the BG2 affine origin/matrix from remaining and UI+10E. Call render_password_digits_and_side_overlays(2). At zero, set both counts to60, call sync_state_and_init_sprite(13), select substep17 and return1; otherwise return0. Caller inputs are ignored.

### 080e06d8 tick_pack_blend_fadeout_step [EXTERNAL_R5_ONLY]

    Decrement UI+10C and write BLDY=remaining*16/UI+10E with BLDCNT=3F84. At zero, clear both counts and choose substep18 if either low status bit at UI+26 is set, otherwise20. Always call render_password_digits_and_side_overlays(2). Return1 at zero and0 otherwise; caller inputs are ignored.

### 080e0758 create_pack_purchase_confirm_overlay [EXTERNAL_R5_ONLY]

    Create a localized overlay at X30/Y20: use138A by default,138B when UI+26 bit0 is set, or expand138D with u32 UI+28 when only bit1 is set. Clear UI+140 bit4, call render_password_digits_and_side_overlays(2), set substep19 and return1. Caller inputs are ignored.

### 080e0858 tick_pack_confirm_overlay_step [EXTERNAL_R5_ONLY]

    On key bit0 from u16(gPrng+148), clear UI+140 bit4, select substep25 and set the completion result to1. Always call tick_overlay_animation_step(0) and render_password_digits_and_side_overlays(2). Return0 without that key; caller inputs are ignored.

### 080e08a4 create_pack_purchase_result_overlay [EXTERNAL_R5_ONLY]

    Expand localized138C with the u32 value at UI+28 into the existing text buffer, then create an overlay at X30/Y20. Clear UI+140 bit4, call render_password_digits_and_side_overlays(2), select substep21 and return1. Caller inputs are ignored.

### 080e0938 tick_pack_result_overlay_step [EXTERNAL_R5_ONLY]

    Read u16(*(gPrng+1D0)+1C). For value2, set the UI+44 record fields+0/+2/+10 to0/3/3, choose substep22 and report1. Always call tick_overlay_animation_step(0) and render_password_digits_and_side_overlays(2). Return0 for other values; caller inputs are ignored.

### 080e097c tick_pack_card_select_overlay_init_step [EXTERNAL_R5_ONLY]

    Handle A/B and directional keys using the selection at UI+44, updating its motion fields and substep UI+4. Advance the text overlay, then draw render_password_digits_and_side_overlays(2), render_password_selection_focus_oam(1) and the YES/NO/DETAIL action OAM at priority1. Return whether a transition began. Caller inputs are ignored.

### 080e0af8 tick_pack_card_select_anim_overlay_step [EXTERNAL_R5_ONLY]

    Call tick_pack_slot_anim_frame; when it returns1, choose substep22 and report1. Always advance the text overlay with0, then draw render_password_digits_and_side_overlays(2), render_password_selection_focus_oam(1) and YES/NO/DETAIL action OAM at priority1. Return0 while the motion helper is incomplete; caller inputs are ignored.

### 080e0c58 tick_pack_cover_fadein_blend [EXTERNAL_R5_ONLY]

    When UI+136 is nonzero, update BG2 affine values and BLDCNT/BLDALPHA from its15-frame interpolation. Call tick_overlay_animation_step(1). On completion, disable OBJ, write BLDCNT=3F3F/BLDALPHA=10, set the UI+44 record to5/1/1, set UI+10C/UI+10E=30 and choose substep14. Always call render_password_digits_and_side_overlays(2); return the completion flag.

### 080e0f08 tick_pack_name_reveal_anim [EXTERNAL_R5_ONLY]

    Latch key bit0 into UI+140 bit4 and pass that trigger to tick_overlay_animation_step. On completion, clear UI+44 fields+0/+2/+10, the UI+30 cursor index and all eight entered digits, set UI+10C/UI+10E=30, select substep14 and return1. Always call render_password_digits_and_side_overlays(2); otherwise return0. Caller inputs are ignored.

### 080e0fb8 dispatch_pack_card_select_substep [EXTERNAL_R5_ONLY]

    Dispatch the u16 substep at UI+4 through the fixed30callback table at09E495F4, using index*4. Return1 for a NULL pointer. Otherwise invoke the callback and increment UI+4 when its result is nonzero; return0. The table base is loaded from literal080E0FE0 and is not stored into UI+4. No index clamp is performed.

### 080f2c1c render_text_with_u16_width_a [EXTERNAL_R5_ONLY]

    Zero-extend r2 from its low16 bits, then delegate to text_render_wrapper with r0, r1 and r3 unchanged. The delegated glyph loop consumes r2 as a packed render parameter, not a column width. Return the delegated r0 byte count. The function name remains a historical alias and the Native ABI/body is unchanged.

### 080dfc18 init_password_entry_display [KEEP F18]

    Initialize the password-entry display: set BG0/1/2 controls to1F02/1C07/5D89 and reset scroll. Load scene BG assets, call render_password_entry_screen and load OBJ palettes for slots0..2. Complete row/text elements, load_decimal_digit_tiles_to_obj_vram and render_pack_dp_balance_bg, then initialize the blend and return1. Caller inputs are ignored.

## 同ID派生显示与完整保护

11个已存在DEFAULT odd由Function改名自动投影name/qualified_name, 无label setter/新ID/新Function. 另外14个owned odd原无符号, 不创造phantom.
全84619 named目录、Main/Tiny/所有Function与旧全域引用显示按批准名字同步; 下表before均为真实完整ST/Tiny witness.

| odd | actualID | before | after |
|---|---:|---|---|
| 080dfb51 | 4611686018562521937 | init_pack_scene_oam_structs+1 | init_password_ui_animation_state+1 |
| 080dfc19 | 4611686018562522137 | init_pack_card_list_scene_display+1 | init_password_entry_display+1 |
| 080dfc75 | 4611686018562522229 | tick_pack_slot_cover_fadein+1 | tick_password_display_fadein+1 |
| 080dfcb1 | 4611686018562522289 | tick_pack_card_select_slot_init_step+1 | tick_password_keypad_input+1 |
| 080dffdd | 4611686018562523101 | tick_pack_card_select_overlay_scroll_step+1 | tick_password_digit_cursor_slide+1 |
| 080e0075 | 4611686018562523253 | tick_pack_card_select_anim_frame_step+1 | tick_password_selection_focus_motion+1 |
| 080e00ad | 4611686018562523309 | tick_pack_card_select_oam_attrs_step+1 | tick_password_digit_insertion+1 |
| 080e0135 | 4611686018562523445 | tick_pack_card_select_card_row_step+1 | tick_password_digit_ejection+1 |
| 080e01a9 | 4611686018562523561 | tick_pack_card_select_fadein_step+1 | tick_password_display_shutdown+1 |
| 080e01e9 | 4611686018562523625 | tick_pack_card_select_frame_count_step+1 | tick_password_return_action_scroll+1 |
| 080e0239 | 4611686018562523705 | init_pack_slot_structs+1 | commit_password_digits_to_packed_value+1 |

现有typed边source_primary显示变更11, target_primary显示变更11; 95F4可同时属于两类, 不是22条新边. 边拓扑/原序2589全保.
新增DATA22只增加对应incoming; 26948->26970是模型预期计数, 不是实测完成声明.
previous17与18的segment/extra_units/module_symbols/module_comments四字段全部KEEP; 全类型注释旧token扫描0.
Registry实际AST2097条 ->2128: owned25为10REPLACE+15APPEND, 外部17为1REPLACE+16APPEND; 外部既有key是E0604.
registry tuple同步是语义source of truth; 不把do_rename的FUN_*空PLATE分支伪称强覆盖已存在非空PLATE.
R5旧名目录包含25模块25DEF/63BL/26COMMENT及3855 tracked text扫描. 真实生产exporters0旧名命中; 历史eval plate.txt不修改.

## 消费者证据 R6/R8

- DF368读取五组双variant索引/起始tile, source连续width*32 B, OBJ destination行跨度1024 B; 06010000是OBJ VRAM.
- DF3F0 localized1390经过实际remap为EN Return; 07D2/07D3/07EE为YES/NO/DETAIL. packed render parameter不是列宽.
- DF5C4渲染八个十进制digit, tile256+2*digit; 根循环执行一次, 非16张卡.
- DFB50清零312 byte, 非halfword计数. flags6为overlay第五实参, 非tile宽.
- DFCB0的00010005比较selector X5/Y1原u32; UI+4始终u16子步骤索引.
- E0FB8从E0FE0加载固定表base, UI+4乘4访问, NULL返回1, callback非零才index++; 无index clamp, 无tablepointer写入UI+4.
- E0F08只清UI+44字段+0/+2/+10和UI+30 cursor-index首halfword, 不清整运动record.
- Root已实际提取并view v2 bitrep静态PNG: glyph0..9、十part和六backing. 名字按消费者结构, 不声称运行时整屏或动画色.

所有76槽含actual LDR引用/PC/source physical line及Native owner; 每函数证据与所有R8 ROM范围见P1/proofs.

## disasm与section5.1

R4=0, 新Function=0, Native新type=0. 本段无opaque raw. 22个现有结构化zero共44B逐byte raw/odd及direct-flow入目标均0, 仍按现有结构KEEP, 不新增section5.1.

## 历史后续与实施前置

R5-F18-PASSWORD-ENTRY-DDDD4-01保持OPEN, 不回改F18; 与positive-reference backlog1分开.
canonical新增集合仅proposal/reviewer自己的review/RefineF19Seg1.py, baseline347+3=350必须由Root按真实文件集合核. 本生成器只写proposal与RUN firststage.
独立语义审查PASS后Root才可准备模型/实际管线. 本提案无保存、source执行、build或Git授权.

## Executor Report: F19-Seg-1

- 槽: EQ=29 REF_ADD=21 REF_PRESERVE=26 external_DATA_ADD=1; USER=87; FUNC_RENAME=25; PLATE=41; EOL=77.
- carve=184B源码; disasm=0; section5.1新增=0; Native type=0; 新Function=0.
- 新增GNU: numeric17 + address6; 新R7结构标签5.
- 求助: none. 独立审查结果另行产生, 此处不自评.
