# F18-Seg-3 Plates

日期: 2026-11-29. 21条PLATE与8条instruction EOL均ASCII. 签名仅文档, native ABI/body不变.

## 080d7c88 tick_pack_info_card_scroll_step

Role: OWNED_CURRENT. Signature: `u32 tick_pack_info_card_scroll_step(void);`

Evidence: asm/18_pack_card_info.s:3841..3874; confidence high.

```text
Tick outline interpolation. When its result equals1, choose layout1 for control row2 or layout0 otherwise and set display step4. Draw outline priority0, OK markers priority0 and Exchange/Return labels priority1 each frame. Return the interpolation result.
```

## 080d7cd8 tick_pack_info_card_select_toggle

Role: OWNED_CURRENT. Signature: `u32 tick_pack_info_card_select_toggle(void);`

Evidence: asm/18_pack_card_info.s:3881..3983; confidence high.

```text
Toggle the focused selection bit and its record/global counts. The normal path flips the total-DP buffer bit, refreshes its BG text/map, draws outline/OK/action OAM and sets step4. If adding fails the purchase-limit check, keep the bit clear, focus control row2/column1 with layout1, finish a1-frame X120,Y152 interpolation inline and set step10, bypassing normal refresh/OAM. Return1.
```

## 080d7dbc tick_pack_card_info_selection_input

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_selection_input(void);`

Evidence: asm/18_pack_card_info.s:3991..4140; confidence high.

```text
If all ten record bits are selected, clear them and decrement counts; otherwise add each missing selection while its purchase-limit check succeeds. On failure, retain completed changes, focus control row2/column1 with layout1, finish a1-frame X120,Y152 interpolation inline and set step10, bypassing normal refresh/OAM. A completed loop flips the total-DP buffer, refreshes text/map, draws outline/OK/action OAM and sets step4. Return1.
```

## 080d7ef4 tick_pack_card_info_label_vram

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_label_vram(void);`

Evidence: asm/18_pack_card_info.s:4149..4181; confidence high.

```text
Render the pack-info selection label using tile bases0x140/0x180. If the helper returns1, focus control row2/column1 and set step9; otherwise set step10. Draw outline priority0, OK markers priority0 and Exchange/Return labels priority1. Return1.
```

## 080d7f3c tick_pack_card_info_input_with_scroll

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_input_with_scroll(void);`

Evidence: asm/18_pack_card_info.s:4186..4385; confidence high.

```text
Tick the overlay and accept control-row keys only in overlay state2. B/A can set steps11/12/14; left/right switch columns using8-frame X40/120,Y152 interpolation or issue one boundary-feedback event via scene flag bit5. Clear that latch on a transition or released direction keys. Always draw outline/OK/action OAM at priorities0/0/1. Return1 on a control transition, otherwise0.
```

## 080d80d4 tick_pack_card_info_overlay_scroll

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_overlay_scroll(void);`

Evidence: asm/18_pack_card_info.s:4393..4422; confidence high.

```text
Tick the overlay with argument1. If its result equals1, start a1-frame interpolation to X40/120 from the selected control column and Y152, finish it inline and set display step4. Draw OK markers at priority0 and Exchange/Return labels at priority1. Return the overlay result.
```

## 080d811c tick_pack_card_info_confirm_input

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_confirm_input(void);`

Evidence: asm/18_pack_card_info.s:4428..4464; confidence high.

```text
When the overlay is in state2 and key bit0 is set, issue feedback0x24, set display step12 and return1; otherwise return0. Always tick the overlay with argument0 and draw outline priority0, OK markers priority0 and Exchange/Return labels priority1.
```

## 080d8178 tick_pack_card_info_scroll_interp

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_scroll_interp(void);`

Evidence: asm/18_pack_card_info.s:4473..4493; confidence high.

```text
Tick outline interpolation, tick the overlay with argument0, and draw outline priority0, OK markers priority0 and Exchange/Return labels priority1. If the interpolation result equals1, set display step9. Return that result.
```

## 080d81b0 tick_pack_card_info_fadein_bg_a

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_fadein_bg_a(void);`

Evidence: asm/18_pack_card_info.s:4500..4678; confidence high.

```text
Initialize the BG-priority/BLDCNT0x1748/BLDALPHA0x1000 preset and a10-frame counter once using scene flag bit1. Decrement the signed halfword each call. Positive values blend with q=16*counter/10; nonpositive values install final BG priorities, BLDCNT0x3f3f, BLDALPHA0x1010 and DISPCNT0x0800. Only a negative counter sets page mode0, restores saved focus, clears init bit1, sets step15 and returns1. Always draw outline/OK/action OAM at priorities1/1/2.
```

## 080d8330 tick_pack_card_info_fadein_bg_b

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_info_fadein_bg_b(void);`

Evidence: asm/18_pack_card_info.s:4696..4877; confidence high.

```text
Initialize the BG-priority/BLDCNT0x1748/BLDALPHA0x1000 preset and a10-frame counter once using scene flag bit1. Decrement the signed halfword each call. Positive values blend with q=16*counter/10; nonpositive values install final BG priorities, BLDCNT0x3f3f, BLDALPHA0x1010 and DISPCNT0x0800. Only a negative counter stores the selected packID at scene+0x20, sets page mode2, clears init bit1, sets step15 and returns1. Always draw outline/OK/action OAM at priorities1/1/2.
```

## 080d84b8 tick_pack_frame_delay_counter

Role: OWNED_CURRENT. Signature: `u32 tick_pack_frame_delay_counter(void);`

Evidence: asm/18_pack_card_info.s:4903..4937; confidence high.

```text
On the first call, set the scene counter to5 and scene flag bit1. Decrement the signed halfword on every call, including initialization. If the decremented value is nonpositive, clear init bit1 and return1; otherwise return0. No display-step field is written.
```

## 080d8504 tick_pack_card_select_step

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_select_step(void);`

Evidence: asm/18_pack_card_info.s:4946..4975; confidence high.

```text
Dispatch pack_card_info_step_callbacks by the u16 display step at pack_ui_state+0x10. A NULL cell returns1. Otherwise invoke the Thumb callback, increment the current step when its return is nonzero, and return0. The existing table has17 callbacks plus NULL; no local bounds check is applied.
```

## 080d853c build_pack_card_select_slot_data

Role: OWNED_CURRENT. Signature: `u32 build_pack_card_select_slot_data(u32 pack_id, u32 tier_mask);`

Evidence: asm/18_pack_card_info.s:4985..5218; confidence high.

```text
Build candidates in gFsDecompBuf from the pack card list, or cardIDs1..2080 passing the pack filter when no list exists. r0 is packID and r1 is tier mask; r2/r3 are not consumed. In4-byte-stride entries update only low16: tier bits2:0, missing-inventory flag bit3 and cardID bits15:4; retain high16. With no list, mask1 includes owned and missing cards; other masks restrict to missing cards. Return the candidate count.
```

## 080d8704 sample_pack_card_select_slots

Role: OWNED_CURRENT. Signature: `void sample_pack_card_select_slots(u32 *output, u32 candidate_count, u32 output_count);`

Evidence: asm/18_pack_card_info.s:5231..5333; confidence high.

```text
Sample candidate words from gFsDecompBuf into output r0; r1 is candidate count and r2 is output count. Do nothing for a zero count. Each draw uses rand15 modulo candidate count and compares cardID bits15:4 with all earlier output entries. Retry duplicates while the failed-draw counter is at most999; accept the candidate after the1000th duplicate. The candidate array is not shuffled in place. No return value is defined.
```

## 080d87d0 init_pack_confirm_panel_overlay

Role: OWNED_CURRENT. Signature: `u32 init_pack_confirm_panel_overlay(void);`

Evidence: asm/18_pack_card_info.s:5348..5368;15986..16062; confidence high.

```text
Initialize the overlay at pack_ui_state+0x6d0 using gFsDecompBuf, tile bits0, palette row15 and fifth-argument flags0x0e. The shared initializer clears0x28 bytes and snapshots OBJ palette row15. Reset the display-step halfword at pack_ui_state+0x10 to0 and return1.
```

## 080d8804 init_pack_saving_text_overlay

Role: OWNED_CURRENT. Signature: `u32 init_pack_saving_text_overlay(void);`

Evidence: asm/18_pack_card_info.s:5381..5412;16233..16310; confidence high.

```text
Reset BG scroll registers and shadows. Resolve logical string0x13f6, master row1085, for the low3 language bits of gSettings; EN is the Saving... power/Game Pak warning. Call text_overlay_create with packed text-area dimensions30x16, second argument0 and the localized pointer. Set display step1 and return1.
```

## 080d8868 tick_pack_card_flip_wait

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_flip_wait(void);`

Evidence: asm/18_pack_card_info.s:5438..5464; confidence high.

```text
Set OBJ-enable bit12 in DISPCNT, then tick the current overlay with argument0. Read the overlay pointer at gPrng+0x1d0. If its state halfword+0x1c equals2, set display step2 and return1; otherwise return0. This function does not write BLDALPHA.
```

## 080d88a8 tick_pack_card_reveal_slot_loop

Role: OWNED_CURRENT. Signature: `u32 tick_pack_card_reveal_slot_loop(void);`

Evidence: asm/18_pack_card_info.s:5486..5725; confidence high.

```text
Build a rarity-request stream in gVijaState for selected bits0..9 of records with nonzero selected count. Construct a ten-tier profile, perform100 unequal-index random swaps, and emit4-byte-stride entries containing packID low7, cards_per low4 and tier high4. Call set_card_flag_bit with the packID. Store stream base/end at UI+0x6fc/+0x700, initialize sampled-card output write cursor UI+0x704 to the end, and clear UI+0x6fa. Tick the overlay, set display step3 and return1.
```

## 080d8a88 build_pack_card_select_slots_for_pack

Role: NECESSARY_EXTERNAL_R5. Signature: `u32 build_pack_card_select_slots_for_pack(void);`

Evidence: asm/18_pack_card_info.s:5744..5906; confidence high.

```text
Process one rarity-request entry. Use its packID/tier to build candidates, weaken an empty noncommon tier mask as encoded, and call sample_pack_card_select_slots for the special card and remaining common cards. Perform1000 random swaps within the generated cards for this entry. Advance the stream index, set display step4 when all requested packs are processed, tick the overlay and return the completion flag.
```

## 080d8d4c tick_pack_duel_puzzle_step

Role: NECESSARY_EXTERNAL_R5. Signature: `u32 tick_pack_duel_puzzle_step(void);`

Evidence: asm/18_pack_card_info.s:6143..6172; confidence high.

```text
Dispatch pack_card_reveal_step_callbacks by the u16 display step at pack_ui_state+0x10. A NULL cell returns1. Otherwise invoke the Thumb callback, increment the current step if its result is nonzero, and return0. The table has9 callbacks plus NULL, with no local bounds check. The historical function name is retained.
```

## 080dc6bc render_pack_selection_label_to_bg_vram

Role: NECESSARY_EXTERNAL_R5. Signature: `u32 render_pack_selection_label_to_bg_vram(u32 yes_tile, u32 no_tile);`

Evidence: asm/18_pack_card_info.s:14152..14310; actual raw strings13F2/13F3/13F4/7D2/7D3; confidence high.

```text
Recompute selection totals. With no packs selected show string0x13f4. If balance u32[EWRAM+0x6c38] is below scene cost+0xc, show0x13f2; otherwise show0x13f3 and return1. Every path calls text_overlay_create with30x16 dimensions. Only the affordable selected path renders YES/NO at OBJ VRAM0x06010000 plus each input tile index r0/r1 shifted5. Return0 on empty or insufficient selection. Called by tick_pack_card_info_label_vram.
```

## Instruction EOL

- 080d8574: `Internal constant1 is stored in r10. The builder consumes r0 packID and r1 tier mask; incoming r2/r3 are not parameters.`

- 080d85d2: `Store cardID bits15:4 while retaining the low4 metadata bits; the new-card bit3 is assigned later at080d8602. Upper16 remains unchanged.`

- 080d879c: `Retry a duplicate while the failed-draw count is at most999. After the1000th duplicate, fall through and accept that candidate.`

- 080d87a8: `Copy the sampled candidate word to the current output pointer. The candidate pool is not shuffled in place.`

- 080d883a: `text_overlay_create(0x0010001e,0,localized_text): configured text-area dimensions30x16, not screen XY.`

- 080d8878: `Set OBJ-enable bit12 in DISPCNT at0x04000000. This is not a BLDALPHA write.`

- 080d8a34: `Pass the record packID to set_card_flag_bit once for this selected pack record, not once per drawn card.`

- 080d8a4a: `Store the generated stream end at pack_scene_state+0x6f4, equal to pack_ui_state+0x700.`

## External source EOL

- 080d8d78: `Nine Thumb reveal/deal callbacks plus NULL, indexed by the u16 display step at pack_ui_state+0x10; NULL returns1, callback path returns0.`; keep its DEFAULT name and ID.
