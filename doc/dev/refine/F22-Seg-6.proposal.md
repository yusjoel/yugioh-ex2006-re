# Refine Proposal: F22-Seg-6 [08102c6c..08103b3c)

## 一、段测绘

路线图 [22_cardlist_scene.md](22_cardlist_scene.md) §五第 6 段，3,792 B（`asm/22_cardlist_scene.s` L10611..12698）。段内 20 个原生函数，130 个 word：121 个池槽（`DAT_`×118、`PTR_gPrng_`×1、`PTR_card_stats_table_`×2）+ 1 张 9 项跳表（`switchD_08103a48__switchdataD_08103a60`，ANALYSIS 标签）。段内无 `ROM_INCBIN`/`.byte`（仅 `.zero 0x2` 对齐）：`ref_scan.py scan --range 0x08102c6c 0x08103b3c` 输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。

|入口|原名|Ghidra 入边|
|---|---|---|
|08102c6c|update_deck_slot_card_entry|080ffd72|
|08102fc4|load_card_slot_entry_mark_seen|0|
|08103020|load_card_slot_data_by_type|0|
|081030c4|reinit_all_deck_slots|0|
|081030e0|reinit_deck_slots_and_data|081020c6, 081030b2, 08104b16（未反汇编块内 BL）|
|08103100|fill_deck_slots_by_card_priority|0|
|08103188|write_deck_entry_type_nibble|080ffec0|
|081031a4|init_deck_slot_data|10（080fe5fe, 080fef22, 080ffec8, 08102188, 081022d4, 08102336, 0810245c, 081030ce, 081030ee, 08103172）|
|0810322c|write_card_list_field_by_index|9|
|08103244|read_card_list_field_by_index|9|
|0810325c|write_card_list_field_by_row_col|22|
|08103280|read_card_list_field_by_row_col|16|
|0810329c|reset_all_deck_slots|08102136, 0810227a, 08102326, 081030c6, 081030e2|
|08103350|populate_deck_slots_from_card_list|0810213a, 0810227e, 0810232a, 081030e6|
|081033c4|build_card_list_slot_display_entries|08102100, 081021ba, 08102238, 08102fd0|
|08103524|load_card_name_from_fs_by_index|08102268, 08102784, 081030a0|
|081035f4|filter_deck_slot_candidates|08102caa, 081031aa|
|0810372c|copy_deck_slot_card_data|081031b2|
|08103820|zero_deck_slot_range_by_type|0810237c, 081032b0|
|081038fc|build_deck_slot_count_table|08102fa4, 08103212|

入边 0 的四个函数（08102fc4/08103020/081030c4/08103100）：Ghidra 入边为 0，但 Thumb BL 扫描在 Seg-8 未反汇编块 `0x08104ad4..0x08104c00`（`dispatch_card_list_scene_state` 以 `gCardListView+0x38 - 6` 为下标的跳表分支）内找到直接调用：`08104ad6→08102fc4`、`08104b08→08103020`、`08104b0e→081030c4`、`08104b1e→08103100`（另 `08104b16→081030e0`），BL 目标经 ROM 解码复核。补充：全 ROM 4 字节对齐 word 指针扫描（raw 与 |1）中 08102fc4、08103020、08103100 为 0 命中，081030c4 仅 0x08838de0 处 raw 值（偶数，数据区）。四份 plate 末句写明调用点。

段外读取的目标：RAM `gCardListState`/`gCardListView`/`gCardListDisplayBuf`(0x02001138)/`gCampaignSpriteCtxBase`/`player_card_inventory_base`/`EWRAM_BASE`/`gPrng`/`gCardFsDataBlock`(0x0201e2b4)/0x0202f3a4（= gCardListState+0x4ed4）；ROM `card_stats_table`（已是指针）、`card_subtype_category_table` 0x09e4f1c4（`asm/rom.s:2549` 已结构化为 16 个 `.word`，全 ROM 19 处对齐命中，含本段 08103a58）；代码 `compare_deck_slot_entries_for_sort` 0x08103ca0（Thumb 指针 0x08103ca1，3 处）。**无段外 `.incbin` 数据需 carve，故不提供 carve.py**。

## 二、数据块分类（Rule 2/3）

段内无原始块；9 项跳表为 ANALYSIS 识别的 `switchD_08103a48`（`cmp r0,#8; bhi caseD_4; ldr r1,=table; ldr r0,[r0+r1]; mov pc,r0`，08103a3c..08103a48），表项按源码标签钉住：`caseD_0/1/2/3/4/4/4/7/8`（case 4..6 共用 08103a9a），表基址槽 08103a5c 钉 `switchD_08103a48__switchdataD_08103a60`。§5.1 无新增。

## 三、关键结构与证据（置信度 high，除另注）

gCardListState 区段数据布局（本段 12 个函数共同确认）：

|偏移|内容|证据|
|---|---|---|
|+0x6c / +0x184|卡组记录 0x118 B（头 / 构建结果）|081033ce..081033f8、08102fca..08102fe8|
|+0x29c|区段字段 s（半字×4）：排序键|0810322c..08103238；Seg-7 `apply_card_obj_attr_by_type` 08103c3e..08103c58 取它作 `1<<v` 写 gCardListView+0x7c|
|+0x2a4|过滤字段 (s,k)，每区段 7 个半字|0810325c..08103270；`filter_deck_slot_candidates` 0810368c..081036ae 对 >=0 的 k 置 gCardListView+0x7e 位 k；Seg-7 `check_card_valid_for_deck_slot` 08104138..08104166 读 +0x7e 与字段 (s,0)|
|+0x2dc|区段 0 卡表（0x1130 B，卡号 1..0x897）|0810329c 循环 081032cc..08103314（0xb7<<2、0x897）|
|+0x140c/+0x160c/+0x180c|区段 1..3 卡表（0x200 B）|Seg-5 已建|
|+0x1a0c / +0x1a14|条目数 / 张数和表|Seg-5 已建；`zero_deck_slot_range_by_type` 081038dc..081038ec 同时清 +0x1a0c[s] 与 +0x1a14[s]（`adds r2,#8`）|
|+0x1a24|9×4 分类计数（+s*18）|081039b4 起逆向清 9 半字；08103aa6、08103afa 累加|
|+0x1a6c/+0x3ccc/+0x42cc/+0x48cc|区段 0..3 过滤列表（新建 `CARD_LIST_SECTIONn_FILTERED_OFFSET`）|081035f4 写、0810372c 以 r1!=0 读、08103820 以 r1!=0 清|
|+0x2b9c/+0x3ecc/+0x44cc/+0x4acc|视图列表（已有 `..._ENTRIES_OFFSET`）|0810372c 写入后 081031a4 qsort|
|+0x40cc/+0x46cc/+0x4ccc|网格列表（每张一项）|081039ec..08103a1a|
|+0x4ecc|过滤条目数表（新建 `CARD_LIST_FILTERED_COUNT_TABLE_OFFSET`）|081036fc..08103702|
|+0x4ed4 / +0x4edc|视图条目数 / 网格张数表（已有）|08103800..08103810、08103b14..08103b1e|

- `reset_all_deck_slots`（0810329c）：清 4 区段卡表后，以 `player_card_inventory_base` 半字 byte0 bits3:0（拥有张数）非 0 的卡号组建区段 0，张数写条目 bits15:12（081032f8..08103306）。区段 0 = 玩家库存。
- `populate_deck_slots_from_card_list`（08103350）：记录三表每张调 `move_card_copies_between_sections(s,0,card,1)` 从区段 0 移入区段 1..3。
- `build_card_list_slot_display_entries`（081033c4）：清 +0x184，拷名 0x17 B 与 +0x83 字节，区段 1..3 每条目按张数展开为卡号半字，计数写 0x18..0x1a。0x1a0e/0x1a10/0x1a12 = +0x1a0c 表第 1..3 项（新建 3 个常量）。
- `load_card_name_from_fs_by_index`（08103524）：`lookup_card_entry_by_index` 取 `card_deck_fs_path_table` 项，ROM 首三项为 `deck/LV1_kuriboh.ydc`、`deck/LV1_sukego.ydc`、`deck/LV1_waito.ydc`（0x09e3e3f8 等），`strncpy(dst, path+5, len-9)` 去掉 `deck/` 与 `.ydc` 得名称；三组计数/ID 来自 `gCardFsDataBlock` 槽 0（`load_card_fs_entry_to_struct` 0801e7cc 写 +0 计数、+0xc 起 ID），经 `internal_card_id_to_card_id` 转换。它载入的是整份预设卡组记录，不只是卡名。
- `load_card_slot_entry_mark_seen`（08102fc4）：`copy_bytes_by_halfword(dst=r0, src=r1, n)`（参数顺序见 08103086..0810308c 的 +0x6c 目标）→ 把 +0x184 记录写到配方 i，再置 gCampaignSpriteCtxBase+0x41a0（=0x020053f0，Seg-5 的配方有效位图）位 i。是“保存为配方”，不是“标记已见”。
- `fill_deck_slots_by_card_priority`（08103100）：以 `find_card_over_copy_limit` 驱动，按区段 3、2、1 找同名卡，把 1 张移回区段 0，直到无超限或无可移；结束后重建 4 个视图。
- `update_deck_slot_card_entry`（08102c6c）：先调 `move_card_copies_between_sections`，再在源/目的区段的**视图列表**上做同样的删减/插入（`compare_deck_slot_entries_for_sort` 比较、`gCallbackSearchLastIndex` 起线性定位），最后调 `build_deck_slot_count_table`。`check_card_valid_for_deck_slot` 拒绝时跳过（08102cc8..08102ccc）。0x0202f3a4 = gCardListState+0x4ed4 视图条目数表（3 槽）。
- `build_deck_slot_count_table`（081038fc）：区段 1..3 展开网格列表并统计；分类槽 0..5 来自 `card_subtype_category_table[card_stats_table 字段 8]` 的 0,1,2,3,7,8（switch），槽 6/7/8 来自字段 5（等级，Seg-3 EOL `081007c0` “Fields 3 ATK, 4 DEF, 5 level”）1..4/5..6/>6；网格张数写 +0x4edc。
- `write_deck_entry_type_nibble`（08103188）：写库存半字 byte0 bits7:4，与 Seg-5 `read_card_list_type_hi_nibble` 及 Seg-2 `assign_selected_card_category` plate 的 “category nibble” 同一字段，非卡组条目。

## 四、函数改名（C11）

|入口|原名|新名|依据|
|---|---|---|---|
|08102c6c|update_deck_slot_card_entry|move_card_copies_and_update_view_lists|移动张数并同步两区段视图列表|
|08102fc4|load_card_slot_entry_mark_seen|save_card_list_to_deck_recipe|方向为写出配方 + 置有效位，非载入/已见|
|08103020|load_card_slot_data_by_type|load_deck_record_and_rebuild_sections|按种类载入记录到 +0x6c 后整体重建区段|
|081030c4|reinit_all_deck_slots|reset_sections_and_rebuild_view_lists|重置为库存 + 重建 4 个视图|
|081030e0|reinit_deck_slots_and_data|rebuild_sections_from_deck_record|库存重置 + 记录卡移入 + 视图重建|
|08103100|fill_deck_slots_by_card_priority|return_over_limit_copies_to_section0|把超限同名卡逐张移回区段 0|
|08103188|write_deck_entry_type_nibble|write_card_inventory_category_nibble|写库存半字 category nibble|
|081031a4|init_deck_slot_data|rebuild_section_view_list|过滤→拷贝→排序→统计 一个区段视图|
|0810329c|reset_all_deck_slots|reset_sections_to_owned_cards|区段 0 以拥有张数重建|
|08103350|populate_deck_slots_from_card_list|move_deck_record_cards_into_sections|按记录三表从区段 0 移卡|
|081033c4|build_card_list_slot_display_entries|build_deck_record_from_sections|产物为 0x118 B 卡组记录，非显示条目|
|08103524|load_card_name_from_fs_by_index|load_deck_record_from_fs_by_index|载入整份预设卡组记录|
|081035f4|filter_deck_slot_candidates|filter_section_cards_by_fields|按过滤字段筛区段卡表|
|0810372c|copy_deck_slot_card_data|copy_section_cards_to_view_list|目标为视图列表|
|08103820|zero_deck_slot_range_by_type|clear_section_card_list|清卡表或过滤列表及其计数|
|081038fc|build_deck_slot_count_table|build_section_grid_list_and_category_counts|生成网格列表与 9 项分类计数|

保留：四个字段存取函数（0810322c/08103244/0810325c/08103280，名与机制一致）。16 个新名在 asm/constants/include 全词无重名（plan.py 断言）。

## 五、F22 前段与段外 plate 影响（Rule 1）

`check` 报告 27 处注释替换（其中 13 处为本段 plate，会被新 plate 覆盖：08102c6c/2fc4/3020/30c4/30e0/3100/31a4/329c/3350/35f4/372c/3820/38fc；前段 11 处 plate + 1 处 EOL，Seg-7 2 处，合计 27）。前段（0x080fdd3c..0x08102c6c）受影响 plate 与 EOL：`080ffbec`、`080ffe38`、`08102034`、`081020e0`、`08102124`、`081021ac`、`081021dc`、`0810230c`、`0810236c`、`081026f4`、`08102914` 及 EOL `081021d4`。名称替换后语义成立，另有两处措辞随改名失准，以 phrase pair 修正（列于 comment_tokens 首两项，先于名称 token 执行）：

- `08102034`：“Then call reinit_deck_slots_and_data, which refills sections 0..3 from the record at +0x6c.” → “Then call rebuild_sections_from_deck_record, which resets the sections to the owned cards, moves the record cards at +0x6c into sections 1..3 and rebuilds the four view lists.”
- `080ffe38`（Seg-2 `assign_selected_card_category`）：“rebuild sections 0 to 3 with init_deck_slot_data” → “rebuild the view lists of sections 0 to 3 with rebuild_section_view_list”。

段外 Seg-7 plate `08103c3c`、`08104130` 只做名称替换（Seg-7 将重写）。`doc/dev/eval/*.plate.txt` 由 `sync_docs.py` 同步。

**fixer 需手动处理**：`constants/card_list.inc` 两条 `.equ` 注释含旧名 `build_deck_slot_count_table`（`CARD_LIST_GRID_COUNT_TABLE_OFFSET` 第 81 行、`CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET` 第 90 行），改为 `build_section_grid_list_and_category_counts`（`add_constants.py` 不改既有行）。

## 六、新增常量 / 全局

- `constants/card_list.inc` +12：`CARD_LIST_SECTION{0..3}_FILTERED_OFFSET`（0x1a6c/0x3ccc/0x42cc/0x48cc）、`CARD_LIST_FILTERED_COUNT_TABLE_OFFSET` 0x4ecc、`CARD_LIST_SECTION0_TABLE_BYTES` 0x1130（现有同值 `cid_1130`/`EQUIP_CHAIN_STEP_BASE_OFF` 语义不符）、`CARD_LIST_SECTION{1,2,3}_ENTRY_COUNT_OFFSET`（0x1a0e/0x1a10/0x1a12）、`CARD_LIST_OWNED_CARD_LAST_ID` 0x897、`DECK_RECIPE_VALID_BITS_FROM_RECIPES` 0x41a0、`CARD_LIST_CATEGORY_COUNT_ROW_LAST_OFFSET` 0x1a34。
- 复用 19 个 equate（见 plan.py `REUSED_EQUATES`，含 `GSETTINGS_OFFSET`、`DECK_RECIPE_VALID_BITS_OFFSET`、`CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET`、`CARD_LIST_GRID_COUNT_TABLE_OFFSET`）。EQ 槽一律不钉。
- 无新 RAM/ROM 标签。`gCardFsDataBlock` 在 `constants/ewram.inc:221` 已有、Ghidra 仅 `DAT_0201e2b4`：为避免 F01 `0801e84c` 已手工命名的槽在投影中出冲突，本段不建 Ghidra 标签，08103570 以 KEEP + pin `gCardFsDataBlock` 处理。
- pin 18：`gCardListDisplayBuf`×1、`gCardFsDataBlock`×1、`compare_deck_slot_entries_for_sort+1`×3、`gCardListState+CARD_LIST_SECTION0_COUNT_OFFSET`×3（0x0202f3a4）、表基址 1、跳表项 9。无 VRAM/PALRAM 槽。

## 七、待上层处理

- Seg-7 的 `apply_card_obj_attr_by_type` 实际按区段字段写排序键 gCardListView+0x7c（08103c3c..08103c7e），名与机制不符；`check_card_valid_for_deck_slot` 为按过滤字段判定，可在 Seg-7 统一为 section/filter 术语。均留 Seg-7。
- Seg-8 的 §5.2 块 `0x08104ad4..0x08104c00` 是 `dispatch_card_list_scene_state` 跳表 `08104a94` 的分支代码（含对本段 5 个函数的 BL：08104ad6/08104b08/08104b0e/08104b16/08104b1e），Seg-8 须按 R4 反汇编（入口 08104ad4/08104afa/08104b0e/08104b16/08104b1e/08104b26/08104b5c 等跳表目标），不可登记 §5.1。
- Seg-5 §七 所列 `gCampaignSpriteCtxBase` 等跨模块命名仍待专项。


## 八、plate（20 份，ASCII，段内全部函数）

- `08102c6c` move_card_copies_and_update_view_lists: Call move_card_copies_between_sections(r0 dst, r1 src, r2 card, r3 n), then update the sorted view lists of the two sections. For each section s in 0..3 that is dst or src: call filter_section_cards_by_fields(s) (which sets the gCardListView+0x7e filter mask) and skip s unless check_card_valid_for_deck_slot(s, card) accepts the card. The view list is CARD_LIST_SECTION0_ENTRIES_OFFSET or CARD_LIST_SECTIONn_ENTRIES_OFFSET with count gCardListState+CARD_LIST_SECTION0_COUNT_OFFSET[s]; apply_card_obj_attr_by_type(s) sets the sort keys and bsearch_index_by_callback with compare_deck_slot_entries_for_sort looks up the key card & CARD_LIST_ENTRY_CARD_MASK. Source: a found entry with at most n copies is removed (later entries shift down, count - 1), otherwise its copies drop by n. Destination: a found entry gains n copies capped at 9; an empty list gets entry 0 = card with n copies and count 1; otherwise the card is inserted next to the gCallbackSearchLastIndex position (gPrng+0x176) by a compare_deck_slot_entries_for_sort scan, shifting later entries up, and the count grows by 1. Each updated section then gets build_section_grid_list_and_category_counts(s). Return 1.
- `08102fc4` save_card_list_to_deck_recipe: Save the card list as deck recipe r0: build_deck_record_from_sections builds the 0x118-byte record at gCardListState+0x184, which is copied to gCampaignSpriteCtxBase + r0 * 0x118. Then set bit r0 of the u32 bitmap at gCampaignSpriteCtxBase+DECK_RECIPE_VALID_BITS_FROM_RECIPES (EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET). Return 1. Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 6 or 7 (BL at 0x08104ad6, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).
- `08103020` load_deck_record_and_rebuild_sections: Load deck record r1 of kind r0 into gCardListState+0x6c and rebuild the sections. Kind 0 needs bit r1 of the u32 bitmap at EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET and kind 1 needs 0 <= r1 < get_card_data_format_id(); otherwise return 0. The 0x118 bytes come from gCampaignSpriteCtxBase + r1 * 0x118 (kind 0), load_deck_record_from_fs_by_index(r1) (kind 1) or gCardListDisplayBuf (other kinds). Then call rebuild_sections_from_deck_record and return 1. Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 8 (BL at 0x08104b08, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).
- `081030c4` reset_sections_and_rebuild_view_lists: Call reset_sections_to_owned_cards, then rebuild_section_view_list for sections 0..3. Return 1. Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 9 (BL at 0x08104b0e, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).
- `081030e0` rebuild_sections_from_deck_record: Call reset_sections_to_owned_cards and move_deck_record_cards_into_sections (record at gCardListState+0x6c), then rebuild_section_view_list for sections 0..3. Return 1. Also called by the gCardListView+0x38 = 10 case (BL at 0x08104b16).
- `08103100` return_over_limit_copies_to_section0: While find_card_over_copy_limit returns a card c: for sections 3, 2 and 1 in that order, count_same_card_copies_in_section(s, c, buf) collects the matching card numbers into a 9-word stack buffer; at the first section with a nonzero count n, move 1 copy of card buf[n - 1] from section s to section 0 with move_card_copies_between_sections and check again. Stop when no section holds the card. Then call rebuild_section_view_list for sections 0..3 and return 1. Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 11 (BL at 0x08104b1e, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).
- `08103188` write_card_inventory_category_nibble: Set bits 7:4 of byte 0 of the player_card_inventory_base halfword of card r0 to r1 (the category nibble read by read_card_list_type_hi_nibble), keeping bits 3:0. Return 1.
- `081031a4` rebuild_section_view_list: Rebuild the view list of section r0: filter_section_cards_by_fields(s), copy_section_cards_to_view_list(s, 1) (filtered list into CARD_LIST_SECTION0_ENTRIES_OFFSET or CARD_LIST_SECTIONn_ENTRIES_OFFSET), apply_card_obj_attr_by_type(s) for the gCardListView+0x7c sort keys, qsort of the gCardListState+CARD_LIST_SECTION0_COUNT_OFFSET[s] halfword entries with compare_deck_slot_entries_for_sort, then build_section_grid_list_and_category_counts(s). Return 1.
- `0810322c` write_card_list_field_by_index: Store halfword r1 as section field r0 at gCardListState+0x29c + r0 * 2 (apply_card_obj_attr_by_type turns it into the gCardListView+0x7c sort keys). Return 1.
- `08103244` read_card_list_field_by_index: Return the signed halfword section field r0 at gCardListState+0x29c + r0 * 2.
- `0810325c` write_card_list_field_by_row_col: Store halfword r2 as filter field (r0, r1) at gCardListState+0x2a4 + (r0 * 7 + r1) * 2; 7 fields per section, a negative value disables the field (filter_section_cards_by_fields). Return 1.
- `08103280` read_card_list_field_by_row_col: Return the signed halfword filter field (r0, r1) at gCardListState+0x2a4 + (r0 * 7 + r1) * 2.
- `0810329c` reset_sections_to_owned_cards: Clear the card tables of sections 0..3 with clear_section_card_list(s, 0). For card numbers 1..CARD_LIST_OWNED_CARD_LAST_ID whose player_card_inventory_base halfword has byte 0 bits 3:0 (owned copies) nonzero, append an entry to the section 0 card table at gCardListState+0x2dc with that many copies (bits 15:12). Store the entry count at +CARD_LIST_ENTRY_COUNT_TABLE_OFFSET and the copy total at +CARD_LIST_SECTION_COUNT_TABLE_OFFSET. Return 1.
- `08103350` move_deck_record_cards_into_sections: For the deck record at gCardListState+0x6c, move one copy of each card of list 0x1c (count byte 0x18), list 0xbc (byte 0x19) and list 0xda (byte 0x1a) from section 0 to section 1, 2 and 3 with move_card_copies_between_sections(s, 0, card, 1). Return 1.
- `081033c4` build_deck_record_from_sections: Build the 0x118-byte deck record at gCardListState+0x184: clear it, copy the 0x17-byte name from +0x6c and byte 0x17 from +0x83, then for sections 1, 2 and 3 write the card number (bits 11:0) of every entry once per copy (bits 15:12) as halfwords to lists 0x1c, 0xbc and 0xda, using the entry counts CARD_LIST_SECTIONn_ENTRY_COUNT_OFFSET and the tables CARD_LIST_SECTIONn_CARDS_OFFSET. The numbers written go to bytes 0x18, 0x19 and 0x1a. Return 1.
- `08103524` load_deck_record_from_fs_by_index: Fill the 0x118-byte deck record r0 from preset deck file r1. lookup_card_entry_by_index(r1) gives the path (card_deck_fs_path_table, deck/<name>.ydc) and load_card_fs_entry_to_struct(0, path) loads it into slot 0 of gCardFsDataBlock. Clear the record, copy the name (path + 5, strlen - 9 bytes) with a terminator, and store gSettings (EWRAM_BASE+GSETTINGS_OFFSET) bits 2:0 at byte 0x17. The three u32 counts at +0, +4, +8 of the slot go to bytes 0x18..0x1a, and the IDs at +0xc, +0xac and +0xca pass through internal_card_id_to_card_id into lists 0x1c, 0xbc and 0xda. Return 1.
- `081035f4` filter_section_cards_by_fields: Build the filtered list of section r0. Clear gCardListView+0x7e and set bit k for each filter field (s, k), k 0..6, that is >= 0. Copy each entry of the section card table (+0x2dc or CARD_LIST_SECTIONn_CARDS_OFFSET, count +CARD_LIST_ENTRY_COUNT_TABLE_OFFSET[s]) that check_card_valid_for_deck_slot(s, card) accepts, with its copies, to CARD_LIST_SECTION0_FILTERED_OFFSET or CARD_LIST_SECTIONn_FILTERED_OFFSET, and store the number kept at +CARD_LIST_FILTERED_COUNT_TABLE_OFFSET[s]. Return 1.
- `0810372c` copy_section_cards_to_view_list: Copy a list of section r0 into its view list CARD_LIST_SECTION0_ENTRIES_OFFSET or CARD_LIST_SECTIONn_ENTRIES_OFFSET (CARD_LIST_SECTION0_TABLE_BYTES bytes for section 0, 0x200 otherwise): the filtered list and +CARD_LIST_FILTERED_COUNT_TABLE_OFFSET[s] when r1 != 0, else the card table (+0x2dc or CARD_LIST_SECTIONn_CARDS_OFFSET) and +CARD_LIST_ENTRY_COUNT_TABLE_OFFSET[s]. The count goes to +CARD_LIST_SECTION0_COUNT_OFFSET[s]. Return 1.
- `08103820` clear_section_card_list: Clear a list of section r0 with zero_fill_by_halfword (CARD_LIST_SECTION0_TABLE_BYTES bytes for section 0, 0x200 otherwise). r1 != 0: the filtered list (CARD_LIST_SECTION0_FILTERED_OFFSET or CARD_LIST_SECTIONn_FILTERED_OFFSET) and +CARD_LIST_FILTERED_COUNT_TABLE_OFFSET[s] = 0. r1 == 0: the card table (+0x2dc or CARD_LIST_SECTIONn_CARDS_OFFSET), +CARD_LIST_ENTRY_COUNT_TABLE_OFFSET[s] = 0 and +CARD_LIST_SECTION_COUNT_TABLE_OFFSET[s] = 0. Return 1.
- `081038fc` build_section_grid_list_and_category_counts: Scan the +CARD_LIST_SECTION0_COUNT_OFFSET[s] entries of the view list of section r0. Clear the 9 category counts at +CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET + s * 18. Section 0 only sums the copies; sections 1..3 also write one entry with 1 copy per copy into the grid list CARD_LIST_SECTIONn_GRID_ENTRIES_OFFSET. card_subtype_category_table [card_stats_table field 8] values 0, 1, 2, 3, 7 and 8 add the copies to slots 0..5 (other values none); field 5 (level) 1..4, 5..6 and above 6 adds them to slots 6, 7 and 8. Store the copy total at +CARD_LIST_GRID_COUNT_TABLE_OFFSET[s]. Return 1.

## 九、槽表（121；EQ 79 / KEEP 10 / REF 32）

|槽|值|类|名|槽标签|EOL|
|---|---|---|---|---|---|
|08102ce4|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_2ce4|Search key: card r2 bits 11:0 with 0 copies.|
|08102cfc|0202a4d0|REF|gCardListState|lit_gcardliststate_2cfc|Source section 0 view list.|
|08102d00|00002b9c|EQ|CARD_LIST_SECTION0_ENTRIES_OFFSET|lit_card_list_section0_entries_offset_2d00|Source section 0 view list.|
|08102d0c|0202a4d0|REF|gCardListState|lit_gcardliststate_2d0c|Source section 1 view list.|
|08102d10|00003ecc|EQ|CARD_LIST_SECTION1_ENTRIES_OFFSET|lit_card_list_section1_entries_offset_2d10|Source section 1 view list.|
|08102d1c|0202a4d0|REF|gCardListState|lit_gcardliststate_2d1c|Source section 2 view list.|
|08102d20|000044cc|EQ|CARD_LIST_SECTION2_ENTRIES_OFFSET|lit_card_list_section2_entries_offset_2d20|Source section 2 view list.|
|08102d98|0202a4d0|REF|gCardListState|lit_gcardliststate_2d98|Source section 3 view list.|
|08102d9c|00004acc|EQ|CARD_LIST_SECTION3_ENTRIES_OFFSET|lit_card_list_section3_entries_offset_2d9c|Source section 3 view list.|
|08102da0|0202f3a4|KEEP|-，pin `gCardListState+CARD_LIST_SECTION0_COUNT_OFFSET`|lit_card_list_view_count_table_ptr_2da0|Source view count +src*2: search length, minus 1 when the entry is removed.|
|08102da4|08103ca1|KEEP|-，pin `compare_deck_slot_entries_for_sort+1`|lit_compare_deck_slot_entries_for_sort_ptr_2da4|Comparator for the source view list search.|
|08102de8|0202a4d0|REF|gCardListState|lit_gcardliststate_2de8|Destination section 0 view list.|
|08102dec|00002b9c|EQ|CARD_LIST_SECTION0_ENTRIES_OFFSET|lit_card_list_section0_entries_offset_2dec|Destination section 0 view list.|
|08102df8|0202a4d0|REF|gCardListState|lit_gcardliststate_2df8|Destination section 1 view list.|
|08102dfc|00003ecc|EQ|CARD_LIST_SECTION1_ENTRIES_OFFSET|lit_card_list_section1_entries_offset_2dfc|Destination section 1 view list.|
|08102e08|0202a4d0|REF|gCardListState|lit_gcardliststate_2e08|Destination section 2 view list.|
|08102e0c|000044cc|EQ|CARD_LIST_SECTION2_ENTRIES_OFFSET|lit_card_list_section2_entries_offset_2e0c|Destination section 2 view list.|
|08102e74|0202a4d0|REF|gCardListState|lit_gcardliststate_2e74|Destination section 3 view list.|
|08102e78|00004acc|EQ|CARD_LIST_SECTION3_ENTRIES_OFFSET|lit_card_list_section3_entries_offset_2e78|Destination section 3 view list.|
|08102e7c|0202f3a4|KEEP|-，pin `gCardListState+CARD_LIST_SECTION0_COUNT_OFFSET`|lit_card_list_view_count_table_ptr_2e7c|Destination view count +dst*2.|
|08102e80|08103ca1|KEEP|-，pin `compare_deck_slot_entries_for_sort+1`|lit_compare_deck_slot_entries_for_sort_ptr_2e80|Comparator for the destination view list search and insertion scan.|
|08102e84|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_2e84|Empty view list: keep bits 15:12 of entry 0, set the card, then r3 copies; count = 1.|
|08102eb8|03000040|REF|gPrng|lit_gprng_2eb8|gPrng+0x176 = gCallbackSearchLastIndex: start of the insertion scan.|
|08102f5c|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_2f5c|Inserted entry: keep bits 15:12, set the card, then r3 copies.|
|08102f60|0202f3a4|KEEP|-，pin `gCardListState+CARD_LIST_SECTION0_COUNT_OFFSET`|lit_card_list_view_count_table_ptr_2f60|Destination view count + 1 after the insertion.|
|08103014|0202a4d0|REF|gCardListState|lit_gcardliststate_3014|Record built at +0x184 is the copy source.|
|08103018|02001250|REF|gCampaignSpriteCtxBase|lit_gcampaignspritectxbase_3018|Recipe r0 at +r0 * 0x118 receives the record.|
|0810301c|000041a0|EQ|DECK_RECIPE_VALID_BITS_FROM_RECIPES|lit_deck_recipe_valid_bits_from_recipes_301c|gCampaignSpriteCtxBase+0x41a0 = EWRAM_BASE+0x53f0: bit r0 is set.|
|08103058|0202a4d0|REF|gCardListState|lit_gcardliststate_3058|Record destination +0x6c.|
|0810305c|02000000|REF|EWRAM_BASE|lit_ewram_base_305c|Base of the recipe valid bitmap.|
|08103060|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_3060|Kind 0: bit r1 must be set, else return 0.|
|08103094|02001250|REF|gCampaignSpriteCtxBase|lit_gcampaignspritectxbase_3094|Kind 0 record r1 at +r1 * 0x118.|
|081030c0|02001138|REF|run_campaign_card_select_handler_10_proto_row，pin `gCardListDisplayBuf`|lit_gcardlistdisplaybuf_30c0|Kinds other than 0 and 1: the current deck record.|
|081031a0|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_31a0|Byte 0 of the halfword of card r0: bits 7:4 replaced by r1.|
|081031c4|0202a4d0|REF|gCardListState|lit_gcardliststate_31c4|View lists and view counts.|
|081031d8|00002b9c|EQ|CARD_LIST_SECTION0_ENTRIES_OFFSET|lit_card_list_section0_entries_offset_31d8|Section 0 view list sorted by qsort.|
|081031e0|00003ecc|EQ|CARD_LIST_SECTION1_ENTRIES_OFFSET|lit_card_list_section1_entries_offset_31e0|Section 1 view list sorted by qsort.|
|081031ec|000044cc|EQ|CARD_LIST_SECTION2_ENTRIES_OFFSET|lit_card_list_section2_entries_offset_31ec|Section 2 view list sorted by qsort.|
|08103220|00004acc|EQ|CARD_LIST_SECTION3_ENTRIES_OFFSET|lit_card_list_section3_entries_offset_3220|Section 3 view list sorted by qsort.|
|08103224|00004ed4|EQ|CARD_LIST_SECTION0_COUNT_OFFSET|lit_card_list_view_count_table_offset_3224|View count +s*2 = qsort element count.|
|08103228|08103ca1|KEEP|-，pin `compare_deck_slot_entries_for_sort+1`|lit_compare_deck_slot_entries_for_sort_ptr_3228|qsort comparator; sort keys in gCardListView+0x7c.|
|08103240|0202a4d0|REF|gCardListState|lit_gcardliststate_3240|Section field s at +0x29c + s * 2.|
|08103258|0202a4d0|REF|gCardListState|lit_gcardliststate_3258|Section field s at +0x29c + s * 2.|
|0810327c|0202a4d0|REF|gCardListState|lit_gcardliststate_327c|Filter field (s, k) at +0x2a4 + (s * 7 + k) * 2.|
|08103298|0202a4d0|REF|gCardListState|lit_gcardliststate_3298|Filter field (s, k) at +0x2a4 + (s * 7 + k) * 2.|
|08103334|0202a4d0|REF|gCardListState|lit_gcardliststate_3334|Section 0 card table +0x2dc and its counts.|
|08103338|02000006|REF|player_card_inventory_base|lit_player_card_inventory_base_3338|Byte 0 bits 3:0 = owned copies; nonzero adds the card to section 0.|
|0810333c|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_333c|Keep entry bits 15:12 and set the card number.|
|08103340|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_3340|Card number into entry bits 11:0.|
|08103344|00000897|EQ|CARD_LIST_OWNED_CARD_LAST_ID|lit_card_list_owned_card_last_id_3344|Card numbers 1..0x897 are scanned.|
|08103348|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_3348|Section 0 entry count.|
|0810334c|00001a14|EQ|CARD_LIST_SECTION_COUNT_TABLE_OFFSET|lit_card_list_section_count_table_offset_334c|Section 0 copy total.|
|0810335c|0202a4d0|REF|gCardListState|lit_gcardliststate_335c|Deck record at +0x6c: counts 0x18..0x1a, lists at 0x1c, 0xbc, 0xda.|
|08103508|0202a4d0|REF|gCardListState|lit_gcardliststate_3508|Record built at +0x184 from +0x6c and sections 1..3.|
|0810350c|00001a0e|EQ|CARD_LIST_SECTION1_ENTRY_COUNT_OFFSET|lit_card_list_section1_entry_count_offset_350c|Section 1 entries expanded into record list 0x1c.|
|08103510|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_3510|Section 1 card table.|
|08103514|00001a10|EQ|CARD_LIST_SECTION2_ENTRY_COUNT_OFFSET|lit_card_list_section2_entry_count_offset_3514|Section 2 entries expanded into record list 0xbc.|
|08103518|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_3518|Section 2 card table.|
|0810351c|00001a12|EQ|CARD_LIST_SECTION3_ENTRY_COUNT_OFFSET|lit_card_list_section3_entry_count_offset_351c|Section 3 entries expanded into record list 0xda.|
|08103520|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_3520|Section 3 card table.|
|08103570|0201e2b4|KEEP|-，pin `gCardFsDataBlock`|lit_gcardfsdatablock_3570|Slot 0 filled by load_card_fs_entry_to_struct: counts at +0/+4/+8, IDs at +0xc/+0xac/+0xca.|
|08103574|02000000|REF|EWRAM_BASE|lit_ewram_base_3574|gSettings base.|
|08103578|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_3578|gSettings bits 2:0 (language) into record byte 0x17.|
|08103618|0202a4d0|REF|gCardListState|lit_gcardliststate_3618|Card tables, filter fields and filtered lists.|
|0810361c|0202f3c0|REF|gCardListView|lit_gcardlistview_361c|+0x7e: bit k set when filter field (s, k) >= 0.|
|08103638|00001a6c|EQ|CARD_LIST_SECTION0_FILTERED_OFFSET|lit_card_list_section0_filtered_offset_3638|Section 0 filtered list (source table +0x2dc).|
|08103648|00003ccc|EQ|CARD_LIST_SECTION1_FILTERED_OFFSET|lit_card_list_section1_filtered_offset_3648|Section 1 filtered list.|
|0810364c|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_364c|Section 1 card table (source).|
|0810365c|000042cc|EQ|CARD_LIST_SECTION2_FILTERED_OFFSET|lit_card_list_section2_filtered_offset_365c|Section 2 filtered list.|
|08103660|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_3660|Section 2 card table (source).|
|08103718|000048cc|EQ|CARD_LIST_SECTION3_FILTERED_OFFSET|lit_card_list_section3_filtered_offset_3718|Section 3 filtered list.|
|0810371c|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_371c|Section 3 card table (source).|
|08103720|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_3720|Entry count of section r0: entries checked.|
|08103724|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_3724|Kept entry: keep bits 15:12, set the card, copy the copies.|
|08103728|00004ecc|EQ|CARD_LIST_FILTERED_COUNT_TABLE_OFFSET|lit_card_list_filtered_count_table_offset_3728|Filtered count +s*2.|
|08103744|0202a4d0|REF|gCardListState|lit_gcardliststate_3744|View lists, filtered lists and card tables.|
|08103760|00002b9c|EQ|CARD_LIST_SECTION0_ENTRIES_OFFSET|lit_card_list_section0_entries_offset_3760|Section 0 view list (destination).|
|08103764|00001a6c|EQ|CARD_LIST_SECTION0_FILTERED_OFFSET|lit_card_list_section0_filtered_offset_3764|Section 0 filtered list (source when r1 != 0).|
|08103778|00001130|EQ|CARD_LIST_SECTION0_TABLE_BYTES|lit_card_list_section0_table_bytes_3778|Section 0 list size 0x1130 bytes.|
|0810378c|00003ecc|EQ|CARD_LIST_SECTION1_ENTRIES_OFFSET|lit_card_list_section1_entries_offset_378c|Section 1 view list (destination).|
|08103790|00003ccc|EQ|CARD_LIST_SECTION1_FILTERED_OFFSET|lit_card_list_section1_filtered_offset_3790|Section 1 filtered list (source when r1 != 0).|
|08103798|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_3798|Section 1 card table (source when r1 == 0).|
|081037ac|000044cc|EQ|CARD_LIST_SECTION2_ENTRIES_OFFSET|lit_card_list_section2_entries_offset_37ac|Section 2 view list (destination).|
|081037b0|000042cc|EQ|CARD_LIST_SECTION2_FILTERED_OFFSET|lit_card_list_section2_filtered_offset_37b0|Section 2 filtered list (source when r1 != 0).|
|081037c4|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_37c4|Section 2 card table (source when r1 == 0).|
|081037d8|00004acc|EQ|CARD_LIST_SECTION3_ENTRIES_OFFSET|lit_card_list_section3_entries_offset_37d8|Section 3 view list (destination).|
|081037dc|000048cc|EQ|CARD_LIST_SECTION3_FILTERED_OFFSET|lit_card_list_section3_filtered_offset_37dc|Section 3 filtered list (source when r1 != 0).|
|081037fc|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_37fc|Section 3 card table (source when r1 == 0).|
|08103800|00004ed4|EQ|CARD_LIST_SECTION0_COUNT_OFFSET|lit_card_list_view_count_table_offset_3800|View count +s*2 (destination).|
|08103804|00004ecc|EQ|CARD_LIST_FILTERED_COUNT_TABLE_OFFSET|lit_card_list_filtered_count_table_offset_3804|Filtered count +s*2 (source when r1 != 0).|
|0810381c|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_381c|Entry count +s*2 (source when r1 == 0).|
|08103838|0202a4d0|REF|gCardListState|lit_gcardliststate_3838|Card tables, filtered lists and counts.|
|08103850|00001a6c|EQ|CARD_LIST_SECTION0_FILTERED_OFFSET|lit_card_list_section0_filtered_offset_3850|r1 != 0: section 0 filtered list cleared.|
|08103864|00001130|EQ|CARD_LIST_SECTION0_TABLE_BYTES|lit_card_list_section0_table_bytes_3864|Section 0 list size 0x1130 bytes.|
|08103874|00003ccc|EQ|CARD_LIST_SECTION1_FILTERED_OFFSET|lit_card_list_section1_filtered_offset_3874|r1 != 0: section 1 filtered list cleared.|
|0810387c|0000140c|EQ|CARD_LIST_SECTION1_CARDS_OFFSET|lit_card_list_section1_cards_offset_387c|r1 == 0: section 1 card table cleared.|
|0810388c|000042cc|EQ|CARD_LIST_SECTION2_FILTERED_OFFSET|lit_card_list_section2_filtered_offset_388c|r1 != 0: section 2 filtered list cleared.|
|081038a0|0000160c|EQ|CARD_LIST_SECTION2_CARDS_OFFSET|lit_card_list_section2_cards_offset_38a0|r1 == 0: section 2 card table cleared.|
|081038b0|000048cc|EQ|CARD_LIST_SECTION3_FILTERED_OFFSET|lit_card_list_section3_filtered_offset_38b0|r1 != 0: section 3 filtered list cleared.|
|081038d4|0000180c|EQ|CARD_LIST_SECTION3_CARDS_OFFSET|lit_card_list_section3_cards_offset_38d4|r1 == 0: section 3 card table cleared.|
|081038d8|00004ecc|EQ|CARD_LIST_FILTERED_COUNT_TABLE_OFFSET|lit_card_list_filtered_count_table_offset_38d8|r1 != 0: filtered count +s*2 = 0.|
|081038f8|00001a0c|EQ|CARD_LIST_ENTRY_COUNT_TABLE_OFFSET|lit_card_list_entry_count_table_offset_38f8|r1 == 0: entry count and (+8) copy total of section s = 0.|
|0810391c|0202a4d0|REF|gCardListState|lit_gcardliststate_391c|View lists, grid lists and count tables.|
|08103934|00002b9c|EQ|CARD_LIST_SECTION0_ENTRIES_OFFSET|lit_card_list_section0_entries_offset_3934|Section 0 view list (copies summed only).|
|08103948|000040cc|EQ|CARD_LIST_SECTION1_GRID_ENTRIES_OFFSET|lit_card_list_section1_grid_entries_offset_3948|Section 1 grid list: one entry per copy.|
|0810394c|00003ecc|EQ|CARD_LIST_SECTION1_ENTRIES_OFFSET|lit_card_list_section1_entries_offset_394c|Section 1 view list.|
|08103960|000046cc|EQ|CARD_LIST_SECTION2_GRID_ENTRIES_OFFSET|lit_card_list_section2_grid_entries_offset_3960|Section 2 grid list: one entry per copy.|
|08103964|000044cc|EQ|CARD_LIST_SECTION2_ENTRIES_OFFSET|lit_card_list_section2_entries_offset_3964|Section 2 view list.|
|081039a8|00004ccc|EQ|CARD_LIST_SECTION3_GRID_ENTRIES_OFFSET|lit_card_list_section3_grid_entries_offset_39a8|Section 3 grid list: one entry per copy.|
|081039ac|00004acc|EQ|CARD_LIST_SECTION3_ENTRIES_OFFSET|lit_card_list_section3_entries_offset_39ac|Section 3 view list.|
|081039b0|00004ed4|EQ|CARD_LIST_SECTION0_COUNT_OFFSET|lit_card_list_view_count_table_offset_39b0|View count +s*2 = entries scanned.|
|081039b4|00001a34|EQ|CARD_LIST_CATEGORY_COUNT_ROW_LAST_OFFSET|lit_card_list_category_count_row_last_offset_39b4|Last of the 9 category counts of row s (+s*18); cleared downwards.|
|08103a4c|00000fff|EQ|CARD_LIST_ENTRY_CARD_MASK|lit_card_list_entry_card_mask_3a4c|Grid entry card number bits 11:0.|
|08103a50|fffff000|EQ|CARD_LIST_ENTRY_CARD_CLEAR_MASK|lit_card_list_entry_card_clear_mask_3a50|Grid entry: keep bits 15:12, set the card, then 1 copy.|
|08103a54|098169b8|KEEP|-|lit_card_stats_table_3a54|Field 8 of the 0x16-byte row indexes card_subtype_category_table.|
|08103a58|09e4f1c4|REF|card_subtype_category_table|lit_card_subtype_category_table_3a58|Category 0..3, 7, 8 -> count slots 0..5; 4..6 and above 8 not counted.|
|08103a5c|08103a60|KEEP|-，pin `switchD_08103a48__switchdataD_08103a60`|lit_category_slot_switch_table_3a5c|Nine cases for category values 0..8.|
|08103ad8|00001a24|EQ|CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET|lit_card_list_category_count_table_offset_3ad8|Category slot count +(s * 9 + slot) * 2 += copies.|
|08103adc|098169b8|KEEP|-|lit_card_stats_table_3adc|Field 5 (level): 1..4 -> slot 6, 5..6 -> slot 7, above 6 -> slot 8.|
|08103b34|00001a24|EQ|CARD_LIST_CATEGORY_COUNT_TABLE_OFFSET|lit_card_list_category_count_table_offset_3b34|Level slot count +(s * 9 + slot) * 2 += copies.|
|08103b38|00004edc|EQ|CARD_LIST_GRID_COUNT_TABLE_OFFSET|lit_card_list_grid_count_table_offset_3b38|Grid count +s*2: copies in the view list.|
