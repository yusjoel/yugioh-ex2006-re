# PLATE and EOL: F17-Seg-4

12本段PLATE完整重写，加2条已证实历史PLATE精确substring，共14PLATE。180槽EOL见slots；另2 caller EOL。全部新增文本ASCII，PLATE最长435字符。签名只作说明，native ABI/body保持。

## 080cedd0 tick_effect_option_dialog

- scope: SEGMENT
- doc signature: `u32 tick_effect_option_dialog(void);`
- evidence: asm/17_duelfield_pack_frame.s:6187; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 效果四选项按bit6导航；普通与split状态不同，结果为ordinal。

Before:

```text
Render the card text panel through render_card_display_text_panel_oam using the global row count and tile attributes. The gFontState+0xa17 bit0 gate controls drawing. Then dispatch the state at +0xa18 through the four existing transition cases.
```

After (ASCII):

```text
Tick four effect options in normal or split layout. A writes the current ordinal to gP1LifePoints+0x1d40; B requests feedback2. Up/Down wrap enabled ordinals in normal layout; split layout moves without wrapping and updates its scroll index. Split phases1/2 clear and redraw the selected option. Closing phases advance the packed timer and return1 after its old value exceeds31; otherwise return0.
```

## 080cf25c render_number_choice_value_tiles

- scope: SEGMENT
- doc signature: `void render_number_choice_value_tiles(void);`
- evidence: asm/17_duelfield_pack_frame.s:6801; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: base=font+201；三个不同相对偏移对应min/formatID/selection，使用localized decimal expander。

Before:

```text
Render a numeric card stat (ATK/DEF/LP) as decimal digits into BG tile VRAM. Calls resolve_game_str_ptr for the stat label, then render_decimal_digits_jp to rasterize the numeric value. r0: stat_type [0..N]; r1: stat_value [0..9999]; r2: bg_tile_dest ptr; r3: x_col [0..29]. Returns void. Side effects: BG tile VRAM written with decimal digit tiles.
```

After (ASCII):

```text
Render the current number without incoming arguments. At buffer=gFontState+0x201, read the format ID from+0x809 and expand minimum(+0x805)+selection(+0x80d bits11:4) as localized decimal text. Configure a25x2 line buffer, center the result within184 pixels, and upload it to OBJ tiles at0x06013800. Buffer dimensions are not font IDs.
```

## 080cf330 init_number_choice_dialog

- scope: SEGMENT
- doc signature: `void init_number_choice_dialog(u32 packed_format_and_bounds);`
- evidence: asm/17_duelfield_pack_frame.s:6903; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: r0拆成low16格式ID、其余两个byte的min/max；原stat/scroll注释错误。

Before:

```text
Initialize BG tile data and scroll registers for the card stat display area. Writes stat label tile indices into BG map VRAM and sets BG scroll registers to position the stat area. No APCS params (reads card_display_state from globals). Returns void. Side effects: BG map VRAM and BG scroll regs written. Constants: BG2HOFS=0x04000014, BG2VOFS=0x04000016.
```

After (ASCII):

```text
Initialize number choice from packed input: low16=format-string ID, bits23:16=minimum, bits31:24=maximum. Clear0x4000 bytes of OBJ prompt tiles and load the right-arrow tile. When master state is0, store the two bounds at gFontState+0xa06/+0xa08, the format ID at+0xa0a, and display mode10. No BG scroll register is written.
```

## 080cf3b0 render_number_choice_prompt_tiles

- scope: SEGMENT
- doc signature: `void render_number_choice_prompt_tiles(void);`
- evidence: asm/17_duelfield_pack_frame.s:6969; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 无stat_id参数；textbase+1相对偏移与frame rowcount精确区别。

Before:

```text
Render a card stat label string followed by its numeric value into BG tile VRAM. Calls render_attribute_choice_text_tiles for the label, then render_card_numeric_stat_to_bg for the value. r0: stat_id [0..N]; r1: stat_value [0..9999]; r2: bg_tile_dest ptr; r3: row [0..23]. Returns void. Side effects: BG tile VRAM written with label+value tiles.
```

After (ASCII):

```text
Render the shared prompt at gFontState+1 using a localized23x16 line buffer. Cache nextY+3 at font+0xa04 and upload OBJ text tiles at0x06014000. When master state is0, write ceil((nextY+32)/8) to textbase+0xa02, which equals font+0xa03. Then call render_number_choice_value_tiles. Ignore incoming arguments.
```

## 080cf490 render_number_choice_value_oam

- scope: SEGMENT
- doc signature: `void render_number_choice_value_oam(void);`
- evidence: asm/17_duelfield_pack_frame.s:7083; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 数字choice value行的六段sprite与双箭头，不是卡片动画帧。

Before:

```text
Render display mode10 for dispatch_card_display_oam_by_mode. Draw six strip entries through write_oam_entry_from_packed_args, advancing X by0x20. If bits2:1 of gFontState+0xa1b are0 or1, extract bits3:2 of the halfword at gPrng+0x20c and draw one checked OAM entry plus one packed entry. The row count and Y offset at gFontState+0xa03/+0xa04 position the strip.
```

After (ASCII):

```text
Draw the numeric-value strip as six OAM entries at32-pixel X intervals. Use the dialog row count and cached Y offset. When timer bits2:1 are at most1, animate two arrows using(gPrng+0x20c low4 bits)>>2 and submit them through the checked and packed OAM writers. No stat query or frame-index parameter is consumed.
```

## 080cf52c tick_number_choice_dialog

- scope: SEGMENT
- doc signature: `u32 tick_number_choice_dialog(void);`
- evidence: asm/17_duelfield_pack_frame.s:7163; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: timer比较incremented low8，超过31只phase++，不是当帧完成返回。

Before:

```text
Render the card text panel through render_card_display_text_panel_oam using the global row count and tile attributes. Navigation updates the selection field and calls render_card_numeric_stat_to_bg. Other states handle confirmation, cancellation and transition counters.
```

After (ASCII):

```text
Tick number choice. At phase0, Left decreases the packed offset unless zero; Right increases it only while minimum+offset is below maximum. Redraw the value after navigation. A writes minimum+offset to gP1LifePoints+0x1d40 and enters phase1; B requests feedback2. Phase1 increments the packed timer and advances to phase2 when its new low8 value exceeds31, still returning0 that frame. Return1 only on a later call at phase2 or higher.
```

## 080cf6d8 find_next_enabled_monster_race

- scope: SEGMENT
- doc signature: `u32 find_next_enabled_monster_race(u32 current);`
- evidence: asm/17_duelfield_pack_frame.s:7385; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 优先row内十项环绕，空row后换row；不是mod20线性或排除当前item。

Before:

```text
Forward circular search for next occupied slot in card-list slot bitmap. r0=start_slot_idx [0..9]; returns r0=found_slot_idx. Reads gFontState[0x0a10] word; tests bit(r2) for each slot. Increments r2 each iteration; wraps at 10 via __modsi3. If wrapped back to anchor returns r4 or r4+10 based on wrap_flag. No external writes; read-only query. caller: render_card_list_oam_row_by_stat_state (0x080cfbdc) bit4 path. Constants: SLOT_BITMASK_OFFSET=0x0a10; SLOT_COUNT=10.
```

After (ASCII):

```text
Read the20-race eligibility bitmap at gFontState+0xa10. Search forward circularly within the current ten-item row. Only after a full row has no enabled race, search the other row in the same direction. If neither row has an enabled race, return the original anchor. The current enabled race can be returned after a full circle. No writes.
```

## 080cf754 find_previous_enabled_monster_race

- scope: SEGMENT
- doc signature: `u32 find_previous_enabled_monster_race(u32 current);`
- evidence: asm/17_duelfield_pack_frame.s:7456; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 反向在row内搜索，全部无eligible时返回原anchor。

Before:

```text
Backward circular search for next occupied slot in card-list slot bitmap. Symmetric sibling of find_next_occupied_slot_forward (0x080cf6d8). r0=start_slot_idx [0..9]; returns r0=found_slot_idx (decreasing direction). Reads gFontState[0x0a10] word; r2-- each iteration; wraps 0->9. No external writes; read-only query. caller: render_card_list_oam_row_by_stat_state (0x080cfbdc) bit5/0xc0 paths. Constants: SLOT_BITMASK_OFFSET=0x0a10; SLOT_COUNT=10.
```

After (ASCII):

```text
Read the20-race eligibility bitmap at gFontState+0xa10. Search backward circularly within the current ten-item row, wrapping its first column to its last. Only when that row contains no enabled race, search the other row. If both rows are empty, return the original anchor. Does not exclude the current enabled race; no writes.
```

## 080cf7d4 init_monster_race_choice_dialog

- scope: SEGMENT
- doc signature: `void init_monster_race_choice_dialog(s32 packed_eligibility);`
- evidence: asm/17_duelfield_pack_frame.s:7533; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: input整体ASR1是eligibility，不是stat；20图及20localized race名已R8确认。

Before:

```text
由 FUN_080c7950 (vram/card_stats/font_jp) 和 FUN_080c7ea0 (window/vram/display/card) 调用. 首先 zero_fill_by_halfword 清零 BG tile VRAM (0x06014000, 0x80<<7=0x4000 halfword); 读取状态结构体 (0x0201f440 + 0x0a17/0x0a18) 的 bit[0]/bit[1] 判断是否需要渲染. 若条件不满足直接跳至末尾. 满足后: 读 r4 (入口参数) 作为 stat 值, 计算显示行列位置 (modsi3/divsi3 各 1 次, 除数 0xa=10), 调用 copy_bytes_by_halfword 拷贝调色板数据两次 (来自 ROM 0x09850c5c/0x0984ee2c 到 0x05000260/0x05000280), 然后 tile_2d_row_copy 拷贝 tile 数据到 VRAM (0x06010000), 调用 setup_line_buf + render_jp (game_str) 渲染统计数字字符到 BG tile; 最后 write_line_buf_to_bg_tile_vram 写回 VRAM. 函数使用 r8/r9/r10 为 callee-save 别名. r0: s32 stat_value (caller1 080c7a74 从卡牌 ATK/DEF 字段传入; caller2 080c80da 固定传 0). Constants: VRAM_BG_CLEAR=0x06014000, STATE_BASE=0x0201f440, PAL_DST_A=0x05000260, PAL_SRC_A=0x09850c5c, PAL_DST_B=0x05000280, PAL_SRC_B=0x0984ee2c, TILE_VRAM_BASE=0x06010000, STAT_ROWS=0x13, STAT_COLS=0xa.
```

After (ASCII):

```text
Initialize20-race choice. Clear0x4000 bytes of OBJ prompt tiles. When master state is0, store arithmetic input>>1 as the eligibility bitmap and advance packed ordinal bits11:4 until enabled; a zero mask does not terminate. Load20 race icons in a ten-column/two-row grid, shared and selected palettes, and the localized0x1f5+ordinal title using a16x2 line buffer. Upload the title at0x06012800 and set display mode5.
```

## 080cf9f4 render_monster_race_choice_prompt_tiles

- scope: SEGMENT
- doc signature: `void render_monster_race_choice_prompt_tiles(void);`
- evidence: asm/17_duelfield_pack_frame.s:7798; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: shared message与race title分开，textbase+A02写font+A03，padding72。

Before:

```text
indeg=1, caller: FUN_080c7ea0 (card display state dispatch). Renders card name JP text to BG tile VRAM. Steps: (1) setup_line_buf_with_font_and_align(font=0x17, width=0x10, mode=1, align=2); (2) reads gFontState+0x0a03 x-offset and global lang flags (0x02006c2c+0x6c2c, mask 0x7 and 0x2) to determine render language mode, writes back to gFontState+0x8; (3) selects font base ptr from font_jp_base_table, writes to gFontState+0x4; (4) sets gFontState+0x15 bit6; (5) render_jp_string_to_tile_line (start=(2,2), palette=0xc, src=DAT_080cfab8=0x0201f441); (6) computes tile row count from render width (r4+0x30 asrs #3), writes to gFontState+0x0a02; (7) conditionally strb tile_row (only if gFontState+0x0a16=gFontState+0x0a17=0); (8) write_line_buf_to_bg_tile_vram to BG VRAM 0x06014000. Constants: FONT_ID=0x17; WIDTH=0x10; TILE_ROW_OFFSET=0x0a02; FLAG_A=0x0a16; FLAG_B=0x0a17; VRAM_BG=0x06014000.
```

After (ASCII):

```text
Render the shared prompt at gFontState+1 using a localized23x16 line buffer. Cache nextY+3 at font+0xa04 and upload it to OBJ text tiles0x06014000. When master state is0, store ceil((nextY+72)/8) through textbase+0xa02, equal to font+0xa03. This renders the prompt, not the selected race-name title.
```

## 080cfad0 render_monster_race_choice_oam

- scope: SEGMENT
- doc signature: `void render_monster_race_choice_oam(void);`
- evidence: asm/17_duelfield_pack_frame.s:7911; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 全部20种族图都绘制；eligible bitmap只用于导航，不是稀有度flag。

Before:

```text
Render the card text panel through render_card_display_text_panel_oam using the global row count and tile attributes. Decode the gFontState+0xa18 state flags and draw 20 additional icon entries; division and remainder by10 select row/column coordinates.
```

After (ASCII):

```text
Draw the prompt panel and all20 monster-race icons in ten columns and two rows, with18-pixel spacing. Packed ordinal bits11:4 select the highlighted icon. Unselected icons use palette3. The selected icon uses palette3 during phases1/2 or when timer bits2:1 exceed1, otherwise palette4. This draw pass does not filter icons by the eligibility bitmap.
```

## 080cfbdc tick_monster_race_choice_dialog

- scope: SEGMENT
- doc signature: `u32 tick_monster_race_choice_dialog(void);`
- evidence: asm/17_duelfield_pack_frame.s:8051; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 结果ordinal+1非mask；phase3比较old timer，与number ticker不同。

Before:

```text
Card-list OAM row render branch for stat_state variant. indeg=1; caller: FUN_080c82e4 (card display master tick). Reads gFontState[0x0a03] row_count -> OAM Y; gFontState[0x0a04] x_base; gFontState[0x0a0e] slot_nibble bits[23:16]; gFontState[0x0a18] state_val bits[23:16]. Four-way dispatch on state_val: state=0: writes 4 OAM strips (write_oam_entry_from_packed_args, attr0=0x32, slot=0x60); then checks gPrng[0x148] bit4(0x10)->find_next_occupied_slot_forward+nibble write+sync; bit5(0x20)->find_next_occupied_slot_backward+nibble write+sync; bits6-7(0xc0)->mod20+find_next_occupied_slot_backward+sync; bit0(0x01)->write gP1LifePoints+0x148+sync. state=1: nibble_B/C update loop (gFontState[0x0a1b/0x0a1c]). Side effects: [gFontState+0x0a0e] nibble bits[11:4] updated; [gFontState+0x0a18] state bits updated; [gP1LifePoints+0x148] written (state=0 bit0). Constants: SLOT_NIBBLE_OFFSET=0x0a0e; STATE_OFFSET=0x0a18; OAM_STRIP_COUNT=4; ATTR0_STRIP=0x32; OAM_SLOT=0x60; WRAP_MODULO=0x14.
```

After (ASCII):

```text
Tick race choice and draw four title sprites. At phase0, Right/Left use row-first eligibility searches; Up/Down try the other row and fall back to backward search. A writes ordinal+1 to gP1LifePoints+0x1d40; B requests feedback2. Phases1/2 clear and redraw the localized title and selected palette. Phase3 increments the packed closing timer and returns1 after its old value exceeds31; otherwise return0.
```

## 080ce218 render_attribute_choice_text_tiles

- scope: HISTORICAL_R5_EXACT_SUBSTRING_ONLY
- doc signature: `PRESERVE_NATIVE_SIGNATURE_AND_BODY`
- evidence: asm/17_duelfield_pack_frame.s:4650, asm/20_anim_jp_tileblit.s:14805, asm/20_anim_jp_tileblit.s:14943; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 仅纠正已证实setup宽高误注，保留原文其余部分；旧Seg3冻结artifact/docs不变。

Before:

```text
Render the shared message at gFontDisplayTextBuffer with localized font0x17 into OBJ text tiles0x06014000. Ignore incoming registers. Cache nextY+3 at gFontState+0xa04. When master state is0, store ceil((nextY+56)/8) as the packed dialog row count at gFontState+0xa03.
```

After (ASCII):

```text
Render the shared message at gFontDisplayTextBuffer using a localized 23x16 line buffer into OBJ text tiles0x06014000. Ignore incoming registers. Cache nextY+3 at gFontState+0xa04. When master state is0, store ceil((nextY+56)/8) as the packed dialog row count at gFontState+0xa03.
```

## 080cea50 render_effect_option_dialog_text_tiles

- scope: HISTORICAL_R5_EXACT_SUBSTRING_ONLY
- doc signature: `PRESERVE_NATIVE_SIGNATURE_AND_BODY`
- evidence: asm/17_duelfield_pack_frame.s:5735, asm/20_anim_jp_tileblit.s:14805, asm/20_anim_jp_tileblit.s:14943; confidence=high
- registry: 原tuple精确替换，0追加；完整beforeFunction和tuple见原语JSON。
- 理由: 仅纠正已证实setup宽高误注，保留原文其余部分；旧Seg3冻结artifact/docs不变。

Before:

```text
Render the shared message and enabled effect options using localized font0x17. In normal layout, draw all enabled options and cache their Y coordinates. In split layout, keep the message above the selected option, draw that option from its0x200-byte buffer, and cache its row height at gFontState+0xa16. Resolve ordinal4 to the first enabled option. Master state gates layout-cache initialization; upload OBJ text tiles.
```

After (ASCII):

```text
Render the shared message and enabled effect options using a localized 23x16 line buffer. In normal layout, draw all enabled options and cache their Y coordinates. In split layout, keep the message above the selected option, draw that option from its0x200-byte buffer, and cache its row height at gFontState+0xa16. Resolve ordinal4 to the first enabled option. Master state gates layout-cache initialization; upload OBJ text tiles.
```

## 外部调用者EOL精确替换

- 080c7b74 owner 0x080c7af8: `Display modes5: call render_card_name_jp_to_bg_tile_vram.` -> `Display modes5: call render_monster_race_choice_prompt_tiles.`. asm/16_duelfield_zone.s:13693; confidence=high.
- 080c7b9e owner 0x080c7af8: `Display modes10: call render_card_stat_label_with_value.` -> `Display modes10: call render_number_choice_prompt_tiles.`. asm/16_duelfield_zone.s:13714; confidence=high.

## 历史冻结保护

CE218/CEA50只把误称font0x17的substring改成localized23x16 line buffer。原文其他部分、两个Function名字、ABI/body/数据保持；所有Seg3已冻结docs/artifacts及commit保持不动。当前Seg4原语、脚本和工作记录记录这两条R5补正。
