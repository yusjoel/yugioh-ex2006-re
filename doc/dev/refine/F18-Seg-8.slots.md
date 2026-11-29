# Refine Slots: F18-Seg-8

日期: 2026-11-28

| 槽 | ROM值 | 动作 | 表达式 | 新槽名 | LDR消费者 |
|---|---|---|---|---|---|
| 080dc6f8 | 0x03005850 | REF_PRESERVE | pack_ui_state | create_pack_selection_dialog_ui_state_080dc6f8 | 080dc6ca |
| 080dc6fc | 0x000013f4 | EQ | PACK_DIALOG_NO_SELECTION_STRING_ID | create_pack_selection_dialog_no_selection_string_id_080dc6fc | 080dc6dc |
| 080dc700 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | create_pack_selection_dialog_string_pointer_table_080dc700 | 080dc6e2 |
| 080dc704 | 0x02000000 | REF_ADD | EWRAM_BASE | create_pack_selection_dialog_ewram_base_080dc704 | 080dc6ee |
| 080dc708 | 0x00006c2c | EQ | GSETTINGS_OFFSET | create_pack_selection_dialog_settings_offset_080dc708 | 080dc6f0 |
| 080dc744 | 0x02000000 | REF_ADD | EWRAM_BASE | create_pack_selection_dialog_ewram_base_080dc744 | 080dc70c |
| 080dc748 | 0x00006c38 | EQ | MONEY_DP_EWRAM_OFFSET | create_pack_selection_dialog_dp_balance_offset_080dc748 | 080dc70e |
| 080dc74c | 0x000013f2 | EQ | PACK_DIALOG_INSUFFICIENT_DP_STRING_ID | create_pack_selection_dialog_insufficient_dp_string_id_080dc74c | 080dc71a |
| 080dc750 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | create_pack_selection_dialog_string_pointer_table_080dc750 | 080dc720 |
| 080dc754 | 0x00006c2c | EQ | GSETTINGS_OFFSET | create_pack_selection_dialog_settings_offset_080dc754 | 080dc72c |
| 080dc758 | 0x09db9c10 | REF_PRESERVE | game_str_ja | create_pack_selection_dialog_string_blob_base_080dc758 | 080dc73e |
| 080dc808 | 0x000013f3 | EQ | PACK_DIALOG_CONFIRM_EXCHANGE_STRING_ID | create_pack_selection_dialog_confirm_exchange_string_id_080dc808 | 080dc75c |
| 080dc80c | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | create_pack_selection_dialog_string_pointer_table_080dc80c | 080dc762,080dc798 |
| 080dc810 | 0x00006c2c | EQ | GSETTINGS_OFFSET | create_pack_selection_dialog_settings_offset_080dc810 | 080dc76e,080dc7a8 |
| 080dc814 | 0x09db9c10 | REF_PRESERVE | game_str_ja | create_pack_selection_dialog_string_blob_base_080dc814 | 080dc780,080dc7ba |
| 080dc818 | 0x0010001e | EQ | PACK_SAVING_TEXT_DIMENSIONS | create_pack_selection_dialog_text_dimensions_080dc818 | 080dc786 |
| 080dc81c | 0x000007d2 | EQ | PACK_DIALOG_YES_STRING_ID | create_pack_selection_dialog_yes_string_id_080dc81c | 080dc792 |
| 080dc820 | 0x02000000 | REF_ADD | EWRAM_BASE | create_pack_selection_dialog_ewram_base_080dc820 | 080dc7a6 |
| 080dc824 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | create_pack_selection_dialog_obj_tile_vram_base_080dc824 | 080dc7c2 |
| 080dc828 | 0x000007d3 | EQ | PACK_DIALOG_NO_STRING_ID | create_pack_selection_dialog_no_string_id_080dc828 | 080dc7cc |
| 080dc86c | 0x09e5e2e8 | REF_PRESERVE | pack_info_table | create_pack_name_text_overlay_pack_info_table_080dc86c | 080dc82e |
| 080dc870 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | create_pack_name_text_overlay_string_pointer_table_080dc870 | 080dc83a |
| 080dc874 | 0x02000000 | REF_ADD | EWRAM_BASE | create_pack_name_text_overlay_ewram_base_080dc874 | 080dc846 |
| 080dc878 | 0x00006c2c | EQ | GSETTINGS_OFFSET | create_pack_name_text_overlay_settings_offset_080dc878 | 080dc848 |
| 080dc87c | 0x09db9c10 | REF_PRESERVE | game_str_ja | create_pack_name_text_overlay_string_blob_base_080dc87c | 080dc85a |
| 080dc880 | 0x0010001e | EQ | PACK_SAVING_TEXT_DIMENSIONS | create_pack_name_text_overlay_text_dimensions_080dc880 | 080dc85e |
| 080dc8a8 | 0x03005850 | REF_PRESERVE | pack_ui_state | tick_pack_shop_scene_step_ui_state_080dc8a8 | 080dc886 |
| 080dc8ac | 0x09e4951c | REF_PRESERVE | pack_shop_scene_step_callbacks | tick_pack_shop_scene_step_shop_step_callbacks_080dc8ac | 080dc888 |
| 080dc8cc | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | clear_pack_action_label_obj_tiles_obj_tile_vram_base_080dc8cc | 080dc8bc |
| 080dc910 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | render_pack_exchange_label_obj_tiles_obj_tile_vram_base_080dc910 | 080dc8d6 |
| 080dc914 | 0x000013f1 | EQ | PACK_ACTION_EXCHANGE_STRING_ID | render_pack_exchange_label_obj_tiles_exchange_string_id_080dc914 | 080dc8da |
| 080dc918 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | render_pack_exchange_label_obj_tiles_string_pointer_table_080dc918 | 080dc8e0 |
| 080dc91c | 0x02000000 | REF_ADD | EWRAM_BASE | render_pack_exchange_label_obj_tiles_ewram_base_080dc91c | 080dc8ec |
| 080dc920 | 0x00006c2c | EQ | GSETTINGS_OFFSET | render_pack_exchange_label_obj_tiles_settings_offset_080dc920 | 080dc8ee |
| 080dc924 | 0x09db9c10 | REF_PRESERVE | game_str_ja | render_pack_exchange_label_obj_tiles_string_blob_base_080dc924 | 080dc900 |
| 080dc968 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | render_pack_return_label_obj_tiles_obj_tile_vram_base_080dc968 | 080dc92e |
| 080dc96c | 0x00001390 | EQ | PACK_ACTION_RETURN_STRING_ID | render_pack_return_label_obj_tiles_return_string_id_080dc96c | 080dc932 |
| 080dc970 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | render_pack_return_label_obj_tiles_string_pointer_table_080dc970 | 080dc938 |
| 080dc974 | 0x02000000 | REF_ADD | EWRAM_BASE | render_pack_return_label_obj_tiles_ewram_base_080dc974 | 080dc944 |
| 080dc978 | 0x00006c2c | EQ | GSETTINGS_OFFSET | render_pack_return_label_obj_tiles_settings_offset_080dc978 | 080dc946 |
| 080dc97c | 0x09db9c10 | REF_PRESERVE | game_str_ja | render_pack_return_label_obj_tiles_string_blob_base_080dc97c | 080dc958 |
| 080dc9c0 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | render_pack_open_label_obj_tiles_obj_tile_vram_base_080dc9c0 | 080dc986 |
| 080dc9c4 | 0x000013fa | EQ | PACK_ACTION_OPEN_STRING_ID | render_pack_open_label_obj_tiles_open_string_id_080dc9c4 | 080dc98a |
| 080dc9c8 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | render_pack_open_label_obj_tiles_string_pointer_table_080dc9c8 | 080dc990 |
| 080dc9cc | 0x02000000 | REF_ADD | EWRAM_BASE | render_pack_open_label_obj_tiles_ewram_base_080dc9cc | 080dc99c |
| 080dc9d0 | 0x00006c2c | EQ | GSETTINGS_OFFSET | render_pack_open_label_obj_tiles_settings_offset_080dc9d0 | 080dc99e |
| 080dc9d4 | 0x09db9c10 | REF_PRESERVE | game_str_ja | render_pack_open_label_obj_tiles_string_blob_base_080dc9d4 | 080dc9b0 |
| 080dca18 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | render_pack_open_all_label_obj_tiles_obj_tile_vram_base_080dca18 | 080dc9de |
| 080dca1c | 0x000013fb | EQ | PACK_ACTION_OPEN_ALL_STRING_ID | render_pack_open_all_label_obj_tiles_open_all_string_id_080dca1c | 080dc9e2 |
| 080dca20 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | render_pack_open_all_label_obj_tiles_string_pointer_table_080dca20 | 080dc9e8 |
| 080dca24 | 0x02000000 | REF_ADD | EWRAM_BASE | render_pack_open_all_label_obj_tiles_ewram_base_080dca24 | 080dc9f4 |
| 080dca28 | 0x00006c2c | EQ | GSETTINGS_OFFSET | render_pack_open_all_label_obj_tiles_settings_offset_080dca28 | 080dc9f6 |
| 080dca2c | 0x09db9c10 | REF_PRESERVE | game_str_ja | render_pack_open_all_label_obj_tiles_string_blob_base_080dca2c | 080dca08 |
| 080dca70 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | render_pack_detail_label_obj_tiles_obj_tile_vram_base_080dca70 | 080dca36 |
| 080dca74 | 0x000007ee | EQ | PACK_ACTION_DETAIL_STRING_ID | render_pack_detail_label_obj_tiles_detail_string_id_080dca74 | 080dca3a |
| 080dca78 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | render_pack_detail_label_obj_tiles_string_pointer_table_080dca78 | 080dca40 |
| 080dca7c | 0x02000000 | REF_ADD | EWRAM_BASE | render_pack_detail_label_obj_tiles_ewram_base_080dca7c | 080dca4c |
| 080dca80 | 0x00006c2c | EQ | GSETTINGS_OFFSET | render_pack_detail_label_obj_tiles_settings_offset_080dca80 | 080dca4e |
| 080dca84 | 0x09db9c10 | REF_PRESERVE | game_str_ja | render_pack_detail_label_obj_tiles_string_blob_base_080dca84 | 080dca60 |
| 080dcac8 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | render_pack_exit_label_obj_tiles_obj_tile_vram_base_080dcac8 | 080dca8e |
| 080dcacc | 0x000007ef | EQ | PACK_ACTION_EXIT_STRING_ID | render_pack_exit_label_obj_tiles_exit_string_id_080dcacc | 080dca92 |
| 080dcad0 | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | render_pack_exit_label_obj_tiles_string_pointer_table_080dcad0 | 080dca98 |
| 080dcad4 | 0x02000000 | REF_ADD | EWRAM_BASE | render_pack_exit_label_obj_tiles_ewram_base_080dcad4 | 080dcaa4 |
| 080dcad8 | 0x00006c2c | EQ | GSETTINGS_OFFSET | render_pack_exit_label_obj_tiles_settings_offset_080dcad8 | 080dcaa6 |
| 080dcadc | 0x09db9c10 | REF_PRESERVE | game_str_ja | render_pack_exit_label_obj_tiles_string_blob_base_080dcadc | 080dcab8 |
| 080dcaf8 | 0x020363c0 | REF_ADD | card_owned_presence_bitmap | set_card_owned_presence_bit_owned_presence_bitmap_080dcaf8 | 080dcae0 |
| 080dcb50 | 0x09e5e2e8 | REF_PRESERVE | pack_info_table | get_pack_cards_per_pack_pack_info_table_080dcb50 | 080dcb44 |
| 080dcd6c | 0x03000040 | REF_PRESERVE | gPrng | load_overlay_bg_tiles_to_vram_globals_base_080dcd6c | 080dcb62 |
| 080dcd70 | 0x09cede5c | REF_ADD | text_overlay_frame_tile_resource_ptrs | load_overlay_bg_tiles_to_vram_frame_tile_resources_080dcd70 | 080dcb74 |
| 080dcd74 | 0x04000008 | REF_PRESERVE | BG0CNT | load_overlay_bg_tiles_to_vram_bg_control_base_080dcd74 | 080dcb8a,080dcbaa,080dcc44 |
| 080dcd78 | 0x000003ff | EQ | CARD_FRAME_TILE_INDEX_MASK | load_overlay_bg_tiles_to_vram_bg_tile_index_mask_080dcd78 | 080dcc5a |
| 080dcebc | 0x03000040 | REF_PRESERVE | gPrng | load_text_overlay_obj_frame_tiles_globals_base_080dcebc | 080dcd88 |
| 080dcec0 | 0x09cede5c | REF_ADD | text_overlay_frame_tile_resource_ptrs | load_text_overlay_obj_frame_tiles_frame_tile_resources_080dcec0 | 080dcd98 |
| 080dcec4 | 0x06010000 | REF_ADD | OBJ_TILE_VRAM_BASE | load_text_overlay_obj_frame_tiles_obj_tile_vram_base_080dcec4 | 080dcda8 |
| 080dcec8 | 0x06010020 | EQ | CARD_FRAME_OBJ_TILE_SLOT1 | load_text_overlay_obj_frame_tiles_obj_frame_tile_slot1_080dcec8 | 080dcdb8 |
| 080dcecc | 0x06010040 | REF_ADD | CARD_DESC_OBJ_TILE_BASE | load_text_overlay_obj_frame_tiles_obj_frame_tile_slot2_080dcecc | 080dcdc6 |
| 080dd034 | 0x03000040 | REF_PRESERVE | gPrng | render_text_overlay_glyph_tiles_globals_base_080dd034 | 080dcede |
| 080dd038 | 0x02006ed0 | REF_ADD | gFontJpCtx | render_text_overlay_glyph_tiles_font_context_080dd038 | 080dcf1a |
| 080dd03c | 0x09e5f854 | REF_PRESERVE | font_jp_base_table | render_text_overlay_glyph_tiles_font_base_table_080dd03c | 080dcf44 |
| 080dd040 | 0x000003ff | EQ | FONT_JP_X_LIMIT_MASK | render_text_overlay_glyph_tiles_font_x_limit_mask_080dd040 | 080dcfc0,080dcfec |
| 080dd044 | 0xfffff003 | EQ | FONT_JP_X_LIMIT_CLEAR_MASK | render_text_overlay_glyph_tiles_font_x_limit_clear_mask_080dd044 | 080dcfc6 |
| 080dd048 | 0x04000008 | REF_PRESERVE | BG0CNT | render_text_overlay_glyph_tiles_bg_control_base_080dd048 | 080dd010 |
| 080dd06c | 0x06010420 | REF_ADD | vram_obj_tile_base_10420 | render_text_overlay_glyph_tiles_obj_glyph_tile_base_080dd06c | 080dd052 |
| 080dd08c | 0x03000040 | REF_PRESERVE | gPrng | measure_overlay_text_dimensions_globals_base_080dd08c | 080dd07a |
| 080dd154 | 0x02006ed0 | REF_ADD | gFontJpCtx | measure_overlay_text_dimensions_font_context_080dd154 | 080dd0b0 |
| 080dd158 | 0x09e5f854 | REF_PRESERVE | font_jp_base_table | measure_overlay_text_dimensions_font_base_table_080dd158 | 080dd0da |
| 080dd15c | 0x000003ff | EQ | FONT_JP_X_LIMIT_MASK | measure_overlay_text_dimensions_font_x_limit_mask_080dd15c | 080dd0f8 |
| 080dd160 | 0xfffff003 | EQ | FONT_JP_X_LIMIT_CLEAR_MASK | measure_overlay_text_dimensions_font_x_limit_clear_mask_080dd160 | 080dd100 |
| 080dd21c | 0x03000040 | REF_PRESERVE | gPrng | render_text_overlay_oam_globals_base_080dd21c | 080dd172 |
| 080dd220 | 0x09e49558 | REF_ADD | obj_shape_size_flags_by_log2_tile_dims | render_text_overlay_oam_shape_size_flags_080dd220 | 080dd1fc |
| 080dd224 | 0x0000ffff | EQ | OAM_SHAPE_SIZE_UNSUPPORTED | render_text_overlay_oam_unsupported_shape_size_080dd224 | 080dd1fe |
| 080dd2cc | 0x09e49558 | REF_ADD | obj_shape_size_flags_by_log2_tile_dims | render_text_overlay_oam_shape_size_flags_080dd2cc | 080dd25e |
| 080dd364 | 0x03000040 | REF_PRESERVE | gPrng | apply_overlay_bg_scroll_offset_globals_base_080dd364 | 080dd2d6 |
| 080dd368 | 0x04000010 | REF_PRESERVE | BG0HOFS | apply_overlay_bg_scroll_offset_bg_horizontal_scroll_base_080dd368 | 080dd2ea |
| 080dd36c | 0x04000012 | REF_PRESERVE | BG0VOFS | apply_overlay_bg_scroll_offset_bg_vertical_scroll_base_080dd36c | 080dd304 |
| 080dd370 | 0x04000008 | REF_PRESERVE | BG0CNT | apply_overlay_bg_scroll_offset_bg_control_base_080dd370 | 080dd320 |
| 080dd374 | 0x0000fffc | EQ | BG_CONTROL_PRIORITY_CLEAR_U16_MASK | apply_overlay_bg_scroll_offset_bg_priority_clear_mask_080dd374 | 080dd32c |
| 080dd3a0 | 0x09cede60 | REF_ADD | text_overlay_frame_palette_resource_ptrs | load_text_overlay_palette_variant_frame_palette_resources_080dd3a0 | 080dd37e |
| 080dd3a4 | 0x09ccd292 | REF_ADD | name_o_palette_data+2 | load_text_overlay_palette_variant_shared_palette_colors_080dd3a4 | 080dd390 |
| 080dd3fc | 0x03000040 | REF_PRESERVE | gPrng | init_overlay_struct_and_palette_globals_base_080dd3fc | 080dd3b2 |
| 080dd400 | 0x00003fff | EQ | TEXT_OVERLAY_TILE_ATTRIBUTE_MASK | init_overlay_struct_and_palette_tile_attribute_mask_080dd400 | 080dd3cc |
| 080dd404 | 0xffffc000 | EQ | TEXT_OVERLAY_TILE_ATTRIBUTE_CLEAR_MASK | init_overlay_struct_and_palette_tile_attribute_clear_mask_080dd404 | 080dd3d0 |
| 080dd42c | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | init_overlay_struct_and_palette_obj_palette_base_080dd42c | 080dd40a |
| 080dd460 | 0x03000040 | REF_PRESERVE | gPrng | set_text_overlay_bg_and_map_offset_globals_base_080dd460 | 080dd43a |
| 080dd490 | 0x03000040 | REF_PRESERVE | gPrng | refresh_overlay_palette_row_globals_base_080dd490 | 080dd466 |
| 080dd4a8 | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | refresh_overlay_palette_row_obj_palette_base_080dd4a8 | 080dd498 |
| 080dd500 | 0x03000040 | REF_PRESERVE | gPrng | render_overlay_frame_with_palette_and_text_globals_base_080dd500 | 080dd4b4 |
| 080dd538 | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | render_overlay_frame_with_palette_and_text_obj_palette_base_080dd538 | 080dd50e |
| 080dd5a4 | 0x03000040 | REF_PRESERVE | gPrng | text_overlay_create_globals_base_080dd5a4 | 080dd548 |
| 080dd5e0 | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | text_overlay_create_obj_palette_base_080dd5e0 | 080dd5b2 |

## ASCII EOL与R6

### 080dc6f8

    pack_ui_state: selection/page state; field semantics follow the actual consumer.

证据: asm/18_pack_card_info.s:13616 @080dc6ca. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc6fc

    Logical string0x13f4: no pack selected.

证据: asm/18_pack_card_info.s:13624 @080dc6dc. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc700

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:13626 @080dc6e2. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc704

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:13632 @080dc6ee. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc708

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:13633 @080dc6f0. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc744

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:13648 @080dc70c. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc748

    EWRAM offset of the current u32 DP balance.

证据: asm/18_pack_card_info.s:13649 @080dc70e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc74c

    Logical string0x13f2: insufficient DP; EN raw has two trailing spaces.

证据: asm/18_pack_card_info.s:13655 @080dc71a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc750

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:13657 @080dc720. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc754

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:13663 @080dc72c. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc758

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:13673 @080dc73e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc808

    Logical string0x13f3: confirm exchange and save.

证据: asm/18_pack_card_info.s:13689 @080dc75c. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc80c

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:13691 @080dc762, asm/18_pack_card_info.s:13717 @080dc798. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc810

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:13697 @080dc76e, asm/18_pack_card_info.s:13725 @080dc7a8. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc814

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:13706 @080dc780, asm/18_pack_card_info.s:13734 @080dc7ba. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc818

    Packed tile dimensions: low16 width30, high16 height16.

证据: asm/18_pack_card_info.s:13710 @080dc786. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc81c

    Logical YES string0x7d2 for the affordable-selection dialog.

证据: asm/18_pack_card_info.s:13715 @080dc792. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc820

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:13724 @080dc7a6. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc824

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:13738 @080dc7c2. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc828

    Logical NO string0x7d3 for the affordable-selection dialog.

证据: asm/18_pack_card_info.s:13742 @080dc7cc. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc86c

    51 pack records with16-byte stride; this consumer selects its documented field.

证据: asm/18_pack_card_info.s:13793 @080dc82e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc870

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:13798 @080dc83a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc874

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:13804 @080dc846. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc878

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:13805 @080dc848. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc87c

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:13814 @080dc85a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc880

    Packed tile dimensions: low16 width30, high16 height16.

证据: asm/18_pack_card_info.s:13816 @080dc85e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc8a8

    pack_ui_state: selection/page state; field semantics follow the actual consumer.

证据: asm/18_pack_card_info.s:13838 @080dc886. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc8ac

    Previously carved shop-step callback table; structure/type/reference bags stay intact.

证据: asm/18_pack_card_info.s:13839 @080dc888. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc8cc

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:13870 @080dc8bc. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc910

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:13885 @080dc8d6. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc914

    Logical Exchange action-label string0x13f1.

证据: asm/18_pack_card_info.s:13887 @080dc8da. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc918

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:13889 @080dc8e0. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc91c

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:13895 @080dc8ec. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc920

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:13896 @080dc8ee. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc924

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:13905 @080dc900. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc968

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:13930 @080dc92e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc96c

    Logical Return action-label string0x1390.

证据: asm/18_pack_card_info.s:13932 @080dc932. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc970

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:13934 @080dc938. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc974

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:13940 @080dc944. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc978

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:13941 @080dc946. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc97c

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:13950 @080dc958. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc9c0

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:13975 @080dc986. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc9c4

    Logical Open action-label string0x13fa; EN raw ends with a space.

证据: asm/18_pack_card_info.s:13977 @080dc98a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc9c8

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:13979 @080dc990. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc9cc

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:13985 @080dc99c. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc9d0

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:13986 @080dc99e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dc9d4

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:13995 @080dc9b0. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca18

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:14020 @080dc9de. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca1c

    Logical Open all action-label string0x13fb.

证据: asm/18_pack_card_info.s:14022 @080dc9e2. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca20

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:14024 @080dc9e8. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca24

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:14030 @080dc9f4. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca28

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:14031 @080dc9f6. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca2c

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:14040 @080dca08. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca70

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:14065 @080dca36. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca74

    Logical DETAIL action-label string0x7ee.

证据: asm/18_pack_card_info.s:14067 @080dca3a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca78

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:14069 @080dca40. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca7c

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:14075 @080dca4c. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca80

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:14076 @080dca4e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dca84

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:14085 @080dca60. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcac8

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:14110 @080dca8e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcacc

    Logical EXIT action-label string0x7ef.

证据: asm/18_pack_card_info.s:14112 @080dca92. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcad0

    Six-language master string-pointer rows after logical-ID remapping.

证据: asm/18_pack_card_info.s:14114 @080dca98. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcad4

    EWRAM base for settings or DP field offset in this consumer.

证据: asm/18_pack_card_info.s:14120 @080dcaa4. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcad8

    EWRAM offset of language/settings flags; low3 bits select language.

证据: asm/18_pack_card_info.s:14121 @080dcaa6. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcadc

    Base added to the selected language string offset.

证据: asm/18_pack_card_info.s:14130 @080dcab8. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcaf8

    Owned-card presence bitmap: u16 entry indexed by full card ID>>4.

证据: asm/18_pack_card_info.s:14152 @080dcae0. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcb50

    51 pack records with16-byte stride; this consumer selects its documented field.

证据: asm/18_pack_card_info.s:14175 @080dcb44. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcd6c

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:14199 @080dcb62. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcd70

    Pointer-header base indexed by the cached overlay variant at+8.

证据: asm/18_pack_card_info.s:14209 @080dcb74. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcd74

    BG0CNT base; selected BG control register uses2-byte index stride.

证据: asm/18_pack_card_info.s:14220 @080dcb8a, asm/18_pack_card_info.s:14236 @080dcbaa, asm/18_pack_card_info.s:14308 @080dcc44. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcd78

    BG tilemap entry10-bit tile-index field.

证据: asm/18_pack_card_info.s:14319 @080dcc5a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcebc

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:14490 @080dcd88. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcec0

    Pointer-header base indexed by the cached overlay variant at+8.

证据: asm/18_pack_card_info.s:14499 @080dcd98. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcec4

    OBJ character-memory base; tile-index offset is shifted5.

证据: asm/18_pack_card_info.s:14507 @080dcda8. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcec8

    OBJ character-memory tile slot1 at base+0x20; reuse existing data-equate.

证据: asm/18_pack_card_info.s:14514 @080dcdb8. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dcecc

    Existing CARD_DESC_OBJ_TILE_BASE at OBJ character slot2; physical address reused.

证据: asm/18_pack_card_info.s:14520 @080dcdc6. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd034

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:14670 @080dcede. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd038

    gFontJpCtx, including packed10-bit X limit in halfword+0xa.

证据: asm/18_pack_card_info.s:14702 @080dcf1a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd03c

    Existing JP font-source pointer table, selected by context mode bits.

证据: asm/18_pack_card_info.s:14723 @080dcf44. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd040

    Keep the10-bit pixel X limit extracted from gFontJpCtx+0xa bits11:2.

证据: asm/18_pack_card_info.s:14783 @080dcfc0, asm/18_pack_card_info.s:14804 @080dcfec. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd044

    Clear packed gFontJpCtx+0xa X-limit bits11:2, preserving other bits.

证据: asm/18_pack_card_info.s:14786 @080dcfc6. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd048

    BG0CNT base; selected BG control register uses2-byte index stride.

证据: asm/18_pack_card_info.s:14822 @080dd010. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd06c

    OBJ glyph destination base, with overlay tile index multiplied by32.

证据: asm/18_pack_card_info.s:14855 @080dd052. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd08c

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:14890 @080dd07a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd154

    gFontJpCtx, including packed10-bit X limit in halfword+0xa.

证据: asm/18_pack_card_info.s:14918 @080dd0b0. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd158

    Existing JP font-source pointer table, selected by context mode bits.

证据: asm/18_pack_card_info.s:14939 @080dd0da. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd15c

    Keep the10-bit pixel X limit extracted from gFontJpCtx+0xa bits11:2.

证据: asm/18_pack_card_info.s:14954 @080dd0f8. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd160

    Clear packed gFontJpCtx+0xa X-limit bits11:2, preserving other bits.

证据: asm/18_pack_card_info.s:14958 @080dd100. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd21c

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:15024 @080dd172. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd220

    Packed OAM shape/size matrix indexed by tile-height exponent and tile-width exponent.

证据: asm/18_pack_card_info.s:15101 @080dd1fc. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd224

    Unsupported OAM shape/size matrix entry, not a tile ID.

证据: asm/18_pack_card_info.s:15102 @080dd1fe. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd2cc

    Packed OAM shape/size matrix indexed by tile-height exponent and tile-width exponent.

证据: asm/18_pack_card_info.s:15153 @080dd25e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd364

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:15226 @080dd2d6. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd368

    BG0HOFS base, selected BG uses4-byte register-pair stride.

证据: asm/18_pack_card_info.s:15236 @080dd2ea. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd36c

    BG0VOFS base, selected BG uses4-byte register-pair stride.

证据: asm/18_pack_card_info.s:15249 @080dd304. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd370

    BG0CNT base; selected BG control register uses2-byte index stride.

证据: asm/18_pack_card_info.s:15263 @080dd320. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd374

    Clear BGxCNT priority bits1:0; preserve character-base bits.

证据: asm/18_pack_card_info.s:15269 @080dd32c. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd3a0

    Variant palette pointer-header base; palette colors copied, not tile bytes.

证据: asm/18_pack_card_info.s:15320 @080dd37e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd3a4

    Existing name_o_palette_data+2,16 bytes copied to destination colors1..8; preserve independent DEFAULT identity.

证据: asm/18_pack_card_info.s:15328 @080dd390. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd3fc

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:15347 @080dd3b2. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd400

    Keep overlay+2 low14 tile-attribute bits; high bits15:14 contain the BG index.

证据: asm/18_pack_card_info.s:15359 @080dd3cc. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd404

    Clear overlay+2 low14 tile-attribute bits, preserving the BG-index bits15:14.

证据: asm/18_pack_card_info.s:15361 @080dd3d0. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd42c

    OBJ PALRAM base; palette-row offset is32 bytes.

证据: asm/18_pack_card_info.s:15390 @080dd40a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd460

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:15429 @080dd43a. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd490

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:15465 @080dd466. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd4a8

    OBJ PALRAM base; palette-row offset is32 bytes.

证据: asm/18_pack_card_info.s:15490 @080dd498. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd500

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:15520 @080dd4b4. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd538

    OBJ PALRAM base; palette-row offset is32 bytes.

证据: asm/18_pack_card_info.s:15564 @080dd50e. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd5a4

    gPrng base; current overlay is at+0x1d0 and OAM buffer at+0x1bc.

证据: asm/18_pack_card_info.s:15595 @080dd548. 置信度high; 完整相邻指令及actual owner见primitive.

### 080dd5e0

    OBJ PALRAM base; palette-row offset is32 bytes.

证据: asm/18_pack_card_info.s:15646 @080dd5b2. 置信度high; 完整相邻指令及actual owner见primitive.

## 外部linkage

| 源 | 目标 | 策略 |
|---|---|---|
| 080dd830 | 09e49558 | DATA+ASCII EOL; DEFAULT name/ID/type KEEP |
| 080dd8b0 | 09e49558 | DATA+ASCII EOL; DEFAULT name/ID/type KEEP |
| 080ddd90 | 09e495a8 | DATA+ASCII EOL; DEFAULT name/ID/type KEEP |
