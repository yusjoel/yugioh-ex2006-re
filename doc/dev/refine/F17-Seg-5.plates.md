# Refine Plates: F17-Seg-5

20条PLATE=13当前+7段外R5; 11Function rename. signature_doc仅文档, 所有native参数/返回/storage/ABI/body保持. after文本全部ASCII且<=500字符.

## 080cff50 init_zone_card_detail_dialog

- scope: SEGMENT
- rename: init_field_slot_tile_attrs -> init_zone_card_detail_dialog
- evidence: asm/17_duelfield_pack_frame.s:8503
- before body: 94B; SHA256 e77c174f61b90d80f2451a31ca84beaab41399f3cb42258248f79560cb933b71
- after length: 295
- signature_doc: `void init_zone_card_detail_dialog(u32 packed_reference);`

### before

```text
由 FUN_080c7950 (vram/card_stats) 和 FUN_080c7ea0 (window/vram/display/card) 调用. 入口将 r0 低 16 位提取为 r4 (palette_index), 高 16 位提取为 r5 (tile_offset). 首先 zero_fill_by_halfword 清零 BG tile VRAM (0x06014000, 0x4000 halfword). 读取状态结构体 (0x0201f440 + 0x0a17/0x0a18) 的两个标志位决定是否执行后续写入; 若均为 0 则跳过. 满足后: 将 palette_index 写入状态字段 0x0a0c (halfword, 通过掩码 0x7fff/0xffff8000 保留低 15 位), 将 tile_offset (r5) 写入状态字段 0x0a0d byte (bit[6:0], mask 0x7f). 最后固定写入状态字段 0x0a01 := 7. r0: u32 packed_params (低 16 位=palette_index [0..0x7fff], 高 16 位=tile_offset [0..0x7f]). Constants: VRAM_BG_BASE=0x06014000, STATE_BASE=0x0201f440, OFFSET_FLAG_A=0x0a17, OFFSET_FLAG_B=0x0a18, MASK_15BIT_LO=0x7fff, STATE_DONE=7.
```

### after (ASCII)

```text
Initialize zone-card detail from packed input: low15 bits are reference_index; input bit16 becomes font+0xa0d bit7 for the second small image. Clear0x4000 OBJ bytes. When master state is0, update font+0xa0c low15 while preserving its bit15, then update that image flag. Always set display mode7.
```

## 080cffd4 render_duel_zone_card_detail_to_vram

- scope: SEGMENT
- rename: render_duel_zone_card_detail_to_vram -> render_duel_zone_card_detail_to_vram
- evidence: asm/17_duelfield_pack_frame.s:8572
- before body: 324B; SHA256 c3d3ab2d2ee57788a6aef61f0ec41e4ded5c2f5c306215db07623dd429d100b6
- after length: 427
- signature_doc: `void render_duel_zone_card_detail_to_vram(void);`

### before

```text
Refresh the selected zone detail using gFontState+0xa0c. Cache the referenced card ID and resolve its slot descriptor and visibility. Prepare the selected-language font and write the name line to OBJ tiles at0x06014000. Load the paired small card images, then call render_selected_card_bg_panel(card-stats index,packed descriptor,1) to force the BG detail refresh. The packed descriptor includes player,zone and visibility bits.
```

### after (ASCII)

```text
Render zone-card detail using the low15 reference_index at font+0xa0c. Resolve its cached card and zone descriptor, prepare a localized23x16 line buffer, and upload the shared prompt at font+1 to OBJ tiles. Cache prompt nextY+3 at font+0xa04, load paired small images, and force render_selected_card_bg_panel. When master state is0, store ceil((nextY+52)/8) at font+0xa03. The high reference bit controls the second image flag.
```

## 080d0150 render_zone_card_detail_pair_oam

- scope: SEGMENT
- rename: render_card_list_oam_row_by_pack_column -> render_zone_card_detail_pair_oam
- evidence: asm/17_duelfield_pack_frame.s:8759
- before body: 300B; SHA256 2605d17b9a473da5a172fe326f4702dddff4b94f92fc6e7ec7c3143a6d141f4b
- after length: 338
- signature_doc: `void render_zone_card_detail_pair_oam(void);`

### before

```text
Render display mode7 for dispatch_card_display_oam_by_mode. Read the halfword at gPrng+0x20c. Use __divsi3 and modulo8 arithmetic to form an oscillating Q8 affine scale from this value and the state word at gFontState+0xa18. The halfword at +0xa14 selects between two draw paths. Each calls write_oam_entry_with_tile_inc and write_pack_obj_attr_by_dir_stacked, applying the scale to opposite entries.
```

### after (ASCII)

```text
Draw the two small-card images for the mode7 detail dialog. Derive a Q8 scale from u16[gPrng+0x20c] and the packed phase using signed division and modulo8. The ordinal at font+0xa14 selects which side uses write_pack_obj_attr_by_dir_stacked; the other uses write_oam_entry_with_tile_inc. Place both from the dialog row count and cached Y.
```

## 080d029c tick_zone_card_detail_dialog

- scope: SEGMENT
- rename: render_card_list_oam_row_by_lp_init -> tick_zone_card_detail_dialog
- evidence: asm/17_duelfield_pack_frame.s:8928
- before body: 232B; SHA256 ee156815c98ec8ff117495ae171e0f3642a3be0a567b1a7ccd9d03aeac992b3a
- after length: 336
- signature_doc: `u32 tick_zone_card_detail_dialog(void);`

### before

```text
Render the card text panel through render_card_display_text_panel_oam using the global row count and tile attributes. Navigation uses gPrng+0x148 mask0x30, confirmation updates gFontState+0xa14 and sprite state, and later states advance transition counters.
```

### after (ASCII)

```text
Tick the mode7 detail dialog and draw text-panel OAM. At phase0, Left/Right toggle font+0xa14 and request feedback0; A writes that ordinal to gP1LifePoints+0x1d40, sets phase1 and requests feedback0x24; B requests feedback2. At phase1 increment the packed8-bit timer and return1 when its old value exceeds31. Return0 on all other paths.
```

## 080d03b0 init_yes_no_choice_dialog

- scope: SEGMENT
- rename: init_choice_label_vram_case1 -> init_yes_no_choice_dialog
- evidence: asm/17_duelfield_pack_frame.s:9071
- before body: 192B; SHA256 da523b1df333a36c81776f618a6554f5941dde2577ab13bd24267a994ba21ad2
- after length: 322
- signature_doc: `void init_yes_no_choice_dialog(void);`

### before

```text
Initialize BG tile VRAM for choice label display variant case 1 (first option). Writes tile map entries for the first choice label position in the card choice UI. No APCS params; reads choice_display_state from globals. Returns void. Side effects: BG map VRAM written for choice label case 1. Sibling: init_coin_side_choice_dialog.
```

### after (ASCII)

```text
Initialize YES/NO choice. Clear0x4000 OBJ bytes and load the right-arrow tile. When master state is0, select six-language YES/NO strings and copy them to font+0x201/+0x401; Spanish addresses use the reviewed JA-base deltas. Preserve the existing shared second-buffer alias. Always set display mode1. No incoming arguments.
```

## 080d04dc render_yes_no_choice_text_tiles

- scope: SEGMENT
- rename: render_jp_two_line_text_to_bg_vram -> render_yes_no_choice_text_tiles
- evidence: asm/17_duelfield_pack_frame.s:9231
- before body: 236B; SHA256 77f695a36debbd22984165a0b1c465c66fb7052535faa1900b1b11a5d2bdc7b9
- after length: 315
- signature_doc: `void render_yes_no_choice_text_tiles(void);`

### before

```text
由 FUN_080c7ea0 (window/vram/display/card 全标签主控) 独占调用 (indeg=1). 与 080ccfe4 结构完全对称: 初始化 JP 行缓冲 (setup_line_buf_with_font_and_align: font=0x17, width=0x10, mode=1, align=2); 设置语言模式标志 (STATE+0x8 bit[1..2]); 从 font_jp_base_table 取字体基址; 以 STATE_DATA (0x0201f441) 为源, 调用 render_jp_string_to_tile_line 两次 (循环 r6 in [0..1]), 每次偏移 0x200 字节 (0x80*4); 完成后 write_line_buf_to_bg_tile_vram 刷新到 BG tile VRAM (0x06014000). 函数使用 r8/r9 callee-save high-register 别名, 由 .hword 0x4657/464e/4645/4682 搬移. Constants: STATE_BASE=0x02006ed0, STATE_DATA=0x0201f441, VRAM_BG=0x06014000, FONT_SIZE=0x200, LOOP_RANGE=[0..1].
```

### after (ASCII)

```text
Render the shared prompt and two options using a localized23x16 line buffer. Draw prompt at font+1, then strings at font+0x201/+0x401; cache their starting Y positions at font+0xa04/+0xa06. Upload to OBJ tiles at0x06014000. When master state is0, store ceil((final nextY+14)/8) at font+0xa03. No incoming arguments.
```

## 080d05e4 render_yes_no_choice_cursor_oam

- scope: SEGMENT
- rename: render_card_list_oam_row_by_pack_slot -> render_yes_no_choice_cursor_oam
- evidence: asm/17_duelfield_pack_frame.s:9366
- before body: 74B; SHA256 426c9910e5c4cfa3e6aec08b338fb39504895cc8a9d17408f03be74b6b1df1a2
- after length: 253
- signature_doc: `void render_yes_no_choice_cursor_oam(void);`

### before

```text
Render display mode1 for dispatch_card_display_oam_by_mode. Return if bits2:1 of gFontState+0xa1b exceed1. Form an eight-pixel row offset from gFontState+0xa03. Add u16[gFontState+0xa04+2*u16(gFontState+0xa14)] and1 to obtain Y. Call write_oam_entry_from_packed_args with X=0x34, shape/size0 and attr2=0x60.
```

### after (ASCII)

```text
Draw the blinking two-option cursor. Return when timer bits2:1 exceed1. Use X52 and Y=8*(10-(font+0xa03 byte>>1))+u16[font+0xa04+2*ordinal]+1, with ordinal=u16[font+0xa14]. Submit tile0x60 through write_oam_entry_from_packed_args. No incoming arguments.
```

## 080d0640 tick_yes_no_choice_dialog

- scope: SEGMENT
- rename: render_card_list_oam_row_by_slot_nibble -> tick_yes_no_choice_dialog
- evidence: asm/17_duelfield_pack_frame.s:9415
- before body: 266B; SHA256 8ee953ccd83c4050d9d98027c013f39b0e2f9ef9b40a1b0e00257c77a7494038
- after length: 353
- signature_doc: `u32 tick_yes_no_choice_dialog(void);`

### before

```text
Render the card text panel through render_card_display_text_panel_oam using the global row count and tile attributes. Navigation uses gPrng+0x148 mask0xc0. Later states advance gFontState+0xa1b/+0xa1c, updating counter bit0 and preserving bit1.
```

### after (ASCII)

```text
Tick YES/NO choice and draw text-panel OAM. At phase0, Up/Down toggle the ordinal and request feedback0. A writes1-ordinal to gP1LifePoints+0x1d40 and enters phase1. B writes result0, sets ordinal1 and phase1, requests feedback1, and returns1 immediately. At phase1 increment the packed timer and return1 when its old value exceeds31; otherwise return0.
```

## 080d0784 should_hide_zone_list_card

- scope: SEGMENT
- rename: check_zone_slot_attr_visible -> should_hide_zone_list_card
- evidence: asm/17_duelfield_pack_frame.s:9582
- before body: 58B; SHA256 b44c7d4602db964861d9a631234051205f109a5d83c712afd5ad41739bbaa0e8
- after length: 347
- signature_doc: `u32 should_hide_zone_list_card(u32 record_index);`

### before

```text
Check if duel field zone slot card attribute satisfies visibility condition (indeg=14). r0=slot_index; computes gDuelCtx+0x24+slot*0x28 (stride 5*8=0x28). Reads card_type byte at [addr+0]; reads phase_counter [0x0201e4f0+0x4] and active_zone_card [0x0201e2a0+0x4]. phase_counter==4: if card_type==active_zone_card -> return 0 (not visible). Otherwise: bl get_zone_card_attribute_by_type(card_type, attr_type=0xf). Returns 1=attribute satisfied (visible) / 0=not satisfied. Read-only; no side effects. Constants: DUEL_CTX=0x02020160; CARD_TYPE_OFFSET=0x24; STRUCT_STRIDE=0x28; PHASE_BASE=0x0201e4f0; ACTIVE_ZONE_BASE=0x0201e2a0; ATTR_TYPE=0xf.
```

### after (ASCII)

```text
Return1 only when effect-context+4 equals4, the player byte at gDuelCtx+0x24+40*record_index differs from the current player at gDuelCardCtxBase+4, and get_zone_card_attribute_by_type(player,0xf,record_index) returns0. Return0 otherwise. The record index remains in r2 for the attribute query. Callers use return1 to hide the card face. No writes.
```

## 080d07cc contains_zone_list_aux_slot

- scope: SEGMENT
- rename: check_zone_anim_id_in_table -> contains_zone_list_aux_slot
- evidence: asm/17_duelfield_pack_frame.s:9623
- before body: 72B; SHA256 dbc9835b7f5bfb0e46f73749f156efe4b6b7ae6947d90904c6b32ed95ea0c1bb
- after length: 306
- signature_doc: `u32 contains_zone_list_aux_slot(u32 record_index);`

### before

```text
Linear search in gDuelCtx+0x2e00 (gDuelCtx+0xb8*0x40) halfword array for entry matching r0. Array length read from gDuelCtx+0x2e40 (gDuelCtx+0xb9*0x40). Compares each [gDuelCtx+0x2e00+i*2] with r4 (=r0 input); sets r5=1 on match. Returns r5 (1=found, 0=not_found). Called exclusively by render_zone_card_anim_oam_with_base (0x080d136c). Side effects: read-only. Constants: gDuelCtx=0x02020160, anim_table_base=0x2e00 (0xb8*0x40), count_offset=0x2e40 (0xb9*0x40), entry_size=2.
```

### after (ASCII)

```text
Return whether the complete input value equals a u16 entry in gDuelCtx+0x2e00. Read the count as u8 at+0x2e40 and search linearly, stopping on a match. Do not truncate the incoming32-bit value before comparison. The list OAM caller passes a record index and draws an auxiliary marker on a match. No writes.
```

## 080d0818 dispatch_zone_card_display_by_mode

- scope: SEGMENT
- rename: dispatch_zone_card_display_by_mode -> dispatch_zone_card_display_by_mode
- evidence: asm/17_duelfield_pack_frame.s:9667
- before body: 126B; SHA256 17418ef8d7ed1dc013fd3d5588910bfe9726ddc35efeadb15691d348e8d3a83d
- after length: 349
- signature_doc: `void dispatch_zone_card_display_by_mode(u32 record_index,u32 hidden_mode);`

### before

```text
Dispatch a zone card display. r0 selects a40-byte record at gDuelCtx; r1 selects display mode. Pack player,zone,subindex and bit14 on the stack and clear gDuelFieldState+8. Nonzero mode calls render_hidden_card_bg_panel with color0 or1 according to the player relationship. Zero mode calls render_selected_card_bg_panel(record card-stats index,packed descriptor,1). The hidden path uses fixed placeholder text; neither branch accepts a VRAM pointer.
```

### after (ASCII)

```text
Dispatch zone-card detail from record_index and hidden_mode. Select a40-byte gDuelCtx record, pack its player/zone/subindex and bit14, and clear gDuelFieldState+8. Nonzero hidden_mode calls render_hidden_card_bg_panel with color0 or1 from the player relationship. Zero mode calls render_selected_card_bg_panel(record first word,packed descriptor,1).
```

## 080d08a4 render_zone_card_list_panel

- scope: SEGMENT
- rename: render_zone_card_detail_panel -> render_zone_card_list_panel
- evidence: asm/17_duelfield_pack_frame.s:9741
- before body: 824B; SHA256 667fe6ba6599d4b444a86428aabe44fa59c4ace0b1fdd0f172162d72bb7a9fe9
- after length: 450
- signature_doc: `void render_zone_card_list_panel(void);`

### before

```text
Full render pipeline for duel field selected zone card detail panel (indeg=2). 8 sequential steps: (1) copy_bytes_by_halfword(dst=0x0600b0e0, src=0x0988ad78, size=0x3e0) -> BG tile frame; (2) copy_bytes_by_halfword(dst=0x05000160, src=0x0988b158, size=0x40) -> OBJ palette; (3) setup_line_buf_with_font_and_align(font=0x1b, align=2, flag=1, param=0) -> JP font; (4) read gDuelCtx+0x6c2c+0x2e40 bits[2:0] (card_attr) -> update card_info_ctx+0x8/+0x4; (5) text_render_wrapper x2 -> render two JP card name lines; (6) zero_fill_by_halfword(0x0600bc00, 0x6c0) + commit_line_buffer_to_sprite_vram -> sprite VRAM; (7) tile_2d_row_copy x10+ for card frame sub-regions; (8) game_str_id_to_row x3 + measure_string_pixel_width -> centered card description. No APCS input (void); callee-save r7/r6/r5 via .hword 0x4657/464e/4645. Constants: BG_TILE_DST=0x0600b0e0; PAL_DST=0x05000160; SPRITE_BUF=0x0600bc00; FONT_ID=0x1b; CARD_ATTR_OFFSET=gDuelCtx+0x6c2c+0x2e40; GAME_STR_ID=0x3e9.
```

### after (ASCII)

```text
Render the zone-card list panel. Copy31 BG frame tiles and32bytes to BG palette11. Render the shared prompt with a localized27x2 line buffer, build its BG map, and render the centered There are no cards caption with a28x2 buffer. Load reviewed OBJ icons, cursors, OK label, markers and scrollbar tiles. Load up to five small-card images from the current list window, using should_hide_zone_list_card to control face visibility. No incoming arguments.
```

## 080d0c7c render_zone_card_list_scrollbar_oam

- scope: SEGMENT
- rename: render_zone_card_anim_oam_frame_alt -> render_zone_card_list_scrollbar_oam
- evidence: asm/17_duelfield_pack_frame.s:10213
- before body: 866B; SHA256 796c74fd199c520ac65fbaddc77bd40b4bb08bd5939f34bc49a5b5e4926f3b57
- after length: 421
- signature_doc: `void render_zone_card_list_scrollbar_oam(void);`

### before

```text
Alt variant of render_zone_card_anim_oam_frame (0x080d1088). Same: reads gDuelCtx+0x2f53/0x2f54 to synthesize type_combined. Difference: if type_combined!=0, applies 'subs r1,r0,#5' (minus-5 offset) then checks r1>0 to enter multi-column OAM write logic (LAB_080d0cf6) with col_count=0x10 and col_step=0x54. Called by render_zone_card_anim_dual_pass (0x080d1b2c) as fallback when type_combined>5. Side effects: OAM writes via write_oam_entry_from_packed_args. Constants: gDuelCtx=0x02020160, status_offset=0x2f53, low_offset=0x2f54, word_offset=0x2f58, col_count=0x10, col_step=0x54.
```

### after (ASCII)

```text
Render the proportional zone-card list scrollbar at Y120. Let q be the controlled-list count when control is nonzero, otherwise the entry count; return for q<=5. Position the thumb from the packed window start and scale its length to the five-card window. Pin its right endpoint at X224 for the last window. Write full tiles from0x2be with palette2 and select a partial end tile from the remainder. No incoming arguments.
```

## 080d136c render_zone_card_anim_oam_with_base

- scope: EXTERNAL_R5_RENAME_CLOSURE
- rename: render_zone_card_anim_oam_with_base -> render_zone_card_anim_oam_with_base
- evidence: asm/17_duelfield_pack_frame.s:11122
- before body: 1466B; SHA256 bb899e231128aae052b3ccc2ab92f6386f77ddb24e1f931d78575c4a85d74c24
- after length: 326

### before

```text
Base-r9 variant of render_zone_card_anim_oam_frame: prologue loads gDuelCtx (DWORD_080d13ac=0x02020160) internally into r9 via '.hword 0x4689=mov r9,r1'; does not consume APCS r1 parameter. All gDuelCtx field reads use 'add r0,r9' with fixed offsets (0x2f53/0x2f54/0x2f57/0x2f58). Also calls check_zone_anim_id_in_table (0x080d07cc) and dispatch_effect_ctx_slot_by_zone_type (0x08094398). Void, no APCS params. Side effects: OAM writes via write_oam_entry_from_packed_args; [gDuelCtx+0x2e42+slot*2] := 0 via strh at 0x080d157c (slot=modsi3(zone_slot,5)). Constants: gDuelCtx=0x02020160, base_offsets={0x2f53,0x2f54,0x2f57,0x2f58}, r9=gDuelCtx (internal load).
```

### after (ASCII)

```text
Render zone-card list OAM from gDuelCtx list state. Refresh small images and icons as the current window changes. Use should_hide_zone_list_card for face visibility and contains_zone_list_aux_slot for the auxiliary marker. Dispatch type-specific decoration and submit entries through the packed and tile-increment OAM writers.
```

## 080d1b2c render_zone_card_anim_dual_pass

- scope: EXTERNAL_R5_RENAME_CLOSURE
- rename: render_zone_card_anim_dual_pass -> render_zone_card_anim_dual_pass
- evidence: asm/17_duelfield_pack_frame.s:11959
- before body: 106B; SHA256 49854a2819ea4b7039e7d40daea61007eb9218121800d811d785f13f32b3b665
- after length: 294

### before

```text
Zone card animation two-pass OAM render wrapper. Entry reads gDuelCtx+0x2f51 bit4: if set, returns immediately (animation inactive). Otherwise calls in sequence: render_zone_card_anim_oam_frame (0x080d1088) and render_zone_card_anim_oam_with_base (0x080d136c) for two OAM write passes. Then re-evaluates type_combined from gDuelCtx+0x2f53/0x2f54: if <=5 and gDuelCtx+0x2f58 type also satisfies condition, calls render_zone_card_anim_oam_frame_alt (0x080d0c7c) as third path. Called exclusively by FUN_080d2ef4. Side effects: OAM writes (through three sub-functions). Constants: gDuelCtx=0x02020160, active_flag_offset=0x2f51, active_bit=bit4=0x10.
```

### after (ASCII)

```text
Render zone-card list OAM unless gDuelCtx+0x2f51 bit4 is set. Call render_zone_card_anim_oam_frame and render_zone_card_anim_oam_with_base. Resolve the controlled-list or entry count from packed list state; when it exceeds5, also call render_zone_card_list_scrollbar_oam. No incoming arguments.
```

## 080d2c60 tick_zone_card_detail_view

- scope: EXTERNAL_R5_RENAME_CLOSURE
- rename: tick_zone_card_detail_view -> tick_zone_card_detail_view
- evidence: asm/17_duelfield_pack_frame.s:12876
- before body: 510B; SHA256 b05708bd6fc313a81987b2d532395fe8d7a7f681e73245b1ddd53c68dfacf820
- after length: 387

### before

```text
4-state machine tick for duel field zone card detail view (indeg=1). Called by FUN_080d2ef4 (duel scene outer state machine). Reads [gDuelCtx+0x2f4e] view_state byte; dispatches: state=0 (fade-in): bl tick_duel_field_fadein_step; on done: open_card_info_page_from_list, set gFontState+0x0222 bit4, strh [WIN0H=0x04000004]=0x28f0, increment view_state. state=1 (card info page): bl tick_card_info_page_by_state; on done: increment view_state. state=2 (rebuild field): read slot card_id, bl init_duel_field_vram_layout, bl render_zone_card_detail_panel (0x080d08a4), bl check_zone_slot_attr_visible (0x080d0784), bl dispatch_zone_card_display_by_mode (0x080d0818), apply_palette_offset_to_tile_row, write WIN0H/WIN0V/WININ, increment view_state; return 1. state=3 (fade-out): bl tick_duel_field_fadeout_step; on done: clear gFontState+0x0222 bits[4:0], increment view_state; return 1. other: write [gDuelCtx+0x2f4e]=0 (reset), return 0. Returns r0: 1=state_advanced / 0=waiting_or_reset. Constants: DUEL_CTX=0x02020160; VIEW_STATE_OFFSET=0x2f4e; WIN0H=0x04000004; WIN0H_VAL=0x28f0; CARD_PAGE_BUF1=0x0203eeb0; CARD_PAGE_BUF2=0x02029eb0.
```

### after (ASCII)

```text
Tick the card-info detour using gDuelCtx+0x2f4e. State0 waits for field fade-in, opens card info and advances. State1 waits for card info to finish. State2 rebuilds the field and render_zone_card_list_panel, uses should_hide_zone_list_card with dispatch_zone_card_display_by_mode, and restores the window. State3 waits for fade-out and clears the info flags. An invalid state resets to0.
```

## 080d3b6c compare_zone_slot_visibility_pair

- scope: EXTERNAL_R5_RENAME_CLOSURE
- rename: compare_zone_slot_visibility_pair -> compare_zone_slot_visibility_pair
- evidence: asm/17_duelfield_pack_frame.s:14865
- before body: 112B; SHA256 bec2048fcd5296abff8756cf04da1e4333af7f2111edf32b52fdfc28502ecd7d
- after length: 282

### before

```text
Checks visibility relationship of two zone slots and returns a sort key. Called by sort_zone_slots_by_stat_insertion (0x080d403c) and sort_zone_slots_by_stat_quicksort (0x080d4148) as comparator during sort phase. r0, r1 each u16 slot_index (zero-extended via lsls/lsrs #0x10). Calls check_zone_slot_attr_visible for slot_a first; if not visible returns 1 (sort last). Then checks slot_b; if not visible jumps to LAB_080d3be4 returns -1. Both visible: reads card_stats from gDuelCtx (0x02020160) at stride=0x28, looks up compare_table (0x09832604) via ldrh, returns difference as compare key. Side effects: read-only (gDuelCtx + ROM table). Constants: gDuelCtx=0x02020160, card_stats_stride=0x28, compare_table=0x09832604.
```

### after (ASCII)

```text
Compare two u16 zone-record indices. A hidden first card according to should_hide_zone_list_card returns1; a hidden second card returns-1. Otherwise use each record first word and the current language to read u16 keys from0x09832604 and return first-key minus second-key. Read-only.
```

## 080d3bf0 compare_zone_slot_stat_with_type_alt

- scope: EXTERNAL_R5_RENAME_CLOSURE
- rename: compare_zone_slot_stat_with_type_alt -> compare_zone_slot_stat_with_type_alt
- evidence: asm/17_duelfield_pack_frame.s:14935
- before body: 152B; SHA256 7f77621ebc8fdfdfa58c9b5d7f2504e8cb72851d8d08f85a91cc8cb19ea1aede
- after length: 270

### before

```text
Zone slot comparator with card type correction; returns sort key for zone sort pipeline. Called by sort_zone_slots_by_stat_insertion (0x080d403c) and sort_zone_slots_by_stat_quicksort (0x080d4148). Symmetric with compare_zone_slot_card_stat_pair (0x080d3c8c): push {r4-r7, lr}, high-reg save (0x4657/0x464e/0x4645); calls check_zone_slot_attr_visible for each slot; both visible: ldmia batch read 24 bytes card_stats; if r1 (slot_b raw)==0x16 returns -2; if 0x17 returns -3; else computes difference via card_stats_table. Invisible path returns -4 or 0x18. Side effects: read-only (IWRAM gDuelCtx + ROM). Constants: gDuelCtx=0x02020160, card_stats_table=PTR@080d3e9c, card_type_range=[0x16..0x17], slot_stride=0x28.
```

### after (ASCII)

```text
Compare two u16 zone-record indices using keys from record+0x14. For each record, should_hide_zone_list_card replaces the key with-4; otherwise record+4 values0x16/0x17 replace it with-2/-3. Return second-key minus first-key. Stack-local copies only; no external writes.
```

## 080d3c8c compare_zone_slot_card_stat_pair

- scope: EXTERNAL_R5_RENAME_CLOSURE
- rename: compare_zone_slot_card_stat_pair -> compare_zone_slot_card_stat_pair
- evidence: asm/17_duelfield_pack_frame.s:15021
- before body: 152B; SHA256 e3c707463031bb585a8356ae8c20e82e2129778283fbc1ddded5124251f9552c
- after length: 270

### before

```text
Compares card stats of two zone slots (r0, r1 each u16 slot index, zero-extended) and returns a result code. Internal: r8=gDuelCtx, r9=card_stats_table, r10=internal DAT. Main loop 2x (r7=0,1): calls check_zone_slot_attr_visible for each slot; if visible, reads stat word (slot_id*5*8+base) via ldmia batch copy 24 bytes; compares original r1 with 0x16/0x17: 0x16 -> rsbs r0=-2; 0x17 -> rsbs r0=-3; else continue; visibility fail -> rsbs r0=-4. Sibling cluster with FUN_080d3d28 / FUN_080d3dc4; differs only in return code constants (-2/-3 vs -1/-2 vs +9). Side effects: ldmia/stmia batch writes to stack-local (not external). Constants: gDuelCtx=0x02020160, slot_stride=5*8=40, loop_count=2, sentinel_16=0x16, sentinel_17=0x17.
```

### after (ASCII)

```text
Compare two u16 zone-record indices using keys from record+0x18. For each record, should_hide_zone_list_card replaces the key with-4; otherwise record+4 values0x16/0x17 replace it with-2/-3. Return second-key minus first-key. Stack-local copies only; no external writes.
```

## 080d3d28 compare_zone_slot_card_stat_pair_alt

- scope: EXTERNAL_R5_RENAME_CLOSURE
- rename: compare_zone_slot_card_stat_pair_alt -> compare_zone_slot_card_stat_pair_alt
- evidence: asm/17_duelfield_pack_frame.s:15107
- before body: 152B; SHA256 8946cbf5f039bd55adbc5ac3b3d9983c07f6ade99992b94448e1731dc670c6a6
- after length: 270

### before

```text
Alt variant of compare_zone_slot_card_stat_pair (0x080d3c8c). Fully symmetric structure: zero-extends r0/r1, loops 2x calling check_zone_slot_attr_visible, ldmia/stmia batch 24 bytes, compares r1 with 0x16/0x17. Difference: uses different DAT constants (DAT_080d3d64=0x02020160) and different result code assignments: r1==0x16 -> rsbs r0=-1; r1==0x17 -> rsbs r0=-2 (vs 0x080d3c8c which returns -2/-3). Invisible path returns -4 identically. One of the three-member sibling cluster. Side effects: stack-local temporaries only, no external EWRAM/VRAM. Constants: same as compare_zone_slot_card_stat_pair.
```

### after (ASCII)

```text
Compare two u16 zone-record indices using keys from record+0x10. For each record, should_hide_zone_list_card replaces the key with-4; otherwise record+4 values0x16/0x17 replace it with-1/-2. Return second-key minus first-key. Stack-local copies only; no external writes.
```

## Instruction EOL

- 080c7b8c owner=0x080c7af8
- before: Display modes1,2: call render_jp_two_line_text_to_bg_vram.
- after: Display modes1,2: call render_yes_no_choice_text_tiles.
- source: asm/16_duelfield_zone.s:13705
