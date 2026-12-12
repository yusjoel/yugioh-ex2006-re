# Refine Proposal: F22-Seg-3 [08100238..08101068)

## 一、段测绘

路线图 [22_cardlist_scene.md](22_cardlist_scene.md) §五第 3 段，3,632 B（`asm/22_cardlist_scene.s` L4970..6826）。段内 8 个原生函数，109 个 word，全部为池槽（无跳表）；自动名 `DAT_`×97、`PTR_<sym>_`×12。段内无 `ROM_INCBIN`/`.byte`，`.zero 0x2` 对齐若干。`render_card_name_gfx_type_text`（08100ab0）Ghidra 入边与全 ROM raw/OR1 均为 0，作为已解码函数保留，plate 注明。

|入口|原名|Ghidra 入边|
|---|---|---|
|08100238|render_card_list_entry_row|080fe1bc, 08100034, 080feea2 (BL)|
|08100968|dispatch_render_card_name_with_flags|08100498|
|08100980|render_card_name_label|08100972|
|08100ab0|render_card_name_gfx_type_text|0|
|08100b70|render_card_list_visible_slots|080fe1b0, 0810002c, 080feea8|
|08100cc4|render_card_list_row_sprites_oam|080fefd4|
|08100d70|render_deck_count_diff_label|080fe18c, 080fe462|
|08100f38|render_game_text_centered_label|080fe192, 080fe7b6|

段外读取的 ROM 数据（全部 R7 处理，见 §五）：`0x09e5ff98/b0/c8/e0`、`0x09e5fff8`（已有 `card_list_text_tile_ranges`）、`0x09e6012c`、`0x09e50ff4`、`0x09e28db4`、`0x09e2a1b4`、`0x09e2cdb4`。

## 二、数据块分类（Rule 2/3）

段内无原始块。段外被读块的引用证据：`ref_scan.py` 的 word 索引只收 `0x08000000..0x08200000` 的值（`tools/asm-regen/ref_scan.py:117`），对 0x09e… 目标恒报 ZERO（实测 `scan --block 0x1e5ff98:0x60` 等 6 块均 ZERO），因此改用全 ROM 4 字节对齐小端 word 扫描（范围内命中）：

|块|全 ROM word 命中|判定|
|---|---|---|
|09e5ff98 +0x18|081003d4, 08100534, 08100c08, 08100d6c（本段池槽）|carve `card_list_text_xy_mode0`|
|09e5ffb0 +0x18|08100c1c|carve `card_list_text_xy_mode1_timer`|
|09e5ffc8 +0x18|08100c28|carve `card_list_text_xy_mode2`|
|09e5ffe0 +0x18|08100cb0|carve `card_list_text_xy_mode3`|
|09e6012c +8|0810105c|carve `card_list_banlist_title_colors`|
|09e50ff4 +2|08100aac|carve `card_name_ellipsis_dot_str`|
|09e28db4 +0xa00|08100558, 081005c4, 08109808（F23 switch case 6）；另 086c61a0 命中 09e29351（落在 ROM 末段图形/压缩数据内，奇地址非对齐指针）|标签 `card_attribute_icon_sheet`|
|09e2a1b4 +0x1600|081005cc, 08109818（case 7）；另 08cd8570/08d4ad58/09f4a60c 命中块内奇偶非起始地址（数据区）|标签 `card_race_icon_sheet`|
|09e2cdb4 +0x800|08100560, 08109828（case 8）；另 082f3300/085f4f68 命中块内非起始地址（数据区）|标签 `card_spell_trap_icon_sheet`|

三张图标表的起点均为现有 `.incbin "graphics/bin/ui-misc/switch_sheets/case_{6,7,8}_…bin"` 的文件起点，只插标签不改字节；块内非起点命中不影响标签放置。

## 三、关键结构（R6，置信度 high，除另注）

- `card_stats_table` 每卡 11 半字，字段 3 ATK、4 DEF、5 等级、6 种族、7 属性、8 子类、9 魔陷细分（ROM 抽查：卡 1 = 4007,0,1,3000,2500,8,1,1,0,0,0，即青眼白龙；与 `doc/dev/data-structure/card-attributes.md` 枚举一致：种族 0x15 幻神兽、0x16 魔法、0x17 陷阱）。`08100238` 列表路径 `081004c4..081004dc` 读字段 7/6/9，`081006c0..08100704` 读字段 6/3/4/5。
- 文字区间位置表 09e5ff98：4 张 × 6 项 (列, 行) 半字对。`draw_card_list_text_tilemap` `08100bde..08100c30` 按模式选表：模式 0→09e5ff98，模式 1 且 `gCardListState+0x16` bit5→09e5ffb0（否则落到 09e5ffe0），模式 2→09e5ffc8，模式 3→09e5ffe0；`08100c34..08100c88` 以 `card_list_text_tile_ranges` 第 n 项写两行 count/2 个 tilemap（|0x9000），位置 = 表项 n。行 0..3 项另由 `08100262`、`08100414`、`08100cf6` 固定取模式 0 表。
- `gCardListView+0/+2/+4`：+0 为文字区间 tilemap 重绘掩码（bit n 对应区间 n，bit4 另清屏幕块 28 全 0x800 B，`08100b7a`），+2 为行文字 tile 重绘掩码，+4 为行 tilemap 重绘掩码（`0810026e`、`08100290`），处理后清零（`08100c9c`、`08100952`）。与 Seg-2 `refresh_card_list_display` 置 15 吻合。
- 列表视图环形槽：s = (首行 +0x10 + 行) mod 4（`08100400..0810040e`、`08100bbe..08100bcc`、`08100d00..08100d0e`），文字区间 s 与 OBJ 图标块 `0x06010000/0x06010200 + s*0x80` 由此复用。
- `player_card_inventory_base` 半字：低字节 bits7:4 由 `read_card_list_type_hi_nibble` 读出作为 5 格点数（`08100798..081007e4`）；byte1 bits1:0（m≤2）选标记 tile（网格 0x228+2m/0x229+2m，列表 0x224+m），byte1 bit4 在模式 0 加旗标 tile。各位的游戏语义未从本段代码得出，常量与 EOL 仅描述位与 tile（置信度 high 于位/tile 关系，语义未命名）。
- 列表行第 y+2 行（`08100712..081007e4`）：模式非 3 时依次写 0xa221 + 子表 0 计数、0xa222 + 子表 1+3 计数、0xa223 + 子表 2 计数（`search_card_list_subtable_by_key`），x+20 起 5 格点数；随后非魔陷卡写 0xa21f + 等级数字（x+7/8）、0xa21d（x+10）+ ATK 四位、0xa21e（x+15）+ DEF 四位。0xa21f/0xa21d/0xa21e 分别称等级/ATK/DEF 图标，依据为紧随的数字字段，置信度 med。
- `render_deck_count_diff_label`：d = 计数表第 1 项（卡组张数）− 第 5 项；字符串 0x6c1/0x6c2/0x6c3 经 `game_str_id_remap_table`（ROM 0x250）映射为行 792/793/794，`text/game-strings/en.txt` 分别为 "Can exchange cards w/your Side Deck."、"Move %s cards to your Deck."、"Move %s cards to your Side Deck."。故模式 1 为副卡组交换，计数表第 5 项是交换前的卡组张数目标（现有常量名 `CARD_LIST_COUNT_SLOT5_OFFSET` 保持，语义写入 EOL/本文）。
- `render_game_text_centered_label`：仅模式 3，字符串 0x6c8+区段 → 行 799..802 "All Forbidden/Limited Cards"/"Forbidden Cards"/"Limited Cards"/"Semi-Limited Cards"，前景样式 0x100 | 09e6012c[区段]（13,10,14,12）。
- `0x09e50ff4`：ROM 字节 `2e 00 00 00`，位于 SDK 断言串池（前为 `FER_STATE_HANDLE`，后为 `inc/nitro/g2_oam.h`）中的独立串 "."；`render_card_name_label` 在卡名长于 26 字节时以 X 157、162 画两次（`08100a40..08100a6e`），形成省略号。

## 四、函数改名（C11）与 plate

|入口|原名|新名|依据|
|---|---|---|---|
|08100238|render_card_list_entry_row|redraw_card_list_entry_rows|按 +2/+4 掩码重绘 4 个可见行（网格与列表两条路径，含文字、OBJ 图标与统计 tilemap），原名单数且只说 entry row。|
|08100ab0|render_card_name_gfx_type_text|render_localized_and_encoded_card_names|只取本地化名与编码名各画两次，无图形/类型。|
|08100b70|render_card_list_visible_slots|draw_card_list_text_tilemap|把文字 tile 区间映射到屏幕块 28 tilemap；本模块中 slot 指卡槽精灵，原名误导。|

保留：dispatch_render_card_name_with_flags、render_card_name_label、render_card_list_row_sprites_oam、render_deck_count_diff_label、render_game_text_centered_label（名与行为一致）。新名全库唯一；ApplyPlan check 报全库注释待替换 0 处。Seg-2 `080fffc4` plate 中 "redraw the visible slots and entry row" 为描述性文字（非符号），本段不改，建议后续订正为 draw_card_list_text_tilemap / redraw_card_list_entry_rows。

8 份 plate（ASCII）：

- `08100238`: Redraw the four entry rows flagged in gCardListView+2 (text tiles) and +4 (tilemap). Entries come from gCardListView+0x74 (low 12 bits card ID) and row positions from card_list_text_xy_mode0. Grid view (gCardListState+0x16 bit 0): a +2 bit clears text range i of card_list_text_tile_ranges; a +4 bit clears screen block 28 rows y and y+2 and draws up to ten cards three tiles apart (index (top row +0x10 + i) * 10 + k, below the count at gCardListView+0x78): mark tiles 0x228+2m and CARD_LIST_GRID_MARK_TILE_RIGHT+2m for player_card_inventory_base byte 1 bits 1:0 = m <= 2, in mode 0 CARD_LIST_GRID_FLAG_TILE when byte 1 bit 4 is set, and in mode 0 section 0 tile 0x210+copies on row y+2 when the entry copies (bits 15:12) exceed 1. List view uses ring slot s = (top row + i) mod 4. A +2 bit with i below the count: set gFontJpCtx+8 bit 0 when the language (gSettings bits 2:0) is not Japanese and set bit 1, call setup_line_buf_pos_and_font(0x15, 2) and dispatch_render_card_name_with_flags, clear text range s and commit_font_tiles_to_vram into it, then tile_2d_row_copy two 4x2 icons to OBJ_TILE_VRAM_BASE and OBJ_TILE_VRAM_BASE_PAGE2 plus s*0x80: card_attribute_icon_sheet and card_race_icon_sheet rows from resolve_card_gfx_row_by_type types 6 and 7 (race 0x15 uses attribute 7); races 0x16 and 0x17 use attribute 8 or 9 and a card_spell_trap_icon_sheet row for field 9 (type 8), or clear the block when field 9 is 0. Without an entry only the text range is cleared. A +4 bit clears parts of rows y and y+2; with an entry it draws tile 0x224+m at x-3, the flag tiles CARD_LIST_ROW_FLAG_TILE_LEFT/RIGHT in mode 0, and outside mode 3 the search_card_list_subtable_by_key counts (keys 0, 1+3 and 2) with their icons plus five pips from read_card_list_type_hi_nibble on row y+2. Spells or traps (race 0x16/0x17) then clear x+7..x+19 of row y+2 and stop; other cards, in every mode, show the level icon and digit, then ATK and DEF as four digits with blank leading zeros, or CARD_LIST_ROW_STAT_UNKNOWN_TILE when bit 15 is set. Finally clear gCardListView+2 and +4 and return 1.
- `08100968`: Call render_card_name_label(r0 card ID, gCardListState+0x16 bit 1).
- `08100980`: Draw the name of card r0 into the line buffer. When r1 is nonzero and the language (gSettings bits 2:0) is Japanese use get_encoded_card_name, otherwise get_localized_card_name with the language. Copy at most 26 bytes to a stack buffer (NUL terminated), set gFontJpCtx+8 bit 1 and draw it at (1, 2) with PACK_TEXT_OUTLINE_PARAM and PACK_TEXT_FOREGROUND_PARAM through text_render_wrapper. For a longer name also set bit 0, load font_jp_base_table entry 3 into gFontJpCtx+4, draw card_name_ellipsis_dot_str at X 157 and 162, Y 3 with both styles, then clear bit 0 and reload the font base from bit 1. Return 1.
- `08100ab0`: No direct calls or pointer words reference this entry. For card r0 copy get_localized_card_name with the language (gSettings bits 2:0) to a stack buffer, at most 30 bytes plus NUL, clear gFontJpCtx+8 bit 1 and draw it with text_render_wrapper at (3, 6) style 8 and (2, 6) style 0xe. Copy get_encoded_card_name the same way and draw it at (1, 1) style 8 and (0, 1) style 7. Return 1.
- `08100b70`: Map the text tile ranges flagged in gCardListView+0 into screen block 28. Mask bit 4 first clears 0x800 bytes of the block. For mask bits n = 0..5: bits 0..3 are skipped in grid view (gCardListState+0x16 bit 0) and use ring slot (top row +0x10 + n) mod 4 of card_list_text_tile_ranges; bits 4 and 5 use ranges 4 and 5. The position (column, row) is entry n of card_list_text_xy_mode0, _mode1_timer (mode 1 with +0x16 bit 5), _mode2 or _mode3 (mode 3, or mode 1 without bit 5). Write two rows of count/2 entries first_tile + k with CARD_LIST_TILEMAP_PAL9. Clear gCardListView+0 and return 1.
- `08100cc4`: List view only (gCardListState+0x16 bit 0 clear): for rows 0..3 below the entry count gCardListView+0x78, with ring slot s = (top row +0x10 + row) mod 4 and the row position from card_list_text_xy_mode0, call write_oam_entry_priority_aware twice with flags 0x40: X (column + 0x17) * 8 with tile 2s, and X (column + 0x15) * 8 with tile 2s + 8, Y row * 8, priority bits 0xc00. Return 1.
- `08100d70`: Mode 1 only (gCardListState+0). Let d = gCardListState+CARD_LIST_DECK_COUNT_OFFSET minus +CARD_LIST_COUNT_SLOT5_OFFSET; set gFontJpCtx+8 bit 0 when the language (gSettings bits 2:0) is not Japanese, clear bit 1 and call setup_line_buf_pos_and_font(0x19, 2). d = 0 selects CARD_LIST_SIDE_DECK_EXCHANGE_GAME_STR. Otherwise format |d| with format_decimal_with_sign_neg (Japanese) or format_decimal_with_sign_pos and expand CARD_LIST_MOVE_TO_DECK_GAME_STR (d < 0) or CARD_LIST_MOVE_TO_SIDE_DECK_GAME_STR (d > 0) with expand_format_text_to_buf. Center at X 0x60 - strlen*5/2 + 2 (+3 in Japanese, at least 1), draw at X-1 and X+1 style 8 and X style 0xe on Y 1, then clear range 5 of card_list_text_tile_ranges and commit_font_tiles_to_vram into it. Return 1.
- `08100f38`: Mode 3 only (gCardListState+0). Set gFontJpCtx+8 bit 0 when the language (gSettings bits 2:0) is not Japanese, set bit 1 and call setup_line_buf_pos_and_font(0x19, 2). Read game string 0x6c8 + section (gCardListState+4) for the language, set X = 0x60 - strlen*3 (at least 1), draw it at X-1 and X+1 with style 0x108 and at X with 0x100 | card_list_banlist_title_colors[section] on Y 0, then clear range 5 of card_list_text_tile_ranges and commit_font_tiles_to_vram into it. Return 1.

## 五、九栏槽

EQ/REF/KEEP 含义同 F22-Seg-1/2。VRAM 目标 16 槽导出后钉为符号（plan.json `pins`）：`bg_character_block2_base`、`BG_SCREENBLOCK_28_BASE`、`OBJ_TILE_VRAM_BASE`、`OBJ_TILE_VRAM_BASE_PAGE2`。

|槽|原值|类型|符号|槽名|EOL|
|---|---|---|---|---|---|
|081003cc|0202f3c0|REF|gCardListView|lit_gcardlistview_03cc|Row masks at +2 (text tiles) and +4 (tilemap), entry array +0x74 and count +0x78.|
|081003d0|0202a4d0|REF|gCardListState|lit_gcardliststate_03d0|Grid flag +0x16 bit 0, mode +0, section +4 and top row +0x10.|
|081003d4|09e5ff98|REF|card_list_text_xy_mode0|lit_card_list_text_xy_mode0_03d4|Rows 0..3 use (column, row) 4,6 4,9 4,12 4,15 in screen block 28.|
|081003d8|09e5fff8|REF|card_list_text_tile_ranges|lit_card_list_text_tile_ranges_03d8|Grid view clears text tile range i of row i in char block 2.|
|081003dc|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_03dc|Text tiles start at first_tile * 32.|
|081003e0|0600e000|REF|BG_SCREENBLOCK_28_BASE|lit_bg_screenblock_28_base_03e0|Grid cells: three tiles per card, ten cards per row.|
|081003e4|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_03e4|Halfword per card; byte 1 bits 1:0 pick the mark, bit 4 adds tile 0x227.|
|081003e8|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_03e8|Palette bank 10 bits ORed into the tilemap entry.|
|081003ec|00000229|EQ|CARD_LIST_GRID_MARK_TILE_RIGHT|lit_card_list_grid_mark_tile_right_03ec|Right mark tile 0x229 + 2*mark; the left tile is 0x228 + 2*mark.|
|081003f0|0000b227|EQ|CARD_LIST_GRID_FLAG_TILE|lit_card_list_grid_flag_tile_03f0|Mode 0: tile 0x227 palette 11 in the third cell column when byte 1 bit 4 is set.|
|08100530|0202a4d0|REF|gCardListState|lit_gcardliststate_0530|Top row +0x10 gives the entry and the ring slot (top + row) mod 4.|
|08100534|09e5ff98|REF|card_list_text_xy_mode0|lit_card_list_text_xy_mode0_0534|Row position of on-screen row i.|
|08100538|09e5fff8|REF|card_list_text_tile_ranges|lit_card_list_text_tile_ranges_0538|Text tile range of ring slot (top + row) mod 4.|
|0810053c|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_053c|Selector bits at +8 (bit 0 non-Japanese, bit 1 set) and font base at +4.|
|08100540|02000000|REF|EWRAM_BASE|lit_ewram_base_0540|EWRAM base combined with GSETTINGS_OFFSET to read the language.|
|08100544|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_0544|Offset of gSettings from EWRAM_BASE; bits 2:0 are the language.|
|08100548|09e5f854|KEEP|(保留现有引用)|lit_font_jp_base_table_0548|Font base indexed by gFontJpCtx+8 bit 1 plus 2 * bit 0.|
|0810054c|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_054c|Name text tiles of the ring slot range.|
|08100550|098169b8|KEEP|(保留现有引用)|lit_card_stats_table_0550|Fields 6 race, 7 attribute and 9 spell/trap type pick the two icons.|
|08100554|06010000|REF|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_0554|First icon (attribute) at ring slot * 0x80.|
|08100558|09e28db4|REF|card_attribute_icon_sheet|lit_card_attribute_icon_sheet_0558|0x100 bytes per row from resolve_card_gfx_row_by_type(6, attribute).|
|0810055c|06010200|REF|OBJ_TILE_VRAM_BASE_PAGE2|lit_obj_tile_vram_base_page2_055c|Second icon (race or spell/trap type) at ring slot * 0x80.|
|08100560|09e2cdb4|REF|card_spell_trap_icon_sheet|lit_card_spell_trap_icon_sheet_0560|Spell/trap type row from resolve_card_gfx_row_by_type(8, field 9).|
|081005c0|06010000|REF|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_05c0|First icon (attribute) at ring slot * 0x80.|
|081005c4|09e28db4|REF|card_attribute_icon_sheet|lit_card_attribute_icon_sheet_05c4|0x100 bytes per row from resolve_card_gfx_row_by_type(6, attribute).|
|081005c8|06010200|REF|OBJ_TILE_VRAM_BASE_PAGE2|lit_obj_tile_vram_base_page2_05c8|Second icon (race or spell/trap type) at ring slot * 0x80.|
|081005cc|09e2a1b4|REF|card_race_icon_sheet|lit_card_race_icon_sheet_05cc|Race row from resolve_card_gfx_row_by_type(7, race).|
|081007a4|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_07a4|Clear the ring slot text tiles when the row has no entry.|
|081007a8|0600e000|REF|BG_SCREENBLOCK_28_BASE|lit_bg_screenblock_28_base_07a8|List row: mark at x-3, counts and pips on row y+2.|
|081007ac|0202a4d0|REF|gCardListState|lit_gcardliststate_07ac|Mode +0 (3 skips the counts) and top row +0x10.|
|081007b0|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_07b0|Byte 1 bits 1:0 pick tile 0x224+mark; bit 4 adds two flag tiles in mode 0.|
|081007b4|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_07b4|Palette bank 10 bits ORed into the tilemap entry.|
|081007b8|0000b22e|EQ|CARD_LIST_ROW_FLAG_TILE_LEFT|lit_card_list_row_flag_tile_left_07b8|Mode 0: tile 0x22e palette 11 at x-2 when byte 1 bit 4 is set.|
|081007bc|0000b22f|EQ|CARD_LIST_ROW_FLAG_TILE_RIGHT|lit_card_list_row_flag_tile_right_07bc|Mode 0: tile 0x22f palette 11 at x-1 when byte 1 bit 4 is set.|
|081007c0|098169b8|KEEP|(保留现有引用)|lit_card_stats_table_07c0|Fields 3 ATK, 4 DEF, 5 level and 6 race.|
|081007c4|0000ffff|EQ|CARD_STAT_VALUE_MISSING|lit_card_stat_value_missing_07c4|ATK or DEF 0xffff is zeroed for the digits, but its raw bit 15 shows CARD_LIST_ROW_STAT_UNKNOWN_TILE.|
|081007c8|0000a221|EQ|CARD_LIST_ROW_COUNT0_ICON_TILE|lit_card_list_row_count0_icon_tile_07c8|Icon at y+2, x before the subtable 0 count digit.|
|081007cc|00000202|EQ|CARD_LIST_DIGIT_TILE_BASE|lit_card_list_digit_tile_base_07cc|Digit tile 0x202 + n for the subtable counts.|
|081007d0|0000a222|EQ|CARD_LIST_ROW_COUNT1_ICON_TILE|lit_card_list_row_count1_icon_tile_07d0|Icon at y+2, x+2 before the subtable 1 + 3 count digit.|
|081007d4|0000a223|EQ|CARD_LIST_ROW_COUNT2_ICON_TILE|lit_card_list_row_count2_icon_tile_07d4|Icon at y+2, x+4 before the subtable 2 count digit.|
|081007d8|0000a220|EQ|CARD_LIST_ROW_PIP_TILE|lit_card_list_row_pip_tile_07d8|Five cells at y+2, x+20: pip while k < inventory low byte bits 7:4.|
|08100804|0600e000|REF|BG_SCREENBLOCK_28_BASE|lit_bg_screenblock_28_base_0804|Spell and trap rows clear 13 tiles from y+2, x+7.|
|08100850|0600e000|REF|BG_SCREENBLOCK_28_BASE|lit_bg_screenblock_28_base_0850|Level icon and digit at x+7, x+8, then the ATK icon and digits.|
|08100854|0000a21f|EQ|CARD_LIST_ROW_LEVEL_ICON_TILE|lit_card_list_row_level_icon_tile_0854|Tile before the level digit; minus 2 gives the ATK icon at x+10.|
|08100858|00000202|EQ|CARD_LIST_DIGIT_TILE_BASE|lit_card_list_digit_tile_base_0858|Level digit tile 0x202 + field 5.|
|0810085c|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_085c|Palette bank 10 bits ORed into the tilemap entry.|
|08100860|0000a20f|EQ|CARD_LIST_ROW_STAT_UNKNOWN_TILE|lit_card_list_row_stat_unknown_tile_0860|ATK with bit 15 set: clear three digits and draw this tile at x+14.|
|0810089c|00000202|EQ|CARD_LIST_DIGIT_TILE_BASE|lit_card_list_digit_tile_base_089c|ATK digit tile 0x202 + digit; leading zeros are blank 0xa000.|
|081008a0|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_08a0|Palette bank 10 bits ORed into the tilemap entry.|
|081008e4|0600e000|REF|BG_SCREENBLOCK_28_BASE|lit_bg_screenblock_28_base_08e4|DEF icon at x+15 and DEF digits at x+16..19 on row y+2.|
|081008e8|0000a21e|EQ|CARD_LIST_ROW_DEF_ICON_TILE|lit_card_list_row_def_icon_tile_08e8|Tile before the DEF digits.|
|081008ec|0000a20f|EQ|CARD_LIST_ROW_STAT_UNKNOWN_TILE|lit_card_list_row_stat_unknown_tile_08ec|DEF with bit 15 set: clear three digits and draw this tile at x+19.|
|08100920|00000202|EQ|CARD_LIST_DIGIT_TILE_BASE|lit_card_list_digit_tile_base_0920|DEF digit tile 0x202 + digit; leading zeros are blank 0xa000.|
|08100924|ffffa000|EQ|CARD_LIST_TILEMAP_PAL10|lit_card_list_tilemap_pal10_0924|Palette bank 10 bits ORed into the tilemap entry.|
|0810097c|0202a4d0|REF|gCardListState|lit_gcardliststate_097c|Flag +0x16 bit 1 is passed as r1 to render_card_name_label.|
|081009a8|02000000|REF|EWRAM_BASE|lit_ewram_base_09a8|EWRAM base combined with GSETTINGS_OFFSET to read the language.|
|081009ac|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_09ac|Offset of gSettings from EWRAM_BASE; bits 2:0 are the language.|
|081009d8|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_09d8|Offset of gSettings from EWRAM_BASE; bits 2:0 are the language.|
|08100a9c|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_0a9c|Bit 1 of +8 is set; bit 0 selects the dot font for long names.|
|08100aa0|00008108|EQ|PACK_TEXT_OUTLINE_PARAM|lit_pack_text_outline_param_0aa0|Outline glyph style of the name and the dots.|
|08100aa4|00000107|EQ|PACK_TEXT_FOREGROUND_PARAM|lit_pack_text_foreground_param_0aa4|Foreground glyph style of the name and the dots.|
|08100aa8|09e5f854|KEEP|(保留现有引用)|lit_font_jp_base_table_0aa8|Font base indexed by gFontJpCtx+8 bit 1 plus 2 * bit 0.|
|08100aac|09e50ff4|REF|card_name_ellipsis_dot_str|lit_card_name_ellipsis_dot_str_0aac|String '.' drawn at X 157 and 162 after a name cut at 26 bytes.|
|08100ae0|02000000|REF|EWRAM_BASE|lit_ewram_base_0ae0|EWRAM base combined with GSETTINGS_OFFSET to read the language.|
|08100ae4|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_0ae4|Offset of gSettings from EWRAM_BASE; bits 2:0 are the language.|
|08100b38|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_0b38|Clear bit 1 of the selector byte at +8.|
|08100bd0|0202f3c0|REF|gCardListView|lit_gcardlistview_0bd0|Mask at +0: bit n maps text range n; bit 4 also clears screen block 28.|
|08100bd4|0600e000|REF|BG_SCREENBLOCK_28_BASE|lit_bg_screenblock_28_base_0bd4|Clear 0x800 bytes when mask bit 4 is set.|
|08100bd8|0202a4d0|REF|gCardListState|lit_gcardliststate_0bd8|Grid flag +0x16 bit 0 skips rows 0..3; top row +0x10 picks the ring slot.|
|08100bf4|0202a4d0|REF|gCardListState|lit_gcardliststate_0bf4|Mode +0 selects the position table; mode 1 also tests +0x16 bit 5.|
|08100c08|09e5ff98|REF|card_list_text_xy_mode0|lit_card_list_text_xy_mode0_0c08|Mode 0 positions of text ranges 0..5.|
|08100c1c|09e5ffb0|REF|card_list_text_xy_mode1_timer|lit_card_list_text_xy_mode1_timer_0c1c|Mode 1 with the deck timer bit (+0x16 bit 5).|
|08100c28|09e5ffc8|REF|card_list_text_xy_mode2|lit_card_list_text_xy_mode2_0c28|Mode 2 positions of text ranges 0..5.|
|08100cb0|09e5ffe0|REF|card_list_text_xy_mode3|lit_card_list_text_xy_mode3_0cb0|Mode 3, and mode 1 without the deck timer bit.|
|08100cb4|09e5fff8|REF|card_list_text_tile_ranges|lit_card_list_text_tile_ranges_0cb4|Range r: count/2 tiles per row over two rows from first_tile.|
|08100cb8|ffff9000|EQ|CARD_LIST_TILEMAP_PAL9|lit_card_list_tilemap_pal9_0cb8|Palette bank 9 bits ORed into the text tilemap entries.|
|08100cbc|0600e000|REF|BG_SCREENBLOCK_28_BASE|lit_bg_screenblock_28_base_0cbc|Entry at (row * 32 + column) * 2.|
|08100cc0|0202f3c0|REF|gCardListView|lit_gcardlistview_0cc0|Clear the redraw mask at +0.|
|08100d64|0202a4d0|REF|gCardListState|lit_gcardliststate_0d64|Grid flag +0x16 bit 0 skips the sprites; top row +0x10 gives the ring slot.|
|08100d68|0202f3c0|REF|gCardListView|lit_gcardlistview_0d68|Entry count at +0x78 limits the rows.|
|08100d6c|09e5ff98|REF|card_list_text_xy_mode0|lit_card_list_text_xy_mode0_0d6c|Sprites at X (column + 0x17) * 8 and (column + 0x15) * 8, Y row * 8.|
|08100df4|0202a4d0|REF|gCardListState|lit_gcardliststate_0df4|Mode +0 must be 1; counts at +0x1a16 and +0x1a1e.|
|08100df8|00001a16|EQ|CARD_LIST_DECK_COUNT_OFFSET|lit_card_list_deck_count_offset_0df8|Current Deck count (count table entry 1).|
|08100dfc|00001a1e|EQ|CARD_LIST_COUNT_SLOT5_OFFSET|lit_card_list_count_slot5_offset_0dfc|Count table entry 5, subtracted from the Deck count.|
|08100e00|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_0e00|Bit 0 of +8 is non-Japanese, bit 1 is cleared.|
|08100e04|02000000|REF|EWRAM_BASE|lit_ewram_base_0e04|EWRAM base combined with GSETTINGS_OFFSET to read the language.|
|08100e08|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_0e08|Offset of gSettings from EWRAM_BASE; bits 2:0 are the language.|
|08100e0c|09e5f854|KEEP|(保留现有引用)|lit_font_jp_base_table_0e0c|Font base indexed by gFontJpCtx+8 bit 1 plus 2 * bit 0.|
|08100e10|000006c1|EQ|CARD_LIST_SIDE_DECK_EXCHANGE_GAME_STR|lit_card_list_side_deck_exchange_game_str_0e10|Zero difference: 'Can exchange cards w/your Side Deck.'|
|08100e14|08000f40|KEEP|(保留现有引用)|lit_game_str_pointer_table_0e14|Six language pointers per string row from game_str_id_to_row.|
|08100e18|09db9c10|KEEP|(保留现有引用)|lit_game_str_ja_0e18|Base added to the selected string offset.|
|08100e44|000006c2|EQ|CARD_LIST_MOVE_TO_DECK_GAME_STR|lit_card_list_move_to_deck_game_str_0e44|Negative difference: 'Move %s cards to your Deck.'|
|08100f1c|000006c3|EQ|CARD_LIST_MOVE_TO_SIDE_DECK_GAME_STR|lit_card_list_move_to_side_deck_game_str_0f1c|Positive difference: 'Move %s cards to your Side Deck.'|
|08100f20|08000f40|KEEP|(保留现有引用)|lit_game_str_pointer_table_0f20|Six language pointers per string row from game_str_id_to_row.|
|08100f24|02000000|REF|EWRAM_BASE|lit_ewram_base_0f24|EWRAM base combined with GSETTINGS_OFFSET to read the language.|
|08100f28|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_0f28|Offset of gSettings from EWRAM_BASE; bits 2:0 are the language.|
|08100f2c|09db9c10|KEEP|(保留现有引用)|lit_game_str_ja_0f2c|Base added to the selected string offset.|
|08100f30|09e5fff8|REF|card_list_text_tile_ranges|lit_card_list_text_tile_ranges_0f30|Range 5 at +0x14 receives the label tiles.|
|08100f34|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_0f34|Range 5 tiles at first_tile * 32.|
|08101040|0202a4d0|REF|gCardListState|lit_gcardliststate_1040|Mode +0 must be 3; section +4 picks the string and color.|
|08101044|02006ed0|REF|gFontJpCtx|lit_gfontjpctx_1044|Bit 0 of +8 is non-Japanese, bit 1 is set.|
|08101048|02000000|REF|EWRAM_BASE|lit_ewram_base_1048|EWRAM base combined with GSETTINGS_OFFSET to read the language.|
|0810104c|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_104c|Offset of gSettings from EWRAM_BASE; bits 2:0 are the language.|
|08101050|09e5f854|KEEP|(保留现有引用)|lit_font_jp_base_table_1050|Font base indexed by gFontJpCtx+8 bit 1 plus 2 * bit 0.|
|08101054|08000f40|KEEP|(保留现有引用)|lit_game_str_pointer_table_1054|Six language pointers per string row from game_str_id_to_row.|
|08101058|09db9c10|KEEP|(保留现有引用)|lit_game_str_ja_1058|Base added to the selected string offset.|
|0810105c|09e6012c|REF|card_list_banlist_title_colors|lit_card_list_banlist_title_colors_105c|Color byte per section ORed with 0x100 for the title foreground.|
|08101060|09e5fff8|REF|card_list_text_tile_ranges|lit_card_list_text_tile_ranges_1060|Range 5 at +0x14 receives the title tiles.|
|08101064|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_1064|Range 5 tiles at first_tile * 32.|

新建常量（`constants/card_list.inc`，17 个）：
- `CARD_LIST_TILEMAP_PAL10` = 0xffffa000：BG tilemap 调色板组 10 位（符号扩展，strh 写入 0xa000）
- `CARD_LIST_TILEMAP_PAL9` = 0xffff9000：BG tilemap 调色板组 9 位（符号扩展，strh 写入 0x9000），文字区间 tilemap 用
- `CARD_LIST_DIGIT_TILE_BASE` = 0x202：数字 0 的 BG tile；数字 n 为 0x202+n（与调色板位相或）
- `CARD_LIST_GRID_MARK_TILE_RIGHT` = 0x229：网格视图标记右 tile 0x229+2*mark（左 tile 0x228+2*mark，mark=持有半字 byte1 bits1:0，<=2 才画）
- `CARD_LIST_GRID_FLAG_TILE` = 0xb227：网格视图模式 0：持有半字 byte1 bit4 置位时第三格 tile 0x227 调色板 11
- `CARD_LIST_ROW_FLAG_TILE_LEFT` = 0xb22e：列表视图模式 0：持有半字 byte1 bit4 置位时 x-2 的 tile 0x22e 调色板 11
- `CARD_LIST_ROW_FLAG_TILE_RIGHT` = 0xb22f：列表视图模式 0：持有半字 byte1 bit4 置位时 x-1 的 tile 0x22f 调色板 11
- `CARD_LIST_ROW_COUNT0_ICON_TILE` = 0xa221：列表行 y+2 第 0 个计数（search_card_list_subtable_by_key 键 0）前的图标 tile
- `CARD_LIST_ROW_COUNT1_ICON_TILE` = 0xa222：列表行 y+2 第 1 个计数（键 1 与键 3 之和）前的图标 tile
- `CARD_LIST_ROW_COUNT2_ICON_TILE` = 0xa223：列表行 y+2 第 2 个计数（键 2）前的图标 tile
- `CARD_LIST_ROW_PIP_TILE` = 0xa220：列表行 y+2 x+20 起 5 格：k < 持有低字节 bits7:4 时画此 tile，否则空白 0xa000
- `CARD_LIST_ROW_LEVEL_ICON_TILE` = 0xa21f：列表行等级数字前的图标 tile；减 2（0xa21d）为 ATK 图标
- `CARD_LIST_ROW_DEF_ICON_TILE` = 0xa21e：列表行 DEF 数字前的图标 tile
- `CARD_LIST_ROW_STAT_UNKNOWN_TILE` = 0xa20f：ATK/DEF bit15 置位（0xffff）时末位显示的 tile，前三位清空
- `CARD_LIST_SIDE_DECK_EXCHANGE_GAME_STR` = 0x6c1：game string 0x6c1 "Can exchange cards w/your Side Deck."（卡组张数差为 0）
- `CARD_LIST_MOVE_TO_DECK_GAME_STR` = 0x6c2：game string 0x6c2 "Move %s cards to your Deck."（卡组张数少于计数表第 5 项）
- `CARD_LIST_MOVE_TO_SIDE_DECK_GAME_STR` = 0x6c3：game string 0x6c3 "Move %s cards to your Side Deck."（卡组张数多于计数表第 5 项）

复用：`GSETTINGS_OFFSET`、`CARD_LIST_DECK_COUNT_OFFSET`、`CARD_LIST_COUNT_SLOT5_OFFSET`、`PACK_TEXT_OUTLINE_PARAM`(0x8108)、`PACK_TEXT_FOREGROUND_PARAM`(0x107，与前者成对的字形样式)、`CARD_STAT_VALUE_MISSING`(0xffff，与 ATK/DEF 比较)。0x202 现有同值常量 `GPRNG_STEP_IDX_OFF`/`LP_DELTA_PREFIX_TILE_MODE0`/`SURVIVAL_OBJ_ATTR2_TILE202_PAL0`、0x6c2 现有 `PACK_CARD_OUTLINE_FRAME_TOTAL_OFF` 语义均不同，故新建。无新 RAM 全局。

## 六、段外 ROM 数据（R7，`carve.py`）

`output/ghidra-runs/F22-Seg-3/carve.py` 幂等改 `asm/rom.s`（已在临时副本验证两次运行第二次 0 改动；结构化部分单独汇编与 ROM 0x1E5FF98+0x60、0x1E6012C+8、0x1E50FF4+2 逐字节一致）：

1. `.incbin 0x1E5FF98, 0x60` → `card_list_text_xy_mode0`/`_mode1_timer`/`_mode2`/`_mode3` 各 12 个 `.hword`（列表行 4,6 4,9 4,12 4,15；区间 4/5：12,0 0,0 | 12,0 1,3 | 6,1 0,0 | 12,0 3,3）。0x60 缺口完全消除。
2. `.incbin 0x1E6012C, 0x8` → `card_list_banlist_title_colors: .hword 13, 10, 14, 12`。
3. `.incbin 0x1E507F0, 0x7FE4` → `.incbin 0x1E507F0, 0x804` + `card_name_ellipsis_dot_str: .asciz "."` + `.incbin 0x1E50FF6, 0x77DE`（总长 0x7FE4 断言）。
4. switch_sheets `case_6/7/8` 三行 `.incbin` 前插 `card_attribute_icon_sheet`/`card_race_icon_sheet`/`card_spell_trap_icon_sheet`（若 bin 文件存在则断言与 ROM 一致）。

上述 9 个标签同时列入 plan `target_labels`（Ghidra USER 标签）。F23 `08109808/18/28` 三个 switch 池槽同值，可在 F23 细化时引用这三个标签。

## 七、§5.1

无新增（段内无原始块）。

## 八、求助

无阻塞项。可选确认：`player_card_inventory_base` byte1 bits1:0 / bit4 与低字节 bits7:4 的游戏语义（本段只按位描述）。
