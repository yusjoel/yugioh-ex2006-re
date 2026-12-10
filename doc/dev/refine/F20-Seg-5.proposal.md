# Refine Proposal: F20-Seg-5 [080ed484..080ee650)

## 段测绘

总进度及 F20 路线图 §五 将本段划为 [0x080ed484,0x080ee650)，按 HEAD 2e0ad071 盘点为 4,556 B、27 个原生函数、101 个 DEFAULT 主标签字槽、26 处 2 B 对齐。源码机器字节及对齐完整覆盖本段，与原 ROM 对照无差异。 [总进度](../refine-progress.md) [F20 路线图](20_anim_jp_tileblit.md)

只读基线位于 output/ghidra-runs/F20-Seg-5/。native-before.json SHA256 为 8fb3c487e79838e4474d22437bbac4bced60339fb1443af9c4c631c6334dcd73。supplemental-before.json SHA256 为 c2008716ba264c06c6907728c834b258a12e20313f1f21a9e8398d6b8906d2f2。function-context-before.json SHA256 为 cb22ff4311c29bf99ef540fd086afd497964e9b9bc2ec6284fb2a4f0f89fcec4。

| 入口 | 既有原生函数名 | 入口汇编行 |
|---|---|---:|
|080ed484|write_sio_deck_sync_entry|8808|
|080ed52c|write_sio_deck_sync_entry_typed|8902|
|080ed550|tick_sio_deck_sync_round|8935|
|080ed62c|advance_sio_deck_sync_slot|9049|
|080ed674|check_prng_anim_frame_slot_occupied|9086|
|080ed6fc|dequeue_prng_anim_entry|9160|
|080ed858|write_sprite_row_to_vram_buffer|9344|
|080eda30|tick_sio_deck_sync_session|9595|
|080edd58|tick_sio_deck_sync_scene|10012|
|080edd90|setup_sio_link_session|10064|
|080ede28|teardown_sio_link_session|10154|
|080ede5c|reset_affine_bg_matrix_and_scroll|10188|
|080edea4|zero_fill_bg_vram_row_range|10233|
|080edee4|zero_fill_vram_bg2_row|10279|
|080edf00|upload_tile_and_palette_from_struct|10295|
|080edf4c|write_tile_row_to_vram|10334|
|080ee010|load_pack_tile_and_map_to_vram|10438|
|080ee050|upload_sprite_tiles_and_write_oam|10471|
|080ee15c|upload_sprite_tiles_to_obj_vram_with_pal|10609|
|080ee264|upload_sprite_tiles_with_palette_blend|10749|
|080ee3a8|apply_palette_offset_to_tile_row|10920|
|080ee43c|upload_palette_rows_to_bg_vram|11009|
|080ee454|upload_4bpp_nibble_tile_rows_to_obj_vram|11034|
|080ee4ac|upload_indexed_tile_rows_to_obj_vram|11093|
|080ee4e4|upload_tilemap_rows_with_offset|11136|
|080ee52c|init_gl_scene_state|11199|
|080ee580|render_jp_string_pair_to_bg_vram|11239|

## 数据块分类

段内原始 ROM_INCBIN / .byte 为 0，R4 无。26 处既有零对齐共 52 B，整 ROM 原始地址与 OR1 去重扫证为 0。补充原生快照核实这 52 B 无原生入边、符号、指令或数据定义。保留这些结构化对齐，§5.1 无新项。扫描 25 个跟踪汇编模块的 Thumb/ARM 直接分支、PC 相对 literal 取址和 Thumb ADR，未命中对齐或三个 R7 区间。

对齐起址为 080ed5be, 080ed612, 080ed66e, 080ed6aa, 080ed6da, 080ed832, 080ed8ce, 080ed92a, 080eda2e, 080edafe, 080edb16, 080edc42, 080edc7a, 080edc9e, 080ede02, 080edee2, 080edefa, 080ee006, 080ee04e, 080ee152, 080ee25a, 080ee432, 080ee452, 080ee4a6, 080ee4de, 080ee572。

R7 切割限于本段引用的三个段外数据区间。每个区间扫证全部原始地址与 OR1，去重后只有九个物理命中，均为本段 Thumb PC 相对字面量消费者。

| 区间 | 结构 | 整 ROM 物理命中 |
|---|---|---|
|[09e4e980,09e4e9ae)|收包来源索引与两条串口诊断格式|09e4e980 ← 080edaa0 / 09e4e984 ← 080ed5cc / 09e4e990 ← 080edd50|
|[09e4f1b4,09e4f1c4)|ASCII 和 Shift-JIS 字体测试字符串及对齐|09e4f1b4 ← 080ee648 / 09e4f1bc ← 080ee64c|
|[09e5eef4,09e5ef1e)|三个七半字串口控制模板|09e5eef4 ← 080ed628 / 09e5ef02 ← 080edb18 / 09e5ef10 ← 080edb84, 080edce4|

## R1–R3 槽计划

101 个槽组成 25 个 REF_REUSE、51 个 EQ_NEW、15 个 REF_ADD、1 个 REF_THUMB、9 个 EQ_REUSE。

REF_ADD 在数据操作数 0 加入 primary USER_DEFINED DATA。REF_REUSE 完整保留已有 outgoing 的地址、类型、来源、操作数和 primary。REF_THUMB 见后文。保留原生字节、字槽类型及所有读槽入边。新槽标签设为 USER_DEFINED primary，原 DEFAULT 自动标签自然消失。已有正式目标按 native-before 原样保留。

| 槽 | 原原生主标签 | ROM u32 | 动作 | REF 目标 | GAS 值表达式 | 新槽名 | Thumb 读槽 PC | ASCII EOL |
|---|---|---:|---|---|---|---|---|---|
|080ed510|PTR_SIOCNT_080ed510|04000128|REF_REUSE|04000128|SIOCNT|sio_tx_record_siocnt_d510|080ed488|Serial control register. Bits 4 and 5 carry the multiplayer ID.|
|080ed514|PTR_gPrng_080ed514|03000040|REF_REUSE|03000040|gPrng|sio_tx_record_prng_base_d514|080ed494|Global state base with the SIO session context pointer at offset 0x1C0.|
|080ed518|DAT_080ed518|00000928|EQ_NEW|-|SIO_TX_PACKET_BUFFER_OFFSET|sio_tx_record_tx_packet_buffer_offset_d518|080ed49e|Offset of the 14-byte transmit staging record.|
|080ed51c|DAT_080ed51c|0000f0ff|EQ_NEW|-|SIO_PACKET_WITHOUT_SEQUENCE_MASK|sio_tx_record_packet_without_sequence_mask_d51c|080ed4ae|Clear sequence bits 8 through 11 in the packet header.|
|080ed520|DAT_080ed520|0000057e|EQ_NEW|-|SIO_TX_SEQUENCE_OFFSET|sio_tx_record_tx_sequence_offset_d520|080ed4ba,080ed4d8,080ed4f6|Offset of the halfword holding the 4-bit transmit sequence.|
|080ed54c|DAT_080ed54c|00008006|EQ_NEW|-|SIO_TYPED_RECORD_HEADER|sio_typed_record_typed_record_header_d54c|080ed536|Initial packet header for the two-halfword caller payload.|
|080ed5c0|PTR_gPrng_080ed5c0|03000040|REF_REUSE|03000040|gPrng|sio_tx_tick_prng_base_d5c0|080ed552|Global state base with the SIO session context pointer at offset 0x1C0.|
|080ed5c4|DAT_080ed5c4|0000057e|EQ_NEW|-|SIO_TX_SEQUENCE_OFFSET|sio_tx_tick_tx_sequence_offset_d5c4|080ed568|Offset of the halfword holding the 4-bit transmit sequence.|
|080ed5c8|DAT_080ed5c8|fffff000|EQ_NEW|-|SIO_RETRY_PACKET_TYPE_STEP|sio_tx_tick_retry_packet_type_step_d5c8|080ed58c|Signed addition turns a retry record with type E into type D.|
|080ed5cc|DAT_080ed5cc|09e4e984|REF_ADD|09e4e984|sio_retry_format|sio_tx_tick_retry_format_d5cc|080ed5aa|Format string for the retried packet header diagnostic.|
|080ed5d0|DAT_080ed5d0|00000928|EQ_NEW|-|SIO_TX_PACKET_BUFFER_OFFSET|sio_tx_tick_tx_packet_buffer_offset_d5d0|080ed5ae|Offset of the 14-byte transmit staging record.|
|080ed614|DAT_080ed614|00000464|EQ_NEW|-|SIO_TX_RING_TAIL_OFFSET|sio_tx_tick_tx_ring_tail_offset_d614|080ed5d4|Offset of the producer index in the 64-record transmit ring.|
|080ed618|DAT_080ed618|0000046c|EQ_NEW|-|SIO_TX_RING_PENDING_OFFSET|sio_tx_tick_tx_ring_pending_offset_d618|080ed606|Offset of the pending transmit record count.|
|080ed628|DAT_080ed628|09e5eef4|REF_ADD|09e5eef4|sio_type_f0_record|sio_tx_tick_type_f0_record_d628|080ed61c|Type F control record sent when the transmit ring is empty.|
|080ed670|PTR_gPrng_080ed670|03000040|REF_REUSE|03000040|gPrng|sio_rx_queue_prng_base_d670|080ed630|Global state base with the SIO session context pointer at offset 0x1C0.|
|080ed6ac|PTR_gPrng_080ed6ac|03000040|REF_REUSE|03000040|gPrng|sio_rx_end_check_prng_base_d6ac|080ed67c|Global state base with the SIO session context pointer at offset 0x1C0.|
|080ed6dc|DAT_080ed6dc|0000f0ff|EQ_NEW|-|SIO_PACKET_WITHOUT_SEQUENCE_MASK|sio_rx_end_check_packet_without_sequence_mask_d6dc|080ed6cc|Clear sequence bits 8 through 11 in the packet header.|
|080ed76c|PTR_gPrng_080ed76c|03000040|REF_REUSE|03000040|gPrng|sio_rx_dequeue_prng_base_d76c|080ed704|Global state base with the SIO session context pointer at offset 0x1C0.|
|080ed770|DAT_080ed770|00000592|EQ_NEW|-|SIO_RX_PENDING_MESSAGE_COUNT_OFFSET|sio_rx_dequeue_rx_pending_message_count_offset_d770|080ed70e,080ed726|Offset of the number of completed messages ready to dequeue.|
|080ed774|DAT_080ed774|0000058c|EQ_NEW|-|SIO_RX_DEQUEUE_BUSY_OFFSET|sio_rx_dequeue_rx_dequeue_busy_offset_d774|080ed71c|Offset of the receive dequeue reentry flag.|
|080ed778|DAT_080ed778|0000059c|EQ_NEW|-|SIO_RX_RING_HEAD_OFFSET|sio_rx_dequeue_rx_ring_head_offset_d778|080ed738|Offset of the consumer index in the 64-record receive ring.|
|080ed7f4|DAT_080ed7f4|0000059c|EQ_NEW|-|SIO_RX_RING_HEAD_OFFSET|sio_rx_dequeue_rx_ring_head_offset_d7f4|080ed7d6|Offset of the consumer index in the 64-record receive ring.|
|080ed7f8|DAT_080ed7f8|0000058c|EQ_NEW|-|SIO_RX_DEQUEUE_BUSY_OFFSET|sio_rx_dequeue_rx_dequeue_busy_offset_d7f8|080ed7e6|Offset of the receive dequeue reentry flag.|
|080ed834|DAT_080ed834|0000059c|EQ_NEW|-|SIO_RX_RING_HEAD_OFFSET|sio_rx_dequeue_rx_ring_head_offset_d834|080ed80c,080ed81c|Offset of the consumer index in the 64-record receive ring.|
|080ed854|DAT_080ed854|0000058c|EQ_NEW|-|SIO_RX_DEQUEUE_BUSY_OFFSET|sio_rx_dequeue_rx_dequeue_busy_offset_d854|080ed840|Offset of the receive dequeue reentry flag.|
|080ed878|DAT_080ed878|03000000|REF_ADD|03000000|gIntrTable|sio_tx_enqueue_intr_table_base_d878|080ed86c|Base of the interrupt callback table.|
|080ed8d0|PTR_gPrng_080ed8d0|03000040|REF_REUSE|03000040|gPrng|sio_tx_enqueue_prng_base_d8d0|080ed880|Global state base with the SIO session context pointer at offset 0x1C0.|
|080ed8d4|DAT_080ed8d4|00000464|EQ_NEW|-|SIO_TX_RING_TAIL_OFFSET|sio_tx_enqueue_tx_ring_tail_offset_d8d4|080ed88a|Offset of the producer index in the 64-record transmit ring.|
|080ed92c|PTR_IME_080ed92c|04000208|REF_REUSE|04000208|IME|sio_tx_enqueue_ime_d92c|080ed8ec|Master interrupt enable used to bracket the SIO update.|
|080ed930|DAT_080ed930|00000464|EQ_NEW|-|SIO_TX_RING_TAIL_OFFSET|sio_tx_enqueue_tx_ring_tail_offset_d930|080ed8fa|Offset of the producer index in the 64-record transmit ring.|
|080ed934|DAT_080ed934|00000584|EQ_NEW|-|SIO_QUEUE_STATUS_FLAGS_OFFSET|sio_tx_enqueue_queue_status_flags_offset_d934|080ed91e|Offset of the status byte whose bit 0 is set on queue overflow or receive timeout.|
|080ed9bc|PTR_IME_080ed9bc|04000208|REF_REUSE|04000208|IME|sio_tx_enqueue_ime_d9bc|080ed97a|Master interrupt enable used to bracket the SIO update.|
|080ed9c0|DAT_080ed9c0|00000464|EQ_NEW|-|SIO_TX_RING_TAIL_OFFSET|sio_tx_enqueue_tx_ring_tail_offset_d9c0|080ed988|Offset of the producer index in the 64-record transmit ring.|
|080ed9c4|DAT_080ed9c4|0000046c|EQ_NEW|-|SIO_TX_RING_PENDING_OFFSET|sio_tx_enqueue_tx_ring_pending_offset_d9c4|080ed994|Offset of the pending transmit record count.|
|080ed9c8|DAT_080ed9c8|00000584|EQ_NEW|-|SIO_QUEUE_STATUS_FLAGS_OFFSET|sio_tx_enqueue_queue_status_flags_offset_d9c8|080ed9ac|Offset of the status byte whose bit 0 is set on queue overflow or receive timeout.|
|080eda9c|PTR_gPrng_080eda9c|03000040|REF_REUSE|03000040|gPrng|sio_session_prng_base_da9c|080eda3a|Global state base with the SIO session context pointer at offset 0x1C0.|
|080edaa0|DAT_080edaa0|09e4e980|REF_ADD|09e4e980|sio_receive_index_by_player_id|sio_session_receive_index_by_player_id_daa0|080eda64|Signed receive-buffer index for each SIOCNT multiplayer ID.|
|080edaa4|PTR_SIOCNT_080edaa4|04000128|REF_REUSE|04000128|SIOCNT|sio_session_siocnt_daa4|080eda66|Serial control register. Bits 4 and 5 carry the multiplayer ID.|
|080edaa8|DAT_080edaa8|00000594|EQ_NEW|-|SIO_RX_RECEIVE_RESULT_OFFSET|sio_session_rx_receive_result_offset_daa8|080eda84|Offset of the signed result from recv_sio_deck_sync_packets.|
|080edaac|DAT_080edaac|030003a0|REF_ADD|030003a0|gSioLinkWork|sio_session_link_work_base_daac|080eda8a|Low-level SIO work base used by the receive status check.|
|080edab0|DAT_080edab0|0000033f|EQ_NEW|-|SIO_LINK_STATUS_FLAG_OFFSET|sio_session_link_status_flag_offset_dab0|080eda8c|Offset of the low-level SIO work byte inspected during receive status handling.|
|080edb00|DAT_080edb00|00000594|EQ_NEW|-|SIO_RX_RECEIVE_RESULT_OFFSET|sio_session_rx_receive_result_offset_db00|080edab6|Offset of the signed result from recv_sio_deck_sync_packets.|
|080edb04|DAT_080edb04|00000582|EQ_NEW|-|SIO_RX_TIMEOUT_TICK_OFFSET|sio_session_rx_timeout_tick_offset_db04|080edac2|Offset of the counter used by the 90-tick receive timeout.|
|080edb18|DAT_080edb18|09e5ef02|REF_ADD|09e5ef02|sio_type_d0_record|sio_session_type_d0_record_db18|080edb08|Type D control record sent in response to a duplicate received sequence when no retry is pending.|
|080edb80|DAT_080edb80|00000928|EQ_NEW|-|SIO_TX_PACKET_BUFFER_OFFSET|sio_session_tx_packet_buffer_offset_db80|080edb46|Offset of the 14-byte transmit staging record.|
|080edb84|DAT_080edb84|09e5ef10|REF_ADD|09e5ef10|sio_type_e0_record|sio_session_type_e0_record_db84|080edb4a|Type E control record used by the sequence retry path.|
|080edb88|DAT_080edb88|0000092a|EQ_NEW|-|SIO_TX_PACKET_PAYLOAD0_OFFSET|sio_session_tx_packet_payload0_offset_db88|080edb6a|Offset of transmit staging payload halfword 0.|
|080edbbc|PTR_gPrng_080edbbc|03000040|REF_REUSE|03000040|gPrng|sio_session_prng_base_dbbc|080edb8e|Global state base with the SIO session context pointer at offset 0x1C0.|
|080edc20|DAT_080edc20|00000472|EQ_NEW|-|SIO_RX_PACKET_PAYLOAD0_OFFSET|sio_session_rx_packet_payload0_offset_dc20|080edbf8|Offset of received packet payload halfword 0.|
|080edc24|DAT_080edc24|0000057e|EQ_NEW|-|SIO_TX_SEQUENCE_OFFSET|sio_session_tx_sequence_offset_dc24|080edc04|Offset of the halfword holding the 4-bit transmit sequence.|
|080edc44|PTR_gPrng_080edc44|03000040|REF_REUSE|03000040|gPrng|sio_session_prng_base_dc44|080edc2c|Global state base with the SIO session context pointer at offset 0x1C0.|
|080edc7c|DAT_080edc7c|00000592|EQ_NEW|-|SIO_RX_PENDING_MESSAGE_COUNT_OFFSET|sio_session_rx_pending_message_count_offset_dc7c|080edc64|Offset of the number of completed messages ready to dequeue.|
|080edca0|DAT_080edca0|00000592|EQ_NEW|-|SIO_RX_PENDING_MESSAGE_COUNT_OFFSET|sio_session_rx_pending_message_count_offset_dca0|080edc88|Offset of the number of completed messages ready to dequeue.|
|080edcd0|DAT_080edcd0|00000472|EQ_NEW|-|SIO_RX_PACKET_PAYLOAD0_OFFSET|sio_session_rx_packet_payload0_offset_dcd0|080edca4|Offset of received packet payload halfword 0.|
|080edcd4|DAT_080edcd4|00000474|EQ_NEW|-|SIO_RX_PACKET_PAYLOAD1_OFFSET|sio_session_rx_packet_payload1_offset_dcd4|080edcb6|Offset of received packet payload halfword 1.|
|080edcd8|DAT_080edcd8|00000922|EQ_NEW|-|SIO_LINK_NEGOTIATION_PAYLOAD1_OFFSET|sio_session_link_negotiation_payload1_offset_dcd8|080edcbc|Offset of the saved second payload halfword from a type 8 packet.|
|080edce4|DAT_080edce4|09e5ef10|REF_ADD|09e5ef10|sio_type_e0_record|sio_session_type_e0_record_dce4|080edcdc|Type E control record used by the sequence retry path.|
|080edd48|PTR_gPrng_080edd48|03000040|REF_REUSE|03000040|gPrng|sio_session_prng_base_dd48|080edcec|Global state base with the SIO session context pointer at offset 0x1C0.|
|080edd4c|DAT_080edd4c|00000582|EQ_NEW|-|SIO_RX_TIMEOUT_TICK_OFFSET|sio_session_rx_timeout_tick_offset_dd4c|080edcf6,080edd1a|Offset of the counter used by the 90-tick receive timeout.|
|080edd50|DAT_080edd50|09e4e990|REF_ADD|09e4e990|sio_receive_timeout_format|sio_session_receive_timeout_format_dd50|080edd0c|Format string for the receive timeout diagnostic.|
|080edd54|DAT_080edd54|00000584|EQ_NEW|-|SIO_QUEUE_STATUS_FLAGS_OFFSET|sio_session_queue_status_flags_offset_dd54|080edd22|Offset of the status byte whose bit 0 is set on queue overflow or receive timeout.|
|080edd80|PTR_gPrng_080edd80|03000040|REF_REUSE|03000040|gPrng|sio_timer2_irq_prng_base_dd80|080edd5e|Global state base with the SIO session context pointer at offset 0x1C0.|
|080edd84|DAT_080edd84|00000924|EQ_NEW|-|SIO_TIMER2_USER_CALLBACK_OFFSET|sio_timer2_irq_timer2_user_callback_offset_dd84|080edd68|Offset of the optional callback called by the Timer 2 interrupt handler.|
|080edd88|PTR_TM2CNT_L_080edd88|04000108|REF_REUSE|04000108|TM2CNT_L|sio_timer2_irq_tm2cnt_l_dd88|080edd76|Timer 2 reload and control registers.|
|080edd8c|DAT_080edd8c|00c3feb9|EQ_NEW|-|SIO_TIMER2_RELOAD_CONTROL|sio_timer2_irq_timer2_reload_control_dd8c|080edd78|Timer 2 reload 0xFEB9 and control 0x00C3 enable its IRQ with a 1024-cycle prescaler.|
|080ede04|PTR_gPrng_080ede04|03000040|REF_REUSE|03000040|gPrng|sio_link_setup_prng_base_de04|080edd9a,080edda8|Global state base with the SIO session context pointer at offset 0x1C0.|
|080ede08|DAT_080ede08|00000938|EQ_NEW|-|SIO_SYNC_CONTEXT_CLEAR_BYTES|sio_link_setup_sync_context_clear_bytes_de08|080eddb2|Byte count of the SIO session context clear.|
|080ede0c|DAT_080ede0c|03000000|REF_ADD|03000000|gIntrTable|sio_link_setup_intr_table_base_de0c|080eddb8|Base of the interrupt callback table.|
|080ede10|DAT_080ede10|00000924|EQ_NEW|-|SIO_TIMER2_USER_CALLBACK_OFFSET|sio_link_setup_timer2_user_callback_offset_de10|080eddd2|Offset of the optional callback called by the Timer 2 interrupt handler.|
|080ede14|DAT_080ede14|080edd59|REF_THUMB|080edd59|service_sio_link_timer2_irq + 1|sio_link_setup_timer2_entry_de14|080edde0|Thumb callback installed in the Timer 2 interrupt vector.|
|080ede18|PTR_IME_080ede18|04000208|REF_REUSE|04000208|IME|sio_link_setup_ime_de18|080edde4|Master interrupt enable used to bracket the SIO update.|
|080ede1c|PTR_IE_080ede1c|04000200|REF_REUSE|04000200|IE|sio_link_setup_ie_de1c|080edde8|Interrupt mask containing the Timer 2 bit.|
|080ede20|PTR_TM2CNT_L_080ede20|04000108|REF_REUSE|04000108|TM2CNT_L|sio_link_setup_tm2cnt_l_de20|080eddf6|Timer 2 reload and control registers.|
|080ede24|DAT_080ede24|00c3feb9|EQ_NEW|-|SIO_TIMER2_RELOAD_CONTROL|sio_link_setup_timer2_reload_control_de24|080eddf8|Timer 2 reload 0xFEB9 and control 0x00C3 enable its IRQ with a 1024-cycle prescaler.|
|080ede4c|PTR_IME_080ede4c|04000208|REF_REUSE|04000208|IME|sio_link_teardown_ime_de4c|080ede2a|Master interrupt enable used to bracket the SIO update.|
|080ede50|PTR_IE_080ede50|04000200|REF_REUSE|04000200|IE|sio_link_teardown_ie_de50|080ede30|Interrupt mask containing the Timer 2 bit.|
|080ede54|DAT_080ede54|0000ffdf|EQ_NEW|-|IE_TIMER2_CLEAR_MASK|sio_link_teardown_ie_timer2_clear_mask_de54|080ede34|Clear the Timer 2 interrupt-enable bit in IE.|
|080ede58|DAT_080ede58|03000000|REF_ADD|03000000|gIntrTable|sio_link_teardown_intr_table_base_de58|080ede3e|Base of the interrupt callback table.|
|080ede9c|PTR_BG2X_080ede9c|04000028|REF_REUSE|04000028|BG2X|affine_bg_reset_bg2x_de9c|080ede5c|Start of the BG2 and BG3 affine origin registers.|
|080edea0|PTR_BG0CNT_080edea0|04000008|REF_REUSE|04000008|BG0CNT|affine_bg_reset_bg0cnt_dea0|080ede94|BG0 control register.|
|080edefc|DWORD_080edefc|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|bg_char_zero_char_vram_base_defc|080edeec|BG character VRAM destination at VRAM plus 0x4000.|
|080edf48|DAT_080edf48|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|bg_bundle_4bpp_upload_char_vram_base_df48|080edf1e|BG character VRAM destination at VRAM plus 0x4000.|
|080ee008|DAT_080ee008|06000800|EQ_NEW|-|BG_SCREENBLOCK_1_BASE|bg_bundle_4bpp_map_screenblock_one_base_e008|080edfba|Address of the right BG tilemap screenblock for the split map.|
|080ee00c|DAT_080ee00c|000003ff|EQ_REUSE|-|CARD_FRAME_TILE_INDEX_MASK|bg_bundle_4bpp_map_tile_index_mask_e00c|080edfce|Keep tile index bits 0 through 9 of a BG tilemap entry.|
|080ee154|DAT_080ee154|06000800|EQ_NEW|-|BG_SCREENBLOCK_1_BASE|bg_screenblock_bundle_4bpp_screenblock_one_base_e154|080ee104|Address of the right BG tilemap screenblock for the split map.|
|080ee158|DAT_080ee158|000003ff|EQ_REUSE|-|CARD_FRAME_TILE_INDEX_MASK|bg_screenblock_bundle_4bpp_tile_index_mask_e158|080ee118|Keep tile index bits 0 through 9 of a BG tilemap entry.|
|080ee25c|DAT_080ee25c|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|bg_bundle_8bpp_char_vram_base_e25c|080ee194|BG character VRAM destination at VRAM plus 0x4000.|
|080ee260|DAT_080ee260|00000fff|EQ_NEW|-|BG_MAP_TILE_AND_FLIP_MASK|bg_bundle_8bpp_tile_and_flip_mask_e260|080ee20e|Keep the tile index and both flip bits of a BG tilemap entry.|
|080ee3a0|DAT_080ee3a0|06000800|EQ_NEW|-|BG_SCREENBLOCK_1_BASE|bg_screenblock_bundle_8bpp_screenblock_one_base_e3a0|080ee354|Address of the right BG tilemap screenblock for the split map.|
|080ee3a4|DAT_080ee3a4|000003ff|EQ_REUSE|-|CARD_FRAME_TILE_INDEX_MASK|bg_screenblock_bundle_8bpp_tile_index_mask_e3a4|080ee36a|Keep tile index bits 0 through 9 of a BG tilemap entry.|
|080ee434|DAT_080ee434|00000fff|EQ_NEW|-|BG_MAP_TILE_AND_FLIP_MASK|bg_map_rect_tile_and_flip_mask_e434|080ee3e8|Keep the tile index and both flip bits of a BG tilemap entry.|
|080ee438|DAT_080ee438|000003ff|EQ_REUSE|-|CARD_FRAME_TILE_INDEX_MASK|bg_map_rect_tile_index_mask_e438|080ee3f4|Keep tile index bits 0 through 9 of a BG tilemap entry.|
|080ee4a8|DWORD_080ee4a8|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|bg_char_4bpp_pack_char_vram_base_e4a8|080ee45a|BG character VRAM destination at VRAM plus 0x4000.|
|080ee4e0|DWORD_080ee4e0|06004000|EQ_REUSE|-|BG_CHAR_VRAM_CB2|bg_char_4bpp_copy_char_vram_base_e4e0|080ee4b2|BG character VRAM destination at VRAM plus 0x4000.|
|080ee574|DWORD_080ee574|0201af20|REF_ADD|0201af20|gGlSceneWork|gl_scene_init_scene_work_base_e574|080ee534|Work area cleared when initializing the GL scene.|
|080ee578|DWORD_080ee578|05000023|EQ_NEW|-|GL_SCENE_CLEAR_CPUSET_CONTROL|gl_scene_init_gl_scene_clear_cpuset_control_e578|080ee536|BIOS CpuSet fixed-source 32-bit fill of 35 words.|
|080ee57c|DWORD_080ee57c|00000189|EQ_NEW|-|GL_SCENE_BG0CNT_INITIAL|gl_scene_init_gl_scene_bg0cnt_initial_e57c|080ee54e|BG0 priority 1, character block 2, screen block 1, 256-color mode.|
|080ee640|DWORD_080ee640|02006ed0|REF_ADD|02006ed0|gFontJpCtx|bg_font_test_font_context_e640|080ee5b2|Font renderer context containing the active glyph-table pointer at offset 4.|
|080ee644|DWORD_080ee644|09e5f854|REF_REUSE|09e5f854|font_jp_base_table|bg_font_test_glyph_table_e644|080ee5c0|Existing glyph-table base used for the font test.|
|080ee648|DWORD_080ee648|09e4f1b4|REF_ADD|09e4f1b4|font_test_ascii|bg_font_test_font_test_ascii_e648|080ee5e6|NUL-terminated ASCII Test string.|
|080ee64c|DWORD_080ee64c|09e4f1bc|REF_ADD|09e4f1bc|font_test_sjis|bg_font_test_font_test_sjis_e64c|080ee610|NUL-terminated Shift-JIS test string.|

## 目标与常量定义

继续复用 gba_io.inc 的 SIOCNT、IME、IE、TM2CNT_L、BG2X、BG0CNT，gba_mem.inc 的 BG_CHAR_VRAM_CB2，card_info.inc 的 CARD_FRAME_TILE_INDEX_MASK，iwram.inc 的 gIntrTable 和 gPrng，ewram.inc 的 gFontJpCtx，以及已有 ROM 标签 font_jp_base_table。仓库约定名 BG_CHAR_VRAM_CB2 的值为 0x06004000，本次 EOL 使用实际 BG VRAM 偏移。

新增 gSioLinkWork 至 constants/iwram.inc，新增 gGlSceneWork 至 constants/ewram.inc。两 RAM 值的既有 .inc 无定义。下列 26 个新标量常量写入 constants/card_info.inc 的连续 F20-Seg-5 小节。

| REF 地址 | 既有主符号 | 计划主符号 | 既有原生入边数量 |
|---|---|---|---:|
|02006ed0|gFontJpCtx|gFontJpCtx|147|
|0201af20|-|gGlSceneWork|0|
|03000000|gIntrTable|gIntrTable|21|
|03000040|gPrng|gPrng|475|
|030003a0|DAT_030003a0|gSioLinkWork|4|
|04000008|BG0CNT|BG0CNT|169|
|04000028|BG2X|BG2X|12|
|04000108|TM2CNT_L|TM2CNT_L|4|
|04000128|SIOCNT|SIOCNT|28|
|04000200|IE|IE|31|
|04000208|IME|IME|33|
|080edd59|tick_sio_deck_sync_scene+1|service_sio_link_timer2_irq+1|1|
|09e4e980|DWORD_09e4e980|sio_receive_index_by_player_id|1|
|09e4e984|s_Retry_%04X_09e4e984|sio_retry_format|1|
|09e4e990|s_BASICSIO:Time_Out_Recieve:%d_09e4e990|sio_receive_timeout_format|1|
|09e4f1b4|-|font_test_ascii|0|
|09e4f1bc|-|font_test_sjis|0|
|09e5eef4|DWORD_09e5eef4|sio_type_f0_record|1|
|09e5ef02|DAT_09e5ef02|sio_type_d0_record|1|
|09e5ef10|DWORD_09e5ef10|sio_type_e0_record|2|
|09e5f854|font_jp_base_table|font_jp_base_table|262|

新 Ghidra 目标设 USER_DEFINED primary，现有 USER 目标保持身份。R7 既有 DEFAULT 或 ANALYSIS 目标允许作为次标签保留，动态标签交由 Ghidra 自然消失。保留外部目标既有数据类型和所有入边。R7 结构化发生在 asm/rom.s，不重新定义原生字符串或扩大现有 DWORD。030003a0 新主符号带来的段外字面量导出拼写漂移只保留在完整中间导出。过滤时核对同字槽地址、相同原始 u32 和已评审的新旧表达式，再恢复这些段外源行。

080ede14 加入 primary USER_DEFINED DATA 到奇地址 080edd59，并保留 080edde2 操作数 0 指向同一奇地址的既有 DATA。保留原生派生 Thumb 标签和函数身份，GNU 使用 service_sio_link_timer2_irq + 1（含 Thumb 位）。

| 常量名 | 值 |
|---|---:|
|GL_SCENE_BG0CNT_INITIAL|0x00000189|
|SIO_LINK_STATUS_FLAG_OFFSET|0x0000033f|
|SIO_TX_RING_TAIL_OFFSET|0x00000464|
|SIO_TX_RING_PENDING_OFFSET|0x0000046c|
|SIO_RX_PACKET_PAYLOAD0_OFFSET|0x00000472|
|SIO_RX_PACKET_PAYLOAD1_OFFSET|0x00000474|
|SIO_TX_SEQUENCE_OFFSET|0x0000057e|
|SIO_RX_TIMEOUT_TICK_OFFSET|0x00000582|
|SIO_QUEUE_STATUS_FLAGS_OFFSET|0x00000584|
|SIO_RX_DEQUEUE_BUSY_OFFSET|0x0000058c|
|SIO_RX_PENDING_MESSAGE_COUNT_OFFSET|0x00000592|
|SIO_RX_RECEIVE_RESULT_OFFSET|0x00000594|
|SIO_RX_RING_HEAD_OFFSET|0x0000059c|
|SIO_LINK_NEGOTIATION_PAYLOAD1_OFFSET|0x00000922|
|SIO_TIMER2_USER_CALLBACK_OFFSET|0x00000924|
|SIO_TX_PACKET_BUFFER_OFFSET|0x00000928|
|SIO_TX_PACKET_PAYLOAD0_OFFSET|0x0000092a|
|SIO_SYNC_CONTEXT_CLEAR_BYTES|0x00000938|
|BG_MAP_TILE_AND_FLIP_MASK|0x00000fff|
|SIO_TYPED_RECORD_HEADER|0x00008006|
|SIO_PACKET_WITHOUT_SEQUENCE_MASK|0x0000f0ff|
|IE_TIMER2_CLEAR_MASK|0x0000ffdf|
|SIO_TIMER2_RELOAD_CONTROL|0x00c3feb9|
|GL_SCENE_CLEAR_CPUSET_CONTROL|0x05000023|
|BG_SCREENBLOCK_1_BASE|0x06000800|
|SIO_RETRY_PACKET_TYPE_STEP|0xfffff000|
|gSioLinkWork|0x030003a0|
|gGlSceneWork|0x0201af20|

同值核对见 constants/duel_field.inc:56,58,97,527,779、constants/card_info.inc:58,2254,2284,2778、constants/ewram.inc:358,416,538、constants/oam_attr.inc:10。SIO 与 duel/UI 槽域、字节角色各异。0x584 同为 gPrng 指针映射下的偏移，既有 display_flag 描述与本段的溢出及超时置位证据不合，本段用 SIO_QUEUE_STATUS_FLAGS_OFFSET。06000800 为通用 BG 屏幕块 1，已有同值 CARD_DESC_BG_VRAM_A 面向牌描述页。四处 BG tilemap 低十位索引复用 CARD_FRAME_TILE_INDEX_MASK，连同原有 `080dcd78` 绑定维持同一硬件字段。保留 tile 索引和翻转位的 `0x0fff` 使用 BG_MAP_TILE_AND_FLIP_MASK。05000023 是 CpuSet 控制字，无 Ghidra 地址目标。 [已有 BG 消费者](../../../asm/18_pack_card_info.s#L14462)

## R7 carve 计划

### asm/rom.s:2106，旧 offset 0x1E4E97D 长 0x887

```asm
    .incbin "roms/2343.gba", 0x1E4E97D, 0x3
sio_receive_index_by_player_id:
    .byte 1, 0, 0, 0
sio_retry_format:
    .asciz "Retry %04X\n"
sio_receive_timeout_format:
    .asciz "BASICSIO:Time Out Recieve:%d\n"
    .incbin "roms/2343.gba", 0x1E4E9AE, 0x806
font_test_ascii:
    .asciz "Test"
    .zero 3
font_test_sjis:
    .byte 0x83, 0x65, 0x83, 0x58, 0x83, 0x67, 0x00
    .zero 1
    .incbin "roms/2343.gba", 0x1E4F1C4, 0x40
```

### asm/rom.s:2419，旧 offset 0x1E5EEF4 长 0x3C

```asm
sio_type_f0_record:
    .hword 0xf002, 0, 0, 0, 0, 0, 0
sio_type_d0_record:
    .hword 0xd002, 0, 0, 0, 0, 0, 0
sio_type_e0_record:
    .hword 0xe002, 0, 0, 0, 0, 0, 0
    .incbin "roms/2343.gba", 0x1E5EF1E, 0x12
```

尾部 0x1E5EF1E 起的原 18 B 保持原样。下段的 `tick_gl_scene_state_machine` 在 `080ee716` 执行 LDR，从 literal 槽 `080ee758` 读出 Thumb 分派表地址 `09e5ef20`。表首为 080ee52d（现名 init_gl_scene_state + 1）。09f52039 命中的偶数值 080ee52c 位于非对齐资产数据，且无 Ghidra 入边。保留现名、函数身份与表项字节。 [取址指令](../../../asm/20_anim_jp_tileblit.s#L11487) [literal](../../../asm/20_anim_jp_tileblit.s#L11520)

结构数据带入的 104 B 及首尾各 .incbin 校对原 ROM 均匹配。两 anchor 总长度保持 0x887 和 0x3C，后续源地址和对齐保持原样。


## R5 函数改名及调用边

保留 27 个函数原生 ID、body、签名约定与入口模式。只对下列 15 个现名与行为直接冲突的函数执行原生改名，保持地址和引用身份。

| 地址 | 原名 | 新名 | 既有 direct BL / Thumb DATA | 消费证据 |
|---|---|---|---|---|
|080ed674|check_prng_anim_frame_slot_occupied|check_sio_receive_end_record|1 / 0|RX ring 0x5A0、14 B 步长与 0xB000 尾包匹配|
|080ed6fc|dequeue_prng_anim_entry|dequeue_sio_receive_payload|4 / 0|读取 RX head 和完成计数，输出短包或重组载荷|
|080ed858|write_sprite_row_to_vram_buffer|queue_sio_send_payload|16 / 0|把数据封装为 9/A/B 记录后更新 TX tail 和 pending|
|080edd58|tick_sio_deck_sync_scene|service_sio_link_timer2_irq|0 / 1|080edde2 和 IE 0x0020 安装 Timer 2 回调|
|080edee4|zero_fill_vram_bg2_row|zero_fill_bg_char_tile_range|0 / 0|32 字节单位的 BG 字符区连续清零|
|080edf00|upload_tile_and_palette_from_struct|upload_bg_tiles_and_palette_4bpp|3 / 0|复合资源的 BG 字符及 BG 调色板上传|
|080edf4c|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|12 / 0|消费资源的坐标和 tilemap 项并写两屏幕块|
|080ee010|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|27 / 0|四参数通用 4bpp BG 资源上传，包含调色板、字符及地图|
|080ee050|upload_sprite_tiles_and_write_oam|load_bg_bundle_to_screen_blocks_4bpp|1 / 0|第 5 参数同时选字符页与地图屏幕块，32 B 每字符|
|080ee15c|upload_sprite_tiles_to_obj_vram_with_pal|load_bg_tiles_palette_and_tilemap_8bpp|1 / 0|64 B 每字符且对非零像素重定位，目标为 BG 地址|
|080ee264|upload_sprite_tiles_with_palette_blend|load_bg_bundle_to_screen_blocks_8bpp|1 / 0|第 5 参数同时选字符页与地图屏幕块，64 B 每字符|
|080ee43c|upload_palette_rows_to_bg_vram|upload_bg_palette_banks|5 / 0|实际写 05000000 BG 调色板 RAM|
|080ee454|upload_4bpp_nibble_tile_rows_to_obj_vram|pack_bg_4bpp_tile_block|1 / 0|四个低 nibble 打包为一半字，再写 BG 字符区|
|080ee4ac|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|8 / 0|组半字逐位复制固定块至 BG 字符区|
|080ee580|render_jp_string_pair_to_bg_vram|render_bg_font_test_strings|0 / 0|确证内部固定 ASCII 和 Shift-JIS Test，绘到 BG 字符区|

| BL PC | 旧操作数 | 新操作数 | 源码位置 |
|---|---|---|---|
|0801d9e8|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:1945|
|0801d9f6|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:1951|
|0801da2a|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:1978|
|0801dacc|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:2054|
|0801db3c|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:2104|
|08023bfa|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:14300|
|08023c04|upload_tile_and_palette_from_struct|upload_bg_tiles_and_palette_4bpp|01_vija_scene_text.s:14304|
|08023c10|upload_tile_and_palette_from_struct|upload_bg_tiles_and_palette_4bpp|01_vija_scene_text.s:14309|
|08023c20|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:14316|
|08023d86|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:14501|
|08023e94|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:14644|
|08023ea0|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:14649|
|08023f40|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:14727|
|08026360|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:19658|
|080264ea|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:19856|
|0802675e|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:20195|
|08026a7c|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:20623|
|08026ab8|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:20650|
|08026c26|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:20853|
|080273c6|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:21906|
|08027b4a|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|01_vija_scene_text.s:22938|
|08027d50|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23215|
|08027dae|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23262|
|08027dc0|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23271|
|08027dfc|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23303|
|08027e1a|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23319|
|08027e2c|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23328|
|08027e8e|dequeue_prng_anim_entry|dequeue_sio_receive_payload|01_vija_scene_text.s:23389|
|08028250|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23942|
|08028268|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23954|
|08028292|write_sprite_row_to_vram_buffer|queue_sio_send_payload|01_vija_scene_text.s:23986|
|0802873c|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:24718|
|08028752|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:24729|
|08028760|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:24735|
|0802b61e|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:30823|
|0802b62c|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:30829|
|0802b63a|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|01_vija_scene_text.s:30835|
|0802cd04|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|02_text_lp_fieldspell.s:1390|
|0802cd12|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|02_text_lp_fieldspell.s:1396|
|0802cd20|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|02_text_lp_fieldspell.s:1402|
|0802d102|upload_palette_rows_to_bg_vram|upload_bg_palette_banks|02_text_lp_fieldspell.s:1929|
|0802d112|upload_4bpp_nibble_tile_rows_to_obj_vram|pack_bg_4bpp_tile_block|02_text_lp_fieldspell.s:1936|
|0802d1f0|upload_palette_rows_to_bg_vram|upload_bg_palette_banks|02_text_lp_fieldspell.s:2062|
|0802d200|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2069|
|0802d21c|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2081|
|0802d298|upload_palette_rows_to_bg_vram|upload_bg_palette_banks|02_text_lp_fieldspell.s:2162|
|0802d2a8|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2169|
|0802d2c4|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2181|
|0802d356|upload_palette_rows_to_bg_vram|upload_bg_palette_banks|02_text_lp_fieldspell.s:2272|
|0802d366|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2279|
|0802d382|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2291|
|0802d41e|upload_palette_rows_to_bg_vram|upload_bg_palette_banks|02_text_lp_fieldspell.s:2390|
|0802d42e|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2397|
|0802d44a|upload_indexed_tile_rows_to_obj_vram|copy_bg_4bpp_tile_block|02_text_lp_fieldspell.s:2409|
|080954dc|write_sprite_row_to_vram_buffer|queue_sio_send_payload|12_equip_activation_scan.s:2638|
|08095502|dequeue_prng_anim_entry|dequeue_sio_receive_payload|12_equip_activation_scan.s:2660|
|080e6288|upload_sprite_tiles_to_obj_vram_with_pal|load_bg_tiles_palette_and_tilemap_8bpp|19_pack_eligibility_anim.s:14512|
|080e63c0|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|19_pack_eligibility_anim.s:14668|
|080e641a|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|19_pack_eligibility_anim.s:14711|
|080e6428|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|19_pack_eligibility_anim.s:14717|
|080ebc12|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|20_anim_jp_tileblit.s:5632|
|080ebc20|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|20_anim_jp_tileblit.s:5638|
|080ebc2e|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|20_anim_jp_tileblit.s:5644|
|080ec332|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|20_anim_jp_tileblit.s:6551|
|080ec340|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|20_anim_jp_tileblit.s:6557|
|080ed7a4|check_prng_anim_frame_slot_occupied|check_sio_receive_end_record|20_anim_jp_tileblit.s:9246|
|080ee030|upload_tile_and_palette_from_struct|upload_bg_tiles_and_palette_4bpp|20_anim_jp_tileblit.s:10454|
|080ee03c|write_tile_row_to_vram|write_bg_tilemap_bundle_entries|20_anim_jp_tileblit.s:10459|
|080fa58e|dequeue_prng_anim_entry|dequeue_sio_receive_payload|21_font_title_scene.s:14847|
|080fa8ae|write_sprite_row_to_vram_buffer|queue_sio_send_payload|21_font_title_scene.s:15272|
|080fa9aa|write_sprite_row_to_vram_buffer|queue_sio_send_payload|21_font_title_scene.s:15400|
|080fab36|write_sprite_row_to_vram_buffer|queue_sio_send_payload|21_font_title_scene.s:15607|
|080fae50|dequeue_prng_anim_entry|dequeue_sio_receive_payload|21_font_title_scene.s:16042|
|080faeec|write_sprite_row_to_vram_buffer|queue_sio_send_payload|21_font_title_scene.s:16124|
|080fb090|write_sprite_row_to_vram_buffer|queue_sio_send_payload|21_font_title_scene.s:16355|
|080fb0ae|write_sprite_row_to_vram_buffer|queue_sio_send_payload|21_font_title_scene.s:16370|
|080fbef4|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|21_font_title_scene.s:18009|
|080fbfa2|load_pack_tile_and_map_to_vram|load_bg_tiles_palette_and_tilemap_4bpp|21_font_title_scene.s:18097|
|08105c30|upload_sprite_tiles_and_write_oam|load_bg_bundle_to_screen_blocks_4bpp|22_cardlist_scene.s:16803|
|08105c52|upload_sprite_tiles_with_palette_blend|load_bg_bundle_to_screen_blocks_8bpp|22_cardlist_scene.s:16818|

附加引用为 080edde2 的指令 DATA 边与 080ede14 的 Thumb 字面量。地址 080edd59 保留；GNU 文字用 service_sio_link_timer2_irq + 1。其余 14 个改名入口及奇地址全 ROM 物理指针扫描均为零。0 个新函数、删除或 body 调整。CSV 的 15 行按地址同步，相关源码注释依下列逐址补充。

跟踪非函数源码注释匹配旧名 load_pack_tile_and_map_to_vram 的位置为 constants/card_info.inc:27、constants/duel_field.inc:39、tools/rom-export/export_ui_tile_blocks.py:4,141，指向新名 load_bg_tiles_palette_and_tilemap_4bpp。导出器重新生成的 data/lang-select-tiles.s 可随动变更其同名注释。历史 proposal/review 保留历史名称。

## R5 ASCII plate

本节逐址全文替换本段 27 处与下列有证据的段外调用者 plate。标题末为现有原生函数名。已存在的 doc/dev/eval/<地址>.plate.txt 以相同 ASCII plate 同步。080e6404 和 080ebbf4 的原生 plate 已采用现行职责描述，两份旧快照仍有旧名，直接将快照同步为各自现有原生 ASCII plate。原生两处 plate 无需重复写入。

### 0801d998 card_image_decode_wrapper

```text
@ Load card image tiles and frame graphics for the card info page.
@ r0 is the u16 card ID. Forward r1 and r2 to draw_atk_def_label_to_vram on the paths that draw those labels.
@ Read the card subtype and level from card_stats_table.
@ Call load_bg_tiles_palette_and_tilemap_4bpp twice for the fixed background bundles, then decode_card_image_6bpp.
@ Subtypes 1 through 20, 22 and 23 take three mutually exclusive frame paths.
@ Each of those paths calls load_bg_tiles_palette_and_tilemap_4bpp once more with its selected bundle,
@ then draws the card name and copies frame palettes and tiles. Other subtypes skip the frame load.
```

### 08026748 run_campaign_step5_pack_vram_and_text_init

```text
Init handler for campaign_scene_handler dispatch table index 5. Trigger: gPrng+0x202 bits[13:6] == 0x05. Initializes pack-select VRAM and text: (1) zero_fill_by_halfword(0x06001180, 0x80*8=0x400 halfwords) clears BG tile region 1; (2) load_bg_tiles_palette_and_tilemap_4bpp(0x840, 0x50, 0x148, 0x09b96c2c) loads pack tile and tilemap; (3) zero_fill_by_halfword(0x06000800, 0xc0*8=0x600 halfwords) clears BG tile region 2; (4) loop r4=0..6 calls render_text_with_font_type_select(r4) 7 times; (5) clears scene_ctx(0x02023360)+8 halfword and word high bits; (6) increments gPrng+0x202 frame counter bits[13:6] and tail-calls SUB_08026714.

Constants:
- step_index=5
- VRAM_clear_1=0x06001180 (0x80*8=0x400 halfwords)
- pack_tile_data_ptr=0x09b96c2c
- VRAM_clear_2=0x06000800 (0xc0*8=0x600 halfwords)
- pack_tile_dest=0x840=0x84*0x10
- pack_map_offset=0x148=0xa4*2
- text_line_count=7 (loop 0..6)
- scene_ctx=0x02023360
- frame_ctr_mask=0xffffc03f
```

### 08026a2c run_campaign_step10_render_opponent_card_names

```text
Per-frame handler for campaign_scene_handler dispatch table index 10. Trigger: gPrng+0x202 bits[13:6] == 0x0a. Sequence: (1) call sync_state_and_init_sprite(1) to reset sprite state; (2) call game_str_id_to_row(0x0be4) and render_centered_text_to_bg_vram to render opponent card name row 1; (3) call write_bg_tilemap_bundle_entries for separator tile row; (4) call game_str_id_to_row(0x0be5) and render_centered_text_to_bg_vram for row 2; (5) call write_bg_tilemap_bundle_entries for second separator; (6) zero_fill_by_halfword(0x06000d80, 0x80) and zero_fill_by_halfword(0x06000900, 0x80); (7) clear scene_ctx+8 high bits with 0xff807fff mask; (8) increment gPrng+0x202 frame counter bits[13:6].

Constants:
- scene_ctx=0x02023360
- game_str_id_opponent_name_1=0x0be4
- game_str_id_opponent_name_2=0x0be5
- VRAM_clear_1=0x06000d80 (0x80 halfwords)
- VRAM_clear_2=0x06000900 (0x80 halfwords)
- gPrng_frame_ctr=gPrng+0x202 bits[13:6]
- mask_clear=0xff807fff (clears bits[14:15])
- frame_ctr_mask=0xffffc03f
```

### 08026bc8 run_campaign_step12_render_pack_name_rows

```text
Pack name text renderer for campaign_scene_handler dispatch table index 12. Trigger: gPrng+0x202 bits[13:6] == 0x0c. Reads scene_ctx(0x02023360)+3 bits[4:3] as pack_count [0..3]. If pack_count==0 jumps to completion path. Otherwise loops r4=1..min(pack_count,3): calls game_str_id_to_row(r4+0xbe0) to get pack name string row, calls render_centered_text_to_bg_vram to draw centered text, calls write_bg_tilemap_bundle_entries for separator tile. After loop calls render_opp_wins_display_oam, then tail-calls LAB_08026c56 (writes gPrng+0x202 scaler and jumps to SUB_08026714).

Constants:
- step_index=12 (0x0c)
- scene_ctx=0x02023360
- pack_count=scene_ctx+3 bits[4:3] [0..3]
- game_str_id_base=0xbe0 (0xbe*0x10); loop: id=r4+0xbe0
- max_loop=3 (loop guard cmp r4,#0x3; ble)
- tile_row_data=0x09b953b4
```

### 0802727c run_campaign_step24_fadein_and_field_init

```text
campaign_scene_handler dispatch table index 24. Trigger: gPrng+0x202 bits[13:6] == 0x18. Sequence: (1) bl tick_aob_display_with_fadein; if returns 0 (fade-in not complete): b SUB_08026714 to wait. If returns nonzero (complete): (2) bl build_field_slot_bitmask; (3) bl init_duel_field_icon_and_bg_vram; (4) branches on [0x02006c2c] bits[2:0] = deck_type [0..5] twice to select tile data and BG color data; (5) bl draw_decimal_with_offset(0x40, 0x210, src, 0x10f) and (0x80, 0x21c, 0x1, ..); (6) if scene_ctx+0x4 bits[7:5] > 2 and bits[4:3] > 5: bl game_str_id_to_row + bl render_centered_text_to_bg_vram + bl write_bg_tilemap_bundle_entries; (7) OAM sprite batch-write loop for card condition sprites; exits via b SUB_08026714.

Constants:
- deck_type_reg = [0x02006c2c] bits[2:0] [0..5]
- x_win_label = 0x40, y_win_label = 0x84*4 = 0x210
- x_lp_label = 0x80, y_lp_label = 0x87*4 = 0x21c
- oam_sprite_loop_stride = 0xc0<<4 = 0xc00
```

### 08027c98 build_campaign_sprite_row_by_type

```text
Build campaign link messages from the case selector in r0. Cases 1, 3 and 4 submit payloads through queue_sio_send_payload. Those cases use the player name and level, a two-byte message header, and the 0x118-byte work buffer at 0x03000288 respectively. Other cases fill message fields from the campaign state, profile and fixed protocol values.
```

### 0802826e run_campaign_card_select_handler_10

```text
Handle campaign card selection case 10 using the parent frame's buffer at sp+0x11C. Fill the first three halfwords, copy the 0x118-byte payload template from 0x02001138 and pass 0x11E bytes to queue_sio_send_payload. Branch to the shared campaign frame epilogue.
```

### 0802872c load_pack_tiles_with_palette_init

```text
Function: select one of two pack tile loading paths based on r0 flag, then initialize palette flags. When r0==0: loads pack tile set B (0x09ba050c, 0x30 tiles, 2bpp mode 0x4e) to VRAM 0xc00 and pack tile set C (0x09b9fa20, 0x20 tiles, mode 0x2) to VRAM 0x800. When r0!=0: loads only pack tile set A (0x09b9e6e8, 0x10 tiles, mode 0x2) to VRAM 0xc00. Both paths converge: copy_bytes_by_halfword copies 0x20 halfwords from ROM 0x09b9e6c8 to PAL_RAM 0x05000220; tile_2d_row_copy copies 0x20x8 rows from ROM 0x09b9c6c8 to VRAM 0x06010000; sets bit0 of byte [0x02023360+0x36] (palette init flag). Exit pop {r0}; bx r0 (Sub-case E, void).

Side effects:
- VRAM tile offset 0xc00 (or 0x800): pack tile data written via load_bg_tiles_palette_and_tilemap_4bpp
- PAL_RAM 0x05000220: 0x20 halfwords (64 bytes) palette copy
- VRAM 0x06010000: 0x20x8 = 0x100 rows tile 2D copy
- [0x02023360+0x36] bit0 := 1 (palette init flag)

Constants:
- VRAM_TILE_BASE_C = 0xc00 (0xc0<<4, OBJ tile index)
- VRAM_TILE_BASE_B = 0x800 (0x80<<4)
- PACK_TILES_A = 0x09b9e6e8 (r0!=0 path: 16 tiles, mode 2)
- PACK_TILES_B = 0x09ba050c (r0==0 path: 48 tiles, mode 0x4e)
- PACK_TILES_C = 0x09b9fa20 (r0==0 path: 32 tiles, mode 2)
- PACK_PAL_SRC = 0x09b9e6c8 // palette data source (32 halfwords)
- PAL_RAM_DEST = 0x05000220
- VRAM_BG_BASE = 0x06010000
- PAL_INIT_FLAG_OFFSET = 0x36 // [0x02023360+0x36] bit0
```

### 0802b590 init_pack_card_info_screen_vram

```text
Pack buy/card info screen complete VRAM init + card name text render function, called by run_duel_puzzle_scene_state_machine (duel_puzzle main loop) and run_campaign_step30_pack_card_info_display (0x080277a4). Accepts r0=card_name_ptr, r1=pack_index [0..N]. Flow: writes DISPCNT shadow (gPrng+0x174 = 0x0401), writes DISPCNT register (0x04000000 = 0), calls reset_display_and_obj_vram, store_ewram_ctx_ptr_and_clear_mode_flags, writes BG0-BG3 control regs, reset_all_bg_scroll_regs_and_shadows, upload_pack_vram_and_palette; zero_fills three BG/OBJ tile regions; copies palette and pack tile data; calls load_bg_tiles_palette_and_tilemap_4bpp three times (pack cover/title/background tile+map layers); inits line buffer (col=0x1e, font=2); computes name length to select font (long > 0xef bytes use narrow); two text_render_wrapper calls to render name; commit_line_buffer_to_sprite_vram; writes tilemap index row.

Constants:
- DISPCNT shadow = gPrng+0x174; value = 0x0401 (BG0+OBJ on)
- BG0CNT=0x0005, BG1CNT=0x0104, BG2CNT=0x820a, BG3CNT=0x0407
- OBJ VRAM = 0x06004000, size = 0xc000 bytes (zero_fill)
- BG tile = 0x06010000, size = 0x8000 bytes (zero_fill)
- pack palette src = 0x05000220 (0x20 halfwords)
- pack tile data src = 0x09b8fb8c (0x2000 bytes)
- load_bg_tiles_palette_and_tilemap_4bpp: 3 calls for 3 pack graphic layers
- line_buf setup: col=0x1e, font=2
- long name threshold = 0xef (239 bytes; len*4 comparison)
- commit target = 0x060053c0, tilemap area = 0x06000812
```

### 0802cc68 init_card_name_result_screen

```text
Fully initialize the card-name result screen: validate card_id range, configure VRAM/BG registers, upload tiles and palette, init font buffer, render card name. r0=card_id [0x2711..0x2744]; validated as r0-0x2711 in [0..0x33], else return 0. Steps: clear DISPCNT, reset_display_and_obj_vram, store_ewram_ctx_ptr_and_clear_mode_flags, set BG0-3CNT, reset_all_bg_scroll_regs_and_shadows, upload_pack_vram_and_palette, zero_fill_by_halfword (VRAM regions), copy_bytes_by_halfword (tiles/palette), load_bg_tiles_palette_and_tilemap_4bpp, setup_line_buf_pos_and_font, init_jp_font_linebuf_for_render, render_card_name_escape_to_line, commit_glyph_linebuf_to_sprite_vram_with_index. Returns 1 on success, 0 if card_id out of range. Side effects: DISPCNT=0, BG0CNT=0x5, BG1CNT=0x104, BG2CNT=0x8208, BG3CNT=0x407, VRAM/PAL. Constants: DISPCNT=0x04000000, card_id_adjust=-0x2711, max_adjusted=0x33, gPrng_slot_offset=0x174, VRAM_BG=0x06004000, PAL_BASE=0x05000220.
```

### 0802d1a0 init_opponent_card_bg_vram

```text
Initialize the BG resources for opponent index r0. Select the palette record at opponent_palettes_base + r0*288, the top and bottom tile records at r0*0x2000 from their bases, and the corresponding tilemap records at r0*0x4b0 from their bases. Clear both tilemap regions, upload eight BG palette rows, clear the backdrop palette entry, and copy the top and bottom tiles and tilemap rows. run_campaign_step20_card_display_init calls this when preparing the next opponent's display.

Constants:
- opponent_palettes_base = 0x09b101ac (ROM opponent palette data start)
- opponent_top_tiles_base = 0x09b1200c (ROM opponent top tile start)
- opponent_bottom_tiles_base = 0x09b51cfc (ROM opponent bottom tile start)
- opponent_top_tilemap_base = 0x09b4800c (ROM opponent top tilemap start)
- opponent_bottom_tilemap_base = 0x09b87cfc (ROM opponent bottom tilemap start)
- 0x80*0x10=0x800 (zero_fill target size, single tilemap region)
- 0x14 = 20 (tilemap row count passed via sp[0x0] to upload_tilemap_rows_with_offset)
```

### 0802d25c init_pack_selection_tile_vram_default

```text
Function: initialize pack selection screen default VRAM/palette (generic path with no specified deck). No APCS input. Loads three fixed ROM data sets: ROM_PALETTE=0x09b97b28 (palette), ROM_TILES=0x09b97d68 (tile data), ROM_TILEMAP=0x09b9bd68 (tilemap data). Executes in order: (1) zero_fill_by_halfword clears BG tilemap VRAM 0x06000800 and 0x06001000 (each 0x800 halfwords = 0x1000 bytes); (2) upload_bg_palette_banks(ROM_PALETTE, 8) uploads 8 palette rows; (3) writes 0 to PAL_RAM 0x05000000 (clears background color); (4) copy_bg_4bpp_tile_block(ROM_TILES+0x2000, 0x10) uploads 16 BG character tiles; (5) upload_tilemap_rows_with_offset(ROM_TILEMAP, 1, 0x10, 0x1e) uploads tilemap rows; (6) repeats copy_bg_4bpp_tile_block(ROM_TILES+0x88*2=0x110, 0x14 rows); (7) upload_tilemap_rows_with_offset(tilemap_offset, 2, 0x88*2, 0x1e). Exit pop {r0}; bx r0 (Sub-case E, void).

Side effects:
- VRAM 0x06000800 (0x1000 bytes): zero cleared
- VRAM 0x06001000 (0x1000 bytes): zero cleared
- BG palette: ROM_PALETTE (8 rows) uploaded
- PAL_RAM 0x05000000: cleared to 0
- OBJ VRAM: ROM_TILES data uploaded (16 + 20 rows)
- BG tilemap: ROM_TILEMAP rows uploaded

Constants:
- ROM_PALETTE = 0x09b97b28
- ROM_TILES = 0x09b97d68
- ROM_TILEMAP = 0x09b9bd68 + 0x96*8 = 0x09b9c218
- OBJ_VRAM_BASE_A = 0x06000800
- OBJ_VRAM_BASE_B = 0x06001000
- PAL_RAM_BASE = 0x05000000 (0xa0<<19)
- PALETTE_ROWS = 8
- TILE_ROWS_A = 0x10
- TILE_ROWS_B = 0x14
- TILEMAP_STRIDE = 0x1e
```

### 0802d2fc init_pack_selection_tile_vram_by_deck_a

```text
Function: pack selection screen VRAM/palette init (deck type A, internal key=0x2711). No APCS input. Entry immediately ldr r0, 0x2711 then calls find_deck_record_index_by_key, return value r0 is deck_record_index; subs r4,r4,r0 computes relative_deck_index (r4 at entry was already assigned 0 by adds r4,r0). Then based on relative_deck_index computes 5 ROM data pointers (r5=palette, r8/r9/r10=3 tile sets, r4=tilemap): step formula r5=idx*9*32 + ROM_PALETTE_A, others use similar multiplication. Executes: (1) zero_fill_by_halfword x2 clears BG tilemap VRAM 0x06000800/0x06001000; (2) upload_bg_palette_banks(r5, 8); (3) clears PAL_RAM 0x05000000; (4) copy_bg_4bpp_tile_block(r8, 0x10); (5) upload_tilemap_rows_with_offset(r8_offset, 1, 0x10, 0x1e); (6) copy_bg_4bpp_tile_block(r9=ROM_TILES+0x88*2, 0x14); (7) upload_tilemap_rows_with_offset(r4=tilemap, 2, 0x110, 0x1e). Structure fully symmetric with init_pack_selection_tile_vram_default; difference is all ROM pointers computed dynamically from deck_record_index rather than fixed constants.

Side effects:
- VRAM 0x06000800 (0x1000 bytes): zero cleared
- VRAM 0x06001000 (0x1000 bytes): zero cleared
- BG palette: deck-specific palette (8 rows) uploaded
- PAL_RAM 0x05000000: cleared to 0
- OBJ VRAM: deck-specific tile data uploaded

Constants:
- DECK_KEY_A = 0x2711 // find_deck_record_index_by_key internal key (10001 decimal)
- PALETTE_TABLE_A = 0x09a1a52c
- TILEMAP_TABLE_A = 0x09a1dfac
- TILEMAP_TABLE_B = 0x09a98dec
- OBJ_VRAM_BASE_A = 0x06000800
- OBJ_VRAM_BASE_B = 0x06001000
- PAL_RAM_BASE = 0x05000000
- PALETTE_ROWS = 8
- TILE_ROWS_A = 0x10
- TILE_ROWS_B = 0x14
- TILEMAP_STRIDE = 0x1e
```

### 0802d3c4 init_pack_selection_tile_vram_by_deck_b

```text
Function: pack selection screen VRAM/palette init (deck type B, internal key=0x4e20). No APCS input. Entry through prologue completes high-register save, then immediately ldr r0, 0x4e20 calls find_deck_record_index_by_key, return value r0 is deck_record_index; subs r4,r4,r0 computes relative_deck_index (r4 at entry adds r4,r0 already initialized to 0). Then based on relative_deck_index computes 5 ROM data pointers: r5=palette (PALETTE_TABLE_B=0x09953cec, step idx*9*32), r10=tilemap A (0x09956c2c), r9=tilemap B (0x099ba04c), r8=tilemap C (0x099aac2c), r4=tilemap D (0x09a0e04c). Executes: (1) zero_fill_by_halfword x2 clears BG tilemap VRAM 0x06000800/0x06001000 (each 0x800 halfwords); (2) upload_bg_palette_banks(r5_deck_palette, 8); (3) writes 0 to PAL_RAM 0x05000000 (clears background color); (4) copy_bg_4bpp_tile_block(r8, 0x10); (5) upload_tilemap_rows_with_offset(r8_offset, 1, 0x10, 0x1e); (6) copy_bg_4bpp_tile_block(r9+0x88*2, 0x14); (7) upload_tilemap_rows_with_offset(r4=tilemap, 2, 0x88*2, 0x1e). Structure fully symmetric with init_pack_selection_tile_vram_by_deck_a (0x0802d2fc); only deck_key and ROM table bases differ: deck_key_B=0x4e20 vs deck_key_A=0x2711.

Side effects:
- VRAM 0x06000800 (0x1000 bytes): zero cleared
- VRAM 0x06001000 (0x1000 bytes): zero cleared
- BG palette: deck-B-specific palette (8 rows) uploaded
- PAL_RAM 0x05000000: cleared to 0
- OBJ VRAM: deck-B-specific tile data uploaded
- BG tilemap: deck-B-specific tilemap data uploaded

Constants:
- DECK_KEY_B = 0x4e20 // find_deck_record_index_by_key internal key (20000 decimal)
- PALETTE_TABLE_B = 0x09953cec
- TILEMAP_TABLE_A = 0x09956c2c
- TILEMAP_TABLE_B = 0x099ba04c
- TILEMAP_TABLE_C = 0x099aac2c
- TILEMAP_TABLE_D = 0x09a0e04c
- OBJ_VRAM_BASE_A = 0x06000800
- OBJ_VRAM_BASE_B = 0x06001000
- PAL_RAM_BASE = 0x05000000
- PALETTE_ROWS = 8
- TILE_ROWS_A = 0x10
- TILE_ROWS_B = 0x14
- TILEMAP_STRIDE = 0x1e
```

### 08095498 submit_sprite_row_data

```text
Build a message in a 256-byte stack buffer. Write the low 16 bits of r0 as its message selector. If signed r1 is -1, omit the optional second halfword. Otherwise include r1 in the header. Copy r3 payload bytes from r2 when the count is positive and round their storage up to a halfword. Dispatch the selector and then queue the prepared byte count with queue_sio_send_payload.
```

### 080e6264 load_menu_preview_bg_bundle_by_parity

```text
Load the 8bpp BG bundle in r1 through load_bg_tiles_palette_and_tilemap_8bpp. For p equal to r0 bit 0, use map-cell base 0x0540+12*p, palette color/index base 32+64*p and 32-byte tile slot 0x0046+0x00DC*p.
```

### 080e63b4 load_menu_bg_and_obj_base_resources

```text
Load the 4bpp BG bundle at 0x09CF006C with map-cell base 0x0C00, palette color base 16 and 32-byte tile slot 2. Use load_bg_tiles_palette_and_tilemap_4bpp. Copy 32 bytes from 0x09CF203C to BG palette 0x05000040 and from 0x09CF8074 to OBJ palette 0x050003E0. Copy 2048 bytes from 0x09CF8094 to OBJ character VRAM at 0x06010000.
```

### 080ed484 write_sio_deck_sync_entry

```text
Send one 14-byte SIO record from r0. Reject the send when SIOCNT bits 4 and 5 exceed 0x10 or the low-level transmit enqueue fails. Copy the record to session+0x928 and insert the current sequence at header bits 8 through 11. On success copy the staged record into the 16-record retransmit history at session+0x380 and advance the sequence modulo 16. Return 1 on success or 0 on failure.
```

### 080ed52c write_sio_deck_sync_entry_typed

```text
Send a typed SIO record. Place 0x8006 in the first halfword and the low 16 bits of r0 and r1 in the next two halfwords, then pass the 14-byte stack record to write_sio_deck_sync_entry.
```

### 080ed550 tick_sio_deck_sync_round

```text
Service outgoing traffic for the SIO session. When retransmit work is pending, select the current history record and change a type E retry to type D by subtracting 0x1000 from its header. Decrement the retry count on success. Otherwise send the next queued transmit record, advance the head modulo 64 and decrement the pending count on success. Send the type F control record when the transmit ring is empty.
```

### 080ed62c advance_sio_deck_sync_slot

```text
Append the received 14-byte SIO record to the receive ring at session+0x5A0. Advance the producer index at session+0x598 modulo 64 and service the outgoing queue.
```

### 080ed674 check_prng_anim_frame_slot_occupied

```text
Search the circular SIO receive ring for the end record matching a fragmented message starting at ring index r0. Form the expected type B header from the starting low byte plus six and compare with each candidate after clearing its sequence bits. Return 1 on a match or 0 when the search limit is reached.
```

### 080ed6fc dequeue_prng_anim_entry

```text
Dequeue the next completed SIO message into the buffer at r0. Use session+0x592 as the completed-message count and session+0x58C as the dequeuer guard. Consume a short type 9 record or reassemble type A records ending with type B, using the receive-ring head at session+0x59C. Return the encoded message length in bytes, rounded to a halfword, or zero when no message is available.
```

### 080ed858 write_sprite_row_to_vram_buffer

```text
Queue r1 payload bytes from r0 for SIO transmission, rounding the byte count up to a halfword. Require an installed Timer 2 link interrupt handler. Use a single type 9 record for up to six halfwords, or a chain of type A fragments followed by type B for longer messages. Commit the transmit ring tail and pending record count with IME disabled. Return 0 if the handler is absent or the pending count exceeds 63, and 1 otherwise. A queue overflow sets status bit 0.
```

### 080eda30 tick_sio_deck_sync_session

```text
Service one SIO session tick with a reentry guard at session+0x588. Select the receive buffer by a four-entry signed table indexed by the SIOCNT multiplayer ID. Handle sequence retries and the received record type, append type 9, A and B records to the receive ring, and count completed messages on type 9 and B. Copy incoming type 8 payload halfwords to session+0x920 and +0x922. Print the receive-timeout diagnostic at 90 ticks and set session+0x584 bit 0.
```

### 080edd58 tick_sio_deck_sync_scene

```text
Handle the Timer 2 interrupt for the SIO link. Drive the SIO session, call the optional callback at session+0x924 and reload the Timer 2 count and control. setup_sio_link_session installs the Thumb entry in gIntrTable+0x18.
```

### 080edd90 setup_sio_link_session

```text
Set up SIO multiplayer and its Timer 2 session callback. Install a non-null r0 as the session context, clear 0x938 bytes, initialize the lower-level SIO link and store r1 at session+0x924. Install service_sio_link_timer2_irq in gIntrTable+0x18, set the Timer 2 enable bit in IE under IME, and write the Timer 2 reload and control value 0x00C3FEB9.
```

### 080ede28 teardown_sio_link_session

```text
Disable the Timer 2 interrupt in IE with IME disabled. Restore IME, clear the Timer 2 vector in gIntrTable+0x18, then reinitialize the low-level SIO link.
```

### 080ede5c reset_affine_bg_matrix_and_scroll

```text
Reset BG2 and BG3 affine reference coordinates to zero. Set both affine matrices to the identity and write 4 to BG0CNT.
```

### 080edea4 zero_fill_bg_vram_row_range

```text
Clear a packed rectangle in BG VRAM. r0 selects the 0x800-byte screenblock. The low five bits of r1 select the byte offset within the first row and bits 5 through 15 select the starting row. The same fields of r2 give the byte width and row count. Each row starts 0x20 bytes after the previous row.
```

### 080edee4 zero_fill_vram_bg2_row

```text
Zero a run of 32-byte BG character tiles at 0x06004000. Low 16 bits of r0 give the first tile slot and low 16 bits of r1 give the tile count.
```

### 080edf00 upload_tile_and_palette_from_struct

```text
Upload the palette and 4bpp characters from the BG bundle in r2. Put the character data at 0x06004000 plus 32 times the low 16 bits of r1, and palette halfwords at 0x05000000 plus twice the low 16 bits of r0. The character subheader follows the palette data. Return its tile count.
```

### 080edf4c write_tile_row_to_vram

```text
Write the 4bpp BG tilemap records from the bundle in r3. Each record holds packed Y and X coordinates and one tilemap entry. Add the low 16 bits of r0 to the cell address, use the adjacent screenblock for X above 31, add the tile-slot base in r2 to the tile index and apply the palette bank derived from r1. Return the bundle's tile count from the character subheader.
```

### 080ee010 load_pack_tile_and_map_to_vram

```text
Load a 4bpp BG palette, characters and tilemap from the resource in r3. The low 16 bits of r0 select the base map cell, r1 the palette color base, and r2 the 32-byte tile slot. Use upload_bg_tiles_and_palette_4bpp and write_bg_tilemap_bundle_entries. Return the tile count from the character subheader.
```

### 080ee050 upload_sprite_tiles_and_write_oam

```text
Load a 4bpp BG bundle from r3 into the selected character page and pair of screenblocks. Low 16 bits of r0, r1 and r2 give the map-cell base, palette color base and 32-byte character slot. In the fifth argument, the low byte selects the 0x4000-byte character page and the high byte selects the first 0x800-byte screenblock. Preserve the flip bits when rebasing map entries and return the tile count.
```

### 080ee15c upload_sprite_tiles_to_obj_vram_with_pal

```text
Load an 8bpp BG palette, characters and map from the resource in r3. The low 16 bits of r0 select the base map cell, r1 the palette color/index base and r2 the 32-byte tile slot. Copy 64 bytes per tile to 0x06004000 plus 32 times the tile slot, adding the palette index base to nonzero pixels. Write palette data to 0x05000000 plus twice the color base. Keep the tile and flip bits and add the tile slot divided by two when writing BG map entries. Return the tile count from the character subheader.
```

### 080ee264 upload_sprite_tiles_with_palette_blend

```text
Load an 8bpp BG bundle from r3 into the selected character page and pair of screenblocks. The low 16 bits of r0, r1 and r2 give the map-cell base, palette color/index base and 32-byte character slot. The fifth argument gives the character page in its low byte and first screenblock in its high byte. Rebase nonzero pixel indices while copying the character data, upload the palette, then rebase tile indices and preserve flip bits in the split map. Return the tile count.
```

### 080ee3a8 apply_palette_offset_to_tile_row

```text
Copy a packed BG tilemap rectangle from r1 to r0. The low byte of r2 gives width and the high byte gives height. Add the fifth argument to the low 12 bits of each entry and add the low byte of r3 to its palette-bank field. Skip source entries with a zero tile index. Advance the destination by 64 bytes per row.
```

### 080ee43c upload_palette_rows_to_bg_vram

```text
Upload r1 banks of 16 colors from r0 to BG palette RAM at 0x05000000. Each bank occupies 32 bytes.
```

### 080ee454 upload_4bpp_nibble_tile_rows_to_obj_vram

```text
Pack groups of four source bytes from r0 into halfwords using their low nibbles. Write a fixed 8192-byte block of packed 4bpp characters at 0x06004000 plus 32 times the low 16 bits of r1.
```

### 080ee4ac upload_indexed_tile_rows_to_obj_vram

```text
Read pairs of bytes from r0 and write them as little-endian halfwords. Copy a fixed 8192-byte block of packed 4bpp characters to 0x06004000 plus 32 times the low 16 bits of r1.
```

### 080ee4e4 upload_tilemap_rows_with_offset

```text
Write tilemap rows from r0 to the BG screenblock selected by r1. Add r2 to each nonzero source entry and store zero entries unchanged. Use r3 as the column count and the fifth argument as the row count. Advance the destination row start by 64 bytes.
```

### 080ee52c init_gl_scene_state

```text
Initialize the GL scene. Zero 35 words at gGlSceneWork with BIOS CpuSet fixed-source fill and clear video state. Set DISPCNT to 0x1340, BG0CNT to 0x0189 and BG1CNT to 4. Set brightness for all layers with coefficient -16, start the fade-in and initialize the GL state. Return 1.
```

### 080ee580 render_jp_string_pair_to_bg_vram

```text
Render the built-in ASCII and Shift-JIS font samples. Initialize all 1024 BG tilemap entries with consecutive tile indexes starting at 1 and palette bank 15. Select the glyph table at gFontJpCtx+4 using the font flags at offset 8. Draw the ASCII test string once and the Shift-JIS test string twice through render_jp_string_to_bg_vram.
```

### 080fa570 tick_puzzle_prng_anim_entry

```text
Run the SIO session callback registered by dispatch_pack_scene_frame. Guard against reentry and pass ctx+0x12 as the destination of dequeue_sio_receive_payload. Store the returned byte count in ctx+0x10 and check session status bit 0. Dispatch complete payloads on message types 0x5731 and 0x5733, including the eight-byte copy for type 0x5733.
```

### 080fa7e4 dispatch_pack_scene_frame

```text
Dispatch pack-scene frames through a 12-entry switch. The instruction at 080fa808 is 0x4687 (mov pc, r0) and branches to the target loaded from the table. State 0 clears work data, sets up SIO and renders the pack label. States 1 and 2 use queue_sio_send_payload. State 10 tears down the SIO link when the counter reaches 0x3c. State 11 clears the packed stage field at gPrng+0x206. States 3 through 9 use the default sprite and pack-card display path. The frame driver calls this indirectly.

Constants:
SIO_COUNTER_MAX=0x3c (SIO frame counter upper limit, case A triggers teardown)
GPRNG_AUX_OFF=0x206 (case B clears gPrng auxiliary field)
CASE_COUNT=0xc (switch branch total count 0..0xb)
```

### 080fae24 tick_pack_prng_anim_frame

```text
Read bit 0 of the byte at +0x584 in the SIO session pointed to by gPrng+0x1c0. If that bit is set, return zero before calling dequeue_sio_receive_payload. A type 8 message sets the scene visibility bit. A type 4 message updates the frame state, can copy a 0x118-byte frame record, and can queue the next frame index with queue_sio_send_payload. Return status to the caller.
```

### 080faf18 tick_sio_link_state

```text
Advance the pack-scene SIO link protocol once per frame. State 0 calls setup_sio_link_session. State 1 checks the local sub-state and SIO work state. State 2 dispatches protocol opcodes and can call queue_sio_send_payload and tick_pack_prng_anim_frame. State 3 calls tick_pack_prng_anim_frame and checks progress. The default path tears down the session. tick_pack_scene_sio_and_controls reaches this routine when 080fb35c through 080fb362 extract bits 6 through 13 of the halfword at gPrng+0x206 and compare the result with 1.

Constants:
SIO_CTX_BASE=0x02039eb0 (pack B EWRAM context base address)
SIO_STATE_OFF=0x434 (SIO sub-state field offset)
```

### 080fbea0 init_pack_vram_minimal

```text
init_pack_vram_minimal
Pack scene lightweight VRAM/hardware init. Clears pack state flag, turns off display (DISPCNT=0), configures BG0CNT/BG1CNT; calls reset_all_bg_scroll_regs_and_shadows and upload_pack_vram_and_palette; clears three VRAM blocks (BG tile/OBJ tile/BG screen); finally load_bg_tiles_palette_and_tilemap_4bpp loads pack tiles. Compared to init_pack_scene_vram_full (0x080fbf18), omits font rendering and BG2/BG3 configuration.
Constants:
  DISPCNT = 0x04000000
  BG0CNT = 0x04000008
  BG1CNT_VAL = 0x0105 (screen_base=4, char_base=1)
```

### 080fbf18 init_pack_scene_vram_full

```text
init_pack_scene_vram_full
Pack scene full VRAM/hardware/font init. Initializes EWRAM ctx A/B (store_ewram_ctx_ptr_and_clear_mode_flags + reset_display_and_obj_vram); configures DISPCNT=0 and BG0-3 CNT registers; sets pack state active; reset_all_bg_scroll_regs_and_shadows + upload_pack_vram_and_palette; clears three VRAM blocks + copies BG screen map + palette; load_bg_tiles_palette_and_tilemap_4bpp; selects ROM font data by charset (5-way branch), renders two title text lines and commit_line_buffer_to_sprite_vram; icon tile init double loop (20 rows x 5 cols). indeg>=8, called by multiple pack scene entry points.
Constants:
  BG0CNT_VAL = 0x4, BG1CNT_VAL = 0x105, BG2CNT_VAL = 0x206, BG3CNT_VAL = 0x307
  PACK_STATE_ACTIVE = 0x21 (gPrng+0x174)
  CHARSET_FONT_0 = 0x09dbefe0 (charset 0 font data)
  CHARSET_FONT_1 = 0x09dbefe0+0x3aa50 (charset 1 offset)
  CHARSET_FONT_2 = 0x09dd564e, CHARSET_FONT_3 = 0x09de1976
  CHARSET_FONT_4 = 0x09dede3e, CHARSET_FONT_5 = 0x09dc9f24
```

### 08105bfc init_card_list_sprite_oam_and_bg

```text
Initialize the card-list frame and BG tilemaps. Index the 32-byte frame table at 0x09E60600 from the selected frame and call load_bg_bundle_to_screen_blocks_4bpp and load_bg_bundle_to_screen_blocks_8bpp with the two bundle pointers. Program BG2 scroll from the frame offsets, clear the BG tilemap regions at 0x0600F000 and 0x0600E000, and write the card-list and text rows. Called by setup_card_list_scene_bg_regs.
```

## 消费者证据及 backlog 结论

| 证据 | 消费 PC 与可复核行为 | 置信度 |
|---|---|---|
|SIO 工作区与包 staging|080ed49e–080ed4ce 复制 14 B、改头并提交。080ed4dc–080ed4f0 写每槽 14 B 的历史。080ed4fa–080ed50a 对序号做 &0xF。080ed552–080ed61e 读取待重发计数或消费 TX ring。|high|
|SIO 接收分类和工作区|080eda64–080eda7e 查 signed 选择表并把 14 B 记录读到 session+0x470。080edaa8 与 080edb00 对应返回值。080edaac/080edab0 提供低级状态字节地址。080edca4–080edcc0 缓存收到的两个 payload 半字。|high|
|SIO 双向队列|080ed62c–080ed664 向 RX ring 写一包。080ed692–080ed6ee 从同一区域检查末记录。080ed738、080ed7a4、080ed80c 消费该区域并更新 head。080ed892–080ed8aa 和 080ed93e–080ed9ee 用类型 9/A/B 写 TX ring，080ed8ec–080ed912 更新 tail 和 pending 后恢复 IME。|high|
|Timer 2 与 IRQ|080edd68–080edd7c 取可选回调并重载计时器。080edde2 写 gIntrTable+0x18，080eddec 置 IE 0x20，080ede34 清相同位，080ede42 清相同表槽。硬件位见 constants/gba_intr.inc，分派槽见 asm/00_system_str_vija.s:65。|high|
|4bpp BG bundle|080edf20、080edf24、080edf2e、080edf3c 写 32 B 单位的 BG 字符和 BG 调色板。080edfba 和 080edfe2 将地图项写至左右 BG 屏幕块。080edf70 设置 r9 指向字符计数头，080edff2–080edff4 从 r9 取返回值，080ee042 保留低半字。080e63c0、080ebc12 及 080ec332 对照三个不同 UI 消费者，函数是共享 BG 通路。|high|
|8bpp BG bundle|080ee194、080ee1a0–080ee1ce 写每字符 64 B 及非零像素重定位。080ee1e4–080ee1f6 写 BG 调色板，080ee20e–080ee236 保留 tile/flip bits 并写地图，080ee248 取字符计数。080e6288 消费者从 r1 转交资源至 r3，依据奇偶设置三个低半字参数。|high|
|屏幕块可选的两个 bundle loader|080ee05e 与 080ee272 读取第 5 参数，080ee08a/080ee2a2 将低 8 bit 转 0x4000 字符页偏移，080ee0cc/080ee324 使用高 8 bit 乘 0x800 形成第一屏幕块。08105c30/08105c52 传入低位 3、高位 31/30 的布局值。|high|
|BG 直接上传|080ee43c–080ee44a 的地址是 05000000。080ee45a–080ee48e 取四个低 nibble，080ee4b2–080ee4c6 逐字节合成原半字。同一 BG 字符基址 06004000，并由 0802d112 与 0802d200 的 UI 消费路径对照。|high|
|GL 与字体|080ee534–080ee550 消费 GL 工作区、CpuSet 和 BG0CNT。080ee5c0–080ee5d6 从已有表取字形地址，080ee5e6/080ee610 取静态两字符串。三次绘制调用分别为 080ee5ec、080ee618、080ee632。|high|

F20 backlog 两项具备闭合证据。080ee010 订正为 load_bg_tiles_palette_and_tilemap_4bpp，080ee15c 订正为 load_bg_tiles_palette_and_tilemap_8bpp。080ee010 旧 plate 的 map count 也一并订正为字符计数，两条流程均读取 palette 之后的 character subheader 返回值。复核和 ROM 验证通过后更新 backlog 记录并保留旧名和证据来源。

## 验收与求助

原生操作按槽表和地址序应用。复核 101 槽值、全部 Thumb PC 相对取址、15 个现有函数 ID 与调用边、既有目标及源边。全文 plate/EOL 严格 ASCII。R7 两处 anchor 经当前原 ROM 重新拼接验证；落地后重导、注入 mode、拆分、构建并验证 33,554,432 B 逐字节。未决语义无。
