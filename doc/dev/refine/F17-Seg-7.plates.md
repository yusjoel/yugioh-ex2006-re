# Refine Plates: F17-Seg-7

10PLATE, 0instruction EOL; 235word EOL见slots. Registry完整RENAMES1831条/1831unique, 10现有tuple精确替换, append0. D25E0现plate完整保持. 所有after ASCII<=500, 参数仅文档, native ABI保持.

## 080d1bb4 rebuild_zone_card_list_for_filter

- scope: SEGMENT; before name: dispatch_zone_card_anim_by_type
- evidence: asm/17_duelfield_pack_frame.s:12206; confidence high
- doc signature only: void rebuild_zone_card_list_for_filter(void);
- registry existing tuple line: 6174; full exact before在原语before_full_function

```text
Rebuild zone-card list for filter0..6. Filter0 reloads up to five original entries. Filters1..6 collect visible records with subtype categories0,1,2,3,7,8 into DuelCtx+0x2a00. Reset count/window/selection fields, reload images/icons, clear badge caches and refresh detail/footer. The filtered-image loop shares one visibility flag. An empty filtered list invalidates the detail cache and clears display VRAM. No incoming arguments.
```

## 080d2390 tick_zone_card_list_filter_input

- scope: SEGMENT; before name: tick_zone_card_anim_state
- evidence: asm/17_duelfield_pack_frame.s:12489; confidence high
- doc signature only: u32 tick_zone_card_list_filter_input(void);
- registry existing tuple line: 6183; full exact before在原语before_full_function

```text
Tick filter input using the shared list step. At step0 Left/Right wrap the filter selector through0..6; Up/Down and B select or leave list modes and request input feedback. Step1 advances to2; step2 calls rebuild_zone_card_list_for_filter, clears state bit1 and resets step0. Every path returns1. No incoming arguments.
```

## 080d2634 remove_zone_list_aux_record

- scope: SEGMENT; before name: update_zone_anim_queue_entry
- evidence: asm/17_duelfield_pack_frame.s:12852; confidence high
- doc signature only: u32 remove_zone_list_aux_record(u32 record_index);
- registry existing tuple line: 6331; full exact before在原语before_full_function

```text
Remove the first auxiliary u16 record matching the full r0 value from DuelCtx+0x2e00, bounded by the u8 count at+0x2e40. After the match, move subsequent records one element toward the front and decrement the count once. Return1 when found, otherwise0. Entry r1 is overwritten with the loop index; it is not an input parameter.
```

## 080d2690 tick_zone_card_list_field_view

- scope: SEGMENT; before name: dispatch_zone_card_anim_by_subtype
- evidence: asm/17_duelfield_pack_frame.s:12906; confidence high
- doc signature only: u32 tick_zone_card_list_field_view(void);
- registry existing tuple line: 6322; full exact before在原语before_full_function

```text
Tick field view using u8 DuelCtx+0x2f4e. Show field-card information and clear the list map, then poll held L for field HUD/cursor control; a selected field card can enter the description-window effect. Recreate the list window/panel and selected detail on return. Phase5 or an invalid phase resets0 and returns0; other phases return1. No incoming arguments.
```

## 080d2a08 tick_zone_card_list_description_window

- scope: SEGMENT; before name: dispatch_zone_card_anim_by_type_alt
- evidence: asm/17_duelfield_pack_frame.s:12953; confidence high
- doc signature only: u32 tick_zone_card_list_description_window(void);
- registry existing tuple line: 6208; full exact before在原语before_full_function

```text
Tick selected-card description using u8 DuelCtx+0x2f4f. Resolve the current original/filtered record, initialize scroll text and two windows, step BLDY0,2,4,6,8, and tick the description scroller. Restore BLDY8,6,4,2,0, disable the windows and restore the field window. Phases0..6 return1; the following/default phase clears the state and returns0. No incoming arguments.
```

## 080d2c60 tick_zone_card_list_info_page

- scope: SEGMENT; before name: tick_zone_card_detail_view
- evidence: asm/17_duelfield_pack_frame.s:13052; confidence high
- doc signature only: u32 tick_zone_card_list_info_page(void);
- registry existing tuple line: 6171; full exact before在原语before_full_function

```text
Open and return from the selected card-info page using action phaseDuelCtx+0x2f4e. Phase0 waits for field fade-in, resolves the current original/filtered record and opens its u16 card ID with saved display/UI contexts. Phase1 ticks the page. Phase2 rebuilds field/list/detail and windows. Phase3 waits for fade-out and clears field flagbit4. Phases0..3 return1; default resetsphase0 and returns0. No incoming arguments.
```

## 0801e6f4 open_card_info_page_from_list

- scope: EXTERNAL_R5; before name: open_card_info_page_from_list
- evidence: asm/01_vija_scene_text.s:3743; confidence high
- doc signature only: Existing native signature unchanged; externalR5 PLATE-only correction.
- registry existing tuple line: 3355; full exact before在原语before_full_function

```text
Open the card-info page from a card-list context, including tick_zone_card_list_info_page. Truncate card_id and origin_page to u16, call card_list_on_select_to_info_page with those values and the unchanged r2/r3 context pointers, then set gCardInfoPageState bit2. No return value.
```

## 080d3820 advance_zone_card_anim

- scope: EXTERNAL_R5; before name: advance_zone_card_anim
- evidence: asm/17_duelfield_pack_frame.s:14613; confidence high
- doc signature only: Existing native signature unchanged; externalR5 PLATE-only correction.
- registry existing tuple line: 6195; full exact before在原语before_full_function

```text
Tail wrapper used by tick_zone_card_list_view. Call tick_zone_card_list_filter_input, then branch to exit_zone_tick_frame to finish the current zone-tick frame. It prepares no incoming arguments and has no local stack frame.
```

## 080d4268 setup_zone_slot_sorted_view

- scope: EXTERNAL_R5; before name: setup_zone_slot_sorted_view
- evidence: asm/17_duelfield_pack_frame.s:15989; confidence high
- doc signature only: Existing native signature unchanged; externalR5 PLATE-only correction.
- registry existing tuple line: 6405; full exact before在原语before_full_function

```text
Prepare sorted zone-card list from DuelCtx. A zero selector at u16+0x2f52 bits12:5 fills original list+0x2800 with ordinal record indices; otherwise quicksort it. Build the inverse-position map at+0x2c00. For a nonzero filter call rebuild_zone_card_list_for_filter; otherwise load up to five original images/icons, clear badge caches and reset window/selection fields, then refresh selected detail. No incoming arguments.
```

## 080ee3a8 apply_palette_offset_to_tile_row

- scope: EXTERNAL_R5_PARAMETER_CORRECTION; before name: apply_palette_offset_to_tile_row
- evidence: asm/20_anim_jp_tileblit.s:9132 @080ee3a8, asm/20_anim_jp_tileblit.s @080ee3b8..080ee3d0, asm/20_anim_jp_tileblit.s @080ee3d8..080ee422; confidence high
- doc signature only: void apply_palette_offset_to_tile_row(void *dst,const void *src,u32 packed_size,u32 bank_add,u32 tile_add);
- registry existing tuple line: 5580; full exact before在原语before_full_function

```text
Copy a packed BG tilemap rectangle: r0=destination, r1=source, r2 low8=width and high8=height, bank=u8(r3), tile_add=u16(fifth argument). Source entries are contiguous; destination rows advance0x40 bytes. Only src&0x3ff!=0 writes u16(((src+tile_add)&0xfff)|((src&0xf000)+(bank<<12))). A skipped entry leaves its destination unchanged. The bank addend is8-bit, not masked to4 bits. No return value.
```
