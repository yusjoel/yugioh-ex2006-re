# Refine Slots: F17-Seg-6

权威原语: f17-seg6-semantic-primitives-v3.json. 51EQ/11REF_ADD/20REF_PRESERVE, 82槽. before为fresh Main-v1; 4新R4池原data/owner/primary/Instruction均None.

## 080d10c4 render_zone_card_list_cursor_oam_ptr_gduelctx_080d10c4

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10781, asm/17_duelfield_pack_frame.s:10756 @080d1094
- before data: {'address': '080d10c4', 'min': '080d10c4', 'max': '080d10c7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d10c4', 'min': '080d10c4', 'max': '080d10c7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d10c8 render_zone_card_list_cursor_oam_duel_ctx_list_control_2f53_off_080d10c8

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10783, asm/17_duelfield_pack_frame.s:10757 @080d1096
- before data: {'address': '080d10c8', 'min': '080d10c8', 'max': '080d10cb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d10c8', 'min': '080d10c8', 'max': '080d10cb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d10cc render_zone_card_list_cursor_oam_duel_ctx_list_control_2f54_off_080d10cc

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10785, asm/17_duelfield_pack_frame.s:10761 @080d109e
- before data: {'address': '080d10cc', 'min': '080d10cc', 'max': '080d10cf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d10cc', 'min': '080d10cc', 'max': '080d10cf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d10d0 render_zone_card_list_cursor_oam_duel_ctx_list_entry_count_hi_off_080d10d0

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10787, asm/17_duelfield_pack_frame.s:10772 @080d10b4
- before data: {'address': '080d10d0', 'min': '080d10d0', 'max': '080d10d3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d10d0', 'min': '080d10d0', 'max': '080d10d3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1118 render_zone_card_list_cursor_oam_duel_ctx_list_entry_count_lo_off_080d1118

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10825, asm/17_duelfield_pack_frame.s:10789 @080d10d4
- before data: {'address': '080d1118', 'min': '080d1118', 'max': '080d111b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1118', 'min': '080d1118', 'max': '080d111b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f57: high3 bits are the low3 bits of the entry count, combined with byte+0x2f58 low5 bits shifted3.
```

## 080d111c render_zone_card_list_cursor_oam_duel_ctx_list_entry_count_hi_off_080d111c

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10827, asm/17_duelfield_pack_frame.s:10793 @080d10dc, asm/17_duelfield_pack_frame.s:10817 @080d110a
- before data: {'address': '080d111c', 'min': '080d111c', 'max': '080d111f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d111c', 'min': '080d111c', 'max': '080d111f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1120 render_zone_card_list_cursor_oam_duel_ctx_list_control_2f53_off_080d1120

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10829, asm/17_duelfield_pack_frame.s:10803 @080d10ee
- before data: {'address': '080d1120', 'min': '080d1120', 'max': '080d1123', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1120', 'min': '080d1120', 'max': '080d1123', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d1124 render_zone_card_list_cursor_oam_duel_ctx_list_control_2f54_off_080d1124

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10831, asm/17_duelfield_pack_frame.s:10807 @080d10f6
- before data: {'address': '080d1124', 'min': '080d1124', 'max': '080d1127', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1124', 'min': '080d1124', 'max': '080d1127', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d1140 render_zone_card_list_cursor_oam_duel_ctx_list_entry_count_lo_off_080d1140

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10846, asm/17_duelfield_pack_frame.s:10833 @080d1128
- before data: {'address': '080d1140', 'min': '080d1140', 'max': '080d1143', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1140', 'min': '080d1140', 'max': '080d1143', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f57: high3 bits are the low3 bits of the entry count, combined with byte+0x2f58 low5 bits shifted3.
```

## 080d1144 render_zone_card_list_cursor_oam_duel_ctx_list_entry_count_hi_off_080d1144

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10848, asm/17_duelfield_pack_frame.s:10837 @080d1130
- before data: {'address': '080d1144', 'min': '080d1144', 'max': '080d1147', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1144', 'min': '080d1144', 'max': '080d1147', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1170 render_zone_card_list_cursor_oam_duel_ctx_list_control_2f54_off_080d1170

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10872, asm/17_duelfield_pack_frame.s:10859 @080d1158
- before data: {'address': '080d1170', 'min': '080d1170', 'max': '080d1173', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1170', 'min': '080d1170', 'max': '080d1173', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d11a8 render_zone_card_list_cursor_oam_duel_ctx_list_control_2f53_off_080d11a8

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10902, asm/17_duelfield_pack_frame.s:10880 @080d117e
- before data: {'address': '080d11a8', 'min': '080d11a8', 'max': '080d11ab', 'length': 4, 'type': '/dword'}; containing: {'address': '080d11a8', 'min': '080d11a8', 'max': '080d11ab', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d11ac render_zone_card_list_cursor_oam_duel_ctx_list_entry_count_hi_off_080d11ac

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10904, asm/17_duelfield_pack_frame.s:10891 @080d1194
- before data: {'address': '080d11ac', 'min': '080d11ac', 'max': '080d11af', 'length': 4, 'type': '/dword'}; containing: {'address': '080d11ac', 'min': '080d11ac', 'max': '080d11af', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1200 render_zone_card_list_cursor_oam_ptr_gduelctx_080d1200

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:10945, asm/17_duelfield_pack_frame.s:10911 @080d11ba
- before data: {'address': '080d1200', 'min': '080d1200', 'max': '080d1203', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1200', 'min': '080d1200', 'max': '080d1203', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d1204 render_zone_card_list_cursor_oam_duel_ctx_list_visible_selection_packed_off_080d1204

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10947, asm/17_duelfield_pack_frame.s:10912 @080d11bc
- before data: {'address': '080d1204', 'min': '080d1204', 'max': '080d1207', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1204', 'min': '080d1204', 'max': '080d1207', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 are the visible selection used by the list cursor and image-refresh path.
```

## 080d1208 render_zone_card_list_cursor_oam_ptr_gprng_080d1208

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003; source_kind=EXISTING_WORD
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:10949, asm/17_duelfield_pack_frame.s:10925 @080d11d6
- before data: {'address': '080d1208', 'min': '080d1208', 'max': '080d120b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1208', 'min': '080d1208', 'max': '080d120b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing gPrng base; current renderers read animation halfword at+0x20c for palette/arrow-motion frames and effect-badge cycling.
```

## 080d1224 render_zone_card_list_cursor_oam_ptr_gprng_080d1224

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003; source_kind=EXISTING_WORD
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:10964, asm/17_duelfield_pack_frame.s:10951 @080d120c
- before data: {'address': '080d1224', 'min': '080d1224', 'max': '080d1227', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1224', 'min': '080d1224', 'max': '080d1227', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing gPrng base; current renderers read animation halfword at+0x20c for palette/arrow-motion frames and effect-badge cycling.
```

## 080d1228 render_zone_card_list_cursor_oam_zone_card_list_secondary_arrow_tile_080d1228

- action: EQ; raw=0x00000141; bytes=41010000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_SECONDARY_ARROW_TILE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:10966, asm/17_duelfield_pack_frame.s:10959 @080d121c
- before data: {'address': '080d1228', 'min': '080d1228', 'max': '080d122b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1228', 'min': '080d1228', 'max': '080d122b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
OBJ tile0x141 is the cyan side-arrow from source0x0988cef0; palette0, with right-side horizontal flip passed in attr1.
```

## 080d124c render_zone_card_list_cursor_oam_ptr_gprng_080d124c

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003; source_kind=EXISTING_WORD
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:10985, asm/17_duelfield_pack_frame.s:10968 @080d122c
- before data: {'address': '080d124c', 'min': '080d124c', 'max': '080d124f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d124c', 'min': '080d124c', 'max': '080d124f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing gPrng base; current renderers read animation halfword at+0x20c for palette/arrow-motion frames and effect-badge cycling.
```

## 080d1354 render_zone_card_list_cursor_oam_zone_card_list_fixed_marker_xy_080d1354

- action: EQ; raw=0x0080007c; bytes=7c008000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_FIXED_MARKER_XY; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11109, asm/17_duelfield_pack_frame.s:10987 @080d1250
- before data: {'address': '080d1354', 'min': '080d1354', 'max': '080d1357', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1354', 'min': '080d1354', 'max': '080d1357', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Packed OAM coordinate x=124,y=128 for the fixed selection/readiness marker; writer receives0x0080007c unchanged.
```

## 080d1358 render_zone_card_list_cursor_oam_ptr_gprng_080d1358

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003; source_kind=EXISTING_WORD
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11111, asm/17_duelfield_pack_frame.s:10990 @080d1256
- before data: {'address': '080d1358', 'min': '080d1358', 'max': '080d135b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1358', 'min': '080d1358', 'max': '080d135b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing gPrng base; current renderers read animation halfword at+0x20c for palette/arrow-motion frames and effect-badge cycling.
```

## 080d135c render_zone_card_list_cursor_oam_ptr_gduelctx_080d135c

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11113, asm/17_duelfield_pack_frame.s:11010 @080d1280
- before data: {'address': '080d135c', 'min': '080d135c', 'max': '080d135f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d135c', 'min': '080d135c', 'max': '080d135f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d1360 render_zone_card_list_cursor_oam_duel_ctx_list_control_2f53_off_080d1360

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11115, asm/17_duelfield_pack_frame.s:11011 @080d1282
- before data: {'address': '080d1360', 'min': '080d1360', 'max': '080d1363', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1360', 'min': '080d1360', 'max': '080d1363', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d1364 render_zone_card_list_cursor_oam_duel_ctx_list_control_2f54_off_080d1364

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11117, asm/17_duelfield_pack_frame.s:11016 @080d128c
- before data: {'address': '080d1364', 'min': '080d1364', 'max': '080d1367', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1364', 'min': '080d1364', 'max': '080d1367', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d1368 render_zone_card_list_cursor_oam_duel_ctx_list_style_selector_packed_off_080d1368

- action: EQ; raw=0x00002f52; bytes=522f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d1088 render_zone_card_list_cursor_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11119, asm/17_duelfield_pack_frame.s:11063 @080d12f2
- before data: {'address': '080d1368', 'min': '080d1368', 'max': '080d136b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1368', 'min': '080d1368', 'max': '080d136b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f52 bits12:5 select the second header-row cursor and per-record marker style.
```

## 080d13ac render_zone_card_list_entries_oam_ptr_gduelctx_080d13ac

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11156, asm/17_duelfield_pack_frame.s:11130 @080d137a
- before data: {'address': '080d13ac', 'min': '080d13ac', 'max': '080d13af', 'length': 4, 'type': '/dword'}; containing: {'address': '080d13ac', 'min': '080d13ac', 'max': '080d13af', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d13b0 render_zone_card_list_entries_oam_duel_ctx_list_control_2f53_off_080d13b0

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11158, asm/17_duelfield_pack_frame.s:11131 @080d137c
- before data: {'address': '080d13b0', 'min': '080d13b0', 'max': '080d13b3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d13b0', 'min': '080d13b0', 'max': '080d13b3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d13b4 render_zone_card_list_entries_oam_duel_ctx_list_control_2f54_off_080d13b4

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11160, asm/17_duelfield_pack_frame.s:11135 @080d1384
- before data: {'address': '080d13b4', 'min': '080d13b4', 'max': '080d13b7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d13b4', 'min': '080d13b4', 'max': '080d13b7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d13b8 render_zone_card_list_entries_oam_duel_ctx_list_entry_count_hi_off_080d13b8

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11162, asm/17_duelfield_pack_frame.s:11146 @080d139a
- before data: {'address': '080d13b8', 'min': '080d13b8', 'max': '080d13bb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d13b8', 'min': '080d13b8', 'max': '080d13bb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1400 render_zone_card_list_entries_oam_duel_ctx_list_entry_count_lo_off_080d1400

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11200, asm/17_duelfield_pack_frame.s:11164 @080d13bc
- before data: {'address': '080d1400', 'min': '080d1400', 'max': '080d1403', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1400', 'min': '080d1400', 'max': '080d1403', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f57: high3 bits are the low3 bits of the entry count, combined with byte+0x2f58 low5 bits shifted3.
```

## 080d1404 render_zone_card_list_entries_oam_duel_ctx_list_entry_count_hi_off_080d1404

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11202, asm/17_duelfield_pack_frame.s:11168 @080d13c4, asm/17_duelfield_pack_frame.s:11192 @080d13f2
- before data: {'address': '080d1404', 'min': '080d1404', 'max': '080d1407', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1404', 'min': '080d1404', 'max': '080d1407', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1408 render_zone_card_list_entries_oam_duel_ctx_list_control_2f53_off_080d1408

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11204, asm/17_duelfield_pack_frame.s:11178 @080d13d6
- before data: {'address': '080d1408', 'min': '080d1408', 'max': '080d140b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1408', 'min': '080d1408', 'max': '080d140b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d140c render_zone_card_list_entries_oam_duel_ctx_list_control_2f54_off_080d140c

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11206, asm/17_duelfield_pack_frame.s:11182 @080d13de
- before data: {'address': '080d140c', 'min': '080d140c', 'max': '080d140f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d140c', 'min': '080d140c', 'max': '080d140f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d1428 render_zone_card_list_entries_oam_duel_ctx_list_entry_count_lo_off_080d1428

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11221, asm/17_duelfield_pack_frame.s:11208 @080d1410
- before data: {'address': '080d1428', 'min': '080d1428', 'max': '080d142b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1428', 'min': '080d1428', 'max': '080d142b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f57: high3 bits are the low3 bits of the entry count, combined with byte+0x2f58 low5 bits shifted3.
```

## 080d142c render_zone_card_list_entries_oam_duel_ctx_list_entry_count_hi_off_080d142c

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11223, asm/17_duelfield_pack_frame.s:11212 @080d1418
- before data: {'address': '080d142c', 'min': '080d142c', 'max': '080d142f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d142c', 'min': '080d142c', 'max': '080d142f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1528 render_zone_card_list_entries_oam_duel_ctx_list_control_2f54_off_080d1528

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11346, asm/17_duelfield_pack_frame.s:11228 @080d1434, asm/17_duelfield_pack_frame.s:11331 @080d150c
- before data: {'address': '080d1528', 'min': '080d1528', 'max': '080d152b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1528', 'min': '080d1528', 'max': '080d152b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d152c render_zone_card_list_entries_oam_duel_ctx_list_visible_selection_packed_off_080d152c

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11348, asm/17_duelfield_pack_frame.s:11239 @080d144c
- before data: {'address': '080d152c', 'min': '080d152c', 'max': '080d152f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d152c', 'min': '080d152c', 'max': '080d152f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 are the visible selection used by the list cursor and image-refresh path.
```

## 080d1530 render_zone_card_list_entries_oam_ptr_zone_card_list_header_palette_banks_a_080d1530

- action: REF_ADD; raw=0x09e493c0; bytes=c093e409; source_kind=EXISTING_WORD
- expression: zone_card_list_header_palette_banks_a; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11350, asm/17_duelfield_pack_frame.s:11246 @080d145a
- before data: {'address': '080d1530', 'min': '080d1530', 'max': '080d1533', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1530', 'min': '080d1530', 'max': '080d1533', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Eight u16 OBJ palette-bank selectors for header rowA:2,0,2,0,2,0,0,1; copied16 bytes then shifted12 into attr2.
```

## 080d1534 render_zone_card_list_entries_oam_ptr_zone_card_list_header_palette_banks_b_080d1534

- action: REF_ADD; raw=0x09e493d0; bytes=d093e409; source_kind=EXISTING_WORD
- expression: zone_card_list_header_palette_banks_b; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11352, asm/17_duelfield_pack_frame.s:11251 @080d1466
- before data: {'address': '080d1534', 'min': '080d1534', 'max': '080d1537', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1534', 'min': '080d1534', 'max': '080d1537', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Seven u16 OBJ palette-bank selectors for header rowB:0,0,2,0,1,1,2; copied14 bytes then shifted12 into attr2.
```

## 080d1538 render_zone_card_list_entries_oam_ptr_gduelctx_080d1538

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11354, asm/17_duelfield_pack_frame.s:11319 @080d14f4
- before data: {'address': '080d1538', 'min': '080d1538', 'max': '080d153b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1538', 'min': '080d1538', 'max': '080d153b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d153c render_zone_card_list_entries_oam_duel_ctx_zone_state_off_080d153c

- action: EQ; raw=0x00002f51; bytes=512f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_ZONE_STATE_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11356, asm/17_duelfield_pack_frame.s:11320 @080d14f6
- before data: {'address': '080d153c', 'min': '080d153c', 'max': '080d153f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d153c', 'min': '080d153c', 'max': '080d153f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx state byte+0x2f51: current list rendering uses refresh bit2, entry-render gate bit1, and wrapper suppression bit4.
```

## 080d1540 render_zone_card_list_entries_oam_duel_ctx_list_control_2f53_off_080d1540

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11358, asm/17_duelfield_pack_frame.s:11327 @080d1504
- before data: {'address': '080d1540', 'min': '080d1540', 'max': '080d1543', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1540', 'min': '080d1540', 'max': '080d1543', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d1610 render_zone_card_list_entries_oam_ptr_gduelctx_080d1610

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11461, asm/17_duelfield_pack_frame.s:11368 @080d1552, asm/17_duelfield_pack_frame.s:11423 @080d15c8
- before data: {'address': '080d1610', 'min': '080d1610', 'max': '080d1613', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1610', 'min': '080d1610', 'max': '080d1613', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d1614 render_zone_card_list_entries_oam_duel_ctx_list_aux_icon_selections_off_080d1614

- action: EQ; raw=0x00002e42; bytes=422e0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11463, asm/17_duelfield_pack_frame.s:11383 @080d1574
- before data: {'address': '080d1614', 'min': '080d1614', 'max': '080d1617', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1614', 'min': '080d1614', 'max': '080d1617', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16 array+0x2e42 caches the selected effect-badge index for each of five ring entries; valid enabled indices1..5 rotate every64 animation ticks.
```

## 080d1618 render_zone_card_list_entries_oam_duel_ctx_zone_state_off_080d1618

- action: EQ; raw=0x00002f51; bytes=512f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_ZONE_STATE_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11465, asm/17_duelfield_pack_frame.s:11415 @080d15ba, asm/17_duelfield_pack_frame.s:11424 @080d15ca
- before data: {'address': '080d1618', 'min': '080d1618', 'max': '080d161b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1618', 'min': '080d1618', 'max': '080d161b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx state byte+0x2f51: current list rendering uses refresh bit2, entry-render gate bit1, and wrapper suppression bit4.
```

## 080d1658 render_zone_card_list_entries_oam_ptr_gduelctx_080d1658

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11499, asm/17_duelfield_pack_frame.s:11474 @080d1628
- before data: {'address': '080d1658', 'min': '080d1658', 'max': '080d165b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1658', 'min': '080d1658', 'max': '080d165b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d165c render_zone_card_list_entries_oam_duel_ctx_list_control_2f53_off_080d165c

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11501, asm/17_duelfield_pack_frame.s:11475 @080d162a
- before data: {'address': '080d165c', 'min': '080d165c', 'max': '080d165f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d165c', 'min': '080d165c', 'max': '080d165f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d1660 render_zone_card_list_entries_oam_duel_ctx_list_control_2f54_off_080d1660

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11503, asm/17_duelfield_pack_frame.s:11479 @080d1632
- before data: {'address': '080d1660', 'min': '080d1660', 'max': '080d1663', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1660', 'min': '080d1660', 'max': '080d1663', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d1734 render_zone_card_list_entries_oam_ptr_zone_card_list_zone_badge_case_table_080d1734

- action: REF_PRESERVE; raw=0x080d1738; bytes=38170d08; source_kind=EXISTING_WORD
- expression: zone_card_list_zone_badge_case_table; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11605, asm/17_duelfield_pack_frame.s:11599 @080d172a
- before data: {'address': '080d1734', 'min': '080d1734', 'max': '080d1737', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1734', 'min': '080d1734', 'max': '080d1737', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Even-address inline Thumb dispatch table, consumed through mov pc,r0 while retaining Thumb state; first cell shares this primary label.
```

## 080d1738 zone_card_list_zone_badge_case_table

- action: REF_PRESERVE; raw=0x080d174c; bytes=4c170d08; source_kind=EXISTING_WORD
- expression: zone_card_list_zone_badge_case_b; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11607
- before data: {'address': '080d1738', 'min': '080d1738', 'max': '080d173b', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1738', 'min': '080d1738', 'max': '080d173b', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d173c render_zone_card_list_entries_oam_ptr_zone_card_list_zone_badge_case_c_080d173c

- action: REF_PRESERVE; raw=0x080d1752; bytes=52170d08; source_kind=EXISTING_WORD
- expression: zone_card_list_zone_badge_case_c; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11608
- before data: {'address': '080d173c', 'min': '080d173c', 'max': '080d173f', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d173c', 'min': '080d173c', 'max': '080d173f', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d1740 render_zone_card_list_entries_oam_ptr_zone_card_list_zone_badge_case_d_080d1740

- action: REF_PRESERVE; raw=0x080d1756; bytes=56170d08; source_kind=EXISTING_WORD
- expression: zone_card_list_zone_badge_case_d; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11609
- before data: {'address': '080d1740', 'min': '080d1740', 'max': '080d1743', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1740', 'min': '080d1740', 'max': '080d1743', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d1744 render_zone_card_list_entries_oam_ptr_zone_card_list_zone_badge_case_e_080d1744

- action: REF_PRESERVE; raw=0x080d175c; bytes=5c170d08; source_kind=EXISTING_WORD
- expression: zone_card_list_zone_badge_case_e; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11610
- before data: {'address': '080d1744', 'min': '080d1744', 'max': '080d1747', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1744', 'min': '080d1744', 'max': '080d1747', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d1748 render_zone_card_list_entries_oam_ptr_zone_card_list_zone_badge_case_f_080d1748

- action: REF_PRESERVE; raw=0x080d1762; bytes=62170d08; source_kind=EXISTING_WORD
- expression: zone_card_list_zone_badge_case_f; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11611
- before data: {'address': '080d1748', 'min': '080d1748', 'max': '080d174b', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1748', 'min': '080d1748', 'max': '080d174b', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d198c render_zone_card_list_entries_oam_zone_card_list_record_marker_attr_high_bits_080d198c

- action: EQ; raw=0xffffa400; bytes=00a4ffff; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11903, asm/17_duelfield_pack_frame.s:11634 @080d1790
- before data: {'address': '080d198c', 'min': '080d198c', 'max': '080d198f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d198c', 'min': '080d198c', 'max': '080d198f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Raw32-bit0xffffa400 is retained; truncation to OAM attr2 contributes0xa400: OBJ palette10 and priority1 for the rounded record marker.
```

## 080d1990 render_zone_card_list_entries_oam_ptr_gduelctx_080d1990

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11905, asm/17_duelfield_pack_frame.s:11649 @080d17b0, asm/17_duelfield_pack_frame.s:11673 @080d17dc, asm/17_duelfield_pack_frame.s:11698 @080d180a, asm/17_duelfield_pack_frame.s:11723 @080d1838, asm/17_duelfield_pack_frame.s:11748 @080d1866, asm/17_duelfield_pack_frame.s:11806 @080d18d4, asm/17_duelfield_pack_frame.s:11887 @080d1970
- before data: {'address': '080d1990', 'min': '080d1990', 'max': '080d1993', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1990', 'min': '080d1990', 'max': '080d1993', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d1994 render_zone_card_list_entries_oam_duel_ctx_list_aux_icon_selections_off_080d1994

- action: EQ; raw=0x00002e42; bytes=422e0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11907, asm/17_duelfield_pack_frame.s:11652 @080d17b6, asm/17_duelfield_pack_frame.s:11676 @080d17e2, asm/17_duelfield_pack_frame.s:11701 @080d1810, asm/17_duelfield_pack_frame.s:11726 @080d183e, asm/17_duelfield_pack_frame.s:11751 @080d186c, asm/17_duelfield_pack_frame.s:11822 @080d18f4, asm/17_duelfield_pack_frame.s:11850 @080d1926, asm/17_duelfield_pack_frame.s:11865 @080d1944
- before data: {'address': '080d1994', 'min': '080d1994', 'max': '080d1997', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1994', 'min': '080d1994', 'max': '080d1997', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16 array+0x2e42 caches the selected effect-badge index for each of five ring entries; valid enabled indices1..5 rotate every64 animation ticks.
```

## 080d1998 render_zone_card_list_entries_oam_zone_card_list_zone_badge_tile_base_080d1998

- action: EQ; raw=0x000002b2; bytes=b2020000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11909, asm/17_duelfield_pack_frame.s:11786 @080d18ae
- before data: {'address': '080d1998', 'min': '080d1998', 'max': '080d199b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1998', 'min': '080d1998', 'max': '080d199b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Zone badge tile base0x2b2; zone typesB..F map to badge indices1..5 and final tile=base+2*index, OBJ palette2.
```

## 080d199c render_zone_card_list_entries_oam_ptr_gprng_080d199c

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003; source_kind=EXISTING_WORD
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11911, asm/17_duelfield_pack_frame.s:11813 @080d18e2
- before data: {'address': '080d199c', 'min': '080d199c', 'max': '080d199f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d199c', 'min': '080d199c', 'max': '080d199f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing gPrng base; current renderers read animation halfword at+0x20c for palette/arrow-motion frames and effect-badge cycling.
```

## 080d19a0 render_zone_card_list_entries_oam_zone_card_list_effect_badge_tile_base_080d19a0

- action: EQ; raw=0x000002f2; bytes=f2020000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11913, asm/17_duelfield_pack_frame.s:11870 @080d194e
- before data: {'address': '080d19a0', 'min': '080d19a0', 'max': '080d19a3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d19a0', 'min': '080d19a0', 'max': '080d19a3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Effect badge tile base0x2f2; enabled badge indices1..5 select final tile=base+2*index, OBJ palette2.
```

## 080d19a4 render_zone_card_list_entries_oam_duel_ctx_list_style_selector_packed_off_080d19a4

- action: EQ; raw=0x00002f52; bytes=522f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11915, asm/17_duelfield_pack_frame.s:11888 @080d1972
- before data: {'address': '080d19a4', 'min': '080d19a4', 'max': '080d19a7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d19a4', 'min': '080d19a4', 'max': '080d19a7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f52 bits12:5 select the second header-row cursor and per-record marker style.
```

## 080d19a8 render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_table_080d19a8

- action: REF_PRESERVE; raw=0x080d19ac; bytes=ac190d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_table; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11917, asm/17_duelfield_pack_frame.s:11898 @080d1984
- before data: {'address': '080d19a8', 'min': '080d19a8', 'max': '080d19ab', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19a8', 'min': '080d19a8', 'max': '080d19ab', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Even-address inline Thumb dispatch table, consumed through mov pc,r0 while retaining Thumb state; first cell shares this primary label.
```

## 080d19ac zone_card_list_record_marker_case_table

- action: REF_PRESERVE; raw=0x080d19cc; bytes=cc190d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_0_1; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11919
- before data: {'address': '080d19ac', 'min': '080d19ac', 'max': '080d19af', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19ac', 'min': '080d19ac', 'max': '080d19af', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d19b0 render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_0_1_080d19b0

- action: REF_PRESERVE; raw=0x080d19cc; bytes=cc190d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_0_1; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11920
- before data: {'address': '080d19b0', 'min': '080d19b0', 'max': '080d19b3', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19b0', 'min': '080d19b0', 'max': '080d19b3', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d19b4 render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_2_080d19b4

- action: REF_PRESERVE; raw=0x080d19f8; bytes=f8190d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_2; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11921
- before data: {'address': '080d19b4', 'min': '080d19b4', 'max': '080d19b7', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19b4', 'min': '080d19b4', 'max': '080d19b7', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d19b8 render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_3_080d19b8

- action: REF_PRESERVE; raw=0x080d1a18; bytes=181a0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_3; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11922
- before data: {'address': '080d19b8', 'min': '080d19b8', 'max': '080d19bb', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19b8', 'min': '080d19b8', 'max': '080d19bb', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d19bc render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_4_080d19bc

- action: REF_PRESERVE; raw=0x080d1a38; bytes=381a0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_4; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11923
- before data: {'address': '080d19bc', 'min': '080d19bc', 'max': '080d19bf', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19bc', 'min': '080d19bc', 'max': '080d19bf', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d19c0 render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_5_080d19c0

- action: REF_PRESERVE; raw=0x080d1a58; bytes=581a0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_5; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11924
- before data: {'address': '080d19c0', 'min': '080d19c0', 'max': '080d19c3', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19c0', 'min': '080d19c0', 'max': '080d19c3', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d19c4 render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_6_080d19c4

- action: REF_PRESERVE; raw=0x080d1a7c; bytes=7c1a0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_6; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11925
- before data: {'address': '080d19c4', 'min': '080d19c4', 'max': '080d19c7', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19c4', 'min': '080d19c4', 'max': '080d19c7', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d19c8 render_zone_card_list_entries_oam_ptr_zone_card_list_record_marker_case_7_080d19c8

- action: REF_PRESERVE; raw=0x080d1aba; bytes=ba1a0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_record_marker_case_7; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:11926
- before data: {'address': '080d19c8', 'min': '080d19c8', 'max': '080d19cb', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d19c8', 'min': '080d19c8', 'max': '080d19cb', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb case entry in render_zone_card_list_entries_oam; table holds this even address because mov pc,r0 retains Thumb state.
```

## 080d1a14 render_zone_card_list_entries_oam_zone_card_list_style2_icon_attr2_080d1a14

- action: EQ; raw=0x000025a4; bytes=a4250000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: ZONE_CARD_LIST_STYLE2_ICON_ATTR2; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11928, R4 @080d1a0e
- before data: None; containing: None
- after EOL (ASCII):

```text
Fixed record-marker style2 attr2=0x25a4: sword tile0x1a4, priority1, OBJ palette2.
```

## 080d1a34 render_zone_card_list_entries_oam_zone_card_list_style3_icon_attr2_080d1a34

- action: EQ; raw=0x000005a6; bytes=a6050000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: ZONE_CARD_LIST_STYLE3_ICON_ATTR2; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11928, R4 @080d1a2e
- before data: None; containing: None
- after EOL (ASCII):

```text
Fixed record-marker style3 attr2=0x05a6: shield tile0x1a6, priority1, OBJ palette0.
```

## 080d1a54 render_zone_card_list_entries_oam_zone_card_list_style4_icon_attr2_080d1a54

- action: EQ; raw=0x000025a8; bytes=a8250000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: ZONE_CARD_LIST_STYLE4_ICON_ATTR2; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11928, R4 @080d1a4e
- before data: None; containing: None
- after EOL (ASCII):

```text
Fixed record-marker style4 attr2=0x25a8: starburst tile0x1a8, priority1, OBJ palette2.
```

## 080d1a78 render_zone_card_list_entries_oam_zone_card_list_style5_icon_attr2_080d1a78

- action: EQ; raw=0x000005aa; bytes=aa050000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: ZONE_CARD_LIST_STYLE5_ICON_ATTR2; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11928, R4 @080d1a6e
- before data: None; containing: None
- after EOL (ASCII):

```text
Fixed record-marker style5 attr2=0x05aa: four-squares tile0x1aa, priority1, OBJ palette0.
```

## 080d1b28 render_zone_card_list_entries_oam_zone_card_list_fixed_marker_xy_080d1b28

- action: EQ; raw=0x0080007c; bytes=7c008000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_FIXED_MARKER_XY; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d136c render_zone_card_list_entries_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11956, asm/17_duelfield_pack_frame.s:11940 @080d1b0a
- before data: {'address': '080d1b28', 'min': '080d1b28', 'max': '080d1b2b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1b28', 'min': '080d1b28', 'max': '080d1b2b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Packed OAM coordinate x=124,y=128 for the fixed selection/readiness marker; writer receives0x0080007c unchanged.
```

## 080d1b74 render_zone_card_list_oam_ptr_gduelctx_080d1b74

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1b2c render_zone_card_list_oam
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:11995, asm/17_duelfield_pack_frame.s:11961 @080d1b2e
- before data: {'address': '080d1b74', 'min': '080d1b74', 'max': '080d1b77', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1b74', 'min': '080d1b74', 'max': '080d1b77', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-context base; current consumers read packed zone-card-list state, record arrays, ring selections, and refresh flags.
```

## 080d1b78 render_zone_card_list_oam_duel_ctx_zone_state_off_080d1b78

- action: EQ; raw=0x00002f51; bytes=512f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_ZONE_STATE_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1b2c render_zone_card_list_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11997, asm/17_duelfield_pack_frame.s:11962 @080d1b30
- before data: {'address': '080d1b78', 'min': '080d1b78', 'max': '080d1b7b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1b78', 'min': '080d1b78', 'max': '080d1b7b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx state byte+0x2f51: current list rendering uses refresh bit2, entry-render gate bit1, and wrapper suppression bit4.
```

## 080d1b7c render_zone_card_list_oam_duel_ctx_list_control_2f53_off_080d1b7c

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1b2c render_zone_card_list_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:11999, asm/17_duelfield_pack_frame.s:11971 @080d1b46
- before data: {'address': '080d1b7c', 'min': '080d1b7c', 'max': '080d1b7f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1b7c', 'min': '080d1b7c', 'max': '080d1b7f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f53: high3 bits combine with low5 bits at+0x2f54 to select the controlled list.
```

## 080d1b80 render_zone_card_list_oam_duel_ctx_list_control_2f54_off_080d1b80

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1b2c render_zone_card_list_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12001, asm/17_duelfield_pack_frame.s:11975 @080d1b4e
- before data: {'address': '080d1b80', 'min': '080d1b80', 'max': '080d1b83', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1b80', 'min': '080d1b80', 'max': '080d1b83', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f54: low5 byte bits complete controlled-list selector; u16 bits12:5 select the list style and u32 bits20:13 hold window start.
```

## 080d1b84 render_zone_card_list_oam_duel_ctx_list_entry_count_hi_off_080d1b84

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1b2c render_zone_card_list_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12003, asm/17_duelfield_pack_frame.s:11985 @080d1b62
- before data: {'address': '080d1b84', 'min': '080d1b84', 'max': '080d1b87', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1b84', 'min': '080d1b84', 'max': '080d1b87', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```

## 080d1bac render_zone_card_list_oam_duel_ctx_list_entry_count_lo_off_080d1bac

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1b2c render_zone_card_list_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12025, asm/17_duelfield_pack_frame.s:12005 @080d1b88
- before data: {'address': '080d1bac', 'min': '080d1bac', 'max': '080d1baf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1bac', 'min': '080d1bac', 'max': '080d1baf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte offset0x2f57: high3 bits are the low3 bits of the entry count, combined with byte+0x2f58 low5 bits shifted3.
```

## 080d1bb0 render_zone_card_list_oam_duel_ctx_list_entry_count_hi_off_080d1bb0

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1b2c render_zone_card_list_oam
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12027, asm/17_duelfield_pack_frame.s:12009 @080d1b90
- before data: {'address': '080d1bb0', 'min': '080d1bb0', 'max': '080d1bb3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1bb0', 'min': '080d1bb0', 'max': '080d1bb3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx offset0x2f58: byte low5 bits supply entry-count high5 bits; u16 bits12:5 supply the controlled-list count.
```
