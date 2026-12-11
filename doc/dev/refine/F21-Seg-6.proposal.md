# Refine Proposal: F21-Seg-6 [080f93c0..080fa3a8)

## 一、段测绘

HEAD bfdf197b，按 doc/dev/refine/21_font_title_scene.md §五。asm/21_font_title_scene.s 的 080f93c0 首指令至 080fa3a4 最后一个字槽完整重拼为 4072 B，等于 roms/2343.gba 的对应范围。1662 个指令行、124 个四字节数据槽、26 组双字节对齐及一个 22 B 的 ROM_INCBIN 共同覆盖该区间。34 个既有函数按入口保持对象 ID 和原函数体。原生 405 条入口直接 BL、124 槽的 134 条 READ 均与逐指令重算的实际地址相同。

|入口|原生基线名|落地名|直接 BL|
|---|---|---|---:|
|080f93c0|count_card_in_slot_deck_zone_a|count_card_in_slot_deck_zone_a|0|
|080f943c|count_card_in_slot_deck_zone_b|count_card_in_slot_deck_zone_b|0|
|080f94b8|insert_card_to_slot_deck|insert_card_into_slot_zones_ac|0|
|080f9564|insert_card_to_slot_deck_with_checksum|insert_card_into_slot_zones_bc_with_checksum|0|
|080f9604|remove_card_from_slot_zones_ac|remove_card_from_slot_zones_ac|0|
|080f9768|remove_card_from_slot_zones_bc|remove_card_from_slot_zones_bc|0|
|080f98cc|count_unlocked_duelists|count_unlocked_duelists|0|
|080f98f8|count_entries_with_flag_set|count_records_with_status_one|3|
|080f992c|compute_promille_ratio|compute_promille_ratio|0|
|080f9944|compute_player_rank_from_records|compute_player_rank_from_records|1|
|080f9a60|test_card_flag_bit|test_pack_unlock_flag|2|
|080f9a90|set_card_flag_bit|set_pack_unlock_flag|1|
|080f9ab4|sync_state_and_init_sprite|request_sound_on_state_change|296|
|080f9adc|set_channel_if_changed|set_channel_if_changed|21|
|080f9af8|forward_channel_id_to_sound|forward_channel_id_to_sound|0|
|080f9b04|forward_channel_id_alt|forward_channel_id_alt|0|
|080f9b24|invalidate_active_channel_id|invalidate_active_channel_id|2|
|080f9b40|request_sound_engine_code10|request_sound_engine_code10|8|
|080f9b4c|forward_sound_engine_request|forward_sound_engine_request|0|
|080f9b58|reset_sound_channel_to_slot17|reset_sound_channel_to_slot17|0|
|080f9b70|compare_bytes_exact|compare_bytes_exact|1|
|080f9b98|verify_puzzle_ewram_integrity|verify_save_image_integrity|5|
|080f9bc4|copy_puzzle_seed_to_wram|write_save_signature|1|
|080f9be4|write_puzzle_charset_flag|set_save_language_index|12|
|080f9c08|compute_puzzle_checksum|compute_save_checksum|2|
|080f9c40|verify_puzzle_checksum|verify_save_checksum|2|
|080f9c68|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|12|
|080f9c88|init_puzzle_wram_then_copy|write_save_image_to_sram|21|
|080f9ca8|render_card_detail_panel_to_vram|render_card_detail_panel_to_vram|12|
|080f9e20|render_pack_title_text_to_vram|render_card_browser_language_prompt|2|
|080f9ed4|init_pack_obj_vram_tile_seq|init_card_browser_bg_tilemap|1|
|080fa05c|init_pack_display_ctx_and_state|init_card_browser_context|0|
|080fa07c|tick_pack_display_init_state|tick_card_browser_display_init|0|
|080fa138|dispatch_pack_anim_state|tick_card_browser_input_and_info|0|

### 入口与原数据审计

对 32 MiB ROM 按每个字节位置滑动四字节窗口，核对段内所有 raw 地址和各地址 OR1 后的值。实际物理命中共 9 个，包含下文 R7 的 3 个真实 Thumb 回调。087c3da2->080f9d96 位于 card-image-tiles.s。09821bcf 和 09830051 同为 080fa000，源位于 card-stats.s 的记录内部。09f1c01b->080fa179、09f8dd0a->080fa29e、09faf5aa->080fa281 的源位于 doc/dev/fs-tail-analysis.md:19 所列尾部 C 区。六项都指向函数内部，在现有资产、记录和尾部数据中形成偶合，其源与目标均无相应原生分派边或调用入口。

按源文件模式逐条复核 421830 条 Thumb 指令和 375 条 ARM 指令的直接分支、BL、相对寻址和 PC 读取。F00 从 asm/rom.s:133 的 ARM 状态起步，按切换指示处理 Thumb，08000240 作为已识别的数据单元排除。所有填充和本段裸块均为零个已识别流入口。26 个 2 B 零填充的首址为 080f941a、080f943a、080f9496、080f94b6、080f9506、080f954a、080f95ee、080f9692、080f97f6、080f98f2、080f992a、080f9942、080f99ce、080f9a5e、080f9a82、080f9b02、080f9b36、080f9b56、080f9bc2、080f9bda、080f9c7e、080f9c9e、080fa0aa、080fa17e、080fa1ae、080fa252。52 个字节逐址检查，均为未定义、零入边、零符号，保留各 .zero。

## 二、R4、R7 与 §5.1

|对象|whole-ROM raw / Thumb OR1|判定|消费证据|
|---|---|---|---|
|080f9b0e..080f9b24，22 B|0 / 0|§5.1|080f9b0c 已 BX 返回，后继 080f9b24 独立入口。整个块零真实入引用。|
|09e4f568..09e4f570，8 B|2 / 0|R7|080f9bb4、080f9bdc 指向首字节。080f9b9e 用 8 字节比较，080f9bc8 从 7 递减至 0 共拷贝 8 字节。|
|09e4f570..09e4f588，24 B|1 / 0|R7|080f9ecc 传给 080f9ea2 的文字呈现例程。后继 09e4f588 有独立指针 080fa7cc。|
|09e5f9f0..09e5fa04，20 B|1 / 0|R7|080fa4a0 是唯一指向表首的槽。080fa43a..080fa454 以页号×4 取项，遇零结束，于 invoke_r0 走间接调用。|
|095b7cc8..095b7cca，2 B|3 / 0|复用已结构化区域|080fa25c、080fa2a0、080fa31c 读取 data/card-image-index.s 最后一行的第一个半字 0x0831，值 2097。第二个半字 0x0820 已有不同的 card_catalog_last_id_u16。|

### §5.1 唯一登记

原样保留 080f9b0e 开始的 ROM_INCBIN 0xf9b0e, 0x16。原字节为 00 00 02 49 03 4a 10 1c 08 80 70 47 00 00 10 af 00 02 ff ff 00 00。逐字节快照 n.raw 的 22 行均无指令、数据定义、owner、symbol、incoming/outgoing。按 Thumb 观察 080f9b10..080f9b1a 可形成一段顺序叶片，080f9b10 的 4902 和 080f9b12 的 4a03 取 080f9b1c 的 0200af10 和 080f9b20 的 0000ffff，随后复制寄存器、作半字写、BX LR。这个候选解读只在同一块内部成立。可达指令、入口指针、落入路径和外部池读取均为零。按规则三登记此整块，R4 为 0。复查触发条件是出现可达入口、表边或被外部代码读取的池槽。

### asm/rom.s，旧 0x1E4F568 长 0x11BC

```asm
save_image_signature:
    .ascii "YWCT2006"
card_browser_select_prompt:
    .asciz "[PUSH SELECT BUTTON]"
    .zero 3
    .incbin "roms/2343.gba", 0x1E4F588, 0x119C
```

8 B 签名、20 B 可见 ASCII、1 B NUL 和 3 B 对齐合计 32 B。既有 09e4f568..09e4f587 Ghidra /string 共 32 B。其边界、unit、080f9b9a PARAM、080f9bca 到 09e4f568 的主 READ 及 080f9bca→09e4f569 的 operand 1 非主 ANALYSIS READ 全部保留。只在 09e4f568 建同址 USER 主标签 save_image_signature，并在 09e4f570 建 interior USER 主标签 card_browser_select_prompt。data 单元保留连贯身份，既有动态名由主标签自然替代。三个新 DATA 边详见槽表。GNU 两名来自该实体段。

### asm/rom.s，旧 0x1E5F9F0 长 0x68

```asm
card_browser_page_handlers:
    .word init_card_browser_context+1
    .word tick_card_browser_display_init+1
    .word tick_card_browser_input_and_info+1
    .word tick_pack_state_fadein_done+1
    .word 0
    .incbin "roms/2343.gba", 0x1E5FA04, 0x54
```

09e5f9f0..09e5fa03 在 extra-before.json 全为未定义，独立定义五个 /dword，在 09e5f9f0 赋 USER 主标签 card_browser_page_handlers。前四个单元分别建立 operand 0、primary、USER_DEFINED DATA 到原始奇地址，尾零只有数值。五处原生 EOL 均置空，表项含义由下表和 GNU 名给出。维持 09e5fa04 已有 /dword 及来自 080fa550 的 ANALYSIS DATA。另计唯一段外读表槽 080fa4a0，仅新增 080fa4a0→09e5f9f0 的 operand 0、primary、USER_DEFINED DATA，GNU 写 .word card_browser_page_handlers。保持 /dword、DEFAULT 动态主名 DWORD_080fa4a0 及 ID 4611686018562630816、来自 080fa43a 的 operand 1 主 DEFAULT READ 和其余原有属性（asm/21_font_title_scene.s:13749,13800–13801）。该槽不纳入段内 124 槽，四个回调奇址均不建 USER 标签。相邻段另有 080fb152 到 080f9be4 的 BL 同步为 set_save_language_index（同文件第 15520 行），已计入 360 处。第四项从现有 ELF tick_pack_state_fadein_done 解析到 080fa418。表达式 +1 在 GNU 中直接产生原始低位，对现有函数入口与签名不作补建。

|表槽|原始 u32|已证偶入口|GNU 表达式|原生动作|
|---|---|---|---|---|
|09e5f9f0|080fa05d|080fa05c|init_card_browser_context+1|DATA 到 080fa05d|
|09e5f9f4|080fa07d|080fa07c|tick_card_browser_display_init+1|DATA 到 080fa07d|
|09e5f9f8|080fa139|080fa138|tick_card_browser_input_and_info+1|DATA 到 080fa139|
|09e5f9fc|080fa419|080fa418|tick_pack_state_fadein_done+1|DATA 到 080fa419|
|09e5fa00|00000000|-|0|零哨兵|

### 已形成独立资产的其他 ROM 目标

08000f40、09db9c10 对应现有 game_str_pointer_table 和 game_str_ja，由 080f9e5e..080f9e70 计算行首偏移。09e5f854 为已知 font_jp_base_table。08510460 已有 shared_ui_palette_256，与 asm/rom.s 的 pack_banner_obj_palette+0x20 同址。按 080fa0d8..080fa0e0 复制 0x100 B，落在现有 [08510440,08510640) 调色板内。098169b8、095b5c00、08fbc080、09326280 均为现行 card-stats、card-image-index、card-medium-frame、card-mini-frame 的实体或首地址。数据生成资产沿用当前格式。

## 三、R1-R3 字槽

124 个槽都是已有四字节数据。给每个槽定义唯一 USER 主标签和下表的 ASCII EOL。REF_ADD 52 项只在槽上新增 operand 0 主 USER_DEFINED DATA 到目标。REF_REUSE 21 项沿用既有 DATA。EQ_NEW 14 项共 8 个新增数值常量，EQ_REUSE 37 项共 12 个原生同名同值常量，均在 operand 0 按实际 u32 绑定。保留每个槽的类型和全部入边。若 GNU 导出保留数字，回填限本表逐址匹配原值与已审表达式。同步直接 LDR 的操作数槽名。

|槽地址|原生旧主名|u32|动作|目标|GNU 表达式|新槽名|LDR PC|ASCII EOL|
|---|---|---|---|---|---|---|---|---|
|080f941c|DAT_080f941c|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_941c|080f93d4|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f9420|DAT_080f9420|0x00001268|EQ_REUSE|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_9420|080f93e2|Offset of the saved slot zone A count byte.|
|080f9424|DAT_080f9424|0x0000126c|EQ_NEW|-|PUZZLE_DECK_ZONE_A_CARD_IDS_OFFSET|lit_puzzle_deck_zone_a_card_ids_offset_9424|080f93ec|Offset of the saved slot zone A u16 card ID list.|
|080f9498|DWORD_080f9498|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9498|080f9450|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f949c|DWORD_080f949c|0x00001269|EQ_REUSE|-|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|lit_puzzle_deck_zone_b_count_offset_949c|080f945e|Offset of the saved slot zone B count byte.|
|080f94a0|DWORD_080f94a0|0x0000130c|EQ_REUSE|-|PUZZLE_DECK_ZONE_B_CARD_IDS_OFFSET|lit_puzzle_deck_zone_b_card_ids_offset_94a0|080f9468|Offset of the saved slot zone B u16 card ID list.|
|080f9508|DWORD_080f9508|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9508|080f94d0|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f950c|DWORD_080f950c|0x00001268|EQ_REUSE|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_950c|080f94de|Offset of the saved slot zone A count byte.|
|080f9510|DWORD_080f9510|0x0000132a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_CARD_IDS_OFFSET|lit_puzzle_deck_zone_c_card_ids_offset_9510|080f94f4|Offset of the saved slot zone C u16 card ID list.|
|080f954c|DWORD_080f954c|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_954c|080f9514|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f9550|DWORD_080f9550|0x00001268|EQ_REUSE|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_9550|080f9522|Offset of the saved slot zone A count byte.|
|080f9554|DWORD_080f9554|0x0000126a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_9554|080f9528|Offset of the saved slot zone C count byte.|
|080f9558|DWORD_080f9558|0x0000126c|EQ_NEW|-|PUZZLE_DECK_ZONE_A_CARD_IDS_OFFSET|lit_puzzle_deck_zone_a_card_ids_offset_9558|080f9538|Offset of the saved slot zone A u16 card ID list.|
|080f95b0|DWORD_080f95b0|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_95b0|080f957c|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f95b4|DWORD_080f95b4|0x00001268|EQ_REUSE|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_95b4|080f958a|Offset of the saved slot zone A count byte.|
|080f95b8|DWORD_080f95b8|0x0000132a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_CARD_IDS_OFFSET|lit_puzzle_deck_zone_c_card_ids_offset_95b8|080f95a0|Offset of the saved slot zone C u16 card ID list.|
|080f95f0|DWORD_080f95f0|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_95f0|080f95bc|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f95f4|DWORD_080f95f4|0x00001269|EQ_REUSE|-|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|lit_puzzle_deck_zone_b_count_offset_95f4|080f95ca|Offset of the saved slot zone B count byte.|
|080f95f8|DWORD_080f95f8|0x0000130c|EQ_REUSE|-|PUZZLE_DECK_ZONE_B_CARD_IDS_OFFSET|lit_puzzle_deck_zone_b_card_ids_offset_95f8|080f95d8|Offset of the saved slot zone B u16 card ID list.|
|080f9694|DWORD_080f9694|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9694|080f961e|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f9698|DWORD_080f9698|0x00001268|EQ_REUSE|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_9698|080f962c,080f964e|Offset of the saved slot zone A count byte.|
|080f969c|DWORD_080f969c|0x0000126c|EQ_NEW|-|PUZZLE_DECK_ZONE_A_CARD_IDS_OFFSET|lit_puzzle_deck_zone_a_card_ids_offset_969c|080f9640|Offset of the saved slot zone A u16 card ID list.|
|080f96a0|DWORD_080f96a0|0xffffed94|EQ_NEW|-|PUZZLE_DECK_ZONE_A_CARD_IDS_NEG_OFFSET|lit_puzzle_deck_zone_a_card_ids_neg_offset_96a0|080f9660|Subtract the zone A list offset to recover EWRAM_BASE for the count check during compaction.|
|080f9730|DWORD_080f9730|0x00001268|EQ_REUSE|-|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|lit_puzzle_deck_zone_a_count_offset_9730|080f96b0|Offset of the saved slot zone A count byte.|
|080f9734|DWORD_080f9734|0x0000126a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_9734|080f96c8,080f96e8|Offset of the saved slot zone C count byte.|
|080f9738|DWORD_080f9738|0x0000132a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_CARD_IDS_OFFSET|lit_puzzle_deck_zone_c_card_ids_offset_9738|080f96da|Offset of the saved slot zone C u16 card ID list.|
|080f973c|DWORD_080f973c|0xffffecd6|EQ_NEW|-|PUZZLE_DECK_ZONE_C_CARD_IDS_NEG_OFFSET|lit_puzzle_deck_zone_c_card_ids_neg_offset_973c|080f96fa|Subtract the zone C list offset to recover EWRAM_BASE for the count check during compaction.|
|080f9764|DWORD_080f9764|0x0000126a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_9764|080f974a|Offset of the saved slot zone C count byte.|
|080f97f8|DWORD_080f97f8|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_97f8|080f9782|Add the separately encoded saved-deck field offset and slot index times 280 to EWRAM_BASE.|
|080f97fc|DWORD_080f97fc|0x00001269|EQ_REUSE|-|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|lit_puzzle_deck_zone_b_count_offset_97fc|080f9790,080f97b2|Offset of the saved slot zone B count byte.|
|080f9800|DWORD_080f9800|0x0000130c|EQ_REUSE|-|PUZZLE_DECK_ZONE_B_CARD_IDS_OFFSET|lit_puzzle_deck_zone_b_card_ids_offset_9800|080f97a4|Offset of the saved slot zone B u16 card ID list.|
|080f9804|DWORD_080f9804|0xffffecf4|EQ_NEW|-|PUZZLE_DECK_ZONE_B_CARD_IDS_NEG_OFFSET|lit_puzzle_deck_zone_b_card_ids_neg_offset_9804|080f97c4|Subtract the zone B list offset to recover EWRAM_BASE for the count check during compaction.|
|080f9894|DWORD_080f9894|0x00001269|EQ_REUSE|-|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|lit_puzzle_deck_zone_b_count_offset_9894|080f9814|Offset of the saved slot zone B count byte.|
|080f9898|DWORD_080f9898|0x0000126a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_9898|080f982c,080f984c|Offset of the saved slot zone C count byte.|
|080f989c|DWORD_080f989c|0x0000132a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_CARD_IDS_OFFSET|lit_puzzle_deck_zone_c_card_ids_offset_989c|080f983e|Offset of the saved slot zone C u16 card ID list.|
|080f98a0|DWORD_080f98a0|0xffffecd6|EQ_NEW|-|PUZZLE_DECK_ZONE_C_CARD_IDS_NEG_OFFSET|lit_puzzle_deck_zone_c_card_ids_neg_offset_98a0|080f985e|Subtract the zone C list offset to recover EWRAM_BASE for the count check during compaction.|
|080f98c8|DWORD_080f98c8|0x0000126a|EQ_REUSE|-|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|lit_puzzle_deck_zone_c_count_offset_98c8|080f98ae|Offset of the saved slot zone C count byte.|
|080f98f4|DWORD_080f98f4|0x02006e5c|REF_REUSE|02006e5c|gUnlockedDuelists|lit_gunlockedduelists_98f4|080f98d2|Read the low 27 duelist unlock bits from this saved word.|
|080f99d0|DWORD_080f99d0|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_99d0|080f9980|Save image base for the u16 progression counter at offset 0x6e34.|
|080f99d4|DWORD_080f99d4|0x00006e34|EQ_REUSE|-|PACK_UNLOCK_COUNTER_EWRAM_OFF|lit_pack_unlock_counter_ewram_off_99d4|080f9982|Offset of the saved u16 progress counter used by the upper rank thresholds.|
|080f9a84|DAT_080f9a84|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9a84|080f9a60|Save image base for the pack unlock bitset.|
|080f9a88|DAT_080f9a88|0x00006e40|EQ_NEW|-|PACK_UNLOCK_FLAGS_EWRAM_OFFSET|lit_pack_unlock_flags_ewram_offset_9a88|080f9a66|Offset of the saved u16 bitset indexed by pack ID.|
|080f9aac|DAT_080f9aac|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9aac|080f9a90|Save image base for the pack unlock bitset.|
|080f9ab0|DAT_080f9ab0|0x00006e40|EQ_NEW|-|PACK_UNLOCK_FLAGS_EWRAM_OFFSET|lit_pack_unlock_flags_ewram_offset_9ab0|080f9a96|Offset of the saved u16 bitset indexed by pack ID.|
|080f9ad8|PTR_gPrng_080f9ad8|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_9ad8|080f9ab8|Compare halfwords at gPrng+0x20c and gPrng+0x218 before forwarding the sound request.|
|080f9af4|DAT_080f9af4|0x0200af10|REF_ADD|0200af10|gActiveSoundChannelId|lit_gactivesoundchannelid_9af4|080f9ae0|Cached u16 sound channel ID.|
|080f9b38|DAT_080f9b38|0x0200af10|REF_ADD|0200af10|gActiveSoundChannelId|lit_gactivesoundchannelid_9b38|080f9b26|Cached u16 sound channel ID.|
|080f9b3c|DAT_080f9b3c|0x0000ffff|EQ_REUSE|-|SOUND_CHANNEL_INVALID_ID|lit_sound_channel_invalid_id_9b3c|080f9b28|Mark the cached sound channel ID as invalid.|
|080f9b6c|DWORD_080f9b6c|0x0200af10|REF_ADD|0200af10|gActiveSoundChannelId|lit_gactivesoundchannelid_9b6c|080f9b62|Cached u16 sound channel ID.|
|080f9bb4|DAT_080f9bb4|0x09e4f568|REF_ADD|09e4f568|save_image_signature|lit_save_image_signature_9bb4|080f9b9a|Eight-byte save signature at the start of the existing combined string unit.|
|080f9bb8|DAT_080f9bb8|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9bb8|080f9b9c|Compare the first eight bytes of the saved image against its ROM signature.|
|080f9bdc|DAT_080f9bdc|0x09e4f568|REF_ADD|09e4f568|save_image_signature|lit_save_image_signature_9bdc|080f9bc4|Eight-byte save signature at the start of the existing combined string unit.|
|080f9be0|DAT_080f9be0|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9be0|080f9bc6|Destination for the eight-byte save signature.|
|080f9c00|DAT_080f9c00|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9c00|080f9be8|Save image base for the selected language setting.|
|080f9c04|DAT_080f9c04|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_9c04|080f9bea|Offset of the settings byte whose low three bits select the language.|
|080f9c30|DAT_080f9c30|0x00005847|EQ_NEW|-|SAVE_CHECKSUM_INITIAL_VALUE|lit_save_checksum_initial_value_9c30|080f9c0a|Initial u16 accumulator for the saved-image checksum.|
|080f9c34|DAT_080f9c34|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9c34|080f9c0c|First byte included in the saved-image checksum.|
|080f9c38|DAT_080f9c38|0x00006ecc|EQ_NEW|-|SAVE_CHECKSUM_EWRAM_OFFSET|lit_save_checksum_ewram_offset_9c38|080f9c0e|Byte offset of the checksum halfword, also the exclusive end of the covered save bytes.|
|080f9c3c|DAT_080f9c3c|0xffff0000|EQ_NEW|-|SAVE_CHECKSUM_INVERT_HIGH_HALF|lit_save_checksum_invert_high_half_9c3c|080f9c20|Invert the shifted 16-bit sum before shifting it back down.|
|080f9c60|DAT_080f9c60|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9c60|080f9c4a|Save image base for the stored checksum comparison.|
|080f9c64|DAT_080f9c64|0x00006ecc|EQ_NEW|-|SAVE_CHECKSUM_EWRAM_OFFSET|lit_save_checksum_ewram_offset_9c64|080f9c4c|Byte offset of the checksum halfword, also the exclusive end of the covered save bytes.|
|080f9c80|DAT_080f9c80|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9c80|080f9c72|Save image base for writing the stored checksum.|
|080f9c84|DAT_080f9c84|0x00006ecc|EQ_NEW|-|SAVE_CHECKSUM_EWRAM_OFFSET|lit_save_checksum_ewram_offset_9c84|080f9c74|Byte offset of the checksum halfword, also the exclusive end of the covered save bytes.|
|080f9ca0|DAT_080f9ca0|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9ca0|080f9c8e|Source of the save image transferred to address 0x0e000000.|
|080f9ca4|DAT_080f9ca4|0x00006ed0|EQ_REUSE|-|PUZZLE_LOW_EWRAM_STATE_SIZE|lit_puzzle_low_ewram_state_size_9ca4|080f9c94|Byte length of the complete save image transferred to save memory.|
|080f9dec|DAT_080f9dec|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_9dec|080f9cc0|Font rendering context used for the card browser text.|
|080f9df0|PTR_font_jp_base_table_080f9df0|0x09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lit_font_jp_base_table_9df0|080f9cd2|Font base table indexed by the two low style bits of the rendering context.|
|080f9df4|DAT_080f9df4|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9df4|080f9cf6|Save image base for the current card-name language setting.|
|080f9df8|DAT_080f9df8|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_9df8|080f9cf8|Offset of the settings byte whose low three bits select the language.|
|080f9dfc|PTR_card_stats_table_080f9dfc|0x098169b8|REF_REUSE|098169b8|card_stats_table|lit_card_stats_table_9dfc|080f9d5c|Use the first u16 of the selected 22-byte card-stat row as the second displayed number.|
|080f9e00|DAT_080f9e00|0x06004200|REF_ADD|06004200|CARD_BROWSER_DETAIL_BG_TILES|lit_card_browser_detail_bg_tiles_9e00|080f9d70|Destination of the card browser detail text in BG character VRAM.|
|080f9e04|DAT_080f9e04|0x06008400|REF_ADD|06008400|CARD_BROWSER_FIRST_MEDIUM_BG_TILES|lit_card_browser_first_medium_bg_tiles_9e04|080f9d78|Destination of the first 0x600-byte medium card frame in BG character VRAM.|
|080f9e08|PTR_card_image_index_080f9e08|0x095b5c00|REF_REUSE|095b5c00|card_image_index|lit_card_image_index_9e08|080f9d7a|Two u16 frame indexes per catalog entry. Each index selects a medium and a mini tile block.|
|080f9e0c|PTR_card_medium_frame_tile_data_080f9e0c|0x08fbc080|REF_REUSE|08fbc080|card_medium_frame_tile_data|lit_card_medium_frame_tile_data_9e0c|080f9d8c|Each selected medium frame occupies 0x600 bytes.|
|080f9e10|DAT_080f9e10|0x06008a00|REF_ADD|06008a00|CARD_BROWSER_FIRST_MINI_BG_TILES|lit_card_browser_first_mini_bg_tiles_9e10|080f9d9c|Destination of the first 0x480-byte mini card frame in BG character VRAM.|
|080f9e14|PTR_card_mini_frame_tile_data_080f9e14|0x09326280|REF_REUSE|09326280|card_mini_frame_tile_data|lit_card_mini_frame_tile_data_9e14|080f9da6|Each selected mini frame occupies 0x480 bytes.|
|080f9e18|DAT_080f9e18|0x06008e80|REF_ADD|06008e80|CARD_BROWSER_SECOND_MEDIUM_BG_TILES|lit_card_browser_second_medium_bg_tiles_9e18|080f9db4|Destination of the second 0x600-byte medium card frame in BG character VRAM.|
|080f9e1c|DAT_080f9e1c|0x06009480|REF_ADD|06009480|CARD_BROWSER_SECOND_MINI_BG_TILES|lit_card_browser_second_mini_bg_tiles_9e1c|080f9dcc|Destination of the second 0x480-byte mini card frame in BG character VRAM.|
|080f9eb4|DWORD_080f9eb4|0x02006ed0|REF_ADD|02006ed0|gFontJpCtx|lit_gfontjpctx_9eb4|080f9e2a|Font rendering context used for the card browser text.|
|080f9eb8|DWORD_080f9eb8|0x09e5f854|REF_REUSE|09e5f854|font_jp_base_table|lit_font_jp_base_table_9eb8|080f9e3a|Font base table indexed by the two low style bits of the rendering context.|
|080f9ebc|DWORD_080f9ebc|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_9ebc|080f9e48|Save image base for the language label selector.|
|080f9ec0|DWORD_080f9ec0|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_9ec0|080f9e4a|Offset of the settings byte whose low three bits select the language.|
|080f9ec4|DWORD_080f9ec4|0x08000f40|REF_REUSE|08000f40|game_str_pointer_table|lit_game_str_pointer_table_9ec4|080f9e5e|Use a 24-byte row with the Japanese offset in its first word.|
|080f9ec8|DWORD_080f9ec8|0x09db9c10|REF_REUSE|09db9c10|game_str_ja|lit_game_str_ja_9ec8|080f9e6e|Add the offset from the first word of the selected localized text row.|
|080f9ecc|DWORD_080f9ecc|0x09e4f570|REF_ADD|09e4f570|card_browser_select_prompt|lit_card_browser_select_prompt_9ecc|080f9e9a|ASCII SELECT button prompt stored immediately after the save signature.|
|080f9ed0|DWORD_080f9ed0|0x06005a00|REF_ADD|06005a00|CARD_BROWSER_TITLE_BG_TILES|lit_card_browser_title_bg_tiles_9ed0|080f9ea6|Destination of the language label and SELECT prompt in BG character VRAM.|
|080fa04c|DWORD_080fa04c|0x06000080|REF_ADD|06000080|CARD_BROWSER_BG_MAP_ROW_2|lit_card_browser_bg_map_row_2_a04c|080f9efa|Start the 192-entry text block at tilemap row 2.|
|080fa050|DWORD_080fa050|0x06000008|REF_ADD|06000008|CARD_BROWSER_BG_MAP_COLUMN_4|lit_card_browser_bg_map_column_4_a050|080f9f50,080f9f82|Tilemap column 4 anchor before applying the computed row displacement.|
|080fa054|DWORD_080fa054|0x0600000e|REF_ADD|0600000e|CARD_BROWSER_BG_MAP_COLUMN_7|lit_card_browser_bg_map_column_7_a054|080f9fb8|Tilemap column 7 anchor before applying the computed row displacement.|
|080fa058|DWORD_080fa058|0x06000016|REF_ADD|06000016|CARD_BROWSER_BG_MAP_COLUMN_11|lit_card_browser_bg_map_column_11_a058|080f9fee,080fa020|Tilemap column 11 anchor before applying the computed row displacement.|
|080fa078|DWORD_080fa078|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a078|080fa064|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa0ac|DWORD_080fa0ac|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a0ac|080fa07e|Shared IWRAM base for the card browser setup step and display halfword at offset 0x174.|
|080fa0b0|DWORD_080fa0b0|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a0b0|080fa080|Halfword offset of the nested page step in the shared gPrng state.|
|080fa120|DWORD_080fa120|0x0400000a|REF_REUSE|0400000a|BG1CNT|lit_bg1cnt_a120|080fa0ca|Configure BG1 with control value 0x0184.|
|080fa124|DWORD_080fa124|0x05000020|REF_ADD|05000020|BG_PALRAM_SLOT_1|lit_bg_palram_slot_1_a124|080fa0d8|Destination of the 0x100-byte BG palette copy starting in bank 1.|
|080fa128|DWORD_080fa128|0x08510460|REF_ADD|08510460|shared_ui_palette_256|lit_shared_ui_palette_256_a128|080fa0da|Source of the 0x100 bytes transferred from the shared palette.|
|080fa12c|DWORD_080fa12c|0x02029ec0|REF_REUSE|02029ec0|gDemoState|lit_gdemostate_a12c|080fa0ec|Shared scene workspace provided to the display helper.|
|080fa130|DWORD_080fa130|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a130|080fa0f6|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa134|DWORD_080fa134|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a134|080fa110|Clear bits 13:6 of the page step halfword at gPrng+0x206.|
|080fa154|DWORD_080fa154|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a154|080fa13a|Shared IWRAM base for the nested step at +0x206 and parent page at +0x204.|
|080fa158|DWORD_080fa158|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a158|080fa13c|Halfword offset of the nested page step in the shared gPrng state.|
|080fa180|DWORD_080fa180|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a180|080fa16e|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa184|DWORD_080fa184|0x03005850|REF_REUSE|03005850|pack_ui_state|lit_pack_ui_state_a184|080fa172|Existing UI workspace passed to the card information page as r2.|
|080fa188|DWORD_080fa188|0x02029ec0|REF_REUSE|02029ec0|gDemoState|lit_gdemostate_a188|080fa174|Shared scene workspace provided to the display helper.|
|080fa1b0|DWORD_080fa1b0|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a1b0|080fa1a4|Clear bits 13:6 of the page step halfword at gPrng+0x206.|
|080fa1d8|DWORD_080fa1d8|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a1d8|080fa1b4|Clear bits 13:6 of the page step halfword at gPrng+0x206.|
|080fa1dc|DWORD_080fa1dc|0xffc03fff|EQ_REUSE|-|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_a1dc|080fa1ce|Clear bits 21:14 of the parent state word at gPrng+0x204 before inserting the decremented page index.|
|080fa254|DWORD_080fa254|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a254|080fa1e0,080fa204,080fa22c|Read the input halfword at gPrng+0x148 for up, down and left.|
|080fa258|DWORD_080fa258|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a258|080fa1f2,080fa216,080fa23e|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa25c|DWORD_080fa25c|0x095b7cc8|REF_ADD|095b7cc8|card_browser_last_index_u16|lit_card_browser_last_index_u16_a25c|080fa218|Final image-index row, first u16. The card browser uses its value 2097 as the upper bound.|
|080fa298|DWORD_080fa298|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a298|080fa268|Read the input halfword at gPrng+0x148 for right.|
|080fa29c|DWORD_080fa29c|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a29c|080fa27a|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa2a0|DWORD_080fa2a0|0x095b7cc8|REF_ADD|095b7cc8|card_browser_last_index_u16|lit_card_browser_last_index_u16_a2a0|080fa27e|Final image-index row, first u16. The card browser uses its value 2097 as the upper bound.|
|080fa2d4|DWORD_080fa2d4|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a2d4|080fa2ac|Read the input halfword at gPrng+0x148 for the left shoulder button.|
|080fa2d8|DWORD_080fa2d8|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a2d8|080fa2c0|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa314|DWORD_080fa314|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a314|080fa2e4|Read the input halfword at gPrng+0x148 for the right shoulder button.|
|080fa318|DWORD_080fa318|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a318|080fa2f6|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa31c|DWORD_080fa31c|0x095b7cc8|REF_ADD|095b7cc8|card_browser_last_index_u16|lit_card_browser_last_index_u16_a31c|080fa2fa|Final image-index row, first u16. The card browser uses its value 2097 as the upper bound.|
|080fa370|DWORD_080fa370|0x03000040|REF_REUSE|03000040|gPrng|lit_gprng_a370|080fa328|Shared IWRAM base for SELECT, B and A input and page step updates.|
|080fa374|DWORD_080fa374|0x02000000|REF_ADD|02000000|EWRAM_BASE|lit_ewram_base_a374|080fa33a|Save image base for cycling the language index modulo six.|
|080fa378|DWORD_080fa378|0x00006c2c|EQ_REUSE|-|GSETTINGS_OFFSET|lit_gsettings_offset_a378|080fa33c|Offset of the settings byte whose low three bits select the language.|
|080fa37c|DWORD_080fa37c|0x02029eb0|REF_ADD|02029eb0|gVijaState|lit_gvijastate_a37c|080fa35a|Shared scene storage. The card browser keeps the selected u16 index at offset zero.|
|080fa3a0|DWORD_080fa3a0|0x00000206|EQ_REUSE|-|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_a3a0|080fa388|Halfword offset of the nested page step in the shared gPrng state.|
|080fa3a4|DWORD_080fa3a4|0xffffc03f|EQ_REUSE|-|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_a3a4|080fa38c|Clear bits 13:6 of the page step halfword at gPrng+0x206.|

### 原生目标

下表按地址归并 31 个字面量地址目标。旧名为 - 表示无主标签，DAT 和旧字符串名为动态默认名。新建 10 个 BG 地址、095b7cc8 和签名、提示共 13 个 USER 目标标签，另有 R7 的独立表首 USER。既有 USER 保留 ID、主次关系、类型和所有出入边。gVijaState 是复用场景工作区，在浏览器情境下首半字是当前选择。卡组、声道和语言字段沿用当前全局。06004200 和 06009480 的既有段外使用者仍按原表达式投影，完整导出的对应拼写变化只按同一数值且表中明确的新标签过滤。

|目标地址|现主标签|落地主标签|原生入边数|
|---|---|---|---:|
|02000000|EWRAM_BASE|EWRAM_BASE|320|
|02006e5c|gUnlockedDuelists|gUnlockedDuelists|9|
|02006ed0|gFontJpCtx|gFontJpCtx|211|
|0200af10|gActiveSoundChannelId|gActiveSoundChannelId|7|
|02029eb0|gVijaState|gVijaState|61|
|02029ec0|gDemoState|gDemoState|26|
|03000040|gPrng|gPrng|475|
|03005850|pack_ui_state|pack_ui_state|248|
|0400000a|BG1CNT|BG1CNT|113|
|05000020|BG_PALRAM_SLOT_1|BG_PALRAM_SLOT_1|4|
|06000008|-|CARD_BROWSER_BG_MAP_COLUMN_4|0|
|0600000e|-|CARD_BROWSER_BG_MAP_COLUMN_7|0|
|06000016|-|CARD_BROWSER_BG_MAP_COLUMN_11|0|
|06000080|-|CARD_BROWSER_BG_MAP_ROW_2|0|
|06004200|DAT_06004200|CARD_BROWSER_DETAIL_BG_TILES|2|
|06005a00|-|CARD_BROWSER_TITLE_BG_TILES|0|
|06008400|DAT_06008400|CARD_BROWSER_FIRST_MEDIUM_BG_TILES|1|
|06008a00|DAT_06008a00|CARD_BROWSER_FIRST_MINI_BG_TILES|1|
|06008e80|DAT_06008e80|CARD_BROWSER_SECOND_MEDIUM_BG_TILES|1|
|06009480|DAT_06009480|CARD_BROWSER_SECOND_MINI_BG_TILES|2|
|08000f40|game_str_pointer_table|game_str_pointer_table|233|
|08510460|shared_ui_palette_256|shared_ui_palette_256|10|
|08fbc080|card_medium_frame_tile_data|card_medium_frame_tile_data|6|
|09326280|card_mini_frame_tile_data|card_mini_frame_tile_data|13|
|095b5c00|card_image_index|card_image_index|34|
|095b7cc8|-|card_browser_last_index_u16|0|
|098169b8|card_stats_table|card_stats_table|310|
|09db9c10|game_str_ja|game_str_ja|97|
|09e4f568|s_YWCT2006[PUSH_SELECT_BUTTON]_09e4f568|save_image_signature|2|
|09e4f570|-|card_browser_select_prompt|0|
|09e5f854|font_jp_base_table|font_jp_base_table|262|

### 正式常量和绝对地址

下列三栏表列所有新增定义，其中 BG 地址 10 个、生成数据内部精确地址 1 个，数值型 equate 8 个。导出 constants/rom_data.inc 候选时，先精确比对 095b7cc8 对应 card_image_index_end - 4，保留唯一的 constants/card_info.inc 定义。若候选同址同名出现，则在候选中按 label 和 u32 双重匹配去重。save_image_signature、card_browser_select_prompt、card_browser_page_handlers 的唯一正式定义来自 asm/rom.s 具名实体，按候选同值去重。其他候选差异需独立核实。所有新增名均查过现有常量、ELF 与原生 equate。

|新增名称|原值|权威路径|
|---|---|---|
|PUZZLE_DECK_ZONE_A_CARD_IDS_OFFSET|0x0000126c|constants/card_info.inc|
|PUZZLE_DECK_ZONE_A_CARD_IDS_NEG_OFFSET|0xffffed94|constants/card_info.inc|
|PUZZLE_DECK_ZONE_B_CARD_IDS_NEG_OFFSET|0xffffecf4|constants/card_info.inc|
|PUZZLE_DECK_ZONE_C_CARD_IDS_NEG_OFFSET|0xffffecd6|constants/card_info.inc|
|PACK_UNLOCK_FLAGS_EWRAM_OFFSET|0x00006e40|constants/card_info.inc|
|SAVE_CHECKSUM_INITIAL_VALUE|0x00005847|constants/card_info.inc|
|SAVE_CHECKSUM_EWRAM_OFFSET|0x00006ecc|constants/card_info.inc|
|SAVE_CHECKSUM_INVERT_HIGH_HALF|0xffff0000|constants/card_info.inc|
|CARD_BROWSER_DETAIL_BG_TILES|0x06004200|constants/gba_mem.inc|
|CARD_BROWSER_FIRST_MEDIUM_BG_TILES|0x06008400|constants/gba_mem.inc|
|CARD_BROWSER_FIRST_MINI_BG_TILES|0x06008a00|constants/gba_mem.inc|
|CARD_BROWSER_SECOND_MEDIUM_BG_TILES|0x06008e80|constants/gba_mem.inc|
|CARD_BROWSER_SECOND_MINI_BG_TILES|0x06009480|constants/gba_mem.inc|
|CARD_BROWSER_TITLE_BG_TILES|0x06005a00|constants/gba_mem.inc|
|CARD_BROWSER_BG_MAP_ROW_2|0x06000080|constants/gba_mem.inc|
|CARD_BROWSER_BG_MAP_COLUMN_4|0x06000008|constants/gba_mem.inc|
|CARD_BROWSER_BG_MAP_COLUMN_7|0x0600000e|constants/gba_mem.inc|
|CARD_BROWSER_BG_MAP_COLUMN_11|0x06000016|constants/gba_mem.inc|
|card_browser_last_index_u16|0x095b7cc8|constants/card_info.inc|

### 复用 equate

|名称|u32|历史绑定数|
|---|---|---:|
|PUZZLE_DECK_ZONE_A_COUNT_OFFSET|0x00001268|2|
|PUZZLE_DECK_ZONE_B_COUNT_OFFSET|0x00001269|2|
|PUZZLE_DECK_ZONE_B_CARD_IDS_OFFSET|0x0000130c|1|
|PUZZLE_DECK_ZONE_C_CARD_IDS_OFFSET|0x0000132a|1|
|PUZZLE_DECK_ZONE_C_COUNT_OFFSET|0x0000126a|3|
|PACK_UNLOCK_COUNTER_EWRAM_OFF|0x00006e34|16|
|SOUND_CHANNEL_INVALID_ID|0x0000ffff|1|
|GSETTINGS_OFFSET|0x00006c2c|309|
|PUZZLE_LOW_EWRAM_STATE_SIZE|0x00006ed0|2|
|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|0x00000206|5|
|GPRNG_STEP_CTR_MASK|0xffffc03f|61|
|NAME_INPUT_PAGE_STATE_CLEAR|0xffc03fff|9|

同值复用证据见 asm/19_pack_eligibility_anim.s:7872 和 18543 对 GPRNG_STEP_CTR_MASK 在 +0x206 半字的真实使用，以及 asm/18_pack_card_info.s:16496 的 NAME_INPUT_PAGE_STATE_CLEAR 对 +0x204 整字的使用。0xffff0000 在 080f9c22 是补码异或掩码，其他域的同值常量用于精灵位段或链路校验。0x130c/0x132a 选用 Seg-5 的既有卡组偏移。0x6ed0 为完整保存区长度，02006ed0 则是该区域之后字体上下文的独立地址。

## 四、误名订正和依赖

按 18 个入口地址独立核对现有 Function ID，原位更名，同步 doc/dev/naming-proposals.csv 的名称列。段内 080f9a60 的旧原生名 test_card_flag_bit 和 GNU test_card_flag_bit__080f9a60 指向同一入口，新名 test_pack_unlock_flag。段外 080ef4bc 的 test_card_flag_bit(internalID,flagIndex) 有独立实现和直接调用。为规避重名，限定只改 080db356/080db592 的带后缀 GNU 操作数和该段内实体，其他 4 处直调当前无后缀实现。0801e100 与 0810a52c 的原生注释也指向该双参实现。080db1b4/080db4f4 的纯 eval 依赖按指令对应本段单参数 pack 检查。

|入口|原生旧名|新名|直接 BL / 实际奇值|理由|
|---|---|---|---|---|
|080f94b8|insert_card_to_slot_deck|insert_card_into_slot_zones_ac|0 BL / 0 odd DATA|080f94fa and 080f953e append to C or A under the A+C combined limit.|
|080f9564|insert_card_to_slot_deck_with_checksum|insert_card_into_slot_zones_bc_with_checksum|0 BL / 0 odd DATA|080f95a6 and 080f95de append to C or B with distinct capacity checks and refresh the save checksum.|
|080f98f8|count_entries_with_flag_set|count_records_with_status_one|3 BL / 0 odd DATA|080f9910..080f9918 counts only words whose low two bits equal 1.|
|080f9a60|test_card_flag_bit|test_pack_unlock_flag|2 BL / 0 odd DATA|080db356 and 080db592 pass the pack index to the saved bitset reader.|
|080f9a90|set_card_flag_bit|set_pack_unlock_flag|1 BL / 0 odd DATA|080d8a34 supplies the selected pack ID to the matching bitset writer.|
|080f9ab4|sync_state_and_init_sprite|request_sound_on_state_change|296 BL / 0 odd DATA|080f9ac4..080f9ad0 synchronizes the two state halfwords and passes the request ID to 0810d150. The audio allocator reads the result at 0810cae6.|
|080f9b98|verify_puzzle_ewram_integrity|verify_save_image_integrity|5 BL / 0 odd DATA|080f9b9a..080f9bb2 checks the eight-byte YWCT2006 save signature and the checksum.|
|080f9bc4|copy_puzzle_seed_to_wram|write_save_signature|1 BL / 0 odd DATA|080f9bc4..080f9bd8 copies all eight signature bytes to the start of the save image.|
|080f9be4|write_puzzle_charset_flag|set_save_language_index|12 BL / 0 odd DATA|080f9bee..080f9bfc updates the low three settings bits. 080fa346..080fa352 cycles them modulo six.|
|080f9c08|compute_puzzle_checksum|compute_save_checksum|2 BL / 0 odd DATA|080f9c0a..080f9c28 covers 0x6ecc bytes of the complete low EWRAM save image.|
|080f9c40|verify_puzzle_checksum|verify_save_checksum|2 BL / 0 odd DATA|080f9c42..080f9c5a checks the stored checksum at EWRAM+0x6ecc.|
|080f9c68|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|12 BL / 0 odd DATA|080f9c6a..080f9c78 writes the fixed signature before computing and storing the checksum.|
|080f9c88|init_puzzle_wram_then_copy|write_save_image_to_sram|21 BL / 0 odd DATA|080f9c8a..080f9c96 refreshes the image and transfers 0x6ed0 bytes to 0x0e000000 using the verified writer.|
|080f9e20|render_pack_title_text_to_vram|render_card_browser_language_prompt|2 BL / 0 odd DATA|080f9e54..080f9e78 selects the language label and 080f9e9a feeds the SELECT prompt.|
|080f9ed4|init_pack_obj_vram_tile_seq|init_card_browser_bg_tilemap|1 BL / 0 odd DATA|080f9ed6..080fa044 clears the BG map and writes sequential halfword tiles in the text and paired image regions.|
|080fa05c|init_pack_display_ctx_and_state|init_card_browser_context|0 BL / 1 odd ROM|080fa05e..080fa070 resets the language, clears four bytes and selects index 1.|
|080fa07c|tick_pack_display_init_state|tick_card_browser_display_init|0 BL / 1 odd ROM|080fa0c6..080fa116 installs BG1, the language prompt, the selected card panel and tilemap before fading in.|
|080fa138|dispatch_pack_anim_state|tick_card_browser_input_and_info|0 BL / 1 odd ROM|080fa162..080fa396 handles card-page transitions, card index movement, language cycling and the exit key.|

### 360 处 GNU 直接调用

由原 ROM BL 指令重算目的地，逐条比对 native-before、function-context-before 和当前 GNU 操作数。下表每行只更新所列直接调用的操作数。其余 45 条属于保留名的入口。原生直接调用引用的源、目标、类型、主次和 operand 保持不变。

|BL PC|旧 GNU 操作数|新 GNU 操作数|源文件基线行|
|---|---|---|---|
|08018924|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11438|
|08018aa2|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11642|
|08018ac2|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11656|
|08018c26|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11835|
|08018c86|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11883|
|08018ca6|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11898|
|08018cf4|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11937|
|08018d1c|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:11957|
|0801929c|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:12687|
|080192f2|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:12733|
|08019308|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:12745|
|0801ac16|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16282|
|0801ac1e|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16286|
|0801ad38|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16440|
|0801ad46|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16447|
|0801ad76|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16467|
|0801ad86|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16475|
|0801ad8e|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16479|
|0801adb4|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16496|
|0801add6|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16512|
|0801adf4|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16526|
|0801b09e|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16902|
|0801b0c4|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16919|
|0801b10c|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:16956|
|0801b164|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:17000|
|0801b568|sync_state_and_init_sprite|request_sound_on_state_change|asm/00_system_str_vija.s:17554|
|0801e384|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:3231|
|0801f99a|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:6140|
|0801fe64|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:6749|
|080202bc|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:7315|
|08020d5c|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:8721|
|08023824|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:13742|
|08024a50|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:16175|
|08025f4e|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19061|
|08025f92|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19095|
|08025fdc|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19133|
|0802603e|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19185|
|08026186|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19355|
|080261dc|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19400|
|08026232|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19444|
|080262e0|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19533|
|08026612|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19944|
|0802665a|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:19980|
|080268ca|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:20324|
|08026952|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:20392|
|080269fa|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:20479|
|08026a2e|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:20517|
|08028104|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:23665|
|0802813e|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:23703|
|080282b6|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:23914|
|080283e2|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:24087|
|080283f8|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:24104|
|08029c34|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27136|
|08029c78|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27170|
|08029ca2|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27190|
|08029cca|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27210|
|08029cfa|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27234|
|08029d82|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27304|
|08029db2|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27327|
|08029dd6|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27345|
|08029e06|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:27368|
|0802b1ec|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/01_vija_scene_text.s:30079|
|0802c0b4|sync_state_and_init_sprite|request_sound_on_state_change|asm/01_vija_scene_text.s:32101|
|0802d4e8|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:2498|
|0802e296|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4294|
|0802e2e6|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4334|
|0802e35a|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4394|
|0802e362|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4398|
|0802e3ec|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4466|
|0802e4ac|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4565|
|0802e4c6|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4579|
|0802e4d8|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4589|
|0802e756|sync_state_and_init_sprite|request_sound_on_state_change|asm/02_text_lp_fieldspell.s:4920|
|080bcaaa|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:16400|
|080bd1e4|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:17347|
|080bd52a|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:17765|
|080bd770|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:18057|
|080be3e6|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:19673|
|080be798|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:20147|
|080bec48|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:20762|
|080bee84|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:21052|
|080bf462|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:21813|
|080bf46a|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:21817|
|080bf726|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:22178|
|080bfc46|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:22869|
|080bfea0|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:23185|
|080c098a|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:24631|
|080c0b82|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:24887|
|080c0e16|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:25219|
|080c10f6|sync_state_and_init_sprite|request_sound_on_state_change|asm/15_equip_target_summon_zoom.s:25588|
|080c1698|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:297|
|080c16a6|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:304|
|080c19c4|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:704|
|080c1bcc|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:970|
|080c1d62|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:1180|
|080c3292|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:3993|
|080c3ec0|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:5646|
|080c488c|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:6903|
|080c4894|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:6907|
|080c489c|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:6911|
|080c50ea|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:7979|
|080c5784|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:8825|
|080c646c|sync_state_and_init_sprite|request_sound_on_state_change|asm/16_duelfield_zone.s:10597|
|080ccb4c|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:1642|
|080ccb74|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:1662|
|080cd198|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:2476|
|080cd1d2|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:2505|
|080cd1ee|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:2519|
|080cd68c|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:3122|
|080cd72c|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:3206|
|080cd7dc|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:3300|
|080cd80e|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:3326|
|080cd984|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:3521|
|080cde10|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:4113|
|080cdeba|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:4201|
|080cdef4|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:4230|
|080cdf0a|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:4241|
|080ce4e2|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:5020|
|080ce5b4|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:5126|
|080ce652|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:5208|
|080cee9e|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:6295|
|080cf0f8|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:6608|
|080cf198|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:6694|
|080cf234|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:6778|
|080cf5f4|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:7267|
|080cf612|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:7282|
|080cf652|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:7314|
|080cfcaa|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:8161|
|080cfd8a|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:8274|
|080cfdc4|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:8305|
|080d02fc|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:8977|
|080d0332|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:9004|
|080d034e|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:9018|
|080d06a0|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:9464|
|080d06da|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:9493|
|080d0712|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:9521|
|080d24ca|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:13407|
|080d259c|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:13513|
|080d30b2|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:15005|
|080d376e|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:15896|
|080d37d6|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:15951|
|080d380e|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:15980|
|080d4558|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:17759|
|080d5a58|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:20568|
|080d5ae2|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:20637|
|080d5b4e|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:20694|
|080d5b96|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:20729|
|080d5bdc|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:20764|
|080d5c26|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:20801|
|080d5c56|sync_state_and_init_sprite|request_sound_on_state_change|asm/17_duelfield_pack_frame.s:20827|
|080d6068|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:252|
|080d67f0|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1215|
|080d6816|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1234|
|080d68c4|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1322|
|080d68e2|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1336|
|080d6956|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1395|
|080d699e|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1431|
|080d69d6|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1459|
|080d69f2|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:1474|
|080d7532|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:2906|
|080d7802|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3270|
|080d784a|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3306|
|080d787a|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3330|
|080d78aa|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3355|
|080d78ca|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3371|
|080d793c|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3425|
|080d7986|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3462|
|080d7a06|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3525|
|080d7a46|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3557|
|080d7aba|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3613|
|080d7ae6|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3636|
|080d7b94|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3717|
|080d7bd0|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3744|
|080d7c02|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3770|
|080d7c22|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:3786|
|080d7fa0|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:4235|
|080d7fd2|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:4259|
|080d7ff2|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:4275|
|080d8050|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:4323|
|080d8080|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:4349|
|080d8142|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:4447|
|080d8a34|set_card_flag_bit|set_pack_unlock_flag|asm/18_pack_card_info.s:5640|
|080d8c74|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/18_pack_card_info.s:5934|
|080d8c78|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/18_pack_card_info.s:5935|
|080d99be|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:7689|
|080d9c7a|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8034|
|080d9cb4|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8061|
|080d9cd2|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8076|
|080d9cfc|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8097|
|080d9d26|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8119|
|080d9d42|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8133|
|080d9d86|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8165|
|080d9dba|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8191|
|080d9dfc|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8224|
|080d9e4e|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8264|
|080d9e7e|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8288|
|080d9eb2|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8312|
|080d9edc|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8333|
|080d9f20|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8364|
|080d9f4c|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8387|
|080da2fe|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:8871|
|080da9bc|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:9742|
|080da9ea|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:9764|
|080daa14|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:9784|
|080daa36|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:9802|
|080daa94|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:9850|
|080daac4|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:9877|
|080dab4a|sync_state_and_init_sprite|request_sound_on_state_change|asm/18_pack_card_info.s:9944|
|080db356|test_card_flag_bit__080f9a60|test_pack_unlock_flag|asm/18_pack_card_info.s:10993|
|080db592|test_card_flag_bit__080f9a60|test_pack_unlock_flag|asm/18_pack_card_info.s:11314|
|080dfcfe|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1246|
|080dfd16|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1258|
|080dfd90|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1315|
|080dfe1e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1384|
|080dfe44|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1403|
|080dfe5e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1418|
|080dff44|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1535|
|080dffa6|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:1587|
|080e06b8|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:2530|
|080e09ac|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:2918|
|080e09c2|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:2929|
|080e09f2|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:2953|
|080e09fc|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:2958|
|080e0a0a|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:2965|
|080e0a9e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:3041|
|080e0e3a|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/19_pack_eligibility_anim.s:3495|
|080e14be|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:4320|
|080e16c0|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/19_pack_eligibility_anim.s:4579|
|080e1b7e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:5185|
|080e1d56|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/19_pack_eligibility_anim.s:5423|
|080e29b8|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:7044|
|080e2d5e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:7497|
|080e2d8e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:7521|
|080e2dc8|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:7551|
|080e303a|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/19_pack_eligibility_anim.s:7865|
|080e3234|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/19_pack_eligibility_anim.s:8127|
|080e3a32|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:9147|
|080e3d08|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/19_pack_eligibility_anim.s:9519|
|080e71f6|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:16517|
|080e7262|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:16571|
|080e7558|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:16963|
|080e75ba|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17011|
|080e76a8|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17118|
|080e76ea|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17153|
|080e771c|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17178|
|080e773c|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17194|
|080e777a|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17227|
|080e78da|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17420|
|080e78ee|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17430|
|080e7ae0|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17698|
|080e7b20|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17730|
|080e7bf2|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17841|
|080e7c3a|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:17877|
|080e7f7e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:18303|
|080e8316|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:18763|
|080e833e|sync_state_and_init_sprite|request_sound_on_state_change|asm/19_pack_eligibility_anim.s:18784|
|080ec07e|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:6198|
|080ec0ae|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:6222|
|080ec0e0|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:6247|
|080ec112|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:6272|
|080ec142|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:6296|
|080ec16a|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:6316|
|080ec176|write_puzzle_charset_flag|set_save_language_index|asm/20_anim_jp_tileblit.s:6321|
|080ec17a|verify_puzzle_ewram_integrity|verify_save_image_integrity|asm/20_anim_jp_tileblit.s:6322|
|080ec182|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/20_anim_jp_tileblit.s:6325|
|080ecf90|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8149|
|080ecfbc|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8171|
|080ecfde|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8188|
|080ed00c|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8212|
|080ed158|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8381|
|080ed18c|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8406|
|080ed1c0|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8431|
|080ed204|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8464|
|080ed23c|sync_state_and_init_sprite|request_sound_on_state_change|asm/20_anim_jp_tileblit.s:8492|
|080ed25c|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/20_anim_jp_tileblit.s:8507|
|080ed438|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/20_anim_jp_tileblit.s:8751|
|080f46f2|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:775|
|080f4706|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:785|
|080f4750|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:821|
|080f4db0|verify_puzzle_checksum|verify_save_checksum|asm/21_font_title_scene.s:1620|
|080f4dd4|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:1638|
|080f4df6|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:1655|
|080f8f44|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:10694|
|080f8f70|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:10720|
|080f8f82|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:10731|
|080f9044|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:10841|
|080f92f2|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:11229|
|080f9334|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:11264|
|080f95e6|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:11671|
|080f9728|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:11860|
|080f988c|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:12067|
|080f995a|count_entries_with_flag_set|count_records_with_status_one|asm/21_font_title_scene.s:12203|
|080f996a|count_entries_with_flag_set|count_records_with_status_one|asm/21_font_title_scene.s:12209|
|080f997a|count_entries_with_flag_set|count_records_with_status_one|asm/21_font_title_scene.s:12215|
|080f9ba8|verify_puzzle_checksum|verify_save_checksum|asm/21_font_title_scene.s:12548|
|080f9c42|compute_puzzle_checksum|compute_save_checksum|asm/21_font_title_scene.s:12643|
|080f9c6a|copy_puzzle_seed_to_wram|write_save_signature|asm/21_font_title_scene.s:12666|
|080f9c6e|compute_puzzle_checksum|compute_save_checksum|asm/21_font_title_scene.s:12667|
|080f9c8a|init_puzzle_wram_and_checksum|refresh_save_signature_and_checksum|asm/21_font_title_scene.s:12683|
|080fa060|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:13202|
|080fa0f2|render_pack_title_text_to_vram|render_card_browser_language_prompt|asm/21_font_title_scene.s:13287|
|080fa0fe|init_pack_obj_vram_tile_seq|init_card_browser_bg_tilemap|asm/21_font_title_scene.s:13291|
|080fa352|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:13601|
|080fa356|render_pack_title_text_to_vram|render_card_browser_language_prompt|asm/21_font_title_scene.s:13602|
|080fb152|write_puzzle_charset_flag|set_save_language_index|asm/21_font_title_scene.s:15520|
|080fbe46|verify_puzzle_ewram_integrity|verify_save_image_integrity|asm/21_font_title_scene.s:16916|
|080fd33c|verify_puzzle_ewram_integrity|verify_save_image_integrity|asm/21_font_title_scene.s:17717|
|080fd82c|sync_state_and_init_sprite|request_sound_on_state_change|asm/21_font_title_scene.s:18431|
|080fd858|sync_state_and_init_sprite|request_sound_on_state_change|asm/21_font_title_scene.s:18453|
|080fdd68|verify_puzzle_ewram_integrity|verify_save_image_integrity|asm/22_cardlist_scene.s:27|
|080fddd2|verify_puzzle_ewram_integrity|verify_save_image_integrity|asm/22_cardlist_scene.s:93|
|080fde18|write_puzzle_charset_flag|set_save_language_index|asm/22_cardlist_scene.s:130|
|080fde3a|write_puzzle_charset_flag|set_save_language_index|asm/22_cardlist_scene.s:147|
|080fde5e|write_puzzle_charset_flag|set_save_language_index|asm/22_cardlist_scene.s:165|
|080fe6c0|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1003|
|080fe6e2|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1019|
|080fe76a|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1091|
|080fe7ec|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1162|
|080fe8c0|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1286|
|080fe90a|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1326|
|080fe9e6|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1448|
|080fea46|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1503|
|080fea72|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1528|
|080fea8a|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1541|
|080feab4|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1564|
|080fead0|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1578|
|080feb38|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1634|
|080feb40|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1638|
|080feb4e|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1645|
|080fecd4|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:1859|
|080fee66|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:2084|
|080feebc|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:2128|
|080fef44|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:2188|
|080fef5c|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:2200|
|08104a02|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/22_cardlist_scene.s:14561|
|08104d0c|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:14719|
|08104dbe|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:14771|
|08104e3e|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:14840|
|08104ef0|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:14937|
|08104f52|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:14984|
|08105088|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15151|
|08105120|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15233|
|08105132|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15242|
|0810525e|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15402|
|08105272|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15412|
|08105294|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15429|
|081052a4|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15437|
|081054c0|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:15745|
|08106f7a|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:19362|
|0810704a|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:19478|
|0810707c|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:19504|
|081070cc|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:19546|
|08107102|sync_state_and_init_sprite|request_sound_on_state_change|asm/22_cardlist_scene.s:19574|
|08108752|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/23_sound_cardlist_libc.s:1941|
|08108ca6|init_puzzle_wram_then_copy|write_save_image_to_sram|asm/23_sound_cardlist_libc.s:2669|
|081090f2|sync_state_and_init_sprite|request_sound_on_state_change|asm/23_sound_cardlist_libc.s:3245|
|08109112|sync_state_and_init_sprite|request_sound_on_state_change|asm/23_sound_cardlist_libc.s:3261|
|08109122|sync_state_and_init_sprite|request_sound_on_state_change|asm/23_sound_cardlist_libc.s:3269|
|08109154|sync_state_and_init_sprite|request_sound_on_state_change|asm/23_sound_cardlist_libc.s:3294|
|081091a0|sync_state_and_init_sprite|request_sound_on_state_change|asm/23_sound_cardlist_libc.s:3333|

### 段外 EOL

补读 eol-alias-before.json 的四条原生 EOL。0801bdac 对 set_channel_if_changed(3) 的描述与指令一致，维持原 EOL。其余三条按下表原位更新。080be26c 对应的 OAM 转场在 080be3e4 装入参数 8，080be3e6 发出请求（asm/15_equip_target_summon_zoom.s:19489,19672–19673）。

|地址|新 ASCII EOL|
|---|---|
|080be26c|Case 3 runs the OAM transition, then calls request_sound_on_state_change(8).|
|080c3ec0|Call request_sound_on_state_change with request ID 3.|
|080d8a34|Pass the record pack ID to set_pack_unlock_flag once for this selected pack record.|

## 五、R6/R8 消费证据

|范围|可复查的指令与依据|置信度|
|---|---|---|
|080f93c0..080f98cb|两条计数路径用 n×280 计算 slot，取 A 的 1268/126c、B 的 1269/130c、C 的 126a/132a。080f94e2 与 080f958e 从 1268 加 2 得 C 计数。080f94ec 和 080f9530 都要求 A+C≤79，080f95d0 的 B 路要求 B≤14。类型谓词见 asm/05_equip_eligibility_a.s:3959，分类值等于 3 时走 C。两条删除路径先扫描各自第一组，失败再扫 C，命中后就地压紧，用负偏移把绝对数组基址还原为 EWRAM 基址。|high|
|080f98cc..080f9a5f|080f98d6..080f98e8 读 gUnlockedDuelists 低 27 位。080f9910..080f9916 取低两位等值 1。080f9930..080f993a 为 ((32n-n)×4+n)×8 后走有符号除法。记录三组长度由 asm/19_pack_eligibility_anim.s:4683、3723、8148 的 35、41、50 决定。080f99c6/99dc/99e8 对额外计数取 30/20/10 门槛，余阈值按 080f99f0..080f9a4e 原条件。|high|
|080f9a60..080f9ab3|080d8a34 使用入选 pack 的 ID。080db356 在购买条件后读取已解锁标志，080db592 在展示列表中读取同一标志。ASR #4 决定半字下标，低 4 位决定半字内的位。|high|
|080f9ab4..080f9ad7|080f9aba..080f9acc 形成 gPrng+0x218 和 +0x20c，比较后将 +20c 拷给 +218。080f9ad0 把请求 ID 传至 0810d150。其 0810d186..0810d190 写入 030050cc+0x368，0810cadc..0810cae6 的 allocate_sound_channel_slot 在该处读待处理请求。asm/23_sound_cardlist_libc.s:12300 附近同时有 8 项、步长 0x28 的重复请求检查。|high|
|080f9adc..080f9b6f|080f9ae0..080f9aec 仅在缓存不同才写半字并转交 ID。080f9b26..080f9b2e 写入 0xffff 后请求位 0。080f9b5a..080f9b66 申请位 0 和 2 后写 0x17。|high|
|080f9b70..080f9ca7|对照上文 8 B 签名，080f9c0e..080f9c28 显示 exclusive end=EWRAM_BASE+0x6ecc，以 2 为步长遍历 0x3766 个半字。每次累加后逐位反转低 16 位，080f9c52/080f9c78 分别比较/保存。080f9c90..080f9c96 指向 0x0e000000，传整个 0x6ed0 B。整条链在 DP、库存、卡组和场景保存路径复用。|high|
|080f9ca8..080f9ed3|080f9d56/080f9d64 为两个十进制参数，分别是当前索引及 card_stats_table 对应 22 字节行首半字。080f9d7e..080f9dda 对同一图索引行的两个半字，各拷 0x600 与 0x480 B。080f9e54..080f9e70 以第一列读取 ID 0xfa0+语言号的字符串。080f9e9a..080f9eaa 再绘制 SELECT 提示。|high|
|080f9ed4..080fa05b|080f9ee0 清 0x800 字节。080f9ee8..080f9f10 映射首 0x40 和后续 0xc0 个 BG 地图条目。080f9f26..080fa044 按每行 64 字节写入两对中图和小图的地图区域，行 40..45、起始列 0/4/7/11。|high|
|080fa05c..080fa3a7|080fa068..080fa070 给 zero_fill_by_halfword 传字节数 4，再写半字 1。080fa0de 为调色板字节数 0x100。080fa092..080fa0a8 把 DISPCNT 的 BG0/1 位 OR 入并返回渐变例程结果。080fa1e0..080fa324 处理六种移动步长，边界 1..2097。080fa346..080fa352 对语言号取模 6。080fa1c6..080fa1d4 先减页号，后掩码插回。|high|

## 六、ASCII plate 与定点同步

段内按这 34 个实际入口写入以下 plate。段外仅在已命中的旧名称依赖上同步现名和有关动作。对 08018884、0801af70、08108c4c、0810d150 的既有中文原生注释按实际调用和字段译为 ASCII。37 份段外原生 plate 中的调用、分派和字段说明按对应指令订正，函数身份不变。单独标作 eval 的文件仅把旧版文本校准至当前同址原生说明，来源为 function-context-before.json 和补读的 extra-plate-080e70ac.json。所有原生 plate 按其地址更新已存在的 doc/dev/eval/地址.plate.txt。

### 080f93c0 count_card_in_slot_deck_zone_a

```text
Compare the low 16 bits of r1 with the zone A card IDs for saved slot r0. At EWRAM_BASE + 280*r0, read the count byte at +0x1268 and scan that many halfwords at +0x126c. Return the number of matches. For an unsigned slot index above 59, forward the same index and card ID to count_card_in_slot_deck_zone_c, whose range check returns zero.
```

### 080f943c count_card_in_slot_deck_zone_b

```text
Compare the low 16 bits of r1 with the zone B card IDs for saved slot r0. At EWRAM_BASE + 280*r0, read the count byte at +0x1269 and scan that many halfwords at +0x130c. Return the number of matches. For an unsigned slot index above 59, forward the same index and card ID to count_card_in_slot_deck_zone_c, whose range check returns zero.
```

### 080f94b8 insert_card_into_slot_zones_ac

```text
Insert the low 16 bits of r1 into saved deck slot r0 at a stride of 280 bytes. Return zero for card ID zero or if the combined A+C count already reaches 80. A true result from check_card_type_is_spell appends the ID to zone C. Otherwise append it to zone A. Increment the selected count byte and return 1. This routine does not refresh the save signature or checksum.
```

### 080f9564 insert_card_into_slot_zones_bc_with_checksum

```text
Insert the low 16 bits of r1 into saved deck slot r0 at a stride of 280 bytes. Reject card ID zero. A true result from check_card_type_is_spell selects zone C and requires A+C below 80. Otherwise select zone B and require its count below 15. Return zero on rejection. On success append the ID, increment that zone count, call refresh_save_signature_and_checksum and return 1.
```

### 080f9604 remove_card_from_slot_zones_ac

```text
Remove the first matching u16 card ID from saved slot r0, looking in zone A and then zone C. Index slots with a 280-byte stride. Return zero when the low 16 bits of r1 are zero or the ID is absent. On a match, decrement that zone's count byte, shift the remaining halfwords left, call refresh_save_signature_and_checksum and return 1.
```

### 080f9768 remove_card_from_slot_zones_bc

```text
Remove the first matching u16 card ID from saved slot r0, looking in zone B and then zone C. Index slots with a 280-byte stride. Return zero when the low 16 bits of r1 are zero or the ID is absent. On a match, decrement that zone's count byte, shift the remaining halfwords left, call refresh_save_signature_and_checksum and return 1.
```

### 080f98cc count_unlocked_duelists

```text
Return the number of set bits among bits 0 through 26 of the saved word at gUnlockedDuelists. Read the bitmap once and test each of the 27 positions.
```

### 080f98f8 count_records_with_status_one

```text
Count records whose low two status bits equal 1. r0 points to four-byte records, r1 gives the first record index and r2 gives the signed count. For a nonpositive count return zero. The player rank calculation passes groups starting at indexes 0, 35 and 76.
```

### 080f992c compute_promille_ratio

```text
Return the signed quotient of r0 times 1000 divided by r1 through __divsi3. The shift and add sequence forms the numerator with 32-bit arithmetic.
```

### 080f9944 compute_player_rank_from_records

```text
Compute the player rank from four-byte records at r0. Count status 1 in the expert, standard and theme groups of 35, 41 and 50 entries and take their integer completion percentage. With all three groups complete and the saved counter at EWRAM+0x6e34 at least 30, return 11. For ranks 10 and 9 require at least 90 and 85 percent with counters of at least 20 and 10 respectively. Thresholds of 80, 70 and 60 percent give ranks 8, 7 and 6. Otherwise return 5 or 4 when sum_duelist_result_counters(1) reaches 130 or 100, then 3, 2 or 1 when sum_duelist_result_counters(0) reaches 90, 60 or 30. Return zero below all thresholds.
```

### 080f9a60 test_pack_unlock_flag

```text
Test the saved unlock flag for pack ID r0. Read the halfword at EWRAM_BASE + 0x6e40 + 2*(r0 ASR 4) and return bit r0&15 as 0 or 1. The pack eligibility check and selection list use this bit.
```

### 080f9a90 set_pack_unlock_flag

```text
Set the saved unlock flag for pack ID r0. OR 1 shifted by the low four bits of r0 into the halfword at EWRAM_BASE + 0x6e40 + 2*(r0 ASR 4). The pack reveal loop passes the selected record's pack ID.
```

### 080f9ab4 request_sound_on_state_change

```text
Compare the state halfword at gPrng+0x20c with the snapshot at gPrng+0x218. On change copy the current value to the snapshot and pass the original request ID in r0 to the engine entry at 0x0810d150. That entry stages the request in the sound engine structure used by allocate_sound_channel_slot. Equal values return immediately.
```

### 080f9adc set_channel_if_changed

```text
Compare r0 with the u16 channel ID at gActiveSoundChannelId. On change store its low halfword and call reset_sound_channel_entry with the original value. Equal values return immediately.
```

### 080f9af8 forward_channel_id_to_sound

```text
Forward the incoming channel ID in r0 to set_channel_if_changed, then return to the caller.
```

### 080f9b04 forward_channel_id_alt

```text
Forward the incoming channel ID in r0 to set_channel_if_changed. This second callable wrapper ends at the BX at 0x080f9b0c.
```

### 080f9b24 invalidate_active_channel_id

```text
Store SOUND_CHANNEL_INVALID_ID in the cached active channel halfword and call set_sound_engine_bit0_flag.
```

### 080f9b40 request_sound_engine_code10

```text
Call write_sound_engine_request with request code 0x10. Scene transition paths invoke this wrapper.
```

### 080f9b4c forward_sound_engine_request

```text
Forward the incoming r0 value directly to write_sound_engine_request.
```

### 080f9b58 reset_sound_channel_to_slot17

```text
Call set_sound_engine_bit0_flag and set_sound_engine_bit2_flag, then write 0x17 to the active channel ID halfword at 0x0200af10.
```

### 080f9b70 compare_bytes_exact

```text
Compare r2 bytes starting at r0 and r1. Return 1 on the first difference, or 0 when the regions match or the length is zero. The save integrity check passes eight bytes.
```

### 080f9b98 verify_save_image_integrity

```text
Compare the first eight bytes of the low EWRAM save image with the ROM signature YWCT2006. If they differ, return zero immediately. Otherwise call verify_save_checksum and return 1 on success or 0 on failure.
```

### 080f9bc4 write_save_signature

```text
Copy exactly eight bytes of the signature YWCT2006 from save_image_signature to EWRAM_BASE. The counter runs from 7 through 0 inclusive.
```

### 080f9be4 set_save_language_index

```text
Write the low three bits of r0 into bits 2:0 of the saved settings byte at EWRAM_BASE+0x6c2c. Preserve bits 7:3. The card browser cycles the language index modulo six before calling this routine.
```

### 080f9c08 compute_save_checksum

```text
Compute the save checksum over 0x6ecc bytes of low EWRAM, ending just before the stored checksum halfword. Start with 0x5847. For each of 0x3766 little-endian halfwords add it to the accumulator and replace the result by its 16-bit complement. Return the final u16 accumulator.
```

### 080f9c40 verify_save_checksum

```text
Compare the u16 result of compute_save_checksum with the stored halfword at EWRAM_BASE+0x6ecc. Return 1 on a match and 0 on a mismatch.
```

### 080f9c68 refresh_save_signature_and_checksum

```text
Install the eight-byte save signature at EWRAM_BASE, compute the checksum covering bytes 0 through 0x6ecb, and store the result at EWRAM_BASE+0x6ecc.
```

### 080f9c88 write_save_image_to_sram

```text
Call refresh_save_signature_and_checksum and then copy_with_waitcnt_and_verify_loop with source EWRAM_BASE, destination 0x0e000000 and byte count 0x6ed0. The wrapper restores its caller's return address through r0 after the transfer.
```

### 080f9ca8 render_card_detail_panel_to_vram

```text
Render the selected u16 card index from r0. Draw the language-zero name, then a second localized name when the saved language is nonzero. Display the selected index and the first halfword of its 22-byte card-stat row as decimal numbers. Commit the text to BG tile memory at 0x06004200. Read both u16 image indexes in the same four-byte card_image_index row. For each, copy 0x600 bytes of medium frame tiles and 0x480 bytes of mini frame tiles to the paired BG destinations.
```

### 080f9e20 render_card_browser_language_prompt

```text
Set up a 32 by 2 tile text buffer. Resolve string ID 4000 plus the saved language index through game_str_id_to_row and the first offset in its 24-byte game_str_pointer_table row. Add that offset to game_str_ja, draw the language label at (1,1), switch the font and draw the SELECT button prompt at (80,1). Commit the text to BG character VRAM at 0x06005a00.
```

### 080f9ed4 init_card_browser_bg_tilemap

```text
Initialize the BG tilemap used by the card browser. Clear 0x800 bytes starting at 0x06000000. Write 64 sequential halfwords from 0xd0 at the base, then 192 from 0x10 at byte offset 0x80. At a 64-byte map row stride write paired medium and mini frame tile numbers in columns 0, 4, 7 and 11, covering rows 40 through 45. The two 4-by-6 blocks and two 3-by-6 regions use the tile numbers starting at 0x110, 0x128, 0x13a and 0x152.
```

### 080fa05c init_card_browser_context

```text
First callback in card_browser_page_handlers. Set the saved language index to zero. Clear four bytes of the shared scene workspace at gVijaState and set its first halfword to card index 1. Return 1.
```

### 080fa07c tick_card_browser_display_init

```text
Second callback in card_browser_page_handlers. Read bits 13:6 of the halfword at gPrng+0x206. Step 0 clears the display halfword at gPrng+0x174 and DISPCNT, selects step 1 and returns zero. Step 1 sets up BG1, uploads the shared graphics, copies 0x100 palette bytes to 0x05000020, resets scroll and blend, binds the workspace, and draws the prompt, selected card and BG map. Advance the step and return zero. Later steps enable BG0 and BG1 and return the result of tick_blend_step_by_delta(4).
```

### 080fa138 tick_card_browser_input_and_info

```text
Third callback in card_browser_page_handlers. On the input path read gPrng+0x148 and move the selected ID within 1 through 2097 by one, ten or one hundred using the direction and shoulder buttons. SELECT cycles the language modulo six and redraws the prompt and panel. B returns 1. A selects step 1. Step 1 darkens the scene and opens the selected card information page when ready. Step 2 waits for that page to finish. Step 3 resets the nested step at gPrng+0x206 and decrements the parent index at gPrng+0x204 modulo 256. Other paths return zero.
```

### 08018884 dispatch_name_input_key_by_state

```text
Require bits 9:6 of u16(gState+0x314) to equal 11 and A to be pressed in gPrng+0x148. Dispatch on bits 5:2 of byte +0x315. Type 0 requires bits 5:3 at +0x314 to equal 3, changes them to 2 and calls init_banlist_name_input_page_layout(2). Type 1 calls write_name_input_mode_flag(1) and signal_name_input_exit. Type 2 calls delete_banlist_name_last_char. These three successful paths call request_sound_on_state_change(1). Type 4 writes (old & 0x3f) | 0x40 to byte +0x316 and calls request_sound_on_state_change(0x24). Return 1 on success and 0 on failed checks or other types, including type 3.
```

### 0801abec tick_banlist_password_backspace_input

```text
If u16(gBanlistPasswordBuffer+0x66c) is zero, call request_sound_on_state_change(2) and return. Otherwise call retreat_banlist_password_char_and_render. Only result 3 calls tick_banlist_scroll_input_handler(1). Every other result, including zero, calls request_sound_on_state_change(1).
```

### 0801af70 tick_banlist_password_frame

```text
Return while get_banlist_scroll_direction is nonzero. Up and Down wrap the row in bits 5:2 of gBanlistPasswordBuffer+0x661. Left and Right wrap the column in bits 9:6 of the halfword at +0x660. R (0x100) calls advance_banlist_scroll_column_and_page and scrolls by -1 on result 2. L (0x200) calls retreat_banlist_scroll_column_and_page and scrolls by 1 on result 3. A zero result ends the frame. Successful movement calls request_sound_on_state_change(0). Without movement input, dispatch the cursor action before handling character entry or backspace.
```

### 0801b368 tick_banlist_scroll_view_by_state

```text
Dispatch on the high nibble of gBanlistPasswordBuffer+0x665. State 0 prepares the character row and blend settings. State 1 updates the OAM row. In state 2, test the pressed keys with u16(gPrng+0x148) & 0x30f. On a match, clear the state nibble, call gl_set_blend2_level(0x2f, 0, 8) and call request_sound_on_state_change(0x24).
```

### 0801e36c update_card_info_page_state

```text
If A or B is pressed in gPrng+0x148, call request_sound_on_state_change(1) and immediately return 1. Otherwise decrement the nonzero countdown at gCardInfoPageState+6 and return 1 if it expires. The remaining path uses Up and Down at gPrng+0x146 to adjust the scroll offset at +0x20. With the low three gSettings bits clear, SELECT toggles bit 0 of gCardInfoPageState and calls render_card_name_to_desc_page_vram. Return 0 to continue.
```

### 080248f4 build_field_slot_bitmask

```text
Dispatch 27 slot checks at 0x08024908 through the even addresses starting at 0x08024910. OR the resulting mask into the word at 0x02006e5c. Initialize the halfword at 0x02023360 to 1 and scan bits 0 through 26 of the combined mask, writing each set bit's index plus one to that same halfword. This gives the highest active index plus one, or 1 for an empty mask. Store the low three bits of ceil(count / 5) in bits 4:2 of byte +3 and call write_save_image_to_sram.
```

### 08025f14 run_campaign_step2_pack_scroll_state

```text
Clear bit 0 at 0x02023360+8 and read the row count from bits 4:2 of byte +3. With two rows, Up and Down move the selection in the low five bits of byte +2 by five entries between rows. Clamp Down to the last available entry. With one or two rows, Left and Right move by one entry with wraparound. A move calls request_sound_on_state_change(0) and sets bit 0 at +8.
```

### 08026858 run_campaign_step7_scroll_text_tick

```text
Call render_opp_wins_display_oam. Up and Down scroll by one row. The value 6 is used for the window boundary and drawing offset. A valid scroll calls request_sound_on_state_change(0). Advancing with request_sound_on_state_change(0x24) requires both A and the selected bit in the bitmap at 0x020053f0.
```

### 08026a2c run_campaign_step10_render_opponent_card_names

```text
Call request_sound_on_state_change(1), center strings 0x0be4 and 0x0be5 and write the corresponding BG tilemap entries. Clear 0x80 bytes each at 0x06000d80 and 0x06000900 using zero_fill_by_halfword. Mask the word at 0x02023360+8 with 0xff807fff to clear bits 22:15. Advance the step in bits 13:6 at gPrng+0x202.
```

### 080280d0 run_campaign_card_select_handler_5

```text
Campaign card-select case 5. Copy bit 0 of the halfword at sp+2 and bit 0 of the byte at sp+4 to bits 3 and 2 respectively of 0x02023360+0x39. Set bit 4 and call request_sound_on_state_change(0x24). The branch at 0x08028110 goes to 0x0802814a, shared with case 6. Increment the packed counter in bits 7:1 of byte +0x3b and bit 0 of +0x3c, then mask the halfword at +0x3a with 0xfe03 and finalize the frame.
```

### 08028118 run_campaign_card_select_handler_6

```text
Campaign card-select case 6. Write the inverse of bit 0 of the halfword at sp+2 into bit 3 at 0x02023360+0x39, preserve bit 2 and set bit 4. Call request_sound_on_state_change(0x24). Fall through to 0x0802814a, shared with case 5. Increment the packed counter in bits 7:1 of byte +0x3b and bit 0 of +0x3c, then mask the halfword at +0x3a with 0xfe03 and finalize the frame.
```

### 080282a0 run_campaign_card_select_handler_11

```text
Campaign card-select dispatch case 11. Read the parent frame halfword at sp+2 as the catalog card ID and call add_player_card_quantity with an increment of 1. Continue to the shared tail at 080282b6 for write_save_image_to_sram, sprite row type 8 and frame finalization.
```

### 080282ac run_campaign_card_select_handler_12

```text
Campaign card-select dispatch case 12. Read the parent frame halfword at sp+2 as the catalog card ID and call subtract_player_card_quantity with a deduction of 1. Continue to the shared tail at 080282b6 for write_save_image_to_sram, sprite row type 8 and frame finalization.
```

### 080282f0 run_campaign_card_select_handler_14

```text
Campaign card-select case 14. Call build_campaign_sprite_row_by_type(8) and process 126 records, covering expert indices 0-34, standard 35-75 and theme 76-125. Advance each ROM source by 12 bytes per iteration and read the applicable status halfword at offset 8. Advance the EWRAM destination from 0x02006c3c by four bytes per record. Set zero low pairs to 3. Status 7 replaces the upper bits of the destination word while preserving the low two bits. Theme status 4 keeps only those two bits. Call write_save_image_to_sram and finalize the frame.
```

### 080283e8 run_campaign_card_select_handler_15

```text
Campaign card-select case 15. Combine the halfwords at sp+2 and sp+4 as the low and high halves of the amount passed to accrue_money_with_cap. Call write_save_image_to_sram and build_campaign_sprite_row_by_type(8), then enter the shared frame epilogue.
```

### 080bdfac banner_anim_state_machine

```text
Banner animation state machine. Phases0..2 load resources, configure OAM/windows, fade in, and display for exactly64 calls. Phase3 performs an 8-call OAM transition, then calls request_sound_on_state_change(8). Phases4..6 complete fade-out and teardown. Every phase0..6 returns1. Phase>6 selects the saved channel, clears gBannerState bit0 and gDuelFieldState+0x215 bit2, and returns0. Palette transitions use blend_palette_block_toward_white.
```

### 080c3080 play_card_pair_number_window_effect

```text
UI effect0x0c card-pair number window using gZoneDisplayState. Phase0 uploads two medium card images, digits/panel palette/tiles, initializes two AOBs, and enables WIN0. Phase1 writes BLDY8. Phase2 renders both columns while subphases hold8/24/16 calls; the middle hold triggers request_sound_on_state_change(7). Phase3 writes BLDY0. Phase4 disables WIN0 and blending. Active phases return1; default rebuilds the activation mask, clears state bits0..2 and field bit2, and returns0.
```

### 080c55dc init_zone_oam_ctx_by_type

```text
Initialize the zone OAM context at gCardCtxSlotData. Zero44 bytes, set header valid bit0 and decode u16[field+0x210] into player/zone/index. Zone cases set conditional flag1 from record availability, current player, record+8 and gDuelFieldSlots+0x1cd0. Activation checks update context data. Flagged zone11 clears activation+0x30/+0x34, stores context+0x28=4 and invokes request_sound_on_state_change with request ID 0x24. The zero helper takes bytes.
```

### 080cd94c tick_message_dialog_acknowledgement

```text
Draw the centered message frame from the global row count. Read key bits A/B at gPrng+0x148; if either is pressed, call request_sound_on_state_change(0x24) and return1. Otherwise return0. No inputs; no selection result is written.
```

### 080d88a8 tick_pack_card_reveal_slot_loop

```text
Build a rarity-request stream in gVijaState for selected bits0..9 of records with nonzero selected count. Construct a ten-tier profile, perform100 unequal-index random swaps, and emit4-byte-stride entries containing packID low7, cards_per low4 and tier high4. Call set_pack_unlock_flag with the packID. Store stream base/end at UI+0x6fc/+0x700, initialize sampled-card output write cursor UI+0x704 to the end, and clear UI+0x6fa. Tick the overlay, set display step3 and return1.
```

### 080e063c tick_password_card_preview_scale_restore

```text
Enable DISPCNT BG2, decrement UI+10C and recompute the BG2 affine origin/matrix from remaining and UI+10E. Call render_password_digits_and_side_overlays(2). At zero, set both counts to60, call request_sound_on_state_change(13), select substep17 and return1; otherwise return0. Caller inputs are ignored.
```

### 080ebfb8 enter_language_selection_page

```text
Run the Language Selection subpage from options_rows[1]. Read the current stage from bits 6..13 of gPrng+0x204. Initialize display and text at stage 0. Enable the display, animate the blend, and show the cursor in stage 1. In stage 2, update the selection from lang_select_navigation_table on d-pad input. B exits without applying the choice. A saves the selected language with set_save_language_index and updates the associated WRAM state when required. On exit run the blend stage, disable display and clear the per-frame callback once complete.
```

### 080f473c init_puzzle_scene_with_charset

```text
Save the low three language bits from gSettings. Initialize the puzzle scene state and then restore the saved value through set_save_language_index.
```

### 080f8f1c accrue_money_with_cap

```text
Add r0 to the saved Duel Points balance at EWRAM_BASE + MONEY_DP_EWRAM_OFFSET using 32-bit arithmetic. Store the unsigned sum if it is at most 99999998, or store 99999999 if it is higher. Call refresh_save_signature_and_checksum afterward. Existing reward consumers include tick_theme_duel_page. No separate status is returned.
```

### 080f8f50 deduct_money_clamped

```text
Deduct the unsigned amount in r0 from the saved Duel Points balance at EWRAM_BASE + MONEY_DP_EWRAM_OFFSET. Write zero if the original balance is at most the deduction. Otherwise store their difference. Call refresh_save_signature_and_checksum. The pack purchase finalization path uses this operation.
```

### 080f8f78 set_money_direct

```text
Store r0 directly into the u32 Duel Points balance at EWRAM_BASE + MONEY_DP_EWRAM_OFFSET and call refresh_save_signature_and_checksum. There is no range check or separate status result.
```

### 080f8fd0 add_all_player_card_quantities

```text
For each catalog card ID from 1 through card_catalog_last_id_u16, add r0 to the low nibble of its inventory record. If the previous quantity was zero, first set bit 4 of that record's high byte. Store 9 if the signed sum exceeds 8, or store its low four bits otherwise. Preserve the high nibble of the low byte. Call refresh_save_signature_and_checksum after the loop, including when the catalog bound is zero.
```

### 080f9288 copy_deck_slot_data

```text
Use EWRAM_BASE plus slot index times 280 for r0's destination slot and r1's source slot. Copy count bytes at offsets 0x1268, 0x1269 and 0x126a. Each of 80 iterations copies one halfword from each of the three streams starting at 0x126c, 0x130c and 0x132a. Preserve this exact interleaved order. The last two copied ranges overlap and the third extends beyond the 280-byte distance between slot starts. Call refresh_save_signature_and_checksum after copying.
```

### 080f9310 clear_deck_slot_counts

```text
Use EWRAM_BASE plus r0 times 280 as the indexed slot base. Zero the three deck-zone count bytes at offsets 0x1268, 0x1269 and 0x126a. Leave the card arrays in place and call refresh_save_signature_and_checksum.
```

### 080fbe2c init_puzzle_scene

```text
Initialize the puzzle display. The caller init_puzzle_scene_or_pack_by_ewram_flag invokes this routine after a successful integrity check. Set the halfword at gPrng+0x174 to 1. Clear only bit 1 of the byte at 0x020297e4 with the mask -3, then replace bit 0 with the low bit returned by verify_save_image_integrity. If that bit is zero, set bit 1. Call reset_affine_bg_matrix_and_scroll, store_ewram_ctx_ptr_and_clear_mode_flags(0x02029eb0), reset_obj_palette_vram_and_list(0x02039eb0), reset_all_bg_scroll_regs_and_shadows and apply_blend_fadeout_flat. Write 1 to BG2CNT.
```

### 080fd2f0 init_gl_scene_hardware

```text
Clear the scene context at 0x02029eb0 and call gl_clear_vram_palram_scroll. Set DISPCNT to 0x40 and BG0CNT through BG3CNT to 0x1d00, 0x1e01, 0x1f02 and 0x9b0b respectively. Call gl_set_brightness(0x3f, -0x10), gl_state_init and reset_ig2d_load_counters. Store bit 0 of the verify_save_image_integrity result in bit 1 of context byte +0x390 and set bit 2 if bit 1 is set. Clear bit 0 at gPrng+0x23a, call invalidate_active_channel_id and return 1.
```

### 080fd7f4 tick_title_ex_jump_trigger

```text
Called by tick_title_ex_scene_state_machine. Read the flags byte at 0x02029eb0+0x390 and keys at gPrng+0x148. If flag bit 1 is set and the keys match 0x30, toggle flag bit 2, call request_sound_on_state_change(0) and return. Otherwise a key match with 0x09 writes 3 to +0x38d, calls request_sound_on_state_change(0x24), clears +0x38e and sets bit 3 at +0x390. Start the transition with set_bg1_scroll_from_frame_counter(0) and init_blend_transition_params(2, 0x18, 8, 8).
```

### 080fddd0 select_charset_by_region

```text
If verify_save_image_integrity succeeds, set bits 21:14 of the word at gPrng+0x204 to 2. Otherwise read the region byte at 0x080000af. J and E call set_save_language_index with 0 and 1 respectively and set the same field to 2. P calls set_save_language_index(1) and increments the field modulo 256. Other regions return immediately without updating the field. Return 0 on all paths.
```

### 08106ebc tick_card_slot_sprite_animation

```text
Called by dispatch_card_list_scene_state. Read keys at gPrng+0x148 and exclude bits masked by the halfword at +0x14e for the A and B checks. The A path calls request_sound_on_state_change(0x24) and the B path calls request_sound_on_state_change(1). Direction checks use the original keys. The movement paths at 0x0810707c, 0x081070cc and 0x08107102 call request_sound_on_state_change(0).
```

### 081086f8 init_puzzle_card_list_scene

```text
Initialize the card list with init_card_list_display_and_objs and the surrounding startup calls. Copy bits 4:0 of the EWRAM byte at 0x0202a4d0+0x16 to 0x02000000+0x6c30, preserving the destination's top three bits. Call write_save_image_to_sram. Set step 9 by writing (old & 0xc03f) | 0x240 to the halfword at gPrng+0x204. Return 1.
```

### 08108c4c init_puzzle_deck_edit_card_list

```text
Initialize the duel puzzle deck editing card list from enter_deck_edit_page. Run the startup stubs at 0x08106eb8 and 0x08109038, return_one_card_list_stub, init_card_list_display_and_objs and refresh_card_list_slot_display. Repack the option bits from 0x0202a4d0+0x16 into EWRAM_BASE+0x6c30. Call write_save_image_to_sram, update the gPrng+0x204 scene field and return 1.
```

### 0810d150 init_sprite_entry_by_id

```text
Stage the sound request in r0 in the engine structure at 0x030050cc. When bit 15 is set, scan eight 0x28-byte entries starting at +0x224 and return early for an active entry with bit 7 set at +0x1f and a matching signed ID at +0x0e. Otherwise store r0 at +0x368, write 0x10 to +0x387 and clear the control fields at +0x36e, +0x370 and +0x372. Set +0x37a and +0x378 to 0xffff and +0x37c to 0x3f3f. Callers include request_sound_on_state_change. The allocator reads the pending ID from +0x368.
```

### eval 08018938

```text
tick_name_input_frame(void) @ 0x08018938
Main per-frame tick for name-input page. Reads gPrng+0x314 (mode halfword).
gState+0x314: mode halfword bits[9:6]=input_mode; NAME_INPUT_MODE_CLEAR=0xfffffc3f.
gState+0x315: cursor pos/type field bits[5:2]=key_type.
gState+0x316: input mode flag byte; NAME_INPUT_STATE_FIELD_CLEAR=0xfffc3fff.
Validates SJIS range [0x815b, 0x8160] for JP mode char input.
Dispatches to append/delete/mode-switch handlers based on key type.
Callers: name_input_page_tick (0x08019494).
```

### eval 080bede4

```text
Banner AOB state machine. Phase0 loads palette/tiles and initializes the context. For type0xb, let N be the real u32 zone/hand count and C the cached u16 at field+0x4c+2*player: if u32(N-C)<=7 and N>7, store C-1 there; then refresh field tiles and the count tag. Phase1 selects coordinates, renders, and advances when tick returns0. Default clears banner bit0 and field+0x215 bit2 and returns0; active phases return1.
```

### eval 080d7458

```text
Initialize once with DISPCNT OBJ-enable bit12 and counter37. After decrementing, process cards9..0 with staggered delta=counter-3*(9-i): draw normally for delta<=0, draw affine using coefficient256-floor(128*delta/10) for1..10, and emit sync feedback at10. A negative counter ORs DISPCNT bit10, clears the initialization flag and returns1; otherwise return0.
```

### eval 080d77c4

```text
Handle B,A,Right,Left,Up,Down and R input for the two-row five-column card grid and control row. Update focus, initialize outline interpolation, select scene steps and issue synchronization feedback, with boundary-feedback flag guards. Always draw the outline, OK markers and Exchange/Return labels. Return1 only when an input transition is accepted.
```

### eval 080d7f3c

```text
Tick the overlay and accept control-row keys only in overlay state2. B/A can set steps11/12/14; left/right switch columns using8-frame X40/120,Y152 interpolation or issue one boundary-feedback event via scene flag bit5. Clear that latch on a transition or released direction keys. Always draw outline/OK/action OAM at priorities0/0/1. Return1 on a control transition, otherwise0.
```

### eval 080d811c

```text
When the overlay is in state2 and key bit0 is set, issue feedback0x24, set display step12 and return1; otherwise return0. Always tick the overlay with argument0 and draw outline priority0, OK markers priority0 and Exchange/Return labels priority1.
```

### eval 080d98a4

```text
On first entry, save normal visible-slot positions and stagger8-frame interpolations from hidden center(120,80),scale0x400, to normal positions,scale0x100. Before each slot starts, keep it centered with scale0; after its counter is negative, restore normal position/scale. Interpolate signed positions and Q8 scale for counters0..7. Draw banners each call. When the decremented signed-u16 scene timer is negative, clear scene flag bit1 and return1; otherwise return0.
```

### eval 080d9c38

```text
Handle pack-list B/A/direction/R input with visible-pack and control-row navigation. Update selection, page-direction flags, outline interpolation and display-step requests; R on a pack opens its localized name overlay. When a pack row is active, update its current pack ID and tick name scrolling. Draw outline, quantity, NEW badges/arrows, action labels and banners. Return the accepted-transition flag; the outer dispatcher increments the current step for a nonzero result.
```

### eval 080da1d8

```text
Slide the incoming pack page in. Set normal targets, initialize offscreen start X=-32 or272 and staggered8-frame counters once, then interpolate positions. At each slot counter0, request synchronization feedback and clear the input latch. On negative scene timer, select the first or last visible slot, position the outline at its X,Y80, clear the initialization flag, set display step6 and return1. Draw labels at priority1 and banners at priority3 each call.
```

### eval 080dab24

```text
Handle pack-list confirm input. In input mode2, mask1 issues synchronization feedback, selects display step16 and returns1; otherwise return0. Tick the overlay and draw the outline, count, pulsing NEW badges/arrows, action labels and banners every frame.
```

### eval 080db1b4

```text
Test whether pack identifier r0 is eligible for the selection list. For IDs0..50, use the existing51-entry even-address MOV-PC table to test the progress summary at r1; IDs0..10 are unconditional. Then also accept an already-set bit in the flag array at EWRAM+0x6e40, indexed by arithmetic r0>>4 and r0&15. Return a boolean. Out-of-range IDs skip the progress dispatch but still test that bit. No DP balance check.
```

### eval 080db4f4

```text
Cache nonzero inventory-count nibbles for catalog IDs into card_owned_presence_bitmap. Collect the pack-unlock summary, then scan pack IDs0..50. For eligible nonempty packs, append a32-byte scene entry with pack ID, zero quantity, owned count and inverse-unlocked bit0. Clear list totals, initialize rarity-stream base/end to the shared work buffer, and set transition bit0. No semantic return value.
```

### eval 080e097c

```text
Handle A/B and directional keys using the selection at UI+44, updating its motion fields and substep UI+4. Advance the text overlay, then draw render_password_digits_and_side_overlays(2), render_password_selection_focus_oam(1) and the YES/NO/DETAIL action OAM at priority1. Return whether a transition began. Caller inputs are ignored.
```

### eval 080e70ac

```text
Advance menu scroll motion while menu+29 bits6:3 are nonzero. With signed step=menu+2C, bit2 set updates +26 by8*step and +25 bystep, then syncs BG VOFS shadows; bit2 clear updates +27 by8*step. Decrement the4bit countdown modulo16. On its final tick, update +28 low7bits modulo128; if bit2 is clear, also update +28 bits9:7 modulo8 and set +27=16*(row+1). Clear +2C. Return1 on all active ticks including the final tick, and0 only when idle.
```

### eval 080e7188

```text
Refresh the list cursor. When transition bits3:6 at menu+29 are clear, bound previous/next input by the selected7bit index and count, set signed step at+2c, and preload an adjacent entry name via render_menu_entry_name_and_bg_tilemap when the packed intra-window position requires it. Mark an active transition and call advance_menu_scroll_position_fields; preserve its returned value.
```

### eval 080e7a9c

```text
Update the page transition from gMenuState byte+B. Idle previous/next requests are bounded by page index and count. Move byte+A by signed(+C)*8 while the low-nibble timer decrements. On completion update bits6:4 modulo8, clear+C, call upload_menu_page_tiles_and_palette and set bit1 at+E. Idle input bit0 can return1; active transitions return0. Preserve name and ABI.
```

### eval 080e7bb4

```text
Start a previous or next child-row transition when the current row is within bounds. During the transition add signed u16(gMenuState+C) times 8 to the packed position at +F/+10 and decrement the four-bit timer at +10. At timer zero update the three-bit child index and clear the signed step. Return 0 on transition ticks and 1 when idle.
```

### eval 080fdd3c

```text
Copy the EWRAM integrity flag at +0x390 bit1 into gPrng+0x23A bit1. When the bit is set, install tick_main_menu_scene+1 as the default page handler. Otherwise select the puzzle handler, check EWRAM integrity again and initialize the puzzle display or minimal pack display. Return zero.
```

## 七、验收

按地址比对所有槽值、equate 绑定、DATA 引用和同名符号身份。签名和提示占 32 B，表占 20 B，各自与其保留尾部逐字节拼回原始 incbin。应审计 18 个 Function 的名称、360 条直接 BL 操作数（含 080fb152）、4 个回调奇值及 57 条新增 DATA（段内 52 条、回调表 4 条、段外读表槽 1 条）。独立核对 080fa4a0→09e5f9f0 的 operand 0 主 USER_DEFINED DATA 和 GNU .word card_browser_page_handlers，保留动态槽 ID、原名、类型及 080fa43a 的 operand 1 READ。核对 127 条 ASCII EOL（段内 124 条及段外 080be26c、080c3ec0、080d8a34），0801bdac 原样保留。核对 34+37 份原生 plate、55 份同址 eval 和 18 份纯 eval。26 处零对齐、原生已有符号和结构化资产以基线清单为准。§5.1 登记 1 块 22 B，分析依据存放于 output/ghidra-runs/F21-Seg-6/executor-evidence.json 与上述逐项表。R9 检查新槽名唯一性、ASCII EOL 和 plate、三方值及调用关系。提案的落地验收包括全 ROM 逐字节验证。
