# Refine Proposal: F17-Seg-3 [080CDF6C..080CEDD0)

## 段测绘

- 2026-11-26从HEAD ed504183续接。范围3684B；9Function、149word/149数据自动名；166条PC-relative LDR覆盖149槽，80条高寄存器按ROM解码。
- 76普通Global LAB及9处2B零对齐保持。原始ROM_INCBIN/.byte集合为空。源单元连续覆盖3684B并逐字节等原ROM。
- 原ROM33554432B，SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。

| entry | old | proposed | native incoming | distinct caller Fn |
| --- | --- | --- | ---: | ---: |
| 080cdf6c | find_next_occupied_slot_in_main_list | find_next_unselected_attribute | 2 | 1 |
| 080cdff4 | find_next_occupied_slot_in_secondary_list | find_previous_unselected_attribute | 1 | 1 |
| 080ce078 | init_card_info_display_with_jp_label | init_attribute_choice_dialog | 2 | 2 |
| 080ce218 | render_card_label_text_to_bg | render_attribute_choice_text_tiles | 2 | 2 |
| 080ce2f4 | render_card_list_oam_row_by_type_icon | render_attribute_choice_oam | 1 | 1 |
| 080ce428 | render_card_list_oam_row_by_slot_advance | tick_attribute_choice_dialog | 1 | 1 |
| 080ce7f0 | zero_fill_card_label_vram_if_ready | init_effect_option_dialog_text | 2 | 2 |
| 080cea50 | render_card_entry_jp_labels_to_bg | render_effect_option_dialog_text_tiles | 2 | 2 |
| 080ced0c | render_card_list_oam_row_by_cursor_slot | render_effect_option_dialog_cursor | 1 | 1 |

## 数据块分类 (Rule 2/3)

| block | ref-scan | classification | evidence |
| --- | --- | --- | --- |
| 本段raw集合为空 | 空集合 | R4=0/R7=0/section5.1=0 | static-inventory.raw_blocks=[]; Root40824个byte/codeunit全图 |

8个段外ROM目标为既有字体、字符串、属性图及cursor资源，非本段函数间raw；全ROM raw/THUMB|1命中全部记录于 `f17-seg3-ROM-target-refscan-final-v1.json`。其host/type/bytes保持，不新增carve。

## 符号化计划 (R1/R2/R3)

- 77EQ/60REF_ADD/12REF_PRESERVE，149源槽USER primary与149槽ASCII EOL。3新target USER、21既有target USER保持；共152新USER label、9旧Function只rename，161处primary变化。
- [F17-Seg-3.slots.md](F17-Seg-3.slots.md)逐槽列address/value/expression/label/EOL/consumer；完整精确BEFORE与引用字段在 `output/refine-run-20261120-f17/f17-seg3-semantic-primitives-v2.json`。
- EQ只绑定data operand0；REF_ADD只在当前literal新增USER DATA operand0；REF_PRESERVE不重建旧引用，保留source/type/operand/primary。
- 其他symbol/namespace、Function body/ABI/return/parameters、类型、TMode、flow/override及未批准comments保持。

### EQ_SLOTS: 复用与新增

| action | constant | value | GNU source |
| --- | --- | --- | --- |
| 复用 | DEMO_CLEAR_BITS_16_9 | 0xfffe01ff | constants/demo_state.inc |
| 复用 | FONT_STATE_CHOICE_ORDINAL_OFF | 0x00000a14 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF | 0x00000a1c | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF | 0x00000a1b | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_MASTER_PACKED_OFF | 0x00000a17 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_MODE_OFF | 0x00000a01 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_PHASES_PACKED_OFF | 0x00000a18 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_ROW_COUNT_OFF | 0x00000a03 | constants/card_info.inc |
| 复用 | FONT_STATE_OPTION_Y_ARRAY_OFF | 0x00000a04 | constants/card_info.inc |
| 复用 | FONT_STATE_SELECTION_INDEX_CLEAR_MASK | 0xfffff00f | constants/card_info.inc |
| 复用 | FONT_STATE_SELECTION_INDEX_OFF | 0x00000a0e | constants/card_info.inc |
| 复用 | FONT_TEXT_MASTER_PACKED_HI_OFF | 0x00000a17 | constants/card_info.inc |
| 复用 | FONT_TEXT_MASTER_PACKED_LO_OFF | 0x00000a16 | constants/card_info.inc |
| 复用 | FONT_TEXT_OPTION_Y_ARRAY_OFF | 0x00000a03 | constants/card_info.inc |
| 复用 | GSETTINGS_OFFSET | 0x00006c2c | constants/name_input.inc |
| 复用 | FONT_TEXT_ROW_COUNT_OFF | 0x00000a02 | constants/card_info.inc |
| 新增 | ATTRIBUTE_NAME_FIRST_STRING_ID | 0x00000213 | constants/card_info.inc |
| 新增 | FONT_STATE_DIALOG_TEXT_ROWS_OFF | 0x00000a02 | constants/card_info.inc |
| 新增 | FONT_STATE_OPTION_TEXT_BUFFERS_OFF | 0x00000201 | constants/card_info.inc |
| 新增 | FONT_STATE_REQUIRED_ATTRIBUTE_CHOICES_OFF | 0x00000a02 | constants/card_info.inc |
| 新增 | FONT_STATE_SELECTED_ATTRIBUTES_OFF | 0x00000a06 | constants/card_info.inc |
| 新增 | FONT_STATE_SELECTED_OPTION_ROWS_OFF | 0x00000a16 | constants/card_info.inc |

6590个现有constant定义从immutable source254逐个求值，失败0。16个numeric复用，6个新numeric全局名字不存在；同值既有别名与不可替代理由见原语。font/text基址差1及各mode覆盖逐槽区分。

### REF_SLOTS: USER目标/GNU定义

| target | label | native action | GNU action | GNU source |
| --- | --- | --- | --- | --- |
| 02000000 | EWRAM_BASE | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 02006ed0 | gFontJpCtx | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201c4e0 | gP1LifePoints | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201e4f0 | gEquipEffectZoneBase | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201f440 | gFontState | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201f441 | gFontDisplayTextBuffer | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201f641 | gFontDialogOptionTextBuffers | CREATE_GLOBAL_USER_PRIMARY | NEW_ADDRESS_EQU | constants/ewram.inc |
| 0201fe4e | gFontDisplayChoiceSelectionPacked | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201fe54 | gFontDisplayChoiceOrdinal | CREATE_GLOBAL_USER_PRIMARY | NEW_ADDRESS_EQU | constants/ewram.inc |
| 03000040 | gPrng | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/iwram.inc |
| 05000260 | OBJ_PALRAM_SLOT_3 | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 05000280 | OBJ_PALRAM_SLOT_4 | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06010c00 | choice_cursor_obj_tile | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06013000 | phase_choice_obj_tiles | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06013800 | VIJA_INTRO_TILE_VRAM | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06014000 | AOB_CARD_TILE_VRAM | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 08000f40 | game_str_pointer_table | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_ASM_LABEL | data/game-strings-pointer-table.s |
| 0984de8c | card_attribute_icon_tiles | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/rom_data.inc |
| 0984e30c | card_attribute_icon_palettes | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/rom_data.inc |
| 09850c5c | duel_field_shared_obj_palette | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/rom_data.inc |
| 0988ab18 | coin_choice_cursor_arrow_tile | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/rom_data.inc |
| 0988ab38 | effect_option_scroll_up_tile | CREATE_GLOBAL_USER_PRIMARY | NEW_ADDRESS_EQU | constants/rom_data.inc |
| 09db9c10 | game_str_ja | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_ASM_LABEL | data/game-strings-ja.s |
| 09e5f854 | font_jp_base_table | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_ASM_LABEL | data/post-banlists-tables.s |

### RENAME_SLOTS / FUNC_RENAME / PLATE

纯RENAME_SLOTS=0；9函数改名。9段内PLATE及1外部PLATE、2 caller EOL见[F17-Seg-3.plates.md](F17-Seg-3.plates.md)。共10PLATE+149literalEOL+2callerEOL=161条ASCII。外部CF3B0仅把旧函数名替换成现名，原stat描述及其他字段保持。

## carve 计划 (R7)

无；rom.s不变。3新target label不新建data单元，不改变既有type。

## disasm 计划 (R4)

无；9个Function完整body、所有指令与override保持。

## 新增 constants / 全局

- constants/card_info.inc: 6numeric；constants/ewram.inc: 2address；constants/rom_data.inc: 1address，共9 GNU定义。
- gFontDialogOptionTextBuffers=0201F641，gFontDisplayChoiceOrdinal=0201FE54，effect_option_scroll_up_tile=0988AB38。
- 其余21 target primary复用；3既有structured data标签有独立只读副本，旧same-address模式名字保持，当前mode复用由EOL说明。

## section5.1 登记

空集合。

## 消费者证据 (R6)

| fact | evidence | confidence |
| --- | --- | --- | --- |
| 两搜索共用eligible bitmap和selected list，分别前后扫描 | asm/17_duelfield_pack_frame.s:4305 @ 080cdf80; asm/17_duelfield_pack_frame.s:4323 @ 080cdfa4; asm/17_duelfield_pack_frame.s:4392 @ 080ce020; asm/17_duelfield_pack_frame.s:4397 @ 080ce02a | high |
| initializer low16是required count，高16右移1是eligibility | asm/17_duelfield_pack_frame.s:4443 @ 080ce07a; asm/17_duelfield_pack_frame.s:4468 @ 080ce0ae; asm/17_duelfield_pack_frame.s:4494 @ 080ce0de | high |
| ordinal+逻辑ID213经remap/6语言表取LIGHT至WIND | asm/17_duelfield_pack_frame.s:4570 @ 080ce17c; asm/17_duelfield_pack_frame.s:4573 @ 080ce182; asm/17_duelfield_pack_frame.s:4586 @ 080ce19e | high |
| 无参共享消息及textbase偏移Y缓存 | asm/17_duelfield_pack_frame.s:4689 @ 080ce26c; asm/17_duelfield_pack_frame.s:4695 @ 080ce278; asm/17_duelfield_pack_frame.s:4700 @ 080ce284; asm/17_duelfield_pack_frame.s:4732 @ 080ce2c2 | high |
| A先增count再存选中ID，结果bitmap左移1 | asm/17_duelfield_pack_frame.s:5063 @ 080ce538; asm/17_duelfield_pack_frame.s:5092 @ 080ce574; asm/17_duelfield_pack_frame.s:5123 @ 080ce5ae; asm/17_duelfield_pack_frame.s:5124 @ 080ce5b0 | high |
| 4个effect descriptor在base+10+4*i，13bitID/bit6开关 | asm/17_duelfield_pack_frame.s:5452 @ 080ce836; asm/17_duelfield_pack_frame.s:5454 @ 080ce83a; asm/17_duelfield_pack_frame.s:5463 @ 080ce84e; asm/17_duelfield_pack_frame.s:5556 @ 080ce908 | high |
| 4个512B缓存和测量超过16rows的split选择 | asm/17_duelfield_pack_frame.s:5479 @ 080ce86c; asm/17_duelfield_pack_frame.s:5483 @ 080ce874; asm/17_duelfield_pack_frame.s:5627 @ 080ce994; asm/17_duelfield_pack_frame.s:5655 @ 080ce9c8 | high |
| 普通逐项与split选中项布局、Y缓存/高度 | asm/17_duelfield_pack_frame.s:5813 @ 080ceafe; asm/17_duelfield_pack_frame.s:5823 @ 080ceb12; asm/17_duelfield_pack_frame.s:6006 @ 080cec74; asm/17_duelfield_pack_frame.s:6015 @ 080cec86 | high |

callee证据: asm/16_duelfield_zone.s:13089说明localized renderer及measure-only栈参数；asm/21_font_title_scene.s:7623说明tile_2d_row_copy宽高及0x400行步进。clear0x4000/copy0x20为byte数，所有0601xxxx属于OBJ区域。

## R8 图形核验

已用view_image读取 `f17-seg3-r8-contact-sheet-partial-v1.png`，六16x16属性依次LIGHT/DARK/WATER/FIRE/EARTH/WIND，与palette32B步进及213+ordinal文本相符。0988AB38为向上三角、0988AB18为向右三角；两cursor仅按灰阶索引判形状，本段不加载其runtime palette，未声称palette已知。精确source行号与图像hash见R8 v2。

## 完整原生闭包与落地约束 (R9)

- Root当前FINAL: 232完整Fn、1403word、4445state、223target、40824module bytes；Props29215指令及271真实InstructionAt；Tiny18719rows/2092typed edges/16795incoming。精确nullable schema保持。
- 76Global LAB metadata保持；指向161变化primary的typed边0，但12typed源槽source_primary必须同步；类型与拓扑保持，无DEFAULT派生重命名。
- 当前独立global getter: static37385/dynamic46841/total84226/max40323；152新USER ID由实际runtime绑定。
- 独立review PASS后才由Root生产与执行；真实完整POST与同Program强制回滚通过后唯一保存，再新进程和独立Java三树后验。
- SourcePlan继承Seg2实际PINS_PASS的282tuple；registry只替换10旧tuple/0追加，CSV只改9个name cell。2条caller EOL由新Seg3脚本执行；旧Refine与Annotate历史脚本保持。
- Root after-save才全范围export/mode/pins/split/49assets/build，33554432B整ROM逐字节相等后更新进度并提交。
- before source254、DB15与3份structured只读副本已有备份；当前语义阶段Program操作/build/Git均0。

## 求助

无。所有语义证据high；本proposal不自评。独立review.md由reviewer写，实际落地/进度/Git由Root负责。

## C12 v2 基址与计数订正

CE2F0精确复用FONT_TEXT_ROW_COUNT_OFF(A02)：textbase+A02=font+A03，写ceil((nextY+56)/8)。FONT_STATE_DIALOG_TEXT_ROWS_OFF只供effect的CE9FC/CECEC。CECD8保留单槽并明确text+A17=font+A18高bit、font+A17低7bit双用途。effect+A0E计数为nonempty strings，独立于bit6 enable；后续测量/绘制才按bit6过滤。v1原语及三正式doc已归档，v2绑定Root Main-v2/Props-v1/Tiny-v1与46name scope，实际value和77EQ/60ADD/12PRESERVE数量保持。
