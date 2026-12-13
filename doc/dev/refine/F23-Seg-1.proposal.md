# Refine Proposal: F23-Seg-1  [0x081078d4..0x08108788)

模块 `asm/23_sound_cardlist_libc.s`，路线图见 `doc/dev/refine/23_sound_cardlist_libc.md`。计划单一来源 `output/ghidra-runs/F23-Seg-1/plan.py`（生成 `plan.json`），carve 脚本 `output/ghidra-runs/F23-Seg-1/carve.py`。只读检查 `check.log`：`[PASS] check slots=92 labels=1 renames=16 plates=18 Program_writes=0`，待替换注释 18 处。

## 段测绘

- 函数入口 18 个（Ghidra 原生）：`081078d4` clear_card_list_slots_and_anim_flag、`081078f8` render_jp_text_pair_with_flag、`0810793c` load_card_mini_frame_tile_and_pal、`0810796c` tick_card_stat_bonus_oam、`08107a48` calc_card_stat_bonus_by_type、`08107b4c` dispatch_oam_write_by_mode、`08107b90` write_oam_entry_priority_aware、`08107bdc` tick_card_stats_render_panel、`08107e5c` init_card_icon_tile_slots、`08107eb0` clear_card_display_flag_bits、`08107ec4` render_card_attribute_badge_oam、`081081a0` set_card_stats_display_position、`081081bc` render_card_atk_def_to_vram、`0810823c` render_card_name_glyph_to_vram、`081083b0` render_card_type_badge_oam、`08108558` enter_forb_ltd_lists_page、`081085d0` init_card_list_scene_state、`081086f8` init_puzzle_card_list_scene。
- word 128 个：池槽 92 个（全部为 `DAT_`/`PTR_` 自动名，无 equate、无 EOL），跳表项 36 个（4 张 9 项表 0x08107cb8、0x08107f48、0x081082e0、0x081083f4）。
- 原始块 3 处（均为 `.byte`）：`0x08107bd4` 8 B（L430）、`0x08107e58` 4 B（L755）、`0x081081b0` 12 B（L1200）。

## 数据块分类 (Rule 2/3)

| 块 | ref-scan | 判定 | 理由 |
|---|---|---|---|
| 0x08107bd4 8 B | `ZERO 0x8107bd4 +0x8 : label=None`；`--expect-zero` 退出码 0 | §5.1 | 静态解码为两个 `movs r0,#1; bx lr`（0x08107bd4、0x08107bd8）；两半各自 `--block` 亦为 ZERO |
| 0x08107e58 4 B | `ZERO 0x8107e58 +0x4 : label=None`；`--expect-zero` 退出码 0 | §5.1 | `movs r0,#1; bx lr` |
| 0x081081b0 12 B | `ZERO 0x81081b0 +0xc : label=None`；`--expect-zero` 退出码 0 | §5.1 | objdump：`push {lr}; bl 0x0810a8e4 (copy_card_icon_tiles_to_vram); movs r0,#1; pop {r1}; bx r1`，完整函数形态但无调用者 |

补充扫描（`ref_scan.py` 只索引 0x08200000 以下的 word）：全 ROM 每个 2 字节对齐偏移读 u32，与三块内每个 2 字节对齐地址的原值及 +1 比较，命中 0；0x08000000..0x08200000 的 Thumb BL 目标落入三块者 0；三块在源码中无标签，按名引用为 0。

段外 ROM 数据（全 ROM word 扫描 0x09e… 目标）：

- `0x09e60a64`：仅本段 `081085b0` 引用。内容为 10 个 word：9 个 Thumb 函数指针（0x081085d1..0x081089d5）+ 0（下标 9）。仍在 `asm/rom.s` 的 `.incbin 0x1E60A64, 0x728` 中 → carve（见下）。
- `0x09e60a8c`（同一 `.incbin` 内第二组步骤表，0x08108b18 引用，属 Seg-2）：本段不 carve，保留为 `.incbin 0x1E60A8C, 0x700`。
- `0x09e606f4`/`0x09e60894`（F22-Seg-10 已建标签，引用 08106f2c、081071d8、081079ac、08107a7c / 08106f64、0810736c、081079cc、08107a98）、`0x09e252f4` card_list_count_glyph_tiles（08101194、08107960）：已有 USER 标签，本段只建 REF。

## 关键结构证据 (R6)

- **排序键浮窗（high）**：v = `read_card_list_field_by_index(gCardListState+4)` 为当前区段排序键（F22-Seg-7 `set_sort_keys_from_section_field`：0 名称、1 分类、2 ATK、3 DEF、4 属性、5 种族、6 等级、7 魔陷细分、8..10 库存字节位）。`render_card_list_frame_tail`（`asm/22_cardlist_scene.s:2439` plate）在模式 0 按光标计数 `gCardListView+0x10`（光标连续变动时递增，`asm/22_cardlist_scene.s:3821` plate）：=3 调 `render_card_stats_panel_with_icon`（本段改名 open_card_list_sort_key_popup_for_cursor）→`init_card_icon_tile_slots`（置 +0x1f bit 3）并设卡；<=2 调 `clear_card_display_flag_bits`（清 bit 3）；>3 每帧 `render_card_attribute_badge_oam(当前卡)`（080ff1b8..080ff1f4）；位置 `set_card_stats_display_position(0xf0, +0x1c - 7)`（行数 > 4）或 `(0xf0, 0x19)`（080ff142..080ff160），+0x1c 为滚动条滑块中心 Y（`asm/22_cardlist_scene.s:8857`、`8924` EOL）。故这组函数实现滚动时贴在滑块旁的“排序键值”浮窗，不是“卡牌统计/属性徽章”。
- **浮窗值（high）**：`render_card_attribute_badge_oam` 08107f6c..08107ff4 取 card_stats_table 字段 3（ATK）按 1000/100/10/1 写 +0x5a..+0x5d（前导保持 0xff），负值写 0xd，种族 0x16/0x17（魔法/陷阱）写 0xf；字段 4 同理（08107ffc..08108084）；字段 5 等级（0810808c..081080b2）；`player_card_inventory_base` 字节 0 >> 4（081080b8..081080c8）；属性/种族/细分图标经 `resolve_card_gfx_row_by_type(10/11/12, k)` + `resolve_card_frame_palette_by_type` 拷到 0x06011000（081080d0..0810816c）；末尾 +0x50 = 卡号、置 +0x1f bit 4（08108180..0810818e）。字段编号依 `doc/dev/data-structure/card-attributes.md`（card_stats_table = 记录 +2）。
- **浮窗绘制（high）**：`tick_card_stats_render_panel` 跳表（08107ca0..08107cd8）按 v-2 分派：v2/3 数字 tile 0x3a0+g / 0x380+g 于 (X+4i, Y+3)（08107cdc..08107d6e）；v6 tile 0x3c7 + 0x360+L（08107d74..08107dc4）；v10 tile 0x3c6 + 0x360+n（08107dd0..08107e1a）；v4/5/7 8bpp tile 0x440 于 (X-2, Y-1)（08107e24..08107e46）。框 `render_card_type_badge_oam` 宽度 11/6/5（08108418..0810842c），左右 8x32 端帽 0x9b94/0x9b96、中段 0x9b98 按 4/2/1 列分段（0810845a..0810853e）；tile 0x394 = 0x06017280，正是 `copy_card_icon_tiles_to_vram`（`asm/23_sound_cardlist_libc.s:6499`）写入 card_list_window_frame_tiles 的位置。`render_card_name_glyph_to_vram` 把卡名首字符渲染到 0x06009800，`render_card_atk_def_to_vram` 把 BG1 tilemap (0..1, 0..1) 映射为 tile 0xc0..0xc3（081081e8..0810821e），帧尾以 BG1HOFS = +0x56 - (+0x34 + +0x4a) 定位（`asm/22_cardlist_scene.s:2849` EOL）。原名 atk_def / name_glyph / type_badge / attribute_badge 与机制不符。
- **消息框选项（high）**：`calc_card_stat_bonus_by_type` 读消息框记录（+0 种类、+6/+8 文字 XY、+0xa/+0xc 文字区宽高，F22-Seg-10 carve 注释 `asm/rom.s:3610` 起）按种类求选项列/行坐标（08107ab2..08107b3c），r1 != 0 加 +0x34/+0x36；`tick_card_stat_bonus_oam` 对种类 2/3/4 按 +0x3a+i*2 已存设定画 tile 0x3c8 标记（081079d6..08107a32）。tile 0x3c8 是 `load_card_mini_frame_tile_and_pal` 拷入的第 9 个字形（0810793e..08107946）。与“能力值加成”无关（backlog F22→F23 跟进项）。
- **双路 OBJ 写入（high）**：`dispatch_oam_write_by_mode` / `write_oam_entry_priority_aware` 都以 `(u16 gCardListView+0x1e & 0x6002) == 0x6000` 且 r3 == 0 选半透明写入（08107b5a..08107b6c、08107b9e..08107bb0），前者 4bpp（write_obj_attr_packed 置 attr0 bit 10，`asm/21_font_title_scene.s:4392` plate），后者 8bpp（append_8bpp_alpha_obj）。与优先级无关，后者原名不符；前者原名可用，仅重写 plate。
- **文字阴影（high）**：`render_jp_text_pair_with_flag` 先以样式 0x104 在 (x+1, y+1) 画，再以 0x10f（r2 != 0 时 0x108）在 (x, y) 画同一字符串 r3（0810790c..08107926），即带阴影文字。
- **页面步骤表（high）**：`enter_forb_ltd_lists_page` 取 gPrng+0x204 位 13:6（08108564..0810856e）为下标调用 0x09e60a64 表项；空项返回 1，非零结果清子步骤位（0810857c..081085aa）。`init_card_list_scene_state` 末尾置步骤 1（081086b4..081086c4）；`init_puzzle_card_list_scene` 保存 +0x16 位 0..4 到 EWRAM_BASE+0x6c30、写 SRAM、置步骤 9（08108756..0810876a），表项 9 为 0 → 页面结束，故该函数是结束步骤，名称中的 init/puzzle 均无代码依据。
- **EWRAM_BASE+0x6c30（high）**：两处双向拷贝 gCardListState+0x16 位 0..4（081085fe..08108652、0810870e..08108750）；F22 记 +0x16 位 0 网格视图、位 1..4 为消息框 0xd/0xe 写入的显示选项。`constants/ewram.inc:782` 把 0x02006c30 记为 `gPuzzleCursorState`，与此用法不符（登记待办，本段不改 RAM 标签）。

## 符号化计划

统计：EQ 38、REF 46、KEEP 8；pin 44（KEEP 8 + 跳表项 36）。新增 USER 标签 1（`forb_ltd_lists_page_step_fns` 0x09e60a64，由 carve 在 rom.s 定义）。

### 新建 equate（13，追加到 `constants/card_list.inc`）

| 名称 | 值 | 说明 |
|---|---|---|
| CARD_LIST_MESSAGE_TEXT_STYLE | 0x10f | 消息框文字主遍样式（高亮 0x108，阴影 0x104） |
| CARD_LIST_MESSAGE_SETTING_MARK_OAM_TILE | 0x97c8 | 消息框设定标记 tile 0x3c8、调色板 9、优先级 1 |
| CARD_LIST_OBJ_ALPHA_FLAGS_MASK | 0x6002 | gCardListView+0x1e 半透明判定掩码 |
| CARD_LIST_OAM_PAL8_PRIO1 | 0xffff8400 | attr2 调色板 8、优先级 1 |
| CARD_LIST_SORT_POPUP_LEVEL_OAM_TILE | 0x97c7 | 键 6 前置精灵 tile 0x3c7 |
| CARD_LIST_SORT_POPUP_PIP_OAM_TILE | 0x97c6 | 键 10 前置精灵 tile 0x3c6 |
| CARD_LIST_PACKED_XY_UP_1 | 0xffff0000 | 打包 XY 的 Y-1 |
| CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM | 0x06011000 | 浮窗图标 OBJ tile 0x80 |
| CARD_LIST_SORT_POPUP_LEFT_OAM_TILE / _RIGHT_ / _FILL_ | 0x9b94 / 0x9b96 / 0x9b98 | 浮窗框端帽与中段 |
| CARD_LIST_STATE_SIZE | 0x4ee4 | gCardListState 字节数 |
| CARD_LIST_OPTIONS_SAVE_OFFSET | 0x6c30 | EWRAM_BASE+0x6c30 卡表选项存档字节 |

现有 inc 同值者语义均不符：0x10f（CHALLENGE_TEXT_ATTR_PAIR_01_0F、DRAW_DECIMAL_WIN_LABEL_ARG）、0x06011000（ICON_SLOT_OBJ_TILE_VRAM_BASE 为卡片信息 3x3 图标，OPP_CARD_LABEL_TILE_VRAM_A 为决斗）、0xffff0000（SPRITE_HIGH_HALF_MASK 等为掩码/哨兵）。

### 复用 equate（11）

GSETTINGS_OFFSET、CARD_LIST_OBJ_COUNT_GLYPH_TILES_VRAM、CARD_LIST_OBJ_PALETTE9_RAM、CARD_LIST_TILEMAP_PAL9、CARD_LIST_MESSAGE_TEXT_TILES_VRAM、CARD_STAT_VALUE_MISSING、OBJ_SHAPE_SIZE_VERTICAL_8X32、NAME_INPUT_PAGE_STATE_CLEAR、GPRNG_PACK_PAGE_HIGH_U16_OFFSET、GPRNG_PACK_PAGE_HIGH_U8_OFFSET、GPRNG_STEP_CTR_MASK（与 F22-Seg-1 对 gPrng+0x204 步骤位的用法一致）。

### pin

- KEEP：`gCardListView+0x5a`（08107ff8、08108088）、`gCardListState+0x26`（081086e8）、`BG_SCREENBLOCK_29_BASE`（081081d4，导出器不解析 VRAM 字）、4 个跳表基址指针 `switchD_08107cb0__switchdataD_08107cb8` / `switchD_08107f34__switchdataD_08107f48` / `switchD_081082d8__switchdataD_081082e0` / `switchD_081083ee__switchdataD_081083f4`。
- 36 个跳表项钉到 asm 中现有的 ANALYSIS 标签：0x08107cb8 `caseD_2,3,4,4,6,4,8,8,a`、0x08107f48 `caseD_2,3,4,5,6,7,8,8,a`、0x081082e0 `caseD_2,2,4,4,6,4,6,6,6`、0x081083f4 `caseD_2,2,4,4,6,4,8,8,6`（各加 `switchD_<addr>__` 前缀）。
- EQ/REF 槽不加 pin（equate/标签已能渲染正确名称）。

### 槽表（92）

|槽|值|类|名称 / pin|标签|EOL|
|---|---|---|---|---|---|
|081078f4|0202f3c0|REF|gCardListView|lit_gcardlistview_78f4|Clear +0x1e bit 7 (message frame open) after hiding cursor sprites 1 and 2.|
|08107934|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_7934|Set +8 bit 1 before both text_render_wrapper passes.|
|08107938|0000010f|EQ|CARD_LIST_MESSAGE_TEXT_STYLE|lit_card_list_message_text_style_7938|Main pass at (x, y); r2 != 0 subtracts 7 (0x108). Shadow pass: 0x104 at (x+1, y+1).|
|0810795c|06017800|EQ|CARD_LIST_OBJ_COUNT_GLYPH_TILES_VRAM|lit_card_list_obj_count_glyph_tiles_vram_795c|tile_2d_row_copy 9 tiles x 1 row: OBJ tiles 0x3c0..0x3c8.|
|08107960|09e252f4|REF|card_list_count_glyph_tiles|lit_card_list_count_glyph_tiles_7960|Source of the 9 OBJ tiles (0x3c8 = message setting mark).|
|08107964|05000320|EQ|CARD_LIST_OBJ_PALETTE9_RAM|lit_card_list_obj_palette9_ram_7964|0x20 bytes: OBJ palette 9.|
|08107968|09e31574|REF|card_mini_frame_pal_144|lit_card_mini_frame_pal_144_7968|16 colors copied to OBJ palette 9.|
|08107984|0202f3c0|REF|gCardListView|lit_gcardlistview_7984|r5: +0x1e bit 7 (frame open) gates; +0x38 frame, +0x3a + i * 2 stored setting of row i.|
|081079a4|02000000|REF|EWRAM_BASE|lit_ewram_base_79a4|Frame table select: EWRAM base of gSettings.|
|081079a8|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_79a8|Frame table select: gSettings bits 2:0 = language (0 Japanese).|
|081079ac|09e606f4|REF|card_list_message_frames_ja|lit_card_list_message_frames_ja_79ac|Japanese: record = table + frame * 16; +0 kind.|
|081079cc|09e60894|REF|card_list_message_frames_intl|lit_card_list_message_frames_intl_79cc|Other languages: record = table + frame * 16; +0 kind.|
|08107a44|000097c8|EQ|CARD_LIST_MESSAGE_SETTING_MARK_OAM_TILE|lit_card_list_message_setting_mark_oam_tile_7a44|Tile 0x3c8 palette 9 priority 1 at the option XY + (-19 or -10, -4).|
|08107a70|0202f3c0|REF|gCardListView|lit_gcardlistview_7a70|r9: r1 != 0 adds the frame position +0x34 (X) and +0x36 (Y).|
|08107a74|02000000|REF|EWRAM_BASE|lit_ewram_base_7a74|Frame table select: EWRAM base of gSettings.|
|08107a78|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_7a78|Frame table select: gSettings bits 2:0 = language (0 Japanese).|
|08107a7c|09e606f4|REF|card_list_message_frames_ja|lit_card_list_message_frames_ja_7a7c|Japanese: record = table + frame * 16.|
|08107a98|09e60894|REF|card_list_message_frames_intl|lit_card_list_message_frames_intl_7a98|Other languages: record = table + frame * 16.|
|08107b78|0202f3c0|REF|gCardListView|lit_gcardlistview_7b78|u16 +0x1e flags; equal to 0x6000 after the mask selects the alpha writer when r3 = 0.|
|08107b7c|00006002|EQ|CARD_LIST_OBJ_ALPHA_FLAGS_MASK|lit_card_list_obj_alpha_flags_mask_7b7c|Result 0x6000 and r3 = 0: write_obj_attr_packed (attr0 bit 10).|
|08107bbc|0202f3c0|REF|gCardListView|lit_gcardlistview_7bbc|u16 +0x1e flags; equal to 0x6000 after the mask selects the alpha writer when r3 = 0.|
|08107bc0|00006002|EQ|CARD_LIST_OBJ_ALPHA_FLAGS_MASK|lit_card_list_obj_alpha_flags_mask_7bc0|Result 0x6000 and r3 = 0: append_8bpp_alpha_obj.|
|08107c4c|0202a4d0|REF|gCardListState|lit_gcardliststate_7c4c|+4 section: read_card_list_field_by_index gives the sort key v.|
|08107c50|0202f3c0|REF|gCardListView|lit_gcardlistview_7c50|r5: +0x1e bit 6, +0x1f bits 3/4, XY +0x34+0x4a / +0x36+0x4c, glyphs +0x5a..+0x5d, initial +0x62.|
|08107cb4|08107cb8|KEEP|pin `switchD_08107cb0__switchdataD_08107cb8`|lit_sort_key_popup_switch_table_7cb4|9 cases for sort key v - 2.|
|08107d24|ffff8400|EQ|CARD_LIST_OAM_PAL8_PRIO1|lit_card_list_oam_pal8_prio1_7d24|Key 2 (ATK): digit g at (X + 4i, Y + 3), tile 0x3a0 + g.|
|08107d70|ffff8400|EQ|CARD_LIST_OAM_PAL8_PRIO1|lit_card_list_oam_pal8_prio1_7d70|Key 3 (DEF): digit g at (X + 4i, Y + 3), tile 0x380 + g.|
|08107dc8|000097c7|EQ|CARD_LIST_SORT_POPUP_LEVEL_OAM_TILE|lit_card_list_sort_popup_level_oam_tile_7dc8|Key 6 (level): tile 0x3c7 palette 9 priority 1 at (X + 1, Y + 4).|
|08107dcc|ffff8400|EQ|CARD_LIST_OAM_PAL8_PRIO1|lit_card_list_oam_pal8_prio1_7dcc|Key 6: level L as tile 0x360 + L at (X + 6, X + 5 for L 10..12; Y + 3).|
|08107e1c|000097c6|EQ|CARD_LIST_SORT_POPUP_PIP_OAM_TILE|lit_card_list_sort_popup_pip_oam_tile_7e1c|Key 10: tile 0x3c6 palette 9 priority 1 at (X + 1, Y + 4).|
|08107e20|ffff8400|EQ|CARD_LIST_OAM_PAL8_PRIO1|lit_card_list_oam_pal8_prio1_7e20|Key 10: value n as tile 0x360 + n at (X + 6, Y + 3).|
|08107e54|ffff0000|EQ|CARD_LIST_PACKED_XY_UP_1|lit_card_list_packed_xy_up_1_7e54|Keys 4, 5, 7: 16x16 8bpp tile 0x40 (OBJ tile 0x80) at (X - 2, Y - 1).|
|08107eac|0202f3c0|REF|gCardListView|lit_gcardlistview_7eac|+0x5a..+0x5d = 0xff, clear +0x50/+0x56/+0x58/+0x62, set +0x1f bit 3 and +0x1e bit 6, clear +0x1f bits 0 and 4.|
|08107ec0|0202f3c0|REF|gCardListView|lit_gcardlistview_7ec0|Clear +0x1f bits 0 and 3 (sort key popup).|
|08107f38|0202a4d0|REF|gCardListState|lit_gcardliststate_7f38|r9: +4 section gives the sort key v.|
|08107f3c|0202f3c0|REF|gCardListView|lit_gcardlistview_7f3c|r8: glyphs +0x5a..+0x5d, card +0x50, +0x1f bit 4.|
|08107f40|098169b8|REF|card_stats_table|lit_card_stats_table_7f40|Record c * 11: field 7 attribute, 6 race, 9 spell/trap subtype.|
|08107f44|08107f48|KEEP|pin `switchD_08107f34__switchdataD_08107f48`|lit_sort_key_value_switch_table_7f44|9 cases for sort key v - 2.|
|08107fac|098169b8|REF|card_stats_table|lit_card_stats_table_7fac|Key 2: field 3 (ATK) of card c.|
|08107fb0|0000ffff|EQ|CARD_STAT_VALUE_MISSING|lit_card_stat_value_missing_7fb0|ATK 0xffff keeps value 0, but the signed test that follows sends 0xffff and any negative field to glyph 0xd at +0x5d.|
|08107ff8|0202f41a|KEEP|pin `gCardListView+0x5a`|lit_sort_key_popup_glyphs_7ff8|ATK digit i (thousands first) at +0x5a + i; leading zeros stay 0xff.|
|0810803c|098169b8|REF|card_stats_table|lit_card_stats_table_803c|Key 3: field 4 (DEF) of card c.|
|08108040|0000ffff|EQ|CARD_STAT_VALUE_MISSING|lit_card_stat_value_missing_8040|DEF 0xffff keeps value 0, but the signed test that follows sends 0xffff and any negative field to glyph 0xd at +0x5d.|
|08108088|0202f41a|KEEP|pin `gCardListView+0x5a`|lit_sort_key_popup_glyphs_8088|DEF digit i (thousands first) at +0x5a + i; leading zeros stay 0xff.|
|081080b4|098169b8|REF|card_stats_table|lit_card_stats_table_80b4|Key 6: field 5 (level) stored at +0x5d.|
|081080cc|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_80cc|Key 10: byte 0 bits 7:4 of the halfword at + c * 2 stored at +0x5d.|
|08108108|06011000|EQ|CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM|lit_card_list_sort_popup_icon_obj_tiles_vram_8108|Key 4: icon of resolve_card_gfx_row_by_type(10, attribute), 4x2 tiles.|
|0810813c|06011000|EQ|CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM|lit_card_list_sort_popup_icon_obj_tiles_vram_813c|Key 5: icon of resolve_card_gfx_row_by_type(11, race), 4x2 tiles.|
|08108170|06011000|EQ|CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM|lit_card_list_sort_popup_icon_obj_tiles_vram_8170|Key 7: icon of resolve_card_gfx_row_by_type(12, subtype), 4x2 tiles.|
|081081ac|0202f3c0|REF|gCardListView|lit_gcardlistview_81ac|+0x34 = r0 (X), +0x36 = r1 (Y).|
|081081d0|0202f3c0|REF|gCardListView|lit_gcardlistview_81d0|+0x1f bit 3 (popup open) required, else return 0.|
|081081d4|0600e800|KEEP|pin `BG_SCREENBLOCK_29_BASE`|lit_bg_screenblock_29_base_81d4|BG1 tilemap: 0x800 bytes cleared, entries (row * 32 + col) * 2 for row, col 0..1.|
|08108234|ffff9000|EQ|CARD_LIST_TILEMAP_PAL9|lit_card_list_tilemap_pal9_8234|Entry = (0xc0 + row * 2 + col) with palette 9.|
|08108238|06009800|EQ|CARD_LIST_MESSAGE_TEXT_TILES_VRAM|lit_card_list_message_text_tiles_vram_8238|BG tiles 0xc0..: 0x800 bytes cleared.|
|08108288|0202a4d0|REF|gCardListState|lit_gcardliststate_8288|+4 section gives the sort key v.|
|0810828c|0202f3c0|REF|gCardListView|lit_gcardlistview_828c|r6: card +0x50, X +0x34, offsets +0x4a/+0x4c, cached glyph +0x62.|
|08108290|02000000|REF|EWRAM_BASE|lit_ewram_base_8290|Initial character: EWRAM base of gSettings.|
|08108294|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_8294|Initial character: gSettings bits 2:0 = language (0 Japanese).|
|08108298|09ba1524|REF|font_jp_sjis_lookup_table|lit_font_jp_sjis_lookup_table_8298|Character code of the char_code_to_glyph_index result (Japanese path).|
|081082dc|081082e0|KEEP|pin `switchD_081082d8__switchdataD_081082e0`|lit_sort_key_width_switch_table_82dc|9 cases for v - 2: width 11 (2, 3), 6 (4, 5, 7), 5 (6, 8, 9, 10).|
|081083a4|06009800|EQ|CARD_LIST_MESSAGE_TEXT_TILES_VRAM|lit_card_list_message_text_tiles_vram_83a4|0x800 bytes cleared, then the one-character text committed here.|
|081083a8|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_83a8|Clear +8 bits 0 and 1, +4 = font_jp_base_table[0].|
|081083ac|09e5f854|REF|font_jp_base_table|lit_font_jp_base_table_83ac|Entry 0 for the initial character.|
|081083d0|0202a4d0|REF|gCardListState|lit_gcardliststate_83d0|+4 section gives the sort key v.|
|081083d4|0202f3c0|REF|gCardListView|lit_gcardlistview_83d4|+0x1f bit 3 gates; X0 = +0x34 + +0x4a - 5, Y0 = +0x36 + +0x4c - 5.|
|081083f0|081083f4|KEEP|pin `switchD_081083ee__switchdataD_081083f4`|lit_sort_key_frame_switch_table_83f0|9 cases for v - 2: width 11 (2, 3), 6 (4, 5, 7), 5 (6, 8, 9, 10).|
|08108508|00008040|EQ|OBJ_SHAPE_SIZE_VERTICAL_8X32|lit_obj_shape_size_vertical_8x32_8508|End caps: 8x32 sprites.|
|0810850c|00009b94|EQ|CARD_LIST_SORT_POPUP_LEFT_OAM_TILE|lit_card_list_sort_popup_left_oam_tile_850c|Left cap tile 0x394 palette 9 priority 2 at (X0, Y0).|
|08108510|00009b96|EQ|CARD_LIST_SORT_POPUP_RIGHT_OAM_TILE|lit_card_list_sort_popup_right_oam_tile_8510|Right cap tile 0x396 at (X0 + w + 8, Y0).|
|08108528|00008040|EQ|OBJ_SHAPE_SIZE_VERTICAL_8X32|lit_obj_shape_size_vertical_8x32_8528|Fill runs: 1 column 8x32, 2 columns +0x40 (16x32); 4 columns use flags 0x80 (32x32).|
|08108554|00009b98|EQ|CARD_LIST_SORT_POPUP_FILL_OAM_TILE|lit_card_list_sort_popup_fill_oam_tile_8554|Fill tile 0x398 for each run.|
|081085b0|09e60a64|REF|forb_ltd_lists_page_step_fns|lit_forb_ltd_lists_page_step_fns_85b0|Step function = table[gPrng+0x204 bits 13:6]; a null entry returns 1.|
|081085b4|03000040|REF|gPrng|lit_gprng_85b4|r5: page step fields at +0x204..+0x208.|
|081085b8|ffc03fff|EQ|NAME_INPUT_PAGE_STATE_CLEAR|lit_name_input_page_state_clear_85b8|Step returned nonzero: clear bits 21:14 of the word at gPrng+0x204.|
|081085bc|00000206|EQ|GPRNG_PACK_PAGE_HIGH_U16_OFFSET|lit_gprng_pack_page_high_u16_offset_85bc|Then the halfword at gPrng+0x206.|
|081085c0|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_85c0|Clear bits 13:6 of the gPrng+0x206 halfword.|
|081085c4|00000207|EQ|GPRNG_PACK_PAGE_HIGH_U8_OFFSET|lit_gprng_pack_page_high_u8_offset_85c4|Byte gPrng+0x207 &= 0x3f, then byte gPrng+0x208 &= 0xc0.|
|081086d0|0202f3c0|REF|gCardListView|lit_gcardlistview_86d0|0x80 bytes cleared.|
|081086d4|03000040|REF|gPrng|lit_gprng_86d4|+0x244 bit 0 set keeps the card list state (cleared at the end); +0x204 step field.|
|081086d8|0202a4d0|REF|gCardListState|lit_gcardliststate_86d8|Fresh state: cleared, mode +0 = 3, +4 = 0, +0x16 bits 0..4 from the saved options; +0x24 banlist count.|
|081086dc|00004ee4|EQ|CARD_LIST_STATE_SIZE|lit_card_list_state_size_86dc|zero_fill_by_halfword byte count of gCardListState.|
|081086e0|02000000|REF|EWRAM_BASE|lit_ewram_base_86e0|Saved card list options byte at EWRAM_BASE+0x6c30.|
|081086e4|00006c30|EQ|CARD_LIST_OPTIONS_SAVE_OFFSET|lit_card_list_options_save_offset_86e4|Bits 0..4 copied to gCardListState+0x16 bits 0..4.|
|081086e8|0202a4f6|KEEP|pin `gCardListState+0x26`|lit_card_list_banlist_ids_86e8|Offered built-in banlist numbers n (bytes) with check_builtin_banlist_unlocked(n) != 0.|
|081086ec|02029eb0|REF|gVijaState|lit_gvijastate_86ec|OBJ shadow pointer argument of reset_obj_palette_vram_and_list.|
|081086f0|0202f440|REF|gCardListFontBuf|lit_gcardlistfontbuf_86f0|Stored at gFontJpCtx+0 by store_ewram_ctx_ptr_and_clear_mode_flags.|
|081086f4|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_86f4|Halfword gPrng+0x204 = (old & 0xc03f) | 0x40: step 1.|
|08108774|02000000|REF|EWRAM_BASE|lit_ewram_base_8774|Saved card list options byte at EWRAM_BASE+0x6c30.|
|08108778|0202a4d0|REF|gCardListState|lit_gcardliststate_8778|+0x16 bits 0..4 copied to the saved options byte (bits 7:5 kept).|
|0810877c|00006c30|EQ|CARD_LIST_OPTIONS_SAVE_OFFSET|lit_card_list_options_save_offset_877c|Saved options byte receiving gCardListState+0x16 bits 0..4.|
|08108780|03000040|REF|gPrng|lit_gprng_8780|Halfword +0x204 page step field.|
|08108784|ffffc03f|EQ|GPRNG_STEP_CTR_MASK|lit_gprng_step_ctr_mask_8784|(old & 0xc03f) | 0x240: step 9, the null entry that ends the page.|

## 函数改名 (FUNC_RENAME，16：段内 15 + F22 调用者 1)

| 地址 | 旧名 | 新名 | 理由 |
|---|---|---|---|
| 081078d4 | clear_card_list_slots_and_anim_flag | close_card_list_message_frame | 隐藏消息框选项光标 1/2 并清 +0x1e bit 7（消息框打开位） |
| 081078f8 | render_jp_text_pair_with_flag | draw_card_list_message_text_shadowed | 同一字符串的阴影遍 + 主遍，并非“一对日文字符串” |
| 0810793c | load_card_mini_frame_tile_and_pal | load_card_list_count_glyph_obj_tiles_and_pal | 拷 card_list_count_glyph_tiles 9 tile 与 OBJ 调色板 9，无“迷你框 tile” |
| 0810796c | tick_card_stat_bonus_oam | draw_card_list_message_setting_marks | 画消息框各行当前设定标记 |
| 08107a48 | calc_card_stat_bonus_by_type | calc_card_list_message_option_xy | 求消息框选项坐标 |
| 08107b90 | write_oam_entry_priority_aware | dispatch_8bpp_oam_write_by_mode | 按半透明标志选 8bpp 写入器，与优先级无关；与 4bpp 版 dispatch_oam_write_by_mode 对称 |
| 08107bdc | tick_card_stats_render_panel | draw_card_list_sort_key_popup | 逐帧画排序键浮窗 |
| 08107e5c | init_card_icon_tile_slots | open_card_list_sort_key_popup | 载框 tile、置 +0x1f bit 3 |
| 08107eb0 | clear_card_display_flag_bits | hide_card_list_sort_key_popup | 清 +0x1f bit 3（及 bit 0） |
| 08107ec4 | render_card_attribute_badge_oam | set_card_list_sort_key_popup_card | 按排序键计算卡片显示值，不画精灵 |
| 081081a0 | set_card_stats_display_position | set_card_list_panel_position | 只写 gCardListView+0x34/+0x36（F22 已定义的面板位置） |
| 081081bc | render_card_atk_def_to_vram | map_card_list_sort_key_popup_bg1 | 映射 BG1 2x2 tilemap，与 ATK/DEF 无关 |
| 0810823c | render_card_name_glyph_to_vram | render_card_list_sort_key_popup_initial | 布局浮窗并渲染卡名首字符 |
| 081083b0 | render_card_type_badge_oam | draw_card_list_sort_key_popup_frame | 画浮窗框精灵 |
| 081086f8 | init_puzzle_card_list_scene | finish_card_list_page_and_save_options | 页面结束步骤：保存选项、写 SRAM、置步骤 9 |
| 080ff94c | render_card_stats_panel_with_icon | open_card_list_sort_key_popup_for_cursor | Rule 1（F22 段外）：函数体（`asm/22_cardlist_scene.s:3744..3772`）调 hide_card_list_sort_key_popup、clear_card_stats_render_flags、open_card_list_sort_key_popup，再以光标条目卡号调 set_card_list_sort_key_popup_card，返回 1；唯一调用点 080ff1c8（render_card_list_frame_tail 模式 0、+0x10 == 3）。不渲染统计面板，作用是为光标卡打开排序键浮窗。plan.py 以 `OUTSIDE` 断言 asm 源中该入口现名 |

保留：`dispatch_oam_write_by_mode`（名可用）、`enter_forb_ltd_lists_page`（主菜单 init_fn，`data/main-menu.s:138/187`）、`init_card_list_scene_state`。新名在 asm/*.s、constants、include、data 中均未出现，旧名无 GAS 后缀变体。080ff94c 不另设 plate：comment_tokens 带上该名称对后，其 plate 替换为 “Call hide_card_list_sort_key_popup, clear_card_stats_render_flags and open_card_list_sort_key_popup. If get_card_list_cursor_entry_index finds an entry, call set_card_list_sort_key_popup_card with its card ID. Return 1.”，句意与代码一致。落地后 `doc/dev/naming-proposals.csv` 由 sync_docs 同步。

## PLATE（18，全 ASCII）

- `081078d4` close_card_list_message_frame: Close the message frame: hide_card_list_cursor_sprite(1) and (2), clear gCardListView+0x1e bit 7. Return 1. Called by tick_card_list_input_and_render and dispatch_card_list_scene_state.
- `081078f8` draw_card_list_message_text_shadowed: Draw text r3 with a drop shadow for draw_card_list_message_frame: set gFontJpCtx+8 bit 1, text_render_wrapper(x + 1, y + 1, style 0x104, r3), then text_render_wrapper(x, y, CARD_LIST_MESSAGE_TEXT_STYLE, r3), style 0x108 when r2 is nonzero (highlighted card or banlist name). x = r0, y = r1. Return 1.
- `0810793c` load_card_list_count_glyph_obj_tiles_and_pal: Copy 9 tiles of card_list_count_glyph_tiles to OBJ tiles 0x3c0..0x3c8 (CARD_LIST_OBJ_COUNT_GLYPH_TILES_VRAM, tile_2d_row_copy 9 x 1) and 0x20 bytes of card_mini_frame_pal_144 to OBJ palette 9 (CARD_LIST_OBJ_PALETTE9_RAM). Return 1. Called at the end of draw_card_list_message_frame; tile 0x3c8 is the setting mark of draw_card_list_message_setting_marks.
- `0810796c` draw_card_list_message_setting_marks: Draw the current setting marks of the open message frame. Return 0 when gCardListView+0x1e bit 7 is clear. R = card_list_message_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_message_frames_intl entry +0x38. Kind R+0 = 2: 1 row, dX -19; 3: 3 rows, dX -19; 4: 1 row, dX -10; other kinds draw nothing. For row i: calc_card_list_message_option_xy(frame, 1, setting +0x3a + i * 2, i) and dispatch_oam_write_by_mode at (x + dX, y - 4), flags 0, CARD_LIST_MESSAGE_SETTING_MARK_OAM_TILE. Return 1. Called by handle_card_list_message_frame_input.
- `08107a48` calc_card_list_message_option_xy: Screen position of option col r2 in row r3 of message frame r0: R = card_list_message_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_message_frames_intl entry r0. Return 0 for kinds R+0 outside 1..4. n = 3 rows for kind 3, else 1. x = R+6 + dx with dx = ((2 * col + 5) * R+0xa) / 8 (kind 3), (2 * col + 1) * R+0xa / 20 (kind 4) or (2 * col + 1) * (R+0xa - 12) / 4 (kinds 1, 2); y = R+8 + R+0xc - (n - row - 1) * 16 - 8. With r1 nonzero add gCardListView+0x34 to x and +0x36 to y. Store x at *arg5 and y at *arg6, return 1. Called by draw_card_list_message_frame (r1 = 0), handle_card_list_message_frame_input and draw_card_list_message_setting_marks (r1 = 1).
- `08107b4c` dispatch_oam_write_by_mode: Append one 4bpp OBJ for the card list: packed XY in r0 (X low, Y high), flags u16(r1), attr2 u16(r2). When u16 gCardListView+0x1e & CARD_LIST_OBJ_ALPHA_FLAGS_MASK equals 0x6000 (+0x1f bits 5 and 6 set, +0x1e bit 1 clear) and r3 = 0, call write_obj_attr_packed (attr0 bit 10 semi-transparent); otherwise write_oam_entry_from_packed_args. Return 1.
- `08107b90` dispatch_8bpp_oam_write_by_mode: 8bpp variant of dispatch_oam_write_by_mode: packed XY in r0, flags u16(r1), tile and priority u16(r2). When u16 gCardListView+0x1e & CARD_LIST_OBJ_ALPHA_FLAGS_MASK equals 0x6000 and r3 = 0 call append_8bpp_alpha_obj, otherwise append_8bpp_obj. Return 1.
- `08107bdc` draw_card_list_sort_key_popup: Per-frame draw of the scrollbar sort key popup while gCardListView+0x1f bit 3 is set; return 1. Sort key v = read_card_list_field_by_index(gCardListState+4) (2 ATK, 3 DEF, 4 attribute, 5 race, 6 level, 7 spell/trap subtype, 10 inventory byte 0 bits 7:4). +0x1e bit 6: map_card_list_sort_key_popup_bg1, clear +0x1e bits 0 and 6. +0x1f bit 4: render_card_list_sort_key_popup_initial, clear +0x1f bits 0 and 4. Frame: for v 2..7 or 10 when glyph +0x5d is neither negative nor 0xf, for other v when the initial +0x62 is nonzero, call draw_card_list_sort_key_popup_frame. X = +0x34 + +0x4a (+512 if negative), Y = +0x36 + +0x4c (+256 if negative). v 2/3: glyphs g = +0x5a + i (not negative, not 0xf) at (X + 4i, Y + 3) as tile 0x3a0 + g / 0x380 + g with CARD_LIST_OAM_PAL8_PRIO1. v 6: CARD_LIST_SORT_POPUP_LEVEL_OAM_TILE at (X + 1, Y + 4) and level tile 0x360 + L at (X + 6, X + 5 for L 10..12; Y + 3). v 10 (+0x5d = n not negative, no 0xf test): CARD_LIST_SORT_POPUP_PIP_OAM_TILE at (X + 1, Y + 4) and tile 0x360 + n at (X + 6, Y + 3). v 4, 5, 7 (+0x5d not negative): dispatch_8bpp_oam_write_by_mode 16x16 tile 0x440 (OBJ tile 0x80, priority 1) at (X - 2, Y - 1). Sprites through dispatch_oam_write_by_mode with r3 = 0.
- `08107e5c` open_card_list_sort_key_popup: Open the scrollbar sort key popup: copy_card_icon_tiles_to_vram (frame tiles at OBJ tile 0x394), gCardListView+0x5a..+0x5d = 0xff, clear +0x50, +0x56, +0x58 and +0x62 (cached initial glyph), set +0x1f bit 3 and +0x1e bit 6, clear +0x1f bits 0 and 4. Return 1. Called by open_card_list_sort_key_popup_for_cursor when the list cursor counter gCardListView+0x10 reaches 3.
- `08107eb0` hide_card_list_sort_key_popup: Hide the scrollbar sort key popup: clear gCardListView+0x1f bits 0 and 3. Return 1.
- `08107ec4` set_card_list_sort_key_popup_card: Set card c (r0) for the scrollbar sort key popup. gCardListView+0x5a..+0x5d = 0xff. c <= 0 skips the value. Sort key v = read_card_list_field_by_index(gCardListState+4) (2 ATK, 3 DEF, 4 attribute, 5 race, 6 level, 7 spell/trap subtype, 10 inventory byte 0 bits 7:4). v 2/3: ATK/DEF (card_stats_table fields 3/4); race 0x16..0x17 stores 0xf at +0x5d, a negative value 0xd, otherwise up to 4 decimal digits at +0x5a.. (thousands first, leading zeros stay 0xff). v 6: level (field 5) at +0x5d, 0xf for race 0x16..0x17. v 10: player_card_inventory_base byte 0 bits 7:4 at +0x5d. v 4/5/7: copy the icon resolve_card_frame_palette_by_type(g, resolve_card_gfx_row_by_type(g, k)) with g 10/11/12 and k attribute (7 for race 0x15) / race / subtype to CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM (tile_2d_row_copy 4 x 2) and store 0 at +0x5d; attribute and race are skipped for race 0x16..0x17 and subtype for other races (+0x5d = 0xff). v 8/9 store nothing. Finally +0x50 = c and set +0x1f bit 4. Return 1.
- `081081a0` set_card_list_panel_position: Set the panel position: gCardListView+0x34 = r0 (X), +0x36 = r1 (Y). Return 1. render_card_list_frame_tail anchors the sort key popup at X 0xf0, Y = scrollbar thumb centre +0x1c - 7 (more than 4 rows) or 0x19.
- `081081bc` map_card_list_sort_key_popup_bg1: Return 0 unless gCardListView+0x1f bit 3 (sort key popup) is set. Clear the BG1 tilemap BG_SCREENBLOCK_29_BASE (0x800 bytes), map rows 0..1, columns 0..1 to tiles 0xc0 + row * 2 + col with CARD_LIST_TILEMAP_PAL9, clear 0x800 bytes at CARD_LIST_MESSAGE_TEXT_TILES_VRAM. Return 1.
- `0810823c` render_card_list_sort_key_popup_initial: Lay out and render the initial character of the sort key popup. c = gCardListView+0x50, v = sort key. c > 0: language 0 takes the first two bytes of get_encoded_card_name(c) through char_code_to_glyph_index and font_jp_sjis_lookup_table, other languages the first byte of get_localized_card_name(c, language); lookup_sjis_font_index_by_char gives the glyph code g, stored high byte first as a one-character string. c <= 0: empty string, g = 0. Width w = 11 (v 2, 3), 6 (v 4, 5, 7), 5 otherwise; +0x4a = +0x4c = 0, then +0x4a = 5 - +0x34 when +0x34 < 5 or 0xe4 - (+0x34 + w) when +0x34 + w + 12 > 0xef. For v outside 2..7 and 10, when g differs from +0x62: clear CARD_LIST_MESSAGE_TEXT_TILES_VRAM (0x800 bytes), setup_line_buf_pos_and_font(2, 2), clear gFontJpCtx+8 bits 0 and 1, gFontJpCtx+4 = font_jp_base_table[0], text_render_wrapper(0, 2, 7, string), commit_font_tiles_to_vram there with 0 and store g at +0x62. Return 1.
- `081083b0` draw_card_list_sort_key_popup_frame: Draw the sort key popup frame; return 0 unless gCardListView+0x1f bit 3 is set. Width w = 11 (v 2, 3), 6 (v 4, 5, 7) or 5; X0 = +0x34 + +0x4a - 5, Y0 = +0x36 + +0x4c - 5 (+512 / +256 if negative). Caps 8x32 (OBJ_SHAPE_SIZE_VERTICAL_8X32): CARD_LIST_SORT_POPUP_LEFT_OAM_TILE at (X0, Y0), CARD_LIST_SORT_POPUP_RIGHT_OAM_TILE at (X0 + w + 8, Y0). (w + 7) / 8 fill columns split into runs (remaining > 4 takes 4, > 2 takes 2, else 1; 32x32, 16x32, 8x32; at most 16 runs) of CARD_LIST_SORT_POPUP_FILL_OAM_TILE at X0 + 8 + 8 * columns before, the last run at X0 + w. All through dispatch_oam_write_by_mode with r3 = 0. Return 1.
- `08108558` enter_forb_ltd_lists_page: Main menu page callback (init callback of main_menu_page_table) for the forbidden/limited card lists. Step s = gPrng+0x204 bits 13:6; call forb_ltd_lists_page_step_fns[s] with invoke_r0. A null entry returns 1 (page finished). A nonzero result clears bits 21:14 of the word at gPrng+0x204, bits 13:6 of the halfword at +0x206, bits 7:6 of byte +0x207 and bits 5:0 of byte +0x208; return 0.
- `081085d0` init_card_list_scene_state: Step 0 of forb_ltd_lists_page_step_fns. Clear 0x80 bytes of gCardListView. When gPrng+0x244 bit 0 is clear: clear CARD_LIST_STATE_SIZE bytes of gCardListState, mode +0 = 3, +4 = 0 and +0x16 bits 0..4 = bits 0..4 of the saved options byte EWRAM_BASE+CARD_LIST_OPTIONS_SAVE_OFFSET. Store the built-in banlists n 0..9 with check_builtin_banlist_unlocked(n) != 0 as bytes at gCardListState+0x26 and their count at +0x24. reset_obj_palette_vram_and_list(gVijaState), store_ewram_ctx_ptr_and_clear_mode_flags(gCardListFontBuf), populate_card_list_from_banlist (only with gPrng+0x244 bit 0 clear), reset_card_list_scene_state, card_list_screen_init, reset_card_list_cursor_pulse, return_one_card_list_main_stub, return_one_card_list_scene_stub. Clear gPrng+0x244 bit 0, set step 1 ((old & 0xc03f) | 0x40 at gPrng+0x204). Return 1.
- `081086f8` finish_card_list_page_and_save_options: Step 2 of forb_ltd_lists_page_step_fns. Call return_one_puzzle_card_list_stub, return_one_puzzle_deck_init_stub, return_one_card_list_stub, init_card_list_display_and_objs and return_one_card_list_slot_stub; copy gCardListState+0x16 bits 0..4 into bits 0..4 of the saved options byte EWRAM_BASE+CARD_LIST_OPTIONS_SAVE_OFFSET (bits 7:5 kept), write_save_image_to_sram, set step 9 ((old & 0xc03f) | 0x240 at gPrng+0x204), the null entry that ends the page. Return 1.

## 注释同步 (Rule 1)

- `comment_tokens` = 16 个旧名→新名（含 F22 080ff94c）+ 1 个短语：`asm/22_cardlist_scene.s:2439`（render_card_list_frame_tail）“update the stats, attribute and name panels” → “update the stats panel, the scrollbar sort key popup and the name panel”（短语先于名称替换）。
- 只读检查列出待替换注释 18 处：080fefaa、080ff918、080ff94c、08100cc4、08101574、081016a4、08106eb8、08106ebc、08107198（F22 plate，按名称对替换后句意不变；080ff94c 自身改名后其 plate 同时随新增名称对替换）；0810796c、08107bdc、0810823c（本段新 plate 覆盖）；0810893c、081089d4、0810a190、0810a8c0、0810a8d4（F23 后续段 plate）；08101194（F22 EOL）。

## carve 计划 (R7)

`asm/rom.s` 的 `.incbin "roms/2343.gba", 0x1E60A64, 0x728` → 标签 `forb_ltd_lists_page_step_fns:  @ 0x09e60a64` + 10 个 `.word`（`init_card_list_scene_state+1`、`tick_card_list_scene_mode2_init+1`、`finish_card_list_page_and_save_options+1`、`init_card_list_bg_scroll+1`、`tick_card_list_scene_mode0_exit+1`、`return_one_puzzle_card_list_stub__0810893c+1`、`clear_card_display_work_buf+1`、`transition_banlist_pass_to_card_list+1`、`return_one_puzzle_deck_init_stub__081089d4+1`、`0`）+ `.incbin 0x1E60A8C, 0x700`；断言 0x28 + 0x700 = 0x728。指针值由 ROM 字节生成，并逐项断言等于 asm 标签地址 + 1。代码侧 `081085b0` 建 REF。

验证：在 `output/ghidra-runs/F23-Seg-1/carvetest/rom.s` 副本上连续运行两次（第二次输出 `already carved`），把新名换回旧名后以 as/ld/objcopy 构建，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（`carve-test-sha1.txt`，diff 见 `carve-test.diff`）。carve 引用本段新名，须在 project（Ghidra 改名导出）之后运行，`land.sh` 的顺序满足。

注意：此表让 rom.s 按名引用 9 个函数；后续段若改其中的函数名（Seg-2 的步骤 1、3..8），须同步修改 rom.s。

## §5.1 登记 (Rule 3)

| 所属段 | 范围（右端不含） | 字节 | 引用证据 |
|---|---|---:|---|
| F23-Seg-1 | `0x08107bd4..0x08107bdc` | 8 | `--expect-zero` 为 ZERO；全 ROM 2 字节对齐 word（原值/+1）、Thumb BL、源码按名引用均为零。静态解码为两个 `movs r0,#1; bx lr` 桩，保留原字节 |
| F23-Seg-1 | `0x08107e58..0x08107e5c` | 4 | 同上；`movs r0,#1; bx lr` |
| F23-Seg-1 | `0x081081b0..0x081081bc` | 12 | 同上；`push {lr}; bl copy_card_icon_tiles_to_vram; movs r0,#1; pop {r1}; bx r1`，无调用者 |

## 新增 constants / 全局

13 个 equate（见上表）进 `constants/card_list.inc`；无新 RAM 标签。

## 待办登记（交 driver 写入 backlog）

- `constants/ewram.inc:782` `gPuzzleCursorState`（0x02006c30）实为卡表选项存档字节（本段 081085fe、0810870e 证据），名称待订正。
- `copy_card_icon_tiles_to_vram`（0810a8e4，Seg-4）载入浮窗框 tile；`set_card_stats_sprite_position`（0810a8d4，Seg-4）与 set_card_list_panel_position 功能相同。
- 0x09e60a8c 第二组步骤表由 Seg-2 carve（0x08108b18 引用）。

## 求助

无。
