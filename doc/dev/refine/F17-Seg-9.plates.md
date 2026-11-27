# Refine Plates: F17-Seg-9

日期: 2026-11-26。67PLATE和1条段外指令EOL。所有以下注释ASCII<=500; 签名DOC_ONLY, native ABI完整保持。

## 080d3e50 compare_zone_list_card_attributes

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Compare two u16 zone-list record indices by attribute ordering. Hidden records use key24. Visible records read attribute at record+8 and the attribute key table. Spell/trap races0x16/0x17 instead combine fixed attribute bases with card-stats subtype offsets; the trap path also adds7. Return first key minus second. The selection and quicksort callbacks use this signed result.

`s32 compare_zone_list_card_attributes(u16 first, u16 second); // DOC_ONLY; native ABI preserved.`

## 080d3f4c compare_zone_list_card_races

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Compare two u16 zone-list record indices by race ordering. Hidden records use key39. Visible records read race at record+4 and the race key table. Spell/trap races0x16/0x17 instead add card-stats subtype offsets to their fixed race bases; the trap path also adds7. Return first key minus second for the zone-list sorting callbacks.

`s32 compare_zone_list_card_races(u16 first, u16 second); // DOC_ONLY; native ABI preserved.`

## 080d403c sort_zone_slots_by_stat_selection

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Selection-sort a u16 record-index array r0 with signed count r1. For each outer position, scan the remaining entries, retain one best candidate index, then swap it with the outer position. Select the comparator through list style[12:5]-1. List flag bit3 reverses primary-key order; inverse positions at gDuelCtx+0x2c00 break equal keys in their prior order. No insertion or element-shift loop is used.

`void sort_zone_slots_by_stat_selection(u16 *indices, s32 count); // DOC_ONLY; native ABI preserved.`

## 080d4148 sort_zone_slots_by_stat_quicksort

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Quicksort the u16 record-index array r0, count r1. Use the first element as pivot and the style-selected comparator, with prior inverse positions for ties and flag bit3 for primary-order reversal. Recurse on the smaller partition and iterate over the larger. Partitions of at most6 entries call sort_zone_slots_by_stat_selection. The pivot is not taken from the middle.

`void sort_zone_slots_by_stat_quicksort(u16 *indices, s32 count); // DOC_ONLY; native ABI preserved.`

## 080d4268 setup_zone_slot_sorted_view

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Rebuild the zone-list ordering and visible cache. Style0 fills identity indices at gDuelCtx+0x2800; other styles call quicksort. Rebuild inverse positions at+0x2c00. An active filter delegates to rebuild_zone_card_list_for_filter; otherwise reload up to five entry labels/icons and small card images, clear their auxiliary selections, reset packed window/selection fields, and refresh the first record detail.

`void setup_zone_slot_sorted_view(void); // DOC_ONLY; native ABI preserved.`

## 080d4478 tick_zone_card_list_state_machine

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick zone-list sort-selection input using step byte gDuelCtx+0x2f4d. Step0 handles directional and cancel key bits: change the packed control code or cycle style0..7, marking a pending sort. Step1 advances to2; step2 rebuilds the sorted view, clears the pending flag and returns to0. The upward control path consults check_field_scroll_phase_ready. Return1 on every path.

`u32 tick_zone_card_list_state_machine(void); // DOC_ONLY; native ABI preserved.`

## 080d45fc load_pack_card_outline_obj_tiles

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Load three pack-outline OBJ resources using the u32 tile-index array r0 and palette bank r1. Values above0x3ff skip the corresponding copy. Resources0/1/6 are copied as4x8,10x2,4x6 tile rectangles to OBJ base+32*tileIndex with destination row stride0x400. Copy32 palette bytes to OBJ palette base+32*bank. Reset outline X/Y and pulse phase, set scale256 and pulse period40; preserve layout.

`void load_pack_card_outline_obj_tiles(const u32 *tile_indices, u32 palette_bank); // DOC_ONLY; native ABI preserved.`

## 080d46a8 render_pack_card_outline_obj

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Draw the pack-card outline with OAM priority r0. Layout0 uses one32x64 OBJ; layout1 uses three32x16 OBJs for an80px-wide resource; layout2 combines32x32 and32x16 OBJs. Use stored tile indices, X/Y and palette bank. Scale256 uses the normal writer; other scales use write_pack_obj_attr_by_dir_split. Advance the pulse phase modulo its period and adjust colors14/15 in the selected bank with a triangular factor. No flip-state argument is consumed.

`void render_pack_card_outline_obj(u32 priority); // DOC_ONLY; native ABI preserved.`

## 080d48c8 tick_pack_scroll_interp_step

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Advance the pack-outline X/Y interpolation. If remaining frames are zero, return1. Otherwise decrement them and set each position to target+(start-target)*remaining/total using signed halfwords and BIOS division. When the updated remainder is nonpositive, clear remaining and total and return1; otherwise return0. Animation endpoints and duration are initialized by init_pack_scroll_animation.

`u32 tick_pack_scroll_interp_step(void); // DOC_ONLY; native ABI preserved.`

## 080d4940 set_pack_card_outline_position

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Set the current pack-outline X/Y halfwords from the low16 bits of r0/r1 at pack_ui_state+0x6b2/+0x6b4. The outline renderer reads these positions directly; init_pack_scroll_animation snapshots them as its starting coordinates. This setter does not initialize an interpolation duration.

`void set_pack_card_outline_position(u16 x, u16 y); // DOC_ONLY; native ABI preserved.`

## 080d4978 set_pack_card_outline_layout

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Store the low16 bits of r0 as the pack-outline layout at pack_ui_state+0x6b0. The outline renderer uses values0/1/2 to select its one-, three-, or two-OBJ layout and corresponding tile-index field. No frame-step or interpolation counter is written.

`void set_pack_card_outline_layout(u16 layout); // DOC_ONLY; native ABI preserved.`

## 080d4988 init_pack_scroll_animation

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Initialize pack-outline interpolation toward target X/Y in the low16 bits of r0/r1 for the low16 duration r2. Snapshot current X/Y at+0x6b2/+0x6b4 into start fields+0x6b6/+0x6b8, store targets+0x6ba/+0x6bc, and copy duration to remaining+0x6c0 and total+0x6c2. Position updates occur in tick_pack_scroll_interp_step.

`void init_pack_scroll_animation(u16 target_x, u16 target_y, u16 frames); // DOC_ONLY; native ABI preserved.`

## 080d49dc init_pack_scene_bg_and_vram

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Initialize the pack-scene BG configuration. Write BG0CNT0x1c00, BG1CNT0x1d86 and BG2CNT0x1e0d; set display-shadow bit0x200 and reset BG scroll registers/shadows. Clear the scene scroll field,32 bytes at VRAM base,0x800 bytes at screenblock28,0x40 bytes at0x06004000, and0x800 bytes at screenblock29. Fill counts are bytes.

`void init_pack_scene_bg_and_vram(void); // DOC_ONLY; native ABI preserved.`

## 080d4a5c dispatch_pack_card_image_render_by_state

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render a pack descriptor group r0: draw its banner, then at most five packed card entries from r2, extracting card IDs from bits15:4. A null card-entry pointer clears all five frame slots. Descriptor bit7 selects filled-slot markers with the descriptor count; otherwise clear them. A null descriptor selects a blank banner initially, but later count/flag reads still use r1, so the whole routine is not a null-safe descriptor wrapper.

`void dispatch_pack_card_image_render_by_state(u32 group, const u32 *descriptor, const u32 *entries); // DOC_ONLY; native ABI preserved.`

## 080d4af0 fill_pack_card_slots_up_to_count

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Fill the first min(r1,5) card-slot markers in descriptor group r0, then clear all remaining slots through index4. Calls fill_pack_card_slot_tiles and clear_pack_card_slot_tiles with slot index and group index. A zero count clears every slot; values above5 fill all five.

`void fill_pack_card_slots_up_to_count(u32 group, u32 count); // DOC_ONLY; native ABI preserved.`

## 080d4b28 render_pack_label_text_by_flags

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render the two pack label categories selected by descriptor byte bit7 and pack_ui_state+0x724 bit3. With descriptor bit7 clear, render category1 in row2 and category0 in row1. Otherwise render category5 in row1 and category1 or4 in row2 according to scene flag bit3. Delegate text drawing to dispatch_pack_label_text_render_by_category.

`void render_pack_label_text_by_flags(const u8 *descriptor); // DOC_ONLY; native ABI preserved.`

## 080d4b80 render_pack_label_text_default_pair

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render the default pack label pair through dispatch_pack_label_text_render_by_category: category3 in row2 followed by category2 in row1. This wrapper has no input arguments or local selection logic.

`void render_pack_label_text_default_pair(void); // DOC_ONLY; native ABI preserved.`

## 080d4b98 tick_pack_card_image_scroll_forward

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Advance the pack-card display ring forward. Load the descriptor two records ahead when it exists, advancing through the variable packed card-entry counts; otherwise request a blank group. Rotate the four-group VRAM ring, advance the current descriptor/card-entry pointers, update the adjacent scroll endpoints, start an8-frame transition and increment the scene row index.

`void tick_pack_card_image_scroll_forward(void); // DOC_ONLY; native ABI preserved.`

## 080d4c58 tick_pack_card_image_scroll_back

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Advance the pack-card display ring backward. Load the descriptor two records behind when it exists, subtracting the packed card-entry counts; otherwise request a blank group. Rotate the four-group VRAM ring backward, decrement the descriptor/card-entry pointers, update adjacent scroll endpoints, start an8-frame transition and decrement the scene row index.

`void tick_pack_card_image_scroll_back(void); // DOC_ONLY; native ABI preserved.`

## 080d4d1c load_pack_bg_tiles_and_palette

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Load pack-scene BG resource index3. Decompress LZ77 tiles to0x0600d000 and the LZ77 map to0x0600f000 through the actual SVC0x12 VRAM wrapper, retaining its historical bios_huff_uncomp symbol name. Both ROM headers are0x10. Copy32 palette bytes from resource index3 to BG palette bank13. No Huffman resource is decoded here.

`void load_pack_bg_tiles_and_palette(void); // DOC_ONLY; native ABI preserved.`

## 080d4d5c render_pack_card_frame_to_slot

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Draw or clear one medium card frame in the pack BG image area. Destination is0x06004040+0x600*(slot r0+5*group r1). A nonnegative card ID r2 delegates to copy_card_medium_frame_to_obj_vram with mode arguments0/0; a negative ID clears0x600 bytes. The destination is BG character memory despite the callee historical OBJ wording.

`void render_pack_card_frame_to_slot(u32 slot, u32 group, s32 card_id); // DOC_ONLY; native ABI preserved.`

## 080d4d98 render_pack_name_to_bg_tile_row

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render a pack name into BG character tiles, selecting tile index1 or246 by r1. Clear its0xc00-byte line-buffer region, render pack index r0, cache the returned tile width and reset its scroll position. Write a two-row screenblock28 tile strip using palette15. The tiles are under0x06000000 and the map under0x0600e000, not OBJ memory.

`void render_pack_name_to_bg_tile_row(u32 pack_index, u32 buffer_selector); // DOC_ONLY; native ABI preserved.`

## 080d4de4 render_pack_card_name_to_bg_tile_row

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render a card name into BG character tiles at tile index149 or394 selected by r2. Clear the0xc00-byte region and reset its scroll counter. If card ID r0 is nonzero, render it with mode r1, cache the tile width and populate the two-row map at screenblock28+0x400 using palette10. A zero card ID leaves the cleared character region without a map update.

`void render_pack_card_name_to_bg_tile_row(u32 card_id, u32 mode, u32 buffer_selector); // DOC_ONLY; native ABI preserved.`

## 080d4e48 render_pack_owned_count_to_bg_tile_row

触发: CURRENT24_COMPLETE_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render the owned-card percentage for pack index r0 into a BG text buffer. Select tile index97 or342 with r1, count owned cards, clear the buffer and render the formatted count through render_pack_card_count_to_sprite_vram. Populate a13x2 tile map at screenblock28+0x9e using palette15. All supplied character/map destinations are BG memory.

`void render_pack_owned_count_to_bg_tile_row(u32 pack_index, u32 buffer_selector); // DOC_ONLY; native ABI preserved.`

## 080d566c init_pack_scene_full_layout

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Initialize the opened-pack display: configure BG/VRAM, load nearby descriptor groups, copy palettes, and render pack-name/owned-count BG rows and labels. Load pack-outline OBJ resources, set its position to(20,80) and layout0, then initialize card AOB/palette state and blend priorities. Start the20-frame fade counter and set scene step1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d5870 tick_pack_card_blend_fade_in

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick the opened-pack blend fade. Decrement and clamp the fade counter to0..20, derive BLDALPHA while it is positive, then install final BG priorities/blend values and step2 at zero. Draw highlight, render_pack_card_outline_obj(1), and card-slot OAM each frame. Return1 when the fade completes, otherwise0.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d5a08 tick_pack_card_scroll_with_spin

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle opened-pack navigation and spin transitions from key bits and descriptor flags. Choose forward/back ring loading or overlay/blend transitions, update the scene step and synchronization flags, then draw highlight, optional spin, render_pack_card_outline_obj, card-slot OAM and the pack-name strip. Return whether an input transition was accepted.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d5cf0 tick_pack_card_hue_scroll_interp

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick the8-frame pack BG scroll interpolation, updating the scroll byte from stored endpoints and remaining frames. At zero, clear the endpoints, set scene step4 and return1. Otherwise return0. Each frame draws render_pack_card_outline_obj(1), card-slot OAM and the pack-name strip. This function performs no color-channel operation.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d5d64 render_pack_card_static_frame

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render the static opened-pack frame. Alternate the pack-name, owned-count and label buffers using scene flag bits; select the descriptor-specific or default label pair. Run descriptor AOB content when enabled, then draw highlight, render_pack_card_outline_obj(1) and card-slot OAM. Select scene step2 or14 from the scene flag and return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d5e84 render_pack_card_info_frame_row

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Prepare the current opened-pack card-info row. Draw up to five medium card frames from the descriptor card-entry list, derive the row control value from its count, then draw render_pack_card_outline_obj(1), card-slot OAM and the name strip. Install the blend control, set scene step6 and return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d5f38 tick_pack_card_reveal_frame

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick the opened-pack card reveal using per-entry counters, spin scales, slot-fill transitions and descriptor AOB state. Update collected-card flags and owned-count text when their guarded phases complete, then advance the scene step. Draw render_pack_card_outline_obj(1), entry OAM/AOB content, card-slot OAM and the name strip. Return the phase-completion flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d6304 tick_pack_card_overlay_intro

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle confirm/cancel input for the opened-pack overlay intro. Either key initializes an8-frame counter, blend control and step9 and returns1; otherwise return0. Always tick the overlay and draw highlight, render_pack_card_outline_obj(1) and card-slot OAM.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d64e4 tick_pack_card_bldy_fade_out

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick the opened-pack brightness fade-out from the decremented scene counter. Write BLDY from counter*16/16. At zero, restore the blend control, clear BLDY, set step2 and return1. Otherwise return0. Draw highlight/spin, render_pack_card_outline_obj(1), and card-slot OAM every frame.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d6628 tick_pack_card_scroll_label_with_aob

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick outline-position interpolation while fading the label window and updating WIN0/WIN1 bounds. On interpolation completion, install final window values, render the default label pair, select outline layout2, clear the card-name buffer flag, refresh card-name BG tiles and set step13. Draw outline, spin, descriptor AOB and slot OAM each frame; return interpolation completion.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d6774 open_pack_next_card_with_scroll

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Begin the next opened-card transition. Initialize outline interpolation toward(20,80) over8 frames, use the scene buffer flag to clear the corresponding card-name BG text buffer, and initialize the scene counter to8. Actual movement is performed by the following interpolation ticks.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d6a90 tick_pack_card_scroll_final_step

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick the final opened-card outline interpolation. On completion, toggle the card-name buffer, render the selected card name to BG tiles and set step13. Draw highlight/spin, render_pack_card_outline_obj(1), descriptor AOB, card-slot OAM, and name/palette strips each frame. Return the interpolation completion flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d6b50 tick_pack_card_scroll_slot_fill_with_aob

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick opened-card interpolation while fading and resizing the label windows. On completion, refresh descriptor labels, choose outline layout0, fill the slot markers, restore display/blend/window settings and return to step2. Draw highlight/spin, outline, descriptor AOB and card-slot OAM every frame. Return interpolation completion.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d6d30 tick_pack_card_detail_page_setup

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

After the card-info subpage reports completion, rebuild the opened-pack scene BG and nearby descriptor groups. Restore pack/card-name and owned-count BG rows, palettes, AOB content and labels; load outline resources and choose layout2 at the selected card position. Set scene step18 and return1; return0 while the subpage remains active.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d6f28 init_pack_card_detail_blend_regs

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Install the pack card-detail blend/window register preset. Draw highlight, spin, render_pack_card_outline_obj(1) and card-slot OAM, then set scene step13 and return1. This initializer writes register values and scene state; it does not advance the outline interpolation.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d733c init_pack_card_info_detail_screen

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Initialize the selected pack card-info detail screen. Configure BG resources, load outline tiles/palette and label graphics, clear character/map areas, copy the selected pack banner and populate ten 4x8 card tile-map slots. Clear scene synchronization flags; advance the scene step when the selected descriptor flag requests it. Return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d7578 init_pack_card_info_display_state

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Initialize the pack-card info display phase: draw the pack counter and label sequence, clear current selection/scroll state, render the initial stat/name rows and set the outline position for the first slot. Install the appropriate BG priorities and blend preset, initialize the fade counter to20, and return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d77c4 tick_pack_info_card_scroll_input

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle pack-card info navigation/confirmation keys. Move the selected card or control row, initialize outline-position interpolation and choose the following scene step, with synchronization feedback and boundary guards. Always draw render_pack_card_outline_obj(0), presence sprites and the info highlight. Return whether an input transition was accepted.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d7c88 tick_pack_info_card_scroll_step

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick the pack-info outline interpolation. Once complete, select layout1 for control row2 or layout0 otherwise and return to step4. Draw render_pack_card_outline_obj(0), presence sprites and the info highlight each frame. Return the interpolation completion flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d7cd8 tick_pack_info_card_select_toggle

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Toggle the focused pack-info card selection with count updates and a purchase-limit check. The normal toggle path alternates stat/name buffers, draws outline/presence/highlight, sets step4 and returns1. If the limit is full, move focus to the control row, choose outline layout1, finish the position interpolation inline and set step10; this branch bypasses the normal refresh/OAM path.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d7dbc tick_pack_card_info_selection_input

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Update pack-info selected bits and counts, removing existing selections or adding permitted ones. The normal path refreshes stat/name buffers, draws render_pack_card_outline_obj(0), presence/highlight and sets step4. A purchase-limit failure instead moves focus to the control row with layout1, finishes interpolation inline and sets step10, bypassing the normal refresh/OAM path. Return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d7ef4 tick_pack_card_info_label_vram

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render the pack-info selection label into its BG buffers. Choose step9 and reset focus when the label helper returns1; otherwise choose step10. Draw render_pack_card_outline_obj(0), presence sprites and the info highlight, then return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d7f3c tick_pack_card_info_input_with_scroll

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle pack-info control-row input while ticking the overlay. Change focus, initialize outline interpolation or choose the next control step according to key bits and current selection. Issue synchronization feedback and maintain scene flags. Draw render_pack_card_outline_obj(0), presence and highlight each frame; return the input-transition flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d811c tick_pack_card_info_confirm_input

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle the pack-info confirm key. On acceptance, issue synchronization feedback, advance the scene step and return1; otherwise return0. Always tick the overlay and draw render_pack_card_outline_obj(0), presence sprites and the info highlight.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d8178 tick_pack_card_info_scroll_interp

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick pack-info outline-position interpolation while maintaining the overlay and drawing render_pack_card_outline_obj(0), presence sprites and highlight. When interpolation completes, advance the scene to its following input step. Return the interpolation completion flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d81b0 tick_pack_card_info_fadein_bg_a

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick pack-info BG fade variant A. Initialize a10-frame blend preset once and decrement the signed counter. Positive values interpolate alpha; nonpositive values install final BG/blend/display registers. Only a negative counter completes the phase: set page mode0, restore saved focus, select step15 and return1. Always draw outline priority1, presence and highlight; no text buffer is rendered here.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d8330 tick_pack_card_info_fadein_bg_b

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick pack-info BG fade variant B. Initialize a10-frame blend preset once and decrement the signed counter. Positive values interpolate alpha; nonpositive values install final BG/blend/display registers. Only a negative counter completes the phase: store the selected pack ID at page+0x20, set page mode2, select step15 and return1. Always draw outline priority1, presence and highlight; no text buffer is rendered here.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d9694 init_pack_list_scroll_to_selected_slot

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Initialize pack-list selection bookkeeping. When scene flag bit0 is set, find the saved pack ID from page+0x20 in the slot array, storing its five-slot page base and within-page index; reset both to0 if absent. Always reset the control row to0, choose outline layout0, recompute selection totals and initialize overlay state/palette. Return1. No scroll-position update or drawing occurs here.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d9ae8 tick_pack_list_scroll_fadein

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick pack-list scroll-start fade-in. Decrement and clamp its counter to0..20; positive values update alpha, while zero installs final BG priorities/blend values and marks completion. Always set the outline position from compute_pack_slot_scroll_x and Y80, then draw outline, banner OAM and highlight. Return the fade-completion flag; no scene-step field is written.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d9c10 init_pack_slot_scroll_to_center

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Begin pack-list control-row scrolling. Set page+0x1a and page+0x18 to1, select outline layout1, and use get_pack_icon_y_by_dir(1) as target X with target Y152. Initialize the outline interpolation for4 frames. This initializer does not perform the subsequent position updates.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080d9c38 tick_pack_list_navigation

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle pack-list navigation/confirmation input, including horizontal slot changes, control-row focus, centered scrolling and name-overlay creation. Update the appropriate scene step, flags and synchronization feedback. Maintain angle-scroll state and draw list icons, render_pack_card_outline_obj(0), arrows, highlight and banner OAM. Return the accepted-transition flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080da1d8 layout_pack_slots_scroll_fanned

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Animate the fanned pack-list layout. Initialize each visible slot start/target position once, then advance staggered8-frame interpolations and draw highlights/banners. On completion, choose the terminal selected slot, set the outline position to its computed X and Y80, clear the layout flag and advance the scene step. Return the completion flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080da388 tick_pack_list_scroll_interp

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick selected-slot outline interpolation on the pack list. On completion, choose the applicable outline layout, reload the selected banner/name rows and restore list step6. Draw render_pack_card_outline_obj(0), conditional icons, arrows, highlight/pulse and banner OAM every frame. Return interpolation completion.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080da410 tick_pack_list_banner_tiles

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Reload the current pack-list banner and its text rows when the scene is not scrolling. Draw render_pack_card_outline_obj(0) and icons on that path, then always draw arrows, highlight/pulse and banner OAM. Set the list step to4 and return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080da924 tick_pack_list_label_vram

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Render the pack-list selection label to BG buffers. If the label helper returns1, reset focus and select step13; otherwise select step14. Draw render_pack_card_outline_obj(0), arrows, highlight/pulse and banner OAM. Return1.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080da974 tick_pack_list_input_vertical

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle vertical pack-list control input while ticking the overlay. Move control focus or start outline interpolation, choose the following scene step, update flags and issue synchronization feedback. Draw render_pack_card_outline_obj(0), arrows, highlight/pulse and banner OAM each frame. Return the accepted-transition flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080dab24 tick_pack_list_confirm_input

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Handle pack-list confirm input. The confirm key issues synchronization feedback, advances to step16 and returns1; otherwise return0. Tick the overlay and draw render_pack_card_outline_obj(0), arrows, highlight/pulse and banner OAM on every frame.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080dab8c tick_pack_list_scroll_interp_vertical

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick vertical pack-list outline interpolation and the overlay. Draw render_pack_card_outline_obj(0), arrows, highlight/pulse and banner OAM. When interpolation completes, select step13. Return the interpolation completion flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080dada8 tick_pack_list_overlay_anim

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Tick the pack-list overlay using the scene key mode. Advance to step4 when the overlay helper reports completion. Draw render_pack_card_outline_obj(0), arrows, highlight/pulse and banner OAM each frame, and return the overlay completion flag.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080dbcec zero_fill_pack_obj_vram_region_alt

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Clear0xc00 bytes at destination r0 through zero_fill_halfword_wrapper. This is a byte count, not0xc00 halfwords. render_pack_card_name_to_bg_tile_row uses this wrapper for its BG character text buffer; the routine also accepts other memory destinations. No OBJ-specific address is selected here.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080dbe14 fill_pack_bg_tile_row_with_palette

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Write a2x32 strip of BG tile-map entries to destination r0. Use start tile r1, palette nibble r2&15, and row offset r3; tile indices wrap within a48-tile source row. Each destination row is contiguous64 bytes. Called by render_pack_card_name_to_bg_tile_row and the pack-label row path. This routine writes map halfwords, not glyph pixels or OBJ attributes.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080dc098 render_pack_card_count_to_sprite_vram

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Format the owned-card percentage for pack index r1 and owned count r2, then render it to destination r0. Equal owned/total or zero total gives100; zero owned gives0; other percentages are clamped to1..99. Use a13x2 line buffer, center two text layers and commit its tiles. render_pack_owned_count_to_bg_tile_row supplies BG character memory; the callee is destination-agnostic.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 080f68ec write_pack_obj_attr_by_dir_split

触发: R5_OLD_NAME_CLOSURE_COMPLETE_ASCII_REWRITE; 完整before由Root fresh Main367Fn绑定。

Append an affine double-size OBJ from packed XY r0, shape/size r1 and attr2 r2. The high16 bits of r3 give Q8 scale and low16 give angle modulo128 to write_obj_affine_rot_scale. Apply shape-dependent coordinate offsets, write OAM and the affine matrix, and increment their buffer counts; return without writing when OAM count128 or affine count32 is full. Called by render_pack_card_outline_obj when its scale differs from256.

`DOC_ONLY: preserve the exact native prototype, parameters, return storage and calling convention.`

## 段外指令 EOL

| PC | Owner | after |
|---|---|---|
| 080d62ce | pack_ui_show_all_opened_done | Draw the pack-card outline with OAM priority1 through render_pack_card_outline_obj. |
