# Refine Proposal: F22-Seg-4 [08101068..08101e2c)

## 一、段测绘

路线图 [22_cardlist_scene.md](22_cardlist_scene.md) §五第 4 段，3,524 B（`asm/22_cardlist_scene.s` L6825..8650）。段内 15 个原生函数，124 个 word，全部为池槽（无跳表）；自动名 `DAT_`×110、`PTR_<sym>_`×14。段内无 `ROM_INCBIN`/`.byte`（仅 `.zero 0x2` 对齐）。

|入口|原名|Ghidra 入边|
|---|---|---|
|08101068|load_card_full_frame_tiles_and_palettes|080fe1ca|
|081011c4|card_list_tile_renderer|080fe26a, 08100020, 080fee72|
|0810133c|setup_card_list_bg2_tilemap|080fe26e, 08100024, 080fee80|
|08101454|dispatch_card_frame_tile_load_by_type|080fe286, 08100038, 080fe3be, 080fe656, 080fe8f0, 080feb74, 080feb7e, 080fefa6, 080ff5b4, 080ff5ec, 080ff620, 080ff668, 080ff8b6, 080ff79e|
|081014e4|clear_all_card_list_slot_flags|08101458, 080fe2ea, 080ff498, 080fe492|
|081014fc|setup_card_list_tile_rows|080fe28a, 0810003c|
|08101574|write_card_list_slot_oam_entries|080fefe6|
|081016a4|write_fixed_card_list_cursor_oam|080fefec|
|081016c0|load_card_mini_frame_tiles_by_type|080fe28e|
|08101764|tick_card_list_slot_highlight_oam|080feff0|
|08101a88|apply_card_frame_palette_animated|080feffa|
|08101ba8|render_deck_timer_digits_oam|080ff008|
|08101c40|query_deck_timer_remaining|08101bbe, 080fe6aa, 080ff4cc, 080ff53e, 080ff7f6, 080ff8e6|
|08101c94|compute_card_frame_palette_index|080ff014|
|08101d0c|write_digit_sprites_for_score|080ff018|

段外读取的 ROM 数据：合并 HUD sheet 内 10 个子块 `0x09e246d4..0x09e25554`、三个 FUN081016c0 sheet `0x09e25674/0x09e25934/0x09e25c34`、`0x09e315b4`（`card_mini_frame_pal_gap+0x20`）、`.incbin 0x1E60010,0xC4` 内 7 张表 `0x09e60010..0x09e600d4`；以及已有标签 `card_mini_frame_pal_{128,144,gap,main}`、`card_image_index`、`card_mini_frame_tile_data`。

## 二、数据块分类（Rule 2/3）

段内无原始块，`ref_scan.py scan --range` 不适用。`ref_scan.py` 的 word 索引只收 0x08200000 以下的值，对 0x09e… 目标恒报 ZERO，故改用全 ROM 4 字节对齐小端 word 扫描（raw 与 |1）：

|目标|全 ROM word 命中 (raw / |1)|处理|
|---|---|---|
|09e246d4|0810117c / 0|rom.s 文件起点标签 `card_list_stat_icon_tiles`（carve，仅插标签）|
|09e247b4|08101184 / 0|Ghidra 标签 `card_list_row_mark_tiles` → rom_data.inc|
|09e24834|0810118c / 0|`card_list_grid_mark_tiles` → rom_data.inc|
|09e24934|0810114c / 0|`card_list_digit_tiles` → rom_data.inc|
|09e24af4|08101158 / 0|`card_list_small_digit_tiles` → rom_data.inc|
|09e24cf4|08101164 / 0|`card_list_obj_tiles_360` → rom_data.inc|
|09e24ef4|0810116c / 0|`card_list_obj_tiles_380` → rom_data.inc|
|09e250f4|08101174 / 0|`card_list_obj_tiles_3a0` → rom_data.inc|
|09e252f4|08101194, 08107960（F23 load_card_mini_frame_tile_and_pal）/ 0|`card_list_count_glyph_tiles` → rom_data.inc|
|09e25414|0810119c / 0|`card_list_scrollbar_tiles` → rom_data.inc|
|09e25674|08101718 / 0|文件起点标签 `card_list_timer_digit_tiles`（carve）|
|09e25934|08101710 / 0|文件起点标签 `card_list_mode1_marker_tiles`（carve）|
|09e25c34|08101758 / 0|文件起点标签 `card_list_mode3_marker_tiles`（carve）|
|09e315b4|08101760 / 0|pal_gap.bin 内，`card_list_mode3_marker_palette` → rom_data.inc|
|09e60010|081017c4 / 0|carve `card_list_section_count_xy`|
|09e60020|081017d0 / 0|carve `card_list_section_count_xy_mode1`|
|09e60030|08101834 / 0|carve `card_list_section_count_xy_mode2`|
|09e60040|08101a80 / 0|carve `card_list_mode3_marker_xy`|
|09e60058|08101c34 / 0|carve `card_list_deck_timer_digit_xy`|
|09e60068|08101de4 / 0|carve `card_list_category_count_xy`|
|09e6008c|08101dec / 0|carve `card_list_category_count_hidden_flags`|

区间内非起点命中：`0x09e60010..0x09e600d4` 内仅 `08c40550`→`09e60012`（位于 `card_image_tiles` 卡图像素数据内，指向首项 Y 半字中部，非表起点）；HUD sheet 区间内 `08107374/08109a44/0810a938`→`09e25554`（sheet 结束处，属下一块 gap，非本段）、`08969e54/08dddcf8/08e4f0b0`（卡图/图形数据区内，非对齐目标）。均不影响标签放置。

表项数由消费者证实：`card_list_section_count_xy*` 按区段 r7=0..3 取 `+4*r7`（`081017bc..081017d8`），各 4 对；`card_list_mode3_marker_xy` k=0..5（`08101a3e..08101a6c`）6 对；`card_list_deck_timer_digit_xy` i=0..3（`08101bf6..08101c24`）4 对；`card_list_category_count_xy` i=0..8（`08101d1a..08101e14`）9 对；`card_list_category_count_hidden_flags` 下标 s*9+i（`08101d30..08101d3e`，s=区段 0..3）36 半字。合计 0x10*3+0x18+0x10+0x24+0x48 = 0xC4，恰为原 `.incbin`，紧接已有 `card_list_page0_cursor_xy`（0x09e600d4）。

## 三、关键结构与证据（置信度 high，除另注）

- OBJ VRAM 为 2D 映射：`tile_2d_row_copy` 每行目标 +0x400（`asm/21_font_title_scene.s:7036` plate），故 OBJ tile 号 = (地址-0x06010000)/32，每行 32 tile。8bpp 写入器把 attr2 低 9 位 tile 号加倍（`append_8bpp_obj` plate，`asm/21:4730`），故 `write_oam_entry_priority_aware` 的 tile 0x22 = 0x06010880、0x24+2i = 0x06010900+i*0x80，与 `load_card_list_section_icon_tiles` 的写入地址一致。
- OAM flags 与尺寸：0 → 8x8，0x8000 → 8x16（1x2 tile 计时字形），0x40 → 16x16（2x2/4x2@8bpp 图标），0x4080 → 32x16（模式 1 的 4x2 tile 标记）；与各自源块尺寸一一吻合（med：由尺寸对应推出 attr 位布局）。
- BG 字符块 2 起始 0x06008000，BG tile 0x202 = 0x0600c040：与 Seg-3 `CARD_LIST_DIGIT_TILE_BASE`、0x210+副本数、0xa21d..0xa223 图标、0x224+m、0x228+2m、0x22e/0x22f 旗标全部落在本段载入的 `0x0600c040/c200/c3a0/c480/c500`。
- 缩略图：`card_mini_frame_tile_data` 每块 1152 B = 上半 576 B 竖版 24x24 + 下半横版（`data/card-mini-frame.s:3`）；本段只拷 0x240 B（上半）到 BG2 8bpp tile 1 起，每槽 9 tile；`setup_card_list_bg2_tilemap` 从 tile 1 起按 3x3 编号，BG2 为 256 色、屏幕块 30（`CARD_LIST_BG2CNT`）。图像列 c：`ROM_REGION_CODE_ADDR` 高字节 0x4a 且语言 0 时为 0，否则 1；本 ROM 头 0xae..0xaf 为 "6E"，恒取 1。
- 滚动条 tile：`render_card_list_scrollbar_oam`（Seg-5）池中 0x9f93/0x9be0/0x9be1/0x9be3/0x9be4/0x9be9（`08101f98..0810202c`）→ OBJ tile 0x393 与 0x3e0..0x3e9，与本段 0x06017c00（10 tile）及 0x3e2→0x393 列复制对应。
- `gCardListState+0x4edc+2s`：`build_deck_slot_count_table` 末尾写入（`08103b14..08103b1e`，DAT `08103b38`=0x4edc）；s=1..3 与 Seg-2 `CARD_LIST_SECTIONn_GRID_COUNT_OFFSET` 同址，故新建表基常量 `CARD_LIST_GRID_COUNT_TABLE_OFFSET`。`+0x1a24+(s*9+i)*2` 由同函数按分类累加副本数（`08103aa0..08103ab4`）。
- `gCardListState+0x30` 位图：`clear_card_list_slot_flag_by_index` bics、`load_card_frame_tile_row_by_index` orrs（`0810445c..08104490`）；后者把帧记录 `0x09e6048c[idx*12]` 选出的 4x4 tile 块拷到 0x06017380。Seg-2 `080ff56c/080ff824` 以“frame”称这些索引，故 08101454 改名保留 card_frame 术语、去掉错误的 by_type（它按页 +6 分派）。
- `query_deck_timer_remaining`：0x2a6b = 10859 帧 = 180*60+59，起始显示 3:00（剩余秒 = (0x2a6b-已过帧)/60）。
- 模式 1 调色板循环：`cycle_card_list_obj_palette11` 每 6 帧移一步、30 帧一周，方向由 卡组张数-第 5 项 的符号决定（`08101ae0..08101b72`）；该调色板 11 被模式 1 的三个 32x16 标记（tile 0x354+4k，0xbc00）使用。
- 模式 0 BG 调色板 11 颜色 1 脉动：c 在 0x15..0x1f 间往返，颜色 c|c<<5（红=绿），40 帧一周；BG tile 调色板 11 的使用者为 Seg-3 的 `CARD_LIST_GRID_FLAG_TILE` 与 `CARD_LIST_ROW_FLAG_TILE_LEFT/RIGHT`（med：未穷举其他 BG 调色板 11 使用者）。

## 四、函数改名（C11）与 plate

|入口|原名|新名|依据|
|---|---|---|---|
|08101068|load_card_full_frame_tiles_and_palettes|load_card_list_digit_icon_tiles_and_palettes|载入的是卡表数字/统计图标/标记/滚动条 tile 与四组调色板，无“完整卡框”。|
|081011c4|card_list_tile_renderer|load_card_list_thumbnail_tiles|原名非 verb_object；函数按 card_image_index 把 24x24 缩略图拷到 BG2 8bpp tile。|
|08101454|dispatch_card_frame_tile_load_by_type|load_card_frame_tiles_for_page|按页 gCardListState+6 与光标字段选帧索引，原名 by_type 错误；保留 card_frame 术语与 load_card_frame_tile_row_by_index 一致。|
|081014fc|setup_card_list_tile_rows|load_card_list_section_icon_tiles|载入区段图标（类型 2）与 6 个字段图标（类型 4..9）各 4x2 tile，非“tile rows”。|
|08101574|write_card_list_slot_oam_entries|draw_card_list_section_icon_sprites|模式 0 绘制区段图标、6 个字段图标与字段 0 计数精灵，无“slot”。|
|081016a4|write_fixed_card_list_cursor_oam|draw_card_list_section_icon_sprite_mode1|只在模式 1 于 (0x28,2) 画区段图标 tile 0x22，不是光标。|
|081016c0|load_card_mini_frame_tiles_by_type|load_card_list_mode_obj_tiles|按模式 1/3（非卡型）载入标记/计时字形 OBJ tile 与调色板 11。|
|08101764|tick_card_list_slot_highlight_oam|draw_card_list_section_count_sprites|绘制每区段张数（及网格计数、模式 1 差值、模式 1/3 标记），无高亮。|
|08101a88|apply_card_frame_palette_animated|cycle_card_list_obj_palette11|模式 1 循环 OBJ 调色板 11 颜色 1..7，与卡框/属性无关。|
|08101c94|compute_card_frame_palette_index|pulse_card_list_bg_palette11_color|不计算索引；写 BG 调色板 11 颜色 1 的脉动黄色。|
|08101d0c|write_digit_sprites_for_score|draw_card_list_category_count_sprites|绘制区段 9 个分类计数（或隐藏 tile），非分数。|

保留：setup_card_list_bg2_tilemap、clear_all_card_list_slot_flags、render_deck_timer_digits_oam、query_deck_timer_remaining（名与行为一致）。11 个新名在 asm/constants/include 中整词检索为 0（plan.py 断言）。ApplyPlan check 报全库注释待替换 5 处：080ff56c、080ff824（Seg-2 plate 含 dispatch_card_frame_tile_load_by_type）、0810445c（load_card_frame_tile_row_by_index 旧 plate）、080fffc4 与 081014e4（本 plan 同时重写 plate）。

另含 Seg-2 `080fffc4` 订正 plate（Seg-3 遗留）：按代码 `08100020..0810003c` 写明 load_card_list_thumbnail_tiles、setup_card_list_bg2_tilemap、置 +0=15 后 draw_card_list_text_tilemap、置 +2/+4=15 后 redraw_card_list_entry_rows、load_card_frame_tiles_for_page、load_card_list_section_icon_tiles。

Seg-1 plate 中以普通措辞指代本段函数的两处已在本 plan 订正（review #1、#2），新 plate 全文：
- `080fdef4` card_list_screen_init: Initialize the card list screen for the mode at gCardListState+0. Program BG0CNT through BG3CNT, the BG offsets, the window bytes and DISPCNT 0x1d00, store CARD_LIST_GPRNG_174_INIT at gPrng+0x174 and clear the starts of five VRAM blocks. Modes 0 through 2 use the title string at gCardListState+0x6c. Mode 3 uses the built-in banlist name BANLIST_NAME_GAME_STR_BASE+index or a custom banlist name. Draw the title with CARD_LIST_TITLE_TEXT_STYLE, centered on X 0x48 in modes 2 and 3, and refresh range 4 of card_list_text_tile_ranges. Then call render_deck_count_diff_label (mode 1) or render_game_text_centered_label (mode 3) and select_card_list_section_entries, set gCardListView+0 to 0x3f (modes 1 and 3) or 0x1f and call draw_card_list_text_tilemap, set +2 and +4 to 15 and call redraw_card_list_entry_rows. Copy card_list_bg_palette_9 to BG palette 9 and call load_card_list_digit_icon_tiles_and_palettes. Draw BG3 panels by mode: mode 0 panel 0 on page 0, otherwise 1 or 2 (gCardListState+0x16 bit 6), then panel 3 and 4 plus section; mode 1 panel 8 or 9 (bit 5) and 9 plus section; mode 2 panel 12 and 12 plus section; mode 3 panel 16 and 17 plus section. Call load_card_list_thumbnail_tiles and setup_card_list_bg2_tilemap, copy 0x120 bytes of pack_banner_obj_palette to BG palette RAM and clear color 0, call load_card_frame_tiles_for_page, load_card_list_section_icon_tiles, load_card_list_mode_obj_tiles and reset_card_list_cursor_cache, and clear gCardListView+0xa. Return 1.
- `080fefaa` render_card_list_frame_tail: Shared tail of tick_card_list_input_and_render, entered by long-branch BL and by B. Set gCardListView+0x1f bit 5 when any of fields 1 through 6 of the entry at gCardListState+4 is nonnegative. Call render_card_list_row_sprites_oam; in mode 0 call draw_card_list_section_icon_sprites and in mode 1 draw_card_list_section_icon_sprite_mode1; call draw_card_list_section_count_sprites; in mode 1 call cycle_card_list_obj_palette11 and, with gCardListState+0x16 bit 5, render_deck_timer_digits_oam; in mode 0 call pulse_card_list_bg_palette11_color; then call draw_card_list_category_count_sprites and render_card_list_scrollbar_oam. Place the cursor from the page 0, 1 or 3 coordinate table, or from gCardListState+0xc and +0xe on page 2. Unless gCardListView+0x1e bit 1 is set, advance the frame counter and update the stats, attribute and name panels. Set the BG1 offsets, WIN0 and blending from the gCardListView+0x1e and +0x1f flags, then return 0 through return_zero_from_card_list_frame.
- `080fffc4` refresh_card_list_display: 见下方 plate 列表。

18 份 plate（ASCII；段内 15 + 080fdef4/080fefaa/080fffc4）：

- `08101068`: Load the card list digit and icon tiles and palettes. Copy card_list_digit_tiles (0x1c0 bytes) to BG tile 0x202 (CARD_LIST_BG_DIGIT_TILES_VRAM) and one 14-tile row to OBJ tile 0x320; 0x1a0 bytes of card_list_small_digit_tiles to BG tile 0x210 and 16 tiles to OBJ tile 0x340; card_list_obj_tiles_360, _380 and _3a0 (16 tiles each) to OBJ tiles 0x360, 0x380 and 0x3a0; card_list_stat_icon_tiles, card_list_row_mark_tiles and card_list_grid_mark_tiles to BG tiles 0x21d, 0x224 and 0x228; card_list_count_glyph_tiles (9 tiles) to OBJ tile 0x3c0 and card_list_scrollbar_tiles (10 tiles) to OBJ tile 0x3e0. Copy OBJ tile 0x3e2 to tile 0x393 and to the same column of the next three tile rows. Then copy card_mini_frame_pal_128 to BG palette 10 and OBJ palette 8, card_mini_frame_pal_144 to OBJ palette 9 and 0x100 bytes of card_mini_frame_pal_main to OBJ palettes 0..7. Return 1.
- `081011c4`: Copy the 24x24 thumbnails of the listed cards (entries at gCardListView+0x74, low 12 bits card ID) to BG2 8bpp tiles at CARD_LIST_THUMBNAIL_BG_TILES_VRAM, 0x240 bytes per slot. The image is card_image_index[card ID * 2 + c] with c = 0 only when the ROM_REGION_CODE_ADDR high byte is 0x4a ('J') and the language (gSettings bits 2:0) is Japanese, otherwise 1; the source is card_mini_frame_tile_data + image * 0x480. Grid view (gCardListState+0x16 bit 0): slot row * 10 + column for rows 0..3 and columns 0..9 takes entry (top row +0x10 + row) * 10 + column when it is below the count at gCardListView+0x78, otherwise it is left as is. List view: slot i = 0..3 takes entry top row + i when i is below the count, otherwise it is cleared with zero_fill_by_halfword. Return 1.
- `0810133c`: Clear BG2 screen block 30 (CARD_LIST_BG2_TILEMAP_VRAM, 0x800 bytes) and number the thumbnail cells from tile 1. Grid view (gCardListState+0x16 bit 0): for rows 0..3 and columns 0..9 whose entry (top row +0x10 + row) * 10 + column is below gCardListView+0x78, write a 3x3 block of consecutive tiles at map column 3 * column, rows 3 * row to 3 * row + 2; set BG2HOFS to 0 and BG2VOFS to CARD_LIST_BG2VOFS_INIT. List view: write four 3x3 blocks at column 0, rows 0..11, and set BG2HOFS to CARD_LIST_BG2HOFS_INIT and BG2VOFS to CARD_LIST_BG2VOFS_INIT. Return 1.
- `08101454`: Call clear_all_card_list_slot_flags, then pick a frame index from page gCardListState+6 and pass it to load_card_frame_tile_row_by_index. Page 0: mode 1 gives 4 when +8 is 0, otherwise 5; mode 3 gives 6; other modes 3. Page 1: +0xa = 0 gives 7, 3 gives 9, otherwise 8. Page 2: 10 in grid view (+0x16 bit 0), otherwise 11. Page 3: +0x12 nonzero gives 12, otherwise 13. Other pages load nothing. Return 1.
- `081014e4`: Call clear_card_list_slot_flag_by_index for indices 0..13, clearing bits 0..13 of gCardListState+0x30. Return 1.
- `081014fc`: Load the icons of section s = gCardListState+4 as 4x2-tile blocks (16x16 8bpp sprites) with tile_2d_row_copy. Map read_card_list_field_by_index(s) through resolve_card_gfx_row_by_type(2, value) and resolve_card_frame_palette_by_type(2, row) and copy it to CARD_LIST_SECTION_ICON_OBJ_TILES_VRAM. For i = 0..5 do the same with read_card_list_field_by_row_col(s, i + 1) and type i + 4, copying to CARD_LIST_FIELD_ICON_OBJ_TILES_VRAM + i * 0x80. Return 1.
- `08101574`: Mode 0 sprites of section s = gCardListState+4. Draw the section icon CARD_LIST_SECTION_ICON_OAM_TILE at CARD_LIST_SECTION_ICON_OAM_XY and the six field icons, 8bpp tile 0x24 + 2i with priority bits 0xc00 at X 0x8e + 16i, Y 0x14, with write_oam_entry_priority_aware and flags 0x40 (16x16); a field icon passes r3 = 1 when gCardListView+0x1f bit 5 is set and read_card_list_field_by_row_col(s, i + 1) is negative. With n = read_card_list_field_by_row_col(s, 0), draw n 8x8 sprites CARD_LIST_FIELD0_PIP_OAM_TILE at X 0x2a + 6k, Y 0x15, then tile CARD_LIST_FIELD0_DIGIT_TILE_BASE + n with CARD_LIST_OAM_PAL9_PRIO3 at CARD_LIST_FIELD0_DIGIT_OAM_XY (X + 4 when n is 5) and, unless n is 5, CARD_LIST_FIELD0_SUFFIX_OAM_TILE at CARD_LIST_FIELD0_SUFFIX_OAM_XY, all through dispatch_oam_write_by_mode. Return 1.
- `081016a4`: Mode 1: draw the section icon sprite CARD_LIST_SECTION_ICON_OAM_TILE (16x16, flags 0x40) at CARD_LIST_SECTION_ICON_OAM_XY_MODE1 with write_oam_entry_priority_aware. Return 1.
- `081016c0`: Mode 1 (gCardListState+0): copy card_list_mode1_marker_tiles (12x2 tiles) to CARD_LIST_MODE_OBJ_TILES_VRAM, the eleven 1x2-tile glyphs of card_list_timer_digit_tiles to CARD_LIST_TIMER_DIGIT_OBJ_TILES_VRAM + k * 0x20, and card_mini_frame_pal_gap to OBJ palette 11. Mode 3: copy the six 2x2-tile blocks of card_list_mode3_marker_tiles to CARD_LIST_MODE_OBJ_TILES_VRAM + k * 0x40 and card_list_mode3_marker_palette to OBJ palette 11. Other modes copy nothing. Return 1.
- `08101764`: For sections s = 0..3 (mode 1 skips 0 and 3, mode 2 skips 0) draw gCardListState+CARD_LIST_SECTION_COUNT_TABLE_OFFSET[s] as 8x8 digits 0x320 + d with CARD_LIST_OAM_PAL8_PRIO3 at X + 8k for the places 10000..1, leading zeros blank, using card_list_section_count_xy (modes 0 and 3), _mode1 or _mode2. When gCardListState+CARD_LIST_GRID_COUNT_TABLE_OFFSET[s] is below that count, the count moves down 1 pixel and the grid value is drawn at Y - 5 in digits 0x340 + d, 5 pixels apart from X + 3, followed by CARD_LIST_GRID_COUNT_SUFFIX_OAM_TILE at X + 5 * digits + 4. Mode 1 then draws a nonzero |gCardListState+CARD_LIST_DECK_COUNT_OFFSET - gCardListState+CARD_LIST_COUNT_SLOT5_OFFSET| as at most two digits 0x320 + d with CARD_LIST_OAM_PAL8_PRIO0 at Y 0x94 (X 0x71 and 0x78, or 0x75 for one digit) and three 32x16 sprites (flags 0x4080) tiles 0x354 + 4k at X 0x48 + 0x20k, Y 0x90; mode 3 draws six 16x16 sprites tiles 0x354 + 2k at card_list_mode3_marker_xy, both with CARD_LIST_OAM_PAL11_PRIO3. All through dispatch_oam_write_by_mode. Return 1.
- `08101a88`: Mode 1 only (gCardListState+0). Copy card_mini_frame_pal_gap (16 colors) to a stack buffer; let d = gCardListState+CARD_LIST_DECK_COUNT_OFFSET minus gCardListState+CARD_LIST_COUNT_SLOT5_OFFSET and p = gCardListView+0xa / 6. d = 0: colors 1..10 take base color 2. d < 0: colors 3..7 take base color 7 - ((p + k - 3) mod 5) for k = 3..7, color 1 the new color 3 and color 2 base color 2. d > 0: the same five colors go to colors 7..3 in reverse, color 1 takes base color 2 and color 2 the new color 7. Write the buffer to CARD_LIST_OBJ_PALETTE11_RAM, increment gCardListView+0xa and wrap it to 0 after 29. Return 1.
- `08101ba8`: Mode 1 with the deck timer enabled (gCardListState+0x16 bit 5): t = query_deck_timer_remaining(). Draw four 8x16 sprites (flags 0x8000) at card_list_deck_timer_digit_xy with glyphs (t / 60) mod 10, 10 (separator), (t mod 60) / 10 and t mod 10 as tile CARD_LIST_TIMER_DIGIT_OBJ_TILE_BASE + glyph with CARD_LIST_OAM_PAL11_PRIO3 through dispatch_oam_write_by_mode. Return 1.
- `08101c40`: Return 0 unless gCardListState+0 is 1 and +0x16 bit 5 is set. Otherwise let e = u16 gPrng+GPRNG_FRAME_COUNTER_OFFSET - u16 gCardListState+0x14, plus 0x10000 when negative, and return max(0, (CARD_LIST_DECK_TIMER_LIMIT_FRAMES - e) / 60), the remaining seconds.
- `08101c94`: Mode 0 only (gCardListState+0). With v = gCardListView+0xc, c = v / 2 + 0x15 for v <= 0x13, otherwise 0x1f - (v - 0x14) / 2; write the color c | c << 5 (equal red and green) and 0 to BG palette 11 colors 1 and 2. Increment gCardListView+0xc and wrap it to 0 after 0x27. Return 1.
- `08101d0c`: For i = 0..8 with s = gCardListState+4 and position card_list_category_count_xy[i]: outside mode 3 a nonzero card_list_category_count_hidden_flags[s * 9 + i] draws CARD_LIST_CATEGORY_COUNT_HIDDEN_OAM_TILE there. Otherwise draw gCardListState+CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET[s * 9 + i] as 8x8 digits 0x340 + d with CARD_LIST_OAM_PAL8_PRIO3, left aligned 4 pixels apart for the places 1000..1 with leading zeros skipped, starting 2 pixels further left when the value exceeds 99. All through dispatch_oam_write_by_mode. Return 1.
- `080fefaa`: Shared tail of tick_card_list_input_and_render, entered by long-branch BL and by B. Set gCardListView+0x1f bit 5 when any of fields 1 through 6 of the entry at gCardListState+4 is nonnegative. Call render_card_list_row_sprites_oam; in mode 0 call draw_card_list_section_icon_sprites and in mode 1 draw_card_list_section_icon_sprite_mode1; call draw_card_list_section_count_sprites; in mode 1 call cycle_card_list_obj_palette11 and, with gCardListState+0x16 bit 5, render_deck_timer_digits_oam; in mode 0 call pulse_card_list_bg_palette11_color; then call draw_card_list_category_count_sprites and render_card_list_scrollbar_oam. Place the cursor from the page 0, 1 or 3 coordinate table, or from gCardListState+0xc and +0xe on page 2. Unless gCardListView+0x1e bit 1 is set, advance the frame counter and update the stats, attribute and name panels. Set the BG1 offsets, WIN0 and blending from the gCardListView+0x1e and +0x1f flags, then return 0 through return_zero_from_card_list_frame.
- `080fdef4`: Initialize the card list screen for the mode at gCardListState+0. Program BG0CNT through BG3CNT, the BG offsets, the window bytes and DISPCNT 0x1d00, store CARD_LIST_GPRNG_174_INIT at gPrng+0x174 and clear the starts of five VRAM blocks. Modes 0 through 2 use the title string at gCardListState+0x6c. Mode 3 uses the built-in banlist name BANLIST_NAME_GAME_STR_BASE+index or a custom banlist name. Draw the title with CARD_LIST_TITLE_TEXT_STYLE, centered on X 0x48 in modes 2 and 3, and refresh range 4 of card_list_text_tile_ranges. Then call render_deck_count_diff_label (mode 1) or render_game_text_centered_label (mode 3) and select_card_list_section_entries, set gCardListView+0 to 0x3f (modes 1 and 3) or 0x1f and call draw_card_list_text_tilemap, set +2 and +4 to 15 and call redraw_card_list_entry_rows. Copy card_list_bg_palette_9 to BG palette 9 and call load_card_list_digit_icon_tiles_and_palettes. Draw BG3 panels by mode: mode 0 panel 0 on page 0, otherwise 1 or 2 (gCardListState+0x16 bit 6), then panel 3 and 4 plus section; mode 1 panel 8 or 9 (bit 5) and 9 plus section; mode 2 panel 12 and 12 plus section; mode 3 panel 16 and 17 plus section. Call load_card_list_thumbnail_tiles and setup_card_list_bg2_tilemap, copy 0x120 bytes of pack_banner_obj_palette to BG palette RAM and clear color 0, call load_card_frame_tiles_for_page, load_card_list_section_icon_tiles, load_card_list_mode_obj_tiles and reset_card_list_cursor_cache, and clear gCardListView+0xa. Return 1.
- `080fffc4`: Call select_card_list_section_entries and draw BG3 panel 4, 9, 12 or 17 plus section gCardListState+4 for modes 0 to 3. Then call load_card_list_thumbnail_tiles and setup_card_list_bg2_tilemap, set gCardListView+0 to 15 and call draw_card_list_text_tilemap, set +2 and +4 to 15 and call redraw_card_list_entry_rows, then call load_card_frame_tiles_for_page and load_card_list_section_icon_tiles. Return 1.

## 五、槽表（124；EQ 60 / REF 58 / KEEP 6）

|槽|值|类|名|槽标签|EOL|
|---|---|---|---|---|---|
|08101148|0600c040|EQ|CARD_LIST_BG_DIGIT_TILES_VRAM|lit_card_list_bg_digit_tiles_vram_1148|BG tile 0x202 (CARD_LIST_DIGIT_TILE_BASE): 0x1c0 bytes (14 tiles) of card_list_digit_tiles.|
|0810114c|09e24934|REF|card_list_digit_tiles|lit_card_list_digit_tiles_114c|14 4bpp digit tiles for BG tile 0x202 and OBJ tile 0x320.|
|08101150|06016400|EQ|CARD_LIST_OBJ_DIGIT_TILES_VRAM|lit_card_list_obj_digit_tiles_vram_1150|OBJ tile 0x320: one row of 14 tiles (sprite digits 0x320 + d).|
|08101154|0600c200|EQ|CARD_LIST_BG_SMALL_DIGIT_TILES_VRAM|lit_card_list_bg_small_digit_tiles_vram_1154|BG tile 0x210: 0x1a0 bytes (13 tiles) of card_list_small_digit_tiles.|
|08101158|09e24af4|REF|card_list_small_digit_tiles|lit_card_list_small_digit_tiles_1158|16 small digit tiles for BG tile 0x210 and OBJ tile 0x340.|
|0810115c|06016800|EQ|CARD_LIST_OBJ_SMALL_DIGIT_TILES_VRAM|lit_card_list_obj_small_digit_tiles_vram_115c|OBJ tile 0x340: one row of 16 tiles (sprite digits 0x340 + d, 0x34e, 0x34f).|
|08101160|06016c00|KEEP|pin `OBJ_TILE_VRAM_BASE+0x6c00`|lit_obj_tile_vram_360_1160|OBJ tile 0x360: one row of 16 tiles from card_list_obj_tiles_360.|
|08101164|09e24cf4|REF|card_list_obj_tiles_360|lit_card_list_obj_tiles_360_1164|16 tiles copied to OBJ tile 0x360.|
|08101168|06017000|KEEP|pin `OBJ_TILE_VRAM_BASE+0x7000`|lit_obj_tile_vram_380_1168|OBJ tile 0x380: one row of 16 tiles from card_list_obj_tiles_380.|
|0810116c|09e24ef4|REF|card_list_obj_tiles_380|lit_card_list_obj_tiles_380_116c|16 tiles copied to OBJ tile 0x380.|
|08101170|06017400|KEEP|pin `OBJ_TILE_VRAM_BASE+0x7400`|lit_obj_tile_vram_3a0_1170|OBJ tile 0x3a0: one row of 16 tiles from card_list_obj_tiles_3a0.|
|08101174|09e250f4|REF|card_list_obj_tiles_3a0|lit_card_list_obj_tiles_3a0_1174|16 tiles copied to OBJ tile 0x3a0.|
|08101178|0600c3a0|EQ|CARD_LIST_BG_STAT_ICON_TILES_VRAM|lit_card_list_bg_stat_icon_tiles_vram_1178|BG tiles 0x21d..0x223: ATK, DEF, level, pip and three count icons.|
|0810117c|09e246d4|REF|card_list_stat_icon_tiles|lit_card_list_stat_icon_tiles_117c|0xe0 bytes (7 tiles) copied to BG tile 0x21d.|
|08101180|0600c480|EQ|CARD_LIST_BG_ROW_MARK_TILES_VRAM|lit_card_list_bg_row_mark_tiles_vram_1180|BG tiles 0x224..0x227: list row marks 0x224+m and the grid flag tile 0x227.|
|08101184|09e247b4|REF|card_list_row_mark_tiles|lit_card_list_row_mark_tiles_1184|0x80 bytes (4 tiles) copied to BG tile 0x224.|
|08101188|0600c500|EQ|CARD_LIST_BG_GRID_MARK_TILES_VRAM|lit_card_list_bg_grid_mark_tiles_vram_1188|BG tiles 0x228..0x22f: grid marks 0x228+2m/0x229+2m and row flag tiles 0x22e/0x22f.|
|0810118c|09e24834|REF|card_list_grid_mark_tiles|lit_card_list_grid_mark_tiles_118c|0x100 bytes (8 tiles) copied to BG tile 0x228.|
|08101190|06017800|EQ|CARD_LIST_OBJ_COUNT_GLYPH_TILES_VRAM|lit_card_list_obj_count_glyph_tiles_vram_1190|OBJ tile 0x3c0: 9 tiles; sprites use 0x3bf + n, 0x3c5 and 0x3c6.|
|08101194|09e252f4|REF|card_list_count_glyph_tiles|lit_card_list_count_glyph_tiles_1194|9 tiles copied to OBJ tile 0x3c0 (load_card_mini_frame_tile_and_pal reads them too).|
|08101198|06017c00|EQ|CARD_LIST_SCROLLBAR_OBJ_TILES_VRAM|lit_card_list_scrollbar_obj_tiles_vram_1198|OBJ tile 0x3e0: 10 tiles; render_card_list_scrollbar_oam uses tiles 0x3e0..0x3e9.|
|0810119c|09e25414|REF|card_list_scrollbar_tiles|lit_card_list_scrollbar_tiles_119c|0x140 bytes (10 tiles) copied to OBJ tile 0x3e0.|
|081011a0|06017260|EQ|CARD_LIST_SCROLLBAR_COLUMN_VRAM|lit_card_list_scrollbar_column_vram_11a0|OBJ tile 0x393: tile 0x3e2 is copied here and to the next three tile rows (+0x400).|
|081011a4|06017c40|EQ|CARD_LIST_SCROLLBAR_TILE2_VRAM|lit_card_list_scrollbar_tile2_vram_11a4|OBJ tile 0x3e2, 32 bytes per copy.|
|081011a8|05000140|EQ|CARD_LIST_BG_PALETTE10_RAM|lit_card_list_bg_palette10_ram_11a8|BG palette 10 (CARD_LIST_TILEMAP_PAL10 tiles) receives card_mini_frame_pal_128.|
|081011ac|09e31554|REF|card_mini_frame_pal_128|lit_card_mini_frame_pal_128_11ac|16 colors for BG palette 10 and OBJ palette 8.|
|081011b0|05000300|EQ|CARD_LIST_OBJ_PALETTE8_RAM|lit_card_list_obj_palette8_ram_11b0|OBJ palette 8 (digit sprites) receives card_mini_frame_pal_128.|
|081011b4|05000320|EQ|CARD_LIST_OBJ_PALETTE9_RAM|lit_card_list_obj_palette9_ram_11b4|OBJ palette 9 receives card_mini_frame_pal_144.|
|081011b8|09e31574|REF|card_mini_frame_pal_144|lit_card_mini_frame_pal_144_11b8|16 colors for OBJ palette 9.|
|081011bc|05000200|EQ|OBJ_PALRAM_BASE|lit_obj_palram_base_11bc|OBJ palettes 0..7 receive 0x100 bytes of card_mini_frame_pal_main.|
|081011c0|09e31614|REF|card_mini_frame_pal_main|lit_card_mini_frame_pal_main_11c0|128 colors for OBJ palettes 0..7.|
|08101274|0202f3c0|REF|gCardListView|lit_gcardlistview_1274|Entry array pointer at +0x74.|
|08101278|0202a4d0|REF|gCardListState|lit_gcardliststate_1278|Grid flag +0x16 bit 0 and top row +0x10.|
|0810127c|02006c2c|REF|gSettings|lit_gsettings_127c|Language bits 2:0; image column 0 needs Japanese and region byte 0x4a.|
|08101280|0202f438|KEEP|pin `gCardListView+0x78`|lit_card_list_entry_count_ptr_1280|Address of the entry count at gCardListView+0x78.|
|08101284|06000040|EQ|CARD_LIST_THUMBNAIL_BG_TILES_VRAM|lit_card_list_thumbnail_bg_tiles_vram_1284|Grid slot row * 10 + column at +slot * 0x240 (nine 8bpp tiles).|
|08101288|095b5c00|REF|card_image_index|lit_card_image_index_1288|Halfword image index at card ID * 2 + column.|
|0810128c|080000ae|REF|ROM_REGION_CODE_ADDR|lit_rom_region_code_addr_128c|Header halfword 0xae; high byte 0x4a ('J') with Japanese selects column 0.|
|08101290|09326280|REF|card_mini_frame_tile_data|lit_card_mini_frame_tile_data_1290|0x480 bytes per image; the first 0x240 bytes (24x24 portrait) are copied.|
|081012f8|02006c2c|REF|gSettings|lit_gsettings_12f8|Language bits 2:0 for the list view image column.|
|081012fc|06000040|EQ|CARD_LIST_THUMBNAIL_BG_TILES_VRAM|lit_card_list_thumbnail_bg_tiles_vram_12fc|List slot i at +i * 0x240; cleared when i is not below the count.|
|08101300|0202f438|KEEP|pin `gCardListView+0x78`|lit_card_list_entry_count_ptr_1300|Address of the entry count at gCardListView+0x78.|
|08101304|0202a4d0|REF|gCardListState|lit_gcardliststate_1304|Top row +0x10 gives entry top + i.|
|08101308|095b5c00|REF|card_image_index|lit_card_image_index_1308|Halfword image index at card ID * 2 + column.|
|0810130c|080000ae|REF|ROM_REGION_CODE_ADDR|lit_rom_region_code_addr_130c|Header halfword 0xae; high byte 0x4a ('J') with Japanese selects column 0.|
|08101310|09326280|REF|card_mini_frame_tile_data|lit_card_mini_frame_tile_data_1310|0x480 bytes per image; the first 0x240 bytes (24x24 portrait) are copied.|
|081013d8|0202a4d0|REF|gCardListState|lit_gcardliststate_13d8|Grid flag +0x16 bit 0 and top row +0x10.|
|081013dc|0202f3c0|REF|gCardListView|lit_gcardlistview_13dc|Entry count at +0x78 limits the grid cells.|
|081013e0|0600f000|EQ|CARD_LIST_BG2_TILEMAP_VRAM|lit_card_list_bg2_tilemap_vram_13e0|BG2 screen block 30: cleared (0x800 bytes), then 3x3 blocks of tiles 1, 2, ...|
|081013e4|04000018|REF|BG2HOFS|lit_bg2hofs_13e4|Grid view: BG2HOFS 0, then BG2VOFS.|
|081013e8|0000ffd0|EQ|CARD_LIST_BG2VOFS_INIT|lit_card_list_bg2vofs_init_13e8|Grid view BG2VOFS -48.|
|08101448|04000018|REF|BG2HOFS|lit_bg2hofs_1448|List view: BG2HOFS, then BG2VOFS.|
|0810144c|0000fffc|EQ|CARD_LIST_BG2HOFS_INIT|lit_card_list_bg2hofs_init_144c|List view BG2HOFS -4.|
|08101450|0000ffd0|EQ|CARD_LIST_BG2VOFS_INIT|lit_card_list_bg2vofs_init_1450|List view BG2VOFS -48.|
|08101470|0202a4d0|REF|gCardListState|lit_gcardliststate_1470|Page +6, mode +0, cursor fields +8, +0xa, +0x12 and grid flag +0x16 bit 0.|
|08101568|0202a4d0|REF|gCardListState|lit_gcardliststate_1568|Section +4 selects the read_card_list_field_by_index / _by_row_col values.|
|0810156c|06010880|EQ|CARD_LIST_SECTION_ICON_OBJ_TILES_VRAM|lit_card_list_section_icon_obj_tiles_vram_156c|4x2-tile section icon (type 2), 8bpp OBJ tile 0x22.|
|08101570|06010900|EQ|CARD_LIST_FIELD_ICON_OBJ_TILES_VRAM|lit_card_list_field_icon_obj_tiles_vram_1570|Six 4x2-tile field icons at +i * 0x80, 8bpp OBJ tiles 0x24 + 2i.|
|0810167c|0202a4d0|REF|gCardListState|lit_gcardliststate_167c|Section +4 for read_card_list_field_by_row_col.|
|08101680|0202f3c0|REF|gCardListView|lit_gcardlistview_1680|+0x1f bit 5 makes empty fields pass r3 = 1.|
|08101684|00140060|EQ|CARD_LIST_SECTION_ICON_OAM_XY|lit_card_list_section_icon_oam_xy_1684|Mode 0 section icon at X 0x60, Y 0x14.|
|08101688|00000c22|EQ|CARD_LIST_SECTION_ICON_OAM_TILE|lit_card_list_section_icon_oam_tile_1688|8bpp tile 0x22 (CARD_LIST_SECTION_ICON_OBJ_TILES_VRAM), priority bits 0xc00.|
|0810168c|00009fc6|EQ|CARD_LIST_FIELD0_PIP_OAM_TILE|lit_card_list_field0_pip_oam_tile_168c|Tile 0x3c6 palette 9 priority 3, drawn n times at X 0x2a + 6k, Y 0x15.|
|08101690|001c0031|EQ|CARD_LIST_FIELD0_DIGIT_OAM_XY|lit_card_list_field0_digit_oam_xy_1690|X 0x31 (+4 when n is 5), Y 0x1c.|
|08101694|000003bf|EQ|CARD_LIST_FIELD0_DIGIT_TILE_BASE|lit_card_list_field0_digit_tile_base_1694|Tile 0x3bf + n in the count glyph tiles.|
|08101698|ffff9c00|EQ|CARD_LIST_OAM_PAL9_PRIO3|lit_card_list_oam_pal9_prio3_1698|attr2 palette 9 and priority 3 (0x9c00).|
|0810169c|001c0039|EQ|CARD_LIST_FIELD0_SUFFIX_OAM_XY|lit_card_list_field0_suffix_oam_xy_169c|X 0x39, Y 0x1c; skipped when n is 5.|
|081016a0|00009fc5|EQ|CARD_LIST_FIELD0_SUFFIX_OAM_TILE|lit_card_list_field0_suffix_oam_tile_16a0|Tile 0x3c5 palette 9 priority 3.|
|081016b8|00020028|EQ|CARD_LIST_SECTION_ICON_OAM_XY_MODE1|lit_card_list_section_icon_oam_xy_mode1_16b8|Mode 1 section icon at X 0x28, Y 2.|
|081016bc|00000c22|EQ|CARD_LIST_SECTION_ICON_OAM_TILE|lit_card_list_section_icon_oam_tile_16bc|8bpp tile 0x22, priority bits 0xc00.|
|081016d4|0202a4d0|REF|gCardListState|lit_gcardliststate_16d4|Mode +0: 1 or 3 load tiles, other modes return.|
|0810170c|06016a80|EQ|CARD_LIST_MODE_OBJ_TILES_VRAM|lit_card_list_mode_obj_tiles_vram_170c|OBJ tile 0x354: mode 1 copies 12x2 tiles of card_list_mode1_marker_tiles.|
|08101710|09e25934|REF|card_list_mode1_marker_tiles|lit_card_list_mode1_marker_tiles_1710|12x2 tiles: three 32x16 sprites at tiles 0x354 + 4k.|
|08101714|060162a0|EQ|CARD_LIST_TIMER_DIGIT_OBJ_TILES_VRAM|lit_card_list_timer_digit_obj_tiles_vram_1714|OBJ tile 0x315: eleven 1x2-tile glyphs, 0x20 bytes apart.|
|08101718|09e25674|REF|card_list_timer_digit_tiles|lit_card_list_timer_digit_tiles_1718|Eleven 1x2-tile glyphs, 0x40 bytes each: digits 0..9 and the separator.|
|0810171c|05000360|EQ|CARD_LIST_OBJ_PALETTE11_RAM|lit_card_list_obj_palette11_ram_171c|Mode 1: card_mini_frame_pal_gap to OBJ palette 11.|
|08101720|09e31594|REF|card_mini_frame_pal_gap|lit_card_mini_frame_pal_gap_1720|16 colors for OBJ palette 11 in mode 1.|
|08101754|06016a80|EQ|CARD_LIST_MODE_OBJ_TILES_VRAM|lit_card_list_mode_obj_tiles_vram_1754|Mode 3: six 2x2-tile blocks at +k * 0x40 (tiles 0x354 + 2k).|
|08101758|09e25c34|REF|card_list_mode3_marker_tiles|lit_card_list_mode3_marker_tiles_1758|Six 2x2-tile blocks, 0x80 bytes each.|
|0810175c|05000360|EQ|CARD_LIST_OBJ_PALETTE11_RAM|lit_card_list_obj_palette11_ram_175c|Mode 3: card_list_mode3_marker_palette to OBJ palette 11.|
|08101760|09e315b4|REF|card_list_mode3_marker_palette|lit_card_list_mode3_marker_palette_1760|16 colors (card_mini_frame_pal_gap+0x20) for OBJ palette 11 in mode 3.|
|081017b0|0202a4d0|REF|gCardListState|lit_gcardliststate_17b0|Mode +0 selects skipped sections and the position table.|
|081017c4|09e60010|REF|card_list_section_count_xy|lit_card_list_section_count_xy_17c4|Modes 0 and 3: (X, Y) of section s at +4s.|
|081017d0|09e60020|REF|card_list_section_count_xy_mode1|lit_card_list_section_count_xy_mode1_17d0|Mode 1: (X, Y) of sections 1 and 2.|
|08101834|09e60030|REF|card_list_section_count_xy_mode2|lit_card_list_section_count_xy_mode2_1834|Mode 2: (X, Y) of sections 1..3.|
|08101838|0202a4d0|REF|gCardListState|lit_gcardliststate_1838|Base of the grid count and section count tables.|
|0810183c|00004edc|EQ|CARD_LIST_GRID_COUNT_TABLE_OFFSET|lit_card_list_grid_count_table_offset_183c|Halfword per section; below the section count it is drawn small above it.|
|08101840|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_1840|Section count drawn as up to five 8x8 digits.|
|08101844|00002710|EQ|CARD_LIST_DIGIT_PLACE_10000|lit_card_list_digit_place_10000_1844|First place value of the five-digit section count.|
|08101954|ffff8c00|EQ|CARD_LIST_OAM_PAL8_PRIO3|lit_card_list_oam_pal8_prio3_1954|Digit tiles 0x320 + d and 0x340 + d with palette 8, priority 3.|
|08101958|0202a4d0|REF|gCardListState|lit_gcardliststate_1958|Base of the grid count table for the small digits.|
|0810195c|00004edc|EQ|CARD_LIST_GRID_COUNT_TABLE_OFFSET|lit_card_list_grid_count_table_offset_195c|Grid count of section s, drawn in small digits.|
|08101960|00002710|EQ|CARD_LIST_DIGIT_PLACE_10000|lit_card_list_digit_place_10000_1960|First place value of the small grid count.|
|08101964|fffb0000|EQ|CARD_LIST_GRID_COUNT_OAM_Y_OFFSET|lit_card_list_grid_count_oam_y_offset_1964|Y - 5 for the small grid count digits.|
|08101968|00008f4e|EQ|CARD_LIST_GRID_COUNT_SUFFIX_OAM_TILE|lit_card_list_grid_count_suffix_oam_tile_1968|Tile 0x34e palette 8 priority 3 at X + 5 * digits + 4.|
|081019ac|0202a4d0|REF|gCardListState|lit_gcardliststate_19ac|Mode 1 deck count difference.|
|081019b0|00001a16|EQ|CARD_LIST_DECK_COUNT_OFFSET|lit_card_list_deck_count_offset_19b0|Deck count minus the slot 5 count gives the difference digits.|
|081019b4|00001a1e|EQ|CARD_LIST_COUNT_SLOT5_OFFSET|lit_card_list_count_slot5_offset_19b4|Slot 5 count subtracted from the deck count.|
|08101a34|ffff8000|EQ|CARD_LIST_OAM_PAL8_PRIO0|lit_card_list_oam_pal8_prio0_1a34|Difference digits 0x320 + d with palette 8, priority 0.|
|08101a38|ffffbc00|EQ|CARD_LIST_OAM_PAL11_PRIO3|lit_card_list_oam_pal11_prio3_1a38|Mode 1: tiles 0x354 + 4k with palette 11, priority 3.|
|08101a80|09e60040|REF|card_list_mode3_marker_xy|lit_card_list_mode3_marker_xy_1a80|Mode 3: (X, Y) of six 16x16 sprites.|
|08101a84|ffffbc00|EQ|CARD_LIST_OAM_PAL11_PRIO3|lit_card_list_oam_pal11_prio3_1a84|Mode 3: tiles 0x354 + 2k with palette 11, priority 3.|
|08101ad0|0202a4d0|REF|gCardListState|lit_gcardliststate_1ad0|Mode +0 must be 1; deck count difference sign picks the direction.|
|08101ad4|0202f3c0|REF|gCardListView|lit_gcardlistview_1ad4|Counter +0xa: step = counter / 6, wraps after 29.|
|08101ad8|00001a16|EQ|CARD_LIST_DECK_COUNT_OFFSET|lit_card_list_deck_count_offset_1ad8|Deck count; +8 gives CARD_LIST_COUNT_SLOT5_OFFSET.|
|08101adc|09e31594|REF|card_mini_frame_pal_gap|lit_card_mini_frame_pal_gap_1adc|Base colors; colors 3..7 rotate in the copy.|
|08101ba4|05000360|EQ|CARD_LIST_OBJ_PALETTE11_RAM|lit_card_list_obj_palette11_ram_1ba4|Write the 16-color buffer to OBJ palette 11.|
|08101c30|0202a4d0|REF|gCardListState|lit_gcardliststate_1c30|Mode 1 with +0x16 bit 5 (deck timer).|
|08101c34|09e60058|REF|card_list_deck_timer_digit_xy|lit_card_list_deck_timer_digit_xy_1c34|(X, Y) of minutes, separator, tens and ones.|
|08101c38|00000315|EQ|CARD_LIST_TIMER_DIGIT_OBJ_TILE_BASE|lit_card_list_timer_digit_obj_tile_base_1c38|Glyph v at tile 0x315 + v; v 10 is the separator.|
|08101c3c|ffffbc00|EQ|CARD_LIST_OAM_PAL11_PRIO3|lit_card_list_oam_pal11_prio3_1c3c|8x16 timer glyphs with palette 11, priority 3.|
|08101c58|0202a4d0|REF|gCardListState|lit_gcardliststate_1c58|Mode +0 = 1, +0x16 bit 5 and the start frame at +0x14.|
|08101c88|03000040|REF|gPrng|lit_gprng_1c88|Frame counter halfword at gPrng+GPRNG_FRAME_COUNTER_OFFSET.|
|08101c8c|0000020e|EQ|GPRNG_FRAME_COUNTER_OFFSET|lit_gprng_frame_counter_offset_1c8c|Current frame minus gCardListState+0x14 (mod 0x10000) is the elapsed time.|
|08101c90|00002a6b|EQ|CARD_LIST_DECK_TIMER_LIMIT_FRAMES|lit_card_list_deck_timer_limit_frames_1c90|Remaining seconds = (0x2a6b - elapsed frames) / 60, at least 0.|
|08101cb8|0202a4d0|REF|gCardListState|lit_gcardliststate_1cb8|Mode +0 must be 0.|
|08101cbc|0202f3c0|REF|gCardListView|lit_gcardlistview_1cbc|Counter +0xc runs 0..0x27.|
|08101d08|05000162|KEEP|pin `BG_PALRAM_SLOT_11_BASE+2`|lit_bg_palram_slot_11_color1_1d08|BG palette 11 colors 1 and 2: pulsing yellow, then 0.|
|08101de4|09e60068|REF|card_list_category_count_xy|lit_card_list_category_count_xy_1de4|(X, Y) of the nine category counts.|
|08101de8|0202a4d0|REF|gCardListState|lit_gcardliststate_1de8|Mode +0 and section +4.|
|08101dec|09e6008c|REF|card_list_category_count_hidden_flags|lit_card_list_category_count_hidden_flags_1dec|Nine halfwords per section; nonzero outside mode 3 draws tile 0x34f instead.|
|08101df0|00001a24|EQ|CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET|lit_card_list_category_count_table_offset_1df0|Nine halfword counts per section at +s * 18 + i * 2.|
|08101df4|ffff8c00|EQ|CARD_LIST_OAM_PAL8_PRIO3|lit_card_list_oam_pal8_prio3_1df4|Digit tiles 0x340 + d with palette 8, priority 3.|
|08101e28|00008f4f|EQ|CARD_LIST_CATEGORY_COUNT_HIDDEN_OAM_TILE|lit_card_list_category_count_hidden_oam_tile_1e28|Tile 0x34f palette 8 priority 3 for a hidden count.|

pins（32）：全部 VRAM/PALRAM 字钉为符号——EQ 槽钉为同名常量，KEEP 槽钉 `OBJ_TILE_VRAM_BASE+0x6c00/+0x7000/+0x7400`、`BG_PALRAM_SLOT_11_BASE+2`；三处 0x0202f438 钉 `gCardListView+0x78`。plan.py 逐个求值与 ROM 字相等。

## 六、常量

复用（Ghidra equate 同值已存在）：`CARD_LIST_BG2VOFS_INIT`、`CARD_LIST_BG2HOFS_INIT`、`CARD_LIST_SECTION_COUNT_TABLE_OFFSET`、`CARD_LIST_DECK_COUNT_OFFSET`、`CARD_LIST_COUNT_SLOT5_OFFSET`、`GPRNG_FRAME_COUNTER_OFFSET`、`OBJ_PALRAM_BASE`。

新建 41 个（追加 `constants/card_list.inc`，Ghidra equate 与 constants/include 中均无同名）：

- `CARD_LIST_BG_DIGIT_TILES_VRAM` = 0x0600c040：BG 字符块 2 tile 0x202（CARD_LIST_DIGIT_TILE_BASE）：card_list_digit_tiles 14 tile
- `CARD_LIST_OBJ_DIGIT_TILES_VRAM` = 0x06016400：OBJ tile 0x320：card_list_digit_tiles 一行 14 tile（精灵数字 0x320+d）
- `CARD_LIST_BG_SMALL_DIGIT_TILES_VRAM` = 0x0600c200：BG tile 0x210：card_list_small_digit_tiles 前 13 tile（副本数 0x210+n）
- `CARD_LIST_OBJ_SMALL_DIGIT_TILES_VRAM` = 0x06016800：OBJ tile 0x340：card_list_small_digit_tiles 一行 16 tile（小数字 0x340+d、0x34e、0x34f）
- `CARD_LIST_BG_STAT_ICON_TILES_VRAM` = 0x0600c3a0：BG tile 0x21d..0x223：ATK/DEF/等级/点数与三个计数图标
- `CARD_LIST_BG_ROW_MARK_TILES_VRAM` = 0x0600c480：BG tile 0x224..0x227：列表行标记 0x224+m 与网格旗标 0x227
- `CARD_LIST_BG_GRID_MARK_TILES_VRAM` = 0x0600c500：BG tile 0x228..0x22f：网格标记 0x228+2m/0x229+2m 与列表行旗标 0x22e/0x22f
- `CARD_LIST_OBJ_COUNT_GLYPH_TILES_VRAM` = 0x06017800：OBJ tile 0x3c0：card_list_count_glyph_tiles 9 tile（区段字段 0 的 0x3bf+n、0x3c5、0x3c6）
- `CARD_LIST_SCROLLBAR_OBJ_TILES_VRAM` = 0x06017c00：OBJ tile 0x3e0：card_list_scrollbar_tiles 10 tile（render_card_list_scrollbar_oam 用 0x3e0..0x3e9）
- `CARD_LIST_SCROLLBAR_COLUMN_VRAM` = 0x06017260：OBJ tile 0x393：tile 0x3e2 复制到此及其下三行（+0x400）
- `CARD_LIST_SCROLLBAR_TILE2_VRAM` = 0x06017c40：OBJ tile 0x3e2（滚动条第 3 个 tile），复制源
- `CARD_LIST_BG_PALETTE10_RAM` = 0x05000140：BG 调色板 10（CARD_LIST_TILEMAP_PAL10 tile）：载入 card_mini_frame_pal_128
- `CARD_LIST_OBJ_PALETTE8_RAM` = 0x05000300：OBJ 调色板 8（数字精灵）：载入 card_mini_frame_pal_128
- `CARD_LIST_OBJ_PALETTE9_RAM` = 0x05000320：OBJ 调色板 9：载入 card_mini_frame_pal_144
- `CARD_LIST_OBJ_PALETTE11_RAM` = 0x05000360：OBJ 调色板 11：模式 1 为 card_mini_frame_pal_gap（每帧循环），模式 3 为 card_list_mode3_marker_palette
- `CARD_LIST_THUMBNAIL_BG_TILES_VRAM` = 0x06000040：BG2 字符块 0 的 8bpp tile 1：每张缩略图 0x240 B（9 tile），槽 i 在 +i*0x240
- `CARD_LIST_BG2_TILEMAP_VRAM` = 0x0600f000：BG2 屏幕块 30（CARD_LIST_BG2CNT）：缩略图 3x3 tile 块
- `CARD_LIST_SECTION_ICON_OBJ_TILES_VRAM` = 0x06010880：区段图标 4x2 tile（类型 2），8bpp OBJ tile 0x22
- `CARD_LIST_FIELD_ICON_OBJ_TILES_VRAM` = 0x06010900：区段字段 1..6 图标 4x2 tile，+i*0x80，8bpp OBJ tile 0x24+2i
- `CARD_LIST_MODE_OBJ_TILES_VRAM` = 0x06016a80：OBJ tile 0x354：模式 1 为 12x2 tile 标记，模式 3 为 6 个 2x2 tile 标记
- `CARD_LIST_TIMER_DIGIT_OBJ_TILES_VRAM` = 0x060162a0：OBJ tile 0x315：模式 1 计时器 11 个 1x2 tile 字形（0..9 与分隔符）
- `CARD_LIST_SECTION_ICON_OAM_XY` = 0x00140060：模式 0 区段图标精灵坐标 X 0x60、Y 0x14（低半 X，高半 Y）
- `CARD_LIST_SECTION_ICON_OAM_TILE` = 0x00000c22：区段图标精灵 attr2：8bpp tile 0x22，优先级位 0xc00
- `CARD_LIST_FIELD0_PIP_OAM_TILE` = 0x00009fc6：区段字段 0 点数精灵：tile 0x3c6、调色板 9、优先级 3，画 n 个于 X 0x2a+6k、Y 0x15
- `CARD_LIST_FIELD0_DIGIT_OAM_XY` = 0x001c0031：区段字段 0 数字精灵坐标 X 0x31（n=5 时 +4）、Y 0x1c
- `CARD_LIST_FIELD0_DIGIT_TILE_BASE` = 0x000003bf：区段字段 0 数字 tile 基值：tile 0x3bf+n
- `CARD_LIST_OAM_PAL9_PRIO3` = 0xffff9c00：OBJ attr2 调色板 9、优先级 3（符号扩展，低半 0x9c00）
- `CARD_LIST_FIELD0_SUFFIX_OAM_XY` = 0x001c0039：区段字段 0 后缀精灵坐标 X 0x39、Y 0x1c（n=5 时不画）
- `CARD_LIST_FIELD0_SUFFIX_OAM_TILE` = 0x00009fc5：区段字段 0 后缀精灵：tile 0x3c5、调色板 9、优先级 3
- `CARD_LIST_SECTION_ICON_OAM_XY_MODE1` = 0x00020028：模式 1 区段图标精灵坐标 X 0x28、Y 2
- `CARD_LIST_GRID_COUNT_TABLE_OFFSET` = 0x00004edc：gCardListState+0x4edc 每区段半字（build_deck_slot_count_table 写入；区段 1..3 即 SECTIONn_GRID_COUNT）
- `CARD_LIST_DIGIT_PLACE_10000` = 0x00002710：五位数显示的最高位权 10000
- `CARD_LIST_OAM_PAL8_PRIO3` = 0xffff8c00：OBJ attr2 调色板 8、优先级 3（符号扩展，低半 0x8c00）
- `CARD_LIST_GRID_COUNT_OAM_Y_OFFSET` = 0xfffb0000：打包坐标 Y-5（高半 0xfffb），小号网格计数用
- `CARD_LIST_GRID_COUNT_SUFFIX_OAM_TILE` = 0x00008f4e：小号网格计数后的 tile 0x34e、调色板 8、优先级 3
- `CARD_LIST_OAM_PAL8_PRIO0` = 0xffff8000：OBJ attr2 调色板 8、优先级 0（符号扩展，低半 0x8000），模式 1 差值数字用
- `CARD_LIST_OAM_PAL11_PRIO3` = 0xffffbc00：OBJ attr2 调色板 11、优先级 3（符号扩展，低半 0xbc00）
- `CARD_LIST_TIMER_DIGIT_OBJ_TILE_BASE` = 0x00000315：计时器字形 v 的 OBJ tile 0x315+v（v=10 为分隔符）
- `CARD_LIST_DECK_TIMER_LIMIT_FRAMES` = 0x00002a6b：卡组计时总帧数 0x2a6b（剩余秒 = (0x2a6b-已过帧)/60）
- `CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET` = 0x00001a24：gCardListState+0x1a24 每区段 9 个分类计数半字（+s*18+i*2，build_deck_slot_count_table 累加）
- `CARD_LIST_CATEGORY_COUNT_HIDDEN_OAM_TILE` = 0x00008f4f：分类计数不显示时的 tile 0x34f、调色板 8、优先级 3

未复用的同值名及理由：0x05000140 `field_background_palette_ram`、0x05000300 `AOB_CARD_PAL_DST`、0x06000040 `BG_SCREEN_ROW1_OFF`（此处为 BG2 字符块 0 的 8bpp tile 1，非屏幕行）、0x0600f000 `card_display_frame_bg_map`、0x06016400 `card_description_scroll_obj_tiles`、0x06017800 `ZONE_DISPLAY_DIGIT_TILE_VRAM`、0x2710 `CHALLENGE_NOTICE_FIRST_RULE_KEY/PUZZLE_LP_MAX`、0xffff8000 `FONT_STATE_ZONE_REFERENCE_CLEAR_MASK` 均属其他场景/语义，故新建卡表常量。复用：0x05000200 `OBJ_PALRAM_BASE`（通用），0x05000162 用已有 `BG_PALRAM_SLOT_11_BASE+2`。0x06016c00/0x06017000/0x06017400 三行 OBJ tile 的使用者未在本段与 Seg-5 池中出现，不命名，pin 为基址+偏移。无新 RAM 全局。

## 七、carve 计划（R7）

`carve.py`（幂等）：① `.incbin "roms/2343.gba", 0x1E60010, 0xC4` → 7 张带标签半字表（字节由 ROM 生成，断言总长 0xC4 且后接 `card_list_page0_cursor_xy` 注释行）；② 在 `_MERGED_HUD_sheet_01E246D4_01E25554.bin`、`FUN081016c0_s1_small/s1_big/s3` 四行 `.incbin` 前插标签（断言 .bin 与 ROM 同字节），并把两行旧注释中的 FUN_08101068/FUN_081016c0 改为新函数名；③ 仅注释：`data/card-mini-frame-palette.s:3` 头注释及其生成模板 `tools/rom-export/export_card_mini_frame.py` 的对应行改为由 load_card_list_digit_icon_tiles_and_palettes 4 次 copy_bytes_by_halfword 载入（data/*.s 由 export_all.py 重生成，模板同改才能在落地后保持）。合并 sheet 与 pal_gap.bin 内部 10 个地址只建 Ghidra USER 标签，由落地流程 `ExportRomLabelsToInc.py` 写入 `constants/rom_data.inc`。
临时副本验证：首次 7 处 rom.s 修改（另 2 处注释行）、第二次 0 处；完整 as/ld/objcopy 汇编输出 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（与原 ROM 一致），nm 显示 11 个 rom.s 标签地址与 target_labels 一致；LF 保持（`output/ghidra-runs/F22-Seg-4/carve-test.diff`、`carve-test-sha1.txt`）。

## 八、§5.1 登记

无。

## 九、验证

`python plan.py` 通过全部断言（124 槽 ROM 字值、EQ 名/值、REF 目标、pins 求值、新名唯一、plate/EOL ASCII 且无旧名）。只读 `ApplyPlan.py check F22-Seg-4`：`[PASS] check slots=124 labels=21 renames=11 plates=18 Program_writes=0`（`check.log`）。

## 求助

无。
