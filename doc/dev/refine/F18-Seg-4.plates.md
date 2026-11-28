# Refine Plates: F18-Seg-4

> 2026-11-29. 31owned+17necessary external=48PLATE, max469ASCII. 签名仅文档, native ABI/body不改.

## 0x080d8a88 build_pack_card_select_slots_for_pack

Before name: `build_pack_card_select_slots_for_pack`. Evidence: `asm/18_pack_card_info.s:5685`, fullbody SHA256 `6507730a329b26f35cd197607ad35fee81ac0e2f8cecf519d7dfb8cc312f08c7`. Confidence: high.

Signature(doc-only): `u32 build_pack_card_select_slots_for_pack(void);`

```text
Sample one requested pack descriptor from the stream at UI+0x6fc. Use its pack ID and rarity tier to select the special candidate and remaining common cards, appending entries through UI+0x704. Shuffle this pack output with1000 random pair swaps. Advance the descriptor index at UI+0x6fa; once all requests are processed, set display step4. Tick the overlay and return the request-completion flag.
```

## 0x080d8be0 finalize_pack_deal

Before name: `finalize_pack_deal`. Evidence: `asm/18_pack_card_info.s:5870`, fullbody SHA256 `8728ae242a4f09e4296ac67c4ae94e7e5004dcba946464ee962d88d9db1e813c`. Confidence: high.

Signature(doc-only): `u32 finalize_pack_deal(void);`

```text
Commit the sampled pack purchase. Walk requested descriptors and their sampled card entries, increment card inventory and set its new-card flag when entry bit3 is set. Deduct the scene DP total with floor0, update the save checksum and write save data. Reset the reveal index and read cursor to the list base, set the countdown to60 and display step5, tick the overlay and return1.
```

## 0x080d8cc8 tick_pack_deal_countdown

Before name: `tick_pack_deal_countdown`. Evidence: `asm/18_pack_card_info.s:5993`, fullbody SHA256 `837bcf0bb413ad65ecfb7792a7b6c31a22bbe95a8447585333c8ad8a6ac7e76d`. Confidence: high.

Signature(doc-only): `u32 tick_pack_deal_countdown(void);`

```text
Decrement the u16 scene countdown, tick the overlay and return1 only when the decremented low16 bits equal0; then set display step6. Otherwise return0. An initial0 underflows to0xffff and does not complete on that call.
```

## 0x080d8cf8 tick_pack_overlay_fadeout

Before name: `tick_pack_overlay_fadeout`. Evidence: `asm/18_pack_card_info.s:6026`, fullbody SHA256 `231d1ca03d0b7a0745b61f8bb4992851ec780b7811393f0c419fc556a08428b5`. Confidence: high.

Signature(doc-only): `u32 tick_pack_overlay_fadeout(void);`

```text
Tick overlay fade-out mode1. When its result equals1, clear DISPCNT bit12 to disable OBJ, set display step7 and return1. Otherwise return0.
```

## 0x080d8d2c set_pack_card_state_init_flag

Before name: `set_pack_card_state_init_flag`. Evidence: `asm/18_pack_card_info.s:6061`, fullbody SHA256 `ece6bbac63ad17651a19e4d010d3487e2880cb98601d3a67d0c274898dccef70`. Confidence: high.

Signature(doc-only): `u32 set_pack_card_state_init_flag(void);`

```text
Set pack_ui_state+0x0e to3, clear only bit1 of the byte at pack_ui_state+0x724, and return1.
```

## 0x080d8d4c tick_pack_card_reveal_step

Before name: `tick_pack_duel_puzzle_step`. Evidence: `asm/18_pack_card_info.s:6080`, fullbody SHA256 `9811cf25d7b2e7131599d0374875174617951f0c16d6aeeee602873f8aff255a`. Confidence: high.

Signature(doc-only): `u32 tick_pack_card_reveal_step(void);`

```text
Dispatch the nine reveal/deal callbacks plus NULL using the u16 step at pack_ui_state+0x10. Invoke a non-NULL Thumb callback and advance the step when it returns nonzero; return0 on every callback path. Return1 for the NULL terminator. No bounds check is performed.
```

## 0x080d8d84 pack_list_bg_setup

Before name: `pack_list_bg_setup`. Evidence: `asm/18_pack_card_info.s:6113`, fullbody SHA256 `738d35e0a2340e359ce6c9203dec3439590204fedd5c82871d5891536e04afeb`. Confidence: high.

Signature(doc-only): `void pack_list_bg_setup(void);`

```text
Initialize pack-list BG state: BG0CNT=0x1c00 and BG2CNT=0x1e0d. Clear0x4000 BG character bytes,0x800 bytes at screen block28,0x1000 bytes at0x0600d000 and0x800 bytes at screen block30. Reset all four BG scroll register pairs. These destinations are BG memory.
```

## 0x080d8ddc pack_visible_count

Before name: `pack_visible_count`. Evidence: `asm/18_pack_card_info.s:6155`, fullbody SHA256 `6eb9d05b7cef528d606d75b44787bb134d22515955726f56c08071fd3e99bb2e`. Confidence: high.

Signature(doc-only): `u32 pack_visible_count(void);`

```text
Return the number of visible pack entries as clamp((u16 totalEntries)-(u16 pageBase),1,5). Both fields are read from the scene structure at pack_ui_state+0x0c.
```

## 0x080d8df8 compute_pack_slot_scroll_x

Before name: `compute_pack_slot_scroll_x`. Evidence: `asm/18_pack_card_info.s:6181`, fullbody SHA256 `44271e8a8a4c4a1bd1bdb82870f0d1770ae7c0754d697d0e71fd8f3c14073e16`. Confidence: high.

Signature(doc-only): `u32 compute_pack_slot_scroll_x(u32 index);`

```text
Return a visible pack slot X coordinate. Clamp r0 to visibleCount-1. For five entries use Q8 base0x2b00 and step0x9a00/4. Otherwise use step0xba00/(visibleCount+1) and base=step+0x1b00. Return(base+index*step)>>8.
```

## 0x080d8e3c get_pack_list_control_outline_x

Before name: `get_pack_icon_y_by_dir`. Evidence: `asm/18_pack_card_info.s:6222`, fullbody SHA256 `2d82efc6cb8410580a1fa6e614bbe0459a7e102602d939298a45974875c20f61`. Confidence: high.

Signature(doc-only): `u32 get_pack_list_control_outline_x(u32 control_index);`

```text
Return screen X120 when r0==1 and40 for every other input. Callers pass this result as target X to init_pack_scroll_animation, with target Y152; this is not a Y-coordinate helper.
```

## 0x080d8e4c update_pack_slot_scroll_positions

Before name: `update_pack_slot_scroll_positions`. Evidence: `asm/18_pack_card_info.s:6242`, fullbody SHA256 `c6368c185ec7171572a0aeb84ebb7d172876b0e1853e19ee015765c3b4474531`. Confidence: high.

Signature(doc-only): `void update_pack_slot_scroll_positions(void);`

```text
For every visible pack record starting at the current page base, write its computed normal X coordinate, Y80 and signed Q8 scale0x100 to record offsets+2,+4,+0x0e. Do not start an interpolation or draw OAM here.
```

## 0x080d8e98 pack_entry_init

Before name: `pack_entry_init`. Evidence: `asm/18_pack_card_info.s:6283`, fullbody SHA256 `6830a666321480d3671e93f8e80c82c37c080a8049a4797bd34c724fe92b2873`. Confidence: high.

Signature(doc-only): `void pack_entry_init(u32 visible_index);`

```text
Initialize one visible pack slot. Load its banner OBJ tiles, align the shared text-cache seed down to8 bytes, and select a0x1288-byte cache entry. Cache the pack-name tile width and0xc00 name bytes, then render cached price and owned-card percentage text at offsets0xc08 and0xf48. The index is relative to the current visible page.
```

## 0x080d8f08 pack_list_tilemap_load

Before name: `pack_list_tilemap_load`. Evidence: `asm/18_pack_card_info.s:6337`, fullbody SHA256 `15e5f9b4d5438e536afd5f832440673a2ff6f940e8a30cddcec8e663ed330afa`. Confidence: high.

Signature(doc-only): `void pack_list_tilemap_load(void);`

```text
Load pack-list background resource index1: decompress its header0x10 LZ77 tiles to0x0600d000 and map to0x0600f000 through the actual SVC0x12 VRAM routine. Copy32 palette bytes to BG bank13. The historical BIOS wrapper name is retained.
```

## 0x080d8f48 pack_banner_obj_setup

Before name: `pack_banner_obj_setup`. Evidence: `asm/18_pack_card_info.s:6369`, fullbody SHA256 `b48c782c01ad8f6665da0454d21b3f2d81747448e76bec9f268f0eebb3599be2`. Confidence: high.

Signature(doc-only): `void pack_banner_obj_setup(u32 pack_id, u32 visible_index);`

```text
Load pack ID r0 banner tiles for visible slot r1, clamped to4. Use OBJ destination0x06014000+(slot%4)*0x100+(slot/4)*0x2000 and request the banner copy mode used by this page. Palette initialization is handled separately.
```

## 0x080d8f84 pack_detail_bg_tile_load

Before name: `pack_detail_bg_tile_load`. Evidence: `asm/18_pack_card_info.s:6400`, fullbody SHA256 `9e9099e6af3615ba696f33b8cced047a1bd69a365824987f6a4e8ae2c6c6baa9`. Confidence: high.

Signature(doc-only): `void pack_detail_bg_tile_load(u32 visible_index_or_clear);`

```text
For r0==0xffff, clear0xc00 bytes of pack-name BG character memory. Otherwise copy the current-page slot cached name tiles to0x06000240, store its cached width, reset the Q8 scroll phase, and initialize two rows of32 BG map entries at0x0600e000 using first tile0x12 and palette15.
```

## 0x080d8fec tick_pack_name_scroll_tilemap

Before name: `tick_pack_scroll_angle_strip`. Evidence: `asm/18_pack_card_info.s:6464`, fullbody SHA256 `8fe7b243f84c3fffd9aed576eef59f0417f3e94de8fd866af995e750a7f64f50`. Confidence: high.

Signature(doc-only): `void tick_pack_name_scroll_tilemap(void);`

```text
Advance the pack-name Q8 scroll phase by8 modulo0x3000. Names wider than30 tiles use the high phase byte as the start column; shorter names use column0. Rewrite the two-row BG name map only when that effective column changes, with first tile0x12 and palette15. This changes a BG tile-map window, not an OBJ angle.
```

## 0x080d9040 render_pack_list_cached_price_bg_row

Before name: `render_pack_banner_tile_row_a`. Evidence: `asm/18_pack_card_info.s:6521`, fullbody SHA256 `01c413b31fd50c2a0645e5164034dfc0fd76cb0658b3aa71f98ff52df6f84c41`. Confidence: high.

Signature(doc-only): `void render_pack_list_cached_price_bg_row(u32 visible_index_or_clear);`

```text
For r0==0xffff, clear0x340 bytes at the BG price-text destination. Otherwise align the shared cache seed, select the current-page0x1288-byte entry, copy its price-text tiles from offset0xc08 to0x06000e40, and fill two rows of13 BG map entries at0x0600e084 using tile0x72 and palette15.
```

## 0x080d909c render_pack_list_cached_owned_percentage_bg_row

Before name: `render_pack_banner_tile_row_b`. Evidence: `asm/18_pack_card_info.s:6578`, fullbody SHA256 `3ec5528eff7fd89af864057c5ac9b121e20c04aaca50a37570f00a49dd42ea60`. Confidence: high.

Signature(doc-only): `void render_pack_list_cached_owned_percentage_bg_row(u32 visible_index_or_clear);`

```text
For r0==0xffff, clear0x340 bytes at the BG owned-percentage text destination. Otherwise select the aligned current-page0x1288-byte cache entry, copy0x340 bytes from offset0xf48 to0x06001180, and fill two rows of13 BG map entries at0x0600e09e using tile0x8c and palette15.
```

## 0x080d90f8 render_pack_list_total_dp_bg_row

Before name: `render_pack_info_stat_tile_row`. Evidence: `asm/18_pack_card_info.s:6631`, fullbody SHA256 `9680229b6d3eefc3f5d472b1fa9ec65c06f22a23a744e364953983dfc704efcf`. Confidence: high.

Signature(doc-only): `void render_pack_list_total_dp_bg_row(u32 clear_request);`

```text
For r0==0xffff, clear the Total DP BG character area at0x060014c0. Otherwise render the localized Total DP row from the current scene amount; the input value is not the amount. Fill two rows of17 BG map entries at0x0600e404 using first tile0xa6 and palette15.
```

## 0x080d912c render_pack_selected_counts_to_obj_tiles

Before name: `render_pack_slot_counts_to_bg_vram`. Evidence: `asm/18_pack_card_info.s:6665`, fullbody SHA256 `4d63a67330032bde1c41b4d70f6409dc46d46b634775a88f978b9ddb7c9eca99`. Confidence: high.

Signature(doc-only): `void render_pack_selected_counts_to_obj_tiles(void);`

```text
Render selected pack quantities into OBJ digit tiles. Clear0x140 bytes at0x06017ac0 and at+0x400, configure the EWRAM font context, and visit visible records. For nonzero u16 record+0x18, use a2x2 line buffer and two decimal passes at(8,2), then commit to the slot destination. Each slot advances the destination by0x40 bytes.
```

## 0x080d91e0 render_pack_list_label_sprites_and_palette

Before name: `render_pack_list_label_sprites_and_palette`. Evidence: `asm/18_pack_card_info.s:6759`, fullbody SHA256 `8564379a172e6ddf511870617dd318a46279d80487ab2c7ec9ab63d00005b6f4`. Confidence: high.

Signature(doc-only): `void render_pack_list_label_sprites_and_palette(void);`

```text
Render the localized Exchange action-label tiles at OBJ tile index0x350 and Return at0x390, using palette bank11. The arguments are tile indices multiplied by32 inside the respective text loaders, not byte addresses or BG map indices.
```

## 0x080d9200 render_pack_banner_oam

Before name: `write_pack_banner_oam_entry_sq`. Evidence: `asm/18_pack_card_info.s:6781`, fullbody SHA256 `21fcb3c343a7689128ac440649ef28c47cff65f2ecc1ba8c0f69ed5bb20fff14`. Confidence: high.

Signature(doc-only): `void render_pack_banner_oam(u32 visible_index, u32 packed_xy, u32 priority);`

```text
Draw one unscaled32x64 vertical8bpp pack-banner OAM entry. Clamp priority r2 to3, derive the tile base from slot index r0, and offset packed r1 coordinates by(-16,-32). Pass0x80c0 shape/size flags to the single-entry writer; its low9 tile value is doubled for8bpp addressing.
```

## 0x080d925c render_pack_banner_affine_oam

Before name: `write_pack_banner_oam_entry_stacked`. Evidence: `asm/18_pack_card_info.s:6832`, fullbody SHA256 `ae84ef8bf712bd40b581d39705d886cba4f2fc752fe71638fdeff1ec76c0c32c`. Confidence: high.

Signature(doc-only): `void render_pack_banner_affine_oam(u32 visible_index, u32 packed_xy, s32 scale_q8, u32 priority);`

```text
Draw one affine32x64 vertical8bpp pack banner for slot r0 at packed coordinates r1 using signed Q8 scale r2 and priority r3 clamped to3. Skip drawing when scale is0. Derive the slot tile base, and pass scale in the high16 bits with angle0 to the stacked affine writer.
```

## 0x080d92c4 write_pack_banner_oam_for_all_slots

Before name: `write_pack_banner_oam_for_all_slots`. Evidence: `asm/18_pack_card_info.s:6892`, fullbody SHA256 `5ddf68fc63ca384598a0f8df90f983a74227b3aa1e33c4814175bca15d37d78e`. Confidence: high.

Signature(doc-only): `void write_pack_banner_oam_for_all_slots(u32 priority);`

```text
Draw all visible32x64 pack banners with priority r0 clamped to3. Read each record position and signed Q8 scale at+0x0e. Scale0 suppresses drawing,0x100 uses the unscaled single-entry writer, and other scales use the affine banner writer. This field is a scale, not an OAM-disable bit.
```

## 0x080d933c render_pack_list_new_badges_and_arrows_pulse_oam

Before name: `render_pack_card_highlight_pulse_by_mode`. Evidence: `asm/18_pack_card_info.s:6957`, fullbody SHA256 `c9e8d041ca14879f53eb29215ae7bff9698d28e9e33d74f5bb3fd98dc00f1f92`. Confidence: high.

Signature(doc-only): `void render_pack_list_new_badges_and_arrows_pulse_oam(u32 priority);`

```text
Animate NEW badges and paging arrows with priority r0 clamped to3. Cycle a30-frame counter and linearly pulse NEW-badge Q8 scale from256 toward192 and back; draw only records whose+0x1c bit0 is set. Always rotate seven badge colors in OBJ bank14 and twelve arrow colors in bank12 with opposite hue offsets. Draw available left/right paging arrows with a triangular horizontal displacement. No sine or rotation angle is used.
```

## 0x080d9500 render_pack_icon_oam_entries

Before name: `render_pack_icon_oam_entries`. Evidence: `asm/18_pack_card_info.s:7190`, fullbody SHA256 `74cfbe6d7cf72b8b3b3ef9ab99893b6ad4dcc8f5682eeb57129a9fc90722c1a3`. Confidence: high.

Signature(doc-only): `void render_pack_icon_oam_entries(u32 priority);`

```text
Draw the R-button and localized Detail hint. Insert r0<<10 directly into each attr2; no priority clamp is performed here. Advance the scene timer through five(frame,boundary) records, select one of three16x16 R-button frames, and reset at90. Emit its OAM at(144,112),palette10, followed by three text segments at X160/192/224,Y112 using OBJ palette15. r0 is not a slot or direction index.
```

## 0x080d95d0 render_pack_selected_count_oam

Before name: `render_pack_slot_arrow_oam`. Evidence: `asm/18_pack_card_info.s:7304`, fullbody SHA256 `610a4dba876db78ccfbee45226d2385ae2ecc91b80043668006ef0d2a267871d`. Confidence: high.

Signature(doc-only): `void render_pack_selected_count_oam(u32 priority);`

```text
Draw one16x16 selected-quantity sprite for each visible record whose u16+0x18 is nonzero. Use its computed slot X minus4,Y92, priority r0 clamped to3, palette11 and first tile0x3d6+2*slotIndex. The tiles contain rendered quantity digits, not arrow graphics.
```

## 0x080d9650 render_pack_list_action_labels_oam

Before name: `render_pack_slot_highlight_oam`. Evidence: `asm/18_pack_card_info.s:7379`, fullbody SHA256 `03e52dc788e5c8e30f529f393cb83214313c73c5e5cf8f26d9a76ad76f149ea8`. Confidence: high.

Signature(doc-only): `void render_pack_list_action_labels_oam(u32 priority);`

```text
Draw the Exchange and Return action-label OAM areas with priority r0 clamped to3. Each is13x2 tiles in OBJ palette11, at packed positions(X68,Y144) and(X-12,Y144), using tile bases0x350 and0x390 respectively. This routine does not select or highlight a pack slot.
```

## 0x080d9694 init_pack_list_selection_state

Before name: `init_pack_list_scroll_to_selected_slot`. Evidence: `asm/18_pack_card_info.s:7415`, fullbody SHA256 `f745b10e58e0522b4f923eb29a2b3042c3c534e6cbd50715d74c6aae4b170453`. Confidence: high.

Signature(doc-only): `u32 init_pack_list_selection_state(void);`

```text
Initialize pack-list selection bookkeeping. When scene flag bit0 is set, find the saved pack ID from scene+0x20 in the slot array, storing its five-slot page base and within-page index; reset both to0 if absent. Always reset the control row to0, choose outline layout0, recompute selection totals and initialize overlay state/palette. Return1. No scroll-position update or drawing occurs here.
```

## 0x080d971c pack_list_page_init

Before name: `pack_list_page_init`. Evidence: `asm/18_pack_card_info.s:7486`, fullbody SHA256 `6490c003e78211245b64c5b18da74448e7f2fb4dfc90ca1842f056561add2b2a`. Confidence: high.

Signature(doc-only): `u32 pack_list_page_init(void);`

```text
Initialize the pack-list page: configure BGs and resources, outline tiles, visible banner/text caches, selected-quantity digits, NEW badges, arrows, action labels and R-button frames. Copy the shared OBJ palette, render the Japanese pack-details or non-Japanese Detail header with a10x2 line buffer, and load BG text palette15. When scene flag bit0 is clear, set display step2. Return1.
```

## 0x080d98a4 render_pack_slots_after_scroll_in

Before name: `render_pack_slots_after_scroll_in`. Evidence: `asm/18_pack_card_info.s:7671`, fullbody SHA256 `8a773ebb0eee962cad0c07adfe916b91273153b8dff75cf984c845553681adf0`. Confidence: high.

Signature(doc-only): `u32 render_pack_slots_after_scroll_in(void);`

```text
On first entry, save normal visible-slot positions and stagger8-frame interpolations from hidden center(120,80),scale0x400, to normal positions,scale0x100. Before each slot starts, keep it centered with scale0; after its counter is negative, restore normal position/scale. Interpolate signed positions and Q8 scale for counters0..7. Draw banners each call. When the decremented signed-u16 scene timer is negative, clear scene flag bit1 and return1; otherwise return0.
```

## 0x080d9a00 render_pack_card_detail_full_screen

Before name: `render_pack_card_detail_full_screen`. Evidence: `asm/18_pack_card_info.s:7852`, fullbody SHA256 `1f7dfb2256f0243e1ce363018772749800a1554506fc3613d143e6fc47ae989c`. Confidence: high.

Signature(doc-only): `u32 render_pack_card_detail_full_screen(void);`

```text
Prepare the pack-list detail display and return1. Refresh normal slot positions and draw-counter tiles; clear and refill the name, cached price, cached owned percentage and Total DP BG rows for the selected slot. Set priorities BG3=0,BG0=1,BG1=2,BG2=2, blending and the20-frame scene timer. If scene flag bit0 is set, also draw visible banners at priority0. These text destinations are BG memory.
```

## 0x080d9c10 init_pack_slot_scroll_to_center

Before name: `init_pack_slot_scroll_to_center`. Evidence: `asm/18_pack_card_info.s:8111`, fullbody SHA256 `39db9dfb5e3a3b3b5f9e6ca1c6e2e0baae426391bb7357bc962fc74d8b77c36f`. Confidence: high.

Signature(doc-only): `void init_pack_slot_scroll_to_center(void);`

```text
Begin pack-list control-row scrolling. Set scene+0x1a and scene+0x18 to1, select outline layout1, and use get_pack_list_control_outline_x(1) as target X with target Y152. Initialize the outline interpolation for4 frames. This initializer does not perform subsequent position updates.
```

## 0x080d9ffc layout_pack_slots_scroll_collapsed

Before name: `layout_pack_slots_scroll_collapsed`. Evidence: `asm/18_pack_card_info.s:8601`, fullbody SHA256 `318ee4f01e797959aab89402e25cbd1807b80f1c9114da508d0dd13a47b1a4f8`. Confidence: high.

Signature(doc-only): `u32 layout_pack_slots_scroll_collapsed(void);`

```text
Animate the old visible page leaving left or right, selected by scene flag bit2. Initialize staggered8-frame slot interpolations and clear the name, cached price and cached owned-percentage BG rows once. Update slot positions and draw action labels at priority1 and banners at priority3. After the signed scene timer becomes negative, advance the page, regenerate quantity tiles, clear the transition flag and set display step8. Return the completion flag.
```

## 0x080da198 advance_pack_entry_with_slot_highlight

Before name: `advance_pack_entry_with_slot_highlight`. Evidence: `asm/18_pack_card_info.s:8817`, fullbody SHA256 `5c608baa88ad0fe0ee7d3e3e262f6ffa459e6c5d01959ed858607cc1778f5088`. Confidence: high.

Signature(doc-only): `u32 advance_pack_entry_with_slot_highlight(void);`

```text
Initialize one visible pack entry per call using the signed scene slot index, then increment it. When the updated index reaches visibleCount, set display step9 and return1; otherwise return0. Always draw render_pack_list_action_labels_oam at priority1. This draws action labels, not a slot highlight.
```

## 0x080da46c layout_pack_slots_scroll_centered

Before name: `layout_pack_slots_scroll_centered`. Evidence: `asm/18_pack_card_info.s:9179`, fullbody SHA256 `ab36c7ea140827c0423b7eb861a91e5f54540656c34e10fa01fc4bbe6e8046a5`. Confidence: high.

Signature(doc-only): `u32 layout_pack_slots_scroll_centered(void);`

```text
Animate selected-pack focus. Move nonselected entries240 pixels outward over five-frame interpolations. For positive scene countdown t, set the selected banner affine coefficient to128+trunc(128*t/10) and update BLDALPHA. Configure BG priorities/blending at setup and completion. On negative countdown, finish bookkeeping, clear flags, save absolute selection and set display step19. Draw action labels at priority2 and banners at priority3; return the completion flag.
```

## 0x080da6b8 layout_pack_slots_scroll_out

Before name: `layout_pack_slots_scroll_out`. Evidence: `asm/18_pack_card_info.s:9482`, fullbody SHA256 `b27c38788fb4147de34f57e22bc05a057b1af5648955f5691783f790df2f2eb6`. Confidence: high.

Signature(doc-only): `u32 layout_pack_slots_scroll_out(void);`

```text
Animate pack-list exit toward(120,80) with staggered8-frame position/scale interpolation, while updating BLDALPHA. After the signed scene timer becomes negative, set scene mode4, finalize BG priorities/blending, clear scene flag bits0/1 and set display step19. Draw action labels at priority1 and banners at priority3 each call. Return the completion flag.
```

## 0x080dabd0 tick_pack_list_overlay_scroll

Before name: `tick_pack_list_overlay_scroll`. Evidence: `asm/18_pack_card_info.s:10153`, fullbody SHA256 `97032acb5ad4ce675bf6f260887e21129ea242e437a0c1d32d9fa8f49ec90c3c`. Confidence: high.

Signature(doc-only): `u32 tick_pack_list_overlay_scroll(void);`

```text
Tick overlay mode1. When its result equals1, initialize a one-frame outline movement to the current control X,Y152, tick that interpolation until completion and set display step4. Always draw selected-count sprites, pulsing NEW badges/paging arrows, action labels and banners with their respective priorities0/0/1/3. Return the overlay result.
```

## 0x080dac24 tick_pack_list_fadein_bg

Before name: `tick_pack_list_fadein_bg`. Evidence: `asm/18_pack_card_info.s:10226`, fullbody SHA256 `507920a57d6694aa583f31aa821d7a58399df353d72a90724e943ff1b04e4082`. Confidence: high.

Signature(doc-only): `u32 tick_pack_list_fadein_bg(void);`

```text
Fade the pack-list BG composition through a10-frame BLDALPHA sequence. Initialize transition registers once, then restore final BG priorities/blending when the counter is nonpositive. Once its signed value is negative, set scene mode2, clear the transition flag and set display step19. Draw action labels, NEW badges/paging arrows and banners with the appropriate priorities for the current phase. Return the negative-counter completion flag.
```

## 0x080dae44 tick_pack_list_scene_step

Before name: `tick_pack_list_scene_step`. Evidence: `asm/18_pack_card_info.s:10516`, fullbody SHA256 `846ab99efba5b9aaf5341e1f017a9ea7e3479449c6f9d420c416f8da267ec8cc`. Confidence: high.

Signature(doc-only): `u32 tick_pack_list_scene_step(void);`

```text
Dispatch the21 pack-list callbacks plus NULL from pack_list_scene_step_callbacks, indexed by the u16 step at pack_ui_state+0x10. For a non-NULL callback, invoke it, increment the step when its result is nonzero, and return0. Return1 for the NULL terminator. No bounds check or callback-body rewrite is performed.
```

## 0x080db448 dispatch_pack_shop_scene_by_state

Before name: `dispatch_pack_shop_scene_by_state`. Evidence: `asm/18_pack_card_info.s:11390`, fullbody SHA256 `1b2c1734ad7bc672e98a772a0c012cdeae2904f757eebd1e15dd8677f1ce76de`. Confidence: high.

Signature(doc-only): `u32 dispatch_pack_shop_scene_by_state(void);`

```text
Dispatch the pack-shop scene selected by pack_ui_state+0x0c: states0/1/2/3 choose their current handlers, with state2 using tick_pack_card_reveal_step. If the chosen handler returns nonzero, copy the requested next scene into the active scene field, set next-scene4 and reset its step to0. Return1 exactly when the resulting active scene is4, including input4 with no handler; return0 for every other resulting active scene.
```

## 0x080dbc88 write_pack_obj_tile_strip

Before name: `write_pack_obj_tile_strip`. Evidence: `asm/18_pack_card_info.s:12583`, fullbody SHA256 `ff75ab1bc3c11513f7364b5129c6136796cca188cfef75ed27de6e8d1be0e2bd`. Confidence: high.

Signature(doc-only): `void write_pack_obj_tile_strip(void *dst, u32 first_tile, u32 palette_bank, u32 column);`

```text
Write two rows of32 BG tile-map entries to r0, with tile base r1, palette bank r2&15 and starting column r3. Each logical source row is48 tiles wide; wrap a column at that row boundary while writing32 entries. The destination rows are contiguous64-byte map rows. This routine writes halfword tile-map attributes, not OBJ graphics or an angle.
```

## 0x080dbf30 zero_fill_pack_obj_vram_row_a

Before name: `zero_fill_pack_obj_vram_row_a`. Evidence: `asm/18_pack_card_info.s:12964`, fullbody SHA256 `ef780d7ccb7b82abe67a6d0f0e373c0fbe19ece3f4ee37bb5db4f7f52c83fdc0`. Confidence: high.

Signature(doc-only): `void zero_fill_pack_obj_vram_row_a(void *dst);`

```text
Clear0x340 bytes at destination r0 through zero_fill_halfword_wrapper. The wrapper count is bytes, not halfwords. Current render_pack_list_cached_price_bg_row supplies BG character memory; this leaf does not choose an OBJ-specific address.
```

## 0x080dc058 fill_pack_obj_tile_region_13col

Before name: `fill_pack_obj_tile_region_13col`. Evidence: `asm/18_pack_card_info.s:13120`, fullbody SHA256 `46b7e6c90e1e9996490a75ea1d2ef325956d0e0d9b3642340ae9aa23d1a30483`. Confidence: high.

Signature(doc-only): `void fill_pack_obj_tile_region_13col(void *dst, u32 first_tile, u32 palette_bank);`

```text
Write two rows of13 BG tile-map halfwords to r0. Start with tile index r1, increment it after every entry, and OR(r2&15)<<12 into each entry. Destination row stride is64 bytes. The current cached price/owned-percentage callers supply BG map addresses; this is not an OBJ tile-data copy.
```

## 0x080dc088 zero_fill_pack_obj_vram_row_b

Before name: `zero_fill_pack_obj_vram_row_b`. Evidence: `asm/18_pack_card_info.s:13152`, fullbody SHA256 `0159cdc21643abceb064c45c76eebbe838c3fcc9960d907c09466e0e189f7693`. Confidence: high.

Signature(doc-only): `void zero_fill_pack_obj_vram_row_b(void *dst);`

```text
Clear0x340 bytes at destination r0 through zero_fill_halfword_wrapper. The wrapper count is bytes, not halfwords. Current render_pack_list_cached_owned_percentage_bg_row supplies BG character memory; this leaf does not choose an OBJ-specific address.
```

## 0x080dc1b8 fill_pack_obj_tile_region_13col_b

Before name: `fill_pack_obj_tile_region_13col_b`. Evidence: `asm/18_pack_card_info.s:13310..13334`, fullbody SHA256 `46b7e6c90e1e9996490a75ea1d2ef325956d0e0d9b3642340ae9aa23d1a30483`. Confidence: high.

Signature(doc-only): `void fill_pack_obj_tile_region_13col_b(void *dst, u32 first_tile, u32 palette_bank);`

```text
Write two rows of13 tile-map halfwords to r0. Start at tile index r1, increment after each halfword, and OR(r2&15)<<12 into each value. Each destination row starts64 bytes after the previous row:26 bytes written plus38 skipped. Current render_pack_list_cached_owned_percentage_bg_row supplies BG map0x0600e09e, tile0x8c and palette15. This leaf does not choose an OBJ-specific destination.
```

## 0x080f0bb4 setup_line_buf_pos_and_font

Before name: `setup_line_buf_pos_and_font`. Evidence: `asm/20_anim_jp_tileblit.s:14806`, fullbody SHA256 `87db2aa6b4dfd6c11e7d4225dcd3f80204fcdac964174c54f73030fc90b3df80`. Confidence: high.

Signature(doc-only): `void setup_line_buf_pos_and_font(u32 width, s32 height);`

```text
Configure the EWRAM line-buffer/font context. Pack the low8 bits of r0/r1 as width/height fields. If its buffer is non-NULL and signed r1 is positive, zero r1 rows of(r0<<6) bytes. Reset text-mode flags, select the language bit from settings, and load the font pointer from font_jp_base_table. Width/height are buffer dimensions, not screen coordinates, OAM attributes or font IDs.
```

## 0x080f2c8c render_decimal_digits_jp

Before name: `render_decimal_digits_jp`. Evidence: `asm/20_anim_jp_tileblit.s:18912`, fullbody SHA256 `b09455b538804d46a046db8ba31b092d88114c585c8cc1abc1ee737c9ed47ac0`. Confidence: high.

Signature(doc-only): `void render_decimal_digits_jp(s32 x, s32 y, u32 glyph_param, s32 value);`

```text
Render decimal r3 right-to-left into the configured font line buffer, emitting at least one digit. Obtain each digit and quotient with the signed remainder/division helpers. Pass r2 truncated to u16 as the glyph parameter. After each glyph, decrease X by5 plus context+8 bit1, giving5 or6 pixels. Current selected-count callers render nonnegative quantities twice with outline/foreground parameters.
```

