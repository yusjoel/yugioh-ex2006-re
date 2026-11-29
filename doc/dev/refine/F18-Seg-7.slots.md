# Refine Slots: F18-Seg-7

日期: 2026-11-28. 状态: 冻结提案,待独立语义复核;非实施/保存授权.

实际Before: output/refine-run-20261128-f18/f18-seg7-full-before-final-v1.json / 12bb99aea348abb97e4bcdbf9cf4fe722698fb5c726baba77d70312e4b2e9705.

Scope a8a4eb1e688396a282fea2697a05e89afacc2679a31534ff42587ebc9a39f9a3, Roles 575cd51764babb40bc6a992335df52b664a138ddac382436e56be90ba14aacb4, 只读独审 12d543bb6f1b8042f4519f04db0387ba8eee889e47d181678bd3f230e2ed77fd. 全部before由Root实际三树返回,不合成None/身份/Properties rows.

119源:35EQ/52REF_ADD/32REF_PRESERVE,全部DEFAULT换USER.primitive3保存每槽fullbefore/type/refbags/consumer.表中EOL为Ghidra ASCII原文;static source-owner不等同Native FunctionContaining.

| 槽/ROM | 动作/表达式 | source label | EOL ASCII | R6 PC(file:line) |
| --- | --- | --- | --- | --- |
| 080db824 / 0x03005850 | REF_PRESERVE / pack_ui_state | enforce_pack_purchase_limit_pack_ui_state_b824 | Pack UI scene base; consumer-specific scroll-substructure offsets stay separate. | 080db7c6(18:11623) |
| 080db828 / 0x09e5e2e8 | REF_PRESERVE / pack_info_table | enforce_pack_purchase_limit_pack_info_table_b828 | Pack metadata records16 bytes each: price at+0, cards-per-pack at+2, pack-name logical ID at+6. | 080db7ce(18:11627) |
| 080db82c / 0x00005fff | EQ / PACK_PURCHASE_CARD_TOTAL_LIMIT | enforce_pack_purchase_limit_pack_purchase_card_total_limit_b82c | Unsigned purchase candidate card-count upper bound24575. | 080db7e6(18:11639) |
| 080db830 / 0x0010001e | EQ / PACK_SAVING_TEXT_DIMENSIONS | enforce_pack_purchase_limit_pack_saving_text_dimensions_b830 | text_overlay_create packed dimensions: low16 width30, high16 height16. | 080db7ec(18:11642) |
| 080db834 / 0x000013f5 | EQ / GAME_STR_PACK_EXCHANGE_LIMIT_WARNING_ID | enforce_pack_purchase_limit_game_str_pack_exchange_limit_warning_id_b834 | Localized logical ID0x13f5: English No more can be exchanged. | 080db7ee(18:11643) |
| 080db838 / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | enforce_pack_purchase_limit_game_str_pointer_table_b838 | Six-language relative string offsets indexed by remapped logical ID and language. | 080db7f4(18:11645) |
| 080db83c / 0x02000000 | REF_ADD / EWRAM_BASE | enforce_pack_purchase_limit_ewram_base_b83c | EWRAM physical base used with separate settings/DP offsets. | 080db800(18:11651) |
| 080db840 / 0x00006c2c | EQ / GSETTINGS_OFFSET | enforce_pack_purchase_limit_gsettings_offset_b840 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080db802(18:11652) |
| 080db844 / 0x09db9c10 | REF_PRESERVE / game_str_ja | enforce_pack_purchase_limit_game_str_ja_b844 | Common base added to relative six-language game-string offsets. | 080db814(18:11661) |
| 080db8b4 / 0x09cce960 | REF_PRESERVE / pack_banner_ptr_table | copy_pack_banner_tiles_pack_banner_ptr_table_b8b4 | Pack-banner image pointer table; selected image length2048 bytes. | 080db87c(18:11723) |
| 080db8b8 / 0x000003ff | EQ / PACK_BANNER_LAST_HALFWORD_INDEX | copy_pack_banner_tiles_pack_banner_last_halfword_index_b8b8 | Inclusive last index1023 for the1024-halfword color-add pass over2048 copied banner bytes. | 080db89c(18:11738) |
| 080db990 / 0x095b5c00 | REF_PRESERVE / card_image_index | copy_card_medium_frame_tiles_card_image_index_b990 | Two u16 image indices per card ID; region/language select the variant. | 080db92c(18:11828) |
| 080db994 / 0x080000ae | REF_ADD / ROM_REGION_CODE_ADDR | copy_card_medium_frame_tiles_rom_region_code_addr_b994 | ROM header address; byteAF supplies the region character after a u16 read/shift. | 080db932(18:11831) |
| 080db998 / 0x02000000 | REF_ADD / EWRAM_BASE | copy_card_medium_frame_tiles_ewram_base_b998 | EWRAM physical base used with separate settings/DP offsets. | 080db93c(18:11836) |
| 080db99c / 0x00006c2c | EQ / GSETTINGS_OFFSET | copy_card_medium_frame_tiles_gsettings_offset_b99c | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080db93e(18:11837) |
| 080db9a0 / 0x08fbc080 | REF_PRESERVE / card_medium_frame_tile_data | copy_card_medium_frame_tiles_card_medium_frame_tile_data_b9a0 | Medium-frame image base,1536 bytes per selected image index. | 080db95c(18:11854) |
| 080db9a4 / 0x000002ff | EQ / CARD_MEDIUM_FRAME_LAST_HALFWORD_INDEX | copy_card_medium_frame_tiles_card_medium_frame_last_halfword_index_b9a4 | Inclusive last index767 for the768-halfword color-add pass over1536 copied medium-frame bytes. | 080db978(18:11867) |
| 080dba30 / 0x0400000e | REF_PRESERVE / BG3CNT | load_pack_detail_bg3_tileset_bg3cnt_ba30 | BG3 control register; adjacent configuration selects charblock3 and screenblock31. | 080db9fe(18:11952) |
| 080dba34 / 0x00001f0f | EQ / BANLIST_PASS_BG3CNT_VAL | load_pack_detail_bg3_tileset_banlist_pass_bg3cnt_val_ba34 | BG3CNT priority3, charblock3, 4bpp, screenblock31, 256x256; reuse the same register-field-domain equate. | 080dba00(18:11953) |
| 080dba38 / 0x0600c000 | REF_ADD / vram_bg_charblock3_base | load_pack_detail_bg3_tileset_vram_bg_charblock3_base_ba38 | BG charblock3 base; current loader clears its32-byte blank tile. | 080dba04(18:11955) |
| 080dba3c / 0x09cce2b0 | REF_ADD / pack_scene_bg_tile_ptrs | load_pack_detail_bg3_tileset_pack_scene_bg_tile_ptrs_ba3c | BG tile-resource pointer array; this loader reads field0. | 080dba0c(18:11958) |
| 080dba40 / 0x0600c020 | REF_ADD / vram_bg_charblock3_first_data_tile | load_pack_detail_bg3_tileset_vram_bg_charblock3_first_data_tile_ba40 | BG charblock3 tile1, destination of the first decompressed detail tile resource. | 080dba10(18:11960) |
| 080dba44 / 0x09cce2d0 | REF_ADD / pack_scene_bg_map_ptrs | load_pack_detail_bg3_tileset_pack_scene_bg_map_ptrs_ba44 | BG map-resource pointer array; this loader reads field0. | 080dba16(18:11962) |
| 080dba48 / 0x0600f800 | REF_ADD / vram_bg_screenblock31_base | load_pack_detail_bg3_tileset_vram_bg_screenblock31_base_ba48 | BG screenblock31 base, selected by BG3CNT=0x1f0f; detail map destination. | 080dba1a(18:11964) |
| 080dba4c / 0x050001c0 | REF_ADD / BG_PALRAM_SLOT14_BASE | load_pack_detail_bg3_tileset_bg_palram_slot14_base_ba4c | BG palette bank14 destination,32 bytes copied. | 080dba20(18:11966) |
| 080dba50 / 0x09cce2c0 | REF_ADD / pack_scene_bg_palette_ptrs | load_pack_detail_bg3_tileset_pack_scene_bg_palette_ptrs_ba50 | BG palette-resource pointer array; this loader reads field0. | 080dba22(18:11967) |
| 080dbb54 / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_dp_balance_tiles_ewram_base_bb54 | EWRAM physical base used with separate settings/DP offsets. | 080dba70(18:12001) |
| 080dbb58 / 0x00006c38 | EQ / MONEY_DP_EWRAM_OFFSET | render_pack_dp_balance_tiles_money_dp_ewram_offset_bb58 | Offset from EWRAM_BASE to the current u32 DP balance at02006c38. | 080dba72(18:12002) |
| 080dbb5c / 0x05f5e0ff | EQ / PACK_DP_DISPLAY_MAX | render_pack_dp_balance_tiles_pack_dp_display_max_bb5c | Local display cap99,999,999 before decimal rendering. | 080dba78(18:12005) |
| 080dbb60 / 0x02006ed0 | REF_ADD / gFontJpCtx | render_pack_dp_balance_tiles_font_jp_ctx_bb60 | Shared font and line-buffer context: dimensions, source and rendering flags. | 080dba88(18:12013) |
| 080dbb64 / 0x09e5f854 | REF_PRESERVE / font_jp_base_table | render_pack_dp_balance_tiles_font_jp_base_table_bb64 | Font-base pointers selected by configured context mode bits. | 080dbaa6(18:12028) |
| 080dbb68 / 0x00008108 | EQ / PACK_TEXT_OUTLINE_PARAM | render_pack_dp_balance_tiles_pack_text_outline_param_bb68 | Packed glyph parameter0x8108: outline bit15 set and color8; bit8 is kept without assigning an unproved font index. | 080dbabc(18:12039) |
| 080dbb6c / 0x00000107 | EQ / PACK_TEXT_FOREGROUND_PARAM | render_pack_dp_balance_tiles_pack_text_foreground_param_bb6c | Plain packed glyph parameter0x0107: color7, bit15 clear; keep bit8 without assigning an unproved font-index meaning. | 080dbacc(18:12046) |
| 080dbb70 / 0x0000138f | EQ / GAME_STR_DP_SUFFIX_ID | render_pack_dp_balance_tiles_game_str_dp_suffix_id_bb70 | Localized logical ID0x138f: DP. | 080dbadc(18:12053) |
| 080dbb74 / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | render_pack_dp_balance_tiles_game_str_pointer_table_bb74 | Six-language relative string offsets indexed by remapped logical ID and language. | 080dbae4(18:12056) |
| 080dbb78 / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_dp_balance_tiles_gsettings_offset_bb78 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dbaf2(18:12063) |
| 080dbb7c / 0x09db9c10 | REF_PRESERVE / game_str_ja | render_pack_dp_balance_tiles_game_str_ja_bb7c | Common base added to relative six-language game-string offsets. | 080dbb04(18:12072) |
| 080dbc64 / 0x09e5e2e8 | REF_PRESERVE / pack_info_table | render_pack_name_tiles_pack_info_table_bc64 | Pack metadata records16 bytes each: price at+0, cards-per-pack at+2, pack-name logical ID at+6. | 080dbbc4(18:12177) |
| 080dbc68 / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | render_pack_name_tiles_game_str_pointer_table_bc68 | Six-language relative string offsets indexed by remapped logical ID and language. | 080dbbd0(18:12182) |
| 080dbc6c / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_name_tiles_ewram_base_bc6c | EWRAM physical base used with separate settings/DP offsets. | 080dbbdc(18:12188) |
| 080dbc70 / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_name_tiles_gsettings_offset_bc70 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dbbde(18:12189) |
| 080dbc74 / 0x09db9c10 | REF_PRESERVE / game_str_ja | render_pack_name_tiles_game_str_ja_bc74 | Common base added to relative six-language game-string offsets. | 080dbbf0(18:12198) |
| 080dbc78 / 0x02006ed0 | REF_ADD / gFontJpCtx | render_pack_name_tiles_font_jp_ctx_bc78 | Shared font and line-buffer context: dimensions, source and rendering flags. | 080dbbfc(18:12203) |
| 080dbc7c / 0x09e5f854 | REF_PRESERVE / font_jp_base_table | render_pack_name_tiles_font_jp_base_table_bc7c | Font-base pointers selected by configured context mode bits. | 080dbc1a(18:12218) |
| 080dbc80 / 0x00008108 | EQ / PACK_TEXT_OUTLINE_PARAM | render_pack_name_tiles_pack_text_outline_param_bc80 | Packed glyph parameter0x8108: outline bit15 set and color8; bit8 is kept without assigning an unproved font index. | 080dbc3c(18:12234) |
| 080dbc84 / 0x00000107 | EQ / PACK_TEXT_FOREGROUND_PARAM | render_pack_name_tiles_pack_text_foreground_param_bc84 | Plain packed glyph parameter0x0107: color7, bit15 clear; keep bit8 without assigning an unproved font-index meaning. | 080dbc48(18:12239) |
| 080dbd7c / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_card_name_tiles_ewram_base_bd7c | EWRAM physical base used with separate settings/DP offsets. | 080dbd0c(18:12351) |
| 080dbd80 / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_card_name_tiles_gsettings_offset_bd80 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dbd0e(18:12352) |
| 080dbd84 / 0x02006ed0 | REF_ADD / gFontJpCtx | render_pack_card_name_tiles_font_jp_ctx_bd84 | Shared font and line-buffer context: dimensions, source and rendering flags. | 080dbd26(18:12362) |
| 080dbd88 / 0x09e5f854 | REF_PRESERVE / font_jp_base_table | render_pack_card_name_tiles_font_jp_base_table_bd88 | Font-base pointers selected by configured context mode bits. | 080dbd44(18:12377) |
| 080dbd8c / 0x00008108 | EQ / PACK_TEXT_OUTLINE_PARAM | render_pack_card_name_tiles_pack_text_outline_param_bd8c | Packed glyph parameter0x8108: outline bit15 set and color8; bit8 is kept without assigning an unproved font index. | 080dbd68(18:12394) |
| 080dbe10 / 0x09e49538 | REF_ADD / pack_card_name_color_mask | render_pack_card_name_tiles_pack_card_name_color_mask_be10 | 32-byte indexed4bpp AND mask converting color15 foreground to indices9..12. | 080dbdca(18:12444) |
| 080dbeb4 / 0x09ccd290 | REF_ADD / name_o_palette_data | generate_hsv_palette_strip_name_o_palette_data_beb4 | Sixteen RGB555 base colors for the shared pack-text palette. | 080dbe7c(18:12559) |
| 080dbeb8 / 0x00007fff | EQ / BGR555_WHITE | generate_hsv_palette_strip_bgr555_white_beb8 | RGB555 white for palette color13; not a bit mask in this consumer. | 080dbea8(18:12579) |
| 080dbf08 / 0x00007fff | EQ / BGR555_WHITE | fill_pack_palette_hue_gradient_bgr555_white_bf08 | RGB555 white for palette color13; not a bit mask in this consumer. | 080dbef2(18:12617) |
| 080dbf94 / 0x000013f9 | EQ / GAME_STR_PACK_PRICE_FORMAT_ID | render_pack_price_tiles_game_str_pack_price_format_id_bf94 | Localized logical ID0x13f9: English format %dDP/pack; the direct label wrapper renders its raw template. | 080dbf4c(18:12666) |
| 080dbf98 / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | render_pack_price_tiles_game_str_pointer_table_bf98 | Six-language relative string offsets indexed by remapped logical ID and language. | 080dbf52(18:12668) |
| 080dbf9c / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_price_tiles_ewram_base_bf9c | EWRAM physical base used with separate settings/DP offsets. | 080dbf5e(18:12674) |
| 080dbfa0 / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_price_tiles_gsettings_offset_bfa0 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dbf60(18:12675) |
| 080dbfa4 / 0x09db9c10 | REF_PRESERVE / game_str_ja | render_pack_price_tiles_game_str_ja_bfa4 | Common base added to relative six-language game-string offsets. | 080dbf72(18:12684) |
| 080dbfa8 / 0x09e5e2e8 | REF_PRESERVE / pack_info_table | render_pack_price_tiles_pack_info_table_bfa8 | Pack metadata records16 bytes each: price at+0, cards-per-pack at+2, pack-name logical ID at+6. | 080dbf76(18:12686) |
| 080dbfac / 0x02006ed0 | REF_ADD / gFontJpCtx | render_pack_price_tiles_font_jp_ctx_bfac | Shared font and line-buffer context: dimensions, source and rendering flags. | 080dbf8c(18:12696) |
| 080dbfb0 / 0x09e5f854 | REF_PRESERVE / font_jp_base_table | render_pack_price_tiles_font_jp_base_table_bfb0 | Font-base pointers selected by configured context mode bits. | 080dbf8e(18:12697) |
| 080dc0e8 / 0x000013ee | EQ / GAME_STR_PACK_COLLECTED_PERCENT_FORMAT_ID | render_pack_owned_percentage_tiles_game_str_pack_collected_percent_format_id_c0e8 | Localized logical ID0x13ee: English format %d% collected; owned-card percentage. | 080dc0a6(18:12846) |
| 080dc0ec / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | render_pack_owned_percentage_tiles_game_str_pointer_table_c0ec | Six-language relative string offsets indexed by remapped logical ID and language. | 080dc0ac(18:12848) |
| 080dc0f0 / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_owned_percentage_tiles_ewram_base_c0f0 | EWRAM physical base used with separate settings/DP offsets. | 080dc0b8(18:12854) |
| 080dc0f4 / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_owned_percentage_tiles_gsettings_offset_c0f4 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dc0ba(18:12855) |
| 080dc0f8 / 0x09db9c10 | REF_PRESERVE / game_str_ja | render_pack_owned_percentage_tiles_game_str_ja_c0f8 | Common base added to relative six-language game-string offsets. | 080dc0cc(18:12864) |
| 080dc1b0 / 0x02006ed0 | REF_ADD / gFontJpCtx | render_pack_owned_percentage_tiles_font_jp_ctx_c1b0 | Shared font and line-buffer context: dimensions, source and rendering flags. | 080dc130(18:12914) |
| 080dc1b4 / 0x09e5f854 | REF_PRESERVE / font_jp_base_table | render_pack_owned_percentage_tiles_font_jp_base_table_c1b4 | Font-base pointers selected by configured context mode bits. | 080dc154(18:12932) |
| 080dc300 / 0x03005850 | REF_PRESERVE / pack_ui_state | render_pack_total_dp_tiles_pack_ui_state_c300 | Pack UI scene base; consumer-specific scroll-substructure offsets stay separate. | 080dc206(18:13027) |
| 080dc304 / 0x000013ef | EQ / GAME_STR_TOTAL_LABEL_ID | render_pack_total_dp_tiles_game_str_total_label_id_c304 | Localized logical ID0x13ef: English raw text Total followed by two spaces. | 080dc20a(18:13029) |
| 080dc308 / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | render_pack_total_dp_tiles_game_str_pointer_table_c308 | Six-language relative string offsets indexed by remapped logical ID and language. | 080dc210(18:13031) |
| 080dc30c / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_total_dp_tiles_ewram_base_c30c | EWRAM physical base used with separate settings/DP offsets. | 080dc21e(18:13038) |
| 080dc310 / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_total_dp_tiles_gsettings_offset_c310 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dc220(18:13039) |
| 080dc314 / 0x09db9c10 | REF_PRESERVE / game_str_ja | render_pack_total_dp_tiles_game_str_ja_c314 | Common base added to relative six-language game-string offsets. | 080dc234(18:13049) |
| 080dc318 / 0x0000138f | EQ / GAME_STR_DP_SUFFIX_ID | render_pack_total_dp_tiles_game_str_dp_suffix_id_c318 | Localized logical ID0x138f: DP. | 080dc238(18:13051) |
| 080dc31c / 0x02006ed0 | REF_ADD / gFontJpCtx | render_pack_total_dp_tiles_font_jp_ctx_c31c | Shared font and line-buffer context: dimensions, source and rendering flags. | 080dc276(18:13078) |
| 080dc320 / 0x09e5f854 | REF_PRESERVE / font_jp_base_table | render_pack_total_dp_tiles_font_jp_base_table_c320 | Font-base pointers selected by configured context mode bits. | 080dc294(18:13093) |
| 080dc324 / 0x00008108 | EQ / PACK_TEXT_OUTLINE_PARAM | render_pack_total_dp_tiles_pack_text_outline_param_c324 | Packed glyph parameter0x8108: outline bit15 set and color8; bit8 is kept without assigning an unproved font index. | 080dc2aa(18:13104) |
| 080dc328 / 0x00000107 | EQ / PACK_TEXT_FOREGROUND_PARAM | render_pack_total_dp_tiles_pack_text_foreground_param_c328 | Plain packed glyph parameter0x0107: color7, bit15 clear; keep bit8 without assigning an unproved font-index meaning. | 080dc2b8(18:13110) |
| 080dc3a8 / 0x06010000 | REF_ADD / OBJ_TILE_VRAM_BASE | load_pack_new_badge_obj_tiles_obj_tile_vram_base_c3a8 | OBJ character base; tile index multiplied by32 with no local range clamp. | 080dc37e(18:13224) |
| 080dc3ac / 0x09ce822c | REF_ADD / pack_ui_obj_tile_resource_ptrs | load_pack_new_badge_obj_tiles_pack_ui_obj_tile_resource_ptrs_c3ac | Shared OBJ tile-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc382(18:13226) |
| 080dc3b0 / 0x05000200 | REF_ADD / OBJ_PALRAM_BASE | load_pack_new_badge_obj_tiles_obj_palram_base_c3b0 | OBJ palette base; valid bank index multiplied by32 bytes. | 080dc394(18:13234) |
| 080dc3b4 / 0x09ce824c | REF_ADD / pack_ui_obj_palette_resource_ptrs | load_pack_new_badge_obj_tiles_pack_ui_obj_palette_resource_ptrs_c3b4 | Shared OBJ palette-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc398(18:13236) |
| 080dc3e8 / 0x06010000 | REF_ADD / OBJ_TILE_VRAM_BASE | load_pack_paging_arrow_obj_tiles_obj_tile_vram_base_c3e8 | OBJ character base; tile index multiplied by32 with no local range clamp. | 080dc3be(18:13265) |
| 080dc3ec / 0x09ce822c | REF_ADD / pack_ui_obj_tile_resource_ptrs | load_pack_paging_arrow_obj_tiles_pack_ui_obj_tile_resource_ptrs_c3ec | Shared OBJ tile-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc3c2(18:13267) |
| 080dc3f0 / 0x05000200 | REF_ADD / OBJ_PALRAM_BASE | load_pack_paging_arrow_obj_tiles_obj_palram_base_c3f0 | OBJ palette base; valid bank index multiplied by32 bytes. | 080dc3d4(18:13275) |
| 080dc3f4 / 0x09ce824c | REF_ADD / pack_ui_obj_palette_resource_ptrs | load_pack_paging_arrow_obj_tiles_pack_ui_obj_palette_resource_ptrs_c3f4 | Shared OBJ palette-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc3d8(18:13277) |
| 080dc428 / 0x06010000 | REF_ADD / OBJ_TILE_VRAM_BASE | load_pack_ok_marker_obj_tiles_obj_tile_vram_base_c428 | OBJ character base; tile index multiplied by32 with no local range clamp. | 080dc3fe(18:13306) |
| 080dc42c / 0x09ce822c | REF_ADD / pack_ui_obj_tile_resource_ptrs | load_pack_ok_marker_obj_tiles_pack_ui_obj_tile_resource_ptrs_c42c | Shared OBJ tile-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc402(18:13308) |
| 080dc430 / 0x05000200 | REF_ADD / OBJ_PALRAM_BASE | load_pack_ok_marker_obj_tiles_obj_palram_base_c430 | OBJ palette base; valid bank index multiplied by32 bytes. | 080dc414(18:13316) |
| 080dc434 / 0x09ce824c | REF_ADD / pack_ui_obj_palette_resource_ptrs | load_pack_ok_marker_obj_tiles_pack_ui_obj_palette_resource_ptrs_c434 | Shared OBJ palette-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc418(18:13318) |
| 080dc47c / 0x09ce822c | REF_ADD / pack_ui_obj_tile_resource_ptrs | load_pack_r_button_hint_obj_tiles_pack_ui_obj_tile_resource_ptrs_c47c | Shared OBJ tile-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc43e(18:13348) |
| 080dc480 / 0x06010000 | REF_ADD / OBJ_TILE_VRAM_BASE | load_pack_r_button_hint_obj_tiles_obj_tile_vram_base_c480 | OBJ character base; tile index multiplied by32 with no local range clamp. | 080dc446(18:13353) |
| 080dc484 / 0x05000200 | REF_ADD / OBJ_PALRAM_BASE | load_pack_r_button_hint_obj_tiles_obj_palram_base_c484 | OBJ palette base; valid bank index multiplied by32 bytes. | 080dc466(18:13368) |
| 080dc488 / 0x09ce824c | REF_ADD / pack_ui_obj_palette_resource_ptrs | load_pack_r_button_hint_obj_tiles_pack_ui_obj_palette_resource_ptrs_c488 | Shared OBJ palette-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc46a(18:13370) |
| 080dc4e8 / 0x09ce826c | REF_ADD / pack_ui_obj_pattern_resource_ptrs | init_pack_card_slot_aob_from_ptn_pack_ui_obj_pattern_resource_ptrs_c4e8 | Eight fields: seven zero values and field7 pointing to PTN/ANM resource09ceb210; label only the base. | 080dc4b6(18:13427) |
| 080dc524 / 0x06010000 | REF_ADD / OBJ_TILE_VRAM_BASE | write_pack_card_tile_rows_to_obj_vram_obj_tile_vram_base_c524 | OBJ character base; tile index multiplied by32 with no local range clamp. | 080dc4f4(18:13468) |
| 080dc528 / 0x09ce822c | REF_ADD / pack_ui_obj_tile_resource_ptrs | write_pack_card_tile_rows_to_obj_vram_pack_ui_obj_tile_resource_ptrs_c528 | Shared OBJ tile-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc4f8(18:13470) |
| 080dc52c / 0x05000200 | REF_ADD / OBJ_PALRAM_BASE | write_pack_card_tile_rows_to_obj_vram_obj_palram_base_c52c | OBJ palette base; valid bank index multiplied by32 bytes. | 080dc50e(18:13480) |
| 080dc530 / 0x09ce824c | REF_ADD / pack_ui_obj_palette_resource_ptrs | write_pack_card_tile_rows_to_obj_vram_pack_ui_obj_palette_resource_ptrs_c530 | Shared OBJ palette-resource pointer array; current loaders use fields2/3/4/5/7. | 080dc512(18:13482) |
| 080dc5e0 / 0x02006ed0 | REF_ADD / gFontJpCtx | render_pack_centered_label_tiles_font_jp_ctx_c5e0 | Shared font and line-buffer context: dimensions, source and rendering flags. | 080dc584(18:13548) |
| 080dc5e4 / 0x09e5f854 | REF_PRESERVE / font_jp_base_table | render_pack_centered_label_tiles_font_jp_base_table_c5e4 | Font-base pointers selected by configured context mode bits. | 080dc5a2(18:13563) |
| 080dc5e8 / 0x00000107 | EQ / PACK_TEXT_FOREGROUND_PARAM | render_pack_centered_label_tiles_pack_text_foreground_param_c5e8 | Plain packed glyph parameter0x0107: color7, bit15 clear; keep bit8 without assigning an unproved font-index meaning. | 080dc5c6(18:13580) |
| 080dc604 / 0x05000200 | REF_ADD / OBJ_PALRAM_BASE | copy_pack_card_palette_to_obj_pal_obj_palram_base_c604 | OBJ palette base; valid bank index multiplied by32 bytes. | 080dc5f4(18:13611) |
| 080dc608 / 0x09ccd290 | REF_ADD / name_o_palette_data | copy_pack_card_palette_to_obj_pal_name_o_palette_data_c608 | Sixteen RGB555 base colors for the shared pack-text palette. | 080dc5f8(18:13613) |
| 080dc64c / 0x06010000 | REF_ADD / OBJ_TILE_VRAM_BASE | render_pack_details_label_obj_tiles_obj_tile_vram_base_c64c | OBJ character base; tile index multiplied by32 with no local range clamp. | 080dc612(18:13642) |
| 080dc650 / 0x000013f8 | EQ / GAME_STR_PACK_DETAILS_ID | render_pack_details_label_obj_tiles_game_str_pack_details_id_c650 | Localized logical ID0x13f8: Pack details; existing string-domain equate. | 080dc616(18:13644) |
| 080dc654 / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | render_pack_details_label_obj_tiles_game_str_pointer_table_c654 | Six-language relative string offsets indexed by remapped logical ID and language. | 080dc61c(18:13646) |
| 080dc658 / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_details_label_obj_tiles_ewram_base_c658 | EWRAM physical base used with separate settings/DP offsets. | 080dc628(18:13652) |
| 080dc65c / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_details_label_obj_tiles_gsettings_offset_c65c | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dc62a(18:13653) |
| 080dc660 / 0x09db9c10 | REF_PRESERVE / game_str_ja | render_pack_details_label_obj_tiles_game_str_ja_c660 | Common base added to relative six-language game-string offsets. | 080dc63c(18:13662) |
| 080dc6a4 / 0x06010000 | REF_ADD / OBJ_TILE_VRAM_BASE | render_pack_price_label_obj_tiles_obj_tile_vram_base_c6a4 | OBJ character base; tile index multiplied by32 with no local range clamp. | 080dc66a(18:13701) |
| 080dc6a8 / 0x000013f9 | EQ / GAME_STR_PACK_PRICE_FORMAT_ID | render_pack_price_label_obj_tiles_game_str_pack_price_format_id_c6a8 | Localized logical ID0x13f9: English format %dDP/pack; the direct label wrapper renders its raw template. | 080dc66e(18:13703) |
| 080dc6ac / 0x08000f40 | REF_PRESERVE / game_str_pointer_table | render_pack_price_label_obj_tiles_game_str_pointer_table_c6ac | Six-language relative string offsets indexed by remapped logical ID and language. | 080dc674(18:13705) |
| 080dc6b0 / 0x02000000 | REF_ADD / EWRAM_BASE | render_pack_price_label_obj_tiles_ewram_base_c6b0 | EWRAM physical base used with separate settings/DP offsets. | 080dc680(18:13711) |
| 080dc6b4 / 0x00006c2c | EQ / GSETTINGS_OFFSET | render_pack_price_label_obj_tiles_gsettings_offset_c6b4 | Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. | 080dc682(18:13712) |
| 080dc6b8 / 0x09db9c10 | REF_PRESERVE / game_str_ja | render_pack_price_label_obj_tiles_game_str_ja_c6b8 | Common base added to relative six-language game-string offsets. | 080dc694(18:13721) |

## 目标/边界

| 地址 | before | after | dtype |
| --- | --- | --- | --- |
| 0600c000 | DAT_0600c000 | vram_bg_charblock3_base | KEEP |
| 0600c020 | DAT_0600c020 | vram_bg_charblock3_first_data_tile | KEEP |
| 0600f800 | DAT_0600f800 | vram_bg_screenblock31_base | KEEP |
| 09ce826c | EMPTY | pack_ui_obj_pattern_resource_ptrs | KEEP |
| 09e49538 | DAT_09e49538 | pack_card_name_color_mask | KEEP |

953A独立DEFAULT原ID/名/type/READ核心及Main完整KEEP;Tiny仅incoming[0].source_function.name由render_pack_card_name_to_sprite投影render_pack_card_name_tiles(owner entry080dbcfc/id6908保持),其它字段/键/顺序/multiplicity全KEEP.8288 Main/Tiny完整KEEP;R7其它14头Native None不转型.52DATA新USER_DEFINED/operand0/primaryTrue;32已有DATA所有核心与multiplicity保持.30typed source-primary投影,0typed target变更;2320边拓扑不变.

## 常量定义/复用

| 名/值 | inc | 策略与说明 |
| --- | --- | --- |
| PACK_TEXT_FOREGROUND_PARAM / 0x00000107 | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| CARD_MEDIUM_FRAME_LAST_HALFWORD_INDEX / 0x000002ff | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| PACK_BANNER_LAST_HALFWORD_INDEX / 0x000003ff | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| GAME_STR_DP_SUFFIX_ID / 0x0000138f | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| GAME_STR_PACK_COLLECTED_PERCENT_FORMAT_ID / 0x000013ee | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| GAME_STR_TOTAL_LABEL_ID / 0x000013ef | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| GAME_STR_PACK_EXCHANGE_LIMIT_WARNING_ID / 0x000013f5 | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| GAME_STR_PACK_PRICE_FORMAT_ID / 0x000013f9 | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| PACK_PURCHASE_CARD_TOTAL_LIMIT / 0x00005fff | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| MONEY_DP_EWRAM_OFFSET / 0x00006c38 | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| PACK_TEXT_OUTLINE_PARAM / 0x00008108 | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| PACK_DP_DISPLAY_MAX / 0x05f5e0ff | constants/card_info.inc | NEW: No same-value alias shares this consumer domain; card IDs, hardware flags, masks and structure offsets are unrelated domains. |
| GAME_STR_PACK_DETAILS_ID / 0x000013f8 | constants/card_info.inc | REUSE: Localized logical ID0x13f8: Pack details; existing string-domain equate. |
| BANLIST_PASS_BG3CNT_VAL / 0x00001f0f | constants/name_input.inc | REUSE: BG3CNT priority3, charblock3, 4bpp, screenblock31, 256x256; reuse the same register-field-domain equate. |
| GSETTINGS_OFFSET / 0x00006c2c | constants/name_input.inc | REUSE: Offset from EWRAM_BASE to settings; first byte low3 bits select text/charset. |
| BGR555_WHITE / 0x00007fff | constants/duel_field.inc | REUSE: RGB555 white for palette color13; not a bit mask in this consumer. |
| PACK_SAVING_TEXT_DIMENSIONS / 0x0010001e | constants/card_info.inc | REUSE: text_overlay_create packed dimensions: low16 width30, high16 height16. |

6817constants AST全部解析;12new名字由完整2724native Equate字典缺键证明.119source/124newUSER/170comments/dtype0/newDEFAULT0/odd0独立计数.既有92manual和429pins顺序/tuple保持;66ANALYSIS/CAMP2独立分栏恢复.
