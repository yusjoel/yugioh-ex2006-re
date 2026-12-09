# Refine Proposal: F20-Seg-3 [080eb1f4..080ec2d0)

## 段测绘

路线图 §五 的 Seg-3 为 `[0x080eb1f4,0x080ec2d0)`，共 4,316 B。盘点为 29 个既有函数、192 个 word、119 个原生 DEFAULT 主标签字槽、73 个既有 USER 字槽及 22 处 2 B 结构化对齐。按源码机器字节注释和对齐重建段内全部字节，逐字节与原 ROM 相等。 [F20 路线图](20_anim_jp_tileblit.md)

原生只读 `native-before.json` SHA256 为 `b336e38b2da908dec00b20fef9fadcbdae0d8ca5198fb5e9740709cc3fd82fc6`，`function-context-before.json` SHA256 为 `6b004cab276998f65a8b4442a972bf6723fe83396552c9472ce25a865a1f5755`，均位于 `output/ghidra-runs/F20-Seg-3/`。

| 入口 | 既有原生函数名 | 入口指令汇编行 |
|---|---|---:|
|080eb1f4|get_anim_sequence_ptr_by_index|4256|
|080eb23c|parse_ncgr_char_data|4296|
|080eb2e8|fixup_char_block_data_ptr|4387|
|080eb344|load_ncgr_char_data_block|4454|
|080eb3f0|find_ncgr_char_pos_block|4551|
|080eb494|fixup_ncgr_char_data_ptr|4643|
|080eb4d4|dump_nclr_palette_entries|4685|
|080eb54c|load_nclr_pltt_data|4746|
|080eb5ec|load_nclr_pcmp_block|4846|
|080eb68c|fixup_pcmp_cmpinfo_data_ptr|4934|
|080eb6b4|relocate_ncl_pltt_data_ptr|4957|
|080eb6dc|get_nob_cell_data_offset|4980|
|080eb718|relocate_nob_exdata_block_ptrs|5015|
|080eb744|load_ncer_cell_bank|5039|
|080eb7f0|get_nob_cell_data_ptr|5130|
|080eb838|relocate_nob_cell_bank_ptrs|5173|
|080eb8a8|set_nob_cell_position|5233|
|080eb8e4|set_nob_cell_frame_idx|5267|
|080eb918|set_srt_ctrl_translate|5297|
|080eb94c|bind_srt_ctrl_data|5327|
|080eb978|init_srt_ctrl_state|5351|
|080eb9d0|init_blend_param_from_srt_src|5397|
|080eba7c|init_blend_param_from_srt_dst|5483|
|080ebb38|init_lang_select_vram_and_regs|5587|
|080ebbf4|render_lang_select_tiles_and_text|5684|
|080ebe98|write_lang_select_oam_entries|6032|
|080ebfb8|enter_language_selection_page|6173|
|080ec200|init_lang_select_vram_and_regs|6489|
|080ec294|upload_icon_tile_and_palette_by_slot|6573|

## 数据块分类

段内原始 `ROM_INCBIN` / `.byte` 为 0。保留 22 处已结构化零对齐，各 2 B。对齐起址 `080eb2b6,080eb336,080eb3be,080eb4c6,080eb716,080eb73a,080eb7be,080eb836,080eb85e,080eb8a6,080eb8da,080eb90e,080eb942,080ebaf6,080ebbbe,080ebcae,080ebd3e,080ebf96,080ebffe,080ec1de,080ec1fe,080ec26e`，整 ROM 对 44 个字节地址及 OR1 去重扫证为 0。R4 重分类为 0，§5.1 新登记为 0。按原模式独立扫描 25 个模块的 441,998 个 Thumb 半字和 375 条 ARM 指令，直接分支、PC 相对读取区间和 ADR 无一命中对齐或下列四处 R7。补充原生库存 `supplemental-before.json` SHA256 为 `da79e74b3accee36136f11ae772aaed9177a0ca175f6b4bc12fd2042dd000fdc`，证实 44 个对齐字节无原生入引用、符号、指令和数据定义。

四处 R7 切割限于本段现有消费者指向的段外 ROM 数据。每个候选区间扫描全部字节地址的 raw 及 OR1，去重后只有下列九个物理命中。R7 的 Thumb 位命中为 0，目标均为偶地址。

| 旧片段范围 | 结构 | 整 ROM 物理命中 |
|---|---|---|
|[09e4c736,09e4c744)|`pAnimBank` 断言及对齐|09e4c738 ← 080eb228|
|[09e4d92c,09e4d968)|调色板 dump 横幅、换行、单色格式及对齐|09e4d92c ← 080eb540; 09e4d95c ← 080eb544; 09e4d960 ← 080eb548|
|[09e4e937,09e4e93c)|SRT 类型不支持的断言表达式 `0` 及对齐|09e4e938 ← 080eb8e0, 080eb914, 080eb948|
|[09e5ee34,09e5eeac)|六格 packed XY 原点和六行四格方向表|09e5ee34 ← 080ebfa4; 09e5ee4c ← 080ec158|

## R1–R3 槽计划

119 个旧自动名槽采用 42 个 EQ_NEW（29 个新常量定义）、12 个 EQ_REUSE（六个已有汇编常量）、38 个 REF_ADD、26 个 REF_REUSE、1 个 REF_THUMB。REF_ADD 在槽操作数 0 添加 primary USER_DEFINED DATA。REF_REUSE 保留原有操作数 0 primary DATA 的 target、source 和身份。所有槽均保留原 Thumb 读槽边、字节及既有数据类型。所有新槽主标签设为 USER_DEFINED。各值和消费 PC 见表。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080eb228|DAT_080eb228|09e4c738|REF_ADD|09e4c738|assert_panimbank|nan_bank_sequence_assert_nonnull_b228|080eb202|The NAN loader and its header assert that pAnimBank is non-null.|
|080eb2c4|DAT_080eb2c4|4e434752|EQ_NEW|-|G2D_NCGR_FILE_SIGNATURE|ncgr_file_signature_b2c4|080eb26a|NCGR file signature. Bytes in ROM are RGCN.|
|080eb2d0|DAT_080eb2d0|43484152|EQ_NEW|-|G2D_CHAR_BLOCK_SIGNATURE|ncgr_character_block_signature_b2d0|080eb2a4|CHAR block signature. Bytes in ROM are RAHC.|
|080eb3cc|DAT_080eb3cc|4e434752|EQ_NEW|-|G2D_NCGR_FILE_SIGNATURE|ncgr_file_signature_b3cc|080eb372|NCGR file signature. Bytes in ROM are RGCN.|
|080eb3d8|DAT_080eb3d8|43484152|EQ_NEW|-|G2D_CHAR_BLOCK_SIGNATURE|ncgr_character_block_signature_b3d8|080eb3ac|CHAR block signature. Bytes in ROM are RAHC.|
|080eb474|DAT_080eb474|4e434752|EQ_NEW|-|G2D_NCGR_FILE_SIGNATURE|ncgr_file_signature_b474|080eb41e|NCGR file signature. Bytes in ROM are RGCN.|
|080eb47c|DAT_080eb47c|00000101|EQ_NEW|-|G2D_NCGR_CPOS_MIN_VERSION|ncgr_cpos_min_version_b47c|080eb43c|Minimum NCGR version 1.1 for the character position data.|
|080eb484|DAT_080eb484|43504f53|EQ_NEW|-|G2D_CPOS_BLOCK_SIGNATURE|ncgr_cpos_block_signature_b484|080eb456|CPOS character position block signature. Bytes in ROM are SOPC.|
|080eb540|DAT_080eb540|09e4d92c|REF_ADD|09e4d92c|nclr_palette_dump_banner|nclr_dump_banner_ptr_b540|080eb4fc,080eb528|Diagnostic palette banner printed before and after the palette entries.|
|080eb544|DAT_080eb544|09e4d95c|REF_ADD|09e4d95c|nclr_palette_dump_newline|nclr_dump_newline_ptr_b544|080eb50c|Diagnostic line break before each set of 16 colors.|
|080eb548|DAT_080eb548|09e4d960|REF_ADD|09e4d960|nclr_palette_dump_color_fmt|nclr_dump_color_fmt_ptr_b548|080eb518|Diagnostic format string for one 16-bit color.|
|080eb5c4|DAT_080eb5c4|4e434c52|EQ_NEW|-|G2D_NCLR_FILE_SIGNATURE|nclr_file_signature_b5c4|080eb574|NCLR file signature. Bytes in ROM are RLCN.|
|080eb5c8|DAT_080eb5c8|4e435052|EQ_NEW|-|G2D_NCPR_FILE_SIGNATURE|ncpr_file_signature_b5c8|080eb57a|NCPR alternate palette-file signature. Bytes in ROM are RPCN.|
|080eb5d4|DAT_080eb5d4|504c5454|EQ_NEW|-|G2D_PLTT_BLOCK_SIGNATURE|nclr_palette_block_signature_b5d4|080eb5a6|PLTT palette block signature. Bytes in ROM are TTLP.|
|080eb664|DAT_080eb664|4e434c52|EQ_NEW|-|G2D_NCLR_FILE_SIGNATURE|nclr_file_signature_b664|080eb614|NCLR file signature. Bytes in ROM are RLCN.|
|080eb668|DAT_080eb668|4e435052|EQ_NEW|-|G2D_NCPR_FILE_SIGNATURE|ncpr_file_signature_b668|080eb61a|NCPR alternate palette-file signature. Bytes in ROM are RPCN.|
|080eb674|DAT_080eb674|50434d50|EQ_NEW|-|G2D_PCMP_BLOCK_SIGNATURE|nclr_compression_block_signature_b674|080eb646|PCMP palette compression block signature. Bytes in ROM are PMCP.|
|080eb7cc|DAT_080eb7cc|4e434552|EQ_NEW|-|G2D_NCER_FILE_SIGNATURE|ncer_file_signature_b7cc|080eb772|NCER file signature. Bytes in ROM are RECN.|
|080eb7d8|DAT_080eb7d8|4345424b|EQ_NEW|-|G2D_CBEK_BLOCK_SIGNATURE|ncer_cell_bank_block_signature_b7d8|080eb7ac|CBEK cell bank block signature. Bytes in ROM are KEBC.|
|080eb8e0|DAT_080eb8e0|09e4e938|REF_ADD|09e4e938|srt_invalid_type_assert_zero|srt_translation_invalid_type_assert_ptr_b8e0|080eb8ca|SRT translation rejects other controller types with expression 0.|
|080eb914|DAT_080eb914|09e4e938|REF_ADD|09e4e938|srt_invalid_type_assert_zero|srt_rotation_invalid_type_assert_ptr_b914|080eb900|SRT rotation rejects other controller types with expression 0.|
|080eb948|DAT_080eb948|09e4e938|REF_ADD|09e4e938|srt_invalid_type_assert_zero|srt_scale_invalid_type_assert_ptr_b948|080eb932|SRT scale rejects other controller types with expression 0.|
|080eb9cc|DAT_080eb9cc|0100000c|EQ_NEW|-|SRT_CTRL_CPU_SET_CLEAR|srt_initial_data_cpu_set_control_b9cc|080eb9a8|BIOS CpuSet fixed-source 16-bit fill of 12 halfwords, starting at pCtrl+4.|
|080eba78|DAT_080eba78|09e399d0|REF_ADD|09e399d0|trig_table|srt_mtx22_trig_table_ptr_ba78|080eba1e|Read signed sine and cosine samples at angle and angle+0x40.|
|080ebb08|DAT_080ebb08|09e399d0|REF_ADD|09e399d0|trig_table|srt_mtx22_trig_table_ptr_bb08|080ebab4|Read signed sine and cosine samples at angle and angle+0x40.|
|080ebb28|PTR_BG3VOFS_080ebb28|0400001e|REF_REUSE|0400001e|BG3VOFS|lang_select_scroll_bg3_vofs_reg_bb28|080ebb14|Vertical BG3 scroll receives the frame counter divided by two.|
|080ebb2c|PTR_gPrng_080ebb2c|03000040|REF_REUSE|03000040|gPrng|lang_select_scroll_frame_state_ptr_bb2c|080ebb16|Base of the per-frame counter read by the BG3 scroll callback.|
|080ebb30|DAT_080ebb30|0000020e|EQ_NEW|-|GPRNG_FRAME_COUNTER_OFFSET|lang_select_scroll_frame_counter_off_bb30|080ebb18|Offset of the halfword frame counter read by the scroll callback.|
|080ebb34|PTR_BG3HOFS_080ebb34|0400001c|REF_REUSE|0400001c|BG3HOFS|lang_select_scroll_bg3_hofs_reg_bb34|080ebb22|Horizontal BG3 scroll receives the frame counter divided by two.|
|080ebbc0|PTR_gPrng_080ebbc0|03000040|REF_REUSE|03000040|gPrng|display_init_frame_state_ptr_bbc0|080ebb3a|Base of the display mode halfword at gPrng+0x174.|
|080ebbc4|PTR_gVijaState_080ebbc4|02029eb0|REF_REUSE|02029eb0|gVijaState|display_init_vija_state_ptr_bbc4|080ebb4e|State argument to reset_display_and_obj_vram.|
|080ebbc8|PTR_DAT_080ebbc8|0202a2c0|REF_REUSE|0202a2c0|gMenuTextTileBuffer|display_init_text_tile_buffer_ptr_bbc8|080ebb54|Menu tile-buffer pointer installed in gFontJpCtx by the display initializer.|
|080ebbcc|PTR_DAT_080ebbcc|020297e0|REF_REUSE|020297e0|gLangSelectState|lang_select_page_state_ptr_bbcc|080ebb5a|Language choice in bits 5..8 and cursor visibility in bit 14.|
|080ebbd0|PTR_EWRAM_BASE_080ebbd0|02000000|REF_REUSE|02000000|EWRAM_BASE|lang_select_settings_ewram_base_bbd0|080ebb5c|EWRAM base used with GSETTINGS_OFFSET to read the active language.|
|080ebbd4|DAT_080ebbd4|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lang_select_settings_off_bbd4|080ebb5e|Offset of gSettings from EWRAM_BASE.|
|080ebbd8|DAT_080ebbd8|fffffe1f|EQ_NEW|-|LANG_SELECT_INDEX_CLEAR_MASK|lang_select_index_clear_mask_bbd8|080ebb68|Clear language-selection bits 5..8 in the packed state halfword.|
|080ebbdc|PTR_BG0CNT_080ebbdc|04000008|REF_REUSE|04000008|BG0CNT|display_init_bg_control_regs_bbdc|080ebb72|BG0CNT base of the four consecutive BG control registers.|
|080ebbe0|DAT_080ebbe0|00000105|EQ_NEW|-|DISPLAY_INIT_BG1CNT|display_init_bg1_control_bbe0|080ebb7a|BG1CNT value shared by the mode 1 and mode 0x11 initializers.|
|080ebbe4|DAT_080ebbe4|00000206|EQ_NEW|-|DISPLAY_INIT_BG2CNT|display_init_bg2_control_bbe4|080ebb82|BG2CNT value shared by the mode 1 and mode 0x11 initializers.|
|080ebbe8|DAT_080ebbe8|00000307|EQ_NEW|-|DISPLAY_INIT_BG3CNT|display_init_bg3_control_bbe8|080ebb8a|BG3CNT value shared by the mode 1 and mode 0x11 initializers.|
|080ebbec|DAT_080ebbec|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|display_init_bg_char_vram_ptr_bbec|080ebb98|BG character VRAM clear destination at VRAM+0x4000.|
|080ebbf0|DAT_080ebbf0|06010000|EQ_REUSE|-|OBJ_TILE_VRAM_BASE|lang_display_obj_tile_vram_ptr_bbf0|080ebbb0|Base of OBJ tile VRAM, cleared before loading language screen graphics.|
|080ebcb0|DAT_080ebcb0|080000ae|REF_ADD|080000ae|ROM_REGION_CODE_ADDR|lang_select_region_code_ptr_bcb0|080ebbfe|The high byte of the game-code halfword selects the first BG bundle.|
|080ebcb4|DAT_080ebcb4|0800b588|REF_REUSE|0800b588|lang_select_gfx_1|lang_select_default_bg_bundle_ptr_bcb4|080ebc04|Default tile, palette, and map bundle for the first BG load.|
|080ebcb8|DAT_080ebcb8|0800aa10|REF_REUSE|0800aa10|lang_select_gfx_0|lang_select_region_e_bg_bundle_ptr_bcb8|080ebc0a|Tile, palette, and map bundle selected for the E region byte.|
|080ebcbc|DAT_080ebcbc|0800c240|REF_REUSE|0800c240|lang_select_gfx_2|lang_select_second_bg_bundle_ptr_bcbc|080ebc1a|Tile, palette, and map bundle for the second BG load.|
|080ebcc0|DAT_080ebcc0|0800cd18|REF_REUSE|0800cd18|lang_select_gfx_3|lang_select_third_bg_bundle_ptr_bcc0|080ebc28|Tile, palette, and map bundle for the third BG load.|
|080ebcc4|DAT_080ebcc4|06010000|EQ_REUSE|-|OBJ_TILE_VRAM_BASE|lang_display_obj_tile_vram_ptr_bcc4|080ebc32|Base of OBJ tile VRAM, cleared before loading language screen graphics.|
|080ebcc8|DAT_080ebcc8|05000220|EQ_REUSE|-|OBJ_PAL_SLOT_1|lang_select_obj_palette_destination_bcc8|080ebc3c|Destination of the 0x20-byte language screen OBJ palette copy.|
|080ebccc|DAT_080ebccc|0800dd90|REF_REUSE|0800dd90|lang_select_palette|lang_select_obj_palette_ptr_bccc|080ebc3e|Source of the 0x20-byte language screen OBJ palette copy.|
|080ebcd0|DAT_080ebcd0|06010800|EQ_NEW|-|LANG_SELECT_EXTRA_OBJ_TILE_VRAM|lang_select_extra_obj_tile_destination_bcd0|080ebc46|OBJ tile VRAM destination of the 0x2000-byte extra-tile copy.|
|080ebcd4|DAT_080ebcd4|0800ddb0|REF_REUSE|0800ddb0|lang_select_extra_tiles|lang_select_extra_obj_tile_ptr_bcd4|080ebc48|Source of 0x2000 bytes of additional language screen OBJ tiles.|
|080ebcd8|DAT_080ebcd8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|lang_select_font_ctx_ptr_bcd8|080ebc5a|Font context modified before rendering the title.|
|080ebcdc|DAT_080ebcdc|02000000|REF_ADD|02000000|EWRAM_BASE|lang_select_settings_ewram_base_bcdc|080ebc5c|EWRAM base used with GSETTINGS_OFFSET to read the active language.|
|080ebce0|DAT_080ebce0|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lang_select_settings_off_bce0|080ebc5e|Offset of gSettings from EWRAM_BASE.|
|080ebce4|PTR_font_jp_base_table_080ebce4|09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lang_select_font_base_table_ptr_bce4|080ebc7c|Font dispatch table indexed by the low two context flags.|
|080ebce8|DAT_080ebce8|09dbff7a|REF_ADD|09dbff7a|game_str_ja_0866|lang_select_title_ja_ptr_bce8|080ebca2|Japanese Language Selection title and base for the Spanish title offset.|
|080ebcec|DAT_080ebcec|0003ab22|EQ_NEW|-|LANG_SELECT_TITLE_ES_DELTA|lang_select_title_es_delta_bcec|080ebca8|Add to the Japanese title address to reach the Spanish title.|
|080ebcf4|DAT_080ebcf4|09deeed2|REF_ADD|09deeed2|game_str_it_0866|lang_select_title_it_ptr_bcf4|080ebcf0|Italian Language Selection title.|
|080ebcfc|DAT_080ebcfc|09de2a1c|REF_ADD|09de2a1c|game_str_fr_0866|lang_select_title_fr_ptr_bcfc|080ebcf8|French Language Selection title.|
|080ebd04|DAT_080ebd04|09dd6692|REF_ADD|09dd6692|game_str_de_0866|lang_select_title_de_ptr_bd04|080ebd00|German Language Selection title.|
|080ebd40|DAT_080ebd40|09dcad60|REF_ADD|09dcad60|game_str_en_0866|lang_select_title_en_ptr_bd40|080ebd08|English Language Selection title.|
|080ebd44|DAT_080ebd44|02000000|REF_ADD|02000000|EWRAM_BASE|lang_select_settings_ewram_base_bd44|080ebd16|EWRAM base used with GSETTINGS_OFFSET to read the active language.|
|080ebd48|DAT_080ebd48|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lang_select_settings_off_bd48|080ebd18|Offset of gSettings from EWRAM_BASE.|
|080ebd4c|DAT_080ebd4c|09dbff7a|REF_ADD|09dbff7a|game_str_ja_0866|lang_select_title_ja_ptr_bd4c|080ebd32|Japanese Language Selection title and base for the Spanish title offset.|
|080ebd50|DAT_080ebd50|0003ab22|EQ_NEW|-|LANG_SELECT_TITLE_ES_DELTA|lang_select_title_es_delta_bd50|080ebd38|Add to the Japanese title address to reach the Spanish title.|
|080ebd58|DAT_080ebd58|09deeed2|REF_ADD|09deeed2|game_str_it_0866|lang_select_title_it_ptr_bd58|080ebd54|Italian Language Selection title.|
|080ebd60|DAT_080ebd60|09de2a1c|REF_ADD|09de2a1c|game_str_fr_0866|lang_select_title_fr_ptr_bd60|080ebd5c|French Language Selection title.|
|080ebd68|DAT_080ebd68|09dd6692|REF_ADD|09dd6692|game_str_de_0866|lang_select_title_de_ptr_bd68|080ebd64|German Language Selection title.|
|080ebda0|DAT_080ebda0|09dcad60|REF_ADD|09dcad60|game_str_en_0866|lang_select_title_en_ptr_bda0|080ebd6c|English Language Selection title.|
|080ebda4|DAT_080ebda4|00008008|EQ_NEW|-|LANG_SELECT_TITLE_SHADOW_RENDER_PARAM|lang_select_title_shadow_render_param_bda4|080ebd72|Packed glyph-render argument for the first title pass.|
|080ebda8|DAT_080ebda8|02000000|REF_ADD|02000000|EWRAM_BASE|lang_select_settings_ewram_base_bda8|080ebd78|EWRAM base used with GSETTINGS_OFFSET to read the active language.|
|080ebdac|DAT_080ebdac|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lang_select_settings_off_bdac|080ebd7a|Offset of gSettings from EWRAM_BASE.|
|080ebdb0|DAT_080ebdb0|09dbff7a|REF_ADD|09dbff7a|game_str_ja_0866|lang_select_title_ja_ptr_bdb0|080ebd94|Japanese Language Selection title and base for the Spanish title offset.|
|080ebdb4|DAT_080ebdb4|0003ab22|EQ_NEW|-|LANG_SELECT_TITLE_ES_DELTA|lang_select_title_es_delta_bdb4|080ebd9a|Add to the Japanese title address to reach the Spanish title.|
|080ebdbc|DAT_080ebdbc|09deeed2|REF_ADD|09deeed2|game_str_it_0866|lang_select_title_it_ptr_bdbc|080ebdb8|Italian Language Selection title.|
|080ebdc4|DAT_080ebdc4|09de2a1c|REF_ADD|09de2a1c|game_str_fr_0866|lang_select_title_fr_ptr_bdc4|080ebdc0|French Language Selection title.|
|080ebdcc|DAT_080ebdcc|09dd6692|REF_ADD|09dd6692|game_str_de_0866|lang_select_title_de_ptr_bdcc|080ebdc8|German Language Selection title.|
|080ebe78|DAT_080ebe78|09dcad60|REF_ADD|09dcad60|game_str_en_0866|lang_select_title_en_ptr_be78|080ebdd0|English Language Selection title.|
|080ebe7c|DAT_080ebe7c|06010040|EQ_NEW|-|LANG_SELECT_TITLE_OBJ_TILE_VRAM|lang_select_title_obj_tiles_destination_be7c|080ebddc|OBJ tile VRAM destination of the completed title line buffer.|
|080ebe80|PTR_game_str_pointer_table_080ebe80|08000f40|REF_REUSE|08000f40|game_str_pointer_table|lang_select_game_string_offsets_ptr_be80|080ebdee|Six language offsets per row of the game string pointer table.|
|080ebe84|PTR_gSettings_080ebe84|02006c2c|REF_REUSE|02006c2c|gSettings|lang_select_option_text_settings_ptr_be84|080ebdf2|Low three bits select the language column for option strings.|
|080ebe88|PTR_game_str_ja_080ebe88|09db9c10|REF_REUSE|09db9c10|game_str_ja|lang_select_game_strings_rom_base_be88|080ebe20|Base added to the selected game string offset.|
|080ebe8c|DAT_080ebe8c|06010a00|EQ_NEW|-|LANG_SELECT_OPTIONS_OBJ_TILE_VRAM|lang_select_options_obj_tiles_destination_be8c|080ebe56|OBJ tile VRAM destination of the six option label lines.|
|080ebe90|PTR_gPrng_080ebe90|03000040|REF_REUSE|03000040|gPrng|lang_select_video_callback_owner_be90|080ebe5e|Owner of the per-frame callback pointer at gPrng+0x1f4.|
|080ebe94|DAT_080ebe94|080ebb15|REF_THUMB|080ebb15|update_lang_select_bg3_scroll + 1|lang_select_bg3_scroll_callback_ptr_be94|080ebe66|Thumb entry for the per-frame BG3 horizontal and vertical scroll update.|
|080ebf98|DAT_080ebf98|003c0020|EQ_NEW|-|LANG_SELECT_OPTION_CENTER_XY_ADD|lang_select_option_center_xy_add_bf98|080ebf0a|Add 32 to X and 60 to Y for the middle OBJ of an option label.|
|080ebf9c|DAT_080ebf9c|003c0040|EQ_NEW|-|LANG_SELECT_OPTION_RIGHT_XY_ADD|lang_select_option_right_xy_add_bf9c|080ebf16|Add 64 to X and 60 to Y for the right OBJ of an option label.|
|080ebfa0|DAT_080ebfa0|020297e0|REF_ADD|020297e0|gLangSelectState|lang_select_page_state_ptr_bfa0|080ebf36|Language choice in bits 5..8 and cursor visibility in bit 14.|
|080ebfa4|DAT_080ebfa4|09e5ee34|REF_ADD|09e5ee34|lang_select_cursor_positions|lang_select_cursor_positions_ptr_bfa4|080ebf42|Six packed XY positions indexed by the current selection.|
|080ebfa8|DAT_080ebfa8|00008080|EQ_REUSE|-|OAM_PACKED_TALL_16X32_ATTR|lang_select_cursor_tall_obj_attr_bfa8|080ebf68|Packed shape and size argument to write_obj_attr_packed for two 16-by-32 cursor OBJs.|
|080ebfac|DAT_080ebfac|00001448|EQ_NEW|-|LANG_SELECT_CURSOR_CENTER_OBJ_ATTR2|lang_select_cursor_center_obj_attr2_bfac|080ebf6a|Attr2 for the second cursor OBJ, tile 0x48, priority 1, palette 1.|
|080ebfb0|DAT_080ebfb0|00200040|EQ_NEW|-|LANG_SELECT_CURSOR_LOWER_XY_ADD|lang_select_cursor_lower_xy_add_bfb0|080ebf7e|Add 64 to X and 32 to Y for the lower 16-by-32 cursor OBJ.|
|080ebfb4|DAT_080ebfb4|000014c8|EQ_NEW|-|LANG_SELECT_CURSOR_LOWER_OBJ_ATTR2|lang_select_cursor_lower_obj_attr2_bfb4|080ebf82|Attr2 for the third cursor OBJ, tile 0xc8, priority 1, palette 1.|
|080ebfd8|PTR_gPrng_080ebfd8|03000040|REF_REUSE|03000040|gPrng|lang_select_page_frame_state_ptr_bfd8|080ebfba|Scene stage bits 6..13 in the halfword at gPrng+0x204.|
|080ec000|DAT_080ec000|020297e0|REF_ADD|020297e0|gLangSelectState|lang_select_page_state_ptr_c000|080ebff0|Language choice in bits 5..8 and cursor visibility in bit 14.|
|080ec058|DAT_080ec058|ffffc03f|EQ_NEW|-|LANG_SELECT_STAGE_CLEAR_MASK|lang_select_page_stage_clear_mask_c058|080ec032|Clear bits 6..13 of the packed language-page stage halfword at gPrng+0x204.|
|080ec05c|PTR_BLDCNT_080ec05c|04000050|REF_REUSE|04000050|BLDCNT|lang_select_blend_control_reg_c05c|080ec03a|Base of BLDCNT and the adjacent BLDALPHA register.|
|080ec060|DAT_080ec060|00001807|EQ_NEW|-|LANG_SELECT_BLDALPHA_INIT|lang_select_blend_alpha_init_c060|080ec046|Initial BLDALPHA coefficient register word, EVA 7 and EVB 24.|
|080ec064|DAT_080ec064|020297e0|REF_ADD|020297e0|gLangSelectState|lang_select_page_state_ptr_c064|080ec04c|Language choice in bits 5..8 and cursor visibility in bit 14.|
|080ec154|DAT_080ec154|020297e0|REF_ADD|020297e0|gLangSelectState|lang_select_page_state_ptr_c154|080ec082,080ec0b2,080ec0e4,080ec116,080ec146|Language choice in bits 5..8 and cursor visibility in bit 14.|
|080ec158|DAT_080ec158|09e5ee4c|REF_ADD|09e5ee4c|lang_select_navigation_table|lang_select_navigation_table_ptr_c158|080ec084,080ec0b4,080ec0e6,080ec118|Six rows of four u32 next choices in up, down, left, right order.|
|080ec15c|DAT_080ec15c|fffffe1f|EQ_NEW|-|LANG_SELECT_INDEX_CLEAR_MASK|lang_select_index_clear_mask_c15c|080ec098,080ec0ca,080ec0fc,080ec12e|Clear language-selection bits 5..8 in the packed state halfword.|
|080ec1b0|DAT_080ec1b0|020297e0|REF_ADD|020297e0|gLangSelectState|lang_select_page_state_ptr_c1b0|080ec16e|Language choice in bits 5..8 and cursor visibility in bit 14.|
|080ec1b4|DAT_080ec1b4|ffffc03f|EQ_NEW|-|LANG_SELECT_STAGE_CLEAR_MASK|lang_select_page_stage_clear_mask_c1b4|080ec1a4|Clear bits 6..13 of the packed language-page stage halfword at gPrng+0x204.|
|080ec1e0|DAT_080ec1e0|ffffc03f|EQ_NEW|-|LANG_SELECT_STAGE_CLEAR_MASK|lang_select_page_stage_clear_mask_c1e0|080ec1d4|Clear bits 6..13 of the packed language-page stage halfword at gPrng+0x204.|
|080ec270|DWORD_080ec270|03000040|REF_REUSE|03000040|gPrng|display_init_frame_state_ptr_c270|080ec202|Base of the display mode halfword at gPrng+0x174.|
|080ec274|DWORD_080ec274|02029eb0|REF_ADD|02029eb0|gVijaState|display_init_vija_state_ptr_c274|080ec216|State argument to reset_display_and_obj_vram.|
|080ec278|DWORD_080ec278|0202a2c0|REF_ADD|0202a2c0|gMenuTextTileBuffer|display_init_text_tile_buffer_ptr_c278|080ec21c|Menu tile-buffer pointer installed in gFontJpCtx by the display initializer.|
|080ec27c|DWORD_080ec27c|04000008|REF_REUSE|04000008|BG0CNT|display_init_bg_control_regs_c27c|080ec222|BG0CNT base of the four consecutive BG control registers.|
|080ec280|DWORD_080ec280|00000105|EQ_NEW|-|DISPLAY_INIT_BG1CNT|display_init_bg1_control_c280|080ec22a|BG1CNT value shared by the mode 1 and mode 0x11 initializers.|
|080ec284|DWORD_080ec284|00000206|EQ_NEW|-|DISPLAY_INIT_BG2CNT|display_init_bg2_control_c284|080ec232|BG2CNT value shared by the mode 1 and mode 0x11 initializers.|
|080ec288|DWORD_080ec288|00000307|EQ_NEW|-|DISPLAY_INIT_BG3CNT|display_init_bg3_control_c288|080ec23a|BG3CNT value shared by the mode 1 and mode 0x11 initializers.|
|080ec28c|DWORD_080ec28c|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|display_init_bg_char_vram_ptr_c28c|080ec248|BG character VRAM clear destination at VRAM+0x4000.|
|080ec290|DWORD_080ec290|06010000|EQ_REUSE|-|OBJ_TILE_VRAM_BASE|display_init_obj_tile_vram_ptr_c290|080ec260|Base of OBJ tile VRAM cleared by the mode 0x11 display initializer.|
|080ec2c0|DWORD_080ec2c0|05000240|EQ_REUSE|-|OBJ_PAL_ICON_BASE|icon_slot_palette_destination_c2c0|080ec298|Fixed OBJ palette destination for one 32-byte icon palette.|
|080ec2c4|DWORD_080ec2c4|09896290|REF_REUSE|09896290|icon_palettes_base|icon_slot_palette_table_ptr_c2c4|080ec29c|Source palette record at slot index times 0x20 bytes.|
|080ec2c8|DWORD_080ec2c8|06011000|EQ_NEW|-|ICON_SLOT_OBJ_TILE_VRAM_BASE|icon_slot_tiles_destination_c2c8|080ec2a6|Fixed OBJ tile VRAM destination for the 3 by 3 icon.|
|080ec2cc|DWORD_080ec2cc|0988cf30|REF_REUSE|0988cf30|icon_tiles_base|icon_slot_tiles_table_ptr_c2cc|080ec2ae|Source tile record at slot index times 0x120 bytes.|

### REF 目标主标签

下表的 14 个地址各建一个 USER_DEFINED LABEL 为主标签，读取旧主标签、引用和数据单元后预检。表列旧主标签是原生 DEFAULT 动态名。新标签接管主位，数据类型、已有引用的来源、目标和主次均保存。REF_ADD 给缺边槽补边，已有边保留。Ghidra 的用户标签落在列出的地址。R7 目标在 `asm/rom.s` 定义，标题文本目标复用生成的 `data/game-strings-*.s` 标签。

| 地址 | 旧 Ghidra 主标签 | 新 Ghidra 主标签 | 定义来源 |
|---|---|---|---|
|09e4c738|s_pAnimBank_09e4c738|assert_panimbank|本段 R7|
|09e4d92c|s_----------------_palette_-------_09e4d92c|nclr_palette_dump_banner|本段 R7|
|09e4d95c|DWORD_09e4d95c|nclr_palette_dump_newline|本段 R7|
|09e4d960|s_%04X_09e4d960|nclr_palette_dump_color_fmt|本段 R7|
|09e4e938|DWORD_09e4e938|srt_invalid_type_assert_zero|本段 R7|
|0202a2c0|DAT_0202a2c0|gMenuTextTileBuffer|新增 constants/ewram.inc|
|020297e0|DAT_020297e0|gLangSelectState|新增 constants/ewram.inc|
|09e5ee34|DWORD_09e5ee34|lang_select_cursor_positions|本段 R7|
|09e5ee4c|DWORD_09e5ee4c|lang_select_navigation_table|本段 R7|
|09dbff7a|DAT_09dbff7a|game_str_ja_0866|既有游戏文本标签|
|09dcad60|s_Language_Selection_09dcad60|game_str_en_0866|既有游戏文本标签|
|09dd6692|s_Sprachauswahl_09dd6692|game_str_de_0866|既有游戏文本标签|
|09de2a1c|DWORD_09de2a1c|game_str_fr_0866|既有游戏文本标签|
|09deeed2|s_Scelta_della_lingua_09deeed2|game_str_it_0866|既有游戏文本标签|

只有 `080ebbc8` 与 `080ebbcc` 同时存在 outgoing DATA 且目标旧主标签为 DEFAULT。两条原边保留。两个 EWRAM 目标原有全项目 6 条和 23 条 incoming。新主标签会影响整库中间导出的字面量拼写。跟踪源码的段外差异过滤只允许忽略相同机器注释和 u32 的两种符号新增解析，即 `0x0202a2c0 → gMenuTextTileBuffer` 和 `0x020297e0 → gLangSelectState`。若出现其它未列差异，核对变化来源后再落地。段外必要名称同步见直接调用清单。

REF_ADD 的既有 USER 目标复用当前主符号，无新增别名。地址 `080ebe94` 存储的是 Thumb 代码指针，原始值为 `080ebb15`。它是 `[gPrng+0x1f4]` 的每帧函数指针值，指向已反汇编的 `080ebb14..080ebb28`。仅在偶地址 `080ebb14` 的现有指令上创建 USER_DEFINED LABEL `update_lang_select_bg3_scroll`，保留指令模式和函数库存。槽 `080ebe94` 操作数 0 新增到原始奇地址 `080ebb15` 的 primary USER_DEFINED DATA，保留 Thumb 位。奇地址保留原有 `080ebe68→080ebb15` 的 ANALYSIS DATA 边和动态符号身份（ID `4611686018562571029`），无需显式写入奇地址符号。奇地址原显示名为 `LAB_080ebb14+1`，Ghidra 可根据新的偶地址标签重新派生显示名。原 ROM 全字节查找只有 `080ebe94` 内的奇值，偶值无物理命中。GNU 独立投影 `.word update_lang_select_bg3_scroll + 1`，复核偶地址符号和 +1 合成值。 [回调指令和 3 个槽](../../../asm/20_anim_jp_tileblit.s#L5557) [回调安装和返回](../../../asm/20_anim_jp_tileblit.s#L5985)

### 常量定义和复用

- `G2D_*_SIGNATURE` 共九个新定义写入已包含的 `constants/g2d_tags.inc`。类型字为 ROM 小端值，区分文件和块签名两组。源定义位于 NitroSystem 头，源分支及槽值见表。 [字符资源](../../../refs/NitroSystem/include/nnsys/g2d/fmt/g2d_Character_data.h) [调色板资源](../../../refs/NitroSystem/include/nnsys/g2d/fmt/g2d_Palette_data.h) [Cell 资源](../../../refs/NitroSystem/include/nnsys/g2d/fmt/g2d_Cell_data.h)
- 余下 20 个新定义写入 `constants/card_info.inc` 的连续 F20-Seg-3 小节。 `0x101` 在本段是 CPOS 文件最低版本，既有同值对象属于断言行号或 OBJ 参数。 `0x20e` 在本段是 IWRAM 帧计数偏移，既有同值 `CARD_TILE_PACK_MAP_PARAM` 是地图加载参数。模式 1 和模式 `0x11` 的两个显示初始化入口使用相同的 BG1CNT、BG2CNT 和 BG3CNT 值，分别以 `DISPLAY_INIT_BG1CNT`、`DISPLAY_INIT_BG2CNT` 和 `DISPLAY_INIT_BG3CNT` 表示两个入口共用的硬件配置。已有同值 `DUEL_FIELD_BGCNT*_INIT` 定义属于决斗场景。 `0xffffc03f` 清除本页 `gPrng+0x204` 的阶段字段，已有同值掩码标注其它字段或其它状态。0x8008 为语言标题渲染参数，旧同值对象属卡片说明或决斗 OBJ 用途。语言标题和附加图块的目的地址与卡片界面的已命名地址相同，本段用本场景用途命名。 [模式 1 初始化](../../../asm/20_anim_jp_tileblit.s#L5614) [模式 0x11 初始化](../../../asm/20_anim_jp_tileblit.s#L6504) [旧常量用途](../../../constants/duel_field.inc) [旧卡片常量](../../../constants/card_info.inc)
- 复用 `GSETTINGS_OFFSET`、`BG_CHAR_VRAM_CB2`、`OBJ_TILE_VRAM_BASE`、`OBJ_PAL_SLOT_1`、`OBJ_PAL_ICON_BASE` 和 `OAM_PACKED_TALL_16X32_ATTR`。PALRAM/VRAM 跨过导出器的指针解析域，使用 Ghidra 等值绑定表达已知地址常量。 `080ebfa8` 的 `0x8080` 经 `write_obj_attr_packed` 分解为 Attr0 的 `0x8000`（shape 2）和 Attr1 的 `0x8000`（size 2），表示 16×32 纵向 OBJ。 [设置偏移](../../../constants/name_input.inc#L18) [RAM 和 VRAM 常量](../../../constants/gba_mem.inc) [OBJ 调色板索引](../../../constants/duel_field.inc#L11) [既有 16×32 OBJ 常量](../../../constants/duel_field.inc#L776) [打包参数消费](../../../asm/21_font_title_scene.s#L4932)
- 两个 EWRAM 目标的汇编定义是 `.equ gMenuTextTileBuffer, 0x0202a2c0` 与 `.equ gLangSelectState, 0x020297e0`。前者作为菜单公共图块内存指针写进 `gFontJpCtx+0`，后者是保存位 5..8 选择号、位 14 光标显示的字。 [字体上下文登记](../../../asm/21_font_title_scene.s#L259) [语言页初始化](../../../asm/20_anim_jp_tileblit.s#L5598) [选择与光标](../../../asm/20_anim_jp_tileblit.s#L6211)

## R7 段外数据切割

以下四处直接替换列明的旧 `.incbin`，按原边界复原。工具应按原 ROM 校验所有字节，源码中表项为数据，无 Thumb 位。

`0x1E4C736, 0xE`：

```asm
    .zero 2
assert_panimbank:
    .asciz "pAnimBank"
    .zero 2
```

`0x1E4D92C, 0x3C`：

```asm
nclr_palette_dump_banner:
    .asciz "\n ---------------- palette ---------------- \n"
    .zero 2
nclr_palette_dump_newline:
    .asciz "\n"
    .zero 2
nclr_palette_dump_color_fmt:
    .asciz " %04X "
    .zero 1
```

`0x1E4E937, 0x5`：

```asm
    .zero 1
srt_invalid_type_assert_zero:
    .asciz "0"
    .zero 2
```

`0x1E5EE34, 0xFC`：

```asm
lang_select_cursor_positions:
    .word 0x00170002, 0x00170051, 0x001700a0
    .word 0x00500002, 0x00500051, 0x005000a0
lang_select_navigation_table:
    .word 3, 3, 2, 1
    .word 4, 4, 0, 2
    .word 5, 5, 1, 0
    .word 0, 0, 5, 4
    .word 1, 1, 3, 5
    .word 2, 2, 4, 3
    .incbin "roms/2343.gba", 0x1E5EEAC, 0x84
```

字符串切割依据是 NUL 和实际格式参数调用，清零字节长度从 ROM 读取。六个光标起点高半字为 Y、低半字为 X，两个 Y 行各三列。三个光标分件由同一格 XY 加偏移，索引来自 `gLangSelectState` 位 5..8。方向表 stride 16，四种按键掩码 0x40、0x80、0x20、0x10 按序取该行 +0/+4/+8/+0xc，值 0..5，验证双向跨行和横向环形关系。其后的 `09e5eeac` 已由另一段使用，保留原区间字节及样式。置信度 high。 [游标三分件](../../../asm/20_anim_jp_tileblit.s#L6085) [四路选择](../../../asm/20_anim_jp_tileblit.s#L6262) [原数据布局](../../../asm/rom.s#L2384)

文本批次 `bce8..be78` 是同一个 Language Selection 标题的宽度计数、阴影绘制、正面绘制三路，三路共用其本地化资源。与链接产物符号和生成资源行核对得到 `game_str_{ja,en,de,fr,it,es}_0866`，分别在 `09dbff7a,09dcad60,09dd6692,09de2a1c,09deeed2,09dfaa9c`。ES 常量是 `0x09dfaa9c-0x09dbff7a = 0x0003ab22`。日文/西文脚本字节维持已有生成过程。选项票面通过 `game_str_id_to_row` 映射六个 ID 0xFA0..0xFA5，按 `6*row+lang` 取偏移加 `game_str_ja`。 [标题消费](../../../asm/20_anim_jp_tileblit.s#L5741) [日文标签](../../../data/game-strings-ja.s#L4504) [选项循环](../../../asm/20_anim_jp_tileblit.s#L5950)

## FUNC_RENAME 与依赖同步

依据原生 ID 定位 15 个既有入口。 `080ec200` 和 `080ebb38` 的旧 Ghidra 名相同，GAS 当前为前者添 `__080ec200` 后缀。前者写入模式字段 0x11，后者为实际语言页初始阶段调用，写入 1 并把当前语言写入选择字段。给前者按可观察的模式区分命名，保留后者既有名称。新名称不推定前者的所属页面。

| 地址 | 旧名 | 新名 | 原生入度 | 证据 (high) |
|---|---|---|---:|---|
|080eb23c|parse_ncgr_char_data|load_ncgr_obj_character_data|1|调用的重定位器检查 2D OBJ 字符格式的 palette/宽度配对。SDK NNS_G2dGetUnpackedCharacterData。|
|080eb2e8|fixup_char_block_data_ptr|relocate_ncgr_obj_character_data|1|080eb2fc 写 +0x14，080eb302..080eb32c 实施 2D OBJ 宽度断言。SDK NNS_G2dUnpackNCG。|
|080eb344|load_ncgr_char_data_block|load_ncgr_bg_character_data|0|080eb3e2 调用 BG 路径的重定位器。SDK NNS_G2dGetUnpackedBGCharacterData。|
|080eb3f0|find_ncgr_char_pos_block|load_ncgr_character_position_info|0|080eb456..080eb48a 定位 CPOS 后把 payload +8 交给出参并返回布尔。SDK NNS_G2dGetUnpackedCharacterPosInfo。|
|080eb494|fixup_ncgr_char_data_ptr|relocate_ncgr_bg_character_data|1|080eb4a8 写 +0x14，随后断言格式低字节为 CHAR。SDK NNS_G2dUnpackBGNCG。|
|080eb5ec|load_nclr_pcmp_block|load_nclr_palette_compression_info|0|080eb646 搜 PCMP，080eb67c..080eb682 返回重定位后的 payload。SDK NNS_G2dGetUnpackedPaletteCompressInfo。|
|080eb68c|fixup_pcmp_cmpinfo_data_ptr|relocate_pcmp_palette_index_table|1|080eb6a0..080eb6a4 只重定位 +4 的目标调色板索引表。SDK NNSi_G2dUnpackNCLCmpInfo。|
|080eb6dc|get_nob_cell_data_offset|get_ncer_cell_oam_array_base|1|以 numCells 乘 stride 得到 cell array 尾，返回 OAM 数组基址，080eb854 后用于每条 cell 的 OAM 偏移。SDK GetPtrOamArrayHead_。|
|080eb8a8|set_nob_cell_position|set_srt_ctrl_translation|2|080eb8ba..080eb8c4 在控制器标志置 0x8，写 +0xc/+0xe 两个 s16。SDK NNSi_G2dSrtcSetTrans。|
|080eb8e4|set_nob_cell_frame_idx|set_srt_ctrl_rotation|1|080eb8f2..080eb8fa 在控制器标志置 0x4，写 +0x10 的 u16 rotZ。SDK NNSi_G2dSrtcSetSRTRotZ。|
|080eb918|set_srt_ctrl_translate|set_srt_ctrl_scale|1|080eb922..080eb92c 在控制器标志置 0x2，写 +4/+8 两个 fx32。SDK NNSi_G2dSrtcSetSRTScale。|
|080eb94c|bind_srt_ctrl_data|init_srt_ctrl_type|2|080eb962 写第二参数到 type 字段，080eb966 调初始化助手，已知调用者都传 enum 1。SDK NNSi_G2dSrtcInitControl。|
|080eb9d0|init_blend_param_from_srt_src|build_srt_matrix_2d|0|080eba1a 起先构造 2×2 单位矩阵，再旋转及缩放。SDK NNSi_G2dSrtcBuildMatrixFromSRT_2D。|
|080eba7c|init_blend_param_from_srt_dst|build_srt_matrix_3d|0|080ebae0/080ebaec 直接构造与缩放 2×2 矩阵。SDK NNSi_G2dSrtcBuildMatrixFromSRT_3D 对应的构造路径。|
|080ec200|init_lang_select_vram_and_regs|init_display_vram_for_mode_11|0|080ec20e 写 0x11 到 gPrng+0x174。代码和 literal 完整，分段内唯一其它同名函数 080ebb38 有 080ebfe8 入边、写 1 并读取 gSettings。|

消费者的签名、格式分支和偏移基址对照了 ROM 指令与本地 SDK 实现。assert 调用返回后继续执行，loader 的返回布尔来自实际块搜索。15 个更名入口全 ROM raw 和 OR1 均无字面量指针。11 条直接 BL 分别见下表。 [NCG 加载](../../../refs/NitroSystem/libraries/g2d/src/load/g2d_NCG_load.c#L47) [PCMP 加载](../../../refs/NitroSystem/libraries/g2d/src/load/g2d_NCL_load.c#L76) [NCER Cell / OAM 布局](../../../refs/NitroSystem/libraries/g2d/src/load/g2d_NOB_load.c#L8) [SRT 结构和标志](../../../refs/NitroSystem/include/nnsys/g2d/fmt/g2d_SRTControl_data.h#L12) [SRT 实现](../../../refs/NitroSystem/libraries/g2d/src/g2d_SRTControl.c#L11)

| PC | 所属函数 | 新被调用名 | 作用范围 |
|---|---|---|---|
|08015c06|load_ncgr_char_data_from_file|load_ncgr_obj_character_data|段外既有 BL，随动更新 08015bd0 plate|
|080e93aa|apply_cell_anim_frame|init_srt_ctrl_type|段外既有 BL，随动更新 080e9350 plate|
|080e93c0|apply_cell_anim_frame|set_srt_ctrl_translation|同上|
|080e93de|apply_cell_anim_frame|set_srt_ctrl_scale|同上|
|080e93e6|apply_cell_anim_frame|set_srt_ctrl_rotation|同上|
|080e93f4|apply_cell_anim_frame|set_srt_ctrl_translation|同上|
|080e9476|bind_cell_anim_to_bank|init_srt_ctrl_type|段外既有 BL，随动更新 080e9400 plate|
|080eb2da|load_ncgr_obj_character_data|relocate_ncgr_obj_character_data|本段|
|080eb3e2|load_ncgr_bg_character_data|relocate_ncgr_bg_character_data|本段|
|080eb67e|load_nclr_palette_compression_info|relocate_pcmp_palette_index_table|本段|
|080eb854|relocate_nob_cell_bank_ptrs|get_ncer_cell_oam_array_base|本段|

### RENAME_SLOTS

以下 47 个既有 USER 主槽标签按函数更名表替换函数旧前缀，保留已有后缀、ID、EOL、数据类型和引用。将输出定位到既有标签与其读槽点。

| 旧函数名前缀 | 槽地址 |
|---|---|
|parse_ncgr_char_data|080eb2b8, 080eb2bc, 080eb2c0, 080eb2c8, 080eb2cc|
|fixup_char_block_data_ptr|080eb338, 080eb33c, 080eb340|
|load_ncgr_char_data_block|080eb3c0, 080eb3c4, 080eb3c8, 080eb3d0, 080eb3d4|
|find_ncgr_char_pos_block|080eb468, 080eb46c, 080eb470, 080eb478, 080eb480|
|fixup_ncgr_char_data_ptr|080eb4c8, 080eb4cc, 080eb4d0|
|load_nclr_pcmp_block|080eb658, 080eb65c, 080eb660, 080eb66c, 080eb670|
|fixup_pcmp_cmpinfo_data_ptr|080eb6ac, 080eb6b0|
|get_nob_cell_data_offset|080eb700, 080eb704|
|set_nob_cell_position|080eb8dc|
|set_nob_cell_frame_idx|080eb910|
|set_srt_ctrl_translate|080eb944|
|bind_srt_ctrl_data|080eb970, 080eb974|
|init_blend_param_from_srt_src|080eba60, 080eba64, 080eba68, 080eba6c, 080eba70, 080eba74|
|init_blend_param_from_srt_dst|080ebaf8, 080ebafc, 080ebb00, 080ebb04, 080ebb0c, 080ebb10|

## PLATE (全 ASCII)

全量替换下列 32 处 plate。段外三处为更名调用者的同步说明。其它段外 Ghidra 说明保持。每段 ASCII 文本对应其后的源码符号和原生函数地址。

### 08015bd0

Load an NCGR file from the path in r1 with invoke_fs_load. Pass the allocated buffer and the output pointer in r0 to load_ncgr_obj_character_data. Return the file buffer when the loader succeeds, or null on failure. The output points to the relocated CHAR payload in the buffer.

### 080e9350

Read current frame content with get_anim_ctrl_current_frame_content, resolve the cell from its bank and store it at cellAnim+0x2c. Initialize the SRT block at +0x38 with init_srt_ctrl_type. Format 0 leaves the transform at its defaults. Format 2 calls set_srt_ctrl_translation with signed halfwords from +4 and +6. The remaining path calls set_srt_ctrl_scale, set_srt_ctrl_rotation, and set_srt_ctrl_translation with fields from the current frame content.

### 080e9400

Initialize a cell animation from r0 cell animation, r1 animation sequence and r2 cell data bank. Store the bank at +0x30 and -1 at +0x34. Initialize the +0x38 SRT block with init_srt_ctrl_type, initialize the animation controller, then call init_cell_anim_with_seq with the supplied sequence.

### 080eb1f4

Return the animation sequence at index u16(r1) in the bank at r0. Read the sequence count at +0 and return null when the index is outside that count. Otherwise add index times 16 to the sequence array pointer at +4. The two source-level null checks use assert_panimbank.

### 080eb23c

Load OBJ character data from an NCGR file in r0. r1 receives a pointer to the in-place payload. Check the NCGR file signature and minimum version 1.0 through the assertion path, then find the CHAR block. On a match skip its eight-byte header, call relocate_ncgr_obj_character_data, store the payload and return 1. On a miss store null and return 0.

### 080eb2e8

Relocate the OBJ character payload at r0 in place by adding its base to pRawData at +0x14. If characterFmt at +0xc and mappingType at +8 are both zero, require W at +2 to equal 32 for pixel format 3 or 16 for pixel format 4. This is the CHAR format and 2D OBJ mapping check.

### 080eb344

Load BG character data from the NCGR file in r0. r1 receives a pointer to the in-place payload. Check the file signature and minimum version 1.0 through the assertion path. Find CHAR, skip its eight-byte block header and run relocate_ncgr_bg_character_data. Return 1 and the payload on a match, or 0 and null on a miss.

### 080eb3f0

Return character position information from the CPOS block of the NCGR file in r0. r1 receives a pointer to position data. Check the file signature and minimum version 1.1 through the assertion path. Find CPOS and store the payload address (block+8) and return 1, or store null and return 0.

### 080eb494

Relocate the BG character payload in r0 by adding the payload base to pRawData at +0x14. Inspect the low byte of characterFmt at +0xc and assert that the format type is CHAR (zero).

### 080eb4d4

Pass a 256-entry NCLR palette to the suppressed debug output path. Assert the palette and its pRawData at +0xc. Print the same palette banner before and after the entries. Emit a newline before every group of 16 colors, and pass each unsigned halfword to the format string for one four-digit hexadecimal color.

### 080eb54c

Load palette data from the NCLR or NCPR file in r0. r1 receives a pointer to the in-place palette payload. Check the signature and minimum version 1.0 through the assertion path. Find PLTT, skip its block header, and relocate pRawData via relocate_ncl_pltt_data_ptr. On a match return 1 and the payload, otherwise return 0 and null.

### 080eb5ec

Load palette compression information from the NCLR or NCPR file in r0. r1 receives the payload pointer. Check the signature and minimum version 1.0 through the assertion path, find PCMP, then relocate its palette index table via relocate_pcmp_palette_index_table. Return 1 with the payload after the eight-byte header, or 0 and null when the block is absent.

### 080eb68c

Relocate pPlttIdxTbl at +4 in the PCMP palette compression payload in r0. Add the payload base to the table offset. The table provides destination palette indices for compressed palette uploads.

### 080eb6b4

Relocate the palette payload in r0 by adding its base to pRawData at +0xc. The caller load_nclr_pltt_data supplies the payload after the PLTT block header.

### 080eb6dc

Return the base of the OAM attribute array immediately after the cells in the cell bank at r0. Multiply the halfword numCells at +0 by 8, or by 16 when bankAttr bit 0 is set, then add the cell array pointer at +4. The indicated larger cell records include a bounding rectangle.

### 080eb718

Relocate an NCER extension block. Assert the block pointer in r0, skip its eight-byte header and pass the cell attribute bank payload to relocate_cell_attr_bank_ptrs. Called by relocate_nob_cell_bank_ptrs when the extension pointer is present.

### 080eb744

Load the cell bank payload from the NCER file in r0. r1 receives the payload pointer. Check the file signature and minimum version 1.0 through the assertion path. Find CBEK, skip the block header and relocate its payload in place with relocate_nob_cell_bank_ptrs. Return 1 and the bank, or 0 and null when the block is absent.

### 080eb7f0

Return the cell at u16(r1) in the bank at r0, or null when the index is outside numCells. The base pointer is at +4; bankAttr bit 0 selects 16-byte cells with a bounding rectangle instead of 8-byte cells.

### 080eb838

Relocate a CBEK cell bank in place. Rebase pCellDataArrayHead at +4 to the payload and compute the OAM array base with get_ncer_cell_oam_array_base. Rebase every cell's +4 OAM pointer to that array. When present, rebase the VRAM transfer data at +0xc and its +4 transfer array, and rebase the extension pointer at +0x14 before calling relocate_nob_exdata_block_ptrs.

### 080eb8a8

Set signed 16-bit X and Y translation in r1 and r2 for the SRT controller at r0. For type 1, write the halfwords at +0xc and +0xe and set affine-enable bit 3 in the flags at +0x12. Other types use the assertion path.

### 080eb8e4

Set the SRT controller's Z rotation from u16(r1). For type 1, write the halfword at +0x10 and set affine-enable bit 2 in the flags at +0x12. Other types use the assertion path.

### 080eb918

Set the SRT controller's two fx32 scale values from r1 and r2. For type 1, write the words at +4 and +8 and set affine-enable bit 1 in the flags at +0x12. Other types use the assertion path.

### 080eb94c

Initialize the SRT controller at r0 using the type enum in r1. Store the enum at +0 and call init_srt_ctrl_state for default transform values. The two cell animation callers pass type 1.

### 080eb978

Initialize default transform values for the SRT controller at r0. Assert a non-null controller and check type 1. Use the BIOS CpuSet fixed-source 16-bit fill to clear 12 halfwords starting at +4, then write fx32 one (0x1000) to the X and Y scales at +4 and +8. Preserve the type word.

### 080eb9d0

Build the 2D SRT path's 2 by 2 fx32 matrix at r1 from the type-1 controller at r0. Start with set_fx_mtx22_identity. Read signed sine and cosine values from trig_table using the angle byte at +0x10 and its quarter-turn offset. Use set_fx_mtx22_rotation and scale_fx_mtx22_rows with the two scale words at +4 and +8.

### 080eba7c

Build the 3D sprite SRT path's 2 by 2 fx32 matrix at r1 from the type-1 controller at r0. Read signed sine and cosine samples from trig_table, construct the rotation directly with set_fx_mtx22_rotation, then apply the controller scale words with scale_fx_mtx22_rows.

### 080ebb38

Initialize the Language Selection display in stage 0. Set the display-mode halfword at gPrng+0x174 to 1, clear DISPCNT, reset the display and register gMenuTextTileBuffer with the font context. Copy the active language from gSettings into bits 5..8 of gLangSelectState. Set BG0CNT through BG3CNT to 0x4, 0x105, 0x206 and 0x307. Reset BG scroll and upload the common pack display resources. Clear 0x8000 bytes at 0x06004000, 0x2000 bytes at 0x06000000, and 0x8000 bytes at OBJ_TILE_VRAM_BASE.

### 080ebbf4

Load three Language Selection BG bundles, using ROM_REGION_CODE_ADDR to choose the first bundle. Clear OBJ tile VRAM and copy the screen palette and additional tiles to OBJ destinations. Configure gFontJpCtx for the active language, center the localized title using its byte count, render both title passes, and transfer the title buffer to OBJ tiles. Render the six localized option names from the game string table and transfer their buffer to OBJ tiles. Install update_lang_select_bg3_scroll as the Thumb per-frame callback at gPrng+0x1f4.

### 080ebe98

Write the Language Selection OAM entries. First emit six sprite entries, then draw three pieces per option label on a three-column grid. When cursor-visible bit 14 is set in gLangSelectState, use the packed XY in lang_select_cursor_positions for the current selection and emit three cursor pieces with write_obj_attr_packed.

### 080ebfb8

Run the Language Selection subpage from options_rows[1]. Read the current stage from bits 6..13 of gPrng+0x204. Initialize display and text at stage 0. Enable the display, animate the blend, and show the cursor in stage 1. In stage 2, update the selection from lang_select_navigation_table on d-pad input. B exits without applying the choice. A saves the selected language with write_puzzle_charset_flag and updates the associated WRAM state when required. On exit run the blend stage, disable display and clear the per-frame callback once complete.

### 080ec200

Initialize display VRAM and registers for mode value 0x11. Set the mode at gPrng+0x174, clear DISPCNT, reset display and register gMenuTextTileBuffer with the font context. Program the four BG control values, reset BG scroll, and upload common pack display resources. Clear 0x8000 bytes at 0x06004000, 0x2000 bytes at 0x06000000, and 0x8000 bytes at OBJ_TILE_VRAM_BASE.

### 080ec294

Upload one icon's palette and 3 by 3 tiles from source slot r0. Copy 0x20 bytes from icon_palettes_base + 0x20*r0 to OBJ_PAL_ICON_BASE. Use tile_2d_row_copy to write the icon tiles from icon_tiles_base + 0x120*r0 to ICON_SLOT_OBJ_TILE_VRAM_BASE. The two resource tables contain 131 records; this routine performs no bounds checking.

## R8/R9 与验收

保持原始字体行和现行图像资产文件。核对已有导出资源的地址和每格步长，两个 UI 表按字段消费范围逐格核对，三条格式字符串、两条断言与对齐按字节回拼。 四处替换共 199 B，均逐字节核对通过。Ghidra 新写入的注释全部 ASCII。落地前备份工程，事务内校验后保存并独立只读重开。核对 192 个原生字和 119 个旧自动名、47 个 USER 槽随动、15 个函数更名及段外依赖。全量重导后以受审地址投影至跟踪源码，完整构建并比较 33,554,432 个字节，SHA1 应为 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。 [图标原始布局](../../../asm/rom.s#L367) [图标资产导出](../../../tools/rom-export/export_gfx.py#L103) [四个控制寄存器和清零参数](../../../asm/20_anim_jp_tileblit.s#L5620)

## 求助

无。
