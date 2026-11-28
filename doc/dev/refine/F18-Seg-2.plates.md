# F18-Seg-2 Plates

日期: 2026-11-28. 36PLATE+12instruction EOL+1外源EOL; 加102word EOL共151. Native ABI/body/Function ID保持,签名仅文档. 旧17全部字段保持.

## 080d6d30 tick_pack_card_detail_page_setup

范围: OWNED_SEG2.

文档签名: `u32 tick_pack_card_detail_page_setup(void);`.

### Before

```text
After the card-info subpage reports completion, rebuild the opened-pack scene BG and nearby descriptor groups. Restore pack/card-name and owned-count BG rows, palettes, AOB content and labels; load outline resources and choose layout2 at the selected card position. Set scene step18 and return1; return0 while the subpage remains active.
```

### After (ASCII)

```text
Restore the opened-pack scene after the card-info subpage returns1. Rebuild BG and three nearby descriptor groups, restore banner palettes, text, AOB and outline resources. Position outline layout2 at the selected card, select display step18 and return1; return0 while the subpage remains active.
```

## 080d6f28 init_pack_card_detail_blend_regs

范围: OWNED_SEG2.

文档签名: `u32 init_pack_card_detail_blend_regs(void);`.

### Before

```text
Install the pack card-detail blend/window register preset. Draw highlight, spin, render_pack_card_outline_obj(1) and card-slot OAM, then set scene step13 and return1. This initializer writes register values and scene state; it does not advance the outline interpolation.
```

### After (ASCII)

```text
Install the detail-screen blend/window preset: BLDCNT=0x2da, BLDY=4, BLDALPHA=16 and DISPCNT=0x7f00. Draw action labels, outline and card-slot OAM, and update the NEW-badge palette through the count0 call. Select display step13 and return1.
```

## 080d6fbc tick_pack_slot_selection_list_setup

范围: OWNED_SEG2.

文档签名: `u32 tick_pack_slot_selection_list_setup(void);`.

### Before

```text
拆包场景卡片选择列表初始化帧驱动. 从 pack_ui_state+0xc+0x6 帧计数器递减; 若仍 >0 返回 0 继续等待. 当计数器归零时: 清 gPrng+0xba*2=0x174 halfword 的 bit9 (AND 0xfdff), 调 build_pack_slot_selection_list 建立卡片选择列表; 写 [+0x2]=0 (重置索引), 清 pack_ui_state+0x724 低 2 bit (AND ~0x3), 返回 1. 此为拆包选卡 UI 进入选择状态前的一次性初始化步骤.
```

### After (ASCII)

```text
Decrement the signed scene counter. Return0 while the decremented halfword is positive. Otherwise clear BG1-enable bit9 in the gPrng display shadow, build the slot-selection list, clear the page-mode halfword and the low2 scene-flag bits, and return1.
```

## 080d7014 tick_pack_card_info_step

范围: OWNED_SEG2.

文档签名: `u32 tick_pack_card_info_step(void);`.

### Before

```text
Dispatch pack_card_display_step_callbacks using the u16 scene step at pack_ui_state+0x10. A NULL callback returns1 immediately. A nonzero callback result increments the scene step; active callbacks return0 from this dispatcher. When the resulting step is nonzero, copy the shared scroll Y to gPrng+0x1ea. No local table-index bounds check is applied.
```

### After (ASCII)

```text
Dispatch pack_card_display_step_callbacks by the u16 display step at pack_ui_state+0x10. NULL returns1; a non-NULL callback returns0 from this driver, after incrementing the current step when its result is nonzero. If the resulting step is nonzero, copy scene scroll Y to gPrng+0x1ea. There is no local index bound check.
```

## 080d7064 init_pack_card_info_bg_and_vram

范围: OWNED_SEG2.

文档签名: `void init_pack_card_info_bg_and_vram(void);`.

### Before

```text
pack card info subpage init: sets BG control registers and zero-fills all VRAM regions. Writes BG0CNT=0x1c00, BG1CNT=0x1d0d, BG2CNT=0x1e8a. Calls zero_fill_halfword_wrapper to clear 6 VRAM regions: 0x06000000 (0x4000 HW), 0x0600e000 (0x800 HW), 0x0600d000 (0x1000 HW), 0x0600e800 (0x800 HW), 0x06008000 (0x1000 HW), 0x0600f000 (0x800 HW). Calls reset_all_bg_scroll_regs_and_shadows. Called by pack_banner_080d733c on entering card info subpage; zero-parameter pure side-effect function.

Constants:
- BG0CNT = 0x04000008
- BG0CNT_VAL = 0x1c00 (charblock 7, 256x256, 4bpp)
- BG1CNT_VAL = 0x1d0d, BG2CNT_VAL = 0x1e8a
- VRAM_TILEMAP = 0x06000000, VRAM_BG2 = 0x0600e000
- VRAM_BG_CHAR_A = 0x0600d000, VRAM_BG3 = 0x0600e800
- VRAM_BG_CHAR_B = 0x06008000, VRAM_BG_CHAR_C = 0x0600f000
```

### After (ASCII)

```text
Set BG0CNT=0x1c00, BG1CNT=0x1d0d and BG2CNT=0x1e8a. Clear byte spans0x4000 at06000000,0x800 at0600e000,0x1000 at0600d000,0x800 at0600e800,0x1000 at06008000 and0x800 at0600f000. Reset all BG scroll registers and shadows. The zero-fill helper takes byte counts.
```

## 080d70e0 get_pack_info_control_outline_x

范围: OWNED_SEG2.

文档签名: `u32 get_pack_info_control_outline_x(u32 index);`.

### Before

```text
Maps pack card slot index r0 to screen Y pixel coordinate. r0==0 or r0==2/3: returns 0x28 (40 px, top row); r0==1: returns 0x78 (120 px, bottom row). No push/pop, pure combinational leaf function. Called by pack card info page when computing OAM sprite Y coordinate.

Constants:
- Y_TOP_ROW = 0x28 (40 px, top card slot row)
- Y_BOTTOM_ROW = 0x78 (120 px, bottom card slot row)
```

### After (ASCII)

```text
Return screen X120 for r0==1 and40 for every other input. Used as the X target for the control-row outline layouts by the pack-info input callers.
```

## 080d70f0 load_pack_card_info_tiles_and_palette

范围: OWNED_SEG2.

文档签名: `void load_pack_card_info_tiles_and_palette(void);`.

### Before

```text
Loads pack card info subpage BG tile graphics and palette, using the second data set from the shared ROM GFX tables (offset +0x8 vs main page +0xc). First zero_fill_halfword_wrapper clears 0x0600d000 (0x1000 HW); reads huffman-compressed tile ptr from ROM 0x09cce2b0+8, decompresses to 0x0600d000; reads from 0x09cce2d0+8, decompresses to 0x0600e800; DMA-copies 0x09cce2c0+8 palette (32 bytes) to 0x050001a0. Called immediately after init_pack_card_info_bg_and_vram on entering card info subpage.

Constants:
- ROM_GFX_TABLE_A = 0x09cce2b0 (pack GFX data table A, +0x8 = info page tile ptr)
- ROM_GFX_TABLE_B = 0x09cce2d0 (pack GFX data table B)
- ROM_PAL_TABLE = 0x09cce2c0 (pack palette table)
- VRAM_CLEAR = 0x0600d000 (cleared then written)
- VRAM_TILE_A = 0x0600d000, VRAM_TILE_B = 0x0600e800 (huffman decomp targets)
- BG_PAL_DST = 0x050001a0
- PAL_SIZE = 0x20 (32 bytes)
- TABLE_OFFSET = 0x8 (info page data offset in ROM table, vs main page +0xc)
```

### After (ASCII)

```text
Clear0x1000 bytes at0600d000. Select entry2 of the shared tile/map/palette pointer tables, LZ77-decompress tiles to0600d000 and map data to0600e800, and copy32 palette bytes to BG bank13. The historical bios_huff_uncomp symbol invokes SWI0x12; the input headers are0x10.
```

## 080d713c render_pack_info_label_sprites_and_palette

范围: OWNED_SEG2.

文档签名: `void render_pack_info_label_sprites_and_palette(void);`.

### Before

```text
Called during pack card info page initialization by two callers (0x080d733c contains init_pack_card_info_bg_and_vram; 0x080d7f3c contains tick_overlay_animation_step/init_pack_scroll_animation). Calls render_pack_label_str13f1_to_bg_vram(0x140) to render the first label string to BG VRAM; calls render_pack_label_str1390_to_bg_vram(0x180) to render the second label string; finally calls copy_pack_card_palette_to_obj_pal(0xb) to copy the card palette to OBJ palette slot 11.

Constants:
- LABEL_VRAM_OFFSET_0 = 0xa0<<1 = 0x140 (first label render offset)
- LABEL_VRAM_OFFSET_1 = 0x140+0x40 = 0x180 (second label render offset)
- OBJ_PAL_SLOT = 0xb (palette slot for copy_pack_card_palette_to_obj_pal)
```

### After (ASCII)

```text
Render localized Exchange and Return labels into OBJ tiles0x140 and0x180 through their text helpers, then copy the shared label palette to OBJ bank11. These tiles are used by render_pack_info_exchange_return_labels_oam.
```

## 080d715c render_pack_info_total_dp_bg_text

范围: OWNED_SEG2.

文档签名: `void render_pack_info_total_dp_bg_text(u32 buffer_selector);`.

### Before

```text
Renders pack card stat byte sprite to the info page OBJ VRAM slot selected by player_id. r0=player_id (0 or 1). If r0==0 uses base 0x06000000 (movs r4,#0xc0; lsls r4,#0x13); else loads DAT_080d7180=0x06000680. Computes dest = base+0x240. Calls zero_fill_pack_info_obj_vram(dest) then render_pack_card_stat_byte_to_sprite(dest). Called by pack info page frame drivers.

Constants:
- VRAM_BASE_PLAYER0 = 0x06000000 (movs r4,#0xc0; lsls r4,r4,#0x13)
- VRAM_BASE_PLAYER1 = 0x06000680 (DAT_080d7180)
- VRAM_OFFSET = 0x240 (movs r0,#0x90; lsls r0,r0,#2 -> 0x90<<2=0x240)

Inputs: r0=u32 player_id (0 or 1; selects VRAM base)
Returns: void (pop{r0}+bx r0 Sub-case F)
Side effects: [OBJ VRAM base+0x240 via zero_fill_pack_info_obj_vram] clears stat sprite area; [OBJ VRAM base+0x240 via render_pack_card_stat_byte_to_sprite] writes stat sprite tiles
```

### After (ASCII)

```text
Select BG text base06000000 when r0==0 or06000680 otherwise, then add0x240. Clear0x440 bytes and render the localized Total prefix, formatted scene+0xc value and DP suffix through render_pack_card_stat_byte_to_sprite. The input selects a text buffer, not a player.
```

## 080d7184 fill_pack_info_card_tiles

范围: OWNED_SEG2.

文档签名: `void fill_pack_info_card_tiles(u32 column, u32 row);`.

### Before

```text
Fills tile IDs for a card image region in pack card info subpage BG tilemap (0x0600f000). Uses r0 (col) and r1 (row_group) to compute offset: (r1*32+r0)*2 bytes. Tile IDs start at 1 and increment consecutively, writing a 4-column x 8-row rectangle (row stride 0x40 bytes to next tilemap row). Used to fill the card image tile area when displaying a card in the info page.

Constants:
- TILEMAP_BASE = 0x0600f000 (card-info subpage BG tilemap)
- COLS = 4 (columns per block [0..3])
- ROWS = 8 (rows per block [0..7])
- INITIAL_TILE_ID = 1 (set by movs r3,#0x1 at entry)
- TILEMAP_ROW_STRIDE = 0x40 (row stride = 32 tiles * 2 bytes)
```

### After (ASCII)

```text
Write tile IDs1..32 as a4-column by8-row rectangle at card_display_frame_bg_map+2*(32*r1+r0). Each call starts from tile1 and advances destination rows by64 bytes. Used to populate the ten initial card-image map slots.
```

## 080d71bc fill_pack_info_total_dp_bg_map

范围: OWNED_SEG2.

文档签名: `void fill_pack_info_total_dp_bg_map(u32 clear_mode, u32 buffer_selector);`.

### Before

```text
Fills the pack info page card name OBJ VRAM tile ID region. r0=slot_idx [0..1], r1=player_id [0..1]. Selects tile_start: player_id==0->0x12, player_id!=0->0x46. If slot_idx==1 calls fill_pack_obj_tile_row_17col_leaf(dest, 0xf); else calls fill_pack_obj_tile_region_17col(dest, tile_start, 0xf). dest = 0x0600e000+0x404. Called by pack info page frame drivers.

Constants:
- OBJ_VRAM_BASE = 0x0600e000 (DAT_080d71d8)
- TILE_REGION_OFFSET = 0x404 (DAT_080d71dc)
- TILE_COUNT = 0xf (movs r2,#0xf)
- TILE_START_P0 = 0x12 (player_id==0)
- TILE_START_P1 = 0x46 (player_id!=0)

Inputs: r0=u32 slot_idx [0..1]; r1=u32 player_id [0..1]
Returns: void (pop{r0}+bx r0 Sub-case F)
Side effects: [OBJ VRAM 0x0600e000+0x404 via fill_pack_obj_tile_row_17col_leaf or fill_pack_obj_tile_region_17col] writes card name tile ID sequence
```

### After (ASCII)

```text
Update the total-DP text map at BG screenblock28+0x404. If r0==1, fill two rows of17 entries with0xf000. Otherwise write sequential tile IDs starting18 when r1==0 or70 otherwise, with palette bank15. Both helpers advance map rows by64 bytes.
```

## 080d71f4 write_pack_card_obj_attr_by_affine_toggle

范围: OWNED_SEG2.

文档签名: `void write_pack_card_obj_attr_by_affine_toggle(u32 packed_xy, u32 tile_attributes_field, u32 scale_q8);`.

### Before

```text
Writes pack card sprite OAM attributes, dispatching to different write paths based on r2 (affine_param). Extracts coordinates from packed_xy (r0 high16=y_raw, low16=x_raw) and adjusts (x-=0x10, y-=0x20) to align to card sprite reference point. Entry `adds r3,r2,#0` transfers r2 to r3 for comparison. If r2==0x100 (OAM_AFFINE_BIT standard mode): calls write_oam_entry_with_tile_inc(packed_xy_adj, r1, OAM_BASE). Otherwise (rotation-scaling mode, r2 contains rotation param): shifts r3 left 0x10 and calls write_pack_obj_attr_by_dir_stacked.

Constants:
- X_ADJUST = 0x10 (x coordinate reference offset subtracted, 16 px)
- Y_ADJUST = 0x20 (y coordinate reference offset subtracted, 32 px)
- OAM_AFFINE_BIT = 0x100 (OAM_ROT_SCALE_FLAG; r2==0x100 -> standard non-affine path)
- OAM_BASE = 0x000080c0 (pack OAM shadow base)
```

### After (ASCII)

```text
Subtract16 from packed X and32 from packed Y. With r2==0x100, emit a normal32x64 OBJ; otherwise emit its affine variant with Q8 scale r2 and angle0. Both paths use packed shape/size0x80c0 and tile attributes(r1&0x3f)<<10. r1 is an attribute field, not an address.
```

## 080d7244 render_pack_info_exchange_return_labels_oam

范围: OWNED_SEG2.

文档签名: `void render_pack_info_exchange_return_labels_oam(u32 priority);`.

### Before

```text
Renders card highlight box sprite (two OAM entries) on the pack info page. r0=card_slot [0..3]. Loads fixed OAM params r5=0x0002000d, first sprite attr0=0x00900044, second attr0=0x0090fff4. Sets color attr r4=0x000b0000 (movs r4,#0xb0; lsls r4,r4,#0xc -> 0xb0<<12=0xb0000; python: 0xb0<<0xc==0xb0000). Computes y_base=0x140 (0xa0<<1). Calls render_overlay_oam_sprite_tiled twice (second with y+0x40). Called by pack info page frame drivers.

Constants:
- OAM_PARAMS = 0x0002000d (DAT_080d7280)
- SPRITE_ATTR0_A = 0x00900044 (DAT_080d727c)
- SPRITE_ATTR0_B = 0x0090fff4 (DAT_080d7284)
- COLOR_ATTR = 0x000b0000 (movs r4,#0xb0; lsls r4,r4,#0xc -> 0xb0<<12 = 0xb0000; python: 0xb0<<0xc == 0xb0000)

Inputs: r0=u32 card_slot [0..3]
Returns: void (pop{r0}+bx r0 Sub-case F)
Side effects: [OAM shadow via render_overlay_oam_sprite_tiled x2] writes info page highlight box OAM entries
```

### After (ASCII)

```text
Draw localized Exchange and Return action-label strips using OBJ tiles0x140/0x180 and palette bank11. Each strip is13x2 tiles at Y144, with X68 and-12 respectively. Clamp r0 to0..3 and pass it as OAM priority to the tiled writer.
```

## 080d7288 render_pack_info_card_presence_sprites

范围: OWNED_SEG2.

文档签名: `void render_pack_info_card_presence_sprites(u32 priority);`.

### Before

```text
Renders pack card info page card presence indicator sprites based on a presence bitfield. r0=card_slot [0..3]. Loads presence bitfield r6 from pack_ui_state+0xc at dynamic address r1+slot_row*32+0x58 where slot_row = ldrh r3,[r1,#0x32]. Tile attr r7 = 0xc00c|(card_slot<<10). Loops r5=0..9: if bit0 of r6 set, computes (r5%5, r5/5) -> OAM coords, calls write_oam_entry_from_packed_args; shifts r6 right. Called by pack info page frame drivers.

Constants:
- pack_ui_state = 0x03005850 (DAT_080d72f0)
- STRUCT_LDRH_OFFSET = 0x32 (ldrh r3,[r1,#0x32] -> r3 = slot_row halfword at r1+0x32)
- PRESENCE_FIELD_OFFSET = 0x58 (ldr r6,[r0,#0x58] -> r0 = r1+r3*32; presence bitfield at r1+slot_row*32+0x58, runtime dynamic address)
- OAM_ATTR_BASE = 0xc00c (DAT_080d72f4)
- LOOP_COUNT = 10 (cmp r5,#9; bls -> 0..9)
- TILE_COL_MOD = 5 (get_bios_div_remainder(r5,5) -> col)
- Y_START = 0x10 (adds r0,#0x10)
- X_STRIDE = 0x18 (lsls r4,r0,#3)

Inputs: r0=u32 card_slot [0..3]
Returns: void (pop{r0}+bx r0 Sub-case F)
Side effects: [OAM shadow via write_oam_entry_from_packed_args] writes up to 10 presence indicator sprite OAM entries
```

### After (ASCII)

```text
Draw the OK marker for each set bit among the low10 bits of the selected record bitmap. Use OBJ tile12,palette bank12 and min(r0,3) as priority. Marker i is at X24+40*(i%5),Y16+64*(i/5). The bitmap is scene+0x58+32*u16(scene+0x32).
```

## 080d72f8 init_pack_card_info_overlay_and_selection_cache

范围: OWNED_SEG2.

文档签名: `u32 init_pack_card_info_overlay_and_selection_cache(void);`.

### Before

```text
Called by the state machine when the pack card info page enters its display phase, to initialize the card info overlay struct and cache the current selected card data pointer. Clears pack_ui_state[+0x18] and [+0x1a] (scroll positions), then calls init_overlay_struct_and_palette with EWRAM address 0x0200af20 (mode=6, color_count=15) to initialize the overlay palette and struct. Finally reads the card data pointer from the currently selected card slot at offset +0x14 and writes it to pack_ui_state[+0x34] for use by subsequent frame render functions.

Constants:
- SCROLL_POS_0 = +0x18 (strh 0,[r5,#0x18])
- SCROLL_POS_1 = +0x1a (strh 0,[r5,#0x1a])
- OVERLAY_EWRAM = 0x0200af20 (DAT_080d7338)
- OVERLAY_BUF_SIZE = 0x80<<2 = 0x200 (overlay color buffer size)
- OVERLAY_MODE = 6
- OVERLAY_COLOR_COUNT = 0xf
- STRUCT_STRIDE = 0x20 (per slot, lsls r1,#5)
- CARD_PTR_OFFSET = 0x14 (ldr r0,[r4,#0x14])
- CARD_PTR_CACHE = +0x34 (str r0,[r5,#0x34])
- SLOT_ARRAY_OFFSET = 0xda<<3 = 0x6d0 (r0 += 0x6d0 for overlay target)
- SLOT_INDEX_FIELD = +0x32 (ldrh r1,[r5,#0x32] current slot index)
```

### After (ASCII)

```text
Clear the two selection-coordinate halfwords. Initialize the overlay at pack_ui_state+0x6d0 using gFsDecompBuf,tilebase0x200,palette bank15 and flags6. Cache the selected record selection bitmap from record+0x14 at scene+0x34 and return1; the cached word is not a card pointer.
```

## 080d733c init_pack_card_info_detail_screen

范围: OWNED_SEG2.

文档签名: `u32 init_pack_card_info_detail_screen(void);`.

### Before

```text
Initialize the selected pack card-info detail screen. Configure BG resources, load outline tiles/palette and label graphics, clear character/map areas, copy the selected pack banner and populate ten 4x8 card tile-map slots. Clear scene synchronization flags; advance the scene step when the selected descriptor flag requests it. Return1.
```

### After (ASCII)

```text
Initialize the selected pack info screen. Configure BG resources, load outline/OK-marker/label graphics and palettes, clear byte-counted character/map areas and copy the selected pack banner. Populate ten4x8 card tile-map slots. Clear scene synchronization flags; set display step2 when the record flag requests it. Return1.
```

## 080d7458 tick_pack_card_reveal_animation

范围: OWNED_SEG2.

文档签名: `u32 tick_pack_card_reveal_animation(void);`.

### Before

```text
Drives the pack card flip-reveal animation frame. Loads pack_ui_state+0x724 as card_state ptr. If INIT_BIT (bit1 of byte[0]) not set: sets DISPCNT|=OBJ_ENABLE_BIT (0x1000), writes counter=0x25 to [+0x6], sets INIT_BIT. Decrements counter [+0x6]. Loops r7 from 9 down to 0: computes frame delta; if delta<=0 calls write_pack_card_obj_attr_by_affine_toggle with no rotation; if 0<delta<=10 calls with affine rotation params; if delta==10 calls sync_state_and_init_sprite(4). After loop: if counter < 0 clears OBJ and clears INIT_BIT. Called via indirect dispatch table 0x080d8504.

Constants:
- pack_ui_state = 0x03005850 (DAT_080d74e4)
- CARD_STATE_OFFSET = 0x724 (DAT_080d74e8)
- INIT_BIT = 0x2 (bit1 of byte[0])
- DISPCNT = 0x04000000 (movs r2,#0x80; lsls r2,#0x13)
- OBJ_ENABLE_BIT = 0x1000 (movs r0,#0x80; lsls r0,#5)
- COUNTER_INIT = 0x25
- LOOP_START = 9
- ANIM_THRESHOLD_A = 0
- ANIM_THRESHOLD_B = 10
- SYNC_STATE_PARAM = 4

Inputs: none (entry: ldr r0, pack_ui_state)
Returns: void (Sub-case E: pop{r1}+bx r1; r0 in epilogue = mov r0,r9 = 0 fixed by entry movs r2,#0; mov r9,r2; dispatch callers ignore return value)
Side effects: DISPCNT|=0x1000 (first call only); [pack_ui_state+0x724+0x6] counter-=1, init=0x25; byte[0]|=0x2; [OAM shadow via write_pack_card_obj_attr_by_affine_toggle]; [pack state via sync_state_and_init_sprite(4)]
```

### After (ASCII)

```text
Initialize once with DISPCNT OBJ-enable bit12 and counter37. After decrementing, process cards9..0 with staggered delta=counter-3*(9-i): draw normally for delta<=0, draw affine using coefficient256-floor(128*delta/10) for1..10, and emit sync feedback at10. A negative counter ORs DISPCNT bit10, clears the initialization flag and returns1; otherwise return0.
```

## 080d7578 init_pack_card_info_display_state

范围: OWNED_SEG2.

文档签名: `u32 init_pack_card_info_display_state(void);`.

### Before

```text
Initialize the pack-card info display phase: draw the pack counter and label sequence, clear current selection/scroll state, render the initial stat/name rows and set the outline position for the first slot. Install the appropriate BG priorities and blend preset, initialize the fade counter to20, and return1.
```

### After (ASCII)

```text
Render the current DP balance and select its BG map. Clear the total-DP buffer selector, render its initial text/map, clear the grid coordinates and position the first outline. Install BG priorities according to the selected record flag, BLDCNT=0x1748 and BLDALPHA=16. Set the signed counter to20 and return1.
```

## 080d76b4 tick_pack_card_info_fade_and_bg_mode

范围: OWNED_SEG2.

文档签名: `u32 tick_pack_card_info_fade_and_bg_mode(void);`.

### Before

```text
Called each frame during the pack card info page fade-in phase by the frame-driven state machine. First writes BLDALPHA to fully transparent (0x1f00, eva=0, evb=31) to begin fade-in; decrements pack_ui_state[+0x6] timer; if the timer is in (0..0x13] linearly computes BLDALPHA blend coefficient via bios_div and writes it; when the timer reaches 0, switches BG mode (BG0/BG1/BG1CNT+2/+3), sets BLDCNT to 0x3f3f and BLDALPHA to 0x1010, sets card slot [+0x1c] bit1; finally calls render_pack_info_card_presence_sprites and render_pack_info_card_highlight_sprite to update card presence/highlight sprites. Returns 0 (timer still counting) or 1 (switch complete; Sub-case E).

Constants:
- BLDALPHA_INIT = 0xf8<<5 = 0x1f00 (fully transparent: evb=0x1f, eva=0)
- FADE_TIMER_MAX = 0x14 (movs r0,#0x14)
- FADE_THRESHOLD = 0x13 (cmp r0,#0x13; linear fade when <=0x13)
- BLDCNT_FINAL = 0x3f3f (DAT_080d77a8)
- BLDALPHA_FINAL = 0x1010 (DAT_080d77ac, eva=0x10, evb=0x10)
- BG0CNT = 0x04000008, BG1CNT = 0x0400000a, BLDCNT = 0x04000050, BLDALPHA = 0x04000052
- CARD_FLAG_BIT = 0x2 (bit1 in slot[+0x1c])
```

### After (ASCII)

```text
Write DISPCNT=0x1f00, decrement and clamp the signed counter to0..20. A positive counter writes complementary BLDALPHA coefficients based on floor(16*counter/20). At zero install BG0/1/2/3 priorities0/1/2/3, BLDCNT=0x3f3f, BLDALPHA=0x1010, set the record flag and return1; otherwise return0. Draw OK markers and Exchange/Return labels with priorities chosen by counter>1.
```

## 080d77c4 tick_pack_info_card_scroll_input

范围: OWNED_SEG2.

文档签名: `u32 tick_pack_info_card_scroll_input(void);`.

### Before

```text
Handle pack-card info navigation/confirmation keys. Move the selected card or control row, initialize outline-position interpolation and choose the following scene step, with synchronization feedback and boundary guards. Always draw render_pack_card_outline_obj(0), presence sprites and the info highlight. Return whether an input transition was accepted.
```

### After (ASCII)

```text
Handle B,A,Right,Left,Up,Down and R input for the two-row five-column card grid and control row. Update focus, initialize outline interpolation, select scene steps and issue synchronization feedback, with boundary-feedback flag guards. Always draw the outline, OK markers and Exchange/Return labels. Return1 only when an input transition is accepted.
```

## 080d7c88 tick_pack_info_card_scroll_step

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_info_card_scroll_step(void);`.

### Before

```text
Tick the pack-info outline interpolation. Once complete, select layout1 for control row2 or layout0 otherwise and return to step4. Draw render_pack_card_outline_obj(0), presence sprites and the info highlight each frame. Return the interpolation completion flag.
```

### After (ASCII)

```text
Tick the pack-info outline interpolation. Once complete, select layout1 for control row2 or layout0 otherwise and return to step4. Draw render_pack_card_outline_obj(0), presence sprites and the Exchange/Return action labels each frame. Return the interpolation completion flag.
```

## 080d7cd8 tick_pack_info_card_select_toggle

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_info_card_select_toggle(void);`.

### Before

```text
Toggle the focused pack-info card selection with count updates and a purchase-limit check. The normal toggle path alternates stat/name buffers, draws outline/presence/highlight, sets step4 and returns1. If the limit is full, move focus to the control row, choose outline layout1, finish the position interpolation inline and set step10; this branch bypasses the normal refresh/OAM path.
```

### After (ASCII)

```text
Toggle the focused pack-info card selection with count updates and a purchase-limit check. The normal toggle path alternates total-DP buffers, draws outline/OK markers/action labels, sets step4 and returns1. If the limit is full, move focus to the control row, choose outline layout1, finish the position interpolation inline and set step10; this branch bypasses the normal refresh/OAM path.
```

## 080d7dbc tick_pack_card_info_selection_input

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_selection_input(void);`.

### Before

```text
Update pack-info selected bits and counts, removing existing selections or adding permitted ones. The normal path refreshes stat/name buffers, draws render_pack_card_outline_obj(0), presence/highlight and sets step4. A purchase-limit failure instead moves focus to the control row with layout1, finishes interpolation inline and sets step10, bypassing the normal refresh/OAM path. Return1.
```

### After (ASCII)

```text
Update pack-info selected bits and counts, removing existing selections or adding permitted ones. The normal path refreshes total-DP buffers, draws render_pack_card_outline_obj(0), OK markers/action labels and sets step4. A purchase-limit failure instead moves focus to the control row with layout1, finishes interpolation inline and sets step10, bypassing the normal refresh/OAM path. Return1.
```

## 080d7ef4 tick_pack_card_info_label_vram

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_label_vram(void);`.

### Before

```text
Render the pack-info selection label into its BG buffers. Choose step9 and reset focus when the label helper returns1; otherwise choose step10. Draw render_pack_card_outline_obj(0), presence sprites and the info highlight, then return1.
```

### After (ASCII)

```text
Render the pack-info selection label into its BG buffers. Choose step9 and reset focus when the label helper returns1; otherwise choose step10. Draw render_pack_card_outline_obj(0), presence sprites and the Exchange/Return action labels, then return1.
```

## 080d7f3c tick_pack_card_info_input_with_scroll

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_input_with_scroll(void);`.

### Before

```text
Handle pack-info control-row input while ticking the overlay. Change focus, initialize outline interpolation or choose the next control step according to key bits and current selection. Issue synchronization feedback and maintain scene flags. Draw render_pack_card_outline_obj(0), presence and highlight each frame; return the input-transition flag.
```

### After (ASCII)

```text
Handle pack-info control-row input while ticking the overlay. Change focus, initialize outline interpolation or choose the next control step according to key bits and current selection. Issue synchronization feedback and maintain scene flags. Draw render_pack_card_outline_obj(0), presence and Exchange/Return action labels each frame; return the input-transition flag.
```

## 080d80d4 tick_pack_card_info_overlay_scroll

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_overlay_scroll(void);`.

### Before

```text
Called during the pack card info page display phase by the frame driver to advance the overlay animation and perform a one-time scroll reset after animation completes. Calls tick_overlay_animation_step(1) to advance the overlay animation; if the animation completes this frame (returns 1), reads the current selected pack slot screen Y coordinate, calls init_pack_scroll_animation to initialize scroll to the target position (r1=0x98, r2=1), then loops blocking on tick_pack_scroll_interp_step until scroll completes, and writes pack_ui_state[+0x10]=4 to advance the state machine. Each frame calls render_pack_info_card_presence_sprites(0) and render_pack_info_card_highlight_sprite(1). Returns the result of tick_overlay_animation_step (0=animating, 1=complete; Sub-case E).

Constants:
- pack_ui_state base = 0x03005850
- SCROLL_TARGET_Y = 0x98 (movs r1,#0x98)
- SCROLL_MODE = 1 (movs r2,#0x1)
- NEXT_STATE = 4 (strh r0,[r1,#0x10] = 4)
```

### After (ASCII)

```text
Tick the overlay with argument1. On completion, start outline interpolation to X=get_pack_info_control_outline_x(selection),Y152 for1 frame, finish it inline and set display step4. Draw OK markers at priority0 and Exchange/Return action labels at priority1. Return the overlay completion result.
```

## 080d811c tick_pack_card_info_confirm_input

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_confirm_input(void);`.

### Before

```text
Handle the pack-info confirm key. On acceptance, issue synchronization feedback, advance the scene step and return1; otherwise return0. Always tick the overlay and draw render_pack_card_outline_obj(0), presence sprites and the info highlight.
```

### After (ASCII)

```text
Handle the pack-info confirm key. On acceptance, issue synchronization feedback, advance the scene step and return1; otherwise return0. Always tick the overlay and draw render_pack_card_outline_obj(0), presence sprites and the Exchange/Return action labels.
```

## 080d8178 tick_pack_card_info_scroll_interp

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_scroll_interp(void);`.

### Before

```text
Tick pack-info outline-position interpolation while maintaining the overlay and drawing render_pack_card_outline_obj(0), presence sprites and highlight. When interpolation completes, advance the scene to its following input step. Return the interpolation completion flag.
```

### After (ASCII)

```text
Tick pack-info outline-position interpolation while maintaining the overlay and drawing render_pack_card_outline_obj(0), presence sprites and Exchange/Return action labels. When interpolation completes, advance the scene to its following input step. Return the interpolation completion flag.
```

## 080d81b0 tick_pack_card_info_fadein_bg_a

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_fadein_bg_a(void);`.

### Before

```text
Tick pack-info BG fade variant A. Initialize a10-frame blend preset once and decrement the signed counter. Positive values interpolate alpha; nonpositive values install final BG/blend/display registers. Only a negative counter completes the phase: set page mode0, restore saved focus, select step15 and return1. Always draw outline priority1, presence and highlight; no text buffer is rendered here.
```

### After (ASCII)

```text
Tick pack-info BG fade variant A. Initialize a10-frame blend preset once and decrement the signed counter. Positive values interpolate alpha; nonpositive values install final BG/blend/display registers. Only a negative counter completes the phase: set page mode0, restore saved focus, select step15 and return1. Always draw outline priority1, presence and Exchange/Return action labels; no text buffer is rendered here.
```

## 080d8330 tick_pack_card_info_fadein_bg_b

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_info_fadein_bg_b(void);`.

### Before

```text
Tick pack-info BG fade variant B. Initialize a10-frame blend preset once and decrement the signed counter. Positive values interpolate alpha; nonpositive values install final BG/blend/display registers. Only a negative counter completes the phase: store the selected pack ID at page+0x20, set page mode2, select step15 and return1. Always draw outline priority1, presence and highlight; no text buffer is rendered here.
```

### After (ASCII)

```text
Tick pack-info BG fade variant B. Initialize a10-frame blend preset once and decrement the signed counter. Positive values interpolate alpha; nonpositive values install final BG/blend/display registers. Only a negative counter completes the phase: store the selected pack ID at page+0x20, set page mode2, select step15 and return1. Always draw outline priority1, presence and Exchange/Return action labels; no text buffer is rendered here.
```

## 080d8504 tick_pack_card_select_step

范围: NECESSARY_EXTERNAL_R5.

文档签名: `u32 tick_pack_card_select_step(void);`.

### Before

```text
Pack purchase screen card-select scene frame-step driver. Calls handler from fn-ptr table 0x09e49438 at current step index stored in pack_ui_state+0xc[+0x4] via invoke_r0. If handler returns nonzero, increments step counter. Returns 0 while scene is running, returns 1 when current step completes.

Constants:
- FN_TABLE=0x09e49438 // pack card select step handler fn-ptr table
- pack_ui_state=0x03005850
```

### After (ASCII)

```text
Dispatch pack_card_info_step_callbacks by the u16 display step at pack_ui_state+0x10. A NULL cell returns1 immediately. Otherwise invoke the Thumb callback, increment the current step if its result is nonzero, and return0. The table contains17 callbacks plus NULL; no local index bound check is applied.
```

## 080dc1e8 zero_fill_pack_info_obj_vram

范围: NECESSARY_EXTERNAL_R5.

文档签名: `void zero_fill_pack_info_obj_vram(void *destination);`.

### Before

```text
Zeros pack info page OBJ VRAM large region (0x440 halfwords = 0x880 bytes). Called by caller 0x080d715c when switching pack info page; clears corresponding OBJ VRAM region to remove previous frame residual. Function body: r1=0x88<<3=0x440, bl zero_fill_halfword_wrapper, void return.

Constants:
- FILL_COUNT=0x88<<3=0x440 // halfwords to zero (= 0x880 bytes)
```

### After (ASCII)

```text
Clear0x440 bytes beginning at destination r0 through zero_fill_halfword_wrapper. The helper counts bytes. The pack-info caller supplies one of two BG text destinations, so this operation is not restricted to OBJ VRAM.
```

## 080dc1f8 render_pack_card_stat_byte_to_sprite

范围: NECESSARY_EXTERNAL_R5.

文档签名: `void render_pack_card_stat_byte_to_sprite(void *destination);`.

### Before

```text
Formats pack card stat byte as text and renders it right-aligned to OBJ VRAM sprite line buffer. Called by pack info page (callers game_str_080d715c and game_str_080d90f8) when displaying card stat info. Uses game_str_id=0x13ef for first string row and 0x138f for suffix; reads stat byte from pack_ui_state+0x18, calls format_decimal_byte_to_buf, appends suffix via append_text_to_buf_end, sets up font at x=0x11, renders main and second color layers via text_render_wrapper, then right-aligns at x=0x82-pixel_width with two more renders; finally commit_line_buffer_to_sprite_vram outputs to r10's OBJ VRAM address.

Constants:
- GAME_STR_ID_VALUE=0x13ef // stat value format string ID
- GAME_STR_ID_SUFFIX=0x138f // suffix string ID
- X_OFFSET=0x11 // render start x
- X_RALIGN_BASE=0x82 // right-align base: x = 0x82 - pixel_width
- FONT_IDX=2
```

### After (ASCII)

```text
Render localized Total, the decimal value at scene+0xc, and the DP suffix in a17x2 line buffer. Draw outline/foreground text and right-align the amount at X130 minus measured width. Commit the line buffer to tile destination r0; the pack-info caller uses BG VRAM.
```

## 080dc32c fill_pack_obj_tile_region_17col

范围: NECESSARY_EXTERNAL_R5.

文档签名: `void fill_pack_obj_tile_region_17col(void *destination, u32 first_tile, u32 palette_bank);`.

### Before

```text
Writes 2 rows x 17 cols of halfword tile attributes to pack shop OBJ VRAM. Called by FUN_080d71bc during pack info page OBJ layout init; r0=VRAM dst, r1=base_attr, r2=color_index. Structure symmetric to fill_pack_obj_tile_region_13col but different column count (inner loop cmp #0x10 bls -> 17 cols) and row skip (adds r3,#0x1e).

Constants:
- COLS=17 // inner loop cmp #0x10 bls -> 17 cols [0..16]
- ROWS=2 // outer loop cmp #0x1 bls -> 2 rows [0..1]
- ROW_SKIP=0x1e // row inter-stride bytes
- COLOR_SHIFT=0x1c // palette bank encoding shift
```

### After (ASCII)

```text
Write two rows of17 sequential BG tile-map entries to r0, starting at tile r1 and ORing(r2&15)<<12 as the palette bank. Destination rows are64 bytes apart. Called by fill_pack_info_total_dp_bg_map for total-DP text; this is tile-map data, not OBJ attributes.
```

## 080dc35c fill_pack_obj_tile_row_17col_leaf

范围: NECESSARY_EXTERNAL_R5.

文档签名: `void fill_pack_obj_tile_row_17col_leaf(void *destination, u32 palette_bank);`.

### Before

```text
Writes 2 rows x 17 cols of palette-bank-encoded halfword tile region to specified VRAM address (leaf function, no push/pop). Only caller FUN_080d71bc on pack info page init, r0==1 branch calls this. r1 is encoded via lsls r1,r1,#0x1c; lsrs r1,r1,#0x10, then written as fixed halfword value; r2 at entry is immediately overwritten by movs r2,#0x0 (local row counter, not APCS parameter). Symmetric to fill_pack_obj_tile_region_17col (0x080dc32c).

Constants:
- COLS=17 // inner loop cmp #0x10 bls -> [0..16]
- ROWS=2 // outer loop cmp #0x1 bls -> [0..1]
- ROW_SKIP=0x1e // row inter-stride bytes
```

### After (ASCII)

```text
Fill two rows of17 BG tile-map entries at r0 with(r1&15)<<12. Destination rows are64 bytes apart; no tile index is added. Called by fill_pack_info_total_dp_bg_map for its clear branch. No r2 argument is consumed.
```

## 080dd3a8 init_overlay_struct_and_palette

范围: NECESSARY_EXTERNAL_R5.

文档签名: `void init_overlay_struct_and_palette(void *overlay, void *work_buffer, u32 tile_attr, u32 palette_row, u32 flags);`.

### Before

```text
Initializes a text overlay struct and selects the palette source based on mode_flags.
r0=overlay_ptr (written to gPrng+0x1d0), r1=ewram_ctx_ptr, r2=tile_attr (low 14 bits), r3=tile_row_index [0..15] (written to [overlay+0x4]; all 6 observed callsites pass movs r3,#0xf=15), [sp+0x14]=mode_flags.
Steps: (1) store r0 in gPrng+0x1d0; (2) zero_fill_halfword_wrapper clears 0x28 halfwords of overlay struct; (3) clear [overlay+0x3] bits[7:6], write tile_attr low 14 bits to [overlay+0x2], write tile_row_index to [overlay+0x4], clear [overlay+0x8]; (4) if mode_flags bit0 set: copy from OBJ palette 0x05000200 + tile_row_index*0x20 via copy_overlay_tile_row_to_palette; else copy from ROM table; (5) store ewram_ctx_ptr to [overlay+0x18], call store_ewram_ctx_ptr_and_clear_mode_flags; (6) store mode_flags to [overlay+0x14].
Called by FUN_080d5604 / FUN_080d72f8 / FUN_080d87d0 / FUN_080d9694 and others.

Constants:
- gPrng+0x1d0: global overlay pointer slot (gPrng+0xe8<<1)
- 0x05000200: OBJ palette base + 0x200 (palette source when mode_flags bit0=1)
- 0x00003fff: tile_attr low 14 bits mask (DAT_080dd400)
- 0xffffc000: tile_attr clear mask (DAT_080dd404)
- ZERO_LEN=0x28 // zero_fill_halfword_wrapper clears this many halfwords

Inputs: r0=void* overlay_ptr, r1=void* ewram_ctx_ptr, r2=u16 tile_attr [0..0x3fff], r3=u16 tile_row_index [0..15], [sp+0x14]=u32 mode_flags
Returns: void (pop {r0}; bx r0)
Side effects: [gPrng+0x1d0]:=overlay_ptr; [overlay_ptr+0x0..0x4f] cleared; [overlay_ptr+0x2/0x4/0x8/0x14/0x18] written; [OBJ palette via copy_overlay_tile_row_to_palette]; [via store_ewram_ctx_ptr_and_clear_mode_flags]
```

### After (ASCII)

```text
Install overlay r0 at gPrng+0x1d0 and clear0x28 bytes. Store the low14 tile-attribute bits from r2 and palette row from u16(r3). Snapshot that row from BG PALRAM when the fifth flags argument has bit0 set, otherwise from OBJ PALRAM. Store work-buffer r1 and flags, and configure the text context when r1 is non-NULL. Called by init_pack_card_info_overlay_and_selection_cache.
```

## Instruction EOL

| PC | ASCII after |
|---|---|
| 080d7170 | Clear0x440 bytes in the selected total-DP BG text buffer. |
| 080d71d2 | Clear two17-column BG map rows with palette-bank15 entries. |
| 080d71e8 | Map total-DP text tiles18 or70 in two17-column BG map rows. |
| 080d7262 | Draw Exchange label tiles0x140 at X68,Y144 using palette bank11 and clamped priority. |
| 080d7272 | Draw Return label tiles0x180 at X=-12,Y144 using palette bank11 and clamped priority. |
| 080d731e | Fifth init_overlay_struct_and_palette argument: flags6; palette row is passed separately in r3. |
| 080d7326 | Read the selected record low10-bit selection bitmap at record+0x14. |
| 080d7328 | Cache the selection bitmap at pack_scene_state+0x34. |
| 080d7376 | Load the4x4 OK marker into OBJ tile12 and palette bank12. |
| 080d7552 | Set DISPCNT bit10(BG2 enable); this instruction does not clear OBJ enable. |
| 080d7568 | Return the completion flag held in r9:1 only after the signed counter becomes negative. |
| 080d76c6 | Write0x1f00 to DISPCNT; BLDALPHA is a separate later write. |

## External data EOL

080d8530: Pack-info step table:17 Thumb callbacks plus NULL, indexed by the u16 scene step at pack_ui_state+0x10.
