# Refine Proposal: F17-Seg-4 [080CEDD0..080CFF50)

## 段测绘

- 2026-11-26从Seg3提交40f64e29续接，严格地址序。范围4480B；12Function、180word/180数据自动名；185条PC-relative LDR覆盖180槽，71条高寄存器按ROM原码解码。
- 110普通Global LAB保持。24处2B零对齐共48B保持；原始ROM_INCBIN/.byte集合为空。源单元连续覆盖4480B并逐字节等原ROM。
- 原ROM33554432B，SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b。

| entry | old | proposed | native incoming | distinct caller Fn |
| --- | --- | --- | ---: | ---: |
| 080cedd0 | render_card_list_oam_row_by_jp_type | tick_effect_option_dialog | 1 | 1 |
| 080cf25c | render_card_numeric_stat_to_bg | render_number_choice_value_tiles | 2 | 2 |
| 080cf330 | init_card_stat_tile_and_scroll | init_number_choice_dialog | 2 | 2 |
| 080cf3b0 | render_card_stat_label_with_value | render_number_choice_prompt_tiles | 2 | 2 |
| 080cf490 | render_card_list_oam_row_by_anim_frame | render_number_choice_value_oam | 1 | 1 |
| 080cf52c | render_card_list_oam_row_by_stat_display | tick_number_choice_dialog | 1 | 1 |
| 080cf6d8 | find_next_occupied_slot_forward | find_next_enabled_monster_race | 1 | 1 |
| 080cf754 | find_next_occupied_slot_backward | find_previous_enabled_monster_race | 2 | 1 |
| 080cf7d4 | render_card_stat_tiles_to_vram | init_monster_race_choice_dialog | 2 | 2 |
| 080cf9f4 | render_card_name_jp_to_bg_tile_vram | render_monster_race_choice_prompt_tiles | 2 | 2 |
| 080cfad0 | render_card_list_oam_row_by_rarity_flag | render_monster_race_choice_oam | 1 | 1 |
| 080cfbdc | render_card_list_oam_row_by_stat_state | tick_monster_race_choice_dialog | 1 | 1 |

## 数据块分类 (Rule 2/3)

| block | ref-scan | classification | evidence |
| --- | --- | --- | --- |
| 本段raw集合为空 | 空集合 | R4=0/R7=0/section5.1=0 | static inventory.raw_blocks=[]; Root完整40824字节/module codeunit |

raw0不替代段外table核验。12Function入口的even/THUMB|1全ROM字节命中均0，见 `f17-seg4-function-pointer-refscan-final-v1.json`，无新函数指针表候选。7个段外ROM目标另有完整raw/thumb扫描，均为既有文本/字体/图块资源，非本段函数间raw；其host/type/bytes保持，不生成carve。

## 符号化计划 (R1/R2/R3)

- 103EQ、58REF_ADD、19REF_PRESERVE。180源槽USER与180槽EOL；共享OBJ文本区06012800新增1 USER，21既有target USER保持。共181新USER，12既有Function只rename，193处primary变化。
- [F17-Seg-4.slots.md](F17-Seg-4.slots.md)逐条列值、表达式、label、EOL和消费者。完整before/refs/namespace等字段绑定 `f17-seg4-semantic-primitives-v1.json`。
- EQ只data operand0；REF_ADD只当前源槽USER DATA operand0；REF_PRESERVE不重建旧引用。所有原dtype、其他符号、namespace、TMode、instruction/flow override、Function body/ABI/参数/返回存储保持。

### EQ_SLOTS: 复用与新增

| action | constant | value | GNU source |
| --- | --- | --- | --- |
| 复用 | DEMO_CLEAR_BITS_16_9 | 0xfffe01ff | constants/demo_state.inc |
| 复用 | FONT_STATE_CHOICE_ORDINAL_OFF | 0x00000a14 | constants/card_info.inc |
| 复用 | FONT_STATE_DIALOG_TEXT_ROWS_OFF | 0x00000a02 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF | 0x00000a1c | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF | 0x00000a1b | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_MASTER_PACKED_OFF | 0x00000a17 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_MODE_OFF | 0x00000a01 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_PHASES_PACKED_OFF | 0x00000a18 | constants/card_info.inc |
| 复用 | FONT_STATE_DISPLAY_ROW_COUNT_OFF | 0x00000a03 | constants/card_info.inc |
| 复用 | FONT_STATE_OPTION_TEXT_BUFFERS_OFF | 0x00000201 | constants/card_info.inc |
| 复用 | FONT_STATE_OPTION_Y_ARRAY_OFF | 0x00000a04 | constants/card_info.inc |
| 复用 | FONT_STATE_SELECTED_OPTION_ROWS_OFF | 0x00000a16 | constants/card_info.inc |
| 复用 | FONT_STATE_SELECTION_INDEX_CLEAR_MASK | 0xfffff00f | constants/card_info.inc |
| 复用 | FONT_STATE_SELECTION_INDEX_OFF | 0x00000a0e | constants/card_info.inc |
| 复用 | FONT_TEXT_MASTER_PACKED_HI_OFF | 0x00000a17 | constants/card_info.inc |
| 复用 | FONT_TEXT_MASTER_PACKED_LO_OFF | 0x00000a16 | constants/card_info.inc |
| 复用 | FONT_TEXT_OPTION_Y_ARRAY_OFF | 0x00000a03 | constants/card_info.inc |
| 复用 | FONT_TEXT_ROW_COUNT_OFF | 0x00000a02 | constants/card_info.inc |
| 复用 | GSETTINGS_OFFSET | 0x00006c2c | constants/name_input.inc |
| 新增 | EFFECT_OPTION_INDEX_U16_MASK | 0x0000ffff | constants/card_info.inc |
| 新增 | FONT_STATE_NUMBER_CHOICE_MINIMUM_OFF | 0x00000a06 | constants/card_info.inc |
| 新增 | MONSTER_RACE_NAME_FIRST_STRING_ID | 0x000001f5 | constants/card_info.inc |
| 新增 | NUMBER_BUFFER_FORMAT_ID_OFF | 0x00000809 | constants/card_info.inc |
| 新增 | NUMBER_BUFFER_MINIMUM_OFF | 0x00000805 | constants/card_info.inc |
| 新增 | NUMBER_BUFFER_SELECTION_PACKED_OFF | 0x0000080d | constants/card_info.inc |

6599个现有constant定义从immutable source259全量求值，失败0。19numeric复用、6numeric新增。新名字在当前GlobalEQ2592及static37537中不存在；同值旧对象和不可替代理由均逐项留痕。805/809/80D以font+201为base，与font-base字段分开。textbase=font+1时A02/A03/A16/A17的字段对象精确区分。

### REF_SLOTS: target与GNU来源

| target | label | native action | GNU action | GNU source |
| --- | --- | --- | --- | --- |
| 02000000 | EWRAM_BASE | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 02006ed0 | gFontJpCtx | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201c4e0 | gP1LifePoints | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201e4f0 | gEquipEffectZoneBase | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201f440 | gFontState | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201f441 | gFontDisplayTextBuffer | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 0201f641 | gFontDialogOptionTextBuffers | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/ewram.inc |
| 03000040 | gPrng | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/iwram.inc |
| 05000260 | OBJ_PALRAM_SLOT_3 | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 05000280 | OBJ_PALRAM_SLOT_4 | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06010000 | OBJ_TILE_VRAM_BASE | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06010c00 | choice_cursor_obj_tile | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06012800 | shared_obj_text_tiles_12800 | CREATE_GLOBAL_USER_PRIMARY | NEW_ADDRESS_EQU | constants/gba_mem.inc |
| 06013800 | VIJA_INTRO_TILE_VRAM | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 06014000 | AOB_CARD_TILE_VRAM | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/gba_mem.inc |
| 08000f40 | game_str_pointer_table | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_ASM_LABEL | data/game-strings-pointer-table.s |
| 0984e42c | CARD_FRAME_TILE_SRC_SPELL_B | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/card_info.inc |
| 0984ee2c | CARD_FRAME_PAL_SRC_ICON_A | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/card_info.inc |
| 09850c5c | duel_field_shared_obj_palette | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/rom_data.inc |
| 0988ab18 | coin_choice_cursor_arrow_tile | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_EQU | constants/rom_data.inc |
| 09db9c10 | game_str_ja | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_ASM_LABEL | data/game-strings-ja.s |
| 09e5f854 | font_jp_base_table | PRESERVE_EXISTING_USER_PRIMARY | REUSE_EXISTING_ASM_LABEL | data/post-banlists-tables.s |

shared_obj_text_tiles_12800依据当前race name和ASM19 pack-header/general-text消费者共同命名；不是exclusive race-name区。两个既有CARD_FRAME地址primary作为现有alias保留，R8与EOL明确其实际20种族图/调色板内容，不依旧名推断spell/stat。

### RENAME_SLOTS / FUNC_RENAME / PLATE

纯RENAME_SLOTS=0。12函数改名和14PLATE/2 caller EOL见[F17-Seg-4.plates.md](F17-Seg-4.plates.md)。共14PLATE+180literalEOL+2callerEOL=196条ASCII。

## carve 计划 (R7)

无；rom.s以及先前carve五个word保持。新06012800目标不新建data单元，不改变类型。

## disasm 计划 (R4)

无；所有完整Function body、指令和FlowOverride保持。

## 新增 constants / 全局

- constants/card_info.inc: 6numeric equates。
- constants/gba_mem.inc: shared_obj_text_tiles_12800=0x06012800。
- 合计7 GNU定义；其余19numeric、21既有USER target以及3data labels复用，3structured sources另有只读副本。

## section5.1 登记

空集合。

## 消费者证据 (R6)

| fact | evidence | confidence |
| --- | --- | --- | --- |
| effect normal按enablebit6环绕，split上下不wrap，结果ordinal | asm/17_duelfield_pack_frame.s:6343 @ 080ceef4; asm/17_duelfield_pack_frame.s:6379 @ 080cef32; asm/17_duelfield_pack_frame.s:6643 @ 080cf13a; asm/17_duelfield_pack_frame.s:6677 @ 080cf178; asm/17_duelfield_pack_frame.s:6346 @ 080ceefa; asm/17_duelfield_pack_frame.s:6383 @ 080cef3a | high |
| 数值buffer base=font+201，805/809/80D分别min/formatID/selection | asm/17_duelfield_pack_frame.s:6803 @ 080cf25e; asm/17_duelfield_pack_frame.s:6806 @ 080cf264; asm/17_duelfield_pack_frame.s:6811 @ 080cf270; asm/17_duelfield_pack_frame.s:6816 @ 080cf27a; asm/17_duelfield_pack_frame.s:6819 @ 080cf280 | high |
| packed参数low16formatID与两个byte的min/max | asm/17_duelfield_pack_frame.s:6905 @ 080cf332; asm/17_duelfield_pack_frame.s:6908 @ 080cf338; asm/17_duelfield_pack_frame.s:6910 @ 080cf33c; asm/17_duelfield_pack_frame.s:6936 @ 080cf374; asm/17_duelfield_pack_frame.s:6942 @ 080cf380 | high |
| number prompt text+A02写font+A03，padding32 | asm/17_duelfield_pack_frame.s:7011 @ 080cf404; asm/17_duelfield_pack_frame.s:7040 @ 080cf442; asm/17_duelfield_pack_frame.s:7052 @ 080cf456; asm/17_duelfield_pack_frame.s:7054 @ 080cf45a | high |
| number closing比较new timer low8，phase++当帧返回0 | asm/17_duelfield_pack_frame.s:7336 @ 080cf67e; asm/17_duelfield_pack_frame.s:7355 @ 080cf6a4; asm/17_duelfield_pack_frame.s:7356 @ 080cf6a6; asm/17_duelfield_pack_frame.s:7370 @ 080cf6c2; asm/17_duelfield_pack_frame.s:7372 @ 080cf6c4 | high |
| 十项row优先搜索，空row后换row，全部空返回anchor | asm/17_duelfield_pack_frame.s:7422 @ 080cf71a; asm/17_duelfield_pack_frame.s:7444 @ 080cf744; asm/17_duelfield_pack_frame.s:7448 @ 080cf74a; asm/17_duelfield_pack_frame.s:7499 @ 080cf79c; asm/17_duelfield_pack_frame.s:7521 @ 080cf7c4; asm/17_duelfield_pack_frame.s:7525 @ 080cf7ca | high |
| race initializer input整体ASR1与20图布局 | asm/17_duelfield_pack_frame.s:7562 @ 080cf80e; asm/17_duelfield_pack_frame.s:7563 @ 080cf810; asm/17_duelfield_pack_frame.s:7618 @ 080cf87c; asm/17_duelfield_pack_frame.s:7623 @ 080cf888; asm/17_duelfield_pack_frame.s:7638 @ 080cf8a8 | high |
| race prompt text+A02写font+A03，padding72 | asm/17_duelfield_pack_frame.s:7840 @ 080cfa48; asm/17_duelfield_pack_frame.s:7852 @ 080cfa62; asm/17_duelfield_pack_frame.s:7856 @ 080cfa6c; asm/17_duelfield_pack_frame.s:7883 @ 080cfa9e | high |
| race输出ordinal+1，关闭比较old timer | asm/17_duelfield_pack_frame.s:8271 @ 080cfd84; asm/17_duelfield_pack_frame.s:8272 @ 080cfd86; asm/17_duelfield_pack_frame.s:8466 @ 080cff0e; asm/17_duelfield_pack_frame.s:8483 @ 080cff30 | high |

额外R6: actual decimal formatter在asm/21_font_title_scene.s:2486，识别%d并按语言选择单/双字节编码；measure_string_pixel_width在asm/20_anim_jp_tileblit.s:13822。共享line-buffer setup在asm/20_anim_jp_tileblit.s:14805/14943；r0/r1为宽高参数，r0<<6 bytes/row清r1行，font pointer由语言/context字段独立选择。

## R8 图形核验

已用view_image读取 `f17-seg4-r8-race-icons-partial-v1.png`。20个16x16图按ordinal对应Dragon/Zombie/Fiend/Pyro/Sea Serpent/Rock/Machine/Fish/Dinosaur/Insect/Beast/Beast-Warrior/Plant/Aqua/Warrior/Winged Beast/Fairy/Spellcaster/Thunder/Reptile；1F5..208映射master388..407 EN文字逐项相等。图块128B步进、palette32B步进。setup的23x16/25x2/16x2是line-buffer尺寸，不是font ID；R8正式用v3。

## 两条历史R5窄补

共享callee原码证明旧Seg3 CE218/CEA50 PLATE把23误称font ID。按Root批准清单，仅将其对应substring替成localized23x16 line buffer，保持其余文本以及原Function名/ABI/body/数据。同步两条现有registry tuple；旧Seg3冻结docs/artifacts/commit全部保持。本段总14PLATE已包含两项，无其他历史业务改动。

## 完整原生闭包与落地约束 (R9)

- Root本段FINAL覆盖235完整Fn/1403word/4743state/223target/40824module bytes；Props29475rows；210显式PC全部真实InstructionAt。Tiny19024rows/2102typed edges/17001incoming，nullable schema保持。
- 110普通Global LAB保持；指向193变化primary的typed边0，19typed源槽source_primary需同步；dtype/edge topology保持，无DEFAULT派生改名。
- 当前全局static37537/dynamic46689/total84226/max40475；181新USER ID必须实际runtime绑定。
- semantic独立PASS后Root执行完整模型、真实完整POST和同Program强制回滚；独立复核后唯一保存，新进程和独立Java三树后验通过后才source pipeline。
- SourcePlan继承Seg3实际PINS_PASS的297tuple；registry14替换0追加（含2历史注释tuple），CSV只改12个name cell。两条caller EOL由新Seg4脚本执行，旧Refine/Annotate脚本保持。
- 全范围export/mode/pins/split/49assets/build，33554432B整ROM逐字节相等后Root更新进度并单段提交，继续Seg5，不push。
- 保存前source259、runtime snapshot264、DB15与3structured只读副本精确保护。当前语义阶段Program/source landing/build/Git操作均0。

## 求助

无。所有语义证据high；本proposal不自评。独立review.md由reviewer写，实际Program/source流水线/进度/Git由Root独占。
