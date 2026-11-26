# Refine Slots: F17-Seg-5

权威原语: f17-seg5-semantic-primitives-v2.json. 88EQ/79REF_ADD/11REF_PRESERVE, 178槽, 201个literal LDR. 全部新名/after EOL为ASCII, before DTO绑定Root raw2.

## 080cffb0 init_zone_card_detail_dialog_ptr_aob_card_tile_vram_080cffb0

- action: REF_ADD; raw=0x06014000; bytes=00400106
- expression: AOB_CARD_TILE_VRAM; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8553, asm/17_duelfield_pack_frame.s:8508 @080cff58
- before data: {'address': '080cffb0', 'min': '080cffb0', 'max': '080cffb3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffb0', 'min': '080cffb0', 'max': '080cffb3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Shared dialog-prompt OBJ tile region; current detail and YES/NO text renderers both use this destination.
```

## 080cffb4 init_zone_card_detail_dialog_ptr_g_font_state_080cffb4

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8555, asm/17_duelfield_pack_frame.s:8512 @080cff62
- before data: {'address': '080cffb4', 'min': '080cffb4', 'max': '080cffb7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffb4', 'min': '080cffb4', 'max': '080cffb7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080cffb8 init_zone_card_detail_dialog_font_state_display_master_packed_off_080cffb8

- action: EQ; raw=0x00000a17; bytes=170a0000
- expression: FONT_STATE_DISPLAY_MASTER_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8557, asm/17_duelfield_pack_frame.s:8513 @080cff64
- before data: {'address': '080cffb8', 'min': '080cffb8', 'max': '080cffbb', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffb8', 'min': '080cffb8', 'max': '080cffbb', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Master low byte atfont+0xa17; combine bits7:1 withfont+0xa18 bit0.
```

## 080cffbc init_zone_card_detail_dialog_font_state_display_phases_packed_off_080cffbc

- action: EQ; raw=0x00000a18; bytes=180a0000
- expression: FONT_STATE_DISPLAY_PHASES_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8559, asm/17_duelfield_pack_frame.s:8517 @080cff6c
- before data: {'address': '080cffbc', 'min': '080cffbc', 'max': '080cffbf', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffbc', 'min': '080cffbc', 'max': '080cffbf', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed dialog word atfont+0xa18; phase isbits16:9 andbit0 extends master.
```

## 080cffc0 init_zone_card_detail_dialog_font_state_zone_reference_packed_off_080cffc0

- action: EQ; raw=0x00000a0c; bytes=0c0a0000
- expression: FONT_STATE_ZONE_REFERENCE_PACKED_OFF; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8561, asm/17_duelfield_pack_frame.s:8526 @080cff7e
- before data: {'address': '080cffc0', 'min': '080cffc0', 'max': '080cffc3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffc0', 'min': '080cffc0', 'max': '080cffc3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed selected reference atfont+0xa0c; low15 bits index the reference-to-card cache.
```

## 080cffc4 init_zone_card_detail_dialog_display_ctx_slot_data_mask_080cffc4

- action: EQ; raw=0x00007fff; bytes=ff7f0000
- expression: DISPLAY_CTX_SLOT_DATA_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8563, asm/17_duelfield_pack_frame.s:8528 @080cff82
- before data: {'address': '080cffc4', 'min': '080cffc4', 'max': '080cffc7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffc4', 'min': '080cffc4', 'max': '080cffc7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Keep low15 reference_index; current font fieldbit15 is an image flag, not the old alias player bit.
```

## 080cffc8 init_zone_card_detail_dialog_font_state_zone_reference_clear_mask_080cffc8

- action: EQ; raw=0xffff8000; bytes=0080ffff
- expression: FONT_STATE_ZONE_REFERENCE_CLEAR_MASK; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8565, asm/17_duelfield_pack_frame.s:8530 @080cff86
- before data: {'address': '080cffc8', 'min': '080cffc8', 'max': '080cffcb', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffc8', 'min': '080cffc8', 'max': '080cffcb', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Clear selected-reference low15, preservingbit15 of the old halfword.
```

## 080cffcc init_zone_card_detail_dialog_font_state_zone_reference_packed_hi_off_080cffcc

- action: EQ; raw=0x00000a0d; bytes=0d0a0000
- expression: FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8567, asm/17_duelfield_pack_frame.s:8535 @080cff90
- before data: {'address': '080cffcc', 'min': '080cffcc', 'max': '080cffcf', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffcc', 'min': '080cffcc', 'max': '080cffcf', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
High selected-reference byte atfont+0xa0d; bit7 carries the image flag from input bit16.
```

## 080cffd0 init_zone_card_detail_dialog_font_state_display_mode_off_080cffd0

- action: EQ; raw=0x00000a01; bytes=010a0000
- expression: FONT_STATE_DISPLAY_MODE_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080cff50 init_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8569, asm/17_duelfield_pack_frame.s:8544 @080cffa0
- before data: {'address': '080cffd0', 'min': '080cffd0', 'max': '080cffd3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080cffd0', 'min': '080cffd0', 'max': '080cffd3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog display-mode byte atfont+0xa01.
```

## 080d0118 render_duel_zone_card_detail_to_vram_ptr_g_font_state_080d0118

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8730, asm/17_duelfield_pack_frame.s:8581 @080cffe4
- before data: {'address': '080d0118', 'min': '080d0118', 'max': '080d011b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0118', 'min': '080d0118', 'max': '080d011b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080d011c render_duel_zone_card_detail_to_vram_font_state_zone_reference_packed_off_080d011c

- action: EQ; raw=0x00000a0c; bytes=0c0a0000
- expression: FONT_STATE_ZONE_REFERENCE_PACKED_OFF; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8732, asm/17_duelfield_pack_frame.s:8582 @080cffe6
- before data: {'address': '080d011c', 'min': '080d011c', 'max': '080d011f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d011c', 'min': '080d011c', 'max': '080d011f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed selected reference atfont+0xa0c; low15 bits index the reference-to-card cache.
```

## 080d0120 render_duel_zone_card_detail_to_vram_zone_card_detail_descriptor_base_bits_080d0120

- action: EQ; raw=0x00004020; bytes=20400000
- expression: ZONE_CARD_DETAIL_DESCRIPTOR_BASE_BITS; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8734, asm/17_duelfield_pack_frame.s:8606 @080d001c
- before data: {'address': '080d0120', 'min': '080d0120', 'max': '080d0123', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0120', 'min': '080d0120', 'max': '080d0123', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Detail descriptor basebits5 and14; OR selected slot-wordbit13 into descriptorbit0.
```

## 080d0124 render_duel_zone_card_detail_to_vram_ptr_g_font_jp_ctx_080d0124

- action: REF_ADD; raw=0x02006ed0; bytes=d06e0002
- expression: gFontJpCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8736, asm/17_duelfield_pack_frame.s:8614 @080d002e
- before data: {'address': '080d0124', 'min': '080d0124', 'max': '080d0127', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0124', 'min': '080d0124', 'max': '080d0127', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Localized line-buffer/font context.
```

## 080d0128 render_duel_zone_card_detail_to_vram_ptr_ewram_base_080d0128

- action: REF_ADD; raw=0x02000000; bytes=00000002
- expression: EWRAM_BASE; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8738, asm/17_duelfield_pack_frame.s:8615 @080d0030
- before data: {'address': '080d0128', 'min': '080d0128', 'max': '080d012b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0128', 'min': '080d0128', 'max': '080d012b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
EWRAM base; add GSETTINGS_OFFSET for locale.
```

## 080d012c render_duel_zone_card_detail_to_vram_gsettings_offset_080d012c

- action: EQ; raw=0x00006c2c; bytes=2c6c0000
- expression: GSETTINGS_OFFSET; REUSE_EXISTING_EQU constants/name_input.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8740, asm/17_duelfield_pack_frame.s:8616 @080d0032
- before data: {'address': '080d012c', 'min': '080d012c', 'max': '080d012f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d012c', 'min': '080d012c', 'max': '080d012f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Language/settings byte offset from EWRAM_BASE; low3 select locale.
```

## 080d0130 render_duel_zone_card_detail_to_vram_ptr_font_jp_base_table_080d0130

- action: REF_PRESERVE; raw=0x09e5f854; bytes=54f8e509
- expression: font_jp_base_table; REUSE_EXISTING_ASM_LABEL data/post-banlists-tables.s
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:8742, asm/17_duelfield_pack_frame.s:8633 @080d0054
- before data: {'address': '080d0130', 'min': '080d0130', 'max': '080d0133', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d0130', 'min': '080d0130', 'max': '080d0133', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Existing localized font pointer table.
```

## 080d0134 render_duel_zone_card_detail_to_vram_ptr_aob_card_tile_vram_080d0134

- action: REF_ADD; raw=0x06014000; bytes=00400106
- expression: AOB_CARD_TILE_VRAM; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8744, asm/17_duelfield_pack_frame.s:8656 @080d0084
- before data: {'address': '080d0134', 'min': '080d0134', 'max': '080d0137', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0134', 'min': '080d0134', 'max': '080d0137', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Shared dialog-prompt OBJ tile region; current detail and YES/NO text renderers both use this destination.
```

## 080d0138 render_duel_zone_card_detail_to_vram_ptr_g_duel_field_state_080d0138

- action: REF_ADD; raw=0x02023130; bytes=30310202
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8746, asm/17_duelfield_pack_frame.s:8659 @080d008c
- before data: {'address': '080d0138', 'min': '080d0138', 'max': '080d013b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0138', 'min': '080d0138', 'max': '080d013b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Store the low15 reference_index in the cache halfword atgDuelFieldState+8.
```

## 080d013c render_duel_zone_card_detail_to_vram_font_state_option_y_array_off_080d013c

- action: EQ; raw=0x00000a04; bytes=040a0000
- expression: FONT_STATE_OPTION_Y_ARRAY_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8748, asm/17_duelfield_pack_frame.s:8666 @080d009a
- before data: {'address': '080d013c', 'min': '080d013c', 'max': '080d013f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d013c', 'min': '080d013c', 'max': '080d013f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Cache prompt nextY+3 atfont+0xa04.
```

## 080d0140 render_duel_zone_card_detail_to_vram_font_state_zone_reference_packed_hi_off_080d0140

- action: EQ; raw=0x00000a0d; bytes=0d0a0000
- expression: FONT_STATE_ZONE_REFERENCE_PACKED_HI_OFF; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8750, asm/17_duelfield_pack_frame.s:8676 @080d00b0
- before data: {'address': '080d0140', 'min': '080d0140', 'max': '080d0143', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0140', 'min': '080d0140', 'max': '080d0143', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
High selected-reference byte atfont+0xa0d; bit7 carries the image flag from input bit16.
```

## 080d0144 render_duel_zone_card_detail_to_vram_font_state_display_master_packed_off_080d0144

- action: EQ; raw=0x00000a17; bytes=170a0000
- expression: FONT_STATE_DISPLAY_MASTER_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8752, asm/17_duelfield_pack_frame.s:8689 @080d00ce
- before data: {'address': '080d0144', 'min': '080d0144', 'max': '080d0147', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0144', 'min': '080d0144', 'max': '080d0147', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Master low byte atfont+0xa17; combine bits7:1 withfont+0xa18 bit0.
```

## 080d0148 render_duel_zone_card_detail_to_vram_font_state_display_phases_packed_off_080d0148

- action: EQ; raw=0x00000a18; bytes=180a0000
- expression: FONT_STATE_DISPLAY_PHASES_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8754, asm/17_duelfield_pack_frame.s:8693 @080d00d6
- before data: {'address': '080d0148', 'min': '080d0148', 'max': '080d014b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0148', 'min': '080d0148', 'max': '080d014b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed dialog word atfont+0xa18; phase isbits16:9 andbit0 extends master.
```

## 080d014c render_duel_zone_card_detail_to_vram_font_state_display_row_count_off_080d014c

- action: EQ; raw=0x00000a03; bytes=030a0000
- expression: FONT_STATE_DISPLAY_ROW_COUNT_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080cffd4 render_duel_zone_card_detail_to_vram
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8756, asm/17_duelfield_pack_frame.s:8716 @080d0100
- before data: {'address': '080d014c', 'min': '080d014c', 'max': '080d014f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d014c', 'min': '080d014c', 'max': '080d014f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Atmaster0 storeceil((prompt nextY+52)/8) atfont+0xa03.
```

## 080d01ac render_zone_card_detail_pair_oam_ptr_g_prng_080d01ac

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:8807, asm/17_duelfield_pack_frame.s:8767 @080d015e
- before data: {'address': '080d01ac', 'min': '080d01ac', 'max': '080d01af', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d01ac', 'min': '080d01ac', 'max': '080d01af', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Input/animation base; current consumers choose input+148 or animation+20c.
```

## 080d01b0 render_zone_card_detail_pair_oam_ptr_g_font_state_080d01b0

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8809, asm/17_duelfield_pack_frame.s:8772 @080d0168
- before data: {'address': '080d01b0', 'min': '080d01b0', 'max': '080d01b3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d01b0', 'min': '080d01b0', 'max': '080d01b3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080d01b4 render_zone_card_detail_pair_oam_font_state_display_phases_packed_off_080d01b4

- action: EQ; raw=0x00000a18; bytes=180a0000
- expression: FONT_STATE_DISPLAY_PHASES_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8811, asm/17_duelfield_pack_frame.s:8773 @080d016a
- before data: {'address': '080d01b4', 'min': '080d01b4', 'max': '080d01b7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d01b4', 'min': '080d01b4', 'max': '080d01b7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed dialog word atfont+0xa18; phase isbits16:9 andbit0 extends master.
```

## 080d0234 render_zone_card_detail_pair_oam_font_state_choice_ordinal_off_080d0234

- action: EQ; raw=0x00000a14; bytes=140a0000
- expression: FONT_STATE_CHOICE_ORDINAL_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8875, asm/17_duelfield_pack_frame.s:8834 @080d01e0
- before data: {'address': '080d0234', 'min': '080d0234', 'max': '080d0237', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0234', 'min': '080d0234', 'max': '080d0237', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Binary choice ordinal atfont+0xa14.
```

## 080d0238 render_zone_card_detail_pair_oam_font_state_display_row_count_off_080d0238

- action: EQ; raw=0x00000a03; bytes=030a0000
- expression: FONT_STATE_DISPLAY_ROW_COUNT_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8877, asm/17_duelfield_pack_frame.s:8839 @080d01ea
- before data: {'address': '080d0238', 'min': '080d0238', 'max': '080d023b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0238', 'min': '080d0238', 'max': '080d023b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Dialog row-count byte atfont+0xa03; OAM placement uses its value>>1.
```

## 080d023c render_zone_card_detail_pair_oam_font_state_option_y_array_off_080d023c

- action: EQ; raw=0x00000a04; bytes=040a0000
- expression: FONT_STATE_OPTION_Y_ARRAY_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8879, asm/17_duelfield_pack_frame.s:8846 @080d01f8
- before data: {'address': '080d023c', 'min': '080d023c', 'max': '080d023f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d023c', 'min': '080d023c', 'max': '080d023f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Cached Y/option-Y array atfont+0xa04; overlay depends on current mode.
```

## 080d0294 render_zone_card_detail_pair_oam_font_state_display_row_count_off_080d0294

- action: EQ; raw=0x00000a03; bytes=030a0000
- expression: FONT_STATE_DISPLAY_ROW_COUNT_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8923, asm/17_duelfield_pack_frame.s:8881 @080d0240
- before data: {'address': '080d0294', 'min': '080d0294', 'max': '080d0297', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0294', 'min': '080d0294', 'max': '080d0297', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Dialog row-count byte atfont+0xa03; OAM placement uses its value>>1.
```

## 080d0298 render_zone_card_detail_pair_oam_font_state_option_y_array_off_080d0298

- action: EQ; raw=0x00000a04; bytes=040a0000
- expression: FONT_STATE_OPTION_Y_ARRAY_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0150 render_zone_card_detail_pair_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8925, asm/17_duelfield_pack_frame.s:8888 @080d024e
- before data: {'address': '080d0298', 'min': '080d0298', 'max': '080d029b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0298', 'min': '080d0298', 'max': '080d029b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Cached Y/option-Y array atfont+0xa04; overlay depends on current mode.
```

## 080d02d0 tick_zone_card_detail_dialog_ptr_g_font_state_080d02d0

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:8955, asm/17_duelfield_pack_frame.s:8932 @080d02a2
- before data: {'address': '080d02d0', 'min': '080d02d0', 'max': '080d02d3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d02d0', 'min': '080d02d0', 'max': '080d02d3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080d02d4 tick_zone_card_detail_dialog_font_state_display_row_count_off_080d02d4

- action: EQ; raw=0x00000a03; bytes=030a0000
- expression: FONT_STATE_DISPLAY_ROW_COUNT_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8957, asm/17_duelfield_pack_frame.s:8933 @080d02a4
- before data: {'address': '080d02d4', 'min': '080d02d4', 'max': '080d02d7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d02d4', 'min': '080d02d4', 'max': '080d02d7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Dialog row-count byte atfont+0xa03; OAM placement uses its value>>1.
```

## 080d02d8 tick_zone_card_detail_dialog_font_state_display_phases_packed_off_080d02d8

- action: EQ; raw=0x00000a18; bytes=180a0000
- expression: FONT_STATE_DISPLAY_PHASES_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8959, asm/17_duelfield_pack_frame.s:8944 @080d02bc
- before data: {'address': '080d02d8', 'min': '080d02d8', 'max': '080d02db', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d02d8', 'min': '080d02d8', 'max': '080d02db', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed dialog word atfont+0xa18; phase isbits16:9 andbit0 extends master.
```

## 080d0304 tick_zone_card_detail_dialog_ptr_g_prng_080d0304

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:8981, asm/17_duelfield_pack_frame.s:8961 @080d02dc
- before data: {'address': '080d0304', 'min': '080d0304', 'max': '080d0307', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d0304', 'min': '080d0304', 'max': '080d0307', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Input/animation base; current consumers choose input+148 or animation+20c.
```

## 080d0308 tick_zone_card_detail_dialog_font_state_choice_ordinal_off_080d0308

- action: EQ; raw=0x00000a14; bytes=140a0000
- expression: FONT_STATE_CHOICE_ORDINAL_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:8983, asm/17_duelfield_pack_frame.s:8970 @080d02ee
- before data: {'address': '080d0308', 'min': '080d0308', 'max': '080d030b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0308', 'min': '080d0308', 'max': '080d030b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Detail ordinal: Left/Right toggle0/1; A returns the ordinal unchanged.
```

## 080d0338 tick_zone_card_detail_dialog_ptr_g_p1_life_points_080d0338

- action: REF_PRESERVE; raw=0x0201c4e0; bytes=e0c40102
- expression: gP1LifePoints; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:9007, asm/17_duelfield_pack_frame.s:8989 @080d0314
- before data: {'address': '080d0338', 'min': '080d0338', 'max': '080d033b', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d0338', 'min': '080d0338', 'max': '080d033b', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Player-data base; dialog results are written to+0x1d40.
```

## 080d033c tick_zone_card_detail_dialog_font_state_choice_ordinal_off_080d033c

- action: EQ; raw=0x00000a14; bytes=140a0000
- expression: FONT_STATE_CHOICE_ORDINAL_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9009, asm/17_duelfield_pack_frame.s:8993 @080d031c
- before data: {'address': '080d033c', 'min': '080d033c', 'max': '080d033f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d033c', 'min': '080d033c', 'max': '080d033f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Detail ordinal: Left/Right toggle0/1; A returns the ordinal unchanged.
```

## 080d0340 tick_zone_card_detail_dialog_demo_clear_bits_16_9_080d0340

- action: EQ; raw=0xfffe01ff; bytes=ff01feff
- expression: DEMO_CLEAR_BITS_16_9; REUSE_EXISTING_EQU constants/demo_state.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9011, asm/17_duelfield_pack_frame.s:8997 @080d0324
- before data: {'address': '080d0340', 'min': '080d0340', 'max': '080d0343', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0340', 'min': '080d0340', 'max': '080d0343', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Clear dialog phasebits16:9, preserving the rest before settingphase1.
```

## 080d039c tick_zone_card_detail_dialog_font_state_display_frame_step_lo_off_080d039c

- action: EQ; raw=0x00000a1b; bytes=1b0a0000
- expression: FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9058, asm/17_duelfield_pack_frame.s:9021 @080d0354
- before data: {'address': '080d039c', 'min': '080d039c', 'max': '080d039f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d039c', 'min': '080d039c', 'max': '080d039f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Timer low byte atfont+0xa1b; bits7:1 hold low7 timer bits, preservingbit0.
```

## 080d03a0 tick_zone_card_detail_dialog_font_state_display_frame_step_hi_off_080d03a0

- action: EQ; raw=0x00000a1c; bytes=1c0a0000
- expression: FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d029c tick_zone_card_detail_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9060, asm/17_duelfield_pack_frame.s:9026 @080d035e
- before data: {'address': '080d03a0', 'min': '080d03a0', 'max': '080d03a3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d03a0', 'min': '080d03a0', 'max': '080d03a3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Timer high byte atfont+0xa1c; bit0 is timer bit7, preserving other bits.
```

## 080d0410 init_yes_no_choice_dialog_ptr_aob_card_tile_vram_080d0410

- action: REF_ADD; raw=0x06014000; bytes=00400106
- expression: AOB_CARD_TILE_VRAM; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9119, asm/17_duelfield_pack_frame.s:9073 @080d03b2
- before data: {'address': '080d0410', 'min': '080d0410', 'max': '080d0413', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0410', 'min': '080d0410', 'max': '080d0413', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Shared dialog-prompt OBJ tile region; current detail and YES/NO text renderers both use this destination.
```

## 080d0414 init_yes_no_choice_dialog_ptr_choice_cursor_obj_tile_080d0414

- action: REF_ADD; raw=0x06010c00; bytes=000c0106
- expression: choice_cursor_obj_tile; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9121, asm/17_duelfield_pack_frame.s:9077 @080d03bc
- before data: {'address': '080d0414', 'min': '080d0414', 'max': '080d0417', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0414', 'min': '080d0414', 'max': '080d0417', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06010c00; consumer geometry is recorded by R8.
```

## 080d0418 init_yes_no_choice_dialog_ptr_coin_choice_cursor_arrow_tile_080d0418

- action: REF_ADD; raw=0x0988ab18; bytes=18ab8809
- expression: coin_choice_cursor_arrow_tile; REUSE_EXISTING_EQU constants/rom_data.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9123, asm/17_duelfield_pack_frame.s:9078 @080d03be
- before data: {'address': '080d0418', 'min': '080d0418', 'max': '080d041b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0418', 'min': '080d0418', 'max': '080d041b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing right-pointing dialog cursor; current D05E4 attr2=0x60 selects OBJbank0.
```

## 080d041c init_yes_no_choice_dialog_ptr_g_font_state_080d041c

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9125, asm/17_duelfield_pack_frame.s:9082 @080d03c8
- before data: {'address': '080d041c', 'min': '080d041c', 'max': '080d041f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d041c', 'min': '080d041c', 'max': '080d041f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080d0420 init_yes_no_choice_dialog_font_state_display_master_packed_off_080d0420

- action: EQ; raw=0x00000a17; bytes=170a0000
- expression: FONT_STATE_DISPLAY_MASTER_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9127, asm/17_duelfield_pack_frame.s:9083 @080d03ca
- before data: {'address': '080d0420', 'min': '080d0420', 'max': '080d0423', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0420', 'min': '080d0420', 'max': '080d0423', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Master low byte atfont+0xa17; combine bits7:1 withfont+0xa18 bit0.
```

## 080d0424 init_yes_no_choice_dialog_font_state_display_phases_packed_off_080d0424

- action: EQ; raw=0x00000a18; bytes=180a0000
- expression: FONT_STATE_DISPLAY_PHASES_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9129, asm/17_duelfield_pack_frame.s:9087 @080d03d2
- before data: {'address': '080d0424', 'min': '080d0424', 'max': '080d0427', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0424', 'min': '080d0424', 'max': '080d0427', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed dialog word atfont+0xa18; phase isbits16:9 andbit0 extends master.
```

## 080d0428 init_yes_no_choice_dialog_font_state_option_text_buffers_off_080d0428

- action: EQ; raw=0x00000201; bytes=01020000
- expression: FONT_STATE_OPTION_TEXT_BUFFERS_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9131, asm/17_duelfield_pack_frame.s:9096 @080d03e4
- before data: {'address': '080d0428', 'min': '080d0428', 'max': '080d042b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0428', 'min': '080d0428', 'max': '080d042b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
First option buffer atfont+0x201; this initializer stores localized YES.
```

## 080d042c init_yes_no_choice_dialog_ptr_ewram_base_080d042c

- action: REF_ADD; raw=0x02000000; bytes=00000002
- expression: EWRAM_BASE; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9133, asm/17_duelfield_pack_frame.s:9098 @080d03e8
- before data: {'address': '080d042c', 'min': '080d042c', 'max': '080d042f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d042c', 'min': '080d042c', 'max': '080d042f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
EWRAM base; add GSETTINGS_OFFSET for locale.
```

## 080d0430 init_yes_no_choice_dialog_gsettings_offset_080d0430

- action: EQ; raw=0x00006c2c; bytes=2c6c0000
- expression: GSETTINGS_OFFSET; REUSE_EXISTING_EQU constants/name_input.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9135, asm/17_duelfield_pack_frame.s:9099 @080d03ea
- before data: {'address': '080d0430', 'min': '080d0430', 'max': '080d0433', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0430', 'min': '080d0430', 'max': '080d0433', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Language/settings byte offset from EWRAM_BASE; low3 select locale.
```

## 080d0434 init_yes_no_choice_dialog_ptr_game_str_ja_0817_080d0434

- action: REF_ADD; raw=0x09dbfce6; bytes=e6fcdb09
- expression: game_str_ja_0817; REUSE_EXISTING_ASM_LABEL data/game-strings-ja.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9137, asm/17_duelfield_pack_frame.s:9112 @080d0404
- before data: {'address': '080d0434', 'min': '080d0434', 'max': '080d0437', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0434', 'min': '080d0434', 'max': '080d0437', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized YES text atmaster817.
```

## 080d0438 init_yes_no_choice_dialog_yes_choice_es_text_delta_080d0438

- action: EQ; raw=0x0003ab0e; bytes=0eab0300
- expression: YES_CHOICE_ES_TEXT_DELTA; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9139, asm/17_duelfield_pack_frame.s:9115 @080d040a
- before data: {'address': '080d0438', 'min': '080d0438', 'max': '080d043b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0438', 'min': '080d0438', 'max': '080d043b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Spanish YES=game_str_ja_0817+0x3ab0e at0x09dfa7f4.
```

## 080d0440 init_yes_no_choice_dialog_ptr_game_str_it_0817_080d0440

- action: REF_ADD; raw=0x09deec0a; bytes=0aecde09
- expression: game_str_it_0817; REUSE_EXISTING_ASM_LABEL data/game-strings-it.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9144, asm/17_duelfield_pack_frame.s:9141 @080d043c
- before data: {'address': '080d0440', 'min': '080d0440', 'max': '080d0443', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0440', 'min': '080d0440', 'max': '080d0443', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized YES text atmaster817.
```

## 080d0448 init_yes_no_choice_dialog_ptr_game_str_fr_0817_080d0448

- action: REF_ADD; raw=0x09de276e; bytes=6e27de09
- expression: game_str_fr_0817; REUSE_EXISTING_ASM_LABEL data/game-strings-fr.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9149, asm/17_duelfield_pack_frame.s:9146 @080d0444
- before data: {'address': '080d0448', 'min': '080d0448', 'max': '080d044b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0448', 'min': '080d0448', 'max': '080d044b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized YES text atmaster817.
```

## 080d0450 init_yes_no_choice_dialog_ptr_game_str_de_0817_080d0450

- action: REF_ADD; raw=0x09dd63ee; bytes=ee63dd09
- expression: game_str_de_0817; REUSE_EXISTING_ASM_LABEL data/game-strings-de.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9154, asm/17_duelfield_pack_frame.s:9151 @080d044c
- before data: {'address': '080d0450', 'min': '080d0450', 'max': '080d0453', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0450', 'min': '080d0450', 'max': '080d0453', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized YES text atmaster817.
```

## 080d0488 init_yes_no_choice_dialog_ptr_game_str_en_0817_080d0488

- action: REF_ADD; raw=0x09dcab1e; bytes=1eabdc09
- expression: game_str_en_0817; REUSE_EXISTING_ASM_LABEL data/game-strings-en.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9183, asm/17_duelfield_pack_frame.s:9156 @080d0454
- before data: {'address': '080d0488', 'min': '080d0488', 'max': '080d048b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0488', 'min': '080d0488', 'max': '080d048b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized YES text atmaster817.
```

## 080d048c init_yes_no_choice_dialog_ptr_g_coin_choice_tails_text_buffer_080d048c

- action: REF_ADD; raw=0x0201f841; bytes=41f80102
- expression: gCoinChoiceTailsTextBuffer; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9185, asm/17_duelfield_pack_frame.s:9160 @080d045c
- before data: {'address': '080d048c', 'min': '080d048c', 'max': '080d048f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d048c', 'min': '080d048c', 'max': '080d048f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Shared option2 buffer atfont+0x401; current YES/NO uses NO while retaining the coin alias.
```

## 080d0490 init_yes_no_choice_dialog_ptr_ewram_base_080d0490

- action: REF_ADD; raw=0x02000000; bytes=00000002
- expression: EWRAM_BASE; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9187, asm/17_duelfield_pack_frame.s:9161 @080d045e
- before data: {'address': '080d0490', 'min': '080d0490', 'max': '080d0493', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0490', 'min': '080d0490', 'max': '080d0493', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
EWRAM base; add GSETTINGS_OFFSET for locale.
```

## 080d0494 init_yes_no_choice_dialog_gsettings_offset_080d0494

- action: EQ; raw=0x00006c2c; bytes=2c6c0000
- expression: GSETTINGS_OFFSET; REUSE_EXISTING_EQU constants/name_input.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9189, asm/17_duelfield_pack_frame.s:9162 @080d0460
- before data: {'address': '080d0494', 'min': '080d0494', 'max': '080d0497', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0494', 'min': '080d0494', 'max': '080d0497', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Language/settings byte offset from EWRAM_BASE; low3 select locale.
```

## 080d0498 init_yes_no_choice_dialog_ptr_game_str_ja_0818_080d0498

- action: REF_ADD; raw=0x09dbfcec; bytes=ecfcdb09
- expression: game_str_ja_0818; REUSE_EXISTING_ASM_LABEL data/game-strings-ja.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9191, asm/17_duelfield_pack_frame.s:9175 @080d047a
- before data: {'address': '080d0498', 'min': '080d0498', 'max': '080d049b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0498', 'min': '080d0498', 'max': '080d049b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized NO text atmaster818.
```

## 080d049c init_yes_no_choice_dialog_no_choice_es_text_delta_080d049c

- action: EQ; raw=0x0003ab0c; bytes=0cab0300
- expression: NO_CHOICE_ES_TEXT_DELTA; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9193, asm/17_duelfield_pack_frame.s:9178 @080d0480
- before data: {'address': '080d049c', 'min': '080d049c', 'max': '080d049f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d049c', 'min': '080d049c', 'max': '080d049f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Spanish NO=game_str_ja_0818+0x3ab0c at0x09dfa7f8.
```

## 080d04a4 init_yes_no_choice_dialog_ptr_game_str_it_0818_080d04a4

- action: REF_ADD; raw=0x09deec0e; bytes=0eecde09
- expression: game_str_it_0818; REUSE_EXISTING_ASM_LABEL data/game-strings-it.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9198, asm/17_duelfield_pack_frame.s:9195 @080d04a0
- before data: {'address': '080d04a4', 'min': '080d04a4', 'max': '080d04a7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d04a4', 'min': '080d04a4', 'max': '080d04a7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized NO text atmaster818.
```

## 080d04ac init_yes_no_choice_dialog_ptr_game_str_fr_0818_080d04ac

- action: REF_ADD; raw=0x09de2772; bytes=7227de09
- expression: game_str_fr_0818; REUSE_EXISTING_ASM_LABEL data/game-strings-fr.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9203, asm/17_duelfield_pack_frame.s:9200 @080d04a8
- before data: {'address': '080d04ac', 'min': '080d04ac', 'max': '080d04af', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d04ac', 'min': '080d04ac', 'max': '080d04af', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized NO text atmaster818.
```

## 080d04b4 init_yes_no_choice_dialog_ptr_game_str_de_0818_080d04b4

- action: REF_ADD; raw=0x09dd63f2; bytes=f263dd09
- expression: game_str_de_0818; REUSE_EXISTING_ASM_LABEL data/game-strings-de.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9208, asm/17_duelfield_pack_frame.s:9205 @080d04b0
- before data: {'address': '080d04b4', 'min': '080d04b4', 'max': '080d04b7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d04b4', 'min': '080d04b4', 'max': '080d04b7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized NO text atmaster818.
```

## 080d04d0 init_yes_no_choice_dialog_ptr_game_str_en_0818_080d04d0

- action: REF_ADD; raw=0x09dcab22; bytes=22abdc09
- expression: game_str_en_0818; REUSE_EXISTING_ASM_LABEL data/game-strings-en.s
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9224, asm/17_duelfield_pack_frame.s:9210 @080d04b8
- before data: {'address': '080d04d0', 'min': '080d04d0', 'max': '080d04d3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d04d0', 'min': '080d04d0', 'max': '080d04d3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Existing structured localized NO text atmaster818.
```

## 080d04d4 init_yes_no_choice_dialog_ptr_g_font_state_080d04d4

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9226, asm/17_duelfield_pack_frame.s:9215 @080d04c0
- before data: {'address': '080d04d4', 'min': '080d04d4', 'max': '080d04d7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d04d4', 'min': '080d04d4', 'max': '080d04d7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080d04d8 init_yes_no_choice_dialog_font_state_display_mode_off_080d04d8

- action: EQ; raw=0x00000a01; bytes=010a0000
- expression: FONT_STATE_DISPLAY_MODE_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d03b0 init_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9228, asm/17_duelfield_pack_frame.s:9216 @080d04c2
- before data: {'address': '080d04d8', 'min': '080d04d8', 'max': '080d04db', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d04d8', 'min': '080d04d8', 'max': '080d04db', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog display-mode byte atfont+0xa01.
```

## 080d05c8 render_yes_no_choice_text_tiles_ptr_g_font_jp_ctx_080d05c8

- action: REF_ADD; raw=0x02006ed0; bytes=d06e0002
- expression: gFontJpCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d04dc render_yes_no_choice_text_tiles
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9351, asm/17_duelfield_pack_frame.s:9246 @080d04fa
- before data: {'address': '080d05c8', 'min': '080d05c8', 'max': '080d05cb', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d05c8', 'min': '080d05c8', 'max': '080d05cb', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Localized line-buffer/font context.
```

## 080d05cc render_yes_no_choice_text_tiles_ptr_ewram_base_080d05cc

- action: REF_ADD; raw=0x02000000; bytes=00000002
- expression: EWRAM_BASE; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d04dc render_yes_no_choice_text_tiles
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9353, asm/17_duelfield_pack_frame.s:9247 @080d04fc
- before data: {'address': '080d05cc', 'min': '080d05cc', 'max': '080d05cf', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d05cc', 'min': '080d05cc', 'max': '080d05cf', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
EWRAM base; add GSETTINGS_OFFSET for locale.
```

## 080d05d0 render_yes_no_choice_text_tiles_gsettings_offset_080d05d0

- action: EQ; raw=0x00006c2c; bytes=2c6c0000
- expression: GSETTINGS_OFFSET; REUSE_EXISTING_EQU constants/name_input.inc
- owner: 080d04dc render_yes_no_choice_text_tiles
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9355, asm/17_duelfield_pack_frame.s:9248 @080d04fe
- before data: {'address': '080d05d0', 'min': '080d05d0', 'max': '080d05d3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d05d0', 'min': '080d05d0', 'max': '080d05d3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Language/settings byte offset from EWRAM_BASE; low3 select locale.
```

## 080d05d4 render_yes_no_choice_text_tiles_ptr_font_jp_base_table_080d05d4

- action: REF_PRESERVE; raw=0x09e5f854; bytes=54f8e509
- expression: font_jp_base_table; REUSE_EXISTING_ASM_LABEL data/post-banlists-tables.s
- owner: 080d04dc render_yes_no_choice_text_tiles
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:9357, asm/17_duelfield_pack_frame.s:9263 @080d051c
- before data: {'address': '080d05d4', 'min': '080d05d4', 'max': '080d05d7', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d05d4', 'min': '080d05d4', 'max': '080d05d7', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Existing localized font pointer table.
```

## 080d05d8 render_yes_no_choice_text_tiles_ptr_g_font_display_text_buffer_080d05d8

- action: REF_ADD; raw=0x0201f441; bytes=41f40102
- expression: gFontDisplayTextBuffer; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d04dc render_yes_no_choice_text_tiles
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9359, asm/17_duelfield_pack_frame.s:9278 @080d053a
- before data: {'address': '080d05d8', 'min': '080d05d8', 'max': '080d05db', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d05d8', 'min': '080d05d8', 'max': '080d05db', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Shared dialog prompt atfont+1.
```

## 080d05dc render_yes_no_choice_text_tiles_font_state_option_y_array_off_080d05dc

- action: EQ; raw=0x00000a04; bytes=040a0000
- expression: FONT_STATE_OPTION_Y_ARRAY_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d04dc render_yes_no_choice_text_tiles
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9361, asm/17_duelfield_pack_frame.s:9294 @080d055a
- before data: {'address': '080d05dc', 'min': '080d05dc', 'max': '080d05df', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d05dc', 'min': '080d05dc', 'max': '080d05df', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Add0xa04 to font for optionY halfwords atfont+A04/A06; derivedbase-1 writesfont+A03 rowcount, derivedbase+13/+14 readsfont+A17/A18 master bytes.
```

## 080d05e0 render_yes_no_choice_text_tiles_ptr_aob_card_tile_vram_080d05e0

- action: REF_ADD; raw=0x06014000; bytes=00400106
- expression: AOB_CARD_TILE_VRAM; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d04dc render_yes_no_choice_text_tiles
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9363, asm/17_duelfield_pack_frame.s:9314 @080d0584
- before data: {'address': '080d05e0', 'min': '080d05e0', 'max': '080d05e3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d05e0', 'min': '080d05e0', 'max': '080d05e3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Shared dialog-prompt OBJ tile region; current detail and YES/NO text renderers both use this destination.
```

## 080d0630 render_yes_no_choice_cursor_oam_ptr_g_font_state_080d0630

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d05e4 render_yes_no_choice_cursor_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9406, asm/17_duelfield_pack_frame.s:9368 @080d05e6
- before data: {'address': '080d0630', 'min': '080d0630', 'max': '080d0633', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0630', 'min': '080d0630', 'max': '080d0633', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080d0634 render_yes_no_choice_cursor_oam_font_state_display_row_count_off_080d0634

- action: EQ; raw=0x00000a03; bytes=030a0000
- expression: FONT_STATE_DISPLAY_ROW_COUNT_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d05e4 render_yes_no_choice_cursor_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9408, asm/17_duelfield_pack_frame.s:9369 @080d05e8
- before data: {'address': '080d0634', 'min': '080d0634', 'max': '080d0637', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0634', 'min': '080d0634', 'max': '080d0637', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Dialog row-count byte atfont+0xa03; OAM placement uses its value>>1.
```

## 080d0638 render_yes_no_choice_cursor_oam_font_state_display_frame_step_lo_off_080d0638

- action: EQ; raw=0x00000a1b; bytes=1b0a0000
- expression: FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d05e4 render_yes_no_choice_cursor_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9410, asm/17_duelfield_pack_frame.s:9376 @080d05f6
- before data: {'address': '080d0638', 'min': '080d0638', 'max': '080d063b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0638', 'min': '080d0638', 'max': '080d063b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Timer low byte atfont+0xa1b; bits7:1 hold low7 timer bits, preservingbit0.
```

## 080d063c render_yes_no_choice_cursor_oam_font_state_choice_ordinal_off_080d063c

- action: EQ; raw=0x00000a14; bytes=140a0000
- expression: FONT_STATE_CHOICE_ORDINAL_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d05e4 render_yes_no_choice_cursor_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9412, asm/17_duelfield_pack_frame.s:9385 @080d0608
- before data: {'address': '080d063c', 'min': '080d063c', 'max': '080d063f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d063c', 'min': '080d063c', 'max': '080d063f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Binary choice ordinal atfont+0xa14.
```

## 080d0674 tick_yes_no_choice_dialog_ptr_g_font_state_080d0674

- action: REF_ADD; raw=0x0201f440; bytes=40f40102
- expression: gFontState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9442, asm/17_duelfield_pack_frame.s:9419 @080d0646
- before data: {'address': '080d0674', 'min': '080d0674', 'max': '080d0677', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0674', 'min': '080d0674', 'max': '080d0677', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Font/dialog base; all offsets are mode overlays.
```

## 080d0678 tick_yes_no_choice_dialog_font_state_display_row_count_off_080d0678

- action: EQ; raw=0x00000a03; bytes=030a0000
- expression: FONT_STATE_DISPLAY_ROW_COUNT_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9444, asm/17_duelfield_pack_frame.s:9420 @080d0648
- before data: {'address': '080d0678', 'min': '080d0678', 'max': '080d067b', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0678', 'min': '080d0678', 'max': '080d067b', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Dialog row-count byte atfont+0xa03; OAM placement uses its value>>1.
```

## 080d067c tick_yes_no_choice_dialog_font_state_display_phases_packed_off_080d067c

- action: EQ; raw=0x00000a18; bytes=180a0000
- expression: FONT_STATE_DISPLAY_PHASES_PACKED_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9446, asm/17_duelfield_pack_frame.s:9431 @080d0660
- before data: {'address': '080d067c', 'min': '080d067c', 'max': '080d067f', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d067c', 'min': '080d067c', 'max': '080d067f', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Packed dialog word atfont+0xa18; phase isbits16:9 andbit0 extends master.
```

## 080d06a8 tick_yes_no_choice_dialog_ptr_g_prng_080d06a8

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:9468, asm/17_duelfield_pack_frame.s:9448 @080d0680
- before data: {'address': '080d06a8', 'min': '080d06a8', 'max': '080d06ab', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d06a8', 'min': '080d06a8', 'max': '080d06ab', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Input/animation base; current consumers choose input+148 or animation+20c.
```

## 080d06ac tick_yes_no_choice_dialog_font_state_choice_ordinal_off_080d06ac

- action: EQ; raw=0x00000a14; bytes=140a0000
- expression: FONT_STATE_CHOICE_ORDINAL_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9470, asm/17_duelfield_pack_frame.s:9457 @080d0692
- before data: {'address': '080d06ac', 'min': '080d06ac', 'max': '080d06af', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d06ac', 'min': '080d06ac', 'max': '080d06af', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
YES/NO ordinal: A writes1-ordinal; B storesordinal1 andreturns result0 immediately.
```

## 080d06e0 tick_yes_no_choice_dialog_ptr_g_p1_life_points_080d06e0

- action: REF_PRESERVE; raw=0x0201c4e0; bytes=e0c40102
- expression: gP1LifePoints; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:9496, asm/17_duelfield_pack_frame.s:9477 @080d06ba
- before data: {'address': '080d06e0', 'min': '080d06e0', 'max': '080d06e3', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d06e0', 'min': '080d06e0', 'max': '080d06e3', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Player-data base; dialog results are written to+0x1d40.
```

## 080d06e4 tick_yes_no_choice_dialog_font_state_choice_ordinal_off_080d06e4

- action: EQ; raw=0x00000a14; bytes=140a0000
- expression: FONT_STATE_CHOICE_ORDINAL_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9498, asm/17_duelfield_pack_frame.s:9481 @080d06c2
- before data: {'address': '080d06e4', 'min': '080d06e4', 'max': '080d06e7', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d06e4', 'min': '080d06e4', 'max': '080d06e7', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
YES/NO ordinal: A writes1-ordinal; B storesordinal1 andreturns result0 immediately.
```

## 080d06e8 tick_yes_no_choice_dialog_demo_clear_bits_16_9_080d06e8

- action: EQ; raw=0xfffe01ff; bytes=ff01feff
- expression: DEMO_CLEAR_BITS_16_9; REUSE_EXISTING_EQU constants/demo_state.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9500, asm/17_duelfield_pack_frame.s:9486 @080d06cc
- before data: {'address': '080d06e8', 'min': '080d06e8', 'max': '080d06eb', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d06e8', 'min': '080d06e8', 'max': '080d06eb', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Clear dialog phasebits16:9, preserving the rest before settingphase1.
```

## 080d071c tick_yes_no_choice_dialog_ptr_g_p1_life_points_080d071c

- action: REF_PRESERVE; raw=0x0201c4e0; bytes=e0c40102
- expression: gP1LifePoints; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:9526, asm/17_duelfield_pack_frame.s:9506 @080d06f4
- before data: {'address': '080d071c', 'min': '080d071c', 'max': '080d071f', 'length': 4, 'type': '/pointer'}; containing: {'address': '080d071c', 'min': '080d071c', 'max': '080d071f', 'length': 4, 'type': '/pointer'}
- after EOL (ASCII):

```text
Player-data base; dialog results are written to+0x1d40.
```

## 080d0720 tick_yes_no_choice_dialog_font_state_choice_ordinal_off_080d0720

- action: EQ; raw=0x00000a14; bytes=140a0000
- expression: FONT_STATE_CHOICE_ORDINAL_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9528, asm/17_duelfield_pack_frame.s:9511 @080d06fe
- before data: {'address': '080d0720', 'min': '080d0720', 'max': '080d0723', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0720', 'min': '080d0720', 'max': '080d0723', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
YES/NO ordinal: A writes1-ordinal; B storesordinal1 andreturns result0 immediately.
```

## 080d0724 tick_yes_no_choice_dialog_demo_clear_bits_16_9_080d0724

- action: EQ; raw=0xfffe01ff; bytes=ff01feff
- expression: DEMO_CLEAR_BITS_16_9; REUSE_EXISTING_EQU constants/demo_state.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9530, asm/17_duelfield_pack_frame.s:9514 @080d0704
- before data: {'address': '080d0724', 'min': '080d0724', 'max': '080d0727', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0724', 'min': '080d0724', 'max': '080d0727', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Clear dialog phasebits16:9, preserving the rest before settingphase1.
```

## 080d0770 tick_yes_no_choice_dialog_font_state_display_frame_step_lo_off_080d0770

- action: EQ; raw=0x00000a1b; bytes=1b0a0000
- expression: FONT_STATE_DISPLAY_FRAME_STEP_LO_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9569, asm/17_duelfield_pack_frame.s:9532 @080d0728
- before data: {'address': '080d0770', 'min': '080d0770', 'max': '080d0773', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0770', 'min': '080d0770', 'max': '080d0773', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Timer low byte atfont+0xa1b; bits7:1 hold low7 timer bits, preservingbit0.
```

## 080d0774 tick_yes_no_choice_dialog_font_state_display_frame_step_hi_off_080d0774

- action: EQ; raw=0x00000a1c; bytes=1c0a0000
- expression: FONT_STATE_DISPLAY_FRAME_STEP_HI_OFF; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d0640 tick_yes_no_choice_dialog
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:9571, asm/17_duelfield_pack_frame.s:9537 @080d0732
- before data: {'address': '080d0774', 'min': '080d0774', 'max': '080d0777', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d0774', 'min': '080d0774', 'max': '080d0777', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Timer high byte atfont+0xa1c; bit0 is timer bit7, preserving other bits.
```

## 080d07b8 should_hide_zone_list_card_ptr_g_duel_ctx_080d07b8

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0784 should_hide_zone_list_card
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9610, asm/17_duelfield_pack_frame.s:9585 @080d0788
- before data: {'address': '080d07b8', 'min': '080d07b8', 'max': '080d07bb', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d07b8', 'min': '080d07b8', 'max': '080d07bb', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d07bc should_hide_zone_list_card_ptr_g_equip_effect_zone_base_080d07bc

- action: REF_ADD; raw=0x0201e4f0; bytes=f0e40102
- expression: gEquipEffectZoneBase; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0784 should_hide_zone_list_card
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9612, asm/17_duelfield_pack_frame.s:9593 @080d0798
- before data: {'address': '080d07bc', 'min': '080d07bc', 'max': '080d07bf', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d07bc', 'min': '080d07bc', 'max': '080d07bf', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Effect-context base; +4 must equal4 in the hidden-card predicate.
```

## 080d07c0 should_hide_zone_list_card_ptr_g_duel_card_ctx_base_080d07c0

- action: REF_ADD; raw=0x0201e2a0; bytes=a0e20102
- expression: gDuelCardCtxBase; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0784 should_hide_zone_list_card
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9614, asm/17_duelfield_pack_frame.s:9597 @080d07a0
- before data: {'address': '080d07c0', 'min': '080d07c0', 'max': '080d07c3', 'length': 4, 'type': '/undefined4'}; containing: {'address': '080d07c0', 'min': '080d07c0', 'max': '080d07c3', 'length': 4, 'type': '/undefined4'}
- after EOL (ASCII):

```text
Duel card context; +4 is the current player code.
```

## 080d07ec contains_zone_list_aux_slot_ptr_g_duel_ctx_080d07ec

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d07cc contains_zone_list_aux_slot
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9641, asm/17_duelfield_pack_frame.s:9628 @080d07d4
- before data: {'address': '080d07ec', 'min': '080d07ec', 'max': '080d07ef', 'length': 4, 'type': '/dword'}; containing: {'address': '080d07ec', 'min': '080d07ec', 'max': '080d07ef', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0884 dispatch_zone_card_display_by_mode_ptr_g_duel_ctx_080d0884

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0818 dispatch_zone_card_display_by_mode
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9723, asm/17_duelfield_pack_frame.s:9670 @080d081c
- before data: {'address': '080d0884', 'min': '080d0884', 'max': '080d0887', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0884', 'min': '080d0884', 'max': '080d0887', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0888 dispatch_zone_card_display_by_mode_ptr_g_duel_field_state_080d0888

- action: REF_ADD; raw=0x02023130; bytes=30310202
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0818 dispatch_zone_card_display_by_mode
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9725, asm/17_duelfield_pack_frame.s:9705 @080d0862
- before data: {'address': '080d0888', 'min': '080d0888', 'max': '080d088b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0888', 'min': '080d0888', 'max': '080d088b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Clear the selected-detail cache halfword atgDuelFieldState+8 before hidden/visible dispatch.
```

## 080d088c dispatch_zone_card_display_by_mode_ptr_g_duel_card_ctx_base_080d088c

- action: REF_ADD; raw=0x0201e2a0; bytes=a0e20102
- expression: gDuelCardCtxBase; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0818 dispatch_zone_card_display_by_mode
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:9727, asm/17_duelfield_pack_frame.s:9711 @080d086e
- before data: {'address': '080d088c', 'min': '080d088c', 'max': '080d088f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d088c', 'min': '080d088c', 'max': '080d088f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel card context; +4 is the current player code.
```

## 080d0b58 render_zone_card_list_panel_ptr_zone_card_list_frame_bg_tiles_080d0b58

- action: REF_ADD; raw=0x0600b0e0; bytes=e0b00006
- expression: zone_card_list_frame_bg_tiles; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10068, asm/17_duelfield_pack_frame.s:9748 @080d08b0
- before data: {'address': '080d0b58', 'min': '080d0b58', 'max': '080d0b5b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b58', 'min': '080d0b58', 'max': '080d0b5b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG destination for31 zone-card list frame tiles.
```

## 080d0b5c render_zone_card_list_panel_ptr_zone_card_list_frame_bg_tile_data_080d0b5c

- action: REF_ADD; raw=0x0988ad78; bytes=78ad8809
- expression: zone_card_list_frame_bg_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10070, asm/17_duelfield_pack_frame.s:9749 @080d08b2
- before data: {'address': '080d0b5c', 'min': '080d0b5c', 'max': '080d0b5f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b5c', 'min': '080d0b5c', 'max': '080d0b5f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
31-tile BG frame atlas, eight columns with one unfilled atlas cell; palette11 source is copied directly by D08C2.
```

## 080d0b60 render_zone_card_list_panel_ptr_bg_palram_slot_11_base_080d0b60

- action: REF_ADD; raw=0x05000160; bytes=60010005
- expression: BG_PALRAM_SLOT_11_BASE; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10072, asm/17_duelfield_pack_frame.s:9753 @080d08bc
- before data: {'address': '080d0b60', 'min': '080d0b60', 'max': '080d0b63', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b60', 'min': '080d0b60', 'max': '080d0b63', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG palettebank11 base; current frame copies32bytes here; other text/scene paths share this bank.
```

## 080d0b64 render_zone_card_list_panel_ptr_zone_card_list_frame_palette_080d0b64

- action: REF_ADD; raw=0x0988b158; bytes=58b18809
- expression: zone_card_list_frame_palette; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10074, asm/17_duelfield_pack_frame.s:9754 @080d08be
- before data: {'address': '080d0b64', 'min': '080d0b64', 'max': '080d0b67', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b64', 'min': '080d0b64', 'max': '080d0b67', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
ROM source of the32-byte zone-card list frame palette, copied to BG palettebank11 at0x05000160.
```

## 080d0b68 render_zone_card_list_panel_ptr_g_font_jp_ctx_080d0b68

- action: REF_ADD; raw=0x02006ed0; bytes=d06e0002
- expression: gFontJpCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10076, asm/17_duelfield_pack_frame.s:9762 @080d08d2, asm/17_duelfield_pack_frame.s:9844 @080d097c
- before data: {'address': '080d0b68', 'min': '080d0b68', 'max': '080d0b6b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b68', 'min': '080d0b68', 'max': '080d0b6b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Localized line-buffer/font context.
```

## 080d0b6c render_zone_card_list_panel_ptr_ewram_base_080d0b6c

- action: REF_ADD; raw=0x02000000; bytes=00000002
- expression: EWRAM_BASE; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10078, asm/17_duelfield_pack_frame.s:9763 @080d08d4, asm/17_duelfield_pack_frame.s:9845 @080d097e
- before data: {'address': '080d0b6c', 'min': '080d0b6c', 'max': '080d0b6f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b6c', 'min': '080d0b6c', 'max': '080d0b6f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
EWRAM base; add GSETTINGS_OFFSET for locale.
```

## 080d0b70 render_zone_card_list_panel_gsettings_offset_080d0b70

- action: EQ; raw=0x00006c2c; bytes=2c6c0000
- expression: GSETTINGS_OFFSET; REUSE_EXISTING_EQU constants/name_input.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10080, asm/17_duelfield_pack_frame.s:9764 @080d08d6, asm/17_duelfield_pack_frame.s:9846 @080d0980
- before data: {'address': '080d0b70', 'min': '080d0b70', 'max': '080d0b73', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b70', 'min': '080d0b70', 'max': '080d0b73', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Language/settings byte offset from EWRAM_BASE; low3 select locale.
```

## 080d0b74 render_zone_card_list_panel_ptr_font_jp_base_table_080d0b74

- action: REF_PRESERVE; raw=0x09e5f854; bytes=54f8e509
- expression: font_jp_base_table; REUSE_EXISTING_ASM_LABEL data/post-banlists-tables.s
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:10082, asm/17_duelfield_pack_frame.s:9779 @080d08f4, asm/17_duelfield_pack_frame.s:9861 @080d099e
- before data: {'address': '080d0b74', 'min': '080d0b74', 'max': '080d0b77', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b74', 'min': '080d0b74', 'max': '080d0b77', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing localized font pointer table.
```

## 080d0b78 render_zone_card_list_panel_card_desc_render_param_080d0b78

- action: EQ; raw=0x00008008; bytes=08800000
- expression: CARD_DESC_RENDER_PARAM; REUSE_EXISTING_EQU constants/card_info.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10084, asm/17_duelfield_pack_frame.s:9794 @080d0912, asm/17_duelfield_pack_frame.s:9903 @080d09f6
- before data: {'address': '080d0b78', 'min': '080d0b78', 'max': '080d0b7b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b78', 'min': '080d0b78', 'max': '080d0b7b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Dual-layer text parameter for the list prompt and empty-list caption.
```

## 080d0b7c render_zone_card_list_panel_ptr_g_zone_card_list_prompt_buffer_080d0b7c

- action: REF_ADD; raw=0x02022fac; bytes=ac2f0202
- expression: gZoneCardListPromptBuffer; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10086, asm/17_duelfield_pack_frame.s:9795 @080d0914
- before data: {'address': '080d0b7c', 'min': '080d0b7c', 'max': '080d0b7f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b7c', 'min': '080d0b7c', 'max': '080d0b7f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Zone-card list shared prompt string.
```

## 080d0b80 render_zone_card_list_panel_ptr_zone_card_list_prompt_bg_tiles_080d0b80

- action: REF_ADD; raw=0x0600bc00; bytes=00bc0006
- expression: zone_card_list_prompt_bg_tiles; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10088, asm/17_duelfield_pack_frame.s:9805 @080d092c
- before data: {'address': '080d0b80', 'min': '080d0b80', 'max': '080d0b83', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b80', 'min': '080d0b80', 'max': '080d0b83', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG destination for the27x2 zone-card list prompt.
```

## 080d0b84 render_zone_card_list_panel_ptr_card_display_frame_bg_map_left_080d0b84

- action: REF_ADD; raw=0x0600f00a; bytes=0af00006
- expression: card_display_frame_bg_map_left; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10090, asm/17_duelfield_pack_frame.s:9813 @080d0940
- before data: {'address': '080d0b84', 'min': '080d0b84', 'max': '080d0b87', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b84', 'min': '080d0b84', 'max': '080d0b87', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG tilemap destination at0x0600f00a; this panel writes two27-entry tile-index rows at0x40-byte row stride.
```

## 080d0b88 render_zone_card_list_panel_game_str_no_cards_id_080d0b88

- action: EQ; raw=0x000003e9; bytes=e9030000
- expression: GAME_STR_NO_CARDS_ID; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10092, asm/17_duelfield_pack_frame.s:9876 @080d09bc
- before data: {'address': '080d0b88', 'min': '080d0b88', 'max': '080d0b8b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b88', 'min': '080d0b88', 'max': '080d0b8b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Logical string0x3e9 maps to master500: There are no cards.
```

## 080d0b8c render_zone_card_list_panel_ptr_game_str_pointer_table_080d0b8c

- action: REF_PRESERVE; raw=0x08000f40; bytes=400f0008
- expression: game_str_pointer_table; REUSE_EXISTING_ASM_LABEL data/game-strings-pointer-table.s
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:10094, asm/17_duelfield_pack_frame.s:9880 @080d09c6
- before data: {'address': '080d0b8c', 'min': '080d0b8c', 'max': '080d0b8f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b8c', 'min': '080d0b8c', 'max': '080d0b8f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing six-language master pointer/offset table.
```

## 080d0b90 render_zone_card_list_panel_ptr_game_str_ja_080d0b90

- action: REF_PRESERVE; raw=0x09db9c10; bytes=109cdb09
- expression: game_str_ja; REUSE_EXISTING_ASM_LABEL data/game-strings-ja.s
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: PRESERVE_EXISTING_EXACT_SOURCE_TYPE_OPERAND_PRIMARY_AND_TARGET_METADATA
- evidence: asm/17_duelfield_pack_frame.s:10096, asm/17_duelfield_pack_frame.s:9894 @080d09e2
- before data: {'address': '080d0b90', 'min': '080d0b90', 'max': '080d0b93', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b90', 'min': '080d0b90', 'max': '080d0b93', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing game-string byte base.
```

## 080d0b94 render_zone_card_list_panel_ptr_shared_obj_text_tiles_12c00_080d0b94

- action: REF_ADD; raw=0x06012c00; bytes=002c0106
- expression: shared_obj_text_tiles_12c00; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10098, asm/17_duelfield_pack_frame.s:9943 @080d0a4e
- before data: {'address': '080d0b94', 'min': '080d0b94', 'max': '080d0b97', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b94', 'min': '080d0b94', 'max': '080d0b97', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared OBJ text region at0x06012c00; current list writes the empty caption; general text also targets it.
```

## 080d0b98 render_zone_card_list_panel_ptr_zone_card_list_scrollbar_obj_tiles_080d0b98

- action: REF_ADD; raw=0x060157c0; bytes=c0570106
- expression: zone_card_list_scrollbar_obj_tiles; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10100, asm/17_duelfield_pack_frame.s:9952 @080d0a64
- before data: {'address': '080d0b98', 'min': '080d0b98', 'max': '080d0b9b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b98', 'min': '080d0b98', 'max': '080d0b9b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x060157c0; consumer geometry is recorded by R8.
```

## 080d0b9c render_zone_card_list_panel_ptr_zone_card_list_scrollbar_tile_data_080d0b9c

- action: REF_ADD; raw=0x0988c6f0; bytes=f0c68809
- expression: zone_card_list_scrollbar_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10102, asm/17_duelfield_pack_frame.s:9953 @080d0a66
- before data: {'address': '080d0b9c', 'min': '080d0b9c', 'max': '080d0b9f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0b9c', 'min': '080d0b9c', 'max': '080d0b9f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Four partial-width white scrollbar rows, consumed from tile2BE by D0C7C proportional thumb geometry.
```

## 080d0ba0 render_zone_card_list_panel_ptr_card_selection_panel_label_obj_tiles_080d0ba0

- action: REF_ADD; raw=0x06013400; bytes=00340106
- expression: card_selection_panel_label_obj_tiles; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10104, asm/17_duelfield_pack_frame.s:9957 @080d0a70
- before data: {'address': '080d0ba0', 'min': '080d0ba0', 'max': '080d0ba3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0ba0', 'min': '080d0ba0', 'max': '080d0ba3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06013400; consumer geometry is recorded by R8.
```

## 080d0ba4 render_zone_card_list_panel_ptr_zone_card_list_zone_icon_tile_data_080d0ba4

- action: REF_ADD; raw=0x0988bbd0; bytes=d0bb8809
- expression: zone_card_list_zone_icon_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10106, asm/17_duelfield_pack_frame.s:9958 @080d0a72
- before data: {'address': '080d0ba4', 'min': '080d0ba4', 'max': '080d0ba7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0ba4', 'min': '080d0ba4', 'max': '080d0ba7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Two source16x2 panels at988BBD0/+400 are assembled side by side at6013400/6013600, destination stride400. Colored outlined cells and zone-symbol glyphs are visible.
```

## 080d0ba8 render_zone_card_list_panel_ptr_zone_card_list_aux_obj_tiles_16x2_b_080d0ba8

- action: REF_ADD; raw=0x06013600; bytes=00360106
- expression: zone_card_list_aux_obj_tiles_16x2_b; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10108, asm/17_duelfield_pack_frame.s:9963 @080d0a7e
- before data: {'address': '080d0ba8', 'min': '080d0ba8', 'max': '080d0bab', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0ba8', 'min': '080d0ba8', 'max': '080d0bab', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06013600; consumer geometry is recorded by R8.
```

## 080d0bac render_zone_card_list_panel_ptr_zone_card_list_round_marker_obj_tiles_080d0bac

- action: REF_ADD; raw=0x06015600; bytes=00560106
- expression: zone_card_list_round_marker_obj_tiles; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10110, asm/17_duelfield_pack_frame.s:9971 @080d0a90
- before data: {'address': '080d0bac', 'min': '080d0bac', 'max': '080d0baf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bac', 'min': '080d0bac', 'max': '080d0baf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06015600; consumer geometry is recorded by R8.
```

## 080d0bb0 render_zone_card_list_panel_ptr_zone_card_list_round_marker_tile_data_080d0bb0

- action: REF_ADD; raw=0x0988c7f0; bytes=f0c78809
- expression: zone_card_list_round_marker_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10112, asm/17_duelfield_pack_frame.s:9972 @080d0a92
- before data: {'address': '080d0bb0', 'min': '080d0bb0', 'max': '080d0bb3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bb0', 'min': '080d0bb0', 'max': '080d0bb3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Red and white rounded markers.
```

## 080d0bb4 render_zone_card_list_panel_ptr_zone_card_list_aux_obj_tiles_10x2_a_080d0bb4

- action: REF_ADD; raw=0x06015680; bytes=80560106
- expression: zone_card_list_aux_obj_tiles_10x2_a; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10114, asm/17_duelfield_pack_frame.s:9976 @080d0a9c
- before data: {'address': '080d0bb4', 'min': '080d0bb4', 'max': '080d0bb7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bb4', 'min': '080d0bb4', 'max': '080d0bb7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06015680; consumer geometry is recorded by R8.
```

## 080d0bb8 render_zone_card_list_panel_ptr_zone_card_list_aux_tile_data_10x2_a_080d0bb8

- action: REF_ADD; raw=0x0988c9f0; bytes=f0c98809
- expression: zone_card_list_aux_tile_data_10x2_a; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10116, asm/17_duelfield_pack_frame.s:9977 @080d0a9e
- before data: {'address': '080d0bb8', 'min': '080d0bb8', 'max': '080d0bbb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bb8', 'min': '080d0bb8', 'max': '080d0bbb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Five16x16 auxiliary icons; no unproved game-effect attribution.
```

## 080d0bbc render_zone_card_list_panel_ptr_zone_card_list_aux_obj_tiles_10x2_b_080d0bbc

- action: REF_ADD; raw=0x06015e80; bytes=805e0106
- expression: zone_card_list_aux_obj_tiles_10x2_b; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10118, asm/17_duelfield_pack_frame.s:9981 @080d0aa8
- before data: {'address': '080d0bbc', 'min': '080d0bbc', 'max': '080d0bbf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bbc', 'min': '080d0bbc', 'max': '080d0bbf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06015e80; consumer geometry is recorded by R8.
```

## 080d0bc0 render_zone_card_list_panel_ptr_zone_card_list_aux_tile_data_10x2_b_080d0bc0

- action: REF_ADD; raw=0x0988cc70; bytes=70cc8809
- expression: zone_card_list_aux_tile_data_10x2_b; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10120, asm/17_duelfield_pack_frame.s:9982 @080d0aaa
- before data: {'address': '080d0bc0', 'min': '080d0bc0', 'max': '080d0bc3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bc0', 'min': '080d0bc0', 'max': '080d0bc3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Five16x16 auxiliary icons; no unproved game-effect attribution.
```

## 080d0bc4 render_zone_card_list_panel_ptr_zone_card_list_square_cursor_obj_tiles_080d0bc4

- action: REF_ADD; raw=0x06013f80; bytes=803f0106
- expression: zone_card_list_square_cursor_obj_tiles; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10122, asm/17_duelfield_pack_frame.s:9986 @080d0ab4
- before data: {'address': '080d0bc4', 'min': '080d0bc4', 'max': '080d0bc7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bc4', 'min': '080d0bc4', 'max': '080d0bc7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06013f80; consumer geometry is recorded by R8.
```

## 080d0bc8 render_zone_card_list_panel_ptr_zone_card_list_square_cursor_tile_data_080d0bc8

- action: REF_ADD; raw=0x0988c3f0; bytes=f0c38809
- expression: zone_card_list_square_cursor_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10124, asm/17_duelfield_pack_frame.s:9987 @080d0ab6
- before data: {'address': '080d0bc8', 'min': '080d0bc8', 'max': '080d0bcb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bc8', 'min': '080d0bc8', 'max': '080d0bcb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Red and white square cursor outline.
```

## 080d0bcc render_zone_card_list_panel_ptr_shared_obj_text_tiles_12800_080d0bcc

- action: REF_ADD; raw=0x06012800; bytes=00280106
- expression: shared_obj_text_tiles_12800; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10126, asm/17_duelfield_pack_frame.s:9991 @080d0ac0
- before data: {'address': '080d0bcc', 'min': '080d0bcc', 'max': '080d0bcf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bcc', 'min': '080d0bcc', 'max': '080d0bcf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06012800; consumer geometry is recorded by R8.
```

## 080d0bd0 render_zone_card_list_panel_ptr_zone_card_list_side_arrow_tile_data_080d0bd0

- action: REF_ADD; raw=0x0988cef0; bytes=f0ce8809
- expression: zone_card_list_side_arrow_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10128, asm/17_duelfield_pack_frame.s:9992 @080d0ac2
- before data: {'address': '080d0bd0', 'min': '080d0bd0', 'max': '080d0bd3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bd0', 'min': '080d0bd0', 'max': '080d0bd3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Two small horizontal side arrows.
```

## 080d0bd4 render_zone_card_list_panel_ptr_zone_card_list_small_cursor_obj_tiles_080d0bd4

- action: REF_ADD; raw=0x06014f00; bytes=004f0106
- expression: zone_card_list_small_cursor_obj_tiles; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10130, asm/17_duelfield_pack_frame.s:9996 @080d0acc
- before data: {'address': '080d0bd4', 'min': '080d0bd4', 'max': '080d0bd7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bd4', 'min': '080d0bd4', 'max': '080d0bd7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06014f00; consumer geometry is recorded by R8.
```

## 080d0bd8 render_zone_card_list_panel_ptr_zone_card_list_small_cursor_tile_data_080d0bd8

- action: REF_ADD; raw=0x0988c5f0; bytes=f0c58809
- expression: zone_card_list_small_cursor_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10132, asm/17_duelfield_pack_frame.s:9997 @080d0ace
- before data: {'address': '080d0bd8', 'min': '080d0bd8', 'max': '080d0bdb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bd8', 'min': '080d0bd8', 'max': '080d0bdb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Blue small cursor outline.
```

## 080d0bdc render_zone_card_list_panel_ptr_zone_card_list_ok_label_obj_tiles_080d0bdc

- action: REF_ADD; raw=0x06014f80; bytes=804f0106
- expression: zone_card_list_ok_label_obj_tiles; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10134, asm/17_duelfield_pack_frame.s:10001 @080d0ad8
- before data: {'address': '080d0bdc', 'min': '080d0bdc', 'max': '080d0bdf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bdc', 'min': '080d0bdc', 'max': '080d0bdf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Reviewed zone-card list OBJ destination at0x06014f80; consumer geometry is recorded by R8.
```

## 080d0be0 render_zone_card_list_panel_ptr_zone_card_list_ok_label_tile_data_080d0be0

- action: REF_ADD; raw=0x0988bad0; bytes=d0ba8809
- expression: zone_card_list_ok_label_tile_data; NEW_ADDRESS_EQU constants/rom_data.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10136, asm/17_duelfield_pack_frame.s:10002 @080d0ada
- before data: {'address': '080d0be0', 'min': '080d0be0', 'max': '080d0be3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0be0', 'min': '080d0be0', 'max': '080d0be3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Red OK label.
```

## 080d0be4 render_zone_card_list_panel_ptr_g_duel_ctx_080d0be4

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10138, asm/17_duelfield_pack_frame.s:10006 @080d0ae4
- before data: {'address': '080d0be4', 'min': '080d0be4', 'max': '080d0be7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0be4', 'min': '080d0be4', 'max': '080d0be7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0be8 render_zone_card_list_panel_duel_ctx_list_entry_count_lo_off_080d0be8

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10140, asm/17_duelfield_pack_frame.s:10007 @080d0ae6
- before data: {'address': '080d0be8', 'min': '080d0be8', 'max': '080d0beb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0be8', 'min': '080d0be8', 'max': '080d0beb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d0bec render_zone_card_list_panel_duel_ctx_list_entry_count_hi_off_080d0bec

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10142, asm/17_duelfield_pack_frame.s:10011 @080d0aee
- before data: {'address': '080d0bec', 'min': '080d0bec', 'max': '080d0bef', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bec', 'min': '080d0bec', 'max': '080d0bef', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d0bf0 render_zone_card_list_panel_duel_ctx_list_control_2f54_off_080d0bf0

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10144, asm/17_duelfield_pack_frame.s:10024 @080d0b06, asm/17_duelfield_pack_frame.s:10053 @080d0b3c
- before data: {'address': '080d0bf0', 'min': '080d0bf0', 'max': '080d0bf3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bf0', 'min': '080d0bf0', 'max': '080d0bf3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d0bf4 render_zone_card_list_panel_duel_ctx_list_control_2f53_off_080d0bf4

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d08a4 render_zone_card_list_panel
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10146, asm/17_duelfield_pack_frame.s:10049 @080d0b34
- before data: {'address': '080d0bf4', 'min': '080d0bf4', 'max': '080d0bf7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0bf4', 'min': '080d0bf4', 'max': '080d0bf7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d0cb4 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d0cb4

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10243, asm/17_duelfield_pack_frame.s:10220 @080d0c88
- before data: {'address': '080d0cb4', 'min': '080d0cb4', 'max': '080d0cb7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0cb4', 'min': '080d0cb4', 'max': '080d0cb7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0cb8 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f53_off_080d0cb8

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10245, asm/17_duelfield_pack_frame.s:10221 @080d0c8a
- before data: {'address': '080d0cb8', 'min': '080d0cb8', 'max': '080d0cbb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0cb8', 'min': '080d0cb8', 'max': '080d0cbb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d0cbc render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f54_off_080d0cbc

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10247, asm/17_duelfield_pack_frame.s:10225 @080d0c92
- before data: {'address': '080d0cbc', 'min': '080d0cbc', 'max': '080d0cbf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0cbc', 'min': '080d0cbc', 'max': '080d0cbf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d0cc0 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_hi_off_080d0cc0

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10249, asm/17_duelfield_pack_frame.s:10236 @080d0ca8
- before data: {'address': '080d0cc0', 'min': '080d0cc0', 'max': '080d0cc3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0cc0', 'min': '080d0cc0', 'max': '080d0cc3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d0d38 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d0d38

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10312, asm/17_duelfield_pack_frame.s:10251 @080d0cc4, asm/17_duelfield_pack_frame.s:10265 @080d0cde, asm/17_duelfield_pack_frame.s:10291 @080d0d10, asm/17_duelfield_pack_frame.s:10304 @080d0d2a
- before data: {'address': '080d0d38', 'min': '080d0d38', 'max': '080d0d3b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d38', 'min': '080d0d38', 'max': '080d0d3b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0d3c render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d0d3c

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10314, asm/17_duelfield_pack_frame.s:10252 @080d0cc6
- before data: {'address': '080d0d3c', 'min': '080d0d3c', 'max': '080d0d3f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d3c', 'min': '080d0d3c', 'max': '080d0d3f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d0d40 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_hi_off_080d0d40

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10316, asm/17_duelfield_pack_frame.s:10256 @080d0cce, asm/17_duelfield_pack_frame.s:10305 @080d0d2c
- before data: {'address': '080d0d40', 'min': '080d0d40', 'max': '080d0d43', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d40', 'min': '080d0d40', 'max': '080d0d43', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d0d44 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f54_off_080d0d44

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10318, asm/17_duelfield_pack_frame.s:10266 @080d0ce0
- before data: {'address': '080d0d44', 'min': '080d0d44', 'max': '080d0d47', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d44', 'min': '080d0d44', 'max': '080d0d47', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d0d48 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f53_off_080d0d48

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10320, asm/17_duelfield_pack_frame.s:10292 @080d0d12
- before data: {'address': '080d0d48', 'min': '080d0d48', 'max': '080d0d4b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d48', 'min': '080d0d48', 'max': '080d0d4b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d0d88 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d0d88

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10354, asm/17_duelfield_pack_frame.s:10322 @080d0d4c, asm/17_duelfield_pack_frame.s:10345 @080d0d78
- before data: {'address': '080d0d88', 'min': '080d0d88', 'max': '080d0d8b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d88', 'min': '080d0d88', 'max': '080d0d8b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0d8c render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d0d8c

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10356, asm/17_duelfield_pack_frame.s:10323 @080d0d4e
- before data: {'address': '080d0d8c', 'min': '080d0d8c', 'max': '080d0d8f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d8c', 'min': '080d0d8c', 'max': '080d0d8f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d0d90 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_hi_off_080d0d90

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10358, asm/17_duelfield_pack_frame.s:10327 @080d0d56, asm/17_duelfield_pack_frame.s:10348 @080d0d7e
- before data: {'address': '080d0d90', 'min': '080d0d90', 'max': '080d0d93', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0d90', 'min': '080d0d90', 'max': '080d0d93', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d0dac render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d0dac

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10373, asm/17_duelfield_pack_frame.s:10360 @080d0d94
- before data: {'address': '080d0dac', 'min': '080d0dac', 'max': '080d0daf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0dac', 'min': '080d0dac', 'max': '080d0daf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d0df4 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d0df4

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10410, asm/17_duelfield_pack_frame.s:10388 @080d0dca
- before data: {'address': '080d0df4', 'min': '080d0df4', 'max': '080d0df7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0df4', 'min': '080d0df4', 'max': '080d0df7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0df8 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f53_off_080d0df8

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10412, asm/17_duelfield_pack_frame.s:10389 @080d0dcc
- before data: {'address': '080d0df8', 'min': '080d0df8', 'max': '080d0dfb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0df8', 'min': '080d0df8', 'max': '080d0dfb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d0dfc render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f54_off_080d0dfc

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10414, asm/17_duelfield_pack_frame.s:10393 @080d0dd4
- before data: {'address': '080d0dfc', 'min': '080d0dfc', 'max': '080d0dff', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0dfc', 'min': '080d0dfc', 'max': '080d0dff', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d0e94 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d0e94

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10490, asm/17_duelfield_pack_frame.s:10416 @080d0e00
- before data: {'address': '080d0e94', 'min': '080d0e94', 'max': '080d0e97', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0e94', 'min': '080d0e94', 'max': '080d0e97', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d0e98 render_zone_card_list_scrollbar_oam_zone_card_list_overflow_fill_attr_080d0e98

- action: EQ; raw=0x000022be; bytes=be220000
- expression: ZONE_CARD_LIST_OVERFLOW_FILL_ATTR; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10492, asm/17_duelfield_pack_frame.s:10432 @080d0e20
- before data: {'address': '080d0e98', 'min': '080d0e98', 'max': '080d0e9b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0e98', 'min': '080d0e98', 'max': '080d0e9b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Scrollbar full-tile attr2: tile0x2be with OBJpalette2.
```

## 080d0e9c render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f53_off_080d0e9c

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10494, asm/17_duelfield_pack_frame.s:10437 @080d0e2a, asm/17_duelfield_pack_frame.s:10463 @080d0e5e
- before data: {'address': '080d0e9c', 'min': '080d0e9c', 'max': '080d0e9f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0e9c', 'min': '080d0e9c', 'max': '080d0e9f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d0ea0 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f54_off_080d0ea0

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10496, asm/17_duelfield_pack_frame.s:10441 @080d0e32, asm/17_duelfield_pack_frame.s:10467 @080d0e66
- before data: {'address': '080d0ea0', 'min': '080d0ea0', 'max': '080d0ea3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0ea0', 'min': '080d0ea0', 'max': '080d0ea3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d0ea4 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d0ea4

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10498, asm/17_duelfield_pack_frame.s:10462 @080d0e5c
- before data: {'address': '080d0ea4', 'min': '080d0ea4', 'max': '080d0ea7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0ea4', 'min': '080d0ea4', 'max': '080d0ea7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0ea8 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_hi_off_080d0ea8

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10500, asm/17_duelfield_pack_frame.s:10477 @080d0e7a
- before data: {'address': '080d0ea8', 'min': '080d0ea8', 'max': '080d0eab', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0ea8', 'min': '080d0ea8', 'max': '080d0eab', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d0f1c render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d0f1c

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10559, asm/17_duelfield_pack_frame.s:10502 @080d0eac, asm/17_duelfield_pack_frame.s:10507 @080d0eb6, asm/17_duelfield_pack_frame.s:10536 @080d0ef0
- before data: {'address': '080d0f1c', 'min': '080d0f1c', 'max': '080d0f1f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f1c', 'min': '080d0f1c', 'max': '080d0f1f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0f20 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d0f20

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10561, asm/17_duelfield_pack_frame.s:10503 @080d0eae
- before data: {'address': '080d0f20', 'min': '080d0f20', 'max': '080d0f23', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f20', 'min': '080d0f20', 'max': '080d0f23', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d0f24 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_hi_off_080d0f24

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10563, asm/17_duelfield_pack_frame.s:10508 @080d0eb8, asm/17_duelfield_pack_frame.s:10551 @080d0f0e
- before data: {'address': '080d0f24', 'min': '080d0f24', 'max': '080d0f27', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f24', 'min': '080d0f24', 'max': '080d0f27', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d0f28 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f53_off_080d0f28

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10565, asm/17_duelfield_pack_frame.s:10537 @080d0ef2
- before data: {'address': '080d0f28', 'min': '080d0f28', 'max': '080d0f2b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f28', 'min': '080d0f28', 'max': '080d0f2b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d0f2c render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f54_off_080d0f2c

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10567, asm/17_duelfield_pack_frame.s:10541 @080d0efa
- before data: {'address': '080d0f2c', 'min': '080d0f2c', 'max': '080d0f2f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f2c', 'min': '080d0f2c', 'max': '080d0f2f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d0f84 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d0f84

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10612, asm/17_duelfield_pack_frame.s:10569 @080d0f30, asm/17_duelfield_pack_frame.s:10574 @080d0f3a, asm/17_duelfield_pack_frame.s:10590 @080d0f5a
- before data: {'address': '080d0f84', 'min': '080d0f84', 'max': '080d0f87', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f84', 'min': '080d0f84', 'max': '080d0f87', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d0f88 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d0f88

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10614, asm/17_duelfield_pack_frame.s:10570 @080d0f32
- before data: {'address': '080d0f88', 'min': '080d0f88', 'max': '080d0f8b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f88', 'min': '080d0f88', 'max': '080d0f8b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d0f8c render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f53_off_080d0f8c

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10616, asm/17_duelfield_pack_frame.s:10591 @080d0f5c
- before data: {'address': '080d0f8c', 'min': '080d0f8c', 'max': '080d0f8f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f8c', 'min': '080d0f8c', 'max': '080d0f8f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d0f90 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f54_off_080d0f90

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10618, asm/17_duelfield_pack_frame.s:10595 @080d0f64
- before data: {'address': '080d0f90', 'min': '080d0f90', 'max': '080d0f93', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f90', 'min': '080d0f90', 'max': '080d0f93', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d0f94 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_hi_off_080d0f94

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10620, asm/17_duelfield_pack_frame.s:10605 @080d0f78
- before data: {'address': '080d0f94', 'min': '080d0f94', 'max': '080d0f97', 'length': 4, 'type': '/dword'}; containing: {'address': '080d0f94', 'min': '080d0f94', 'max': '080d0f97', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d1000 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d1000

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10677, asm/17_duelfield_pack_frame.s:10622 @080d0f98, asm/17_duelfield_pack_frame.s:10654 @080d0fd4, asm/17_duelfield_pack_frame.s:10669 @080d0ff2
- before data: {'address': '080d1000', 'min': '080d1000', 'max': '080d1003', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1000', 'min': '080d1000', 'max': '080d1003', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d1004 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d1004

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10679, asm/17_duelfield_pack_frame.s:10623 @080d0f9a
- before data: {'address': '080d1004', 'min': '080d1004', 'max': '080d1007', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1004', 'min': '080d1004', 'max': '080d1007', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

## 080d1008 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_hi_off_080d1008

- action: EQ; raw=0x00002f58; bytes=582f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10681, asm/17_duelfield_pack_frame.s:10627 @080d0fa2, asm/17_duelfield_pack_frame.s:10670 @080d0ff4
- before data: {'address': '080d1008', 'min': '080d1008', 'max': '080d100b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1008', 'min': '080d1008', 'max': '080d100b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List count high byte atDuelCtx+0x2f58; low5 extend count, halfwordbits12:5 arecontrolled count.
```

## 080d100c render_zone_card_list_scrollbar_oam_zone_card_list_overflow_first_tile_080d100c

- action: EQ; raw=0x000002be; bytes=be020000
- expression: ZONE_CARD_LIST_OVERFLOW_FIRST_TILE; NEW_NUMERIC_EQU constants/card_info.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10683, asm/17_duelfield_pack_frame.s:10652 @080d0fd0
- before data: {'address': '080d100c', 'min': '080d100c', 'max': '080d100f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d100c', 'min': '080d100c', 'max': '080d100f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
First OBJ scrollbar tile0x2be, from the reviewed white-bar2x4 asset.
```

## 080d1010 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f53_off_080d1010

- action: EQ; raw=0x00002f53; bytes=532f0000
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10685, asm/17_duelfield_pack_frame.s:10655 @080d0fd6
- before data: {'address': '080d1010', 'min': '080d1010', 'max': '080d1013', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1010', 'min': '080d1010', 'max': '080d1013', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List control atDuelCtx+0x2f53; its high3 bits combine withlow5 at+0x2f54.
```

## 080d1014 render_zone_card_list_scrollbar_oam_duel_ctx_list_control_2f54_off_080d1014

- action: EQ; raw=0x00002f54; bytes=542f0000
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10687, asm/17_duelfield_pack_frame.s:10659 @080d0fde
- before data: {'address': '080d1014', 'min': '080d1014', 'max': '080d1017', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1014', 'min': '080d1014', 'max': '080d1017', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List packed control atDuelCtx+0x2f54; low5 extend control, bits20:13 arewindow start.
```

## 080d1080 render_zone_card_list_scrollbar_oam_ptr_g_duel_ctx_080d1080

- action: REF_ADD; raw=0x02020160; bytes=60010202
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10744, asm/17_duelfield_pack_frame.s:10689 @080d1018, asm/17_duelfield_pack_frame.s:10694 @080d1022
- before data: {'address': '080d1080', 'min': '080d1080', 'max': '080d1083', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1080', 'min': '080d1080', 'max': '080d1083', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Duel context/list record base; each record is40bytes.
```

## 080d1084 render_zone_card_list_scrollbar_oam_duel_ctx_list_entry_count_lo_off_080d1084

- action: EQ; raw=0x00002f57; bytes=572f0000
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner: 080d0c7c render_zone_card_list_scrollbar_oam
- native ref policy: ADD_NATIVE_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10746, asm/17_duelfield_pack_frame.s:10690 @080d101a
- before data: {'address': '080d1084', 'min': '080d1084', 'max': '080d1087', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1084', 'min': '080d1084', 'max': '080d1087', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
List entry-count low byte atDuelCtx+0x2f57; high3 combine withlow5 at+0x2f58.
```

