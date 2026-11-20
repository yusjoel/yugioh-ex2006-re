# Refine Proposal: F17-Seg-2 [080CCEB8..080CDF6C)

## 段测绘

- 范围[080CCEB8,080CDF6C), 4276 bytes. 按活动路线紧接Seg1, 不越界分析后段。
- 14函数, 173 word/173残留数据自动名, 84普通控制流LAB保留, raw0。
- 原ROM实际33554432 bytes, SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。
- 181条PC-relative LDR覆盖全部173 word, 113条高寄存器/BX均按原ROM bits解码, source/ROM逐单元一致。

| 入口 | 现名 | 拟名 | native incoming / distinct caller Fn |
| --- | --- | --- | --- |
| 080CCEB8 | init_choice_label_vram_case8 | init_coin_side_choice_dialog | 2 / 2 |
| 080CCFE4 | render_jp_two_line_text_to_bg_vram_alt | render_coin_side_choice_text_tiles | 2 / 2 |
| 080CD0DC | render_card_list_oam_row_by_cost_bar | render_coin_side_choice_cursor | 1 / 1 |
| 080CD138 | render_card_list_oam_row_by_lp_counter | tick_coin_side_choice_dialog | 1 / 1 |
| 080CD250 | init_field_bg_tile_vram_layout | init_dice_face_choice_dialog | 2 / 2 |
| 080CD33C | render_card_name_label_to_bg | render_dice_face_choice_text_tiles | 2 / 2 |
| 080CD454 | render_card_list_oam_row_by_single_slot | render_dice_face_choice_oam | 1 / 1 |
| 080CD5EC | render_card_list_oam_row_by_nibble_rotate | tick_dice_face_choice_dialog | 1 / 1 |
| 080CD870 | render_jp_label_row_with_tile_pos | render_message_dialog_text_tiles | 2 / 2 |
| 080CD94C | render_card_list_oam_row_by_flag_check | tick_message_dialog_acknowledgement | 1 / 1 |
| 080CD9A0 | init_card_palette_and_tile_vram | init_duel_phase_choice_dialog | 2 / 2 |
| 080CDA6C | render_jp_label_row_with_tile_count | render_duel_phase_choice_text_tiles | 2 / 2 |
| 080CDBA8 | render_card_list_oam_row_by_dual_slot | render_duel_phase_choice_oam | 1 / 1 |
| 080CDD70 | render_card_list_oam_row_by_lp_nibble | tick_duel_phase_choice_dialog | 1 / 1 |

## 数据块分类 (Rule 2/3)

本段ROM_INCBIN/.byte/.incbin均0, 因而disasm0/carve0/§5.1登记0。所有literal pool及对齐字节已按源与40824字节模块codeunit全图核对, 不把普通LAB当数据槽。

| 块 | ref-scan | 判定 | 证据 |
| --- | --- | --- | --- |
| 本段函数间raw集合为空 | 空集合 | 无R4/R7/§5.1动作 | static-inventory.raw_blocks=[]; Root完整Main codeunits |

段外图形0988A0F8..0988AD78位于asm/rom.s:365的[09867560,0988CF30)host, 不是本段函数间raw。只加地址符号并保持原类型, 不改变host。19个段外ROM目标的raw/THUMB|1全ROM字节扫描详见f17-seg2-ROM-target-refscan-final-v1.json; 已有结构化文本保持data标签, 不重复carve。

## 符号化计划 (R1/R2/R3)

- 完整逐槽三方证据见[F17-Seg-2.slots.md](F17-Seg-2.slots.md)和output/refine-run-20261120-f17/f17-seg2-semantic-primitives-v2.json。
- EQ_SLOTS=97, REF_SLOTS=76(62 ADD +14精确保留), RENAME_SLOTS=0。173个literal均建立Global USER primary, 173 literal EOL及4 instruction EOL全ASCII。
- 新target USER=27, 既有target USER primary保留8; 新USER label总200, 另14既有Function仅改名。214个primary变化地址已全部冻结。
- EQ只绑定data operand0。REF_ADD只在literal源operand0增USER DATA到精确target; 其他引用全保留。REF_PRESERVE不重建既有引用, 保留其source/type/operand/primary。
- 全部原类型、Function body/signature/参数/返回存储、TMode、指令流、其他symbol/namespace及现存注释保持。默认自动名通过USER primary取代, 不显式删symbol。

### EQ_SLOTS: 复用与新增

| 类型 | 名称 | 值 | GNU文件 |
| --- | --- | --- | --- |
| 复用 | DEMO_CLEAR_BITS_16_9 | 0xfffe01ff | constants/demo_state.inc |
| 复用 | DUEL_FIELD_CURSOR_STATE_OFF | 0x00001cf4 | constants/ewram.inc |
| 复用 | FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF | 0x00000a1c | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF | 0x00000a1b | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_MASTER_PACKED_OFF | 0x00000a17 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_MODE_OFF | 0x00000a01 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_PHASES_PACKED_OFF | 0x00000a18 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_ROW_COUNT_OFF | 0x00000a03 | constants/card_info.inc |
| 复用 | FONT_STATE_SELECTION_INDEX_CLEAR_MASK | 0xfffff00f | constants/card_info.inc |
| 复用 | FONT_STATE_SELECTION_INDEX_OFF | 0x00000a0e | constants/card_info.inc |
| 复用 | GSETTINGS_OFFSET | 0x00006c2c | constants/name_input.inc |
| 新建 | COIN_CHOICE_HEADS_ES_DELTA | 0x0003a910 | constants/card_info.inc |
| 新建 | COIN_CHOICE_TAILS_ES_DELTA | 0x0003a90e | constants/card_info.inc |
| 新建 | DICE_CHOICE_FIRST_FACE_TILE | 0x0000029e | constants/card_info.inc |
| 新建 | DICE_CHOICE_FIRST_RESULT_MARKER_TILE | 0x0000035a | constants/card_info.inc |
| 新建 | FONT_STATE_CHOICE_ENABLE_BITS_OFF | 0x00000a02 | constants/card_info.inc |
| 新建 | FONT_STATE_CHOICE_ORDINAL_OFF | 0x00000a14 | constants/card_info.inc |
| 新建 | FONT_STATE_COIN_HEADS_TEXT_OFF | 0x00000201 | constants/card_info.inc |
| 新建 | FONT_STATE_COMPLETED_DICE_CHOICES_OFF | 0x00000a08 | constants/card_info.inc |
| 新建 | FONT_STATE_FIRST_DICE_CHOICE_OFF | 0x00000a0a | constants/card_info.inc |
| 新建 | FONT_STATE_OPTION_Y_ARRAY_OFF | 0x00000a04 | constants/card_info.inc |
| 新建 | FONT_STATE_REQUIRED_DICE_CHOICES_OFF | 0x00000a06 | constants/card_info.inc |
| 新建 | FONT_TEXT_CHOICE_ENABLE_BITS_OFF | 0x00000a01 | constants/card_info.inc |
| 新建 | FONT_TEXT_CHOICE_SELECTION_PACKED_OFF | 0x00000a0d | constants/card_info.inc |
| 新建 | FONT_TEXT_MASTER_PACKED_HI_OFF | 0x00000a17 | constants/card_info.inc |
| 新建 | FONT_TEXT_MASTER_PACKED_LO_OFF | 0x00000a16 | constants/card_info.inc |
| 新建 | FONT_TEXT_ROW_COUNT_OFF | 0x00000a02 | constants/card_info.inc |
| 新建 | FONT_TEXT_OPTION_Y_ARRAY_OFF | 0x00000a03 | constants/card_info.inc |

0xA01/A02/A03/A16/A17随基址变化具有不同字段意义。text base=gFontState+1, 因此本段新增FONT_TEXT_*偏移, 不套用font-base字段名。CD938只写font+A04缓存endY-1, 每次都写; CD444/CDBA0则同一word兼供font-base rowcount和text-base option-Y, 采用双用途EOL。

同值既有alias排查覆盖immutable constants/*.inc全部6569定义并成功求值。COIN_CHOICE_TAILS_ES_DELTA虽等于OPP_CARD_NAME_STR_OFF_ES_NULL, 后者基于JA row0327, 本槽基于JA row0323, 不复用其对象名。所有17新numeric在完整GlobalEQ2569及static37185中均不存在。

### REF_SLOTS: 目标与GNU定义

| target | label | GNU动作 | 文件 |
| --- | --- | --- | --- |
| 02000000 | EWRAM_BASE | REUSE_EXISTING_EQU / PRESERVE_EXISTING_USER_PRIMARY | constants/gba_mem.inc |
| 02006ED0 | gFontJpCtx | REUSE_EXISTING_EQU / PRESERVE_EXISTING_USER_PRIMARY | constants/ewram.inc |
| 0201C4E0 | gP1LifePoints | REUSE_EXISTING_EQU / PRESERVE_EXISTING_USER_PRIMARY | constants/ewram.inc |
| 0201F440 | gFontState | REUSE_EXISTING_EQU / PRESERVE_EXISTING_USER_PRIMARY | constants/ewram.inc |
| 0201F441 | gFontDisplayTextBuffer | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/ewram.inc |
| 0201F841 | gCoinChoiceTailsTextBuffer | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/ewram.inc |
| 0201FE42 | gFontDisplayChoiceEnableBits | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/ewram.inc |
| 0201FE4E | gFontDisplayChoiceSelectionPacked | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/ewram.inc |
| 03000040 | gPrng | REUSE_EXISTING_EQU / PRESERVE_EXISTING_USER_PRIMARY | constants/iwram.inc |
| 05000260 | OBJ_PALRAM_SLOT_3 | REUSE_EXISTING_EQU / PRESERVE_EXISTING_USER_PRIMARY | constants/gba_mem.inc |
| 050002C0 | phase_choice_obj_palette_ram | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/gba_mem.inc |
| 06010C00 | choice_cursor_obj_tile | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/gba_mem.inc |
| 06013000 | phase_choice_obj_tiles | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/gba_mem.inc |
| 06014000 | AOB_CARD_TILE_VRAM | REUSE_EXISTING_EQU / PRESERVE_EXISTING_USER_PRIMARY | constants/gba_mem.inc |
| 060153C0 | dice_choice_face_obj_tiles | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/gba_mem.inc |
| 06016B40 | dice_choice_marker_obj_tiles | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/gba_mem.inc |
| 0988A0F8 | phase_choice_icon_tile_data | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 0988A7B8 | phase_choice_icon_palette | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 0988A7D8 | dice_choice_face_tile_data | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 0988AAD8 | dice_choice_face_palette | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 0988AAF8 | phase_choice_cursor_corner_tile | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 0988AB18 | coin_choice_cursor_arrow_tile | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 0988AB58 | dice_choice_first_result_marker_tiles | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 0988AD58 | dice_choice_cursor_corner_tile | NEW_ADDRESS_EQU / CREATE_GLOBAL_USER_PRIMARY | constants/rom_data.inc |
| 09DBD7CC | game_str_ja_0322 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-ja.s |
| 09DBD7D4 | game_str_ja_0323 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-ja.s |
| 09DC882A | game_str_en_0322 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-en.s |
| 09DC8830 | game_str_en_0323 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-en.s |
| 09DD3CEC | game_str_de_0322 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-de.s |
| 09DD3CF2 | game_str_de_0323 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-de.s |
| 09DDFFC8 | game_str_fr_0322 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-fr.s |
| 09DDFFCE | game_str_fr_0323 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-fr.s |
| 09DEC2C6 | game_str_it_0322 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-it.s |
| 09DEC2CC | game_str_it_0323 | REUSE_EXISTING_ASM_LABEL / CREATE_GLOBAL_USER_PRIMARY | data/game-strings-it.s |
| 09E5F854 | font_jp_base_table | REUSE_EXISTING_ASM_LABEL / PRESERVE_EXISTING_USER_PRIMARY | data/post-banlists-tables.s |

17新address equates全无同值现存alias, 与17新numeric合计34 GNU定义。10个Heads/Tails文本标签及font_jp_base_table复用现有结构化源定义, 不重复新增equate。ES Heads/Tails仍保留JP base+delta两槽形态, 精确目标为09DF80DC/09DF80E2, 不合并成pointer。

### FUNC_RENAME / PLATE (R5)

上述14函数均有原ROM、消费者及R8证据。新名分别表达初始化、文本栅格、OAM或输入tick职责; 不把显示mode编号解释成第几项、不把LP结构内结果字段解释成生命值。

14个段内PLATE完整改为ASCII; 080D03B0仅把一次旧名init_choice_label_vram_case8替换为init_coin_side_choice_dialog, 其他文字不动。15份before/full Function DTO及after文本见[F17-Seg-2.plates.md](F17-Seg-2.plates.md)。签名只作为文档说明, 不设置native签名。

## R5 caller EOL精确替换

完整扫描229函数全部PLATE和eol_comments以及module_comments, 命中5个独立注释: D03B0 PLATE1处和下列4处caller EOL。注释总192=15 PLATE+173 literal EOL+4 instruction EOL。四PC均已被完整Main/Props实际采集, 地址范围不变。

| PC | EOL before | EOL after | source |
| --- | --- | --- | --- |
| 080C7B68 | Display modes0,12,13: call render_jp_label_row_with_tile_pos. | Display modes0,12,13: call render_message_dialog_text_tiles. | asm/16_duelfield_zone.s:13687 |
| 080C7B80 | Display modes4: call render_jp_label_row_with_tile_count. | Display modes4: call render_duel_phase_choice_text_tiles. | asm/16_duelfield_zone.s:13699 |
| 080C7B92 | Display modes8: call render_jp_two_line_text_to_bg_vram_alt. | Display modes8: call render_coin_side_choice_text_tiles. | asm/16_duelfield_zone.s:13708 |
| 080C7B98 | Display modes9: call render_card_name_label_to_bg. | Display modes9: call render_dice_face_choice_text_tiles. | asm/16_duelfield_zone.s:13711 |

AnnotateDuelFieldZoneInfo.py实际不可变源不含这4tuple。保留其现状和Seg1已修11tuple; 保留旧RefineF16Seg7历史及其contract/hash。4处native EOL由新RefineF17Seg2精确before/after执行, 导出同步至asm16, 不新增legacy registry。

## carve / disasm / §5.1

R7=0, R4=0, §5.1=0。没有新增类型、数据结构或THUMB块。0988AAF8现有/string length10虽承载cursor像素, 仍精确保留该类型; 图形解释通过R8证据完成。

## 消费者证据 (R6)

| 对象 | 精确证据 | 结论 | 置信度 |
| --- | --- | --- | --- |
| coin初始化 | asm/17_duelfield_pack_frame.s:2092; CCEBA..CCF16及各语言row0322/0323 data定义 | 清0x4000 bytes, 加载1tile箭头, 本地化Heads/Tails, mode8 | high |
| dice初始化 | asm/17_duelfield_pack_frame.s:2572; CD250..CD2F4 | r0高16提供face bits1..6, 低16 required count; OBJ3 palette及2x12/4x4 tiles | high |
| phase初始化 | asm/17_duelfield_pack_frame.s:3538; CD9A0..CDA30 | r0低8 phase bits0..5; 六phase图标, OBJ6 palette, mode4 | high |
| byte清零单位 | asm/21_font_title_scene.s:1934; F4E74..F4E96原ROM | r1 byte_count每次减2, 因而0x4000不是halfword count | high |
| tile几何 | asm/21_font_title_scene.s:7623; F74D4..F7524 | r2 tile宽*32 bytes, dest每行+0x400, src连续 | high |
| message Y缓存 | asm/17_duelfield_pack_frame.s:3430; CD8D8..CD91A | text+A03=font+A04; Y缓存始终写, rowcount master0才写 | high |
| dice确认 | CD70C..CD71A, CD782..CD79A; 逐PC source行见slots | 比较saved_face与ordinal+1; 输出精确按saved/current两个shift, 0 sentinel参与 | high |
| input结果 | CD1AE..CD1D6, CD782..CD7B4, CDE88..CDF0C | coin写1-ordinal; dice写face bitmask; phase A写selected phase/B读当前phase | high |
| 文字nextY ABI | asm/16_duelfield_zone.s中080C76C0及Root full Function DTO | r0返回next-line Y, 并非tile count; 本段目的地址06014000在OBJ区域 | high |

所有173槽均附source file:line、literal消费者PC、ROM bytes及完整native before, 无未核准语义。sync_state_and_init_sprite保留既有名称, 本段仅记录反馈请求调用及传入code。

## R8 图形核验

executor与Root均已用view_image查看同一冻结PNG。上排六图标明确为DP/SP/M1/BP/M2/EP, 中排为骰面1..6, 其后32x32首选角标。三个cursor单tile以索引灰阶核形状, 不声明runtime palette唯一。实际phase palette0988A7B8与dice palette0988AAD8来自当前消费者。

PNG: output/refine-run-20261120-f17/f17-seg2-r8-contact-sheet-partial-v1.png, 19266 bytes, SHA256 4d87147b31699efa4b01eaf5ed45cc70faba27e98800af7ff0a16d220d1ce8b9。

## 完整native before及SourcePlan约束

- active BEFORE2: root-seg2-full-before-final-v2.json, Main229Fn/1403word/4127slots/223targets/63namedEQ; Props29055 instructions/383 explicit PC; Tiny18373 rows/16206 incoming/2083 typed edges。
- 353引用holders对应327真实源PC, 加84 DEFAULT LAB去重为383已核getInstructionAt的PC; 229完整Function覆盖module133及实际caller/callee并集。
- 84 DEFAULT种子全为Global LAB, 名称/ID/namespace保持。2083条typed edges指向214变primary目标的边为0, 无prospective odd DEFAULT。
- 全局before IDs实际84226=37185static+47041dynamic, maxstatic40123; Python lossless保留int64元数据。
- Root独占落地及模型。SourcePlan须在review PASS后统一封装: registry15替换0追加, CSV只改14个name cell; 其他列和四份duplicate inventory保持。
- before源锚为seg2-source249/及六份独立不可变data源copies; 不绑定将变化live ASM/constants/registry/CSV为STATIC_FROZEN。

## 求助

none。

## Executor Report: F17-Seg-2

- EQ=97 REF=76(ADD62/PRESERVE14) RENAME=0 FUNC_RENAME=14 PLATE=15; instruction EOL=4, comments total=192。
- carve=0 disasm=0 §5.1=0; 新numeric17/address17 GNU合计34。
- proposal: doc/dev/refine/F17-Seg-2.proposal.md。
- 本executor未写Program、生产Script、源ASM/constants、活动进度, 未build或Git。
