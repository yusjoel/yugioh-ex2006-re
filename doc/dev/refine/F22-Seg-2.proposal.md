# Refine Proposal: F22-Seg-2 [080ff430..08100238)

## 一、段测绘

基线 `b07c01d9`。路线图 [22_cardlist_scene.md](22_cardlist_scene.md) §五第 2 段，3,592 B。段内 21 个原生函数，79 个 word：62 个池槽、`080ff764` 起 6 项和 `080ff850` 起 11 项两张跳表（ANALYSIS 的 `switchD_080ff75e`、`switchD_080ff842` 作用域）。62 个数据自动名全部为池槽主名。段内无 `ROM_INCBIN`/`.byte`，16 处 `.zero 0x2` 对齐。`select_card_at_scroll_position`（080ff980）全 ROM raw/OR1 与 Ghidra 入边均为 0，作为已解码函数保留，plate 注明。

段外读取的 ROM 数据：`0x09e4f1c4`（rom.s 已有 `card_subtype_category_table`）、`0x09e600f4`（Seg-1 已建 `card_list_page3_cursor_xy`）、`0x09e5fda0`（未结构化，本段 R7）。

## 二、关键结构（R6，置信度 high，除另注）

- `gCardListState`：+0 模式、+4 当前区段（0..3）、+6 页、+0xc/+0xe/+0x10 光标列/行/首行、+0x16 标志（bit0 网格视图、bit1 日文时复制到 gCardInfoPageState bit0、bit5 卡组计时、bit6 页 2 类别帧），+0x1a14 每区段张数表。各区段条目数组与计数偏移由 `08100048` 的分支给出（见 §五 0x2b9c..0x4ee2 十二个常量）。条目为半字，低 12 位卡号，高 4 位为剩余张数（`080ffd60` 读 `>>4`）。
- `gCardListView`：+6 消息 ID、+8 卡号、+0xe/+0x10 光标静止/移动计数、+0x12..+0x1a 光标缓存、+0x44 目标区段/菜单项、+0x46 保存的页、+0x74 条目数组指针、+0x78 条目数、+0x7a 行数。
- `0x0202f440`：F23 `init_card_list_scene_state` 以它调用 `store_ewram_ctx_ptr_and_clear_mode_flags`（F21 plate：把字体缓冲指针存入 gFontJpCtx+0），本段作为 `card_list_on_select_to_info_page` 第 4 参数。命名 `gCardListFontBuf`，置信度 med。
- 区段容量（`080ffc6c..080ffc8e`）：模式 1 时区段 1..3 上限 256，否则区段 1/2/3 为 80/15/30，满时消息 4/5/6。区段 0 浏览时同卡在区段 1..3 共 3 张（`count_valid_cards_by_slot_type` 三次求和 >2）给消息 1。
- `card_list_bg3_panels` 09e5fda0：21 条 24 B 记录（+0 tilemap、+4 tile、+8 调色板指针，+0xc 0，+0xd 起始行，+0xe 宽 30，+0xf 高，+0x10 首 tile，+0x12 tile 数，+0x14 调色板组偏移，+0x15 调色板数，+0x16 填充）。写入 BG3 屏幕块 31（Seg-1 `CARD_LIST_BG3CNT`）、字符块 2 和 BG 调色板 12 起。第 22 条位置 09e5ff98 已是另一张被引用表（Seg-3），故止于 21 条。

## 三、函数改名（C11）与 plate

|入口|原名|新名|依据|
|---|---|---|---|
|080ff434|apply_card_list_scroll_selection|open_card_info_for_selected_entry|取光标条目卡号调用 card_list_on_select_to_info_page，进入卡信息页；无滚动选择逻辑。|
|080ff4b8|dispatch_card_info_list_tick_by_state|tick_card_info_page_then_restore_list|仅调用 tick_card_info_page_by_state，完成或计时到期后 card_list_screen_init 恢复列表；无状态分派。|
|080ff528|trigger_card_name_render_if_idle|update_card_name_display_unless_timed_out|计时到期置 view+0x1e bit5，否则调用 update_card_info_name_display；不检查 idle。|
|080ff56c|dispatch_card_frame_render_by_mode|open_card_frame_view_for_page|按页（state+6），非模式，打开大卡框并把页设为 4。|
|080ff7e0|trigger_card_stats_render_on_timeout|render_card_stats_text_unless_timed_out|同上模式，调用 dispatch_card_stats_text_render；原名把计时到期当触发条件，方向相反。|
|080ff824|dispatch_card_type_and_render_frame|open_card_list_message_frame|按消息 ID（view+6）映射帧号并调用 render_card_frame_scene；无卡类型判断。|
|080ff8d0|dispatch_settings_card_display_by_mode|animate_slot_sprites_unless_timed_out|同上模式，调用 tick_card_slot_sprite_animation；与 settings 无关。|
|080ff9c0|reset_card_list_scroll_state|reset_card_list_cursor_cache|清的是光标缓存与两个计数，不是滚动状态。|
|080ff9e0|advance_card_list_frame_counter|update_card_list_cursor_idle_counters|两个计数分别统计光标静止与连续移动帧数。|
|080ffaa4|compute_card_list_scroll_position|get_card_list_cursor_entry_index|返回光标所指条目下标或 -1，不是滚动位置。|
|080ffaf8|update_card_list_scroll_page_state|toggle_card_list_grid_view|翻转 state+0x16 bit0 网格视图并保持光标卡。|
|080ffbec|update_card_list_scroll_position|add_selected_card_to_deck_section|容量与 3 张检查后 update_deck_slot_card_entry(区段, …, 1)。|
|080ffe38|advance_card_list_scroll_entry|assign_selected_card_category|写卡的类别半字节（write_deck_entry_type_nibble）并重建 4 个区段。|
|080fffc4|dispatch_card_list_render_by_scroll_mode|refresh_card_list_display|刷新整个列表显示，非按滚动模式分派。|
|08100048|resolve_card_scroll_offset_by_mode|select_card_list_section_entries|按区段与网格标志选条目数组与计数。|
|0810017c|write_card_list_slot_tiles_to_vram|draw_card_list_bg3_panel|写 BG3 tilemap（屏幕块 31）、BG tile 与调色板，不是 OBJ 槽 tile。|
|080ff918|render_card_stats_panel_if_scrolled|render_cursor_card_stats_panel|光标条目存在时渲染其统计面板，与滚动无关。|
|080ff980|select_card_at_scroll_position|queue_cursor_card_message_frame|写消息 ID 0xb 与卡号并置 view+0x1f bit0 请求消息框；与滚动无关。|

保留原名：return_one_scene_card_list、reinit_card_list_scroll_view、render_card_stats_panel_with_icon。全库注释按整词记号同步旧名（检查得 13 处 plate，含 Seg-1 `080fe308` 与段外 `08102828`、`08106b94`）；`doc/dev/eval/*.plate.txt` 与 CSV 同步。

21 份 plate（ASCII）：

- `080ff430`: Return 1.
- `080ff434`: Return 0 when get_card_list_cursor_entry_index finds no entry. Otherwise read the card ID (low 12 bits) of the entry from the array at gCardListView+0x74 and call card_list_on_select_to_info_page(card, 0, gVijaState, gCardListFontBuf). In Japanese (gSettings bits 2:0 zero) copy gCardListState+0x16 bit 1 to bit 0 of gCardInfoPageState. Clear DISPCNT and BG palette color 0, call clear_all_card_list_slot_flags and return 1.
- `080ff4b8`: Card info subpage step of tick_card_list_input_and_render. In mode 1 with the deck timer enabled (gCardListState+0x16 bit 5) and query_deck_timer_remaining returning 0, or when tick_card_info_page_by_state returns nonzero, call card_list_screen_init and return 1. Otherwise return 0.
- `080ff4f0`: If get_card_list_cursor_entry_index finds an entry, call clear_card_stats_render_flags and reset_card_list_cursor_cache, then init_card_list_scroll_entry with the entry card ID and return 1. Return 0 when no entry is selected.
- `080ff528`: In mode 1 with the deck timer enabled (gCardListState+0x16 bit 5) and query_deck_timer_remaining returning 0, set gCardListView+0x1e bit 5 and return 1. Otherwise call update_card_info_name_display and return gCardListView+0x1e bit 5.
- `080ff56c`: Open the card frame for page gCardListState+6: save the page at gCardListView+0x46, set the page to 4, call dispatch_card_frame_tile_load_by_type and render_card_frame_slot_to_vram, then place it with compute_card_slot_size_bounds. Page 0 needs mode 1 and gCardListState+8 = 1 (frame 0xb). Page 1 uses gCardListState+0xa = 1 or 2 (frames 0xc and 0xa) and resolve_card_gfx_row_by_type. Page 2 uses the cursor entry and picks frames 1 through 9 from the mode, section, gCardListState+0x16 bit 6 and the card category from card_stats_table field 8 and card_subtype_category_table. Page 3 maps gCardListState+0x12 = 1..6 to frames 0xd..0x12 placed from card_list_page3_cursor_xy. Return 1 when a frame opens, otherwise 0.
- `080ff7e0`: In mode 1 with the deck timer enabled (gCardListState+0x16 bit 5) and query_deck_timer_remaining returning 0, set gCardListView+0x1e bit 5 and return 1. Otherwise call dispatch_card_stats_text_render and return gCardListView+0x1e bit 5.
- `080ff824`: Map message ID gCardListView+6 = 1..11 to frame IDs 0-5, 0x10-0x12, 0x19 and 0xf. For a mapped ID save gCardListState+6 at gCardListView+0x46, set the page to 5, call dispatch_card_frame_tile_load_by_type and render_card_frame_scene(frame, gCardListView+8) and return 1. Return 0 for other IDs.
- `080ff8d0`: In mode 1 with the deck timer enabled (gCardListState+0x16 bit 5), query_deck_timer_remaining returning 0 and gCardListView+0x38 not 0x12, set gCardListView+0x1e bit 5 and return 1. Otherwise call tick_card_slot_sprite_animation and return gCardListView+0x1e bit 5.
- `080ff918`: Call clear_card_stats_render_flags and clear_card_display_flag_bits. If get_card_list_cursor_entry_index finds an entry, call render_card_stats_panel with its card ID and return 1; otherwise return 0.
- `080ff94c`: Call clear_card_display_flag_bits, clear_card_stats_render_flags and init_card_icon_tile_slots. If get_card_list_cursor_entry_index finds an entry, call render_card_attribute_badge_oam with its card ID. Return 1.
- `080ff980`: No direct calls or pointer words reference this entry. If get_card_list_cursor_entry_index finds an entry, call clear_card_stats_render_flags and reset_card_list_cursor_cache, store the card ID at gCardListView+8, set message ID 0xb at gCardListView+6 and gCardListView+0x1f bit 0, and return 1. Otherwise return 0.
- `080ff9c0`: Clear gCardListView+0xe, +0x10 and +0x14 through +0x1a and store CARD_LIST_CURSOR_CACHE_NONE at +0x12. Return 1.
- `080ff9e0`: Compare section gCardListState+4, page +6 and cursor fields +0xc, +0xe and +0x10 with the cache at gCardListView+0x12..+0x1a. On page 2 an unchanged cursor increments gCardListView+0xe up to 30 and a changed one clears it, while a changed cursor increments gCardListView+0x10 up to 30 and an unchanged one clears it. Off page 2 both counters are cleared. Store the current fields in the cache and return 1.
- `080ffaa4`: Return the entry index under the cursor. In grid view (gCardListState+0x16 bit 0) it is (gCardListState+0x10 + +0xe) * 10 + +0xc, otherwise +0x10 + +0xe. Return -1 when the index is not below the entry count at gCardListView+0x78.
- `080ffaf8`: Toggle grid view (gCardListState+0x16 bit 0). With no entries, also clear the cursor fields +0xc, +0xe and +0x10. Otherwise keep the card under the cursor, or the last entry, call select_card_list_section_entries and find_card_slot_by_id_and_mode and place the cursor on that card: column and row in grid view, row only in list view. Move rows into the top row +0x10 while more than four rows remain below it, call reset_card_list_cursor_cache and return 1.
- `080ffbec`: Add the card under the cursor to section gCardListView+0x44. With no cursor entry, clear message ID gCardListView+6 and return 0. Sections 1, 2 and 3 are full when their count at gCardListState+CARD_LIST_SECTION_COUNT_TABLE_OFFSET reaches 80, 15 or 30 (256 in mode 1); set message 4, 5 or 6 and return 0. When browsing section 0, a card with three copies in sections 1 to 3 sets message 1 and returns 0. Otherwise call update_deck_slot_card_entry(section, gCardListState+4, card, 1), adjust the cursor and top row when the last copy leaves the list and return 1.
- `080ffe38`: Set the category nibble of the card under the cursor to gCardListView+0x44 + 1. Return 0 with no cursor entry or an unchanged category. Otherwise call write_deck_entry_type_nibble, rebuild sections 0 to 3 with init_deck_slot_data, call select_card_list_section_entries and either clear the cursor fields (when read_card_list_field_by_index(gCardListState+4) equals find_card_in_type_table_by_mode(2, 10)) or adjust the cursor and top row when the card leaves the current list. Return 1.
- `080fffc4`: Call select_card_list_section_entries and draw BG3 panel 4, 9, 12 or 17 plus section gCardListState+4 for modes 0 to 3. Then call card_list_tile_renderer and setup_card_list_bg2_tilemap, redraw the visible slots and entry row with gCardListView+0, +2 and +4 set to 15, and reload the frame tiles and tile rows. Return 1.
- `08100048`: Select the entry array of section gCardListState+4. Section 0 uses CARD_LIST_SECTION0_ENTRIES_OFFSET; sections 1 to 3 use their list or grid arrays chosen by gCardListState+0x16 bit 0. Store the entry count at gCardListView+0x78 and the array pointer at +0x74; other sections keep both. Store the row count at +0x7a: (count + 9) / 10 in grid view, otherwise the count. Return 1.
- `0810017c`: Draw panel r0 of card_list_bg3_panels. Each 24-byte record holds tilemap, tile and palette pointers, the first row, width and height, the first tile, tile count, palette bank and palette count. Write the tilemap rows to BG3 screen block 31 with the first tile added and palette bank 12 plus bank, copy the tiles to char block 2 at first_tile * 32 and the palettes to BG palette banks 12 plus bank onward. Return 1.

## 四、九栏槽

EQ/REF/KEEP 含义同 F22-Seg-1。VRAM 目标与跳表按原值在导出后钉为符号（plan.json `pins`，22 项）：`080fff7c`→`gCardListView+0x78`，`081001dc`/`08100234` VRAM 标签，两个跳表基址槽及 17 项表项→ `switchD_…__switchdataD_…`/`switchD_…__caseD_x`（ANALYSIS 名，导出器不解析，同 F21-Seg-10 做法）。

|槽|原值|类型|符号|槽名|EOL|
|---|---|---|---|---|---|
|080ff448|0202a4d0|REF|gCardListState|lit_gcardliststate_f448|Flags at +0x16; bit 1 is copied to gCardInfoPageState in Japanese.|
|080ff44c|0202f3c0|REF|gCardListView|lit_gcardlistview_f44c|Entry array pointer at +0x74 gives the card ID of the cursor entry.|
|080ff4a4|02029eb0|REF|gVijaState|lit_gvijastate_f4a4|Third argument of card_list_on_select_to_info_page.|
|080ff4a8|0202f440|REF|gCardListFontBuf|lit_gcardlistfontbuf_f4a8|Fourth argument: the card list font buffer.|
|080ff4ac|02000000|REF|EWRAM_BASE|lit_ewram_base_f4ac|EWRAM base combined with GSETTINGS_OFFSET to read the language.|
|080ff4b0|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_f4b0|Offset of gSettings from EWRAM_BASE.|
|080ff4b4|0201afb0|REF|gCardInfoPageState|lit_gcardinfopagestate_f4b4|Japanese only: bit 0 receives gCardListState+0x16 bit 1.|
|080ff4e0|0202a4d0|REF|gCardListState|lit_gcardliststate_f4e0|Mode 1 with +0x16 bit 5 enables the deck timer check.|
|080ff51c|0202f3c0|REF|gCardListView|lit_gcardlistview_f51c|Entry array pointer at +0x74 gives the card ID of the cursor entry.|
|080ff554|0202a4d0|REF|gCardListState|lit_gcardliststate_f554|Mode 1 with +0x16 bit 5 enables the deck timer check.|
|080ff558|0202f3c0|REF|gCardListView|lit_gcardlistview_f558|Bit 5 of +0x1e marks the expired deck timer.|
|080ff584|0202a4d0|REF|gCardListState|lit_gcardliststate_f584|Page +6 selects the frame; it is saved at gCardListView+0x46 and set to 4.|
|080ff588|0202f3c0|REF|gCardListView|lit_gcardlistview_f588|Saved page at +0x46 and the entry array at +0x74.|
|080ff6a4|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_f6a4|Category of the card, indexed by card_stats_table field 8.|
|080ff6a8|098169b8|KEEP|—|lit_card_stats_table_f6a8|Eleven halfwords per card; field 8 indexes the category table.|
|080ff760|080ff764|KEEP|—|lit_card_frame_page3_switch_table_f760|Six frame cases for gCardListState+0x12 values 1 through 6.|
|080ff7d4|09e600f4|REF|card_list_page3_cursor_xy|lit_card_list_page3_cursor_xy_f7d4|Page 3 frame origin: X-8 and Y+10 from the cursor pair.|
|080ff80c|0202a4d0|REF|gCardListState|lit_gcardliststate_f80c|Mode 1 with +0x16 bit 5 enables the deck timer check.|
|080ff810|0202f3c0|REF|gCardListView|lit_gcardlistview_f810|Bit 5 of +0x1e marks the expired deck timer.|
|080ff844|0202a4d0|REF|gCardListState|lit_gcardliststate_f844|Page +6 is saved at gCardListView+0x46 and set to 5.|
|080ff848|0202f3c0|REF|gCardListView|lit_gcardlistview_f848|Message ID at +6 and card ID at +8.|
|080ff84c|080ff850|KEEP|—|lit_card_list_message_switch_table_f84c|Eleven cases for message IDs 1 through 11.|
|080ff900|0202a4d0|REF|gCardListState|lit_gcardliststate_f900|Mode 1 with +0x16 bit 5 enables the deck timer check.|
|080ff904|0202f3c0|REF|gCardListView|lit_gcardlistview_f904|Skip the timeout when +0x38 is 0x12; bit 5 of +0x1e marks it.|
|080ff940|0202f3c0|REF|gCardListView|lit_gcardlistview_f940|Entry array pointer at +0x74 gives the card ID of the cursor entry.|
|080ff97c|0202f3c0|REF|gCardListView|lit_gcardlistview_f97c|Entry array pointer at +0x74 gives the card ID of the cursor entry.|
|080ff9b4|0202f3c0|REF|gCardListView|lit_gcardlistview_f9b4|Store the card ID at +8, message 0xb at +6 and set +0x1f bit 0.|
|080ff9d8|0202f3c0|REF|gCardListView|lit_gcardlistview_f9d8|Cursor cache +0x12..+0x1a and the counters +0xe and +0x10.|
|080ff9dc|0000ffff|EQ|CARD_LIST_CURSOR_CACHE_NONE|lit_card_list_cursor_cache_none_f9dc|Cached section at +0x12 that never matches gCardListState+4.|
|080ffa30|0202a4d0|REF|gCardListState|lit_gcardliststate_fa30|Section +4, page +6 and cursor fields +0xc, +0xe and +0x10.|
|080ffa34|0202f3c0|REF|gCardListView|lit_gcardlistview_fa34|Idle counters at +0xe and +0x10, cache at +0x12..+0x1a.|
|080ffacc|0202a4d0|REF|gCardListState|lit_gcardliststate_facc|Grid flag +0x16 bit 0, column +0xc, row +0xe and top row +0x10.|
|080ffad0|0202f3c0|REF|gCardListView|lit_gcardlistview_fad0|Entry count of the current section at +0x78.|
|080ffb28|0202a4d0|REF|gCardListState|lit_gcardliststate_fb28|Toggle +0x16 bit 0 and rebuild the cursor fields.|
|080ffb2c|0202f3c0|REF|gCardListView|lit_gcardlistview_fb2c|Entry count +0x78, rows +0x7a and the entry array +0x74.|
|080ffc1c|0202a4d0|REF|gCardListState|lit_gcardliststate_fc1c|Mode +0, section +4 and the count table at +0x1a14.|
|080ffc20|0202f3c0|REF|gCardListView|lit_gcardlistview_fc20|Destination section at +0x44 and message ID at +6.|
|080ffcb0|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_off_fcb0|Card count halfword per section; sections 1..3 are full at 80, 15 or 30.|
|080ffeb0|0202a4d0|REF|gCardListState|lit_gcardliststate_feb0|Section +4, cursor fields and the grid flag at +0x16.|
|080ffeb4|0202f3c0|REF|gCardListView|lit_gcardlistview_feb4|Target category from +0x44 and the entry array at +0x74.|
|080fff7c|0202f438|KEEP|—|lit_card_list_entry_count_ptr_ff7c|Address of the entry count at gCardListView+0x78.|
|080fffe0|0202a4d0|REF|gCardListState|lit_gcardliststate_ffe0|Mode +0 and section +4 select the BG3 panel.|
|080fffe4|0202f3c0|REF|gCardListView|lit_gcardlistview_ffe4|Set the redraw masks at +0, +2 and +4 to 15.|
|08100060|0202a4d0|REF|gCardListState|lit_gcardliststate_0060|Section +4 and the grid flag at +0x16 select the entry array.|
|08100064|0202f3c0|REF|gCardListView|lit_gcardlistview_0064|Store the array at +0x74, the count at +0x78 and the rows at +0x7a.|
|08100088|00004ed4|EQ|CARD_LIST_SECTION0_COUNT_OFFSET|lit_card_list_section0_count_off_0088|Entry count of section 0.|
|0810008c|00002b9c|EQ|CARD_LIST_SECTION0_ENTRIES_OFFSET|lit_card_list_section0_entries_off_008c|Halfword entry array of section 0.|
|081000a0|00004ede|EQ|CARD_LIST_SECTION1_GRID_COUNT_OFFSET|lit_card_list_section1_grid_count_off_00a0|Section 1 entry count in grid view.|
|081000c0|00004ed6|EQ|CARD_LIST_SECTION1_COUNT_OFFSET|lit_card_list_section1_count_off_00c0|Section 1 entry count in list view.|
|081000c4|000040cc|EQ|CARD_LIST_SECTION1_GRID_ENTRIES_OFFSET|lit_card_list_section1_grid_entries_off_00c4|Section 1 entry array in grid view.|
|081000cc|00003ecc|EQ|CARD_LIST_SECTION1_ENTRIES_OFFSET|lit_card_list_section1_entries_off_00cc|Section 1 entry array in list view.|
|081000e0|00004ee0|EQ|CARD_LIST_SECTION2_GRID_COUNT_OFFSET|lit_card_list_section2_grid_count_off_00e0|Section 2 entry count in grid view.|
|08100100|00004ed8|EQ|CARD_LIST_SECTION2_COUNT_OFFSET|lit_card_list_section2_count_off_0100|Section 2 entry count in list view.|
|08100104|000046cc|EQ|CARD_LIST_SECTION2_GRID_ENTRIES_OFFSET|lit_card_list_section2_grid_entries_off_0104|Section 2 entry array in grid view.|
|0810010c|000044cc|EQ|CARD_LIST_SECTION2_ENTRIES_OFFSET|lit_card_list_section2_entries_off_010c|Section 2 entry array in list view.|
|08100120|00004ee2|EQ|CARD_LIST_SECTION3_GRID_COUNT_OFFSET|lit_card_list_section3_grid_count_off_0120|Section 3 entry count in grid view.|
|08100140|00004eda|EQ|CARD_LIST_SECTION3_COUNT_OFFSET|lit_card_list_section3_count_off_0140|Section 3 entry count in list view.|
|08100144|00004ccc|EQ|CARD_LIST_SECTION3_GRID_ENTRIES_OFFSET|lit_card_list_section3_grid_entries_off_0144|Section 3 entry array in grid view.|
|08100168|00004acc|EQ|CARD_LIST_SECTION3_ENTRIES_OFFSET|lit_card_list_section3_entries_off_0168|Section 3 entry array in list view.|
|081001d8|09e5fda0|REF|card_list_bg3_panels|lit_card_list_bg3_panels_01d8|Twenty-one 24-byte BG3 panel records.|
|081001dc|0600f800|REF|vram_bg_screenblock31_base|lit_vram_bg_screenblock31_base_01dc|BG3 tilemap in screen block 31.|
|08100234|06008000|REF|bg_character_block2_base|lit_bg_character_block2_base_0234|Panel tiles go to char block 2 at first_tile*32.|

新建常量（`constants/card_list.inc`）：`CARD_LIST_CURSOR_CACHE_NONE`=0xffff、`CARD_LIST_SECTION_COUNT_TABLE_OFFSET`=0x1a14、`CARD_LIST_SECTION0_COUNT_OFFSET`=0x4ed4、`CARD_LIST_SECTION0_ENTRIES_OFFSET`=0x2b9c、`CARD_LIST_SECTION1_GRID_COUNT_OFFSET`=0x4ede、`CARD_LIST_SECTION1_COUNT_OFFSET`=0x4ed6、`CARD_LIST_SECTION1_GRID_ENTRIES_OFFSET`=0x40cc、`CARD_LIST_SECTION1_ENTRIES_OFFSET`=0x3ecc、`CARD_LIST_SECTION2_GRID_COUNT_OFFSET`=0x4ee0、`CARD_LIST_SECTION2_COUNT_OFFSET`=0x4ed8、`CARD_LIST_SECTION2_GRID_ENTRIES_OFFSET`=0x46cc、`CARD_LIST_SECTION2_ENTRIES_OFFSET`=0x44cc、`CARD_LIST_SECTION3_GRID_COUNT_OFFSET`=0x4ee2、`CARD_LIST_SECTION3_COUNT_OFFSET`=0x4eda、`CARD_LIST_SECTION3_GRID_ENTRIES_OFFSET`=0x4ccc、`CARD_LIST_SECTION3_ENTRIES_OFFSET`=0x4acc。复用 `GSETTINGS_OFFSET`。`0xffff` 已有多个同值常量（SLOT_CARD_EMPTY 等），语义均不同，故新建 `CARD_LIST_CURSOR_CACHE_NONE`。新 EWRAM 标签 `gCardListFontBuf`=0x0202f440 写入 `constants/ewram.inc`。

## 五、段外 ROM 数据（R7）

`asm/rom.s` 中 Seg-1 留下的 `.incbin 0x1E5FDA0, 0x258` 切为 `card_list_bg3_panels` 21 条记录（504 B，指针以原值 `.word` 表示）+ `.incbin 0x1E5FF98, 0x60`。逐条字段：

- [0] 09e18e14 09e1c294 09e312b4, row 0, 30x2, tile 0x2+27, pal 0 x1
- [1] 09e18e8c 09e1c5f4 09e312d4, row 0, 30x2, tile 0x2+27, pal 0 x1
- [2] 09e18f04 09e1c954 09e312f4, row 0, 30x2, tile 0x2+27, pal 0 x1
- [3] 09e18f7c 09e1ccb4 09e31314, row 2, 30x3, tile 0x1e+55, pal 1 x1
- [4] 09e19030 09e1d394 09e31334, row 5, 30x15, tile 0x56+68, pal 2 x1
- [5] 09e193b4 09e1dc14 09e31354, row 5, 30x15, tile 0x56+68, pal 2 x1
- [6] 09e19738 09e1e494 09e31374, row 5, 30x15, tile 0x56+68, pal 2 x1
- [7] 09e19abc 09e1ed14 09e31394, row 5, 30x15, tile 0x56+68, pal 2 x1
- [8] 09e19e40 09e1f594 09e313b4, row 0, 30x5, tile 0x2+46, pal 0 x1
- [9] 09e19f6c 09e1fb54 09e313d4, row 0, 30x5, tile 0x2+52, pal 0 x1
- [10] 09e1a098 09e201d4 09e313f4, row 5, 30x15, tile 0x36+55, pal 2 x1
- [11] 09e1a41c 09e208b4 09e31414, row 5, 30x15, tile 0x36+56, pal 2 x1
- [12] 09e1a7a0 09e20fb4 09e31434, row 0, 30x5, tile 0x2+9, pal 0 x1
- [13] 09e1a8cc 09e210d4 09e31454, row 5, 30x15, tile 0x56+63, pal 2 x1
- [14] 09e1ac50 09e218b4 09e31474, row 5, 30x15, tile 0x56+63, pal 2 x1
- [15] 09e1afd4 09e22094 09e31494, row 5, 30x15, tile 0x56+63, pal 2 x1
- [16] 09e1b358 09e22874 09e314b4, row 0, 30x5, tile 0x2+47, pal 0 x1
- [17] 09e1b484 09e22e54 09e314d4, row 5, 30x15, tile 0x32+49, pal 2 x1
- [18] 09e1b808 09e23474 09e314f4, row 5, 30x15, tile 0x32+49, pal 2 x1
- [19] 09e1bb8c 09e23a94 09e31514, row 5, 30x15, tile 0x32+49, pal 2 x1
- [20] 09e1bf10 09e240b4 09e31534, row 5, 30x15, tile 0x32+49, pal 2 x1

## 六、§5.1

无新增（段内无原始块）。
