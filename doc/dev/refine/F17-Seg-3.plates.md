# PLATE and EOL: F17-Seg-3

9段内PLATE完整写入+1外部PLATE精确substring，共10PLATE；149槽EOL见slots，另2 caller EOL。新文本ASCII且PLATE小于500。签名仅doc说明，native body/ABI保持。

## 080cdf6c find_next_unselected_attribute

- scope: SEGMENT
- doc signature: `u32 find_next_unselected_attribute(u32 current);`
- evidence: asm/17_duelfield_pack_frame.s:4294; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 相同eligible bitmap及selected list的正向扫描；旧main/secondary分表描述与原码不符。

Before:

```text
indeg=1, caller: FUN_080ce428 (card list OAM row by slot advance). Searches card main slot list (gFontState+0x0a06 halfword array) for next occupied slot. r0=current_slot_id [0..5] (saved to r8 as loop sentinel). Loop: increments slot_id modulo 6 via __modsi3; checks gFontState+0x0a10 flag word bit corresponding to slot; if set (occupied), scans gFontState+0x0a06 halfword list to confirm slot_id not already present. Returns r0=next occupied slot_id [0..5]. Pure read: no VRAM/OAM side-effects. Constants: SLOT_COUNT=6; FLAG_WORD_OFFSET=0x0a10; SLOT_LIST_OFFSET=0x0a06; SLOT_TABLE_OFFSET=0x0a0e.
```

After (ASCII):

```text
Scan forward from(current+1)%6 using the eligibility bitmap at gFontState+0xa10. Reject IDs in the selected u16 list at+0xa06; its count is bits11:4 at+0xa0e. Return an eligible unselected ID, or the original sentinel when encountered after checking the list. Requires an eligible ID; a zero bitmap never terminates. No writes.
```

## 080cdff4 find_previous_unselected_attribute

- scope: SEGMENT
- doc signature: `u32 find_previous_unselected_attribute(u32 current);`
- evidence: asm/17_duelfield_pack_frame.s:4368; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 反向路径仅改变candidate更新，两个helper并未交换表。

Before:

```text
indeg=1, caller: FUN_080ce428 (card list OAM row by slot advance). Symmetric to find_next_occupied_slot_in_main_list (0x080cdf6c) but operates on secondary slot table (gFontState+0x0a0e halfword table). r0=current_slot_id [0..5] (saved to r8 as sentinel). Loop: decrements slot_id via __modsi3(mod 6) in reverse; checks gFontState+0x0a10 flag word bit; on hit, scans gFontState+0x0a06 list to confirm non-duplicate. Returns r0=next occupied slot_id [0..5]. Pure read; no side-effects. Key difference from 0x080cdf6c: search table=+0x0a0e, compare list=+0x0a06 (roles swapped relative to main-list variant). Constants: SLOT_COUNT=6; FLAG_WORD_OFFSET=0x0a10; SEC_TABLE_OFFSET=0x0a0e; CMP_LIST_OFFSET=0x0a06.
```

After (ASCII):

```text
Scan backward with0 wrapping to5, then signed modulo6. Test the same eligibility bitmap at gFontState+0xa10 and selected list at+0xa06 as find_next_unselected_attribute. Return an eligible unselected ID or the eligible original sentinel. Count is bits11:4 at+0xa0e. Requires an eligible ID; no writes.
```

## 080ce078 init_attribute_choice_dialog

- scope: SEGMENT
- doc signature: `void init_attribute_choice_dialog(u32 packed_count_and_mask);`
- evidence: asm/17_duelfield_pack_frame.s:4441; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: packed参数低16为所需选择数，高16右移1为属性掩码；六图及六localized字符串精确对应。

Before:

```text
indeg=2, callers: FUN_080c7950 (card_stats/font_jp) and FUN_080c7ea0 (display master). Initializes all VRAM/palette resources for card info display area and renders JP label. r0 packed: lo16=x_tile_col, hi16=y_tile_row, each [0..31]. Steps: (1) zero_fill_by_halfword BG tile VRAM 0x06014000 (0x4000 halfwords); (2) reads gFontState+0x0a17 JP flag bit0 and +0x0a18 flag, if both 0: copies gFontState+0x0a10 word; (3) copy_bytes_by_halfword palette A (ROM 0x09850c5c -> OBJ pal 0x05000260, 0x20 hw); (4) copy_bytes_by_halfword palette B (ROM 0x0984e30c -> OBJ pal 0x05000280, 0x20 hw); (5) tile_2d_row_copy 6 rows from ROM 0x0984de8c to BG VRAM 0x06013000; (6) tile_2d_row_copy 1 row to BG VRAM 0x06013800; (7) setup_line_buf_with_font_and_align(font=0x17, w=0x10, mode=1, align=2), game_str_id_to_row + game_str_pointer_table, text_render_wrapper, write_line_buf_to_bg_tile_vram JP label; (8) strb 0x6 to gFontState+0x0a15 (done flag). Constants: VRAM_BG=0x06014000; OBJ_PAL_A=0x05000260; OBJ_PAL_B=0x05000280; VRAM_TILE_A=0x06013000; VRAM_TILE_B=0x06013800; ROM_PAL_A=0x09850c5c; ROM_PAL_B=0x0984e30c; ROM_TILE=0x0984de8c; DONE_FLAG=6; FONT_ID=0x17.
```

After (ASCII):

```text
Initialize the six-attribute choice dialog. Clear0x4000 bytes of OBJ text tiles. When master state is0, store input low16 as the required-count byte and input high16>>1 as eligibility, then advance the current ordinal to an enabled ID. Load shared and selected palettes, six attribute icons, and the localized0x213+ordinal title. Set display mode6.
```

## 080ce218 render_attribute_choice_text_tiles

- scope: SEGMENT
- doc signature: `void render_attribute_choice_text_tiles(void);`
- evidence: asm/17_duelfield_pack_frame.s:4647; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 无参数消费；共享消息而非label_id查表，VRAM位于OBJ。 textbase=font+1，CE2F0的A02写font+A03。

Before:

```text
Render a card label text string into BG tile VRAM for the card info display. Looks up label string from ROM string table, calls render_jp_string_to_tile_line then write_line_buf_to_bg_tile_vram to commit rendered glyphs. r0: label_id [0..N]; r1: bg_tile_dest ptr; r2: x_col [0..29]; r3: y_row [0..23]. Returns void. Side effects: BG tile VRAM written with label text.
```

After (ASCII):

```text
Render the shared message at gFontDisplayTextBuffer with localized font0x17 into OBJ text tiles0x06014000. Ignore incoming registers. Cache nextY+3 at gFontState+0xa04. When master state is0, store ceil((nextY+56)/8) as the packed dialog row count at gFontState+0xa03.
```

## 080ce2f4 render_attribute_choice_oam

- scope: SEGMENT
- doc signature: `void render_attribute_choice_oam(void);`
- evidence: asm/17_duelfield_pack_frame.s:4760; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 按selected列表和当前ordinal绘制六属性，保持原OAM坐标运算。

Before:

```text
Render display mode6 for dispatch_card_display_oam_by_mode. Form Y from gFontState+0xa03/+0xa04. Mask0x1fe00 in u32[gFontState+0xa18] selects palette bank4 when zero, otherwise3. Bits2:1 at +0xa1b gate the upper indexed-icon loop. Always draw six lower-row entries, using the selected bank when the index equals u16[gFontState+0xa14], and bank3 otherwise. All entries use write_oam_entry_from_packed_args.
```

After (ASCII):

```text
Draw selected attribute icons and six selectable lower-row icons for display mode6. Row count and the first Y halfword determine the layout. Timer bits2:1 gate the selected-icon pass. Its count and IDs come from+0xa0e bits11:4 and+0xa06. The current lower icon uses palette4 only at phase0, otherwise3; the other lower icons use3.
```

## 080ce428 tick_attribute_choice_dialog

- scope: SEGMENT
- doc signature: `u32 tick_attribute_choice_dialog(void);`
- evidence: asm/17_duelfield_pack_frame.s:4922; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 状态0处理10/20/1/2输入，phase1/2更新title，phase3关闭；返回只由关闭计时决定。

Before:

```text
Render the card text panel through render_card_display_text_panel_oam using the global row count and tile attributes. Add the gFontState+0xa04 Y offset, draw five cursor sprites, then handle occupied-slot navigation or confirmation from gPrng+0x148.
```

After (ASCII):

```text
Tick the attribute-choice dialog and draw its panel and five title sprites. At phase0, Right/Left seek an eligible unselected ID; A appends it and B removes one choice. Completed choices write the selected-ID bitmap<<1 to gP1LifePoints+0x1d40. Phases1/2 refresh the localized title and palette. Phase3 advances the packed closing timer and returns1 after its old value exceeds31; otherwise return0.
```

## 080ce7f0 init_effect_option_dialog_text

- scope: SEGMENT
- doc signature: `void init_effect_option_dialog_text(void);`
- evidence: asm/17_duelfield_pack_frame.s:5415; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 四条effect字符串descriptor含13bitID与enablebit6；测量及split布局而非仅zero-fill。

Before:

```text
由 FUN_080c7950 (vram/card_stats/font_jp) 和 FUN_080c7ea0 (window/vram/display/card) 调用. 首先 zero_fill_by_halfword 清零 BG tile VRAM (0x06014000, 0x80<<7=0x4000 halfword). 读取状态结构体 (0x0201f440 + 0x0a17/0x0a18) 的双标志: 若任一非零则跳到 LAB_080cea22 (早期退出). 若均为零则进入主循环 (r6 in [0..?]): 从 card entry 表 (0x0201e4f0 + r6*4) 读取 game_str_id (13 位), 调用 resolve_game_str_ptr 解析字符串指针; 若字符串第一字节为 0 (空串) 则清除 entry.flag[0x11] bit[6]; 否则调用渲染路径 (LAB_080ce86c) 将字符串内容写入 BG VRAM 对应区域. 函数使用 r8/r9 callee-save (.hword 0x4682/4689). Constants: VRAM_BG_BASE=0x06014000, STATE_BASE=0x0201f440, OFFSET_FLAG_A=0x0a17, OFFSET_FLAG_B=0x0a18, CARD_ENTRY_TABLE=0x0201e4f0, ENTRY_FLAG_OFF=0x11, STR_ID_MASK=0x1fff.
```

After (ASCII):

```text
Prepare four effect-option strings from gEquipEffectZoneBase+0x10+4*i, masking IDs to13 bits. Clear enable bit6 for empty strings; copy nonempty strings to four0x200-byte buffers at gFontState+0x201. Measure the shared message and enabled options. If the total exceeds16 rows, select split layout and the up-arrow tile; otherwise use the right arrow. Set ordinal4 as sentinel and display mode3. Master state gates preparation.
```

## 080cea50 render_effect_option_dialog_text_tiles

- scope: SEGMENT
- doc signature: `void render_effect_option_dialog_text_tiles(void);`
- evidence: asm/17_duelfield_pack_frame.s:5725; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 多语言font与四option缓存；两种布局、Y缓存和选中项高度按基址区别。

Before:

```text
由 FUN_080c7ea0 (window/vram/display/card_data 全标签主控) 独占调用 (indeg=1). 初始化 JP 文字渲染缓冲区 (setup_line_buf_with_font_and_align: font=0x17, width=0x10, mode=1, align=2); 读取状态结构体 (0x0201f440 + 0x0a16) 的 bit[0..2] 判断当前语言/模式标志, 选择对应的 font_jp_base_table 条目; 然后循环遍历 card entry 表 (0x0201e4f0, 每条 4 字节, r5 in [0..3]) 逐条调用 render_jp_string_to_tile_line 将 JP 文字渲染到 BG tile 缓冲; 完成后调用 write_line_buf_to_bg_tile_vram 将缓冲写入 BG tile VRAM. Constants: STATE_BASE=0x0201f440, OFFSET_LANG_FLAG=0x0a16, CARD_ENTRY_TABLE=0x0201e4f0, VRAM_BG=0x06014000, LOOP_RANGE=[0..3].
```

After (ASCII):

```text
Render the shared message and enabled effect options using localized font0x17. In normal layout, draw all enabled options and cache their Y coordinates. In split layout, keep the message above the selected option, draw that option from its0x200-byte buffer, and cache its row height at gFontState+0xa16. Resolve ordinal4 to the first enabled option. Master state gates layout-cache initialization; upload OBJ text tiles.
```

## 080ced0c render_effect_option_dialog_cursor

- scope: SEGMENT
- doc signature: `void render_effect_option_dialog_cursor(void);`
- evidence: asm/17_duelfield_pack_frame.s:6086; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: split滚动标志与普通选项箭头，非卡槽位置。

Before:

```text
Render display mode3 for dispatch_card_display_oam_by_mode. Form an eight-pixel Y base from gFontState+0xa03. Return if bits2:1 at +0xa1b exceed1. Bit0 at +0xa17 selects the cursor path, which can call packed and checked OAM writers. The alternate path reads the coordinate at +0xa04+2*u16(gFontState+0xa14) and calls write_oam_entry_from_packed_args once.
```

After (ASCII):

```text
Draw the effect-option cursor for display mode3 when timer bits2:1 are at most1. Normal layout draws one right-arrow cursor at the selected option cached Y plus frame Y and2. Split layout tests the scroll position at+0xa10 and option count at+0xa0e to draw top and bottom indicators through the existing packed and checked OAM writers.
```

## 080cf3b0 render_card_stat_label_with_value

- scope: EXTERNAL_R5_SUBSTRING_ONLY
- doc signature: `PRESERVE_NATIVE_SIGNATURE_AND_BODY`
- evidence: asm/17_duelfield_pack_frame.s:6968; confidence=high
- registry: 现有tuple精确替换，不新增；完整beforeFunction和tuple在原语JSON。
- 理由: 仅将外部既有PLATE的本段旧函数名替换为现名，外部函数自身分析留其所属段。

Before:

```text
Render a card stat label string followed by its numeric value into BG tile VRAM. Calls render_card_label_text_to_bg for the label, then render_card_numeric_stat_to_bg for the value. r0: stat_id [0..N]; r1: stat_value [0..9999]; r2: bg_tile_dest ptr; r3: row [0..23]. Returns void. Side effects: BG tile VRAM written with label+value tiles.
```

After (ASCII):

```text
Render a card stat label string followed by its numeric value into BG tile VRAM. Calls render_attribute_choice_text_tiles for the label, then render_card_numeric_stat_to_bg for the value. r0: stat_id [0..N]; r1: stat_value [0..9999]; r2: bg_tile_dest ptr; r3: row [0..23]. Returns void. Side effects: BG tile VRAM written with label+value tiles.
```

## 外部调用者EOL精确替换

- 080c7b6e owner 0x080c7af8: `Display modes3: call render_card_entry_jp_labels_to_bg.` -> `Display modes3: call render_effect_option_dialog_text_tiles.`. asm/16_duelfield_zone.s:13690; confidence=high.
- 080c7b7a owner 0x080c7af8: `Display modes6: call render_card_label_text_to_bg.` -> `Display modes6: call render_attribute_choice_text_tiles.`. asm/16_duelfield_zone.s:13696; confidence=high.
