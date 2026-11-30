# Refine Plates: F18-Seg-9

日期: 2026-11-28

51条after均ASCII且<=500；50既有重写/1个R4新leaf。D5E4正确PLATE单独KEEP。原始Function与实际R4有效Function分栏，签名doc-only，原生ABI/body不改。

## 080dbebc fill_pack_palette_hue_gradient

范围: NECESSARY_EXTERNAL_R5

```text
Update destination palette colors9..12 with saturated hues separated by45 degrees and offset by hue modulo360. Set color13 from white dimmed by a hue-dependent triangular factor through attenuate_pixel_value_in_buffer. Destination PALRAM is caller-selected.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dd748 reset_pack_scene_display

范围: OWNED

```text
Disable DISPCNT, reset BG2/BG3 affine matrices, reset the existing OBJ list/display resources, and clear BG scroll registers and shadows. Zero-fill exactly0x18000 bytes starting at06000000, covering BG and OBJ VRAM. No caller inputs are used.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dd770 render_overlay_oam_sprite_tiled

范围: OWNED

```text
Tile a rectangle into OAM entries; return the number emitted. r0 packs X/Y in low/high16, r1 packs width/height in8pixel tiles, r2 packs starting tile/palette, and r3 supplies priority. Choose supported power-of-two chunks via the shape/size matrix, shrinking unsupported dimensions; tile offsets use source stride16 tiles. Advance X/Y by chunk dimensions*8. No caller context pointer is consumed.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dd8b4 convert_gba_rgb555_to_hsv

范围: OWNED

```text
Convert u16 RGB555 r0 to HSV, writing u32 hue/saturation/value through r1/r2/r3. Expand each5bit channel by8; value is their maximum(0..248), saturation is255*(max-min)/max or0 for black. Compute integer hue from the maximum channel and wrap negative results by360. The output pointers are required.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dd980 convert_hsv_to_gba_rgb555

范围: OWNED

```text
Convert HSV r0/r1/r2(hue degrees, saturation, value) to packed RGB555. Use sector floor(hue/60), remainder of6*hue modulo360, and255-based saturation arithmetic to compute channel permutations. Invalid sectors outside0..5 produce black. Right-shift channels by3 and mask to5bits; inputs are not independently narrowed to u16/u8.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dda8c rotate_pixel_hue_in_buffer

范围: OWNED

```text
For low16(r2) RGB555 colors, decode source r0 to HSV, add unsigned high16(r2) to hue modulo360, convert back and write destination r1. Advance both buffers by2 bytes per color. Source and destination may coincide; no output-pointer return contract is defined.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddad8 attenuate_pixel_saturation_in_buffer

范围: OWNED

```text
Attenuate saturation for low16(r2) RGB555 colors from r0 to r1. First compute minimum HSV saturation(initial256), then amount=(minimum*high16(r2))>>8. Decode each color again, subtract this amount from saturation, preserve hue/value, reconvert and store. No saturation clamp is performed. This does not normalize brightness.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddb64 attenuate_pixel_value_in_buffer

范围: OWNED

```text
Attenuate value/brightness for low16(r2) RGB555 colors from r0 to r1. First compute minimum HSV value(initial256), then amount=(minimum*high16(r2))>>8. Decode each color again, subtract this amount from value, preserve hue/saturation, reconvert and store. No value clamp is performed.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddbf0 return_void_pack_page_stub_a

范围: OWNED

```text
Return immediately without reading inputs or changing state. The page-sequence driver calls this no-op before invoking a nonzero callback when its current index is neither0 nor2.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddbf4 return_void_pack_page_stub_b

范围: OWNED

```text
Return immediately without reading inputs or changing state. The page-sequence driver calls this no-op after its callback path when the current index is neither0 nor2.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddbf8 tick_pack_page_step

范围: OWNED

```text
Run callback table r0 at index=(u16(gPrng+204)>>6)&255, without an index clamp. Return1 if the selected pointer is NULL. Otherwise invoke it; any nonzero result advances the8bit index and clears companion packed fields at+204/+206/+207/+208 and UI+8 bit1. Return0 on the non-NULL path, including callback completion. The two direct helper calls are no-ops.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddcc4 init_pack_scene_full_state

范围: OWNED

```text
Clear0x728 bytes at pack_ui_state. Register02035FB0 as the OBJ-list buffer and reset display/VRAM state; bind gFsDecompBuf as the shared EWRAM context. Write1001 to gPrng+174, clear UI+2/+4, and clear UI+8 bit1. Return1. The clear count is bytes, not halfwords.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddd1c enter_pack_scene_from_list

范围: OWNED

```text
Call the full pack-scene initializer, then set u16 UI+2=1 and UI+8 bit1. Return1. This is the first callback of the entry sequence rooted at09E49588; the following callback dispatches the page selected by UI+2.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddd3c enter_pack_scene_from_shop

范围: OWNED

```text
Call the full pack-scene initializer, then set u16 UI+2=2 and UI+8 bit1. Return1. This is the first callback of the entry sequence rooted at09E49598; the following callback dispatches the page selected by UI+2.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddd5c dispatch_pack_page_state

范围: OWNED

```text
Dispatch the three-callback-plus-NULL page table using u16 UI+2, without clamping. NULL returns1. Only callback result exactly1 clears UI+4 and selects the next page: UI+8 bit1 chooses terminal3, otherwise restore UI+2 from UI+6; then store3 to UI+6. Return1 when the resulting UI+2 equals3, otherwise0.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dddb0 return_pack_page_step_complete

范围: R4_NEW_OWNED_FUNCTION

```text
Return1 without changing state. This4byte Thumb leaf is the third non-NULL callback in all three page-entry sequences; the sequence driver treats its nonzero result as step completion.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dddb4 tick_pack_scene_entry_sequence

范围: OWNED

```text
Run the page-sequence driver with the fixed table at09E49578: initialize the full scene, dispatch the selected page, return a completed step, then NULL. Forward the driver result. No caller table pointer is accepted.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dddc4 tick_pack_list_entry_sequence

范围: OWNED

```text
Run the page-sequence driver with the fixed table at09E49588: initialize entry state1, dispatch the selected page, return a completed step, then NULL. Forward the driver result. This wrapper does not directly render the exchange-DP page.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dddd4 tick_pack_shop_entry_sequence

范围: OWNED

```text
Run the page-sequence driver with the fixed table at09E49598: initialize entry state2, dispatch the selected page, return a completed step, then NULL. Forward the driver result. This wrapper does not directly process password input.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dddf0 init_pack_exchange_page_display

范围: OWNED

```text
Clear8 bytes at UI+0C and reset the pack-scene display/VRAM. Initialize the selection at UI+0E to0 and clear UI+10 status. Return1.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dde1c render_pack_exchange_page_text

范围: OWNED

```text
Initialize fixed text graphics, set BG0CNT=1C00, and configure a32x32 text buffer/font. Draw the raw ASCII strings Get Pack and Password at(32,16)/(32,32), upload text tiles to06000000, and fill all1024 entries of BG screenblock28 with sequential tile indices. Copy32 palette bytes from name_o_palette_data to BG PALRAM and initialize the blend. Return1.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dded8 tick_pack_exchange_fadein_step

范围: OWNED

```text
Write DISPCNT=1100 to enable BG0 and OBJ in mode0. Advance the blend by delta4. Return1 only when the blend helper returns exactly1, otherwise0. The value1100 does not enable BG1.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddef8 tick_pack_exchange_input_step

范围: OWNED

```text
Read repeated directional keys at gPrng+148: Down(bit80) selects1 and Up(bit40) selects0, with Up taking precedence. Draw the cursor at X8/Y16 or32. A(bit1) returns1; otherwise B(bit2) sets UI+10 bit0 and returns1. Return0 while no completion key is pressed. Selection is u16 UI+0E; the bits80/40 are not A/B.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddf80 tick_pack_exchange_fadeout_step

范围: OWNED

```text
Advance fadeout by delta4. Return0 until the helper returns exactly1; then clear DISPCNT and return1. Caller inputs are ignored.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddfa0 finalize_pack_exchange_page_state

范围: OWNED

```text
Finalize the exchange-choice result in UI+6. UI+10 bit0 selects3(cancel); otherwise selection UI+0E of0 selects1 and1 selects2. Other selection values leave UI+6 unchanged. Return1 in every case.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080ddfd8 dispatch_pack_exchange_substep

范围: OWNED

```text
Dispatch the six-callback-plus-NULL exchange table by u16 UI+4 without clamping. NULL returns1. For a non-NULL callback, any nonzero result increments UI+4; return0 regardless of that result. The two hidden existing Functions at080DDDF0/080DDE1C are its first callbacks.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de00c load_pack_palette_by_slot

范围: OWNED

```text
Clamp unsigned slot r0 to2. Copy32 bytes from the palette pointer array indexed by slot to OBJ PALRAM bank(slot+1), then overwrite colors1..8 of that bank with16 bytes from name_o_palette_data+2. Destination banks are1,2,3, not0,1,2 or BG PALRAM.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de064 compute_pack_row_slot_xy

范围: OWNED

```text
Return packed screen XY(low16=X, high16=Y) for unsigned row-slot r0 clamped to7: X=57+16*slot, Y=48. This returns coordinates, not a tile/palette/priority attribute.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de07c compute_pack_grid_slot_oam_xy

范围: OWNED

```text
Clamp unsigned index r0 to10 and add9. Return packed XY: X=((index+9)%5)*24+34; Y=(((index+9)%10)/5)*26+84. Coordinates are low16 X/high16 Y.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de0bc compute_pack_choice_cursor_xy

范围: OWNED

```text
Return packed screen XY for whether r0 is nonzero: X=163 and Y=85 when zero or110 otherwise. The low/high halves are coordinates, not hardware OAM flags.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de0d4 compute_pack_preview_slot_xy

范围: OWNED

```text
Clamp unsigned slot r0 to2 and return packed screen XY: X=8+80*slot, Y=146. The varying quantity is X, not Y; no tile or palette flags are encoded.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de0f0 encode_pack_selection_target

范围: OWNED

```text
Encode logical selection(r0,r1) as type/data(high/low16). Row3 yields type3/data=u16(r0); row2 yields type2/data0; otherwise r0==5 yields type1/data=u16(r1), and other inputs yield type0/data=u16(r0+5*r1+1). This is consumed as a selection target, not an OAM tile attribute.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de128 compute_pack_selection_target_xy

范围: OWNED

```text
Convert packed selection target r0(type high16/data low16) to screen XY. Type0 uses grid-slot XY; type1 uses choice XY then subtracts1; type2 returns fixed X143/Y145; type3 uses preview-slot XY then subtracts1; other types return0. The subtraction applies to the whole packed word.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de164 init_pack_selection_cursor_motion

范围: OWNED

```text
Initialize selection-cursor motion at UI+44. Convert the old signed logical coordinates to fromXY at+48/+4A, store low16(r0/r1) as new logical coordinates, force the new first coordinate to5 when signed row==2, and compute toXY at+4C/+4E. Set duration/countdown+50/+52 to7. Update target type+54 unless its type is2. No hardware OAM write occurs.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de1c8 tick_pack_slot_anim_frame

范围: OWNED

```text
Tick the selection-cursor countdown at UI+52 modulo65536. A key sets UI+140 bit3. When the decremented low16 count is zero, clear fromXY/toXY and duration at UI+48..+50, recompute the target type at+54, and return1; otherwise return0. The stored logical coordinates at UI+44/+46 are retained.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de22c init_pack_row_cursor_motion

范围: OWNED

```text
Initialize row-cursor motion at UI+30. Convert the previous first logical coordinate to fromXY+34/+36, store low16(r0/r1) at+30/+32, compute toXY+38/+3A from the new first coordinate, and set duration/countdown+3C/+3E to7. The XY helper ignores its r1 argument. No hardware OAM write occurs.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de27c decompress_pack_scene_gfx

范围: OWNED

```text
Load fixed pack-scene BG assets. Dereference the tile/map resource words and LZ77-decompress through the legacy bios_huff_uncomp symbol(actual SWI12) to BG VRAM06004020 and screenblock28 at0600E000. Dereference the palette word and copy64 bytes to BG palette rows14/15 at050001C0. The streams have10 LZ77 headers; neither destination is OBJ VRAM.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de2bc render_pack_dp_balance_bg

范围: OWNED

```text
Render current DP balance and localized DP suffix to BG tiles. Ignore caller r0; read02006C38 and clamp to99999999. Use UI+114 as the tile base, draw the number and game-string138F twice for foreground/shadow, clear640 destination bytes, and upload the10x2 text buffer. Write20 sequential tile indices into two10cell BG rows at0600F8E8 with64byte row stride. Return20.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080de3e8 render_pack_card_list_screen

范围: NECESSARY_EXTERNAL_R5

```text
Render the card-list screen: initialize font state, draw pack-name string1389, card-grid numbers/details and confirm labels, then call render_pack_dp_balance_bg and copy the palette. Caller r0 is ignored. This function coordinates the existing list-screen render helpers.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080df5c4 tick_pack_oam_slots_and_overlay

范围: NECESSARY_EXTERNAL_R5

```text
Append eight row-slot OAM entries using compute_pack_row_slot_xy. OR caller r0<<10 into the packed attr2 together with palette2 and the selected tile value. Render either auxiliary cover overlay while its countdown is nonzero, then decrement that countdown. The shared UI+0C pointer is computed internally. No caller context pointer is used.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080df7bc tick_pack_slot_cover_oam

范围: NECESSARY_EXTERNAL_R5

```text
Render the row-cursor motion state at UI+30. With zero duration, advance the blink phase modulo40 and emit compute_pack_row_slot_xy for its first20 phases; otherwise interpolate stored XY endpoints using elapsed/duration. OR caller r0<<10 with209D for the OAM entry. The row helper returns packed XY, not tile attributes.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dfa44 render_pack_slot_cover_oam_sprite

范围: NECESSARY_EXTERNAL_R5

```text
Draw13x2 tiles at the type2 selection target from compute_pack_selection_target_xy, using tile144/palette2. If UI+10E is nonzero, interpolate X from143 toward240 with UI+10C/UI+10E; Y stays145. Forward caller r0 as the tiled-OAM helper priority, not a context pointer.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dfaa8 render_pack_slot_overlay_oam0

范围: NECESSARY_EXTERNAL_R5

```text
Draw the slot0 overlay at compute_pack_row_slot_xy(0) plus X10/Y2. Read width/height from09E49698+10/+12 and the tile base from09E49684+12, with palette1. Forward caller r0 as the tiled-OAM helper priority. These parameters describe the existing ROM metadata, not a caller context pointer.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dfae4 render_pack_slot_overlay_oam1

范围: NECESSARY_EXTERNAL_R5

```text
Draw a9x2-tile overlay at compute_pack_preview_slot_xy(0), using tile320/palette2. Forward caller r0 as the tiled-OAM helper priority. The coordinate helper varies X and returns Y146; it does not supply a Y-only OAM attribute.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dfb08 render_pack_slot_overlay_oam2

范围: NECESSARY_EXTERNAL_R5

```text
Draw a9x2-tile overlay at compute_pack_preview_slot_xy(1), using tile329/palette2. Forward caller r0 as the tiled-OAM helper priority. The coordinate helper varies X and returns Y146; it does not supply a Y-only OAM attribute.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dfb2c render_pack_slot_overlay_oam3

范围: NECESSARY_EXTERNAL_R5

```text
Draw a9x2-tile overlay at compute_pack_preview_slot_xy(2), using tile338/palette2. Forward caller r0 as the tiled-OAM helper priority. The three sibling overlays use successive9-tile source ranges.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dfc18 init_pack_card_list_scene_display

范围: NECESSARY_EXTERNAL_R5

```text
Initialize the card-list display: set BG0/1/2 controls to1F02/1C07/5D89 and reset scroll. Load scene BG assets, draw the card-list interface, and load OBJ palettes for slots0..2. Complete row/text elements and render_pack_dp_balance_bg, then initialize the blend and return1. Caller inputs are ignored.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080dfcb0 tick_pack_card_select_slot_init_step

范围: NECESSARY_EXTERNAL_R5

```text
Initialize card-select cursor and overlay animation state, including init_pack_selection_cursor_motion on its existing flag path. Finish by updating the cover, brightness blend, cover sprite and row-slot OAM hub. Update UI animation/substep fields and return the completion flag.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080e00ac tick_pack_card_select_oam_attrs_step

范围: NECESSARY_EXTERNAL_R5

```text
Tick the card-select OAM-motion step. On countdown expiry, clear motion fields and use init_pack_row_cursor_motion for row<=6, selecting substep3; otherwise call init_pack_selection_cursor_motion(5,1) and select substep4. Finish with the cover/animation/row-slot draw helpers and return the completion flag.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080e0d40 tick_pack_reveal_card_name_step

范围: NECESSARY_EXTERNAL_R5

```text
Tick the revealed-card-name display. Update BG2 affine/blend state while its frame countdown runs. On completion, apply the existing conditional hand update, initialize puzzle state and call render_pack_dp_balance_bg. Expand localized format138E with the selected card name, create its text overlay, set UI+4 to27 and mark completion. Update the row-slot OAM hub and return the completion flag.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## 080f5a98 upload_pack_vram_and_palette

范围: NECESSARY_EXTERNAL_R5

```text
Load fixed font-style palette/tiles, ignoring caller inputs. Copy32 bytes from09CCD290 to BG and OBJ PALRAM bases05000000/05000200. Copy128 bytes from09CCD2B0 to BG06004000 and OBJ06010000. Clear color0 of both palettes. This helper does not consume a caller ROM source pointer.
```

原始与有效Function完整DTO及受控实测依据见primitive. 置信度high. 新leaf原始Function缺失，不把实际R4 Function当原始before。

## PLATE_KEEP

### 080dd5e4 tick_overlay_animation_step

```text
Advance the current overlay animation; return1 if the overlay is NULL or step4 completes, otherwise0. Steps0..3 initialize, interpolate, wait for input/flags, then interpolate out. Maintain step+0x1c, countdown+0x1e, X+0x20, Y+0x22 and status+0x24. The common draw path sets status bit0 only when the full input r0 equals1. Flags bit0 selects apply_overlay_bg_scroll_offset or render_text_overlay_oam, passing signed X/Y from+0x20/+0x22.
```

