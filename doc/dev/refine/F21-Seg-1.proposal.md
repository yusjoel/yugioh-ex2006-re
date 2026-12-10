# Refine Proposal: F21-Seg-1 [080f413c..080f51ac)

## 段测绘

HEAD 4b3344f1。按 F21 路线图 §五核对 [0x080f413c,0x080f51ac)，共 4,208 B。基线 35 个既有函数、125 个 word（117 个原生 DEFAULT 主标签槽及 8 个已建模分派表项）、26 处各 2 B 的显式对齐和 4 个原始块（154 B）。跟踪汇编地址、机器字节、对齐和原始字节完整回拼，与原 ROM 逐字节一致。080f413c 是新模块起始，080f51ac 是下一段的独立函数入口。 [总进度](../refine-progress.md) [F21 路线图](21_font_title_scene.md)

原生快照位于 output/ghidra-runs/F21-Seg-1/。native-before.json SHA256 f2db9d7342aca6b5946d2ba7b3c09f4a2c366968489a6b9e896838a1a38bd6f9, native-target-incoming.json SHA256 69ed9f2800d395a7a6e0032135872f89169bbff0cf3e578fe681780a8c8aa912, function-context-before.json SHA256 b10ade3d618f4ac557322600ed8771364e92a10122b1b69de348710c7cb03c6c。

| 入口 | 既有函数名 | 汇编标签行 |
|---|---|---:|
|080f413c|init_font_jp_color_and_state|32|
|080f4174|render_font_jp_line_to_dest|95|
|080f42a0|store_ewram_ctx_ptr_and_clear_mode_flags|259|
|080f42b4|init_font_jp_render_context|272|
|080f43c4|compute_card_type_highlight_color|423|
|080f4468|init_starter_deck_display_state|530|
|080f4564|rebuild_all_challenge_unlock_flags|655|
|080f469c|init_puzzle_cursor_state|840|
|080f46dc|init_puzzle_scene_state|875|
|080f473c|init_puzzle_scene_with_charset|922|
|080f4764|update_key_input_state|958|
|080f4884|match_key_seq_in_circular_buf|1116|
|080f48c8|check_key_seq_match|1175|
|080f48dc|clear_input_circular_buf|1196|
|080f48f8|set_active_page_handler|1214|
|080f4a18|tick_scene_frame_driver|1308|
|080f4adc|commit_obj_shadow_list_to_oam|1437|
|080f4b3c|apply_rule_table_to_flagged_slots|1497|
|080f4b78|tick_duel_puzzle_scene_frame|1536|
|080f4b94|main_dispatch_loop|1548|
|080f4c14|init_system_hardware_and_drivers|1616|
|080f4d90|run_game_main|1802|
|080f4e18|game_str_id_to_row|1866|
|080f4e74|zero_fill_by_halfword|1921|
|080f4e98|zero_fill_halfword_wrapper|1945|
|080f4ea4|copy_bytes_by_halfword|1953|
|080f4ed0|copy_words_aligned|1981|
|080f4ee8|copy_memory_by_word_blocks|2007|
|080f4f08|copy_memory_dma3_with_cpu_fallback|2028|
|080f4fd0|copy_memory_dma3_chunked|2151|
|080f5054|copy_cstr_to_buf|2227|
|080f506c|append_text_to_buf_end|2244|
|080f508c|format_decimal_halfword_to_buf|2267|
|080f50f0|format_decimal_byte_to_buf|2321|
|080f5148|expand_format_text_to_buf|2368|

## 数据块分类

全 ROM 逐字节滑窗查各地址的 raw/OR1，按物理源及值去重。另用 25 个跟踪汇编模块的已识别 Thumb/ARM 指令计算直接分支、PC literal 和 Thumb ADR 目标，并核对原生单位、fallthrough 和动态表引用。

| 区间 | raw / OR1 整 ROM | 判定 | 理由 |
|---|---|---|---|
|[080f49ac,080f4a18)|仅 09f475e8 → 080f49c7|§5.1|09f475e8 位于素材区，邻字节 74 55 fa 5f a1 3d 31 2b 2a 16 88 c4 c7 49 0f 08 aa d0 2d d8 04 a6 3f 27。所指偶址 080f49c6 是内部 BEQ，距离首叶入口 0x1a B。既无直接控制流、载入或原生数据边，也无函数归属。080f498e 已 BX 返回，其后字面量截至 080f49ab，080f4a18 是独立入口。|
|[080f4ad8,080f4adc)|080f4d50 → 080f4ad9 一处奇地址|R4 2 B，尾随 2 B 对齐|080f4c7a 读取该槽，080f4c7c 写 gIntrTable+0x30，现存 ANALYSIS DATA 指向奇址。080f4ad8 为 0xe7fe 的 Thumb 自跳转，080f4ada/4adb 为 00 00。ARM IRQ 入口有从 gIntrTable 取址再 BX 的通路。|
|[080f4e10,080f4e18)|0|§5.1|两组 70 47 00 00，可解为两个 BX LR 及各自零填充。无已识别直接引用或数据引用。080f4e08 已 BX 返回，080f4e0c 是独立场景回调槽，随后 080f4e18 为真实函数入口。|
|[080f518a,080f51ac)|仅 0882fc49 → 080f5196|§5.1|源为素材的非对齐滑窗，邻字节 7d 1c d6 00 00 4d 6d 36 e5 04 2d 63 96 51 0f 08 5e 4c a8 66 1a 1c af 85。偶值指向叶片中部的 LDRB。无原生数据边、控制流或读取边，080f5188 返回，080f51ac 是独立入口。|

独立只读解码显示，080f49ac–080f49ea 是从 ROM_REGION_CODE_ADDR 取区域字符或从 EWRAM_BASE+0x6c2c 取语言低三位的叶片含字面量。080f49ec–080f4a17 是修改 IE 低位、置 gPrng+0x1f4 并重置 IE 低位的第二叶片含字面量。080f518a–080f51ab 包含两端零填充和 080f518c 起逐字节复制的叶片，遇 0x40 时源指针额外 +2。偶合的内部地址没有已确认入口。建议按上表三个精确区间登记 §5.1，共 150 B，沿用原表示。

26 处既有对齐起址 080f416e, 080f429e, 080f439e, 080f43e2, 080f453a, 080f45ce, 080f4682, 080f469a, 080f475a, 080f48c2, 080f48d6, 080f4abe, 080f4b32, 080f4b6e, 080f4b92, 080f4d32, 080f4dda, 080f4e0a, 080f4e3e, 080f4e72, 080f4ea2, 080f4ece, 080f4ee6, 080f4f06, 080f506a, 080f5146。全 ROM raw/OR1 对对齐零命中，已识别 ARM/Thumb 直接引用无入边。080f4ada 新恢复为紧随自跳转半字的对齐。

## R1–R3 槽计划

117 个槽为 36 个 REF_ADD、28 个 EQ_REUSE、25 个 EQ_NEW、23 个 REF_REUSE、5 个 REF_THUMB。新增 USER_DEFINED primary 槽标签和 ASCII EOL，保持已定义数据类型和读槽边。REF_ADD 增加 operand 0 primary USER_DEFINED DATA。REF_REUSE 保留既有目标、operand、source 和 primary。REF_THUMB 新增从字槽 operand 0 至实际奇地址的 primary USER_DEFINED DATA，并保留已有原生 ANALYSIS 边。GNU 将 5 个 Thumb 槽以偶入口标签 +1 表达。080f4d54 是偶地址 ARM 复制源，保持准确偶值。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080f4170|DWORD_080f4170|02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_4170|080f4142|Shared font buffer and rendering context.|
|080f4194|DWORD_080f4194|02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_4194|080f417e|Shared font buffer and rendering context.|
|080f4280|DWORD_080f4280|0000fff0|EQ_REUSE|-|FONT_4BPP_CLEAR_PIXEL0_MASK|lit_font_4bpp_clear_pixel0_mask_4280|080f41aa|Clear bits 0 through 3 before replacing the first packed 4bpp pixel.|
|080f4284|DWORD_080f4284|0000ff0f|EQ_REUSE|-|FONT_4BPP_CLEAR_PIXEL1_MASK|lit_font_4bpp_clear_pixel1_mask_4284|080f41ae|Clear bits 4 through 7 before replacing the second packed 4bpp pixel.|
|080f4288|DWORD_080f4288|0000f0ff|EQ_REUSE|-|FONT_4BPP_CLEAR_PIXEL2_MASK|lit_font_4bpp_clear_pixel2_mask_4288|080f41fe|Clear bits 8 through 11 before replacing the third packed 4bpp pixel.|
|080f428c|DWORD_080f428c|00000fff|EQ_REUSE|-|FONT_4BPP_CLEAR_PIXEL3_MASK|lit_font_4bpp_clear_pixel3_mask_428c|080f4214|Clear bits 12 through 15 before replacing the fourth packed 4bpp pixel.|
|080f42b0|DAT_080f42b0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_42b0|080f42a0|Shared font buffer and rendering context.|
|080f43a0|DAT_080f43a0|02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_43a0|080f42c8|Shared font buffer and rendering context.|
|080f43a4|DAT_080f43a4|0100001a|EQ_NEW|-|CPU_SET_FILL_26_HALFWORDS|lit_cpu_set_fill_26_halfwords_43a4|080f42ca|BIOS CpuSet fill of 26 halfwords from a fixed zero source.|
|080f43a8|DAT_080f43a8|fffffc03|EQ_REUSE|-|FONT_JP_BUF_WIDTH_CLEAR_MASK|lit_font_jp_buf_width_clear_mask_43a8|080f42de|Clear the packed tile width at context offset 8 bits 2 through 9.|
|080f43ac|DAT_080f43ac|fffc03ff|EQ_REUSE|-|FONT_JP_BUF_HEIGHT_CLEAR_MASK|lit_font_jp_buf_height_clear_mask_43ac|080f42f4|Clear the packed tile height at context offset 8 bits 10 through 17.|
|080f43b0|DAT_080f43b0|000003ff|EQ_REUSE|-|FONT_JP_X_LIMIT_MASK|lit_font_jp_x_limit_mask_43b0|080f4324|Keep the low ten bits of the pixel X limit before packing it into context offset 0xA.|
|080f43b4|DAT_080f43b4|fffff003|EQ_REUSE|-|FONT_JP_X_LIMIT_CLEAR_MASK|lit_font_jp_x_limit_clear_mask_43b4|080f432c|Clear the packed X limit at context offset 0xA bits 2 through 11.|
|080f43b8|DAT_080f43b8|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_43b8|080f435e|Base of external work RAM.|
|080f43bc|DAT_080f43bc|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_43bc|080f4360|Offset of the settings byte from EWRAM_BASE.|
|080f43c0|PTR_font_jp_base_table_080f43c0|09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lit_font_jp_base_table_43c0|080f4376|Font bank pointer table indexed by the context mode bits.|
|080f43e4|DAT_080f43e4|080f43e8|REF_ADD|080f43e8|card_type_color_dispatch|lit_card_type_color_dispatch_43e4|080f43da|Base of the eight-entry even Thumb MOV PC color dispatch table.|
|080f453c|DAT_080f453c|095b7cca|REF_ADD|095b7cca|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_453c|080f446e|Last card-catalog ID, used as the inventory initialization bound.|
|080f4540|DAT_080f4540|02000006|REF_ADD|02000006|player_card_inventory_base|lit_player_card_inventory_base_4540|080f4476|Base of per-card inventory records indexed by ID times two.|
|080f4544|DAT_080f4544|02001138|REF_ADD|02001138|gCardListDisplayBuf|lit_gcardlistdisplaybuf_4544|080f449c|Start of the two adjacent starter-deck display rows cleared here.|
|080f4548|DAT_080f4548|000059dc|EQ_NEW|-|STARTER_DECK_ROW_TO_SETTINGS_OFFSET|lit_starter_deck_row_to_settings_offset_4548|080f44b4|Offset from the second display row at 0x02001250 to gSettings.|
|080f454c|DAT_080f454c|000005e6|EQ_NEW|-|STARTER_DECK_NAME_STRING_ID|lit_starter_deck_name_string_id_454c|080f44c2|Logical string ID used to populate the starter-deck name.|
|080f4550|PTR_game_str_pointer_table_080f4550|08000f40|REF_REUSE|08000f40|game_str_pointer_table|lit_game_str_pointer_table_4550|080f44c8|Existing language-offset table indexed by the resolved string row.|
|080f4554|PTR_game_str_ja_080f4554|09db9c10|REF_REUSE|09db9c10|game_str_ja|lit_game_str_ja_4554|080f44e2|Existing base for the resolved encoded game-string offset.|
|080f4558|PTR_file_starter_deck_start_080f4558|09e5f884|REF_REUSE|09e5f884|file_starter_deck_start|lit_file_starter_deck_start_4558|080f44f0|Forty card IDs consumed by the starter-deck initialization loop.|
|080f455c|DAT_080f455c|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_455c|080f4524|Base of external work RAM.|
|080f4560|DAT_080f4560|000053f0|EQ_REUSE|-|GSETTINGS_FONT_TABLE_OFF|lit_starter_deck_init_flag_offset_4560|080f4526|EWRAM bitmap offset. Set bit 0 of its first word after preparing the starter row.|
|080f4578|PTR_gDuelPuzzleProgress_080f4578|02006c3c|REF_REUSE|02006c3c|gDuelPuzzleProgress|lit_gduelpuzzleprogress_4578|080f4566|Base of the challenge progress words cleared before rebuilding unlocks.|
|080f457c|DAT_080f457c|09e5e80c|REF_ADD|09e5e80c|expert_challenge_record_array|lit_expert_challenge_record_array_457c|080f4574|Expert challenge records with twelve-byte stride.|
|080f45d0|DAT_080f45d0|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_45d0|080f458a,080f45c6|Base of external work RAM.|
|080f45d4|DAT_080f45d4|00006c3c|EQ_REUSE|-|GPRNG_CHALLENGE_ENTRY_OFF|lit_gprng_challenge_entry_off_45d4|080f4590|EWRAM offset of the shared challenge progress array.|
|080f45d8|DAT_080f45d8|0000e0fc|EQ_REUSE|-|CHALLENGE_UNLOCK_PROGRESS_SEED|lit_challenge_unlock_progress_seed_45d8|080f45a0|Seed whose packed progress field is scaled while preserving the two status bits.|
|080f45dc|DAT_080f45dc|09e5e620|REF_ADD|09e5e620|standard_challenge_record_array|lit_standard_challenge_record_array_45dc|080f45c4|Standard challenge records with twelve-byte stride.|
|080f45e0|DAT_080f45e0|00006cc8|EQ_NEW|-|STANDARD_CHALLENGE_PROGRESS_OFFSET|lit_standard_challenge_progress_offset_45e0|080f45c8|EWRAM offset of standard challenge progress, following 35 Expert words.|
|080f4624|DAT_080f4624|0000e0fc|EQ_REUSE|-|CHALLENGE_UNLOCK_PROGRESS_SEED|lit_challenge_unlock_progress_seed_4624|080f45fa|Seed whose packed progress field is scaled while preserving the two status bits.|
|080f4628|DAT_080f4628|09e5e9cc|REF_ADD|09e5e9cc|puzzle_challenge_record_array|lit_puzzle_challenge_record_array_4628|080f4620|Theme Duel records with twelve-byte stride.|
|080f4658|DAT_080f4658|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_4658|080f4636|Base of external work RAM.|
|080f465c|DAT_080f465c|00006c3c|EQ_REUSE|-|GPRNG_CHALLENGE_ENTRY_OFF|lit_gprng_challenge_entry_off_465c|080f4640|EWRAM offset of the shared challenge progress array.|
|080f4684|DAT_080f4684|0000e0fc|EQ_REUSE|-|CHALLENGE_UNLOCK_PROGRESS_SEED|lit_challenge_unlock_progress_seed_4684|080f466c|Seed whose packed progress field is scaled while preserving the two status bits.|
|080f46d8|DWORD_080f46d8|02006c30|REF_ADD|02006c30|gPuzzleCursorState|lit_gpuzzlecursorstate_46d8|080f469e|Eight-byte cursor state reset before the initial mode and cursor bytes are written.|
|080f46f8|DWORD_080f46f8|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_46f8|080f46de|Base of external work RAM.|
|080f46fc|DWORD_080f46fc|00006ed0|EQ_NEW|-|PUZZLE_LOW_EWRAM_STATE_SIZE|lit_puzzle_low_ewram_state_size_46fc|080f46e0|Byte size of the low EWRAM puzzle state cleared or loaded from SRAM.|
|080f4700|DWORD_080f4700|080000ae|REF_ADD|080000ae|ROM_REGION_CODE_ADDR|lit_rom_region_code_addr_4700|080f46e6|Cartridge header halfword whose high byte is the region code.|
|080f472c|DWORD_080f472c|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_472c|080f4716|Base of external work RAM.|
|080f4730|DWORD_080f4730|00006c38|EQ_REUSE|-|MONEY_DP_EWRAM_OFFSET|lit_money_dp_ewram_offset_4730|080f4718|EWRAM offset of the Duel Points counter.|
|080f4734|DWORD_080f4734|00000bb8|EQ_NEW|-|PUZZLE_STARTING_DUEL_POINTS|lit_puzzle_starting_duel_points_4734|080f471c|Initial Duel Points value written by the puzzle state initializer.|
|080f4738|DWORD_080f4738|00006e5c|EQ_REUSE|-|GUNLOCKED_DUELISTS_OFFSET|lit_gunlocked_duelists_offset_4738|080f4720|EWRAM offset of the unlocked-duelist field initialized to 7.|
|080f475c|DWORD_080f475c|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_475c|080f473e|Base of external work RAM.|
|080f4760|DWORD_080f4760|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_4760|080f4740|Offset of the settings byte from EWRAM_BASE.|
|080f47cc|PTR_KEYINPUT_080f47cc|04000130|REF_REUSE|04000130|KEYINPUT|lit_keyinput_47cc|080f476e|Active-low GBA hardware keypad input register.|
|080f47d0|PTR_gPrng_080f47d0|03000040|REF_REUSE|03000040|gPrng|lit_gprng_47d0|080f4778|Shared IWRAM engine state base.|
|080f4880|DAT_080f4880|00000153|EQ_NEW|-|GPRNG_INPUT_RING_CONTROL_OFFSET|lit_gprng_input_ring_control_offset_4880|080f4840|Input history control-byte offset, including the four-bit ring index.|
|080f48c4|DAT_080f48c4|03000193|REF_ADD|03000193|gInputHistoryControl|lit_ginputhistorycontrol_48c4|080f4894|Input history control byte immediately before the sixteen halfwords.|
|080f48d8|DAT_080f48d8|09e5f8d4|REF_ADD|09e5f8d4|input_history_secret_sequence|lit_input_history_secret_sequence_48d8|080f48ca|Ten key masks compared against the input history ring.|
|080f48f4|PTR_gPrng_080f48f4|03000040|REF_REUSE|03000040|gPrng|lit_gprng_48f4|080f48dc|Shared IWRAM engine state base.|
|080f4990|PTR_gPrng_080f4990|03000040|REF_REUSE|03000040|gPrng|lit_gprng_4990|080f48fa|Shared IWRAM engine state base.|
|080f4994|DAT_080f4994|ffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_4994|080f4916|Clear bits 6 through 13 in the packed page step fields.|
|080f4998|DAT_080f4998|ffc03fff|EQ_REUSE|-|CHALLENGE_PAGE_STEP_CLEAR_MASK|lit_gprng_page_upper_step_clear_mask_4998|080f4922|Clear bits 14 through 21 in the page state words at offsets 0x200 and 0x204.|
|080f499c|DAT_080f499c|00000202|EQ_REUSE|-|GPRNG_STEP_IDX_OFF|lit_gprng_step_idx_off_499c|080f4928|IWRAM page step halfword at gPrng offset 0x202.|
|080f49a0|DAT_080f49a0|00000203|EQ_REUSE|-|GPRNG_FRAME_CTRL_OFF_203|lit_gprng_frame_ctrl_off_203_49a0|080f4934|High byte of the page step halfword at gPrng offset 0x202.|
|080f49a4|DAT_080f49a4|00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_49a4|080f4962|Page state halfword at gPrng offset 0x206.|
|080f49a8|DAT_080f49a8|00000207|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_49a8|080f496c|High byte of the page state halfword at gPrng offset 0x206.|
|080f4ac0|PTR_gPrng_080f4ac0|03000040|REF_REUSE|03000040|gPrng|lit_gprng_4ac0|080f4a1a|Shared IWRAM engine state base.|
|080f4ac4|DAT_080f4ac4|0000020e|EQ_REUSE|-|GPRNG_FRAME_COUNTER_OFFSET|lit_gprng_frame_counter_offset_4ac4|080f4a2e|Frame counter offset updated by the frame interrupt callback.|
|080f4ac8|DAT_080f4ac8|00000213|EQ_REUSE|-|GPRNG_PRNG_STATE_OFF213|lit_gprng_prng_state_off213_4ac8|080f4a38|Control byte whose high bit enables the first frame-ticked counter at offset 0x210.|
|080f4acc|DAT_080f4acc|7fffffff|EQ_NEW|-|FRAME_ACTIVE_COUNTER_VALUE_MASK|lit_frame_active_counter_value_mask_4acc|080f4a52,080f4a78|Keep the low 31 bits after incrementing an active counter.|
|080f4ad0|DAT_080f4ad0|00000217|EQ_REUSE|-|GPRNG_PRNG_STATE_OFF217|lit_gprng_prng_state_off217_4ad0|080f4a5e|Control byte whose high bit enables the second frame-ticked counter at offset 0x214.|
|080f4ad4|DAT_080f4ad4|0000fffd|EQ_NEW|-|SCENE_FRAME_REENTRY_CLEAR_MASK|lit_scene_frame_reentry_clear_mask_4ad4|080f4ab0|Clear the frame callback guard bit while keeping the other frame flags.|
|080f4b34|PTR_gPrng_080f4b34|03000040|REF_REUSE|03000040|gPrng|lit_gprng_4b34|080f4ade|Shared IWRAM engine state base.|
|080f4b38|DAT_080f4b38|00000401|EQ_NEW|-|OBJ_SHADOW_RESET_MARKER_OFFSET|lit_obj_shadow_reset_marker_offset_4b38|080f4b1e|Offset of the shadow-list control byte cleared after copying to OAM.|
|080f4b70|PTR_gPrng_080f4b70|03000040|REF_REUSE|03000040|gPrng|lit_gprng_4b70|080f4b3e|Shared IWRAM engine state base.|
|080f4b74|DAT_080f4b74|09e4f444|REF_ADD|09e4f444|scene_bg_scroll_update_rules|lit_scene_bg_scroll_update_rules_4b74|080f4b4a|Eight BG scroll register and activation mask records.|
|080f4c04|DAT_080f4c04|03000184|REF_ADD|03000184|gSceneFrameFlags|lit_gsceneframeflags_4c04|080f4b96,080f4bb2|IWRAM flags set by the frame callback and polled by the main dispatcher.|
|080f4c08|DAT_080f4c08|fffffebc|EQ_NEW|-|SCENE_FRAME_FLAGS_TO_GPRNG_BIAS|lit_scene_frame_flags_to_gprng_bias_4c08|080f4b98|Signed byte offset from gSceneFrameFlags back to gPrng.|
|080f4c0c|DAT_080f4c0c|0000fffe|EQ_NEW|-|SCENE_FRAME_READY_CLEAR_MASK|lit_scene_frame_ready_clear_mask_4c0c|080f4b9e|Clear the frame-ready bit before waiting for the next interrupt.|
|080f4c10|DAT_080f4c10|080e7e0d|REF_THUMB|080e7e0d|tick_main_menu_scene+1|lit_tick_main_menu_scene_4c10|080f4bee,080f4bfc|Default Thumb handler installed in the page dispatch loop.|
|080f4d34|PTR_DMA3SAD_080f4d34|040000d4|REF_REUSE|040000d4|DMA3SAD|lit_dma3sad_4d34|080f4c1c|DMA3 register block starting at the source-address register.|
|080f4d38|DAT_080f4d38|85010000|EQ_NEW|-|DMA3_CLEAR_EWRAM_WORDS_CONTROL|lit_dma3_clear_ewram_words_control_4d38|080f4c28|Fixed-source DMA3 word fill with full transfer count for EWRAM.|
|080f4d3c|DAT_080f4d3c|85001d80|EQ_NEW|-|DMA3_CLEAR_IWRAM_WORDS_CONTROL|lit_dma3_clear_iwram_words_control_4d3c|080f4c3a|Fixed-source DMA3 word fill of 0x1D80 words for startup IWRAM.|
|080f4d40|PTR_gPrng_080f4d40|03000040|REF_REUSE|03000040|gPrng|lit_gprng_4d40|080f4c40|Shared IWRAM engine state base.|
|080f4d44|DAT_080f4d44|09e4f484|REF_ADD|09e4f484|system_init_start_text|lit_system_init_start_text_4d44|080f4c54|NUL-terminated startup log text passed to the output stub.|
|080f4d48|DAT_080f4d48|03000000|REF_ADD|03000000|gIntrTable|lit_gintrtable_4d48|080f4c5e|Base of the interrupt handler pointer slots.|
|080f4d4c|DAT_080f4d4c|080f4a19|REF_THUMB|080f4a19|tick_scene_frame_driver+1|lit_tick_scene_frame_driver_4d4c|080f4c64|Thumb frame callback stored in interrupt table slot 2.|
|080f4d50|DAT_080f4d50|080f4ad9|REF_THUMB|080f4ad9|irq_fallback_spin+1|lit_irq_fallback_spin_4d50|080f4c7a|Thumb self-branch installed in interrupt table slot 12.|
|080f4d54|DAT_080f4d54|080000fc|REF_ADD|080000fc|IntrMain|lit_intrmain_4d54|080f4c82|Even ARM source entry for the interrupt handler copy.|
|080f4d58|DAT_080f4d58|08000228|REF_ADD|08000228|intr_main_dma_copy_anchor|lit_intr_main_dma_copy_anchor_4d58|080f4c8a|Even final padding address used to compute the IRQ image size.|
|080f4d5c|DAT_080f4d5c|03007ffc|REF_ADD|03007ffc|INTR_VECTOR|lit_intr_vector_4d5c|080f4ca8|BIOS interrupt-vector pointer slot at the top of IWRAM.|
|080f4d60|DAT_080f4d60|03000044|REF_ADD|03000044|gIwramIntrMain|lit_giwramintrmain_4d60|080f4caa|RAM copy of the ARM interrupt entry written into the BIOS vector.|
|080f4d64|PTR_IME_080f4d64|04000208|REF_REUSE|04000208|IME|lit_ime_4d64|080f4cae|Master interrupt enable register.|
|080f4d68|PTR_IE_080f4d68|04000200|REF_REUSE|04000200|IE|lit_ie_4d68|080f4cb4|Interrupt enable mask register.|
|080f4d6c|DAT_080f4d6c|00002601|EQ_NEW|-|SYSTEM_INITIAL_IRQ_ENABLE_MASK|lit_system_initial_irq_enable_mask_4d6c|080f4cb6|Initial IE mask enabling VBlank, DMA1, DMA2 and Game Pak interrupts.|
|080f4d70|PTR_DISPSTAT_080f4d70|04000004|REF_REUSE|04000004|DISPSTAT|lit_dispstat_4d70|080f4cbc|Display status and interrupt-enable register.|
|080f4d74|PTR_WAITCNT_080f4d74|04000204|REF_REUSE|04000204|WAITCNT|lit_waitcnt_4d74|080f4cc6|Game Pak and SRAM wait-state control register.|
|080f4d78|DAT_080f4d78|00004014|EQ_NEW|-|SYSTEM_INITIAL_WAITCNT_VALUE|lit_system_initial_waitcnt_value_4d78|080f4cc8|Startup wait-state configuration with the Game Pak prefetch buffer enabled.|
|080f4d7c|DAT_080f4d7c|080fbad1|REF_THUMB|080fbad1|dispatch_game_text_scene_frame_handler+1|lit_dispatch_game_text_scene_frame_handler_4d7c|080f4cd4|Thumb page handler registered during initialization.|
|080f4d80|DAT_080f4d80|fffffc1f|EQ_REUSE|-|GPRNG_FIELD_ANIM_MASK|lit_gprng_field_anim_mask_4d80|080f4cec|Clear bits 5 through 9 before installing the initial packed field value.|
|080f4d84|DAT_080f4d84|00000236|EQ_NEW|-|IWRAM_IRQ_BASE_BIOS_PARITY_OFFSET|lit_iwram_irq_base_bios_parity_offset_4d84|080f4d00|Offset from the RAM IRQ image base to the BIOS parity flags byte.|
|080f4d88|DAT_080f4d88|03000020|REF_ADD|03000020|gSoundEngineStatePtr|lit_gsoundenginestateptr_4d88|080f4d16|IWRAM slot that receives the sound engine state pointer during large-buffer initialization.|
|080f4d8c|DAT_080f4d8c|02006f10|REF_ADD|02006f10|gSoundEngineLargeFreqBuffer|lit_gsoundenginelargefreqbuffer_4d8c|080f4d1a|EWRAM frequency buffer passed to the large-buffer audio initializer.|
|080f4ddc|DAT_080f4ddc|0200af10|REF_ADD|0200af10|gActiveSoundChannelId|lit_gactivesoundchannelid_4ddc|080f4d96|Active sound-channel halfword set to the invalid ID at startup.|
|080f4de0|DAT_080f4de0|0000ffff|EQ_NEW|-|SOUND_CHANNEL_INVALID_ID|lit_sound_channel_invalid_id_4de0|080f4d98|Invalid active sound-channel ID written during startup.|
|080f4de4|DAT_080f4de4|02029ea0|REF_ADD|02029ea0|gSramReadRoutinePtr|lit_gsramreadroutineptr_4de4|080f4d9e|Pointer slot for the initialized SRAM read routine.|
|080f4de8|DAT_080f4de8|02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_4de8|080f4da4|Base of external work RAM.|
|080f4dec|DAT_080f4dec|00006ed0|EQ_NEW|-|PUZZLE_LOW_EWRAM_STATE_SIZE|lit_puzzle_low_ewram_state_size_4dec|080f4da6|Byte size of the low EWRAM puzzle state cleared or loaded from SRAM.|
|080f4df0|DAT_080f4df0|080000ae|REF_ADD|080000ae|ROM_REGION_CODE_ADDR|lit_rom_region_code_addr_4df0|080f4dc8|Cartridge header halfword whose high byte is the region code.|
|080f4e0c|DAT_080f4e0c|080fbad1|REF_THUMB|080fbad1|dispatch_game_text_scene_frame_handler+1|lit_dispatch_game_text_scene_frame_handler_4e0c|080f4dfa|Thumb page handler registered during initialization.|
|080f4e40|DAT_080f4e40|08000240|REF_REUSE|08000240|game_str_id_remap_count|lit_game_str_id_remap_count_4e40|080f4e1e|Number of logical IDs in the string remap table.|
|080f4e44|DAT_080f4e44|08000250|REF_REUSE|08000250|game_str_id_remap_table|lit_game_str_id_remap_table_4e44|080f4e24|Sorted halfword table mapping logical IDs to string rows.|
|080f4f2c|PTR_gPrng_080f4f2c|03000040|REF_REUSE|03000040|gPrng|lit_gprng_4f2c|080f4f0e|Shared IWRAM engine state base.|
|080f4fc0|DAT_080f4fc0|000003ff|EQ_NEW|-|DMA3_1K_CHUNK_THRESHOLD|lit_dma3_1k_chunk_threshold_4fc0|080f4f4c,080f4f86|Last byte count below the next 1024-byte DMA3 chunk.|
|080f4fc4|PTR_DMA3SAD_080f4fc4|040000d4|REF_REUSE|040000d4|DMA3SAD|lit_dma3sad_4fc4|080f4f52,080f4f90,080f4fa6|DMA3 register block starting at the source-address register.|
|080f4fc8|DAT_080f4fc8|80000200|EQ_NEW|-|DMA3_COPY_1K_HALFWORD_CONTROL|lit_dma3_copy_1k_halfword_control_4fc8|080f4f58|Enable immediate DMA3 transfer of 512 halfwords.|
|080f4fcc|DAT_080f4fcc|fffffc00|EQ_NEW|-|DMA3_1K_CHUNK_BYTE_DELTA|lit_dma3_1k_chunk_byte_delta_4fcc|080f4f7e|Subtract one 1024-byte DMA3 chunk from the remaining length.|
|080f5048|PTR_DMA3SAD_080f5048|040000d4|REF_REUSE|040000d4|DMA3SAD|lit_dma3sad_5048|080f4fdc,080f5018,080f502e|DMA3 register block starting at the source-address register.|
|080f504c|DAT_080f504c|80000080|EQ_NEW|-|DMA3_COPY_256B_HALFWORD_CONTROL|lit_dma3_copy_256b_halfword_control_504c|080f4fe2|Enable immediate DMA3 transfer of 128 halfwords.|
|080f5050|DAT_080f5050|ffffff00|EQ_NEW|-|DMA3_256B_CHUNK_BYTE_DELTA|lit_dma3_256b_chunk_byte_delta_5050|080f5008|Subtract one 256-byte DMA3 chunk from the remaining length.|
|080f50ac|DAT_080f50ac|00004f82|EQ_NEW|-|SJIS_FULLWIDTH_ZERO_LE16|lit_sjis_fullwidth_zero_le16_50ac|080f5094|Little-endian halfword that emits Shift-JIS fullwidth zero bytes 0x82 and 0x4F.|

## 既有内联分派表

080f43d2 对 u16 输入类型减一，以无符号条件限制 0..7。080f43da 取基址，080f43de 取索引槽，080f43e0 的 0x4687 是 MOV PC,r0。八个表项为偶地址，保持 Thumb 状态。越界 080f43d6 直达 080f4430 的默认白色路径。现有八个 /pointer、operand 0 DEFAULT DATA、switch namespace、全部原生 symbol ID/alias、六个 COMPUTED_JUMP 和基址 ANALYSIS DATA 保留。080f4408 的计算跳转为 primary，其余五条为 non-primary。下列七个同址新增 USER_DEFINED primary 标签进入 GNU 源码。

| 地址 | 现有原生主名 | 新 USER primary / GAS 源标签 | 既有原生入边数 | 行为 |
|---|---|---|---:|---|
|080f43e8|switchD_080f43e0::switchdataD_080f43e8|card_type_color_dispatch|1|类型值减 1 后查表|
|080f4408|switchD_080f43e0::caseD_1|card_type_color_amber_case_1|2|输入 1，R31 G23 B0|
|080f4410|switchD_080f43e0::caseD_2|card_type_color_cyan_case_2|2|输入 2，R0 G31 B31，转入现有 B31 共用尾部|
|080f4416|switchD_080f43e0::caseD_3|card_type_color_cyan_case_3|2|输入 3，独立桩，R0 G31 B31|
|080f441c|switchD_080f43e0::caseD_4|card_type_color_red_cases_4_5|3|输入 4、5，R31 G1 B0|
|080f4424|switchD_080f43e0::caseD_6|card_type_color_cyan_entry|3|R0 G31 B31，转入共用尾部|
|080f442a|switchD_080f43e0::caseD_7|card_type_color_magenta|2|R31 G0 B31|

| 现有表项地址 | 输入 type | ROM u32 | GNU 偶地址表达式 | Ghidra 动作 |
|---|---|---:|---|---|
|080f43e8|01|080f4408|card_type_color_amber_case_1|保留|
|080f43ec|02|080f4410|card_type_color_cyan_case_2|保留|
|080f43f0|03|080f4416|card_type_color_cyan_case_3|保留|
|080f43f4|04|080f441c|card_type_color_red_cases_4_5|保留|
|080f43f8|05|080f441c|card_type_color_red_cases_4_5|保留|
|080f43fc|06|080f4424|card_type_color_cyan_entry|保留|
|080f4400|07|080f442a|card_type_color_magenta|保留|
|080f4404|08|080f4424|card_type_color_cyan_entry|保留|

## 目标及常量

已有 USER 主符号、ID 与入边保留。02001138 保留原生 primary run_campaign_card_select_handler_10_proto_row，本槽 GNU pin 到现有同值 gCardListDisplayBuf。080e7e0d、080f4a19 和 080fbad1 保留现有奇入口的派生符号和已建边，并按槽表增加字槽 DATA。080f4ad9 保留实际奇址引用，符号显示名由 Ghidra 派生，新增的明确符号仅为 R4 的偶址 Function。GNU 的五个槽逐条 pin 为对应偶入口名 +1，保持各自的 ROM 奇值。

| 新原生目标标签 | 地址 | GNU 定义位置 |
|---|---|---|
|gPuzzleCursorState|02006c30|constants/ewram.inc|
|gSoundEngineLargeFreqBuffer|02006f10|constants/ewram.inc|
|gActiveSoundChannelId|0200af10|constants/ewram.inc|
|gSramReadRoutinePtr|02029ea0|constants/ewram.inc|
|gSoundEngineStatePtr|03000020|constants/iwram.inc|
|gIwramIntrMain|03000044|constants/iwram.inc|
|gSceneFrameFlags|03000184|constants/iwram.inc|
|gInputHistoryControl|03000193|constants/iwram.inc|
|intr_main_dma_copy_anchor|08000228|asm/00_system_str_vija.s 第二个 ARM NOP 的同址标签|
|scene_bg_scroll_update_rules|09e4f444|asm/rom.s R7|
|system_init_start_text|09e4f484|asm/rom.s R7|
|input_history_secret_sequence|09e5f8d4|tools/rom-export/export_starter_deck.py 生成标签|

intr_main_dma_copy_anchor 原生及 GNU 均设为 08000228，等于已有 IntrMain_RetAddr+0x2c。原位置 mov r0,r0 与前后指令保留。此处是本段 R3 直接依赖的唯一段外代码目标新标签。080f4c8a–080f4c9c 以该地址减 IntrMain 算差值，再加 0x10，得 DMA byte 长 0x13c。080f4d54 复用已有 ARM 起点 IntrMain。

EQ_NEW 按职责写入现有常量域。CPU_SET_、DMA3_、SYSTEM_INITIAL_ 组写 constants/gba_mem.inc。GPRNG_、FRAME_ACTIVE_、SCENE_FRAME_、IWRAM_IRQ_ 组写 constants/iwram.inc。其余写 constants/card_info.inc 的新段条目。

| EQ_NEW 名 | 值 |
|---|---:|
|CPU_SET_FILL_26_HALFWORDS|0x0100001a|
|DMA3_1K_CHUNK_BYTE_DELTA|0xfffffc00|
|DMA3_1K_CHUNK_THRESHOLD|0x000003ff|
|DMA3_256B_CHUNK_BYTE_DELTA|0xffffff00|
|DMA3_CLEAR_EWRAM_WORDS_CONTROL|0x85010000|
|DMA3_CLEAR_IWRAM_WORDS_CONTROL|0x85001d80|
|DMA3_COPY_1K_HALFWORD_CONTROL|0x80000200|
|DMA3_COPY_256B_HALFWORD_CONTROL|0x80000080|
|FRAME_ACTIVE_COUNTER_VALUE_MASK|0x7fffffff|
|GPRNG_INPUT_RING_CONTROL_OFFSET|0x00000153|
|IWRAM_IRQ_BASE_BIOS_PARITY_OFFSET|0x00000236|
|OBJ_SHADOW_RESET_MARKER_OFFSET|0x00000401|
|PUZZLE_LOW_EWRAM_STATE_SIZE|0x00006ed0|
|PUZZLE_STARTING_DUEL_POINTS|0x00000bb8|
|SCENE_FRAME_FLAGS_TO_GPRNG_BIAS|0xfffffebc|
|SCENE_FRAME_READY_CLEAR_MASK|0x0000fffe|
|SCENE_FRAME_REENTRY_CLEAR_MASK|0x0000fffd|
|SJIS_FULLWIDTH_ZERO_LE16|0x00004f82|
|SOUND_CHANNEL_INVALID_ID|0x0000ffff|
|STANDARD_CHALLENGE_PROGRESS_OFFSET|0x00006cc8|
|STARTER_DECK_NAME_STRING_ID|0x000005e6|
|STARTER_DECK_ROW_TO_SETTINGS_OFFSET|0x000059dc|
|SYSTEM_INITIAL_IRQ_ENABLE_MASK|0x00002601|
|SYSTEM_INITIAL_WAITCNT_VALUE|0x00004014|

四个 4bpp 掩码与 F20-Seg-10 同为目的半字像素清位。FONT_JP_BUF_WIDTH_CLEAR_MASK 和 FONT_JP_BUF_HEIGHT_CLEAR_MASK 清 gFontJpCtx+8 的宽高位域。FONT_JP_X_LIMIT_MASK 和 FONT_JP_X_LIMIT_CLEAR_MASK 在 +0xa 同域复用。080f4fc0 的 0x3ff 是 DMA 比较阈值，080f4fcc 的 0xfffffc00 是有符号加数，均用 DMA 域。080f4560 复用 GSETTINGS_FONT_TABLE_OFF。080f4524–080f4530 写 EWRAM_BASE+0x53f0 位图首字 bit 0，08024b88–08024b9e 的既有查询在 entry 0 读同一位。constants/ewram.inc 中该常量保留名称和值，注释同步为 EWRAM_BASE 相对的条目位图偏移。0x0bb8 是 Duel Points 初始化，已有 LP/卡牌阈值分属别的字段。080f4998 复用 CHALLENGE_PAGE_STEP_CLEAR_MASK。本段在 080f4922 载入后对 gPrng+0x200 与 +0x204 清位 14–21，既有槽 080e3050 的消费者 080e301e 和 080e2f96 分别清同两个字段。0x4f82 用半字小端写出 82 4f，区分此前 sign-extended 0x824f 的使用形式。

## R4 disasm 计划

仅在 [080f4ad8,080f4ada) 设置 TMode=1，限制反汇编到单条 Thumb B 0x080f4ad8，新增原生 Function irq_fallback_spin，其 body 只含这两个字节。现有偶地址无符号、无 owner，奇地址已有 DEFAULT 动态符号 ID 4611686018562607833 和 080f4c7c operand 0 primary ANALYSIS DATA。保留动态符号身份与该入边。奇址显示名由 Ghidra 派生，只添加 080f4d50 operand 0 primary USER_DEFINED DATA → 080f4ad9。分支保持自跳转，原生无直接 CALL。080f4ada/4adb 无边、符号、owner，仍为原生未定义字节填充。GNU 用普通 Thumb 局部标签作为偶入口，标签 +1 保持指针值 080f4ad9。

```asm
irq_fallback_spin:
    b irq_fallback_spin                     @ 080f4ad8 fee7
    .zero 0x2
```

初始化写点 080f4c7a–080f4c7c 将其地址装入 gIntrTable slot 12。asm/00_system_str_vija.s 的 080001e4–080001f8 证明 ARM 到 Thumb 的间接取址和 BX。末端保持下一函数 080f4adc。当前函数清单从 35 更新为 36，仅新增该入口。

## R7 carve 计划

### asm/rom.s，旧 0x1E4F442 长 0x76

```asm
    .incbin "roms/2343.gba", 0x1E4F442, 0x2
scene_bg_scroll_update_rules:
    .word BG0HOFS
    .hword 0x0010, 0
    .word BG1HOFS
    .hword 0x0020, 0
    .word BG2HOFS
    .hword 0x0040, 0
    .word BG3HOFS
    .hword 0x0080, 0
    .word BG0VOFS
    .hword 0x0100, 0
    .word BG1VOFS
    .hword 0x0200, 0
    .word BG2VOFS
    .hword 0x0400, 0
    .word BG3VOFS
    .hword 0x0800, 0
system_init_start_text:
    .asciz "Start initialize\n"
    .incbin "roms/2343.gba", 0x1E4F496, 0x22
```

64 B 规则与 18 B 字符串分别从 09e4f444 和 09e4f484 开始。原生 09e4f444 保留现有 undefined4 和 080f4b58 ANALYSIS READ，增加同址 USER 主标签和 080f4b74 DATA。09e4f484 保留现有字符串数据及 080f4c54 ANALYSIS PARAM，增加同址 USER 主标签和 080f4d44 DATA。规则由 080f4b50/080f4b58/080f4b5c 逐条消费，GNU 侧结构化。字符串传给 release no-op。整个旧 anchor 仅 080f4b74、080f4d44、080f77b4 三个物理指针，09e4f498 对应 Seg-4 的 080f77b4，保留在末余 incbin 中。

### data/starter-deck.s，旧生成跨度 [09e5f884,09e5f8ea)

tools/rom-export/export_starter_deck.py 原将 50 个 16 位半字都解成 deck_card。080f44f2–080f451a 实际只读取首 40 个半字作卡牌数据。全 ROM 此区间只有 080f4558 → 09e5f884 与 080f48d8 → 09e5f8d4 两条物理引用。余 10 个 16 位半字是按键序列，080f48ca–080f48ce 传固定长度 10。080f48aa 与 080f48ac 的 LDRH 分别取环形缓冲和 ROM 序列的半字，080f48b2 将序列指针加 2。比较从环形索引 (head−count)&0xf 到 (head−1)&0xf 按下列存储次序。触发效果留待另有消费者证明。

生成器前段保留 40 项各占 16 位半字的 deck_card，从 0x1E5F8D4 另读 10 个 16 位小端半字，于 input_history_secret_sequence 标签后输出。保留旧末尾 0x1E5F8E8 原值 0x0000，称末尾半字。读取实际 ROM 序列，无需对比硬编码值。派生 data/starter-deck.s 是唯一预期内容变化，首 40 行 deck_card 内容和顺序保留。新尾代码如下。

```asm
input_history_secret_sequence:
    .hword 0x0040, 0x0040, 0x0080, 0x0080, 0x0020
    .hword 0x0010, 0x0020, 0x0010, 0x0002, 0x0001
    .hword 0
```

80+20+2=102 B，原 include 起讫和后继 09e5f8ea 不变。09e5f884 既有正式符号仍为 file_starter_deck_start。asm/rom.s 更新同一 include 的事实性注释（40 项卡牌、10 项按键、末半字），include 路径保留。原生 09e5f8d4 保留现有类型和 080f48ca ANALYSIS PARAM，增加同址 USER 主标签和 080f48d8 DATA。最终回编须验证全部 102 B，18,200 个资产的对照只允许此生成文件按计划变化。

### 既有外部资源

card_catalog_last_id_u16、font_jp_base_table、字符串 remap/指针表/正文及 ROM_REGION_CODE_ADDR 均已有正式实体或等值符号，按现义复用。三套挑战记录在 rom.s 已按实体名称和 12 B stride 另行划界。专家、标准和主题基址分别为 09e5e80c、09e5e620、09e5e9cc。本段读取 record+0 和主题 record+8，按现址既有 stride 前进。整 ROM 扫描的内部碰撞均位于非对齐或素材区，无真正内部代码或回调。复用已有标签及划界。

## R5 ASCII plate

35 个既有函数 ID、入口、body 和签名保留。以下正文全部 ASCII。R4 新增 1 处 plate。已有同地址的 doc/dev/eval/<地址>.plate.txt 同步，新入口单独登记。历史评审和历史提案保留。

### 080f413c init_font_jp_color_and_state

```text
Set the font output pointer from r0 and the tile-row pitch from the low halfword of r1. Replicate the low nibble of r2 into all four nibbles of the fill halfword at gFontJpCtx+0x28. Clear four counters at offsets 0x2C through 0x32 and set bit 2 of the mode byte at offset 0x15.
```

### 080f4174 render_font_jp_line_to_dest

```text
Draw one tile row of the 4bpp output from the byte-valued pixels at r0. Use the stored destination and fill value in gFontJpCtx, and insert nonzero pixels into successive destination nibbles. Return zero immediately when mode bit 7 at offset 0x14 is set. In the 4bpp path, advance the destination by 32 times the pitch at offset 0x2A. Return one while rows remain, or clear mode bit 2 and return zero after the last row.
```

### 080f42a0 store_ewram_ctx_ptr_and_clear_mode_flags

```text
Store the font buffer pointer in r0 at gFontJpCtx+0, then clear bits 0 and 4 of the mode byte at offset 0x15. Page initialization callers prepare the buffer for subsequent text rendering.
```

### 080f42b4 init_font_jp_render_context

```text
Clear 52 bytes of gFontJpCtx through BIOS CpuSet with a fixed zero halfword. Install buffer pointer r0, the low eight bits of r1 as tile width and the low eight bits of r2 as tile height. Derive the pixel bounds and choose the font bank from font_jp_base_table using the mode bits and gSettings language field. Set bit 4 of the mode byte at offset 0x15.
```

### 080f43c4 compute_card_type_highlight_color

```text
Map the low halfword of r0 to a BGR555 color through the eight-entry card_type_color_dispatch, with white as the default base color. A nonzero r1 scales each color component by three quarters before packing.
```

### 080f4468 init_starter_deck_display_state

```text
Initialize the starter-deck display and inventory flags. Set the high nibble of each catalog inventory flag byte to 3, retaining its low nibble, and install banlist rule set 9. Clear both display rows, copy the localized starter-deck name into the second row, and convert the forty card entries to catalog IDs for that row and the inventory. Set bit 0 of the word at EWRAM offset 0x53F0.
```

### 080f4564 rebuild_all_challenge_unlock_flags

```text
Clear 504 bytes of gDuelPuzzleProgress. Scan the Expert, Standard and Theme Duel record tables with their own count and unlock checks. For each passing entry, set the low two status bits and initialize the packed progress field where required. Theme Duel type 4 keeps the status bits alone and type 7 uses the scaled progress seed.
```

### 080f469c init_puzzle_cursor_state

```text
Clear eight bytes at gPuzzleCursorState, set the initial mode byte to 4 and initialize offsets 4 through 7 to 3.
```

### 080f46dc init_puzzle_scene_state

```text
Clear the low EWRAM puzzle-state region and select the initial puzzle language flag from the ROM region byte. Initialize the starter-deck display, challenge unlocks and puzzle cursor state, then set the Duel Points counter to 3000 and the unlocked-duelist field to 7.
```

### 080f473c init_puzzle_scene_with_charset

```text
Save the low three language bits from gSettings. Initialize the puzzle scene state and then restore the saved value through write_puzzle_charset_flag.
```

### 080f4764 update_key_input_state

```text
Read active-low KEYINPUT and update the held, newly pressed, released and repeated key fields in gPrng. When a newly pressed mask is nonzero, write it to the sixteen-halfword input history and advance the index in gInputHistoryControl modulo sixteen.
```

### 080f4884 match_key_seq_in_circular_buf

```text
Compare the r1 halfwords at r0 with the corresponding most recent entries in the key history. Use the index in gInputHistoryControl and start at (head-count)&15, advancing toward (head-1)&15. Return one for equality or an empty sequence, and zero for a mismatch or a length above fifteen.
```

### 080f48c8 check_key_seq_match

```text
Pass the ten masks at input_history_secret_sequence to match_key_seq_in_circular_buf and return its result. The stored order is Up, Up, Down, Down, Left, Right, Left, Right, B, A.
```

### 080f48dc clear_input_circular_buf

```text
Clear the sixteen key history halfwords from gPrng+0x172 down through gPrng+0x154. The system startup routine calls this after configuring the interrupt and wait-state registers.
```

### 080f48f8 set_active_page_handler

```text
Clear the callbacks at gPrng+0x1F4 and +0x1F8 and reset the packed page-state fields at offsets 0x200 through 0x208. Store the new Thumb page handler from r0 at gPrng+0x1F0 for main_dispatch_loop.
```

### 080f4a18 tick_scene_frame_driver

```text
Handle VBlank as the callback installed in interrupt table slot 2. Set the frame-ready flag and advance the frame counter at gPrng+0x20E. Increment each enabled 31-bit counter while preserving its high enable bit. If the frame callback guard is clear, set it, call the optional handler at gPrng+0x1F4, tick the sound engine and clear the guard.
```

### 080f4ad8 irq_fallback_spin

```text
Branch to this Thumb entry indefinitely. Hardware startup stores its odd address in interrupt table slot 12.
```

### 080f4adc commit_obj_shadow_list_to_oam

```text
When bit 0 of gPrng+0x174 is set, optionally sort the shadow list if bit 15 is set. Copy 0x400 bytes from the source at gPrng+0x1BC to OAM through DMA3. Clear all 128 shadow entries and reset the two list control bytes at offsets 0x400 and 0x401.
```

### 080f4b3c apply_rule_table_to_flagged_slots

```text
Apply eight BG scroll updates from scene_bg_scroll_update_rules. For each record, test its halfword activation mask against the flags at gPrng+0x174. If enabled, write the corresponding halfword from gPrng+0x1E0 to the record's BG scroll register.
```

### 080f4b78 tick_duel_puzzle_scene_frame

```text
Update keypad state, commit the OBJ shadow list, apply the enabled BG scroll updates, tick sound playback and advance the PRNG. The main dispatch loop calls these operations once per processed frame.
```

### 080f4b94 main_dispatch_loop

```text
Clear the frame-ready bit and wait for the VBlank callback to set it again. Increment the main-loop frame counter and tick the scene drivers. Call the optional callback at gPrng+0x1F8, then invoke the page handler at gPrng+0x1F0. Install tick_main_menu_scene when the handler slot is empty or when the current handler returns nonzero.
```

### 080f4c14 init_system_hardware_and_drivers

```text
Clear EWRAM and startup IWRAM through fixed-source DMA3 fills. Initialize the SRAM routines and the interrupt table, installing the VBlank and fallback Thumb callbacks. Copy the ARM interrupt image from IntrMain to gIwramIntrMain, then configure the BIOS vector, IE, DISPSTAT, IME and WAITCNT. Initialize the active page handler, clear key history, save BIOS checksum parity and initialize the audio engine.
```

### 080f4d90 run_game_main

```text
Initialize system hardware and invalidate the active sound-channel ID. Load the low EWRAM state through the initialized SRAM read routine and verify the puzzle checksum. If verification fails, clear the leading eight bytes and initialize the puzzle language flag from the ROM region byte. Install dispatch_game_text_scene_frame_handler and enter the frame dispatch loop.
```

### 080f4e18 game_str_id_to_row

```text
Search the sorted game_str_id_remap_table for the logical string ID in r0 using the length at game_str_id_remap_count. Return the matching table row or zero when no match is found.
```

### 080f4e74 zero_fill_by_halfword

```text
Clear the byte count in r1 at destination r0 with halfword writes and a final byte write when the count is odd.
```

### 080f4e98 zero_fill_halfword_wrapper

```text
Forward destination r0 and byte count r1 directly to zero_fill_by_halfword.
```

### 080f4ea4 copy_bytes_by_halfword

```text
Copy the byte count in r2 from r1 to r0. Transfer full halfwords first, then copy the final byte when the count is odd.
```

### 080f4ed0 copy_words_aligned

```text
Copy aligned 32-bit words from source r1 to destination r0. Use (r2+3) >> 2 to round the byte count up to words. Callers include commit_font_tiles_to_vram and pack_detail_bg_tile_load.
```

### 080f4ee8 copy_memory_by_word_blocks

```text
Copy from source r1 to destination r0 in eight-byte blocks using LDMIA and STMIA. Round the byte count r2 up to the next eight-byte boundary.
```

### 080f4f08 copy_memory_dma3_with_cpu_fallback

```text
Copy from r1 to r0 according to the mode bits at gPrng+0x174. Bit 12 selects copy_bytes_by_halfword and bit 13 selects BIOS CpuSet. Otherwise issue DMA3 halfword transfers in 1024-byte chunks and use halfword count for the remaining even byte length. Wait for DMA3 to finish before returning.
```

### 080f4fd0 copy_memory_dma3_chunked

```text
Copy the even byte count in r2 from r1 to r0 through DMA3. Send 256-byte blocks, advancing both addresses and polling DMA enable after each block. Send the remaining halfwords with a final transfer. The OAM commit passes a byte count of 0x400.
```

### 080f5054 copy_cstr_to_buf

```text
Copy the NUL-terminated string at r1 to r0, including the terminator. The final byte loaded in r0 is zero.
```

### 080f506c append_text_to_buf_end

```text
Find the NUL at the end of the destination string in r0. Copy the source string at r1 from that position and write a new terminator.
```

### 080f508c format_decimal_halfword_to_buf

```text
Append the decimal value in r1 to the destination string in r0 as Shift-JIS fullwidth digits. Form each digit as a little-endian halfword beginning with byte 0x82. Use a local NUL-terminated buffer, fill it from the least significant digit backward, and append the populated suffix.
```

### 080f50f0 format_decimal_byte_to_buf

```text
Append the decimal value in r1 to the destination string in r0 as ASCII digits. Use signed division and remainder to fill a local string from right to left, then append the populated suffix.
```

### 080f5148 expand_format_text_to_buf

```text
Copy the format string in r1 to the output at r0. On the first percent-s pair, append the substitution string in r2 followed by the unprocessed format suffix, then return. If there is no match, copy the format string and its NUL terminator.
```

## 消费者证据

| 事项 | 证据位置 | 置信度 |
|---|---|---|
|字体和类型色|asm/21_font_title_scene.s 的 080f42ca–080f42d0 调 CpuSet 填 26 个半字。080f42de–080f42fa 写宽高，080f4324–080f4334 写 X 极限。080f43d2–080f43e0 由减一和 MOV PC 派发。080f41d4–080f4222 中四个 AND 掩码对应位移 0、4、8、12。|high|
|卡组与标记|080f44b4–080f44bc 的 02001250+0x59dc 等于 02006c2c。080f44c2–080f44ee 用 0x5e6 取语言字符串。080f44f2–080f451a 循环读取 40 个 halfword。080f4524–080f4530 在 EWRAM+0x53f0 置 bit 0。|high|
|输入历史|080f4840–080f4870 用 gPrng+0x153 及相邻序列并维护环索引。080f489e–080f48b8 证明由 head−count 到 head−1 比较。080f48aa/080f48ac 分别 LDRH 读取环形缓冲和 ROM 序列，080f48b2 将序列指针加 2。080f48ca/080f48cc 指定按键表与长度。|high|
|帧等待和滚动规则|080f4a22–080f4a2c 设置 03000184 bit 0，080f4b9c–080f4bbe 清后等新帧。080f4b50 消费 mask，080f4b58 取寄存器指针，080f4b5c 写相应半字。|high|
|IRQ 源、回调和 DMA|080f4c66 将 080f4a18 的 Thumb 奇值写入 slot 2，asm/00_system_str_vija.s 的 08000138–08000140 将 VBlank 分派到该槽。080f4c7c 写 slot 12。080f4c82–080f4c9c 将 080000fc..08000238 复制到 03000044。080f4cac 更新 BIOS 向量。两种 DMA3 数据复制分别在 080f4f60–080f4f8a 与 080f4fea–080f5012 递进 1 KiB、256 B。|high|
|SRAM 与音频|080f4da6–080f4dac 从 02029ea0 取 SRAM read stub，asm/23_sound_cardlist_libc.s 中 init_sram_stubs_in_iwram 写入已复制的入口。080f4d96–080f4d9c 清活动声道，asm/21_font_title_scene.s 后段 set_channel_if_changed 以同地址对照声道 ID。080f4d16–080f4d1c 传入音频工作状态的指针槽 gSoundEngineStatePtr 和大频率缓冲地址。asm/23_sound_cardlist_libc.s 的 0810b312 保存指针槽地址，0810b368–0810b36a 将音频工作状态地址 03004c0c 写入槽内。|high|

## 验收与求助

复核 4,208 B 回拼、117 个槽的 ROM 字节与读槽 PC、八个偶地址分派表项、三个 §5.1 区间、一个确证 Thumb 新入口及 R7 次序和总长度。新增 EOL 与 plate 正文通过 ASCII 检查。独立评审后核对原生复导、按计划变化的单一生成文件以及全 ROM 逐字节结果。
