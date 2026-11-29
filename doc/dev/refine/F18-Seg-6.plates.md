# F18-Seg-6 plates

日期:2026-11-28. 27条ASCII after,max429;4个Function改名,全部签名doc-only. 完整before/ABI/body/hash见机器原语.

## 0x080248a4 get_total_challenge_cleared_count

Scope:NECESSARY_EXTERNAL_R5. Before:get_total_challenge_cleared_count.
Signature doc-only:u32 get_total_challenge_cleared_count(void);

~~~text
Return the integer challenge-clear percentage used by collect_pack_unlock_progress and other callers. Sum the expert, duel-puzzle and standard challenge counts; scan that many four-byte records from EWRAM+0x6c3c and count byte0 low2bits equal to1. Return100*cleared/total through __divsi3. The historical function name is retained; no Function ABI or body change.
~~~

Evidence: asm/01_vija_scene_text.s:16030 (entry0x080248a4); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080da924 tick_pack_list_label_vram

Scope:OWNED. Before:tick_pack_list_label_vram.
Signature doc-only:u32 tick_pack_list_label_vram(void);

~~~text
Render the pack-list selection label to BG buffers. If the label helper returns1, set both scene control selectors to1 and choose step13; otherwise choose step14. Draw the outline, selected count, pulsing NEW badges/arrows, action labels and banners. Return1.
~~~

Evidence: asm/18_pack_card_info.s:9669 (entry0x080da924); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080da974 tick_pack_list_control_input

Scope:OWNED. Before:tick_pack_list_input_vertical.
Signature doc-only:u32 tick_pack_list_control_input(void);

~~~text
Handle pack-list control input while ticking the overlay. In input mode2, process masks2/1/0x10/0x20, change the two control choices or scene step, and start outline interpolation toward control X with Y152. Update transition flags and synchronization feedback. Draw the outline, count, NEW badges/arrows, action labels and banners. Return the accepted-transition flag.
~~~

Evidence: asm/18_pack_card_info.s:9708 (entry0x080da974); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dab24 tick_pack_list_confirm_input

Scope:OWNED. Before:tick_pack_list_confirm_input.
Signature doc-only:u32 tick_pack_list_confirm_input(void);

~~~text
Handle pack-list confirm input. In input mode2, mask1 issues synchronization feedback, selects display step16 and returns1; otherwise return0. Tick the overlay and draw the outline, count, pulsing NEW badges/arrows, action labels and banners every frame.
~~~

Evidence: asm/18_pack_card_info.s:9925 (entry0x080dab24); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dab8c tick_pack_list_control_outline_interp

Scope:OWNED. Before:tick_pack_list_scroll_interp_vertical.
Signature doc-only:u32 tick_pack_list_control_outline_interp(void);

~~~text
Tick pack-list control-outline interpolation and the overlay. Draw the outline, selected count, pulsing NEW badges/arrows, action labels and banners. If interpolation returns1, select display step13. Return the interpolation result. The preceding initializer supplies target X with fixed Y152; this is not vertical scrolling.
~~~

Evidence: asm/18_pack_card_info.s:9974 (entry0x080dab8c); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dabd0 tick_pack_list_overlay_scroll

Scope:OWNED. Before:tick_pack_list_overlay_scroll.
Signature doc-only:u32 tick_pack_list_overlay_scroll(void);

~~~text
Tick overlay mode1. When its result is1, initialize one-frame outline movement to the current control X,Y152, synchronously tick that interpolation until completion and select display step4. Draw selected count, pulsing NEW badges/arrows, action labels and banners at priorities0/0/1/3. Return the overlay result.
~~~

Evidence: asm/18_pack_card_info.s:10005 (entry0x080dabd0); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dac24 tick_pack_list_fadein_bg

Scope:OWNED. Before:tick_pack_list_fadein_bg.
Signature doc-only:u32 tick_pack_list_fadein_bg(void);

~~~text
Run a ten-frame BLDALPHA transition for the pack-list BG composition. Initialize priorities/blending once. For a nonpositive signed decremented counter, restore final BG priorities and blend registers. Only after that counter becomes negative, request scene2, clear initialization bit1 and select display step19. Draw action labels, NEW badges/arrows and banners with phase-dependent priorities. Return the negative-counter flag.
~~~

Evidence: asm/18_pack_card_info.s:10044 (entry0x080dac24); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dada8 tick_pack_list_overlay_anim

Scope:OWNED. Before:tick_pack_list_overlay_anim.
Signature doc-only:u32 tick_pack_list_overlay_anim(void);

~~~text
Tick the overlay with mode1 when input bit8 at the shared context+0x146 is clear, or mode0 when set. If the overlay returns1, select display step4. Draw the outline, selected count, pulsing NEW badges/arrows, action labels and banners every frame. Return the overlay result.
~~~

Evidence: asm/18_pack_card_info.s:10242 (entry0x080dada8); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dadf8 tick_pack_entry_reveal_timer

Scope:OWNED. Before:tick_pack_entry_reveal_timer.
Signature doc-only:u32 tick_pack_entry_reveal_timer(void);

~~~text
Tick a five-frame pack-entry delay. If initialization bit1 at pack_ui_state+0x724 is clear, set scene+6 to5 and set that bit. Decrement/store the u16 counter each call. When its low16 bits interpreted as signed are nonpositive, clear transition bits1:0 and return1; otherwise return0.
~~~

Evidence: asm/18_pack_card_info.s:10287 (entry0x080dadf8); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dae44 tick_pack_list_scene_step

Scope:OWNED. Before:tick_pack_list_scene_step.
Signature doc-only:u32 tick_pack_list_scene_step(void);

~~~text
Dispatch the current entry of pack_list_scene_step_callbacks using the u16 index at pack_ui_state+0x10. For a non-NULL callback, invoke it, increment the index if its result is nonzero, and return0. Return1 when the current entry is NULL. The existing21-callback table and terminator remain unchanged.
~~~

Evidence: asm/18_pack_card_info.s:10330 (entry0x080dae44); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dae7c get_pack_total_card_count

Scope:OWNED. Before:get_pack_total_card_count.
Signature doc-only:u32 get_pack_total_card_count(u32 pack_id);

~~~text
Return the card count for pack identifier r0. Clamp unsigned values above50 to50. For IDs45..50, return scene halfwords+0x26/+0x28/+0x2a/+0x2c/+0x2e/+0x30, respectively. Other IDs read u16 at pack_info_table+16*ID+4. The existing six-entry MOV-PC table uses even case addresses.
~~~

Evidence: asm/18_pack_card_info.s:10369 (entry0x080dae7c); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080daee4 check_pack_card_slot_filter

Scope:OWNED. Before:check_pack_card_slot_filter.
Signature doc-only:u32 check_pack_card_slot_filter(u32 card_id, u32 pack_id);

~~~text
Test card identifier r0 against special pack identifier r1. IDs45/46 require subtype0/1;47 requires subtype-category3 (fusion or effect fusion);48/49 require race23/22 (trap/spell);50 always matches. Return0 for every other pack ID. Read subtype at card_stats_table+22*cardID+16 and race at+12. Return a boolean; no ownership check is performed.
~~~

Evidence: asm/18_pack_card_info.s:10439 (entry0x080daee4); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dafc4 collect_pack_unlock_progress

Scope:OWNED. Before:aggregate_challenge_clear_stats.
Signature doc-only:void collect_pack_unlock_progress(void *summary16);

~~~text
Write a16-byte pack-unlock progress summary to r0: u32 at+0 is the u16 saved counter from EWRAM+0x6e34; u16 at+4 is the challenge-clear percentage. Write low12-bit opponent-win minima for consecutive groups of5,5,5,5,3 records from EWRAM+0x6e60 to halfwords+6/+8/+0xa/+0xc/+0xe. The minima, not maxima, feed pack unlock checks. No semantic return value.
~~~

Evidence: asm/18_pack_card_info.s:10568 (entry0x080dafc4); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db1b4 check_pack_slot_purchase_eligible

Scope:OWNED. Before:check_pack_slot_purchase_eligible.
Signature doc-only:u32 check_pack_slot_purchase_eligible(u32 pack_id, const void *summary16);

~~~text
Test whether pack identifier r0 is eligible for the selection list. For IDs0..50, use the existing51-entry even-address MOV-PC table to test the progress summary at r1; IDs0..10 are unconditional. Then also accept an already-set bit in the flag array at EWRAM+0x6e40, indexed by arithmetic r0>>4 and r0&15. Return a boolean. Out-of-range IDs skip the progress dispatch but still test that bit. No DP balance check.
~~~

Evidence: asm/18_pack_card_info.s:10841 (entry0x080db1b4); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db368 init_pack_scene_selection_state

Scope:OWNED. Before:init_pack_scene_selection_state.
Signature doc-only:u32 init_pack_scene_selection_state(void);

~~~text
Clear0x71c bytes starting at pack_ui_state+0x0c. Scan catalog card IDs and count spells, traps, fusion-category cards, subtype1 and subtype0 into scene+0x2e/+0x2c/+0x2a/+0x28/+0x26. Store the catalog last ID at scene+0x30, not an owned-card count. Build the pack selection list and reset the scene display. Return1.
~~~

Evidence: asm/18_pack_card_info.s:11067 (entry0x080db368); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db418 init_pack_card_detail_view

Scope:OWNED. Before:init_pack_card_detail_view.
Signature doc-only:u32 init_pack_card_detail_view(void);

~~~text
Reset the pack scene and BG scroll state, then load the detail BG3 tileset/map/palette resources. Return1. This is the second callback in the pack-shop scene-step table.
~~~

Evidence: asm/18_pack_card_info.s:11162 (entry0x080db418); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db428 tick_pack_fadeout_step

Scope:OWNED. Before:tick_pack_fadeout_step.
Signature doc-only:u32 tick_pack_fadeout_step(void);

~~~text
Write DISPCNT=0x0800 so only BG3 is enabled, then tick the blend fadeout with delta4. Return1 exactly when the blend helper returns1; otherwise return0.
~~~

Evidence: asm/18_pack_card_info.s:11176 (entry0x080db428); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db448 dispatch_pack_shop_scene_by_state

Scope:OWNED. Before:dispatch_pack_shop_scene_by_state.
Signature doc-only:u32 dispatch_pack_shop_scene_by_state(void);

~~~text
Dispatch the pack-shop scene selected by scene+0. States0/1/2/3 use the list/select/reveal/info drivers. If a chosen driver returns nonzero, copy requested scene+2 to active scene+0, set requested scene4 and clear scene step+4. Return1 exactly when the resulting active scene is4; otherwise return0. The callback invocation passes through invoke_r1.
~~~

Evidence: asm/18_pack_card_info.s:11196 (entry0x080db448); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db4bc tick_pack_fadein_step

Scope:OWNED. Before:tick_pack_fadein_step.
Signature doc-only:u32 tick_pack_fadein_step(void);

~~~text
Write DISPCNT=0x0800 so only BG3 is enabled, then tick blend fadein with delta4. If the blend helper returns1, clear DISPCNT and return1; otherwise return0.
~~~

Evidence: asm/18_pack_card_info.s:11269 (entry0x080db4bc); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db4e4 clear_pack_page_return_state

Scope:OWNED. Before:clear_pack_shop_scene_step.
Signature doc-only:u32 clear_pack_page_return_state(void);

~~~text
Set the u16 page return-state field at pack_ui_state+6 to0 and return1. The enclosing page dispatcher copies this field to the active page at+2 on normal completion. This is distinct from the animation-step index at pack_ui_state+4.
~~~

Evidence: asm/18_pack_card_info.s:11297 (entry0x080db4e4); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db4f4 build_pack_slot_selection_list

Scope:OWNED. Before:build_pack_slot_selection_list.
Signature doc-only:void build_pack_slot_selection_list(void);

~~~text
Cache nonzero inventory-count nibbles for catalog IDs into card_owned_presence_bitmap. Collect the pack-unlock summary, then scan pack IDs0..50. For eligible nonempty packs, append a32-byte scene entry with pack ID, zero quantity, owned count and inverse-unlocked bit0. Clear list totals, initialize rarity-stream base/end to the shared work buffer, and set transition bit0. No semantic return value.
~~~

Evidence: asm/18_pack_card_info.s:11308 (entry0x080db4f4); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db5fc count_owned_cards_in_pack_slot

Scope:OWNED. Before:count_owned_cards_in_pack_slot.
Signature doc-only:u32 count_owned_cards_in_pack_slot(u32 pack_id);

~~~text
Count owned card entries in pack identifier r0. For a fixed pack list, convert each internal card ID, add the low two variation bits in the next halfword, and test its cached presence bit. For a filter pack with a NULL list pointer, scan catalog IDs and test both the special-pack filter and cached presence. Return the number of matching present entries, not summed inventory quantities.
~~~

Evidence: asm/18_pack_card_info.s:11452 (entry0x080db5fc); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db6b8 increment_pack_slot_selection_count

Scope:OWNED. Before:increment_pack_slot_selection_count.
Signature doc-only:void increment_pack_slot_selection_count(u32 entry_index, u32 delta);

~~~text
Increase selection totals for list-entry index r0 by delta r1. Read its pack metadata price and cards-per-pack-minus-one. Add delta to scene+0x0a, price*delta to scene+0x0c, and (metadata+2+1)*delta to the u16 total at pack_ui_state+0x6f8. No bounds or saturation check. No semantic return value.
~~~

Evidence: asm/18_pack_card_info.s:11559 (entry0x080db6b8); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db700 decrement_pack_slot_selection_count

Scope:OWNED. Before:decrement_pack_slot_selection_count.
Signature doc-only:void decrement_pack_slot_selection_count(u32 entry_index, u32 delta);

~~~text
Decrease selection totals for list-entry index r0 by delta r1. Subtract delta from scene+0x0a, price*delta from scene+0x0c, and (pack metadata+2+1)*delta from the u16 total at pack_ui_state+0x6f8. No underflow check. No semantic return value.
~~~

Evidence: asm/18_pack_card_info.s:11604 (entry0x080db700); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080db748 recompute_pack_selection_totals

Scope:OWNED. Before:recompute_pack_selection_totals.
Signature doc-only:void recompute_pack_selection_totals(void);

~~~text
Recompute selection totals from all scene entries. Zero the selected-pack count at scene+0x0a, total price at scene+0x0c and selected-card total at pack_ui_state+0x6f8. For each32-byte entry, use its quantity at+0x18 with metadata price and cards-per-pack-minus-one to accumulate those totals. No semantic return value.
~~~

Evidence: asm/18_pack_card_info.s:11649 (entry0x080db748); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dc884 tick_pack_animation_step

Scope:NECESSARY_EXTERNAL_R5. Before:tick_pack_animation_step.
Signature doc-only:u32 tick_pack_animation_step(void);

~~~text
Dispatch the current pack_shop_scene_step_callbacks entry using the u16 index at pack_ui_state+4. If the current pointer is NULL, return1. Otherwise invoke it, increment that index when the callback returns nonzero, and return0 for this call, including the call that advances onto NULL. No bounds check.
~~~

Evidence: asm/18_pack_card_info.s:14082 (entry0x080dc884); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 0x080dcae0 set_pack_slot_flag_bit

Scope:NECESSARY_EXTERNAL_R5. Before:set_pack_slot_flag_bit.
Signature doc-only:u32 set_pack_slot_flag_bit(u32 card_id);

~~~text
Set the presence bit for full card identifier r0 in the EWRAM card_owned_presence_bitmap. Use the u16 at base+2*(r0>>4) and mask1<<(r0&15), preserving every other bit. The index is not limited to the high nibble of an8-bit input. Return the updated bitmap halfword in r0; no bounds check.
~~~

Evidence: asm/18_pack_card_info.s:14481 (entry0x080dcae0); Complete current body and direct/indirect consumers are bound to Root Before1; major corrections are expanded in the R6 support record.

## 原生守恒

27PLATE+161word EOL+1external EOL=189comments. 不修改native签名、原值、Instruction、body、TMode、95LAB和48B对齐. 三个原DEFAULT odd同ID自动名更新与DAE45新增DATA触发after-DEFAULT分列.
