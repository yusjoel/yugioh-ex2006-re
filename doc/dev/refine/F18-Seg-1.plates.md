# F18-Seg-1 Plates

日期: 2026-11-28. 全13PLATE为ASCII且<=500字符. 签名仅文档, 不改native ABI/body.

## 080d5e84 render_pack_card_info_frame_row

- Before name: `render_pack_card_info_frame_row`.
- Signature: `u32 render_pack_card_info_frame_row(void);`.
- Characters: 287.

```text
Initialize the current descriptor reveal. Draw at most five medium card frames and set the reveal counter at pack_ui_state+0x708 to10+4*min(count-1,4). Draw outline at priority1 and card slots at priority3, update the name-strip scroll, write BLDCNT=0x23f and set display step6. Return1.
```

## 080d5f38 tick_pack_card_reveal_frame

- Before name: `tick_pack_card_reveal_frame`.
- Signature: `u32 tick_pack_card_reveal_frame(void);`.
- Characters: 439.

```text
Tick up to five revealed entries using the signed counter at pack_ui_state+0x708 and four-frame stagger. Apply Q8 X-scale and AOB alpha phases. At zero set reveal-bitmap bits for record card IDs and refresh the owned-count text buffer. Past the descriptor-dependent negative threshold, set descriptor bit7, initialize AOB/text and select step2. Update NEW badges, outline, card/AOB and slot OAM and name scroll. Return the completion flag.
```

## 080d6290 show_pack_all_opened_dialog

- Before name: `pack_ui_show_all_opened_done`.
- Signature: `u32 show_pack_all_opened_dialog(void);`.
- Characters: 301.

```text
Show localized logical string0x13f7, Opened all packs., through text_overlay_create((10<<16)|30,0,text). Resolve the master row and language through game_str_pointer_table and game_str_ja. Draw action labels and outline at priority1 and card slots at priority3. Set pack_ui_state+0x10 to8 and return1.
```

## 080d6304 tick_pack_card_overlay_intro

- Before name: `tick_pack_card_overlay_intro`.
- Signature: `u32 tick_pack_card_overlay_intro(void);`.
- Characters: 274.

```text
Handle A/B presses from gPrng+0x148 for the all-opened overlay. Either key installs an8-frame counter, BLDCNT=0x3fbf, BLDY=0 and display step9, then returns1; otherwise return0. In every path tick the overlay with argument0 and draw action labels, outline and card-slot OAM.
```

## 080d6374 tick_pack_card_reveal_fade_in

- Before name: `tick_pack_card_reveal_fade_in`.
- Signature: `u32 tick_pack_card_reveal_fade_in(void);`.
- Characters: 394.

```text
Decrement the signed scene counter and write BLDY=16-counter*16/8. At zero, mark unprocessed descriptor records and set their card-ID reveal-bitmap bits, refresh nearby slot markers, static frame and labels, then drain overlay updates with argument1 until complete. Install counter16, BLDY16 and display step10. Draw action labels, outline and card slots. Return1 only for this completion path.
```

## 080d64e4 tick_pack_card_bldy_fade_out

- Before name: `tick_pack_card_bldy_fade_out`.
- Signature: `u32 tick_pack_card_bldy_fade_out(void);`.
- Characters: 268.

```text
Decrement the signed scene counter and write BLDY=counter*16/16. At zero restore BLDCNT=0x3f, clear BLDY, select display step2 and return1; otherwise return0. Draw action labels, outline and card-slot OAM and update the NEW-badge palette through the count0 pulse call.
```

## 080d6548 tick_pack_card_alpha_crossfade

- Before name: `tick_pack_card_bldalpha_fade_in_with_spin`.
- Signature: `u32 tick_pack_card_alpha_crossfade(void);`.
- Characters: 378.

```text
Decrement the signed counter. While positive, write complementary BLDALPHA coefficients based on counter*16/16. At zero or below install BG0/1/2/3 priorities0/2/1/3, BLDCNT=0x3f, BLDALPHA=0x1010 and DISPCNT=0x800. Only a negative counter selects step19 and returns1; zero returns0. Draw action labels and card slots and update the NEW-badge palette; no rotation angle is passed.
```

## 080d6628 tick_pack_card_scroll_label_with_aob

- Before name: `tick_pack_card_scroll_label_with_aob`.
- Signature: `u32 tick_pack_card_scroll_label_with_aob(void);`.
- Characters: 406.

```text
Tick outline interpolation while fading BLDY and resizing WIN0/WIN1. On completion clear the scene counter, set BLDY4 and final vertical bounds16..48/112..144, render default labels, choose outline layout2, clear name-buffer bit7, render the selected name into buffer0 and select step13. Draw labels, outline, descriptor AOB and card slots and update the NEW-badge palette. Return interpolation completion.
```

## 080d6774 init_pack_card_overview_return_scroll

- Before name: `open_pack_next_card_with_scroll`.
- Signature: `void init_pack_card_overview_return_scroll(void);`.
- Characters: 311.

```text
Initialize overview-return outline interpolation toward X20,Y80 over8 frames. Read name-buffer bit7 from pack_ui_state+0x724 and clear that card-name BG buffer using card ID0 and flags0. Set the scene counter to8. This initializer does not advance either selected-card or descriptor index and returns no status.
```

## 080d67a8 tick_pack_card_scroll_by_nav_input

- Before name: `tick_pack_card_scroll_by_nav_input`.
- Signature: `u32 tick_pack_card_scroll_by_nav_input(void);`.
- Characters: 427.

```text
Handle card-view A/B and directional presses from gPrng+0x148. Select return-scroll, detail-page, within-row or adjacent-descriptor transitions after index and descriptor-bit7 checks. Use held directions at+0x146 and scene flag bit5 to gate boundary feedback. Draw labels, outline and card slots, conditionally tick AOB/update the NEW palette, and update name/palette strips. Return1 when a transition was selected; otherwise0.
```

## 080d6a90 tick_pack_card_scroll_final_step

- Before name: `tick_pack_card_scroll_final_step`.
- Signature: `u32 tick_pack_card_scroll_final_step(void);`.
- Characters: 322.

```text
Tick final outline interpolation. On completion toggle name-buffer bit7, render the selected packed entry card ID and low3 flags into that buffer and select display step13. Draw action labels, outline, descriptor AOB and card-slot OAM; update the NEW-badge palette and name/palette strips. Return interpolation completion.
```

## 080d6b50 tick_pack_card_scroll_slot_fill_with_aob

- Before name: `tick_pack_card_scroll_slot_fill_with_aob`.
- Signature: `u32 tick_pack_card_scroll_slot_fill_with_aob(void);`.
- Characters: 433.

```text
Tick outline interpolation while fading BLDY and resizing label windows. On completion refresh descriptor labels, choose layout0, clear selected-card index, fill slot markers and restore BLDCNT0x23f, BLDY0, BLDALPHA0x10, WININ/WINOUT0x3f3f and full-screen bounds; clear DISPCNT window-enable bits and select step2. Draw labels, outline, descriptor AOB and card slots and update the NEW-badge palette. Return interpolation completion.
```

## 080d6cc4 enter_pack_card_info_page

- Before name: `enter_pack_card_info_page`.
- Signature: `u32 enter_pack_card_info_page(void);`.
- Characters: 343.

```text
Enter the selected card detail page. Read the packed entry at pack_ui_state+0x704 using scene selected-card index and extract card ID bits15:4. Write BLDCNT=0xff and BLDY=16, then clear both DISPCNT window-enable bits. Call card_list_on_select_to_info_page(card_id,0,pack_scene_obj_list_buffer,gFsDecompBuf), select display step17 and return1.
```

## Instruction EOL

| PC | ASCII after |
|---|---|
| `080d6290` | Show the localized all-packs-opened dialog. |
| `080d629a` | Resolve the master row and language through game_str_pointer_table. |
| `080d62bc` | Add game_str_ja base to the localized text offset. |
| `080d62be` | Packed overlay dimensions: width30 and height10. |
| `080d62d4` | Draw pack-card slots through render_pack_card_slot_oam with OAM priority3. |
| `080d62dc` | Set pack_ui_state+0x10 to8; the dispatcher advances it after return1. |

共119条after comments(13PLATE+100word EOL+6instruction EOL). 正确旧英文EOL保持, before原文/完整Function和source owner均绑定primitive1. D7014的callback后step自增与本段callback写值区分; 6774签名void, 其余12帧驱动返回u32状态.
