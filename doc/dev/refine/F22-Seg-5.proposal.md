# Refine Proposal: F22-Seg-5 [08101e2c..08102c6c)

## 一、段测绘

路线图 [22_cardlist_scene.md](22_cardlist_scene.md) §五第 5 段，3,648 B（`asm/22_cardlist_scene.s` L8654..10619）。段内 16 个原生函数，99 个 word，全部为池槽（无跳表）；自动名 `DAT_`×97、`PTR_<sym>_`×2。段内无 `ROM_INCBIN`/`.byte`（仅 `.zero 0x2` 对齐）。

|入口|原名|Ghidra 入边|
|---|---|---|
|08101e2c|render_card_list_scrollbar_oam|080ff01c|
|08102034|init_card_stats_display_fields|08108bde|
|081020e0|refresh_card_list_slot_display|08108c5e|
|08102124|rebuild_all_deck_slot_data|0810ae44|
|081021ac|refresh_card_slot_display_buf|0810aed6|
|081021dc|load_card_list_entry_to_slot|08108f9a|
|0810230c|reinit_deck_slots_from_card_stats|08108ffc|
|0810236c|populate_deck_slots_from_banlist|08108692|
|08102490|return_one_card_list_slot_stub|0810870a|
|08102494|search_card_list_subtable_by_key|08100742, 0810075a, 08100764, 0810077e|
|08102538|count_valid_cards_by_slot_type|080ffcee, 080ffcfe, 080ffd0e, 08102686, 08102696, 081026a6, 0810310c, 08103128, 0810314a|
|08102620|find_best_slot_for_card|080fe94c, 08103164|
|081026f4|check_card_entry_by_mode|08105b4c, 080fe9b2|
|08102828|find_card_slot_by_id_and_mode|080ffb7c, 080ffba0|
|08102914|read_card_list_type_hi_nibble|08100708, 080ffea2, 080ff6bc|
|08102924|insert_card_into_deck_slot|08102420, 08102c80, 08103370, 08103390, 081033b0, 0810313e, 08103160|

段外读取的目标：RAM `gCardListState`/`gCardListView`/`gCardListDisplayBuf`(0x02001138)/`gCampaignSpriteCtxBase`(0x02001250)/`player_card_inventory_base`/`EWRAM_BASE`/`gPrng`/0x02006c34/0x03000288；ROM `card_catalog_last_id_u16`（0x095b7cca，`constants/card_info.inc:2381` 已有 `.equ`）、`card_stats_table`（`data/card-stats.s:23` 已结构化）、代码 0x08103c90（比较回调，见 §三）。

## 二、数据块分类（Rule 2/3）

段内无原始块，`ref_scan.py scan --range` 不适用；无需 carve（段读取的两处 ROM 数据均已有定义，见上）。全 ROM 4 字节对齐小端 word 扫描（本段关键值）：

|值|命中|结论|
|---|---|---|
|0x08103c91|08102528, 08102a18, 08102ae8（均在本段）|0x08103c90 处 8 条 Thumb 指令的回调指针；0x08103c90 本身 0 命中|
|0x02006c34|0810211c（仅本段）|新 RAM 标签 `gCardListField0Save`|
|0x03000288|08027db4, 080292a4(指令字节偶合，位于 `LAB_080292a4` 代码), 081021a0, 081021d8|IWRAM 0x118 B 卡组记录|
|0x02001250|080276c0, 080faea4, 0810225c, 08102778, 08103018, 08103094, 08104974|已有 `gCampaignSpriteCtxBase`|
|0x020053f0|0（以 EWRAM_BASE+0x53f0 形式出现）|新常量 `DECK_RECIPE_VALID_BITS_OFFSET`|

§5.1 无新增。

## 三、关键结构与证据（置信度 high，除另注）

- 卡组记录 0x118 B：`populate_deck_slots_from_card_list`（`asm/22_cardlist_scene.s` 08103350..081033c2）读 +0x18/+0x19/+0x1a 三个计数与 +0x1c/+0xbc/+0xda 三张半字卡表（容量 80/15/30，0x1c+0xa0=0xbc、0xbc+0x1e=0xda、0xda+0x3c=0x116）；`build_card_list_slot_display_entries`（081033c4..）清 0x118 B、拷 0x17 B 名称与 +0x17 字节、按区段 1..3 展开条目副本数。`load_card_name_from_fs_by_index`（08103524..）同格式写 +0x17 为语言。gCardListState+0x6c 与 +0x184 都是此记录。
- 区段卡表：`reset_all_deck_slots`（0810329c..）以卡号 1..0x897 扫 `player_card_inventory_base`，byte0 低半字节非 0 者写入 +0x2dc（0xb7<<2）条目，byte1 高半字节为张数；条目数写 +0x1a0c、张数和写 +0x1a14。区段 1..3 卡表基址为 0x140c/0x160c/0x180c（本段 `search_card_list_subtable_by_key` 081024ce..081024ee 等四处 switch），条目数 +0x1a0c+2s（081024f0..081024f8）。现有 0x140c=`DIMENSIONHOLE_CID`、0x180c=`YELLOW_GADGET_CID` 为卡 ID，语义不符，新建 `CARD_LIST_SECTIONn_CARDS_OFFSET`、`CARD_LIST_ENTRY_COUNT_TABLE_OFFSET`。
- 条目掩码：0xfff 取卡号、0xfffff000 清卡号保留张数（0810239a..081023de、08102aba..08102ad6、08102bba..08102bd4）。现有 0xfff 四个 equate（`CATAPULT_TURTLE_CID` 等）与 0xfffff000 三个 equate 语义均不符，新建 `CARD_LIST_ENTRY_CARD_MASK`/`CARD_LIST_ENTRY_CARD_CLEAR_MASK`。
- 0x08103c90：`ldr r0,[r0]; lsl/lsr #20; ldr r1,[r1]; lsl/lsr #20; sub r0,r0,r1; bx lr`（`asm/22_cardlist_scene.s:12904..12911`），作为 `bsearch_index_by_callback`（`asm/21_font_title_scene.s` 080f5d1c，第 5 参数 = 比较器）的回调比较条目 bits 11:0。Ghidra 无函数无符号，新建代码标签 `compare_card_list_entry_ids`，三个指针槽钉 `compare_card_list_entry_ids+1`（与 `.word dispatch_new_game_setup_frame+1` 同一写法，模块无 `.thumb_func`）。
- `gCallbackSearchLastIndex` = 0x030001b6 = gPrng+0x176（`constants/iwram.inc:64`）：查找失败时写最后中点（080f5d9e..080f5da6），`insert_card_into_deck_slot` 08102af4..08102afc 由此起线性定位插入点。
- 张数上限：`find_best_slot_for_card` 081026ae..081026c2 比较区段 1..3 同卡总数与 `player_card_inventory_base` byte1 bits 1:0；`populate_deck_slots_from_banlist` 081023ae..081023b6 只收 bits1:0<=2 的卡，并把 1 张移入区段 bits+1（08102412..08102420）。模式 3（`enter_forb_ltd_lists_page` 初始化，`asm/23_sound_cardlist_libc.s:1748` plate）因此是限制 0/1/2 三区段。
- `check_card_pair_allowed`（`asm/05_equip_eligibility_a.s` 0804ab4c）：相同 ID 或同名异 ID（融合、黑魔导、鹰身女郎、海等）返回 1；参数为 `card_stats_table` 行半字 0（卡 ID，0x16 B/行，08102596..081025c4）。
- 0x02001138：F21 `080faeb8` EOL “Current-deck destination”、`080fbc5c` 起始卡组构建写入此 0x118 B 行；Ghidra USER 标签为别名 `run_campaign_card_select_handler_10_proto_row`（`constants/ewram.inc:225`），故 REF 后钉 `gCardListDisplayBuf`（`ewram.inc:223`）。
- 0x02001250 + i*0x118：F21 `080faea4` EOL “First saved deck recipe ... index in 0..59”；位图 EWRAM_BASE+0x53f0 位 i 控制可否载入（08102200..08102214、0810271e..08102732），紧随其后为 `gRamBanlistTable` 0x020053f8（`ewram.inc:778`），8 B 位图容纳 60 位（med）。
- 0x03000288：F01 `switchD_08027caa__caseD_4`（08027d94..08027dae）把它拷进 SIO 负载 `queue_sio_send_payload`，长度 0x118，与卡组记录一致；本段模式 1（副卡组交换）由此载入/写回（`0810ae44`/`0810aed6` 调用者）。现有 equate 名 `IWRAM_OBJ_SCRATCH_BUF` 语义不符，本段按值复用并在 EOL 写明，改名留给跨模块处理（§七）。
- 0x02006c34 = gCardListDisplayBuf+0x5afc（08102068..0810206a）：每区段 1 字节，`refresh_card_list_slot_display` 写入字段 (s,0)（081020ee..081020fe），`init_card_stats_display_fields` 读回并把 1..5 以外的值换成 3（08102070..0810207a）。
- +0x1a1c：`rebuild_all_deck_slot_data` 把 +0x1a14 四项拷到 +0x1a1c（08102140..08102150）；+0x1a1e 即 Seg-1 `CARD_LIST_COUNT_SLOT5_OFFSET`（模式 1 卡组张数差的基准），新建 `CARD_LIST_INITIAL_COUNT_TABLE_OFFSET`。
- 滚动条 attr2：0x9f93=tile 0x393（Seg-4 `CARD_LIST_SCROLLBAR_COLUMN_VRAM` 复制目标）调色板 9 优先级 3；0x9be0/1/3/4/9=tile 0x3e0/1/3/4/9 调色板 9 优先级 2；0x3e1+h|0xffff9800 为 h=4..7 的短滑块 tile（08101f6e..08101f7a）。0x148=0x52*4（08101e50..08101e62）。

## 四、函数改名（C11）

|入口|原名|新名|依据|
|---|---|---|---|
|08102034|init_card_stats_display_fields|load_card_list_from_current_deck|把当前卡组记录 gCardListDisplayBuf 拷入 +0x6c 并重建区段，与 card_stats 显示无关|
|081020e0|refresh_card_list_slot_display|save_card_list_to_current_deck|构建记录并写回 gCardListDisplayBuf，非刷新显示|
|08102124|rebuild_all_deck_slot_data|load_card_list_from_iwram_deck_record|数据源为 IWRAM 0x03000288 卡组记录|
|081021ac|refresh_card_slot_display_buf|save_card_list_to_iwram_deck_record|r0 非 0 时把构建的记录写到 0x03000288|
|081021dc|load_card_list_entry_to_slot|load_deck_record_into_card_list|按种类 0/1/2 载入一份卡组记录到卡表，保留各区段字段|
|0810230c|reinit_deck_slots_from_card_stats|restore_card_list_from_deck_snapshot|从 +0x184 快照恢复区段，记录头换回 gCardListDisplayBuf|
|0810236c|populate_deck_slots_from_banlist|populate_card_list_from_banlist|“deck slot”误指；填的是卡表 4 个区段|
|08102538|count_valid_cards_by_slot_type|count_same_card_copies_in_section|统计区段内与卡 r1 同名的张数，无“合法性/slot type”|
|08102620|find_best_slot_for_card|find_card_over_copy_limit|返回首张超出张数上限的卡号，非最优槽|
|081026f4|check_card_entry_by_mode|find_deck_record_card_over_limit|校验卡组记录，返回 -1/违规卡/0|
|08102828|find_card_slot_by_id_and_mode|find_card_in_section_view_list|r0 为区段、r2 为网格开关，返回显示列表下标|
|08102924|insert_card_into_deck_slot|move_card_copies_between_sections|r1→r0 区段移动 r3 张，含源端删除|

保留：render_card_list_scrollbar_oam、return_one_card_list_slot_stub、search_card_list_subtable_by_key（二分查找区段卡表，返回张数，名与机制一致）、read_card_list_type_hi_nibble（读库存半字 byte0 高半字节，Seg-2/3 称 category nibble）。12 个新名在 asm/constants/include 中全词无重名（plan.py 断言）。

## 五、F22 前段 plate 影响（Rule 1）

`check` 列出 16 处注释 token 替换，其中 F22 前段仅 `080ffaf8`（Seg-2 网格切换）一处：句子 “call select_card_list_section_entries and find_card_slot_by_id_and_mode and place the cursor on that card” 替换为新名后语义仍成立（函数返回该卡在显示列表中的下标）。Seg-3 `redraw_card_list_entry_rows` plate 提到的 `search_card_list_subtable_by_key`/`read_card_list_type_hi_nibble` 未改名。前段无需整份重写 plate；本 plan 的 `plates` 只含段内 16 个入口。

## 六、新增常量 / 全局

- `constants/card_list.inc` +17：滚动条 8 个（TRACK/TOP/BOTTOM/THUMB_TOP/THUMB_BOTTOM/THUMB_TILE_BASE/THUMB_FILL、`CARD_LIST_OAM_PAL9_PRIO2`）、`CARD_LIST_FIELD0_SAVE_FROM_DECK_BUF`、`CARD_LIST_INITIAL_COUNT_TABLE_OFFSET`、`DECK_RECIPE_VALID_BITS_OFFSET`（现有同值 `GSETTINGS_FONT_TABLE_OFF` 描述 gSettings+0x53f0，与 EWRAM_BASE 基址不符）、`CARD_LIST_ENTRY_CARD_MASK`、`CARD_LIST_ENTRY_CARD_CLEAR_MASK`、`CARD_LIST_ENTRY_COUNT_TABLE_OFFSET`、`CARD_LIST_SECTION{1,2,3}_CARDS_OFFSET`。
- 复用 12：`OBJ_SHAPE_SIZE_VERTICAL_8X32`、`IWRAM_OBJ_SCRATCH_BUF`、`CARD_LIST_SECTION_COUNT_TABLE_OFFSET`、7 个显示列表偏移、`CARD_LIST_GRID_COUNT_TABLE_OFFSET`、`CARD_LIST_SECTION0_COUNT_OFFSET`（作列表视图计数表基址 +2s）。
- `constants/ewram.inc` +1：`gCardListField0Save` 0x02006c34；Ghidra 新 USER 标签 2 个：`gCardListField0Save`、代码标签 `compare_card_list_entry_ids`（0x08103c90）。
- pin 8：`gCardListDisplayBuf`×5（REF 别名标签渲染为 run_campaign_…，钉为 ewram.inc 正名），`compare_card_list_entry_ids+1`×3。无 VRAM/PALRAM 槽；EQ 槽一律不钉。

## 七、待上层处理（不在本段落地）

- 三个跨模块命名与本段语义不符：Ghidra 标签 `run_campaign_card_select_handler_10_proto_row`（0x02001138，当前卡组记录）、`gCampaignSpriteCtxBase`（0x02001250，存档卡组配方数组，0x118 B/项）、equate `IWRAM_OBJ_SCRATCH_BUF`（0x03000288，IWRAM 卡组记录/SIO 交换）。改名牵涉 F01/F21 已落地源码，留待专项。


## 八、plate（16 份，ASCII，段内全部函数）

- `08101e2c` render_card_list_scrollbar_oam: Draw the list scrollbar when the row count gCardListView+0x7a exceeds 4; return 1 either way. Thumb height h = max(4, 0x148 / rows), travel L = 0x52 - h, thumb Y = 0x37 + L * top row (gCardListState+0x10) / (rows - 4). Through dispatch_oam_write_by_mode at X 0xec: the track CARD_LIST_SCROLLBAR_TRACK_OAM_TILE as 11 tiles in pieces of 4, 4, 2 and 1 (8x32 OBJ_SHAPE_SIZE_VERTICAL_8X32, 8x32, 8x16, 8x8) at Y 0x37, 0x57, 0x77 and 0x81, CARD_LIST_SCROLLBAR_TOP_OAM_TILE at Y 0x2f, CARD_LIST_SCROLLBAR_BOTTOM_OAM_TILE at Y 0x89, CARD_LIST_SCROLLBAR_THUMB_TOP_OAM_TILE at thumb Y - 8 and CARD_LIST_SCROLLBAR_THUMB_BOTTOM_OAM_TILE at thumb Y + h. At X 0xed, h <= 7 draws tile CARD_LIST_SCROLLBAR_THUMB_TILE_BASE + h with CARD_LIST_OAM_PAL9_PRIO2 at the thumb Y; otherwise (h + 7) / 8 sprites CARD_LIST_SCROLLBAR_THUMB_FILL_OAM_TILE 8 pixels apart, the last at thumb Y + h - 8. Store thumb Y + h / 2 at gCardListView+0x1c.
- `08102034` load_card_list_from_current_deck: Copy the 0x118-byte current deck record gCardListDisplayBuf to gCardListState+0x6c. Set the section field (write_card_list_field_by_index) of section 0 to 0 and of sections 1..3 to 1. For sections s = 0..3 take byte s of gCardListField0Save (gCardListDisplayBuf+CARD_LIST_FIELD0_SAVE_FROM_DECK_BUF), use 3 unless it is 1..5, write it to field (s, 0) and -1 to fields (s, 1..6) with write_card_list_field_by_row_col. Then call reinit_deck_slots_and_data, which refills sections 0..3 from the record at +0x6c. Return 1.
- `081020e0` save_card_list_to_current_deck: Store field (s, 0) of sections 0..3 (read_card_list_field_by_row_col) as bytes in gCardListField0Save, call build_card_list_slot_display_entries to build the deck record at gCardListState+0x184 from the header at +0x6c and sections 1..3, and copy those 0x118 bytes to gCardListDisplayBuf. Return 1.
- `08102124` load_card_list_from_iwram_deck_record: Copy the 0x118-byte deck record at IWRAM_OBJ_SCRATCH_BUF to gCardListState+0x6c, then call reset_all_deck_slots and populate_deck_slots_from_card_list. Copy the four section copy totals at +CARD_LIST_SECTION_COUNT_TABLE_OFFSET to +CARD_LIST_INITIAL_COUNT_TABLE_OFFSET. For sections 1 and 2 write section field 1, field (s, 0) = 1 and fields (s, 1..6) = -1, then call init_deck_slot_data(s). Return 1.
- `081021ac` save_card_list_to_iwram_deck_record: When r0 is nonzero, call build_card_list_slot_display_entries and copy the 0x118-byte record at gCardListState+0x184 to IWRAM_OBJ_SCRATCH_BUF. Return 1.
- `081021dc` load_deck_record_into_card_list: Load deck record r1 of kind r0 into the card list. Kind 0 needs bit r1 of the u32 bitmap at EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET and kind 1 needs 0 <= r1 < get_card_data_format_id(); otherwise return 0. Call build_card_list_slot_display_entries (record of the current sections at gCardListState+0x184), then fill +0x6c with 0x118 bytes from gCampaignSpriteCtxBase + r1 * 0x118 (kind 0), with load_card_name_from_fs_by_index(r1) (kind 1) or from gCardListDisplayBuf (other kinds). Call reset_all_deck_slots and populate_deck_slots_from_card_list. For sections 1..3 save section field s and fields (s, 0..6), write 1, 1 and -1 to them, call init_deck_slot_data(s) and write the saved values back. Return 1.
- `0810230c` restore_card_list_from_deck_snapshot: Copy the 0x118-byte record at gCardListState+0x184 to +0x6c, call reset_all_deck_slots and populate_deck_slots_from_card_list, and call init_deck_slot_data for sections 1..3. Then copy gCardListDisplayBuf to +0x6c and put back the first 0x17 bytes (name) and byte 0x17 from +0x184. Return 1.
- `0810236c` populate_card_list_from_banlist: Clear sections 0..3 with zero_deck_slot_range_by_type(s, 0). For card numbers 1..card_catalog_last_id_u16 whose player_card_inventory_base halfword has byte 0 bits 7:4 nonzero and copy limit l = byte 1 bits 1:0 <= 2, append the card to section 0 with 2 copies. Store the entry count at +CARD_LIST_ENTRY_COUNT_TABLE_OFFSET and the copy total at +CARD_LIST_SECTION_COUNT_TABLE_OFFSET, then call move_card_copies_between_sections(l + 1, 0, card, 1) for each entry. For sections 0..3 write section field 8, field (s, 0) = 1 and fields (s, 1..6) = -1 and call init_deck_slot_data(s). Return 1.
- `08102490` return_one_card_list_slot_stub: Return 1.
- `08102494` search_card_list_subtable_by_key: Return the copies (entry bits 15:12) of card r1 & CARD_LIST_ENTRY_CARD_MASK in section r0 (0..3), or 0 when the section is empty or lacks the card. The search is bsearch_index_by_callback with compare_card_list_entry_ids over the +CARD_LIST_ENTRY_COUNT_TABLE_OFFSET[s] entries of the section card table (+0x2dc, CARD_LIST_SECTION1_CARDS_OFFSET, CARD_LIST_SECTION2_CARDS_OFFSET, CARD_LIST_SECTION3_CARDS_OFFSET).
- `08102538` count_same_card_copies_in_section: Count the copies in section r0 of cards that check_card_pair_allowed accepts as card r1, comparing the card ID (halfword 0 of the 0x16-byte card_stats_table row) of r1 with that of every entry. Each matching entry adds its copies (bits 15:12); when r2 is not NULL its card number is also appended once per copy as words at r2. Return the total.
- `08102620` find_card_over_copy_limit: For each entry of sections 1..3, add count_same_card_copies_in_section(1, card, NULL), (2, ...) and (3, ...). Return the first card number whose sum exceeds its copy limit (player_card_inventory_base byte 1 bits 1:0), or 0.
- `081026f4` find_deck_record_card_over_limit: Check deck record r1 of kind r0 against the copy limits. Return -1 when kind 0 lacks bit r1 of the bitmap at EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET or kind 1 has r1 outside 0..get_card_data_format_id() - 1. Load the record into gCardListState+0x184 from gCampaignSpriteCtxBase + r1 * 0x118 (kind 0), with load_card_name_from_fs_by_index (kind 1) or from gCardListDisplayBuf. For each card of its three lists (counts at bytes 0x18..0x1a, halfwords from 0x1c, 0xbc and 0xda) return the card when collect_valid_card_pairs_to_buf(record, card, NULL) exceeds its copy limit (player_card_inventory_base byte 1 bits 1:0). Return 0 when no card does.
- `08102828` find_card_in_section_view_list: Return the index of card r1 in the display list of section r0, or 0 when absent. For sections 1..3 a nonzero r2 selects the grid view list CARD_LIST_SECTIONn_GRID_ENTRIES_OFFSET with count +CARD_LIST_GRID_COUNT_TABLE_OFFSET[s]; otherwise the list is CARD_LIST_SECTION0_ENTRIES_OFFSET or CARD_LIST_SECTIONn_ENTRIES_OFFSET with count +CARD_LIST_SECTION0_COUNT_OFFSET[s]. Entry bits 11:0 are compared with r1 in a linear scan.
- `08102914` read_card_list_type_hi_nibble: Return bits 7:4 of byte 0 of the player_card_inventory_base halfword of card r0, the category nibble written by write_deck_entry_type_nibble.
- `08102924` move_card_copies_between_sections: Move r3 copies of card r2 & CARD_LIST_ENTRY_CARD_MASK from section r1 to section r0 (0..3); the section card tables stay sorted by card number. Source: find the entry with bsearch_index_by_callback; when its copies (bits 15:12) are at most r3, remove it (shift later entries down, decrement +CARD_LIST_ENTRY_COUNT_TABLE_OFFSET[src]) and subtract its copies from +CARD_LIST_SECTION_COUNT_TABLE_OFFSET[src]; otherwise subtract r3 from its copies and from the total. A missing card removes nothing. Destination: an existing entry gains r3 copies capped at 9 and the total grows by the added amount; a new card becomes the first entry of an empty section or is inserted next to the gCallbackSearchLastIndex position (gPrng+0x176) left by the failed search, shifting later entries up, and the entry count grows by 1 and the total by r3. Return 1.

## 九、槽表（99；EQ 62 / KEEP 4 / REF 33）

|槽|值|类|名|槽标签|EOL|
|---|---|---|---|---|---|
|08101e90|0202a4d0|REF|gCardListState|lit_gcardliststate_1e90|Top row +0x10 sets the thumb position.|
|08101e94|0202f3c0|REF|gCardListView|lit_gcardlistview_1e94|Row count +0x7a: nothing is drawn unless it exceeds 4.|
|08101f94|00008040|EQ|OBJ_SHAPE_SIZE_VERTICAL_8X32|lit_obj_shape_size_vertical_8x32_1f94|Track piece of 4 tiles: one 8x32 sprite.|
|08101f98|00009f93|EQ|CARD_LIST_SCROLLBAR_TRACK_OAM_TILE|lit_card_list_scrollbar_track_oam_tile_1f98|Tile 0x393 palette 9 priority 3: track pieces of 4, 4, 2, 1 tiles at X 0xec, Y 0x37/0x57/0x77/0x81.|
|08101f9c|00009be0|EQ|CARD_LIST_SCROLLBAR_TOP_OAM_TILE|lit_card_list_scrollbar_top_oam_tile_1f9c|Tile 0x3e0 palette 9 priority 2 at X 0xec, Y 0x2f.|
|08101fa0|00009be1|EQ|CARD_LIST_SCROLLBAR_BOTTOM_OAM_TILE|lit_card_list_scrollbar_bottom_oam_tile_1fa0|Tile 0x3e1 palette 9 priority 2 at X 0xec, Y 0x89.|
|08101fa4|00009be3|EQ|CARD_LIST_SCROLLBAR_THUMB_TOP_OAM_TILE|lit_card_list_scrollbar_thumb_top_oam_tile_1fa4|Tile 0x3e3 at X 0xec, thumb Y - 8.|
|08101fa8|00009be4|EQ|CARD_LIST_SCROLLBAR_THUMB_BOTTOM_OAM_TILE|lit_card_list_scrollbar_thumb_bottom_oam_tile_1fa8|Tile 0x3e4 at X 0xec, thumb Y + height.|
|08101fac|000003e1|EQ|CARD_LIST_SCROLLBAR_THUMB_TILE_BASE|lit_card_list_scrollbar_thumb_tile_base_1fac|Thumb height h 4..7: one 8x8 sprite tile 0x3e1 + h at X 0xed.|
|08101fb0|ffff9800|EQ|CARD_LIST_OAM_PAL9_PRIO2|lit_card_list_oam_pal9_prio2_1fb0|attr2 palette 9, priority 2 (0x9800) ORed into the short thumb tile.|
|08101fb4|0202f3c0|REF|gCardListView|lit_gcardlistview_1fb4|Short thumb: thumb Y + h / 2 stored at +0x1c.|
|0810202c|00009be9|EQ|CARD_LIST_SCROLLBAR_THUMB_FILL_OAM_TILE|lit_card_list_scrollbar_thumb_fill_oam_tile_202c|Thumb height above 7: (h + 7) / 8 tiles 0x3e9 at X 0xed, 8 pixels apart.|
|08102030|0202f3c0|REF|gCardListView|lit_gcardlistview_2030|First fill sprite: thumb Y + h / 2 stored at +0x1c.|
|081020d4|0202a4d0|REF|gCardListState|lit_gcardliststate_20d4|Deck record at +0x6c receives 0x118 bytes.|
|081020d8|02001138|REF|run_campaign_card_select_handler_10_proto_row，pin `gCardListDisplayBuf`|lit_gcardlistdisplaybuf_20d8|Current deck record (0x118 bytes) copied to gCardListState+0x6c.|
|081020dc|00005afc|EQ|CARD_LIST_FIELD0_SAVE_FROM_DECK_BUF|lit_card_list_field0_save_from_deck_buf_20dc|gCardListDisplayBuf+0x5afc = gCardListField0Save: byte s gives field (s, 0), 1..5 else 3.|
|08102118|0202a4d0|REF|gCardListState|lit_gcardliststate_2118|Record built at +0x184 (0xc2 * 2) is copied out.|
|0810211c|02006c34|REF|gCardListField0Save|lit_gcardlistfield0save_211c|Byte s receives field (s, 0) of sections 0..3.|
|08102120|02001138|REF|run_campaign_card_select_handler_10_proto_row，pin `gCardListDisplayBuf`|lit_gcardlistdisplaybuf_2120|Receives the 0x118-byte record built at gCardListState+0x184.|
|0810219c|0202a4d0|REF|gCardListState|lit_gcardliststate_219c|Record at +0x6c, copy totals at +0x1a14 and +0x1a1c.|
|081021a0|03000288|EQ|IWRAM_OBJ_SCRATCH_BUF|lit_iwram_obj_scratch_buf_21a0|IWRAM 0x118-byte deck record copied to gCardListState+0x6c; 08027d9e copies it into an SIO payload.|
|081021a4|00001a1c|EQ|CARD_LIST_INITIAL_COUNT_TABLE_OFFSET|lit_card_list_initial_count_table_offset_21a4|Receives the four section copy totals; entry 1 is CARD_LIST_COUNT_SLOT5_OFFSET.|
|081021a8|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_21a8|Section copy totals copied to +0x1a1c.|
|081021d4|0202a4d0|REF|gCardListState|lit_gcardliststate_21d4|Record at +0x184 built by build_card_list_slot_display_entries.|
|081021d8|03000288|EQ|IWRAM_OBJ_SCRATCH_BUF|lit_iwram_obj_scratch_buf_21d8|Receives the 0x118-byte record when r0 is nonzero.|
|0810221c|0202a4d0|REF|gCardListState|lit_gcardliststate_221c|Record destination +0x6c.|
|08102220|02000000|REF|EWRAM_BASE|lit_ewram_base_2220|Base of the kind 0 record bitmap.|
|08102224|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_2224|EWRAM_BASE+0x53f0: u32 words; bit i must be set to load kind 0 record i.|
|0810225c|02001250|REF|gCampaignSpriteCtxBase|lit_gcampaignspritectxbase_225c|Kind 0 record i at +i * 0x118.|
|08102308|02001138|REF|run_campaign_card_select_handler_10_proto_row，pin `gCardListDisplayBuf`|lit_gcardlistdisplaybuf_2308|Kind 2: the current deck record.|
|08102364|0202a4d0|REF|gCardListState|lit_gcardliststate_2364|Snapshot at +0x184 restored to +0x6c.|
|08102368|02001138|REF|run_campaign_card_select_handler_10_proto_row，pin `gCardListDisplayBuf`|lit_gcardlistdisplaybuf_2368|Copied to +0x6c after the rebuild; name and byte 0x17 then come from +0x184.|
|08102474|0202a4d0|REF|gCardListState|lit_gcardliststate_2474|Section 0 entries at +0x2dc, counts at +0x1a0c and +0x1a14.|
|08102478|095b7cca|REF|card_catalog_last_id_u16|lit_card_catalog_last_id_u16_2478|Halfword 0x820: card numbers 1..0x820 are scanned.|
|0810247c|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_247c|Keep entry bits 15:12 and replace bits 11:0 with the card number.|
|08102480|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_2480|Byte 0 bits 7:4 nonzero and byte 1 bits 1:0 (copy limit) <= 2 select a card.|
|08102484|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_2484|Card number into entry bits 11:0.|
|08102488|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_2488|Section 0 entry count.|
|0810248c|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_248c|Section 0 copy total (2 per card).|
|081024bc|0202a4d0|REF|gCardListState|lit_gcardliststate_24bc|Section card tables and entry counts.|
|081024c0|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_24c0|Search key = r1 bits 11:0.|
|081024dc|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_24dc|Section 1 card table.|
|081024e8|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_24e8|Section 2 card table.|
|08102520|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_2520|Section 3 card table.|
|08102524|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_2524|Entry count of section r0.|
|08102528|08103c91|KEEP|-，pin `compare_card_list_entry_ids+1`|lit_compare_card_list_entry_ids_ptr_2528|Comparator for bsearch_index_by_callback: entry bits 11:0.|
|08102558|0202a4d0|REF|gCardListState|lit_gcardliststate_2558|Section card tables and entry counts.|
|08102574|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_2574|Section 1 card table.|
|08102580|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_2580|Section 2 card table.|
|08102614|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_2614|Section 3 card table.|
|08102618|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_2618|Entry count of section r0.|
|0810261c|098169b8|KEEP|-|lit_card_stats_table_261c|Card ID (halfword 0 of the 0x16-byte row) of r1 and of each entry for check_card_pair_allowed.|
|08102644|0202a4d0|REF|gCardListState|lit_gcardliststate_2644|Section card tables and entry counts.|
|08102654|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_2654|Section 1 card table.|
|0810265c|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_265c|Section 2 card table.|
|081026c8|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_26c8|Section 3 card table.|
|081026cc|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_26cc|Entry count of the scanned section.|
|081026d0|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_26d0|Byte 1 bits 1:0: copy limit of the card.|
|0810273c|0202a4d0|REF|gCardListState|lit_gcardliststate_273c|Record loaded into +0x184.|
|08102740|02000000|REF|EWRAM_BASE|lit_ewram_base_2740|Base of the kind 0 record bitmap.|
|08102744|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_2744|EWRAM_BASE+0x53f0: bit i must be set for kind 0 record i, else return -1.|
|08102778|02001250|REF|gCampaignSpriteCtxBase|lit_gcampaignspritectxbase_2778|Kind 0 record i at +i * 0x118.|
|081027b0|02001138|REF|run_campaign_card_select_handler_10_proto_row，pin `gCardListDisplayBuf`|lit_gcardlistdisplaybuf_27b0|Kind 2: the current deck record.|
|08102824|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_2824|Byte 1 bits 1:0: copy limit compared with the copies in the record.|
|08102854|0202a4d0|REF|gCardListState|lit_gcardliststate_2854|Display lists and their counts.|
|08102858|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_2858|Card r1 bits 11:0 kept on the stack.|
|0810286c|00002b9c|EQ|CARD_LIST_SECTION0_ENTRIES_OFFSET|lit_card_list_section0_entries_offset_286c|Section 0 list (also used in grid view).|
|0810287c|000040cc|EQ|CARD_LIST_SECTION1_GRID_ENTRIES_OFFSET|lit_card_list_section1_grid_entries_offset_287c|Section 1, r2 nonzero.|
|08102884|00003ecc|EQ|CARD_LIST_SECTION1_ENTRIES_OFFSET|lit_card_list_section1_entries_offset_2884|Section 1, r2 zero.|
|08102894|000046cc|EQ|CARD_LIST_SECTION2_GRID_ENTRIES_OFFSET|lit_card_list_section2_grid_entries_offset_2894|Section 2, r2 nonzero.|
|0810289c|000044cc|EQ|CARD_LIST_SECTION2_ENTRIES_OFFSET|lit_card_list_section2_entries_offset_289c|Section 2, r2 zero.|
|081028ac|00004ccc|EQ|CARD_LIST_SECTION3_GRID_ENTRIES_OFFSET|lit_card_list_section3_grid_entries_offset_28ac|Section 3, r2 nonzero.|
|081028c4|00004acc|EQ|CARD_LIST_SECTION3_ENTRIES_OFFSET|lit_card_list_section3_entries_offset_28c4|Section 3, r2 zero.|
|081028c8|00004edc|EQ|CARD_LIST_GRID_COUNT_TABLE_OFFSET|lit_card_list_grid_count_table_offset_28c8|Grid view count +s * 2 for sections 1..3 with r2 nonzero.|
|08102904|00004ed4|EQ|CARD_LIST_SECTION0_COUNT_OFFSET|lit_card_list_section0_count_offset_2904|List view count table base, +s * 2.|
|08102920|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_2920|Byte 0 bits 7:4 of the card halfword are returned.|
|0810295c|0202a4d0|REF|gCardListState|lit_gcardliststate_295c|Section card tables, entry counts and copy totals.|
|08102960|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_2960|Search key = r2 bits 11:0.|
|08102980|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_2980|Source section 1 card table.|
|0810298c|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_298c|Source section 2 card table.|
|08102a10|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_2a10|Source section 3 card table.|
|08102a14|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_2a14|Source entry count: search length, then decremented on removal.|
|08102a18|08103c91|KEEP|-，pin `compare_card_list_entry_ids+1`|lit_compare_card_list_entry_ids_ptr_2a18|Comparator for the source search: entry bits 11:0.|
|08102a1c|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_2a1c|Source copy total minus the removed entry copies.|
|08102a50|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_2a50|Source copy total minus r3.|
|08102a74|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_2a74|Destination section 1 card table.|
|08102a80|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_2a80|Destination section 2 card table.|
|08102ae0|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_2ae0|Destination section 3 card table.|
|08102ae4|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_2ae4|Destination entry count.|
|08102ae8|08103c91|KEEP|-，pin `compare_card_list_entry_ids+1`|lit_compare_card_list_entry_ids_ptr_2ae8|Comparator for the destination search: entry bits 11:0.|
|08102aec|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_2aec|Empty destination: card bits 11:0 of the first entry.|
|08102af0|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_2af0|Empty destination: keep entry bits 15:12, then set the copies to r3.|
|08102b64|03000040|REF|gPrng|lit_gprng_2b64|gPrng+0x176 = gCallbackSearchLastIndex: last midpoint of the failed search.|
|08102bec|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_2bec|Inserted entry: card bits 11:0.|
|08102bf0|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_2bf0|Inserted entry: keep bits 15:12, then set the copies to r3.|
|08102bf4|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_2bf4|Destination entry count + 1 after an insertion.|
|08102bf8|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_2bf8|Destination copy total + r3 (new entry).|
|08102c30|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_2c30|Destination copy total + 9 - old copies when the copies cap at 9.|
|08102c68|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_2c68|Destination copy total + r3 (existing entry).|
