# Refine Proposal: F20-Seg-7 [080ef818..080f09e0)

## 段测绘

HEAD 57ded8cd，按总进度和路线图 §五 核对 [0x080ef818,0x080f09e0)，共 4552 B。原生既有 18 个函数、274 个 word（95 个原生 DEFAULT 主标签槽，179 个已有跳表数据）、30 处零对齐、一处 84 B 原始块。源码机器字节加现有对齐和原始片段可完整回拼，与原 ROM 逐字节一致。 [总进度](../refine-progress.md) [F20 路线图](20_anim_jp_tileblit.md)

原生快照位于 output/ghidra-runs/F20-Seg-7/。native-before.json SHA256 cfd59fe7071f7e4069f43270182130b4b4303e089b6fdd8e68516681926b3fda，native-target-incoming.json SHA256 b4664e25b4db5798c0324b3aca856391733a17307d31fef8536a5e7cea29fd77，function-context-before.json SHA256 a33e8af701eb2de32a9956199806097d3ff90b231281dcb8c77fc30dd2f4a57b。

| 入口 | 既有函数名 | 汇编行 |
|---|---|---:|
|080ef818|process_sio_deck_sync_frame|13738|
|080ef958|tick_sio_deck_sync_state|13933|
|080efa70|append_sio_deck_sync_packet|14109|
|080efb10|tick_sio_deck_sync_send_loop|14209|
|080efe48|read_sio_sync_slot_bit_field|14650|
|080efeec|recv_sio_deck_sync_packets|14745|
|080f00cc|fill_tilemap_rect_with_palette|14997|
|080f0134|count_glyph_col_positions|15072|
|080f0188|char_code_to_glyph_index|15123|
|080f0200|char_width_narrow_5|15193|
|080f0210|char_width_wide_10_or_12|15204|
|080f0274|measure_string_pixel_width|15216|
|080f02a4|get_char_width_class|15245|
|080f05d0|test_char_kinsoku_head|15491|
|080f0720|test_char_kinsoku_tail|15683|
|080f0754|encode_4bpp_nibbles_to_tile_row|15738|
|080f07ec|render_jp_glyph_rows_to_bg_vram|15828|
|080f08ec|render_jp_glyph_rows_to_bg_vram_alt|15972|

## 数据块分类

| 区间 | raw / OR1 整 ROM | 判定 | 证据 |
|---|---|---|---|
|[080f0220,080f0274)|两个偶值物理碰撞，09d5591e → 080f0226、09d51f4b → 080f023e。奇地址 0|§5.1|全块无 Ghidra 原生指令/数据/符号/函数体/入边，也无已知直接控制流或 PC literal 入边。命中位于 09ce822c..09db9c10 字库后段资产区，物理起点 mod4 为 2/3，前后是连续低值字节，命中是第一段内部偶指令地址，与叶片起址不同。|
|[09e4f422,09e4f442)|080f07e8 → 09e4f422，奇地址和内部地址 0|R7|080f0760/080f0772/080f0776 读完整 16 项输入 1bpp nibble 到 4bpp lane 模式。|

对齐各 2 B，起址 080ef8da, 080ef96e, 080efa42, 080efa96, 080efad6, 080efb0a, 080efbae, 080efc5e, 080efcbe, 080efe2a, 080efe46, 080efece, 080efeea, 080f00ca, 080f0132, 080f015e, 080f0186, 080f01ce, 080f01fe, 080f02ce, 080f061e, 080f063e, 080f0676, 080f06a2, 080f06be, 080f06fe, 080f0742, 080f08b6, 080f08ea, 080f09de。整 ROM 去重后只在 08290719 命中 080f08ea 对齐的 OR1 值 080f08eb。源在非对齐资产位置，目标为渲染函数尾部对齐字节，原生无数据边和指令入口，维持现有对齐。

84 B 可解释为两套紧邻的 Thumb 叶片字串宽度循环，但无已确认入口。起址 080f0220 的窄字节循环用 gFontJpCtx+8 bit1 累加 5 或 6，080f0248 的双字节循环累加 10 或 12。两套分别在 080f0240、080f026c 返回并带本地 gFontJpCtx 字面量。扫过 25 个跟踪汇编模块的 Thumb/ARM 直接分支、PC 相对 literal load 和 Thumb ADR，对裸块、对齐及 R7 表均无命中。前函数 080f021a 已 bx lr，随后是 080f021c 数据槽。080f0274 是有调用者的独立宽度计数入口。§5.1 登记 [080f0220,080f0274)，原样保留。

## R1–R3 槽计划

95 个槽为 16 个 REF_REUSE、33 个 REF_ADD、35 个 EQ_NEW、11 个 EQ_REUSE。新增 USER_DEFINED primary 槽标签，保持原类型及所有读槽边。REF_ADD 增加 operand 0 primary USER_DEFINED DATA。REF_REUSE 保持已存在的 target、operand、source 与 primary。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080ef8dc|PTR_IME_080ef8dc|04000208|REF_REUSE|04000208|IME|sio_frame_ime_f8dc|080ef826|Master interrupt enable register.|
|080ef8e0|DAT_080ef8e0|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_frame_work_base_f8e0|080ef82c|Low-level SIO link work area.|
|080ef8e4|DAT_080ef8e4|00000341|EQ_NEW|-|SIO_LINK_RX_COMPLETE_FLAG_OFFSET|sio_frame_sio_link_rx_complete_flag_offset_f8e4|080ef84c|Byte set when a receive record is ready for checksum validation.|
|080ef8e8|DAT_080ef8e8|00000342|EQ_NEW|-|SIO_LINK_FRAME_RESULT_OFFSET|sio_frame_sio_link_frame_result_offset_f8e8|080ef860|Halfword collecting per-player checksum success and error bits.|
|080ef8ec|DAT_080ef8ec|0000041c|EQ_REUSE|-|SIO_LINK_PLAYER_LOOP_OFFSET|sio_frame_sio_link_player_loop_offset_f8ec|080ef86a|Offset of the temporary player loop index used for receive processing.|
|080ef8f0|DAT_080ef8f0|00000432|EQ_NEW|-|SIO_LINK_FRAME_CHECKSUM_OFFSET|sio_frame_sio_link_frame_checksum_offset_f8f0|080ef874|Offset of the temporary 16-bit checksum sum.|
|080ef8f4|DAT_080ef8f4|030006f8|REF_ADD|030006f8|gSioLinkCompletedRxPtr|sio_frame_gsiolinkcompletedrxptr_f8f4|080ef88a|Address holding the saved pointer to the completed receive records.|
|080ef8f8|DAT_080ef8f8|ffff0000|EQ_NEW|-|SIO_LINK_VALID_CHECKSUM_SHIFTED|sio_frame_sio_link_valid_checksum_shifted_f8f8|080ef8b6|Left-shifted 0xFFFF checksum sum used to test a complete receive record.|
|080ef94c|DAT_080ef94c|05000004|EQ_NEW|-|CPU_SET_FILL_4_WORDS|sio_frame_cpu_set_fill_4_words_f94c|080ef916|BIOS CpuSet fixed-source fill of four words from the zero stack word.|
|080ef950|DAT_080ef950|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_frame_work_base_f950|080ef926|Low-level SIO link work area.|
|080ef954|DAT_080ef954|00000342|EQ_NEW|-|SIO_LINK_FRAME_RESULT_OFFSET|sio_frame_sio_link_frame_result_offset_f954|080ef92e|Halfword collecting per-player checksum success and error bits.|
|080ef970|DAT_080ef970|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_poll_work_base_f970|080ef95c|Low-level SIO link work area.|
|080ef974|DAT_080ef974|0000033f|EQ_REUSE|-|SIO_LINK_STATUS_FLAG_OFFSET|sio_poll_sio_link_status_flag_offset_f974|080ef95e|Offset of the low-level serial driver state byte.|
|080efa44|DAT_080efa44|0000042c|EQ_REUSE|-|SIO_LINK_CONTROL_SNAPSHOT_OFFSET|sio_poll_sio_link_control_snapshot_offset_fa44|080ef978|Offset of the saved SIOCNT value used to select a local player slot.|
|080efa48|PTR_SIOCNT_080efa48|04000128|REF_REUSE|04000128|SIOCNT|sio_poll_siocnt_fa48|080ef97c|Serial control register and adjacent send halfword.|
|080efa4c|PTR_IME_080efa4c|04000208|REF_REUSE|04000208|IME|sio_poll_ime_fa4c|080ef9a4|Master interrupt enable register.|
|080efa50|PTR_IE_080efa50|04000200|REF_REUSE|04000200|IE|sio_poll_ie_fa50|080ef9a8|Interrupt enable register.|
|080efa54|DAT_080efa54|0000ff7f|EQ_NEW|-|IE_SERIAL_CLEAR_MASK|sio_poll_ie_serial_clear_mask_fa54|080ef9ac|Mask used to disable the Serial interrupt before enabling Timer 3.|
|080efa58|PTR_IF_080efa58|04000202|REF_REUSE|04000202|IF|sio_poll_if_fa58|080ef9c8|Interrupt request flags register used to acknowledge Serial and Timer 3 events.|
|080efa5c|DAT_080efa5c|0000b1fc|EQ_REUSE|-|SIO_LINK_TIMER3_RELOAD|sio_poll_sio_link_timer3_reload_fa5c|080ef9d0|Timer 3 reload value used while initializing the serial link.|
|080efa60|DAT_080efa60|0000033e|EQ_REUSE|-|SIO_LINK_MASTER_FLAG_OFFSET|sio_poll_sio_link_master_flag_offset_fa60|080ef9d4,080efa14|Offset of the flag enabling the master serial path.|
|080efa64|DAT_080efa64|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_poll_work_base_fa64|080ef9e2,080efa04,080efa22|Low-level SIO link work area.|
|080efa68|DAT_080efa68|0000033f|EQ_REUSE|-|SIO_LINK_STATUS_FLAG_OFFSET|sio_poll_sio_link_status_flag_offset_fa68|080ef9f6|Offset of the low-level serial driver state byte.|
|080efa6c|DAT_080efa6c|00000434|EQ_NEW|-|SIO_LINK_POLL_RESULT_OFFSET|sio_poll_sio_link_poll_result_offset_fa6c|080efa06,080efa24|Halfword containing status bits returned by the serial link state poll.|
|080efa98|DAT_080efa98|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_tx_append_work_base_fa98|080efa76|Low-level SIO link work area.|
|080efa9c|DAT_080efa9c|0000042c|EQ_REUSE|-|SIO_LINK_CONTROL_SNAPSHOT_OFFSET|sio_tx_append_sio_link_control_snapshot_offset_fa9c|080efa78|Offset of the saved SIOCNT value used to select a local player slot.|
|080efad8|DAT_080efad8|00000414|EQ_NEW|-|SIO_LINK_CHUNK_CURSOR_OFFSET|sio_tx_append_sio_link_chunk_cursor_offset_fad8|080efac2|Offset of the two halfword cursors tracking link record chunks.|
|080efb0c|DAT_080efb0c|030003aa|REF_ADD|030003aa|gSioLinkTxRecordPayload|sio_tx_append_gsiolinktxrecordpayload_fb0c|080efae8|Transmit record body immediately after the type and size halfword.|
|080efbb0|DAT_080efbb0|030007b4|REF_ADD|030007b4|gSioLinkChunkCursors|sio_tx_tick_gsiolinkchunkcursors_fbb0|080efb5e|Base of the two halfword chunk cursors for the active link records.|
|080efc60|DAT_080efc60|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_tx_tick_work_base_fc60|080efbcc,080efc0a|Low-level SIO link work area.|
|080efc64|DAT_080efc64|000001ff|EQ_NEW|-|SIO_LINK_RECORD_LENGTH_MASK|sio_tx_tick_sio_link_record_length_mask_fc64|080efbd6|Extract the low nine bits of the link record length field.|
|080efc68|DAT_080efc68|030007b0|REF_ADD|030007b0|gSioLinkChunkCounts|sio_tx_tick_gsiolinkchunkcounts_fc68|080efbe0|Base of the two halfword record chunk counts.|
|080efc6c|PTR_SIOCNT_080efc6c|04000128|REF_REUSE|04000128|SIOCNT|sio_tx_tick_siocnt_fc6c|080efc32|Serial control register and adjacent send halfword.|
|080efc88|DAT_080efc88|030007b0|REF_ADD|030007b0|gSioLinkChunkCounts|sio_tx_tick_gsiolinkchunkcounts_fc88|080efc72|Base of the two halfword record chunk counts.|
|080efcc0|DAT_080efcc0|030003a8|REF_ADD|030003a8|gSioLinkTxRecord|sio_tx_tick_gsiolinktxrecord_fcc0|080efc9e|SIO transmit record starting with its type and size header.|
|080efd30|DAT_080efd30|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_tx_tick_work_base_fd30|080efcc4|Low-level SIO link work area.|
|080efd34|DAT_080efd34|030007b0|REF_ADD|030007b0|gSioLinkChunkCounts|sio_tx_tick_gsiolinkchunkcounts_fd34|080efcc8|Base of the two halfword record chunk counts.|
|080efd38|DAT_080efd38|000001ff|EQ_NEW|-|SIO_LINK_RECORD_LENGTH_MASK|sio_tx_tick_sio_link_record_length_mask_fd38|080efcdc|Extract the low nine bits of the link record length field.|
|080efd3c|PTR_SIOCNT_080efd3c|04000128|REF_REUSE|04000128|SIOCNT|sio_tx_tick_siocnt_fd3c|080efce4|Serial control register and adjacent send halfword.|
|080efd7c|DAT_080efd7c|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_tx_tick_work_base_fd7c|080efd40|Low-level SIO link work area.|
|080efd80|PTR_SIOCNT_080efd80|04000128|REF_REUSE|04000128|SIOCNT|sio_tx_tick_siocnt_fd80|080efd50|Serial control register and adjacent send halfword.|
|080efd98|DAT_080efd98|030007b0|REF_ADD|030007b0|gSioLinkChunkCounts|sio_tx_tick_gsiolinkchunkcounts_fd98|080efd86|Base of the two halfword record chunk counts.|
|080efe2c|DAT_080efe2c|030003a8|REF_ADD|030003a8|gSioLinkTxRecord|sio_tx_tick_gsiolinktxrecord_fe2c|080efdac|SIO transmit record starting with its type and size header.|
|080efe30|DAT_080efe30|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_tx_tick_work_base_fe30|080efdc0|Low-level SIO link work area.|
|080efed0|DWORD_080efed0|0300044c|REF_ADD|0300044c|gSioLinkRxAssembly|sio_control_recv_gsiolinkrxassembly_fed0|080efe92|Base of the per-player 0xA2-byte receive assembly buffers.|
|080efed4|DWORD_080efed4|000001ff|EQ_NEW|-|SIO_LINK_RECORD_LENGTH_MASK|sio_control_recv_sio_link_record_length_mask_fed4|080efe9e|Extract the low nine bits of the link record length field.|
|080efed8|DWORD_080efed8|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_control_recv_work_base_fed8|080efeb2|Low-level SIO link work area.|
|080efedc|DWORD_080efedc|00000414|EQ_NEW|-|SIO_LINK_CHUNK_CURSOR_OFFSET|sio_control_recv_sio_link_chunk_cursor_offset_fedc|080efec2|Offset of the two halfword cursors tracking link record chunks.|
|080f008c|DAT_080f008c|030007d6|REF_ADD|030007d6|gSioLinkPollPackets|sio_rx_poll_gsiolinkpollpackets_008c|080efefa|Buffer where the low-level poll writes up to two validated 16-byte packets.|
|080f0090|PTR_SIOCNT_080f0090|04000128|REF_REUSE|04000128|SIOCNT|sio_rx_poll_siocnt_0090|080eff02|Serial control register and adjacent send halfword.|
|080f0094|DAT_080f0094|fffffbca|EQ_NEW|-|SIO_LINK_POLL_BUFFER_TO_WORK_BIAS|sio_rx_poll_sio_link_poll_buffer_to_work_bias_0094|080eff42,080f004a|Signed offset from the poll packet buffer back to gSioLinkWork.|
|080f0098|DAT_080f0098|00000436|EQ_NEW|-|SIO_LINK_POLL_BUFFER_OFFSET|sio_rx_poll_sio_link_poll_buffer_offset_0098|080eff50|Offset of the serial poll's two 16-byte packet outputs from gSioLinkWork.|
|080f009c|DAT_080f009c|000001ff|EQ_NEW|-|SIO_LINK_RECORD_LENGTH_MASK|sio_rx_poll_sio_link_record_length_mask_009c|080eff80|Extract the low nine bits of the link record length field.|
|080f00a0|DAT_080f00a0|0000033a|EQ_NEW|-|SIO_LINK_RX_MESSAGE_COUNT_OFFSET|sio_rx_poll_sio_link_rx_message_count_offset_00a0|080eff94|Base of the per-player receive message counters.|
|080f00a4|DAT_080f00a4|030007b4|REF_ADD|030007b4|gSioLinkChunkCursors|sio_rx_poll_gsiolinkchunkcursors_00a4|080effc2,080effdc,080f0064|Base of the two halfword chunk cursors for the active link records.|
|080f00a8|DAT_080f00a8|030007d2|REF_ADD|030007d2|gSioLinkFrameChecksum|sio_rx_poll_gsiolinkframechecksum_00a8|080efff4|Scratch halfword copied from the per-channel halfword at the start of link work before copying a short received packet.|
|080f00ac|DAT_080f00ac|030007bc|REF_ADD|030007bc|gSioLinkPlayerLoop|sio_rx_poll_gsiolinkplayerloop_00ac|080f0070|Address of the player cursor used by the serial receive loop.|
|080f00b0|DAT_080f00b0|00000346|EQ_REUSE|-|SIO_LINK_INIT_HALFWORD_OFFSET|sio_rx_poll_sio_link_init_halfword_offset_00b0|080f007e|Link status halfword written after polling both receive channels.|
|080f00b4|DAT_080f00b4|00000432|EQ_NEW|-|SIO_LINK_FRAME_CHECKSUM_OFFSET|sio_rx_poll_sio_link_frame_checksum_offset_00b4|080f0084|Offset of the receive result halfword returned by this function.|
|080f0160|DWORD_080f0160|02000000|REF_ADD|02000000|EWRAM_BASE|glyph_cols_ewram_base_0160|080f013a|EWRAM base used to load the active language from gSettings.|
|080f0164|DWORD_080f0164|00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|glyph_cols_settings_offset_0164|080f013c|Offset of the settings byte from EWRAM_BASE.|
|080f01ac|PTR_font_jp_sjis_lookup_count_080f01ac|09ba2430|REF_REUSE|09ba2430|font_jp_sjis_lookup_count|sjis_glyph_font_jp_sjis_lookup_count_01ac|080f0190|Existing halfword count of the Shift-JIS lookup table.|
|080f01b0|DAT_080f01b0|0000efff|EQ_NEW|-|FONT_JP_PACKED_CODE_THRESHOLD|sjis_glyph_font_jp_packed_code_threshold_01b0|080f0196|Codes above 0xEFFF use the direct packed glyph-index path.|
|080f01d0|PTR_font_jp_sjis_lookup_table_080f01d0|09ba1524|REF_REUSE|09ba1524|font_jp_sjis_lookup_table|sjis_glyph_font_jp_sjis_lookup_table_01d0|080f01b4|Existing sorted table of Shift-JIS glyph codes.|
|080f020c|DAT_080f020c|02006ed0|REF_ADD|02006ed0|gFontJpCtx|narrow_width_font_ctx_020c|080f0200|Font rendering context, with glyph width mode in the flags at offset 8.|
|080f021c|DAT_080f021c|02006ed0|REF_ADD|02006ed0|gFontJpCtx|wide_width_font_ctx_021c|080f0210|Font rendering context, with glyph width mode in the flags at offset 8.|
|080f02d0|DAT_080f02d0|080f02d4|REF_ADD|080f02d4|font_wrap_prefix_dispatch|wrap_prefix_dispatch_table_02d0|080f02c6|Base of the existing 179-entry even local jump table. The dispatcher uses MOV PC.|
|080f0620|PTR_font_jp_sjis_lookup_table_080f0620|09ba1524|REF_REUSE|09ba1524|font_jp_sjis_lookup_table|kinsoku_head_font_jp_sjis_lookup_table_0620|080f05d6|Existing sorted table of Shift-JIS glyph codes.|
|080f0624|DAT_080f0624|000082a5|EQ_NEW|-|SJIS_HIRAGANA_SMALL_E|kinsoku_head_sjis_hiragana_small_e_0624|080f05e6|Shift-JIS small hiragana e, tested as a line-head boundary.|
|080f0628|DAT_080f0628|0000815e|EQ_NEW|-|SJIS_FULLWIDTH_SOLIDUS|kinsoku_head_sjis_fullwidth_solidus_0628|080f05f2|Shift-JIS fullwidth solidus, used as a line-head comparison boundary.|
|080f0640|DAT_080f0640|00008148|EQ_NEW|-|SJIS_FULLWIDTH_QUESTION_MARK|kinsoku_head_sjis_fullwidth_question_mark_0640|080f062c|Shift-JIS fullwidth question mark, tested for the line-head restriction.|
|080f065c|DAT_080f065c|0000817a|EQ_NEW|-|SJIS_RIGHT_BLACK_LENTICULAR_BRACKET|kinsoku_head_sjis_right_black_lenticular_bracket_065c|080f0644|Shift-JIS right black lenticular bracket, tested as a line-head boundary.|
|080f0664|DAT_080f0664|00008178|EQ_NEW|-|SJIS_RIGHT_WHITE_CORNER_BRACKET|kinsoku_head_sjis_right_white_corner_bracket_0664|080f0660|Shift-JIS right white corner bracket, tested as a line-head boundary.|
|080f0678|DAT_080f0678|000082a1|EQ_NEW|-|SJIS_HIRAGANA_SMALL_I|kinsoku_head_sjis_hiragana_small_i_0678|080f0668|Shift-JIS small hiragana i, tested for the line-head restriction.|
|080f067c|DAT_080f067c|000082a3|EQ_NEW|-|SJIS_HIRAGANA_SMALL_U|kinsoku_head_sjis_hiragana_small_u_067c|080f0672|Shift-JIS small hiragana u, tested for the line-head restriction.|
|080f06a4|DAT_080f06a4|00008344|EQ_NEW|-|SJIS_KATAKANA_SMALL_U|kinsoku_head_sjis_katakana_small_u_06a4|080f0680|Shift-JIS small katakana u, tested as a line-head boundary.|
|080f06ac|DAT_080f06ac|000082e1|EQ_NEW|-|SJIS_HIRAGANA_SMALL_YA|kinsoku_head_sjis_hiragana_small_ya_06ac|080f06a8|Shift-JIS small hiragana ya, tested for the line-head restriction.|
|080f06c0|DAT_080f06c0|00008340|EQ_NEW|-|SJIS_KATAKANA_SMALL_A|kinsoku_head_sjis_katakana_small_a_06c0|080f06b0|Shift-JIS small katakana a, tested for the line-head restriction.|
|080f06c8|DAT_080f06c8|00008342|EQ_NEW|-|SJIS_KATAKANA_SMALL_I|kinsoku_head_sjis_katakana_small_i_06c8|080f06c4|Shift-JIS small katakana i, tested for the line-head restriction.|
|080f06e4|DAT_080f06e4|00008383|EQ_NEW|-|SJIS_KATAKANA_SMALL_YA|kinsoku_head_sjis_katakana_small_ya_06e4|080f06cc|Shift-JIS small katakana ya, tested as a line-head boundary.|
|080f06e8|DAT_080f06e8|00008362|EQ_NEW|-|SJIS_KATAKANA_SMALL_TSU|kinsoku_head_sjis_katakana_small_tsu_06e8|080f06e0|Shift-JIS small katakana tsu, tested for the line-head restriction.|
|080f0700|DAT_080f0700|00008387|EQ_NEW|-|SJIS_KATAKANA_SMALL_YO|kinsoku_head_sjis_katakana_small_yo_0700|080f06ec|Shift-JIS small katakana yo, tested for the line-head restriction.|
|080f0714|DAT_080f0714|00008396|EQ_NEW|-|SJIS_KATAKANA_SMALL_KE|kinsoku_head_sjis_katakana_small_ke_0714|080f0704|Shift-JIS small katakana ke, tested for the line-head restriction.|
|080f0744|PTR_font_jp_sjis_lookup_table_080f0744|09ba1524|REF_REUSE|09ba1524|font_jp_sjis_lookup_table|kinsoku_tail_font_jp_sjis_lookup_table_0744|080f0726|Existing sorted table of Shift-JIS glyph codes.|
|080f0748|DAT_080f0748|00008169|EQ_NEW|-|SJIS_FULLWIDTH_LEFT_PAREN|kinsoku_tail_sjis_fullwidth_left_paren_0748|080f0732|Shift-JIS fullwidth left parenthesis, the first code in the opening-bracket run.|
|080f07e8|DWORD_080f07e8|09e4f422|REF_ADD|09e4f422|font_1bpp_nibble_to_4bpp_lanes|glyph_mask_blit_font_1bpp_nibble_to_4bpp_lanes_07e8|080f0760|Expand each four-bit glyph mask to four one-bit markers in 4bpp pixel lanes.|
|080f08b8|DWORD_080f08b8|09e5f844|REF_ADD|09e5f844|font_jp_glyph_height_table|wide_glyph_blit_font_jp_glyph_height_table_08b8|080f0804|Glyph height lookup bank at font_jp_dim_table plus 0x10.|
|080f08bc|DWORD_080f08bc|02006ed0|REF_ADD|02006ed0|gFontJpCtx|wide_glyph_blit_font_ctx_08bc|080f0806,080f089c|Font rendering context controlling glyph bank and BG tile pitch.|
|080f08c0|DWORD_080f08c0|09e5f834|REF_REUSE|09e5f834|font_jp_dim_table|wide_glyph_blit_font_jp_dim_table_08c0|080f0816|Base of the wide glyph width lookup selected by the font flag.|
|080f08c4|DWORD_080f08c4|09e5f854|REF_REUSE|09e5f854|font_jp_base_table|wide_glyph_blit_font_jp_base_table_08c4|080f083a|Existing table of font glyph data bases.|
|080f08c8|DWORD_080f08c8|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|wide_glyph_blit_bg_char_base_08c8|080f0860,080f08ae|BG character VRAM base at VRAM plus 0x4000.|
|080f09b4|DWORD_080f09b4|09e5f844|REF_ADD|09e5f844|font_jp_glyph_height_table|narrow_glyph_blit_font_jp_glyph_height_table_09b4|080f0904|Glyph height lookup bank at font_jp_dim_table plus 0x10.|
|080f09b8|DWORD_080f09b8|02006ed0|REF_ADD|02006ed0|gFontJpCtx|narrow_glyph_blit_font_ctx_09b8|080f0906,080f099a|Font rendering context controlling glyph bank and BG tile pitch.|
|080f09bc|DWORD_080f09bc|09e5f854|REF_REUSE|09e5f854|font_jp_base_table|narrow_glyph_blit_font_jp_base_table_09bc|080f093a|Existing table of font glyph data bases.|
|080f09c0|DWORD_080f09c0|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|narrow_glyph_blit_bg_char_base_09c0|080f0962,080f09ac|BG character VRAM base at VRAM plus 0x4000.|

## 既有 179 项内联分派表

080f02c4–080f02cc 用 (首字节-9) 乘 4 取地址，MOV PC,r0 在 Thumb 状态直接跳转，179 个表项都保持偶值。080f02b2 的 signed 检查让首字节 >=0x80 提前离开，表的高位项仍逐项保值。原生 179 条有效 operand 0 DEFAULT DATA（119 个 /pointer 和 60 个 /undefined *）保持类型、操作数、来源与 ID。GAS 逐槽改为同地址本地标签表达式，不加 1。

| 地址 | 现有原生主名 | 新 USER primary / GAS 源标签 | 既有原生入边数 | 行为 |
|---|---|---|---:|---|
|080f02d4|switchD_080f02cc::switchdataD_080f02d4|font_wrap_prefix_dispatch|1|按输入 byte - 9 索引|
|080f05a0|switchD_080f02cc::caseD_25|font_wrap_prefix_skip_escaped_byte|3|跳过 % 或 @ 后的一个额外字节并继续|
|080f05a4|switchD_080f02cc::caseD_21|font_wrap_prefix_count_then_stop|14|把当前字符算一列，再结束|
|080f05a6|switchD_080f02cc::caseD_9|font_wrap_prefix_finish_boundary|6|遇到边界返回当前列数，至少为 1|
|080f05ac|switchD_080f02cc::caseD_2e|font_wrap_prefix_count_dot|2|计当前点号，仅当下一字节也是点号则续读|
|080f05b6|switchD_080f02cc::caseD_b|font_wrap_prefix_count_and_continue|160|计当前普通字符后推进指针|

保存 6 地址现有 ANALYSIS 标签及其符号 ID、非主 alias、switch 计算跳转边及所有表项 DATA。只加同址 USER_DEFINED 主符号。GAS 将 6 个原生旧主符号对应源定义换为同址新名。080f02c2 的既有 B 分支改用 font_wrap_prefix_count_and_continue，物理目标仍为 080f05b6。第一个数据槽的既有 switchdata 分析标签及其入引用保持。

| 现有表项地址 | 输入 byte | ROM u32 | GNU 偶地址表达式 | Ghidra 动作 |
|---|---|---:|---|---|
|080f02d4|09|080f05a6|font_wrap_prefix_finish_boundary|保留|
|080f02d8|0a|080f05a6|font_wrap_prefix_finish_boundary|保留|
|080f02dc|0b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f02e0|0c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f02e4|0d|080f05a6|font_wrap_prefix_finish_boundary|保留|
|080f02e8|0e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f02ec|0f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f02f0|10|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f02f4|11|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f02f8|12|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f02fc|13|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0300|14|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0304|15|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0308|16|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f030c|17|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0310|18|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0314|19|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0318|1a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f031c|1b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0320|1c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0324|1d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0328|1e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f032c|1f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0330|20|080f05a6|font_wrap_prefix_finish_boundary|保留|
|080f0334|21|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f0338|22|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f033c|23|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0340|24|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0344|25|080f05a0|font_wrap_prefix_skip_escaped_byte|保留|
|080f0348|26|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f034c|27|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0350|28|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0354|29|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0358|2a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f035c|2b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0360|2c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0364|2d|080f05a6|font_wrap_prefix_finish_boundary|保留|
|080f0368|2e|080f05ac|font_wrap_prefix_count_dot|保留|
|080f036c|2f|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f0370|30|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0374|31|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0378|32|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f037c|33|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0380|34|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0384|35|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0388|36|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f038c|37|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0390|38|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0394|39|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0398|3a|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f039c|3b|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f03a0|3c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03a4|3d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03a8|3e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03ac|3f|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f03b0|40|080f05a0|font_wrap_prefix_skip_escaped_byte|保留|
|080f03b4|41|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03b8|42|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03bc|43|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03c0|44|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03c4|45|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03c8|46|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03cc|47|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03d0|48|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03d4|49|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03d8|4a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03dc|4b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03e0|4c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03e4|4d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03e8|4e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03ec|4f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03f0|50|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03f4|51|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03f8|52|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f03fc|53|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0400|54|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0404|55|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0408|56|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f040c|57|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0410|58|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0414|59|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0418|5a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f041c|5b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0420|5c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0424|5d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0428|5e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f042c|5f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0430|60|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0434|61|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0438|62|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f043c|63|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0440|64|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0444|65|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0448|66|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f044c|67|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0450|68|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0454|69|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0458|6a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f045c|6b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0460|6c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0464|6d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0468|6e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f046c|6f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0470|70|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0474|71|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0478|72|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f047c|73|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0480|74|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0484|75|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0488|76|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f048c|77|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0490|78|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0494|79|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0498|7a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f049c|7b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04a0|7c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04a4|7d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04a8|7e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04ac|7f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04b0|80|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04b4|81|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04b8|82|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04bc|83|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04c0|84|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04c4|85|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04c8|86|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04cc|87|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04d0|88|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04d4|89|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04d8|8a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04dc|8b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04e0|8c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04e4|8d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04e8|8e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04ec|8f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04f0|90|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f04f4|91|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f04f8|92|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f04fc|93|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f0500|94|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f0504|95|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0508|96|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f050c|97|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0510|98|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0514|99|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0518|9a|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f051c|9b|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0520|9c|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0524|9d|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0528|9e|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f052c|9f|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0530|a0|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0534|a1|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f0538|a2|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f053c|a3|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0540|a4|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0544|a5|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0548|a6|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f054c|a7|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0550|a8|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0554|a9|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0558|aa|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f055c|ab|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f0560|ac|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0564|ad|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0568|ae|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f056c|af|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0570|b0|080f05a4|font_wrap_prefix_count_then_stop|保留|
|080f0574|b1|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0578|b2|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f057c|b3|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0580|b4|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0584|b5|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0588|b6|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f058c|b7|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0590|b8|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0594|b9|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f0598|ba|080f05b6|font_wrap_prefix_count_and_continue|保留|
|080f059c|bb|080f05a4|font_wrap_prefix_count_then_stop|保留|

## 目标及常量

| REF 地址 | 既有主符号 | 计划主符号 | 既有原生入边数量 |
|---|---|---|---:|
|02000000|EWRAM_BASE|EWRAM_BASE|301|
|02006ed0|gFontJpCtx|gFontJpCtx|148|
|030003a0|gSioLinkWork|gSioLinkWork|10|
|030003a8|DAT_030003a8|gSioLinkTxRecord|4|
|030003aa|DAT_030003aa|gSioLinkTxRecordPayload|1|
|0300044c|DAT_0300044c|gSioLinkRxAssembly|2|
|030006f8|DAT_030006f8|gSioLinkCompletedRxPtr|5|
|030007b0|DAT_030007b0|gSioLinkChunkCounts|5|
|030007b4|DAT_030007b4|gSioLinkChunkCursors|5|
|030007bc|DAT_030007bc|gSioLinkPlayerLoop|14|
|030007d2|DAT_030007d2|gSioLinkFrameChecksum|7|
|030007d6|DAT_030007d6|gSioLinkPollPackets|2|
|04000128|SIOCNT|SIOCNT|28|
|04000200|IE|IE|31|
|04000202|IF|IF|3|
|04000208|IME|IME|33|
|080f02d4|switchdataD_080f02d4|font_wrap_prefix_dispatch|1|
|09ba1524|font_jp_sjis_lookup_table|font_jp_sjis_lookup_table|7|
|09ba2430|font_jp_sjis_lookup_count|font_jp_sjis_lookup_count|2|
|09e4f422|-|font_1bpp_nibble_to_4bpp_lanes|0|
|09e5f834|font_jp_dim_table|font_jp_dim_table|2|
|09e5f844|-|font_jp_glyph_height_table|0|
|09e5f854|font_jp_base_table|font_jp_base_table|262|

已有正式 USER 主符号保持。新增 USER_DEFINED 目标标签保留原目标数据和既存入边。09e5f844 落在已有 font_jp_dim_table+0x10，GNU 正式别名用同值 0x09e5f844，保留生成资源路径。RAM 新名的段外中间导出只允许同 u32 槽的拼写差异，按当前基线恢复其它跟踪段。

| 新 GAS 目标名 | 值 | 定义位置 |
|---|---|---|
|gSioLinkTxRecord|0x030003a8|constants/iwram.inc|
|gSioLinkTxRecordPayload|0x030003aa|constants/iwram.inc|
|gSioLinkRxAssembly|0x0300044c|constants/iwram.inc|
|gSioLinkCompletedRxPtr|0x030006f8|constants/iwram.inc|
|gSioLinkChunkCounts|0x030007b0|constants/iwram.inc|
|gSioLinkChunkCursors|0x030007b4|constants/iwram.inc|
|gSioLinkPlayerLoop|0x030007bc|constants/iwram.inc|
|gSioLinkFrameChecksum|0x030007d2|constants/iwram.inc|
|gSioLinkPollPackets|0x030007d6|constants/iwram.inc|
|font_jp_glyph_height_table|0x09e5f844|constants/rom_data.inc|

| EQ_NEW 名 | 值 |
|---|---:|
|SIO_LINK_RECORD_LENGTH_MASK|0x000001ff|
|SIO_LINK_RX_MESSAGE_COUNT_OFFSET|0x0000033a|
|SIO_LINK_RX_COMPLETE_FLAG_OFFSET|0x00000341|
|SIO_LINK_FRAME_RESULT_OFFSET|0x00000342|
|SIO_LINK_CHUNK_CURSOR_OFFSET|0x00000414|
|SIO_LINK_FRAME_CHECKSUM_OFFSET|0x00000432|
|SIO_LINK_POLL_RESULT_OFFSET|0x00000434|
|SIO_LINK_POLL_BUFFER_OFFSET|0x00000436|
|SJIS_FULLWIDTH_QUESTION_MARK|0x00008148|
|SJIS_FULLWIDTH_SOLIDUS|0x0000815e|
|SJIS_FULLWIDTH_LEFT_PAREN|0x00008169|
|SJIS_RIGHT_WHITE_CORNER_BRACKET|0x00008178|
|SJIS_RIGHT_BLACK_LENTICULAR_BRACKET|0x0000817a|
|SJIS_HIRAGANA_SMALL_I|0x000082a1|
|SJIS_HIRAGANA_SMALL_U|0x000082a3|
|SJIS_HIRAGANA_SMALL_E|0x000082a5|
|SJIS_HIRAGANA_SMALL_YA|0x000082e1|
|SJIS_KATAKANA_SMALL_A|0x00008340|
|SJIS_KATAKANA_SMALL_I|0x00008342|
|SJIS_KATAKANA_SMALL_U|0x00008344|
|SJIS_KATAKANA_SMALL_TSU|0x00008362|
|SJIS_KATAKANA_SMALL_YA|0x00008383|
|SJIS_KATAKANA_SMALL_YO|0x00008387|
|SJIS_KATAKANA_SMALL_KE|0x00008396|
|FONT_JP_PACKED_CODE_THRESHOLD|0x0000efff|
|IE_SERIAL_CLEAR_MASK|0x0000ff7f|
|CPU_SET_FILL_4_WORDS|0x05000004|
|SIO_LINK_VALID_CHECKSUM_SHIFTED|0xffff0000|
|SIO_LINK_POLL_BUFFER_TO_WORK_BIAS|0xfffffbca|

复用值沿用 card_info.inc、name_input.inc、gba_mem.inc 的同域定义。CPU_SET_FILL_4_WORDS 是通用别名，GNU 定义为现有 SCROLLBAR_INIT_FILL_CTRL（constants/gl_scrollbar.inc:10）。1FF 同值现有 OAM、scrollbar 和装备 payload 属独立字段。0xFFFF0000 现有链终止/精灵掩码语义与此处 0xFFFF 累计校验测试不同。0x815e 等以对应 Shift-JIS 字符命名，保留原比较分支。


## R7 carve 计划

### asm/rom.s:2153，旧 0x1E4F349 长 0x16F

```asm
    .incbin "roms/2343.gba", 0x1E4F349, 0xD9
font_1bpp_nibble_to_4bpp_lanes:
    .hword 0x0000, 0x1000, 0x0100, 0x1100, 0x0010, 0x1010, 0x0110, 0x1110
    .hword 0x0001, 0x1001, 0x0101, 0x1101, 0x0011, 0x1011, 0x0111, 0x1111
    .incbin "roms/2343.gba", 0x1E4F442, 0x76
```

该块原址 09e4f422，16 项 u16 共 32 B。输入 bit0 → 半字 bit12，bit1 → bit8，bit2 → bit4，bit3 → bit0。每个输出 nibble 因此是 0 或 1，乘 0xF 生成覆盖掩码，乘颜色索引生成替换像素。080f07e8 新增原生 USER DATA 至表首及同名 USER 主符号，目标和内部半字保持已有原生定义；R7 结构落实到 rom.s，不添加表项 native data。此前 empty_game_text_string 和下一素材起址保持同地址。

## R5 函数改名及调用随动

保存 18 个既有函数 ID、入口状态、body 和调用约定。七个有明确误名证据的地址按下表执行原生改名，按地址同步现行 CSV。没有函数增删。

| 地址 | 原名 | 新名 | direct BL / odd DATA | 证据 |
|---|---|---|---|---|
|080ef818|process_sio_deck_sync_frame|validate_sio_link_receive_frame|1 / 0|两路每路十半字求和，和为 0xffff 时拷16字节，设置校验结果位|
|080efe48|read_sio_sync_slot_bit_field|take_sio_short_link_message|0 / 0|按通道取 type 0x3000 短消息并复制数据，返回有效长度|
|080f0200|char_width_narrow_5|get_narrow_glyph_pixel_width|8 / 0|按字体标志返回 5 或 6，并非恒定 5|
|080f02a4|get_char_width_class|count_wrap_prefix_columns|1 / 0|返回换行决策所用的前缀列计数|
|080f0754|encode_4bpp_nibbles_to_tile_row|blend_1bpp_glyph_row_into_4bpp_tiles|2 / 0|1bpp 掩码经 nibble 表扩展为 4bpp lane，按指定色覆盖至相邻字符 tile|
|080f07ec|render_jp_glyph_rows_to_bg_vram|draw_wide_jp_glyph_to_bg_tiles|1 / 0|查 SJIS 索引的 10/12 像素宽 glyph bank 并向 BG 字符区写入|
|080f08ec|render_jp_glyph_rows_to_bg_vram_alt|draw_narrow_jp_glyph_to_bg_tiles|1 / 0|用单字节编码减 0x20 索引 5/6 像素窄 glyph bank 并向 BG 字符区写入|

| BL PC | 旧操作数 | 新操作数 | 源码位置 |
|---|---|---|---|
|0801d674|char_width_narrow_5|get_narrow_glyph_pixel_width|01_vija_scene_text.s:1479|
|0801dd2c|char_width_narrow_5|get_narrow_glyph_pixel_width|01_vija_scene_text.s:2354|
|0801deb0|char_width_narrow_5|get_narrow_glyph_pixel_width|01_vija_scene_text.s:2550|
|080cbe04|char_width_narrow_5|get_narrow_glyph_pixel_width|16_duelfield_zone.s:22504|
|080cbe88|char_width_narrow_5|get_narrow_glyph_pixel_width|16_duelfield_zone.s:22567|
|080deeba|char_width_narrow_5|get_narrow_glyph_pixel_width|18_pack_card_info.s:18910|
|080efa00|process_sio_deck_sync_frame|validate_sio_link_receive_frame|20_anim_jp_tileblit.s:14021|
|080f0284|char_width_narrow_5|get_narrow_glyph_pixel_width|20_anim_jp_tileblit.s:15225|
|080f0892|encode_4bpp_nibbles_to_tile_row|blend_1bpp_glyph_row_into_4bpp_tiles|20_anim_jp_tileblit.s:15913|
|080f0990|encode_4bpp_nibbles_to_tile_row|blend_1bpp_glyph_row_into_4bpp_tiles|20_anim_jp_tileblit.s:16056|
|080f0a1a|render_jp_glyph_rows_to_bg_vram_alt|draw_narrow_jp_glyph_to_bg_tiles|20_anim_jp_tileblit.s:16140|
|080f0a5a|render_jp_glyph_rows_to_bg_vram|draw_wide_jp_glyph_to_bg_tiles|20_anim_jp_tileblit.s:16171|
|080f2b28|get_char_width_class|count_wrap_prefix_columns|20_anim_jp_tileblit.s:20076|
|080f2b42|char_width_narrow_5|get_narrow_glyph_pixel_width|20_anim_jp_tileblit.s:20089|

七个更名入口的 raw/OR1 全 ROM 扫证有四次物理匹配，均无原生指针边。081fe2eb → 080ef819 落 asm/24_libc_runtime.s:9996 原始区；083c2690 → 080f0200 落同文件 10611 的大原始字节块。09b95163 → 080f0200 与 0989dee7 → 080f0201 分别是预制 tile 区和中间原始素材区的非对齐滑窗。两后者附近 bytes 也与指针阵列版式不符。GNU 及原生保留物理字节。已有调用者表的指令边保持。段外只更新列中的直接 BL 表达式及下述两处实际引用旧名的 plate。

## R5 ASCII plate

逐址替换 18 处段内 plate，另同步 080f09e0 的直接调用者说明及 080f1ed0 的现有名称交叉引用。080f1ed0 操作仅替换旧函数名所在一句并明确是另一张表。其它现有字句、指令、数据、引用均保持。已存在的 doc/dev/eval/<地址>.plate.txt 跟新文本同步。历史 review/proposal 原样保留。

### 080ef818 process_sio_deck_sync_frame

```text
Validate the two completed receive records. Swap the receive-buffer pointers with IME disabled and consume the ready byte at link work offset 0x341. Sum ten halfwords per player. A sum of 0xFFFF lets the function copy the 16-byte payload to the corresponding output record at r0. Record success in bits 0 and 1 and failures in bits 4 and 5. Clear the temporary receive record data with BIOS CpuSet and return the result halfword.
```

### 080ef958 tick_sio_deck_sync_state

```text
Poll the low-level SIO link driver. When the status byte at work offset 0x33F is zero, capture SIOCNT and set up the serial transfer and Timer 3. With status 1, call validate_sio_link_receive_frame with the caller's packet buffer, save its result and initiate another transfer when the master conditions are met. Return the link status halfword at work offset 0x434.
```

### 080efa70 append_sio_deck_sync_packet

```text
Prepare one SIO link record from the bytes at r0 with length r1. Use bit 2 of the stored SIOCNT to choose the local slot. Return 0 if that slot has a queued record. For lengths 1 through 256, set the chunk count and write the original byte count into the header with type 0x3000 for a short payload or 0x2000 for a longer payload. Use CpuSet to copy byte_count >> 1 halfwords after the header, then compute the link checksum. For an odd byte count, this CpuSet call leaves the last byte uncopied. The existing out-of-range path returns 1 without staging a new record.
```

### 080efb10 tick_sio_deck_sync_send_loop

```text
Drive the low-level SIO send queue. Poll the link and process the status and type nibbles for up to two channels. Update the per-channel chunk counts and cursors, copy the selected record fragment to the serial transmit record, and refresh its checksum. Return the current transfer result from the local status variable.
```

### 080efe48 read_sio_sync_slot_bit_field

```text
Poll the link into temporary packet storage. If the returned flags select the channel in r0, inspect the channel's packet type. For type 0x3000, move the short message to the channel scratch area and read the byte count from the low nine bits of the header. Use CpuSet to copy byte_count >> 1 halfwords to r1, rounding down for odd byte counts. Return the original byte count. Clear the channel counters once the selected packet is handled. Return zero when the channel has no message or the type does not carry a short message.
```

### 080efeec recv_sio_deck_sync_packets

```text
Poll the low-level link into gSioLinkPollPackets and process at most two receive channels. Check SIOCNT multiplayer bits and the link phase before reading the packet headers. Assemble records using type and byte-count fields, update the per-channel counters and copy completed payload data through the caller's buffer at r1. Return the result halfword kept at work offset 0x432, or zero when the initial link checks fail.
```

### 080f00cc fill_tilemap_rect_with_palette

```text
Fill a tiled rectangle with sequential tile indexes and the requested palette attributes. Use the selected BG screen base, packed origin and dimensions to calculate the first cell. Write consecutive halfword entries within a row and move by the BG map row stride.
```

### 080f0134 count_glyph_col_positions

```text
Count characters in the NUL-terminated string at r0. When gSettings language is zero, treat a lead byte with bit 7 set and its following byte as one character. For other languages count bytes. Return the character count.
```

### 080f0188 char_code_to_glyph_index

```text
Convert the low 16 bits of r0 to a glyph index. For codes above 0xEFFF use bits 8 through 11 and bits 0 through 6 as the packed index. Otherwise binary-search font_jp_sjis_lookup_table using its stored entry count. Return zero when there is no match.
```

### 080f0200 char_width_narrow_5

```text
Return the narrow glyph width in pixels, 5 plus bit 1 from gFontJpCtx+8.
```

### 080f0210 char_width_wide_10_or_12

```text
Return the wide glyph width in pixels, 10 plus twice bit 1 from gFontJpCtx+8.
```

### 080f0274 measure_string_pixel_width

```text
Measure the pixel width of the NUL-terminated text at r0. A byte with bit 7 clear consumes one byte and adds the narrow glyph width. A byte with bit 7 set consumes two bytes and adds the wide glyph width. Return the total.
```

### 080f02a4 get_char_width_class

```text
Count the columns in the leading text prefix used by the wrap check. Stop at NUL, a word boundary or a double-byte lead. The dispatch table indexes single-byte codes by subtracting 9. The percent and at-sign cases consume an extra byte, selected punctuation counts one column before stopping, and the dot case continues through a run of dots. Return the count, using one column when a boundary is reached before any columns are counted.
```

### 080f05d0 test_char_kinsoku_head

```text
Return 1 when the glyph for the incoming code belongs to the line-head prohibition set, or zero otherwise. Resolve the glyph index and look up its Shift-JIS code before comparing punctuation and small kana.
```

### 080f0720 test_char_kinsoku_tail

```text
Return 1 for a glyph whose Shift-JIS code belongs to the opening-bracket set disallowed at the end of a line. Resolve the glyph index before testing the code.
```

### 080f0754 encode_4bpp_nibbles_to_tile_row

```text
Blend one packed 1bpp glyph row into 4bpp BG character tiles. r0 is the destination row, r1 and r2 shift the source mask, r3 points to the packed glyph halfword and the fifth argument is the ink color index. Expand each nibble through font_1bpp_nibble_to_4bpp_lanes and replace only the selected pixels. Apply row words to the tile at r0 and the next horizontal tile at r0+0x20. Use r0+0x40 only when the residual mask is nonzero.
```

### 080f07ec render_jp_glyph_rows_to_bg_vram

```text
Draw a wide Japanese glyph to BG character tiles. r0 gives the base tile index, the low bytes of r1 pack the x and y pixel coordinates, r2 is the ink color and r3 is the glyph index. Select wide glyph dimensions and the raster bank using gFontJpCtx flags. Read one 1bpp halfword per row, blend it into the 4bpp destination and advance to the next tile row after pixel row 7.
```

### 080f08ec render_jp_glyph_rows_to_bg_vram_alt

```text
Draw a narrow Japanese font glyph from the single-byte code in r3. Use code minus 0x20 as its glyph index. r0 gives the base tile index, the low bytes of r1 pack the x and y pixel coordinates and r2 is the ink color. Select the narrow raster and dimensions from the font flags, and blend each 1bpp row into BG character tiles.
```

### 080f09e0 render_jp_string_to_bg_vram

```text
Draw the string at r3 to BG character tiles using base tile index r0, the packed x and y coordinates in r1 and ink color r2. Single-byte codes call draw_narrow_jp_glyph_to_bg_tiles. A high-bit lead consumes two bytes, resolves their glyph index with char_code_to_glyph_index and calls draw_wide_jp_glyph_to_bg_tiles. Advance by the selected glyph width after each character.
```

### 080f1ed0 scan_string_to_char_limit

```text
Scans a string until character count r3 reaches limit r1 or NUL is encountered. Its own 179-entry table at 0x080F1EF4 uses the byte-minus-nine indexing pattern also used by count_wrap_prefix_columns. Case 0x25 (space control char): advances byte pointer r2 only (no count); case 0x2e ('.') followed by 0x2e: increments line count r3+1 and loops back; default (normal byte): r2+=1, r3+=1. Entry: r2=str_ptr, r1=char_limit, r3=0. Exits when r3>=r1 or NUL; returns r0=current byte pointer (end_ptr). indeg=0 in callgraph.

Constants:
- SWITCH_TABLE_BASE=0x080f1ef4 // 179-entry jump table
- CASE_DOUBLE_BYTE=0x25 // double-byte char control code (skip 1 extra byte)
- CASE_PERIOD=0x2e // period; if followed by 0x2e counts as line break
- INPUT_OFFSET=0x9 // all indices adjusted by -0x9 before table lookup

R7 form(c): grep ".word 0x080f1ed1" asm/all.s -> 0 hits. callgraph indeg=0 + no function pointer references -> dead-code or runtime dynamic load.
```

## 消费者证据

| 事项 | 文件 PC 及证据 | 置信度 |
|---|---|---|
|SIO 完成帧|asm/20_anim_jp_tileblit.s 的 080ef83c–080ef84a 轮换双缓冲，080ef8a4–080ef8b8 累加半字并比对 0xffff0000，080ef8ca 把有效 16 B 复制给调用者，080ef90c–080ef918 用相同零源填充四个字。Seg-6 的 080ef5e4 设置 +0x341 ready 位，080ef81a–080ef86a 消费该位。|high|
|SIO 长度和分块|080efab8–080efac8 写 per-player 分块计数、长度和 cursor。080efc68 对应 030007b0（work+0x410），080efc0a–080efc14 读取 030007b4（work+0x414）的 cursor。080efe76–080efeae 只复制类型 0x3000 短消息，低九位为 byte count，其右移 1 后作 halfword copy count。080ed4ce 和 080eda7e 是本段 send/receive 入口的真实外部消费者。|high|
|BG 字体和 1bpp 查表|080f0760–080f0788 用两个 4-bit 输入各取 u16 扩展，先做 ×15 clear mask，再乘颜色填入。080f07a6–080f07b0 写相邻水平 tile；080f07b4–080f07e0 写剩余 tile。080f0a1a 走单字节窄 glyph，080f0a4e/080f0a5a 走两字节 SJIS 映射到宽 glyph。此段两个 blit 的 r3 是 code/index，height 来自 ROM。|high|
|换行与禁则|080f02c4–080f02cc 的 MOV PC 及五桩处理精确支持 no Thumb bit。080f2b28–080f2b38 将返回值加到当前列再与可用宽度比较。080f05d0–080f071c、080f0720–080f0750 对照 CP932 工具表核对比较常量，均为 SJIS 原编码。|high|
|对齐与孤儿|asm/20_anim_jp_tileblit.s:15212 的全部 84 B 无原生入引用或 owner，整 ROM 两处非对齐原始字节碰撞按表登记。本段所有回编条目已按源码地址和原 ROM 验证，范围外消费者只记录语义和依赖。|high|

## 验收与求助

复核 95 槽逐字节及 PC 消费、179 条保留的 native DATA 和偶地址、两处段外必要 plate、单一 R7 源列和 §5.1 区间。全部新 EOL/plate ASCII。待独立评审后重导、矩阵构建并逐字节检查整 ROM。无未决语义。

