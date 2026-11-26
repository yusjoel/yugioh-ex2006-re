# Refine Proposal: F17-Seg-5 [080cff50..080d1088)

## 段测绘

- 地址顺序范围为[080cff50,080d1088), 4408B, 13个函数, 178个word和178个残留自动数据名.
- 201个literal LDR覆盖178槽; 82个high-register搬移独立解码; 82个普通Global LAB保持; 16处2B零对齐共32B保持.
- 没有ROM_INCBIN或.byte裸块. 本段不执行R4/R7, 不新增5.1登记.
- 单一原语权威: output/refine-run-20261120-f17/f17-seg5-semantic-primitives-v2.json. 所有native ABI/body/type/flow/override/namespace和null schema保持. 参数签名仅用于文档.

| 入口 | 原名 | 结果名 | 源码 |
| --- | --- | --- | --- |
| 080cff50 | init_field_slot_tile_attrs | init_zone_card_detail_dialog | asm/17_duelfield_pack_frame.s:8503 |
| 080cffd4 | render_duel_zone_card_detail_to_vram | render_duel_zone_card_detail_to_vram | asm/17_duelfield_pack_frame.s:8572 |
| 080d0150 | render_card_list_oam_row_by_pack_column | render_zone_card_detail_pair_oam | asm/17_duelfield_pack_frame.s:8759 |
| 080d029c | render_card_list_oam_row_by_lp_init | tick_zone_card_detail_dialog | asm/17_duelfield_pack_frame.s:8928 |
| 080d03b0 | init_choice_label_vram_case1 | init_yes_no_choice_dialog | asm/17_duelfield_pack_frame.s:9071 |
| 080d04dc | render_jp_two_line_text_to_bg_vram | render_yes_no_choice_text_tiles | asm/17_duelfield_pack_frame.s:9231 |
| 080d05e4 | render_card_list_oam_row_by_pack_slot | render_yes_no_choice_cursor_oam | asm/17_duelfield_pack_frame.s:9366 |
| 080d0640 | render_card_list_oam_row_by_slot_nibble | tick_yes_no_choice_dialog | asm/17_duelfield_pack_frame.s:9415 |
| 080d0784 | check_zone_slot_attr_visible | should_hide_zone_list_card | asm/17_duelfield_pack_frame.s:9582 |
| 080d07cc | check_zone_anim_id_in_table | contains_zone_list_aux_slot | asm/17_duelfield_pack_frame.s:9623 |
| 080d0818 | dispatch_zone_card_display_by_mode | dispatch_zone_card_display_by_mode | asm/17_duelfield_pack_frame.s:9667 |
| 080d08a4 | render_zone_card_detail_panel | render_zone_card_list_panel | asm/17_duelfield_pack_frame.s:9741 |
| 080d0c7c | render_zone_card_anim_oam_frame_alt | render_zone_card_list_scrollbar_oam | asm/17_duelfield_pack_frame.s:10213 |

## 数据块分类 (Rule 2/3)

本段raw0. 对13个函数入口和全部段外ROM目标另做全ROM even/raw及Thumb|1扫描. 13个odd入口均0引用. D0818的even值在09d0991e有1处未按4字节对齐命中, 完整上下文字节保留在function-pointer-refscan-final-v1; 它不是段内数据块或Thumb回调表. 不登记5.1, 不发起地址段外carve.

## 符号化计划 (R1/R2/R3)

178槽完整值/消费者/新名/ASCII EOL在[F17-Seg-5.slots.md](F17-Seg-5.slots.md). 所有槽值与原ROM小端word精确相等.

- EQ_SLOTS=88, REF_SLOTS=90, 其中79个新增USER DATA、11个既有DATA完整保留. 11个既有引用含8个DEFAULT和3个USER_DEFINED; 都是operand0且primaryTrue.
- 创建178个literal USER primary和33个target USER primary, 共211个新USER; 21个既有目标USER及全部原static symbol保持. Function仅11改名, 总222个primary变更地址.
- 没有RENAME-only槽. 不显式删除symbol, 不改namespace/type/body/ABI.

### 新建9个numeric equate

| 名称 | 值 | 文件 | 消费者槽 |
| --- | --- | --- | --- |
| ZONE_CARD_LIST_OVERFLOW_FIRST_TILE | 0x000002be | constants/card_info.inc | 080d100c |
| GAME_STR_NO_CARDS_ID | 0x000003e9 | constants/card_info.inc | 080d0b88 |
| FONT_STATE_ZONE_REFERENCE_PACKED_OFF | 0x00000a0c | constants/card_info.inc | 080cffc0,080d011c |
| FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF | 0x00000a0d | constants/card_info.inc | 080cffcc,080d0140 |
| ZONE_CARD_LIST_OVERFLOW_FILL_ATTR | 0x000022be | constants/card_info.inc | 080d0e98 |
| ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS | 0x00004020 | constants/card_info.inc | 080d0120 |
| NO_CHOICE_ES_TEXT_DELTA | 0x0003ab0c | constants/card_info.inc | 080d049c |
| YES_CHOICE_ES_TEXT_DELTA | 0x0003ab0e | constants/card_info.inc | 080d0438 |
| FONT_STATE_ZONE_REFERENCE_CLEAR_MASK | 0xffff8000 | constants/card_info.inc | 080cffc8 |

### 复用17个既有numeric equate

| 名称 | 值 | 文件 |
| --- | --- | --- |
| FONT_STATE_OPTION_TEXT_BUFFERS_OFF | 0x00000201 | constants/card_info.inc |
| FONT_STATE_DISPLAY_MODE_OFF | 0x00000a01 | constants/card_info.inc |
| FONT_STATE_DISPLAY_ROW_COUNT_OFF | 0x00000a03 | constants/card_info.inc |
| FONT_STATE_OPTION_Y_ARRAY_OFF | 0x00000a04 | constants/card_info.inc |
| FONT_STATE_CHOICE_ORDINAL_OFF | 0x00000a14 | constants/card_info.inc |
| FONT_STATE_DISPLAY_MASTER_PACKED_OFF | 0x00000a17 | constants/card_info.inc |
| FONT_STATE_DISPLAY_PHASES_PACKED_OFF | 0x00000a18 | constants/card_info.inc |
| FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF | 0x00000a1b | constants/card_info.inc |
| FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF | 0x00000a1c | constants/card_info.inc |
| DUEL_CTX_LIST_CONTROL_2F53_OFF | 0x00002f53 | constants/duel_field.inc |
| DUEL_CTX_LIST_CONTROL_2F54_OFF | 0x00002f54 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | 0x00002f57 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | 0x00002f58 | constants/duel_field.inc |
| GSETTINGS_OFFSET | 0x00006c2c | constants/name_input.inc |
| DISPLAY_CTX_SLOT_DATA_MASK | 0x00007fff | constants/duel_field.inc |
| CARD_DESC_RENDER_PARAM | 0x00008008 | constants/card_info.inc |
| DEMO_CLEAR_BITS_16_9 | 0xfffe01ff | constants/demo_state.inc |

R1查重对当前source264的6606个.equ和13个.set共6619定义独立求值, 无失败. DISPLAY_CTX_SLOT_DATA_MASK只复用low15 payload掩码, 当前field的bit15为image flag; 不迁移旧定义中的player语义. FONT_TEXT_CHOICE_SELECTION_PACKED_OFF虽然同值A0D, 其text-base域与本段font+A0D不同, 新建当前base别名. DEMO_CLEAR_BITS_16_9按现有纯bit位清除行为复用.

### 新建23个address equate

| 目标 | 名称 | 文件 | 消费者角色 |
| --- | --- | --- | --- |
| 05000160 | BG_PALRAM_SLOT_11_BASE | constants/gba_mem.inc | BG palettebank11 base; current frame copies32bytes here; other text/scene paths share this bank. |
| 0600b0e0 | zone_card_list_frame_bg_tiles | constants/gba_mem.inc | BG destination for31 zone-card list frame tiles. |
| 0600bc00 | zone_card_list_prompt_bg_tiles | constants/gba_mem.inc | BG destination for the27x2 zone-card list prompt. |
| 06012c00 | shared_obj_text_tiles_12c00 | constants/gba_mem.inc | Shared OBJ text region at0x06012c00; current list writes the empty caption; general text also targets it. |
| 06013600 | zone_card_list_aux_obj_tiles_16x2_b | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x06013600; consumer geometry is recorded by R8. |
| 06013f80 | zone_card_list_square_cursor_obj_tiles | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x06013f80; consumer geometry is recorded by R8. |
| 06014f00 | zone_card_list_small_cursor_obj_tiles | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x06014f00; consumer geometry is recorded by R8. |
| 06014f80 | zone_card_list_ok_label_obj_tiles | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x06014f80; consumer geometry is recorded by R8. |
| 06015600 | zone_card_list_round_marker_obj_tiles | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x06015600; consumer geometry is recorded by R8. |
| 06015680 | zone_card_list_aux_obj_tiles_10x2_a | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x06015680; consumer geometry is recorded by R8. |
| 060157c0 | zone_card_list_scrollbar_obj_tiles | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x060157c0; consumer geometry is recorded by R8. |
| 06015e80 | zone_card_list_aux_obj_tiles_10x2_b | constants/gba_mem.inc | Reviewed zone-card list OBJ destination at0x06015e80; consumer geometry is recorded by R8. |
| 0988ad78 | zone_card_list_frame_bg_tile_data | constants/rom_data.inc | 31-tile BG frame atlas, eight columns with one unfilled atlas cell; palette11 source is copied directly by D08C2. |
| 0988b158 | zone_card_list_frame_palette | constants/rom_data.inc | ROM source of the32-byte zone-card list frame palette, copied to BG palettebank11 at0x05000160. |
| 0988bad0 | zone_card_list_ok_label_tile_data | constants/rom_data.inc | Red OK label. |
| 0988bbd0 | zone_card_list_zone_icon_tile_data | constants/rom_data.inc | Two source16x2 panels at988BBD0/+400 are assembled side by side at6013400/6013600, destination stride400. Colored outlined cells and zone-symbol glyphs are visible. |
| 0988c3f0 | zone_card_list_square_cursor_tile_data | constants/rom_data.inc | Red and white square cursor outline. |
| 0988c5f0 | zone_card_list_small_cursor_tile_data | constants/rom_data.inc | Blue small cursor outline. |
| 0988c6f0 | zone_card_list_scrollbar_tile_data | constants/rom_data.inc | Four partial-width white scrollbar rows, consumed from tile2BE by D0C7C proportional thumb geometry. |
| 0988c7f0 | zone_card_list_round_marker_tile_data | constants/rom_data.inc | Red and white rounded markers. |
| 0988c9f0 | zone_card_list_aux_tile_data_10x2_a | constants/rom_data.inc | Five16x16 auxiliary icons; no unproved game-effect attribution. |
| 0988cc70 | zone_card_list_aux_tile_data_10x2_b | constants/rom_data.inc | Five16x16 auxiliary icons; no unproved game-effect attribution. |
| 0988cef0 | zone_card_list_side_arrow_tile_data | constants/rom_data.inc | Two small horizontal side arrows. |

### 复用13个已有结构化ASM label

| 地址 | label | source |
| --- | --- | --- |
| 08000f40 | game_str_pointer_table | data/game-strings-pointer-table.s:25 |
| 09db9c10 | game_str_ja | data/game-strings-ja.s:12 |
| 09dbfce6 | game_str_ja_0817 | data/game-strings-ja.s:4295 |
| 09dbfcec | game_str_ja_0818 | data/game-strings-ja.s:4299 |
| 09dcab1e | game_str_en_0817 | data/game-strings-en.s:2472 |
| 09dcab22 | game_str_en_0818 | data/game-strings-en.s:2475 |
| 09dd63ee | game_str_de_0817 | data/game-strings-de.s:2473 |
| 09dd63f2 | game_str_de_0818 | data/game-strings-de.s:2476 |
| 09de276e | game_str_fr_0817 | data/game-strings-fr.s:2473 |
| 09de2772 | game_str_fr_0818 | data/game-strings-fr.s:2476 |
| 09deec0a | game_str_it_0817 | data/game-strings-it.s:2473 |
| 09deec0e | game_str_it_0818 | data/game-strings-it.s:2476 |
| 09e5f854 | font_jp_base_table | data/post-banlists-tables.s:47 |

其中YES/NO的10个直接文本目标需要新增native USER label, 其GNU定义复用现有data label; 不重复造equate或carve. 其余3个结构化目标保留现有USER.

### FUNC_RENAME

| 入口 | old | new | native indeg |
| --- | --- | --- | --- |
| 080cff50 | init_field_slot_tile_attrs | init_zone_card_detail_dialog | 2 |
| 080d0150 | render_card_list_oam_row_by_pack_column | render_zone_card_detail_pair_oam | 1 |
| 080d029c | render_card_list_oam_row_by_lp_init | tick_zone_card_detail_dialog | 1 |
| 080d03b0 | init_choice_label_vram_case1 | init_yes_no_choice_dialog | 2 |
| 080d04dc | render_jp_two_line_text_to_bg_vram | render_yes_no_choice_text_tiles | 2 |
| 080d05e4 | render_card_list_oam_row_by_pack_slot | render_yes_no_choice_cursor_oam | 1 |
| 080d0640 | render_card_list_oam_row_by_slot_nibble | tick_yes_no_choice_dialog | 1 |
| 080d0784 | check_zone_slot_attr_visible | should_hide_zone_list_card | 22 |
| 080d07cc | check_zone_anim_id_in_table | contains_zone_list_aux_slot | 1 |
| 080d08a4 | render_zone_card_detail_panel | render_zone_card_list_panel | 2 |
| 080d0c7c | render_zone_card_anim_oam_frame_alt | render_zone_card_list_scrollbar_oam | 1 |

### PLATE / EOL (R5)

20条PLATE=13当前完整重写+7受本轮改名影响的段外PLATE. 七条段外旧文均超过500字符, 按对应完整body压缩为ASCII且不超过500字符. 全文在[F17-Seg-5.plates.md](F17-Seg-5.plates.md).
- literal EOL178, instruction EOL1, 总199条ASCII注释. 唯一caller EOL位于080c7b8c, 用render_yes_no_choice_text_tiles现名.
- RenameKnownFunctions现有20tuple精确替换, 不append. CSV各11个name cell、temp renamed TXT11行, 其余列和body size保持.
- 保持所有已冻结Seg1..4 artifact和文档不变; 当前段脚本与registry承载受本轮改名影响的7处R5修订.

## carve计划 / disasm计划 / 5.1登记

carve=0, disasm=0, 5.1=0. 178源槽的data_at/data_containing及54目标现状均保留; 09dbfcec既有/dword不改型, 其他目标的null信息保持.

## 消费者证据 (R6)

- CFF50: input低15为reference_index, input bit16写font+A0D bit7. cache读取链ensure_card_id_cache_entry使用P1数据+10E0+4*reference_index. 高置信度.
- CFFD4: width23,height16; prompt nextY+3只写A04缓存, A03最终为ceil((nextY+52)/8). paired image tile编号为318和398. 高置信度.
- D029C与D0640二选一状态机: 前者左右切并返回ordinal; YES/NO上下切且A返回1-ordinal. YES/NO的B写result0/ordinal1/phase1、feedback1并当帧return1. 高置信度.
- D04DC三次render分别prompt、option0、option1; 缓存A04/A06, derived-base-1实际font+A03, 写ceil((final nextY+14)/8). D05DC EOL明确全部derived-base用途. 高置信度.
- D0784谓词返回1表示隐藏; record+24是player byte, 入口record_index在r2保留给get_zone_card_attribute_by_type. caseF见asm/03_equip_chain_hand.s:12082. 高置信度.
- D07CC表位于DuelCtx+2E00, count为2E40处u8; 比较完整32位input与零扩展u16项. D16E8传record_index并据返回值绘辅助marker. 高置信度.
- D08A4复制31个BG frame tiles和32B BG palette11, 使用27x2 prompt及28x2空列表文字buffer; setup参数为尺寸, 字体由语言/ctx独立选择. 高置信度.
- D0C7C只在q>5绘制比例scrollbar; controlled count取2F58 halfword bits12:5, 否则取entry count; 最右窗口右端224. partial白条图块和几何互证. 高置信度.

## R8图形与文本核验

- 正式R8: f17-seg5-r8-evidence-final-v2.json, 实际view f17-seg5-r8-assets-partial-v3.png. 11组资源逐ROM hash确认.
- BBD0源为两个16x2 tile panel; 用consumer写入方式拼成32x2. OBJbank2来自HUD 96B palette copy的985159C+40; cursor attr2=60选择bank0=985159C.
- BG frame palette源988B158, 32B写05000160. 0600F00A为BG tilemap, AOB_CARD_TILE_VRAM为shared dialog OBJ.
- YES/NO为master817/818, 六语言直接指针及Spanish deltas3AB0E/3AB0C精确核对. logical3E9映射master500, EN为There are no cards.

## 完整观察闭包与落地门禁

- Root full-before-final-v1绑定实际raw-v2: 244Fn/1403word/5082state/223target; Properties32714条instruction, 489显式PC均Main与Props实际InstructionAt; Tiny19373rows/2114edges/17346incoming.
- 完整继承Seg4 saved三树子集和全部244Fn body ROM SHA. 280 native ref holders/270 distinct来源均位于实际完整Fn body中. 82普通LAB保持.
- typed-edge source_primary仅8条, 来自8个原DEFAULT pointer. 3个USER /dword DATA不属于typed-edge, 原ref仍完整保留. 改名target指向的typed edges=0, 不造DEFAULT派生符号.
- SourcePlan另行冻结, 必须继承Seg4实际312 pins, 逐真实exporter AST计算新增GAS fallback; 原语不是完整native POST模型.
- Root独占JVM/Program/事务/保存/源码落地/asset export/build/ROM逐字节验收/progress/Git. ROM必须33554432B且SHA1=9689337d6aac1ce9699ab60aac73fc2cfdccad9b.

## 求助

none. 本执行器只完成静态方案, Program operations=0, build=0, Git=0.
