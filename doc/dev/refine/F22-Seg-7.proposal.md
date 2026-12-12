# Refine Proposal: F22-Seg-7  [0x08103b3c..0x081047e8)

模块 `asm/22_cardlist_scene.s`，3,244 B。执行脚本 `output/ghidra-runs/F22-Seg-7/plan.py`（写 `plan.json`）与 `carve.py`；只读检查 `check.log` 为 `[PASS] check slots=73 labels=18 renames=13 plates=15 Program_writes=0`。

## 段测绘

- 函数入口 14 个（Ghidra 原生）+ 1 个新建：`08103b3c` collect_valid_card_pairs_to_buf、`08103c3c` apply_card_obj_attr_by_type、`08103c90` compare_card_list_entry_ids（Seg-5 建的 USER 代码标签，不在任何函数体内，本段经 `create_functions` 建函数）、`08103ca0` compare_deck_slot_entries_for_sort、`08104130` check_card_valid_for_deck_slot、`08104318` reset_card_list_scroll_offset、`08104328` return_one_card_list_stub、`0810432c` render_card_list_oam_entries、`08104458` return_one_card_list_oam_stub、`0810445c` load_card_frame_tile_row_by_index、`081044ac` clear_card_list_slot_flag_by_index、`081044c0` write_slot_display_coords、`081044d4` blend_palette_entry_by_scroll_pos、`081045c4` setup_card_list_scene_bg_regs、`081047cc` clear_dispcnt_blendcnt_and_obj_list。
- 残留自动名槽：73 个池 word 全部为 `DAT_`/`PTR_` 自动名；无跳表（`check_card_valid_for_deck_slot` 的分支为 cmp 链）。
- ROM_INCBIN / .byte 块：0 个。

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/22_cardlist_scene.s --range 0x08103b3c 0x081047e8`：

```
blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0
```

段内无原始块，§5.1 无新增。段外被本段读取的 ROM 数据（全 ROM 4 字节对齐 word 扫描为证）：

|目标|全 ROM word 命中|现状|处理|
|---|---|---|---|
|09e25f34|081044a8（本段）|rom.s `.incbin 0x1E25F34, 0x680` 起点|carve：标签 `card_list_cursor_sprite_tiles` + `.incbin 0x400`（两块 0x200）+ `.incbin 0x1E26334, 0x280`|
|09e26334|081094c8（F23）|同上块内|只切分，不命名（留给 F23 消费者）|
|09e315d4|081045bc（本段）|`pal_gap.bin` 内 +0x40|Ghidra USER 标签 `card_list_cursor_palette` → rom_data.inc（同 Seg-4 `card_list_mode3_marker_palette`）|
|09e6048c|08104414、081044a0（本段）|`.incbin 0x1E60154, 0x1038` 内|carve：`card_list_cursor_sprite_groups` 14 条 x 12 B|
|09e60154..09e6045c|记录 +8 指针 14 处（09e60494..09e60530）|同上|carve：12 份部件表 `card_list_cursor_parts_<n>`（n = 首个使用者；光标 12 复用 0，光标 6 复用 4），连续无空隙，止于 09e6048c|
|09e60558|08104760（本段）、08104870、08105d10、08105f04（Seg-8/9）|同上|carve：`card_list_menu_item_lists` 2 条 x 8 B|
|09e60534 / 09e60546|09e6055c / 09e60564（上表指针）|同上|carve：`card_list_menu_items_lang0`（0..8）、`card_list_menu_items_other_lang`（0..6, 8）+ 1 个对齐半字|
|09e60568 之后|09e605f0、09e605fc、08106668 等（他段）|同上|保留 `.incbin 0x1E60568, 0xC24`|

另三处命中 `09e261f9`（源 0819b870）、`09e60304`（源 08f84e40）、`09e604fb`（源 08137dec）：值为奇地址或落在上述已识别结构内部，源位于远端数据区，不计为引用。

## 关键结构证据 (R6)

- **排序键掩码 gCardListView+0x7c**（high）：`apply_card_obj_attr_by_type` 08103c3e..08103c58 读区段字段 `gCardListState+0x29c+s*2`（0xa7<<2）为 v，写 `1<<v`；v=0 结束，v=1/7 跳 08103c70 只或 0x8000，其余先或 0x4000（08103c66..08103c6e）再或 0x8000。比较器 08103cb2..0810412a 依次测试位 0..10、14、15：位 0/15 `card_name_sort_keys[(id*6+lang)*2]`（08103cc4..08103ce8、081040ee..08104112）；位 1/14 分类表；位 2/3 先按分类（7→0xfe、8→0xff、其余 0）再比字段 3/4 降序；位 4/5 属性/种族键表；位 6 字段 5 降序；位 7 分类（7→-2、8→-1）再按字段 9 查魔法/陷阱细分表；位 8/9/10 为 player_card_inventory_base byte1 bits1:0、byte1 bit4（降序）、byte0 bits7:4（降序）。原名 "obj attr by type" 与机制不符。
- **过滤字段 (s,k) = gCardListState+0x2a4+(s*7+k)*2**（high）：`check_card_valid_for_deck_slot` 08104152..08104162（k0，0xa9<<2）、08104194（k1，0x2a6）、081041f2（k2，0xaa<<2）、08104248（k3，0x2aa）、08104274（k4，0xab<<2）、081042be（k5，0x2ae）、081042e8（k6，0xac<<2）；各 k 受 gCardListView+0x7e 位 k 门控。k1 的 0xf0/0xf1 特值见 0810419e..081041d2；k2 的等级段见 08104200..08104228；k6 调 `test_card_flag_bit`（`asm/20_anim_jp_tileblit.s:13267` plate：内部卡 ID + 位号）。函数与 deck slot 无关。
- **card_stats_table 字段 0 = 内部卡 ID**（high）：`check_card_pair_allowed` 与 POLYMERIZATION_CID 等内部 ID 比较（`asm/05_equip_eligibility_a.s:3583` 起），`test_card_flag_bit` plate 写明 internal card ID；字段 3..9 = ATK/DEF/等级/种族/属性/副类别/细分（`doc/dev/data-structure/card-attributes.md` 布局，card_stats_table=0x098169b8 相对记录起点偏移 2）。
- **collect_valid_card_pairs_to_buf**（high）：r0 为 0x118 B 卡组记录（0x18/0x19/0x1a 计数、0x1c/0xbc/0xda 列表，08103b5c..08103c22），r1 卡号，r2 可空输出缓冲（08103b88 `cmp r1,#0` 为真才 str）。唯一调用者 `find_deck_record_card_over_limit` 以 r2=0 调用并与张数上限比较（`asm/22_cardlist_scene.s:9832` plate）。旧注释“r10=output_buf”与代码不符（r10 为 card_stats_table，08103ba2..08103ba4）。
- **光标精灵组**（high）：`gCardListState+0x30` u32 位 n = 光标 n 可见（0810448a 置位、081044b4 清位、0810435e 测试）；位置 `+0x34/+0x36+n*4`（081044c6..081044c8、081043a0/081043ae）。`load_card_frame_tiles_for_page`（`asm/22_cardlist_scene.s:7335`）按页与光标下标 +8/+0xa/+0x12 选 n；`080ff0c4` 以 `card_list_page1_cursor_xy` 坐标调用 write_slot_display_coords（`asm/22_cardlist_scene.s:2560..2588`）。部件表每项为 tile 列/行 + dX/dY + 形状位，四角（列 0/2）加横边（列 1）组成矩形框（carve 字节）。attr2 = (0x39c + 行*32 + 列) | 0xa000 | 0x800（081043e8..0810441c）；0x39c*32 = 0x7380 与 `load_card_frame_tile_row_by_index` 目标 0x06017380 一致，调色板 10 与 `blend_palette_entry_by_scroll_pos` 写 0x05000340（OBJ 调色板 10）一致。
- **gCardListView+0x32 = 光标调色板脉动相位**（high）：081044e2..081044fc 取相位 p 得权重 t=p 或 30-p，08104592..081045a4 p+1 且 >29 归零；`reset_card_list_scroll_offset` 只写 +0x32=0，`load_card_frame_tile_row_by_index` 显示光标时也清 +0x32。与“滚动”无关。
- **clear_dispcnt_blendcnt_and_obj_list**（high）：081047d6 `movs r0,#0xa0; lsls r0,#0x13` = 0x05000000（PALRAM 背景色 0），不是 BLDCNT 0x04000050。`setup_card_list_scene_bg_regs` 0810462a 同样写背景色 0。
- **setup_card_list_scene_bg_regs**（寄存器/VRAM/光标夹紧 high；菜单语义 med）：除 BG 寄存器外还清 WININ/WINOUT 字节（0810460c..0810461a）、写 DISPCNT 0x1d00（0810461c..08104624）、背景色 0、清五块 VRAM 起始 0x40 B（`zero_fill_by_halfword` 长度为字节数，`asm/21_font_title_scene.s:1723` plate）、按 gSettings 语言写 gCardListView+0x22、夹紧列表光标 +0x24/+0x26（081046d8..08104720）、按 gCardListState+0x1a 在条目表中定位光标行（08104736..0810479e），再调 4 个显示初始化函数。同一条目表在 Seg-8 08105ca2..08105cfc（gCardListState+0x18 = 0）按条目数绘制行，据此称“菜单条目”。

## 函数改名 (FUNC_RENAME，段内 11 + 段前 2)

|地址|旧名|新名|indeg|理由|
|---|---|---|---|---|
|08103b3c|collect_valid_card_pairs_to_buf|collect_deck_record_copies_of_card|1|统计卡组记录中与 r1 同卡（check_card_pair_allowed 别名等价）的张数，可选输出|
|08103c3c|apply_card_obj_attr_by_type|set_sort_keys_from_section_field|3|写排序键掩码 +0x7c，无 OBJ 属性|
|08104130|check_card_valid_for_deck_slot|check_card_matches_section_filters|2|按区段过滤字段判定|
|08104318|reset_card_list_scroll_offset|reset_card_list_cursor_pulse|9|+0x32 为光标脉动相位|
|0810432c|render_card_list_oam_entries|draw_card_list_cursor_sprites|7|只绘光标精灵组|
|0810445c|load_card_frame_tile_row_by_index|show_card_list_cursor_sprite|5|载光标 tile 块 + 置可见位 + 重启脉动|
|081044ac|clear_card_list_slot_flag_by_index|hide_card_list_cursor_sprite|4|只清可见位（旧注释“+0x32 置 0”不成立）|
|081044c0|write_slot_display_coords|set_card_list_cursor_sprite_xy|8|写光标 n 坐标|
|081044d4|blend_palette_entry_by_scroll_pos|pulse_card_list_cursor_palette|1|按脉动相位混合 16 色写 OBJ 调色板 10|
|081045c4|setup_card_list_scene_bg_regs|init_card_list_scene_display_and_cursor|5|BG 寄存器只占一部分，另含显示/VRAM/光标初始化|
|081047cc|clear_dispcnt_blendcnt_and_obj_list|clear_dispcnt_backdrop_and_obj_list|6|写的是背景色 0，不是 BLDCNT|
|08101454（段前，Rule 1）|load_card_frame_tiles_for_page|show_card_list_cursor_for_page|-|先 `hide_all_card_list_cursor_sprites`，再按页 +6 与 +8/+0xa/+0x12/+0x16 bit0 选光标 3..13 调 `show_card_list_cursor_sprite`，页 4/5 时只隐藏；无 tile 帧加载（`asm/22_cardlist_scene.s:7335`）|
|081014e4（段前，Rule 1）|clear_all_card_list_slot_flags|hide_all_card_list_cursor_sprites|-|对 n = 0..13 调 `hide_card_list_cursor_sprite`（`asm/22_cardlist_scene.s:7417`）|

保留：`compare_deck_slot_entries_for_sort`（比较两条视图列表条目，名可用；改名须连带 Seg-6 三个 `lit_compare_deck_slot_entries_for_sort_ptr_*` 槽标签与钉住，本段不动）、`return_one_card_list_stub`、`return_one_card_list_oam_stub`。

新建函数：`create_functions` = [["0x8103c90", "compare_card_list_entry_ids"]]（Seg-5 三处钉住 `compare_card_list_entry_ids+1` 作 bsearch_index_by_callback 回调：08102528、08102a18、08102ae8）。

## PLATE（全部 ASCII，整篇替换）

- `08103b3c` collect_deck_record_copies_of_card: Count the cards of deck record r0 that are copies of card r1 and store them at r2 when r2 is not NULL. For each halfword card c of list 0x1c (count byte 0x18), list 0xbc (byte 0x19) and list 0xda (byte 0x1a), call check_card_pair_allowed(field 0 of card r1, field 0 of c) on the card_stats_table internal IDs; a nonzero result stores c as a u32 at the next r2 slot (when r2 != NULL) and counts it. Return the count. find_deck_record_card_over_limit calls it with r2 = NULL and compares the count with the copy limit.
- `08103c3c` set_sort_keys_from_section_field: Set the sort key mask gCardListView+0x7c of section r0 from its section field v (signed halfword at gCardListState+0x29c + r0 * 2): mask = 1 << v. v = 0 adds no tie-break bits (mask = 1); v = 1 or 7 adds 0x8000; other values add 0x4000 and 0x8000. compare_deck_slot_entries_for_sort tests the bits in order, so bits 14 and 15 break ties by category and by name key. Return 1.
- `08103c90` compare_card_list_entry_ids: bsearch_index_by_callback comparator: return (entry r0 bits 11:0) - (entry r1 bits 11:0), comparing two card list entries by card number. Pointer compare_card_list_entry_ids+1 is passed by search_card_list_subtable_by_key and move_card_copies_between_sections.
- `08103ca0` compare_deck_slot_entries_for_sort: qsort and search comparator for two view list entries r0, r1 (card numbers a, b = bits 11:0). Test the gCardListView+0x7c sort key bits in order and return the first nonzero difference: bit 0 and bit 15 card_name_sort_keys[a * 6 + language] ascending (language = gSettings bits 2:0); bit 1 and bit 14 category (card_subtype_category_table[field 8]) ascending; bit 2 and bit 3 monsters, then category 7, then 8, and for monsters field 3 (ATK) or field 4 (DEF) descending; bit 4 zone_card_attribute_sort_keys[field 7]; bit 5 zone_card_race_sort_keys[field 6]; bit 6 field 5 (level) descending; bit 7 category with 7 and 8 ranked first, then spell_subtype_sort_offsets or trap_subtype_sort_offsets[field 9]; bit 8 player_card_inventory_base byte 1 bits 1:0; bit 9 byte 1 bit 4 descending; bit 10 byte 0 bits 7:4 descending. Fields are card_stats_table halfwords. With no difference return a - b.
- `08104130` check_card_matches_section_filters: Return 1 when card r1 passes the filter fields of section r0, else 0. Filter field k is the signed halfword at gCardListState+0x2a4 + (r0 * 7 + k) * 2 and is tested only when bit k of gCardListView+0x7e is set (filter_section_cards_by_fields sets it for fields >= 0). k 0: player_card_inventory_base byte 0 bits 7:4 >= field. k 1: category c = card_subtype_category_table[field 8]; field 0xf0 needs c 0..1, 0xf1 needs c 7..8, other values need c == field. k 2: level (field 5) 1..4 for 0, 5..6 for 1, above 6 for 2, any level otherwise. k 3: attribute (field 7) == field. k 4: race (field 6) == field. k 5: c is 7 or 8 and field 9 == field. k 6: test_card_flag_bit(field 0 internal ID, field) != 0. Card fields are card_stats_table halfwords.
- `08104318` reset_card_list_cursor_pulse: Restart the cursor palette pulse: gCardListView+0x32 = 0. Return 1.
- `08104328` return_one_card_list_stub: Return 1 without side effects. Called as an empty step by the card list scene handlers.
- `0810432c` draw_card_list_cursor_sprites: Draw the visible cursor sprites. Do nothing when gCardListView+0x1e bit 0 or +0x1f bit 7 is set. For n in 0..13 with bit n of gCardListState+0x30 set (n = 0 also needs gCardListView+0x1e bits 3 and 4), take record n of card_list_cursor_sprite_groups and draw each of its parts with dispatch_oam_write_by_mode: X = gCardListState+0x34 + n * 4 + record dx + part dx (+0x200 if negative), Y = +0x36 + n * 4 + record dy + part dy (+0x100 if negative), attribute bits from part +6, attr2 = tile 0x39c + row * 32 + column, palette 10, priority 2 when gCardListView+0x1e bit 1 is set. Then call pulse_card_list_cursor_palette when any cursor is visible. Return 1.
- `08104458` return_one_card_list_oam_stub: Return 1 without side effects. Called next to draw_card_list_cursor_sprites by the card list scene handlers.
- `0810445c` show_card_list_cursor_sprite: Show cursor sprite r0 (0..13): copy the 4x4-tile block (0x200 bytes) selected by halfword 0 of its card_list_cursor_sprite_groups record from card_list_cursor_sprite_tiles to CARD_LIST_CURSOR_OBJ_TILES_VRAM with tile_2d_row_copy, set bit r0 of gCardListState+0x30 and restart the pulse (gCardListView+0x32 = 0). Return 1.
- `081044ac` hide_card_list_cursor_sprite: Hide cursor sprite r0: clear bit r0 of gCardListState+0x30. Return 1.
- `081044c0` set_card_list_cursor_sprite_xy: Set the position of cursor sprite r0: X r1 at gCardListState+0x34 + r0 * 4, Y r2 at +0x36 + r0 * 4. Return 1.
- `081044d4` pulse_card_list_cursor_palette: Write one step of the cursor palette pulse. Phase p = gCardListView+0x32 gives weight t = p (p <= 15) or 30 - p. Each 5-bit channel c of the 16 colors of card_list_cursor_palette becomes (c * (15 - t) + ((c + 93) >> 2) * t) / 15; the 0x20 bytes go to CARD_LIST_OBJ_PALETTE10_RAM. Then p + 1, wrapping to 0 after 29. Return 1.
- `081045c4` init_card_list_scene_display_and_cursor: Initialize the display and list cursor of the card list scene. Write CARD_LIST_SCENE_INIT_BG0CNT, CARD_LIST_BG1CNT, CARD_LIST_SCENE_INIT_BG2CNT and CARD_LIST_SCENE_INIT_BG3CNT, clear BG0HOFS..BG3VOFS and the WININ/WINOUT bytes, set DISPCNT 0x1d00 and backdrop color 0, then call apply_blend_fadeout_flat. Clear gCardListView+0x1f bit 6, store CARD_LIST_GPRNG_174_INIT at gPrng+0x174 and clear 0x40 bytes at VRAM 0x06000000, 0x06004000, 0x06008000, 0x0600c000 and 0x06010000. gCardListView+0x22 = 1 when gSettings bits 2:0 are nonzero. Clamp the cursor: row +0x24 plus top +0x26 must stay below get_card_data_format_id() (gCardListState+0x18 = 4), gCardListState+0x24 + 12 (kinds 5, 6) or 60 (others), else both are 0; a row above 7 moves into the top row. Clear +0x28..+0x30 and +0x20 bit 0. When gCardListState+0x1a >= 0, map 1/2/3/4 to item 0/1/2/1 (else -1) and set the row to its index in card_list_menu_item_lists[+0x22]. Call init_card_list_sprite_oam_and_bg, load_card_frame_tile_to_vram_slot_a, load_card_frame_tile_to_vram_slot_b (kind != 0) and render_card_frame_scene(0x18, 0) (kind 5). Return 1.
- `081047cc` clear_dispcnt_backdrop_and_obj_list: Write 0 to DISPCNT and to backdrop color 0 at PALRAM 0x05000000, then call init_scene_obj_list. Return 1.

## 符号化计划（73 槽：REF 44 / EQ 15 / KEEP 14）

- EQ 复用：GSETTINGS_OFFSET、CARD_LIST_BG1CNT、CARD_LIST_GPRNG_174_INIT、BG_CHAR_VRAM_CB2、OBJ_TILE_VRAM_BASE（均已为 Ghidra equate，按经验不钉住）。
- EQ 新建（`constants/card_list.inc`）：见“新增 constants”8 个。VRAM/PALRAM 新常量 CARD_LIST_CURSOR_OBJ_TILES_VRAM、CARD_LIST_OBJ_PALETTE10_RAM 由 equate 渲染，不钉住。
- REF：gCardListState / gCardListView / player_card_inventory_base / EWRAM_BASE / gPrng / card_subtype_category_table / card_name_sort_keys / 四张属性、种族、细分键表 / bg_character_block2_base、vram_bg_charblock3_base（钉住同名，同 Seg-1 做法）/ 4 个新 ROM 标签。
- KEEP：card_stats_table 12 槽（`.word card_stats_table` 已正确）、BG0CNT、BG0HOFS。
- pins（2）：`081046c4` → `bg_character_block2_base`，`081046c8` → `vram_bg_charblock3_base`。

### 全部槽

|槽|值|类型|名称 / 钉住|槽标签|EOL|
|---|---|---|---|---|---|
|08103c38|098169b8|KEEP|-|lit_card_stats_table_3c38|Field 0 (internal ID) of card r1 and of each record card for check_card_pair_allowed.|
|08103c88|0202a4d0|REF|gCardListState|lit_gcardliststate_3c88|Section field s at +0x29c + s * 2 picks the primary sort key bit.|
|08103c8c|0202f3c0|REF|gCardListView|lit_gcardlistview_3c8c|+0x7c sort key mask: 1 << field, then 0x4000 and 0x8000 tie-breaks.|
|08103cf0|0202f3c0|REF|gCardListView|lit_gcardlistview_3cf0|+0x7c sort key mask tested bit by bit.|
|08103cf4|02000000|REF|EWRAM_BASE|lit_ewram_base_3cf4|gSettings base for the language index.|
|08103cf8|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_3cf8|gSettings bits 2:0 = language column of card_name_sort_keys.|
|08103cfc|09832604|REF|card_name_sort_keys|lit_card_name_sort_keys_3cfc|Bit 0: halfword at +(card * 6 + language) * 2, ascending.|
|08103d44|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_3d44|Bit 1: category of field 8 (subtype), ascending.|
|08103d48|098169b8|KEEP|-|lit_card_stats_table_3d48|Field 8 (subtype) of both cards.|
|08103d90|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_3d90|Bit 2: category 7 ranks 0xfe, 8 ranks 0xff, others 0.|
|08103d94|098169b8|KEEP|-|lit_card_stats_table_3d94|Field 8 (subtype); then field 3 (ATK) descending for categories other than 7 and 8.|
|08103e20|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_3e20|Bit 3: category 7 ranks 0xfe, 8 ranks 0xff, others 0.|
|08103e24|098169b8|KEEP|-|lit_card_stats_table_3e24|Field 8 (subtype); then field 4 (DEF) descending for categories other than 7 and 8.|
|08103ea8|098169b8|KEEP|-|lit_card_stats_table_3ea8|Bit 4: field 7 (attribute) of both cards.|
|08103eac|09e4f284|REF|zone_card_attribute_sort_keys|lit_zone_card_attribute_sort_keys_3eac|Bit 4: u32 key per attribute, ascending.|
|08103eec|098169b8|KEEP|-|lit_card_stats_table_3eec|Bit 5: field 6 (race) of both cards.|
|08103ef0|09e4f2ac|REF|zone_card_race_sort_keys|lit_zone_card_race_sort_keys_3ef0|Bit 5: u32 key per race, ascending.|
|08103f24|098169b8|KEEP|-|lit_card_stats_table_3f24|Bit 6: field 5 (level), descending.|
|08103f70|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_3f70|Bit 7: category with 7 as -2 and 8 as -1, ascending.|
|08103f74|098169b8|KEEP|-|lit_card_stats_table_3f74|Field 8 (subtype); field 9 breaks ties inside categories 7 and 8.|
|08103fcc|09e4f310|REF|spell_subtype_sort_offsets|lit_spell_subtype_sort_offsets_3fcc|Bit 7, category 7: u32 key per field 9, ascending.|
|08104004|09e4f32c|REF|trap_subtype_sort_offsets|lit_trap_subtype_sort_offsets_4004|Bit 7, category 8: u32 key per field 9, ascending.|
|08104034|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_4034|Bit 8: byte 1 bits 1:0 (copy limit), ascending.|
|08104064|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_4064|Bit 9: byte 1 bit 4, descending.|
|08104090|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_4090|Bit 10: byte 0 bits 7:4, descending.|
|081040d4|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_40d4|Bit 14: category of field 8 (subtype), ascending.|
|081040d8|098169b8|KEEP|-|lit_card_stats_table_40d8|Field 8 (subtype) of both cards.|
|0810411c|02000000|REF|EWRAM_BASE|lit_ewram_base_411c|gSettings base for the language index.|
|08104120|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_4120|gSettings bits 2:0 = language column of card_name_sort_keys.|
|08104124|09832604|REF|card_name_sort_keys|lit_card_name_sort_keys_4124|Bit 15: halfword at +(card * 6 + language) * 2, ascending.|
|081041b0|0202a4d0|REF|gCardListState|lit_gcardliststate_41b0|Filter fields (s, k) at +0x2a4 + (s * 7 + k) * 2.|
|081041b4|0202f3c0|REF|gCardListView|lit_gcardlistview_41b4|+0x7e: bit k enables filter field k.|
|081041b8|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_41b8|Bit 0: byte 0 bits 7:4 of card r1 must be >= field 0.|
|081041bc|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_41bc|Bit 1: category of field 8; 0xf0 accepts 0..1, 0xf1 accepts 7..8, else equal.|
|081041c0|098169b8|KEEP|-|lit_card_stats_table_41c0|Field 8 (subtype) of card r1.|
|081041c4|000002a6|EQ|CARD_LIST_FILTER_FIELD1_OFFSET|lit_card_list_filter_field1_offset_41c4|Filter field 1 (category) at +0x2a6 + s * 14.|
|0810420c|098169b8|KEEP|-|lit_card_stats_table_420c|Bit 2: field 5 (level); field 2 = 0: 1..4, 1: 5..6, 2: above 6.|
|08104308|098169b8|KEEP|-|lit_card_stats_table_4308|Fields 7, 6, 9 and 0 of card r1 for bits 3..6.|
|0810430c|000002aa|EQ|CARD_LIST_FILTER_FIELD3_OFFSET|lit_card_list_filter_field3_offset_430c|Bit 3: field 7 (attribute) must equal filter field 3.|
|08104310|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_4310|Bit 5: category must be 7 or 8.|
|08104314|000002ae|EQ|CARD_LIST_FILTER_FIELD5_OFFSET|lit_card_list_filter_field5_offset_4314|Bit 5: field 9 must equal filter field 5.|
|08104324|0202f3c0|REF|gCardListView|lit_gcardlistview_4324|+0x32 cursor palette pulse phase = 0.|
|0810440c|0202a4d0|REF|gCardListState|lit_gcardliststate_440c|+0x30 visible cursor bits; +0x34/+0x36 + n * 4 cursor n position.|
|08104410|0202f3c0|REF|gCardListView|lit_gcardlistview_4410|+0x1e bit 0 or +0x1f bit 7 skips drawing; +0x1e bit 1 selects priority 2.|
|08104414|09e6048c|REF|card_list_cursor_sprite_groups|lit_card_list_cursor_sprite_groups_4414|12-byte record of cursor n: offset, part count, part list.|
|08104498|0202a4d0|REF|gCardListState|lit_gcardliststate_4498|+0x30 bit n set: cursor n visible.|
|0810449c|0202f3c0|REF|gCardListView|lit_gcardlistview_449c|+0x32 pulse phase restarts at 0.|
|081044a0|09e6048c|REF|card_list_cursor_sprite_groups|lit_card_list_cursor_sprite_groups_44a0|Halfword 0 of record n selects the 0x200-byte tile block.|
|081044a4|06017380|EQ|CARD_LIST_CURSOR_OBJ_TILES_VRAM|lit_card_list_cursor_obj_tiles_vram_44a4|OBJ tile 0x39c: 4 rows of 4 tiles (tile_2d_row_copy).|
|081044a8|09e25f34|REF|card_list_cursor_sprite_tiles|lit_card_list_cursor_sprite_tiles_44a8|Block index * 0x200 bytes; two 4x4-tile blocks.|
|081044bc|0202a4d0|REF|gCardListState|lit_gcardliststate_44bc|+0x30 bit n cleared: cursor n hidden.|
|081044d0|0202a4d0|REF|gCardListState|lit_gcardliststate_44d0|Cursor n position: X at +0x34 + n * 4, Y at +0x36 + n * 4.|
|081044f0|0202f3c0|REF|gCardListView|lit_gcardlistview_44f0|+0x32 phase p; weight p for p <= 15.|
|081045b8|0202f3c0|REF|gCardListView|lit_gcardlistview_45b8|Weight 30 - p for p > 15; p advances and wraps after 29.|
|081045bc|09e315d4|REF|card_list_cursor_palette|lit_card_list_cursor_palette_45bc|16 colors; each 5-bit channel c blends toward (c + 93) / 4.|
|081045c0|05000340|EQ|CARD_LIST_OBJ_PALETTE10_RAM|lit_card_list_obj_palette10_ram_45c0|OBJ palette 10 receives the 0x20 blended bytes.|
|08104698|0202a4d0|REF|gCardListState|lit_gcardliststate_4698|+0x18 list kind, +0x1a preset item, +0x24 count term for kinds 5..6.|
|0810469c|0202f3c0|REF|gCardListView|lit_gcardlistview_469c|+0x1f, +0x20, +0x22, +0x24 cursor row, +0x26 top row, +0x28..+0x30.|
|081046a0|04000008|KEEP|-|lit_bg0cnt_46a0|BG0CNT..BG3CNT written in turn; DISPCNT at -8.|
|081046a4|00001c02|EQ|CARD_LIST_SCENE_INIT_BG0CNT|lit_card_list_scene_init_bg0cnt_46a4|BG0: priority 2, char block 0, screen block 28.|
|081046a8|00001d09|EQ|CARD_LIST_BG1CNT|lit_card_list_bg1cnt_46a8|BG1: priority 1, char block 2, screen block 29.|
|081046ac|00001e8f|EQ|CARD_LIST_SCENE_INIT_BG2CNT|lit_card_list_scene_init_bg2cnt_46ac|BG2: priority 3, char block 3, 256 colors, screen block 30.|
|081046b0|00001f0f|EQ|CARD_LIST_SCENE_INIT_BG3CNT|lit_card_list_scene_init_bg3cnt_46b0|BG3: priority 3, char block 3, screen block 31.|
|081046b4|04000010|KEEP|-|lit_bg0hofs_46b4|Clear BG0HOFS..BG3VOFS, then the WININ and WINOUT bytes at +0x38.|
|081046b8|03000040|REF|gPrng|lit_gprng_46b8|gPrng+0x174 = CARD_LIST_GPRNG_174_INIT.|
|081046bc|00005001|EQ|CARD_LIST_GPRNG_174_INIT|lit_card_list_gprng_174_init_46bc|Halfword stored at gPrng+0x174 before the VRAM clears.|
|081046c0|06004000|EQ|BG_CHAR_VRAM_CB2|lit_bg_char_vram_cb2_46c0|zero_fill_by_halfword length 0x40 at VRAM 0x06004000.|
|081046c4|06008000|REF|bg_character_block2_base，pin `bg_character_block2_base`|lit_bg_character_block2_base_46c4|zero_fill_by_halfword length 0x40 at VRAM 0x06008000.|
|081046c8|0600c000|REF|vram_bg_charblock3_base，pin `vram_bg_charblock3_base`|lit_vram_bg_charblock3_base_46c8|zero_fill_by_halfword length 0x40 at VRAM 0x0600c000.|
|081046cc|06010000|EQ|OBJ_TILE_VRAM_BASE|lit_obj_tile_vram_base_46cc|zero_fill_by_halfword length 0x40 at OBJ tile VRAM.|
|081046d0|02000000|REF|EWRAM_BASE|lit_ewram_base_46d0|gSettings base for the language test.|
|081046d4|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_46d4|gSettings bits 2:0 nonzero -> gCardListView+0x22 = 1.|
|08104760|09e60558|REF|card_list_menu_item_lists|lit_card_list_menu_item_lists_4760|Record gCardListView+0x22: u32 count, pointer to item IDs.|

## carve 计划 (R7)

`carve.py`（幂等，第二次运行输出 `carve changes: 0`）：

1. `.incbin "roms/2343.gba", 0x1E25F34, 0x680` → 注释 + `card_list_cursor_sprite_tiles:` + `.incbin 0x1E25F34, 0x400` + `.incbin 0x1E26334, 0x280`。
2. `.incbin "roms/2343.gba", 0x1E60154, 0x1038` → 12 份部件表（每部件 `.byte 列, 行` + `.hword dX, dY, 形状位`，共 0x338 B）、`card_list_cursor_sprite_groups`（14 x `.hword 块, dX, dY, 部件数` + `.word card_list_cursor_parts_<n>`）、两份菜单条目 ID 半字数组 + 对齐半字、`card_list_menu_item_lists`（`.word 9, card_list_menu_items_lang0` / `.word 8, card_list_menu_items_other_lang`），余下 `.incbin 0x1E60568, 0xC24`；脚本断言各段起止与总长 0x1038。
3. carve 定义的 17 个标签与 `target_labels` 一致（第 18 个 `card_list_cursor_palette` 在 pal_gap.bin 内，走 rom_data.inc）。

临时副本验证：`carvetest/rom.s` 汇编链接产物 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（`carve-test-sha1.txt`），nm 显示 17 个标签地址与计划一致；diff 见 `carve-test.diff`。

## 新增 constants / 全局

`constants/card_list.inc` 追加 8 个（现有 inc 中无同值同义名；0x1c02/0x1f0f 已有 NAME_INPUT_BG0CNT_INIT、BANLIST_PASS_BG3CNT_VAL，属其它场景，不复用）：

|名称|值|说明|
|---|---|---|
|CARD_LIST_FILTER_FIELD1_OFFSET|0x2a6|区段 s 过滤字段 1（分类），+s*14|
|CARD_LIST_FILTER_FIELD3_OFFSET|0x2aa|过滤字段 3（属性，字段 7）|
|CARD_LIST_FILTER_FIELD5_OFFSET|0x2ae|过滤字段 5（细分，字段 9）|
|CARD_LIST_CURSOR_OBJ_TILES_VRAM|0x06017380|OBJ tile 0x39c 光标 4x4 tile 块|
|CARD_LIST_OBJ_PALETTE10_RAM|0x05000340|OBJ 调色板 10（光标）|
|CARD_LIST_SCENE_INIT_BG0CNT|0x1c02|优先级 2、字符块 0、屏幕块 28|
|CARD_LIST_SCENE_INIT_BG2CNT|0x1e8f|优先级 3、字符块 3、256 色、屏幕块 30|
|CARD_LIST_SCENE_INIT_BG3CNT|0x1f0f|优先级 3、字符块 3、屏幕块 31|

无新 RAM 全局。新 ROM 标签 18 个（carve 17 个 + `card_list_cursor_palette`）。

## Rule 1：段前 F22 订正（2 个段外改名 + 2 个短语对）

- 段外改名：`08101454` load_card_frame_tiles_for_page → show_card_list_cursor_for_page，`081014e4` clear_all_card_list_slot_flags → hide_all_card_list_cursor_sprites（见改名表；两入口不在本段 `native-before.json`，plan.py 改按源码 `^<旧名>:` + `push {r4,lr}` + 地址断言现名）。`comment_tokens` 由 RENAMES 自动带上两对名称记号，`08101454` 自身 plate 中的 `clear_all_card_list_slot_flags` 及其它注释中的旧名随之替换。
- 短语对（在名称记号之前执行，原文在源码 L7335 各出现 1 次）：
  - "then pick a frame index from page gCardListState+6 and pass it to load_card_frame_tile_row_by_index." → "then pick a cursor sprite index from page gCardListState+6 and pass it to show_card_list_cursor_sprite."
  - "Other pages load nothing." → "Other pages show no cursor."
- 其余段前 plate（`081026f4`、`08102c6c`、`081031a4`、`0810322c`、`081035f4`）为纯名称记号替换，语义成立。只读检查的 pending 列表见 `check.log`。

## §5.1 登记

无。

## 后续提示

- `0x09e26334..0x09e265b4`（0x280 B）由 F23 `0x081094c8` 引用，留给该段。
- `card_list_menu_item_lists` 的“菜单”语义置信度 med，Seg-8 处理 `dispatch_card_list_scene_state` 时复核。

## 求助

无。
