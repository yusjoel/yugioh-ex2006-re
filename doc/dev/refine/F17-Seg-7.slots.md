# Refine Slots: F17-Seg-7

权威原语: f17-seg7-semantic-primitives-v1.json. 235槽=127EQ/82REF_ADD/26REF_PRESERVE, 221 literal消费者. Root fresh264Fn full-before1绑定; 115新pool beforeundefined, after/dword. All after EOL ASCII<=500.

## 080d1bf8 rebuild_zone_card_list_for_filter_ptr_gduelctx_080d1bf8

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12243, literal @080d1bc4
- before data: {'address': '080d1bf8', 'min': '080d1bf8', 'max': '080d1bfb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1bf8', 'min': '080d1bf8', 'max': '080d1bfb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d1bfc rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_hi_off_080d1bfc

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12245, literal @080d1bc6
- before data: {'address': '080d1bfc', 'min': '080d1bfc', 'max': '080d1bff', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1bfc', 'min': '080d1bfc', 'max': '080d1bff', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d1c00 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d1c00

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12247, literal @080d1bca
- before data: {'address': '080d1c00', 'min': '080d1c00', 'max': '080d1c03', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1c00', 'min': '080d1c00', 'max': '080d1c03', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d1c04 rebuild_zone_card_list_for_filter_duel_ctx_list_control_2f53_off_080d1c04

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12249, literal @080d1bd2
- before data: {'address': '080d1c04', 'min': '080d1c04', 'max': '080d1c07', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1c04', 'min': '080d1c04', 'max': '080d1c07', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d1c08 rebuild_zone_card_list_for_filter_duel_ctx_list_control_2f54_off_080d1c08

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12251, literal @080d1bda
- before data: {'address': '080d1c08', 'min': '080d1c08', 'max': '080d1c0b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d1c08', 'min': '080d1c08', 'max': '080d1c0b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d1c0c rebuild_zone_card_list_for_filter_ptr_zone_card_list_filter_case_table_080d1c0c

- action: REF_PRESERVE; raw=0x080d1c10; bytes=101c0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_table; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12253, literal @080d1bf0
- before data: {'address': '080d1c0c', 'min': '080d1c0c', 'max': '080d1c0f', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c0c', 'min': '080d1c0c', 'max': '080d1c0f', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Even-address inline Thumb case table consumed by mov pc,r0; the first word and tablebase share one USER primary.
```

## 080d1c10 zone_card_list_filter_case_table

- action: REF_PRESERVE; raw=0x080d1c2c; bytes=2c1c0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_all; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12255
- before data: {'address': '080d1c10', 'min': '080d1c10', 'max': '080d1c13', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c10', 'min': '080d1c10', 'max': '080d1c13', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d1c14 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filter_case_normal_or_token_080d1c14

- action: REF_PRESERVE; raw=0x080d1dc4; bytes=c41d0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_normal_or_token; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12256
- before data: {'address': '080d1c14', 'min': '080d1c14', 'max': '080d1c17', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c14', 'min': '080d1c14', 'max': '080d1c17', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d1c18 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filter_case_effect_080d1c18

- action: REF_PRESERVE; raw=0x080d1e78; bytes=781e0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_effect; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12257
- before data: {'address': '080d1c18', 'min': '080d1c18', 'max': '080d1c1b', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c18', 'min': '080d1c18', 'max': '080d1c1b', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d1c1c rebuild_zone_card_list_for_filter_ptr_zone_card_list_filter_case_ritual_080d1c1c

- action: REF_PRESERVE; raw=0x080d1f28; bytes=281f0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_ritual; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12258
- before data: {'address': '080d1c1c', 'min': '080d1c1c', 'max': '080d1c1f', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c1c', 'min': '080d1c1c', 'max': '080d1c1f', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d1c20 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filter_case_fusion_080d1c20

- action: REF_PRESERVE; raw=0x080d1fd8; bytes=d81f0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_fusion; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12259
- before data: {'address': '080d1c20', 'min': '080d1c20', 'max': '080d1c23', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c20', 'min': '080d1c20', 'max': '080d1c23', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d1c24 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filter_case_spell_080d1c24

- action: REF_PRESERVE; raw=0x080d2088; bytes=88200d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_spell; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12260
- before data: {'address': '080d1c24', 'min': '080d1c24', 'max': '080d1c27', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c24', 'min': '080d1c24', 'max': '080d1c27', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d1c28 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filter_case_trap_080d1c28

- action: REF_PRESERVE; raw=0x080d2138; bytes=38210d08; source_kind=EXISTING_WORD
- expression: zone_card_list_filter_case_trap; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12261
- before data: {'address': '080d1c28', 'min': '080d1c28', 'max': '080d1c2b', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d1c28', 'min': '080d1c28', 'max': '080d1c2b', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d1d50 rebuild_zone_card_list_for_filter_ptr_gduelctx_080d1d50

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d50, literal @080d1c2c, literal @080d1d0c
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d1d54 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d1d54

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d54, literal @080d1c2e, literal @080d1c78
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d1d58 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_hi_off_080d1d58

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d58, literal @080d1c36, literal @080d1c80, literal @080d1d40
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d1d5c rebuild_zone_card_list_for_filter_duel_ctx_list_control_2f54_off_080d1d5c

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d5c, literal @080d1c5e, literal @080d1d2c
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d1d60 rebuild_zone_card_list_for_filter_duel_ctx_list_target_code_clear_mask_080d1d60

- action: EQ; raw=0xffe01fff; bytes=ff1fe0ff; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d60, literal @080d1c64
- before data: None; containing: None
- after EOL (ASCII):

```text
32-bit mask0xffe01fff clears packed window-start bits20:13 while preserving other list-state bits.
```

## 080d1d64 rebuild_zone_card_list_for_filter_duel_ctx_list_visible_selection_packed_off_080d1d64

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d64, literal @080d1c6a
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d1d68 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d1d68

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d68, literal @080d1c6e
- before data: None; containing: None
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d1d6c rebuild_zone_card_list_for_filter_duel_ctx_list_aux_icon_selections_off_080d1d6c

- action: EQ; raw=0x00002e42; bytes=422e0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d6c, literal @080d1ca0
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16 effect-badge selection array+0x2e42; rebuilding visible entries clears their cached selections.
```

## 080d1d70 rebuild_zone_card_list_for_filter_duel_ctx_list_control_2f53_off_080d1d70

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d70, literal @080d1d24
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d1d94 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d1d94

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d94, literal @080d1d74
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d1d98 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_hi_off_080d1d98

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d98, literal @080d1d7c
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d1d9c rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_footer_dest_080d1d9c

- action: REF_ADD; raw=0x0600f3ca; bytes=caf30006; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_footer_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1d9c, literal @080d1d8e
- before data: None; containing: None
- after EOL (ASCII):

```text
BG tilemap footer destination atrow15,col5 ofmap0600f000; copy the last25x1 row ofthe selected frame map.
```

## 080d1da0 rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_large_footer_080d1da0

- action: REF_ADD; raw=0x0988b6be; bytes=beb68809; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_large_footer; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1da0, literal @080d1d90
- before data: None; containing: None
- after EOL (ASCII):

```text
Final25x1 row ofzone_card_list_frame_map_large at+0x28a; reviewed repeated-arrow footer with endcaps.
```

## 080d1db8 rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_footer_dest_080d1db8

- action: REF_ADD; raw=0x0600f3ca; bytes=caf30006; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_footer_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1db8, literal @080d1da4
- before data: None; containing: None
- after EOL (ASCII):

```text
BG tilemap footer destination atrow15,col5 ofmap0600f000; copy the last25x1 row ofthe selected frame map.
```

## 080d1dbc rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_small_footer_080d1dbc

- action: REF_ADD; raw=0x0988b402; bytes=02b48809; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_small_footer; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1dbc, literal @080d1da6
- before data: None; containing: None
- after EOL (ASCII):

```text
Final25x1 row ofzone_card_list_frame_map_small at+0x28a; reviewed diamond-strip footer.
```

## 080d1dc0 rebuild_zone_card_list_for_filter_zone_card_list_footer_map_size_080d1dc0

- action: EQ; raw=0x00000119; bytes=19010000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: ZONE_CARD_LIST_FOOTER_MAP_SIZE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1dc0, literal @080d1da8
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed BG map copy size25x1: low8 width25, high8 height1.
```

## 080d1e60 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d1e60

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1e60, literal @080d1dc6
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d1e64 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_hi_off_080d1e64

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1e64, literal @080d1dce
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d1e68 rebuild_zone_card_list_for_filter_ptr_card_stats_table_080d1e68

- action: REF_ADD; raw=0x098169b8; bytes=b8698109; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_stats_table; REUSE_STRUCTURED_DATA_LABEL data/card-stats.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1e68, literal @080d1de6
- before data: None; containing: None
- after EOL (ASCII):

```text
Structured card_stats_table at its slot_id base; current subtype lookup readsu16[base+22*cardID+16].
```

## 080d1e6c rebuild_zone_card_list_for_filter_ptr_card_subtype_category_table_080d1e6c

- action: REF_ADD; raw=0x09e4f1c4; bytes=c4f1e409; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_subtype_category_table; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1e6c, literal @080d1e1a
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u32 card-subtype category lookup used by filters, icons, frame/deck-count and sort consumers; current filter categories0,1,2,3,7,8.
```

## 080d1e70 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d1e70

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1e70, literal @080d1e32
- before data: None; containing: None
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d1e74 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filtered_records_080d1e74

- action: REF_ADD; raw=0x02022b60; bytes=602b0202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_filtered_records; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1e74, literal @080d1e40
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16 filtered-record array at+0x2a00, filled by category filtering and read for visible entries.
```

## 080d1f14 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d1f14

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1f14, literal @080d1e7a
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d1f18 rebuild_zone_card_list_for_filter_ptr_card_stats_table_080d1f18

- action: REF_ADD; raw=0x098169b8; bytes=b8698109; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_stats_table; REUSE_STRUCTURED_DATA_LABEL data/card-stats.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1f18, literal @080d1e9a
- before data: None; containing: None
- after EOL (ASCII):

```text
Structured card_stats_table at its slot_id base; current subtype lookup readsu16[base+22*cardID+16].
```

## 080d1f1c rebuild_zone_card_list_for_filter_ptr_card_subtype_category_table_080d1f1c

- action: REF_ADD; raw=0x09e4f1c4; bytes=c4f1e409; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_subtype_category_table; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1f1c, literal @080d1ece
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u32 card-subtype category lookup used by filters, icons, frame/deck-count and sort consumers; current filter categories0,1,2,3,7,8.
```

## 080d1f20 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d1f20

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1f20, literal @080d1ee6
- before data: None; containing: None
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d1f24 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filtered_records_080d1f24

- action: REF_ADD; raw=0x02022b60; bytes=602b0202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_filtered_records; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1f24, literal @080d1ef4
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16 filtered-record array at+0x2a00, filled by category filtering and read for visible entries.
```

## 080d1fc4 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d1fc4

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1fc4, literal @080d1f2a
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d1fc8 rebuild_zone_card_list_for_filter_ptr_card_stats_table_080d1fc8

- action: REF_ADD; raw=0x098169b8; bytes=b8698109; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_stats_table; REUSE_STRUCTURED_DATA_LABEL data/card-stats.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1fc8, literal @080d1f4a
- before data: None; containing: None
- after EOL (ASCII):

```text
Structured card_stats_table at its slot_id base; current subtype lookup readsu16[base+22*cardID+16].
```

## 080d1fcc rebuild_zone_card_list_for_filter_ptr_card_subtype_category_table_080d1fcc

- action: REF_ADD; raw=0x09e4f1c4; bytes=c4f1e409; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_subtype_category_table; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1fcc, literal @080d1f7e
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u32 card-subtype category lookup used by filters, icons, frame/deck-count and sort consumers; current filter categories0,1,2,3,7,8.
```

## 080d1fd0 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d1fd0

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1fd0, literal @080d1f96
- before data: None; containing: None
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d1fd4 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filtered_records_080d1fd4

- action: REF_ADD; raw=0x02022b60; bytes=602b0202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_filtered_records; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d1fd4, literal @080d1fa4
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16 filtered-record array at+0x2a00, filled by category filtering and read for visible entries.
```

## 080d2074 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d2074

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2074, literal @080d1fda
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d2078 rebuild_zone_card_list_for_filter_ptr_card_stats_table_080d2078

- action: REF_ADD; raw=0x098169b8; bytes=b8698109; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_stats_table; REUSE_STRUCTURED_DATA_LABEL data/card-stats.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2078, literal @080d1ffa
- before data: None; containing: None
- after EOL (ASCII):

```text
Structured card_stats_table at its slot_id base; current subtype lookup readsu16[base+22*cardID+16].
```

## 080d207c rebuild_zone_card_list_for_filter_ptr_card_subtype_category_table_080d207c

- action: REF_ADD; raw=0x09e4f1c4; bytes=c4f1e409; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_subtype_category_table; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d207c, literal @080d202e
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u32 card-subtype category lookup used by filters, icons, frame/deck-count and sort consumers; current filter categories0,1,2,3,7,8.
```

## 080d2080 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d2080

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2080, literal @080d2046
- before data: None; containing: None
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d2084 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filtered_records_080d2084

- action: REF_ADD; raw=0x02022b60; bytes=602b0202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_filtered_records; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2084, literal @080d2054
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16 filtered-record array at+0x2a00, filled by category filtering and read for visible entries.
```

## 080d2124 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d2124

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2124, literal @080d208a
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d2128 rebuild_zone_card_list_for_filter_ptr_card_stats_table_080d2128

- action: REF_ADD; raw=0x098169b8; bytes=b8698109; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_stats_table; REUSE_STRUCTURED_DATA_LABEL data/card-stats.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2128, literal @080d20aa
- before data: None; containing: None
- after EOL (ASCII):

```text
Structured card_stats_table at its slot_id base; current subtype lookup readsu16[base+22*cardID+16].
```

## 080d212c rebuild_zone_card_list_for_filter_ptr_card_subtype_category_table_080d212c

- action: REF_ADD; raw=0x09e4f1c4; bytes=c4f1e409; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_subtype_category_table; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d212c, literal @080d20de
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u32 card-subtype category lookup used by filters, icons, frame/deck-count and sort consumers; current filter categories0,1,2,3,7,8.
```

## 080d2130 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d2130

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2130, literal @080d20f6
- before data: None; containing: None
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d2134 rebuild_zone_card_list_for_filter_ptr_zone_card_list_filtered_records_080d2134

- action: REF_ADD; raw=0x02022b60; bytes=602b0202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_filtered_records; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2134, literal @080d2104
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16 filtered-record array at+0x2a00, filled by category filtering and read for visible entries.
```

## 080d21fc rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d21fc

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d21fc, literal @080d213a
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d2200 rebuild_zone_card_list_for_filter_ptr_card_stats_table_080d2200

- action: REF_ADD; raw=0x098169b8; bytes=b8698109; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_stats_table; REUSE_STRUCTURED_DATA_LABEL data/card-stats.s
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2200, literal @080d2158
- before data: None; containing: None
- after EOL (ASCII):

```text
Structured card_stats_table at its slot_id base; current subtype lookup readsu16[base+22*cardID+16].
```

## 080d2204 rebuild_zone_card_list_for_filter_ptr_card_subtype_category_table_080d2204

- action: REF_ADD; raw=0x09e4f1c4; bytes=c4f1e409; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_subtype_category_table; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2204, literal @080d218c
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u32 card-subtype category lookup used by filters, icons, frame/deck-count and sort consumers; current filter categories0,1,2,3,7,8.
```

## 080d2208 rebuild_zone_card_list_for_filter_duel_ctx_list_count_field_clear_mask_080d2208

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12290, literal @080d21e0, literal @080d21a4
- before data: {'address': '080d2208', 'min': '080d2208', 'max': '080d220b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2208', 'min': '080d2208', 'max': '080d220b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d220c rebuild_zone_card_list_for_filter_ptr_zone_card_list_filtered_records_080d220c

- action: REF_ADD; raw=0x02022b60; bytes=602b0202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_filtered_records; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d220c, literal @080d21b2
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16 filtered-record array at+0x2a00, filled by category filtering and read for visible entries.
```

## 080d2210 rebuild_zone_card_list_for_filter_ptr_gduelctx_080d2210

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12293, literal @080d21ce
- before data: {'address': '080d2210', 'min': '080d2210', 'max': '080d2213', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2210', 'min': '080d2210', 'max': '080d2213', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2214 rebuild_zone_card_list_for_filter_duel_ctx_list_control_2f54_off_080d2214

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12295, literal @080d21d0
- before data: {'address': '080d2214', 'min': '080d2214', 'max': '080d2217', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2214', 'min': '080d2214', 'max': '080d2217', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2218 rebuild_zone_card_list_for_filter_duel_ctx_list_target_code_clear_mask_080d2218

- action: EQ; raw=0xffe01fff; bytes=ff1fe0ff; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12297, literal @080d21d6
- before data: {'address': '080d2218', 'min': '080d2218', 'max': '080d221b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2218', 'min': '080d2218', 'max': '080d221b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
32-bit mask0xffe01fff clears packed window-start bits20:13 while preserving other list-state bits.
```

## 080d221c rebuild_zone_card_list_for_filter_duel_ctx_list_visible_selection_packed_off_080d221c

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12299, literal @080d21dc
- before data: {'address': '080d221c', 'min': '080d221c', 'max': '080d221f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d221c', 'min': '080d221c', 'max': '080d221f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d22c4 rebuild_zone_card_list_for_filter_ptr_gduelctx_080d22c4

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12383, literal @080d222a, literal @080d2296
- before data: {'address': '080d22c4', 'min': '080d22c4', 'max': '080d22c7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d22c4', 'min': '080d22c4', 'max': '080d22c7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d22c8 rebuild_zone_card_list_for_filter_duel_ctx_list_aux_icon_selections_off_080d22c8

- action: EQ; raw=0x00002e42; bytes=422e0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12385, literal @080d222e
- before data: {'address': '080d22c8', 'min': '080d22c8', 'max': '080d22cb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d22c8', 'min': '080d22c8', 'max': '080d22cb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16 effect-badge selection array+0x2e42; rebuilding visible entries clears their cached selections.
```

## 080d22cc rebuild_zone_card_list_for_filter_duel_ctx_list_control_2f53_off_080d22cc

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12387, literal @080d2298
- before data: {'address': '080d22cc', 'min': '080d22cc', 'max': '080d22cf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d22cc', 'min': '080d22cc', 'max': '080d22cf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d22d0 rebuild_zone_card_list_for_filter_duel_ctx_list_control_2f54_off_080d22d0

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12389, literal @080d22a0
- before data: {'address': '080d22d0', 'min': '080d22d0', 'max': '080d22d3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d22d0', 'min': '080d22d0', 'max': '080d22d3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d22d4 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_hi_off_080d22d4

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12391, literal @080d22b4
- before data: {'address': '080d22d4', 'min': '080d22d4', 'max': '080d22d7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d22d4', 'min': '080d22d4', 'max': '080d22d7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2308 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_lo_off_080d2308

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12418, literal @080d22d8
- before data: {'address': '080d2308', 'min': '080d2308', 'max': '080d230b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2308', 'min': '080d2308', 'max': '080d230b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d230c rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_hi_off_080d230c

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12420, literal @080d22e0
- before data: {'address': '080d230c', 'min': '080d230c', 'max': '080d230f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d230c', 'min': '080d230c', 'max': '080d230f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2310 rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_footer_dest_080d2310

- action: REF_ADD; raw=0x0600f3ca; bytes=caf30006; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_footer_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12422, literal @080d22f2
- before data: {'address': '080d2310', 'min': '080d2310', 'max': '080d2313', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2310', 'min': '080d2310', 'max': '080d2313', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG tilemap footer destination atrow15,col5 ofmap0600f000; copy the last25x1 row ofthe selected frame map.
```

## 080d2314 rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_large_footer_080d2314

- action: REF_ADD; raw=0x0988b6be; bytes=beb68809; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_large_footer; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12424, literal @080d22f4
- before data: {'address': '080d2314', 'min': '080d2314', 'max': '080d2317', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2314', 'min': '080d2314', 'max': '080d2317', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Final25x1 row ofzone_card_list_frame_map_large at+0x28a; reviewed repeated-arrow footer with endcaps.
```

## 080d2318 rebuild_zone_card_list_for_filter_zone_card_list_footer_map_size_080d2318

- action: EQ; raw=0x00000119; bytes=19010000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_FOOTER_MAP_SIZE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12426, literal @080d22f6
- before data: {'address': '080d2318', 'min': '080d2318', 'max': '080d231b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2318', 'min': '080d2318', 'max': '080d231b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Packed BG map copy size25x1: low8 width25, high8 height1.
```

## 080d2358 rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_footer_dest_080d2358

- action: REF_ADD; raw=0x0600f3ca; bytes=caf30006; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_footer_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12459, literal @080d231c
- before data: {'address': '080d2358', 'min': '080d2358', 'max': '080d235b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2358', 'min': '080d2358', 'max': '080d235b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG tilemap footer destination atrow15,col5 ofmap0600f000; copy the last25x1 row ofthe selected frame map.
```

## 080d235c rebuild_zone_card_list_for_filter_ptr_zone_card_list_frame_map_small_footer_080d235c

- action: REF_ADD; raw=0x0988b402; bytes=02b48809; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_small_footer; NEW_ADDRESS_EQU constants/rom_data.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12461, literal @080d231e
- before data: {'address': '080d235c', 'min': '080d235c', 'max': '080d235f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d235c', 'min': '080d235c', 'max': '080d235f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Final25x1 row ofzone_card_list_frame_map_small at+0x28a; reviewed diamond-strip footer.
```

## 080d2360 rebuild_zone_card_list_for_filter_zone_card_list_footer_map_size_080d2360

- action: EQ; raw=0x00000119; bytes=19010000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_FOOTER_MAP_SIZE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12463, literal @080d2320
- before data: {'address': '080d2360', 'min': '080d2360', 'max': '080d2363', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2360', 'min': '080d2360', 'max': '080d2363', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Packed BG map copy size25x1: low8 width25, high8 height1.
```

## 080d2364 rebuild_zone_card_list_for_filter_ptr_gduelctx_080d2364

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12465, literal @080d232e
- before data: {'address': '080d2364', 'min': '080d2364', 'max': '080d2367', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2364', 'min': '080d2364', 'max': '080d2367', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2368 rebuild_zone_card_list_for_filter_duel_ctx_list_entry_count_hi_off_080d2368

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12467, literal @080d2330
- before data: {'address': '080d2368', 'min': '080d2368', 'max': '080d236b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2368', 'min': '080d2368', 'max': '080d236b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2388 rebuild_zone_card_list_for_filter_ptr_gduelfieldstate_080d2388

- action: REF_ADD; raw=0x02023130; bytes=30310202; source_kind=EXISTING_WORD
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12484, literal @080d236c
- before data: {'address': '080d2388', 'min': '080d2388', 'max': '080d238b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2388', 'min': '080d2388', 'max': '080d238b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-field display state, including detail cache+8, effect flags+0x215 and shared animation flags+0x222.
```

## 080d238c rebuild_zone_card_list_for_filter_duel_field_detail_cache_invalid_080d238c

- action: EQ; raw=0x0000ffff; bytes=ffff0000; source_kind=EXISTING_WORD
- expression: DUEL_FIELD_DETAIL_CACHE_INVALID; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d1bb4 rebuild_zone_card_list_for_filter
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12486, literal @080d236e
- before data: {'address': '080d238c', 'min': '080d238c', 'max': '080d238f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d238c', 'min': '080d238c', 'max': '080d238f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
u16 invalid detail-cache value0xffff stored atDuelFieldState+8 when no filtered record remains.
```

## 080d23b4 tick_zone_card_list_filter_input_ptr_gduelctx_080d23b4

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12510, literal @080d239c
- before data: {'address': '080d23b4', 'min': '080d23b4', 'max': '080d23b7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d23b4', 'min': '080d23b4', 'max': '080d23b7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d23b8 tick_zone_card_list_filter_input_ptr_zone_card_list_step_080d23b8

- action: REF_ADD; raw=0x020230ad; bytes=ad300202; source_kind=EXISTING_WORD
- expression: zone_card_list_step; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12512, literal @080d239e
- before data: {'address': '080d23b8', 'min': '080d23b8', 'max': '080d23bb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d23b8', 'min': '080d23b8', 'max': '080d23bb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 list-step atDuelCtx+0x2f4d, used by filter-input and sorted-view state machines.
```

## 080d23f8 tick_zone_card_list_filter_input_ptr_gprng_080d23f8

- action: REF_PRESERVE; raw=0x03000040; bytes=40000003; source_kind=EXISTING_WORD
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12547, literal @080d23c4
- before data: {'address': '080d23f8', 'min': '080d23f8', 'max': '080d23fb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d23f8', 'min': '080d23f8', 'max': '080d23fb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing gPrng/input base; current control paths read held/repeat input fields at+0x146/+0x148 and adjacent flags.
```

## 080d23fc tick_zone_card_list_filter_input_duel_ctx_list_entry_count_hi_off_080d23fc

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12549, literal @080d23d6
- before data: {'address': '080d23fc', 'min': '080d23fc', 'max': '080d23ff', 'length': 4, 'type': '/dword'}; containing: {'address': '080d23fc', 'min': '080d23fc', 'max': '080d23ff', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2400 tick_zone_card_list_filter_input_duel_ctx_list_control_2f54_off_080d2400

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12551, literal @080d23e6
- before data: {'address': '080d2400', 'min': '080d2400', 'max': '080d2403', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2400', 'min': '080d2400', 'max': '080d2403', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2404 tick_zone_card_list_filter_input_duel_ctx_list_count_field_clear_mask_080d2404

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12553, literal @080d23ea
- before data: {'address': '080d2404', 'min': '080d2404', 'max': '080d2407', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2404', 'min': '080d2404', 'max': '080d2407', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d2444 tick_zone_card_list_filter_input_duel_ctx_list_entry_count_hi_off_080d2444

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12589, literal @080d2424
- before data: {'address': '080d2444', 'min': '080d2444', 'max': '080d2447', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2444', 'min': '080d2444', 'max': '080d2447', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2448 tick_zone_card_list_filter_input_duel_ctx_list_control_2f54_off_080d2448

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12591, literal @080d2434
- before data: {'address': '080d2448', 'min': '080d2448', 'max': '080d244b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2448', 'min': '080d2448', 'max': '080d244b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d244c tick_zone_card_list_filter_input_duel_ctx_list_count_field_clear_mask_080d244c

- action: EQ; raw=0xffffe01f; bytes=1fe0ffff; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12593, literal @080d2438
- before data: {'address': '080d244c', 'min': '080d244c', 'max': '080d244f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d244c', 'min': '080d244c', 'max': '080d244f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Mask0xffffe01f clears packed u16 bits12:5 while preserving bits15:13 and4:0.
```

## 080d2498 tick_zone_card_list_filter_input_duel_ctx_list_control_2f53_off_080d2498

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12632, literal @080d2458
- before data: {'address': '080d2498', 'min': '080d2498', 'max': '080d249b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2498', 'min': '080d2498', 'max': '080d249b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d249c tick_zone_card_list_filter_input_duel_ctx_list_control_2f54_off_080d249c

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12634, literal @080d2460
- before data: {'address': '080d249c', 'min': '080d249c', 'max': '080d249f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d249c', 'min': '080d249c', 'max': '080d249f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d24d0 tick_zone_card_list_filter_input_duel_ctx_zone_state_off_080d24d0

- action: EQ; raw=0x00002f51; bytes=512f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_ZONE_STATE_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12662, literal @080d24b4
- before data: {'address': '080d24d0', 'min': '080d24d0', 'max': '080d24d3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d24d0', 'min': '080d24d0', 'max': '080d24d3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx state flags byte+0x2f51; filter-input/rebuild logic sets or clears bit1.
```

## 080d24d4 tick_zone_card_list_filter_input_duel_ctx_list_step_off_080d24d4

- action: EQ; raw=0x00002f4d; bytes=4d2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_STEP_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12664, literal @080d24c0
- before data: {'address': '080d24d4', 'min': '080d24d4', 'max': '080d24d7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d24d4', 'min': '080d24d4', 'max': '080d24d7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared DuelCtx list-step byte+0x2f4d; filter-input and sorted-view state machines use this field.
```

## 080d2570 tick_zone_card_list_filter_input_duel_ctx_list_control_2f53_off_080d2570

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12742, literal @080d24e0
- before data: {'address': '080d2570', 'min': '080d2570', 'max': '080d2573', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2570', 'min': '080d2570', 'max': '080d2573', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d2574 tick_zone_card_list_filter_input_duel_ctx_list_control_2f54_off_080d2574

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12744, literal @080d24ea
- before data: {'address': '080d2574', 'min': '080d2574', 'max': '080d2577', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2574', 'min': '080d2574', 'max': '080d2577', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2578 tick_zone_card_list_filter_input_duel_ctx_zone_state_off_080d2578

- action: EQ; raw=0x00002f51; bytes=512f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_ZONE_STATE_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12746, literal @080d255a
- before data: {'address': '080d2578', 'min': '080d2578', 'max': '080d257b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2578', 'min': '080d2578', 'max': '080d257b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx state flags byte+0x2f51; filter-input/rebuild logic sets or clears bit1.
```

## 080d257c tick_zone_card_list_filter_input_ptr_zone_card_list_step_080d257c

- action: REF_ADD; raw=0x020230ad; bytes=ad300202; source_kind=EXISTING_WORD
- expression: zone_card_list_step; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12748, literal @080d2568
- before data: {'address': '080d257c', 'min': '080d257c', 'max': '080d257f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d257c', 'min': '080d257c', 'max': '080d257f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 list-step atDuelCtx+0x2f4d, used by filter-input and sorted-view state machines.
```

## 080d25a4 tick_zone_card_list_filter_input_duel_ctx_list_entry_count_hi_off_080d25a4

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12769, literal @080d2588
- before data: {'address': '080d25a4', 'min': '080d25a4', 'max': '080d25a7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d25a4', 'min': '080d25a4', 'max': '080d25a7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d25d8 tick_zone_card_list_filter_input_duel_ctx_zone_state_off_080d25d8

- action: EQ; raw=0x00002f51; bytes=512f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_ZONE_STATE_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12798, literal @080d25b0
- before data: {'address': '080d25d8', 'min': '080d25d8', 'max': '080d25db', 'length': 4, 'type': '/dword'}; containing: {'address': '080d25d8', 'min': '080d25d8', 'max': '080d25db', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx state flags byte+0x2f51; filter-input/rebuild logic sets or clears bit1.
```

## 080d25dc tick_zone_card_list_filter_input_ptr_zone_card_list_step_080d25dc

- action: REF_ADD; raw=0x020230ad; bytes=ad300202; source_kind=EXISTING_WORD
- expression: zone_card_list_step; NEW_ADDRESS_EQU constants/ewram.inc
- owner after: 080d2390 tick_zone_card_list_filter_input
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12800, literal @080d25c0
- before data: {'address': '080d25dc', 'min': '080d25dc', 'max': '080d25df', 'length': 4, 'type': '/dword'}; containing: {'address': '080d25dc', 'min': '080d25dc', 'max': '080d25df', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 list-step atDuelCtx+0x2f4d, used by filter-input and sorted-view state machines.
```

## 080d2600 check_field_scroll_phase_ready_ptr_gequipeffectzonebase_080d2600

- action: REF_ADD; raw=0x0201e4f0; bytes=f0e40102; source_kind=EXISTING_WORD
- expression: gEquipEffectZoneBase; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d25e0 check_field_scroll_phase_ready
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12821, literal @080d25e2
- before data: {'address': '080d2600', 'min': '080d2600', 'max': '080d2603', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2600', 'min': '080d2600', 'max': '080d2603', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing equip/effect context base; +4 supplies context/phase and+0x10 contains packed zone-entry words.
```

## 080d2604 check_field_scroll_phase_ready_ptr_gduelctx_080d2604

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d25e0 check_field_scroll_phase_ready
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12823, literal @080d25ee
- before data: {'address': '080d2604', 'min': '080d2604', 'max': '080d2607', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2604', 'min': '080d2604', 'max': '080d2607', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2630 check_field_scroll_phase_ready_ptr_gduelctx_080d2630

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d25e0 check_field_scroll_phase_ready
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12849, literal @080d2614
- before data: {'address': '080d2630', 'min': '080d2630', 'max': '080d2633', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2630', 'min': '080d2630', 'max': '080d2633', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d265c remove_zone_list_aux_record_ptr_gduelctx_080d265c

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2634 remove_zone_list_aux_record
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12875, literal @080d263c
- before data: {'address': '080d265c', 'min': '080d265c', 'max': '080d265f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d265c', 'min': '080d265c', 'max': '080d265f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2660 remove_zone_list_aux_record_duel_ctx_list_aux_records_prebase_off_080d2660

- action: EQ; raw=0x00002dfe; bytes=fe2d0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2634 remove_zone_list_aux_record
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12877, literal @080d264e
- before data: {'address': '080d2660', 'min': '080d2660', 'max': '080d2663', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2660', 'min': '080d2660', 'max': '080d2663', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx+2DFE is one u16 before the auxiliary record array at+2E00; removal shifts following records into previous cells.
```

## 080d26b0 tick_zone_card_list_field_view_ptr_gduelctx_080d26b0

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12925, literal @080d2694
- before data: {'address': '080d26b0', 'min': '080d26b0', 'max': '080d26b3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d26b0', 'min': '080d26b0', 'max': '080d26b3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d26b4 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d26b4

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12927, literal @080d2696
- before data: {'address': '080d26b4', 'min': '080d26b4', 'max': '080d26b7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d26b4', 'min': '080d26b4', 'max': '080d26b7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d26b8 tick_zone_card_list_field_view_ptr_zone_card_list_field_view_case_table_080d26b8

- action: REF_PRESERVE; raw=0x080d26bc; bytes=bc260d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_case_table; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12929, literal @080d26a6
- before data: {'address': '080d26b8', 'min': '080d26b8', 'max': '080d26bb', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26b8', 'min': '080d26b8', 'max': '080d26bb', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Even-address inline Thumb case table consumed by mov pc,r0; the first word and tablebase share one USER primary.
```

## 080d26bc zone_card_list_field_view_case_table

- action: REF_PRESERVE; raw=0x080d26d8; bytes=d8260d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_case_begin; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12931
- before data: {'address': '080d26bc', 'min': '080d26bc', 'max': '080d26bf', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26bc', 'min': '080d26bc', 'max': '080d26bf', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d26c0 tick_zone_card_list_field_view_ptr_zone_card_list_field_view_case_show_field_080d26c0

- action: REF_PRESERVE; raw=0x080d26e4; bytes=e4260d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_case_show_field; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12932
- before data: {'address': '080d26c0', 'min': '080d26c0', 'max': '080d26c3', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26c0', 'min': '080d26c0', 'max': '080d26c3', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d26c4 tick_zone_card_list_field_view_ptr_zone_card_list_field_view_case_poll_field_080d26c4

- action: REF_PRESERVE; raw=0x080d2764; bytes=64270d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_case_poll_field; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12933
- before data: {'address': '080d26c4', 'min': '080d26c4', 'max': '080d26c7', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26c4', 'min': '080d26c4', 'max': '080d26c7', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d26c8 tick_zone_card_list_field_view_ptr_zone_card_list_field_view_case_show_list_window_080d26c8

- action: REF_PRESERVE; raw=0x080d2804; bytes=04280d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_case_show_list_window; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12934
- before data: {'address': '080d26c8', 'min': '080d26c8', 'max': '080d26cb', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26c8', 'min': '080d26c8', 'max': '080d26cb', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d26cc tick_zone_card_list_field_view_ptr_zone_card_list_field_view_case_restore_list_080d26cc

- action: REF_PRESERVE; raw=0x080d2848; bytes=48280d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_case_restore_list; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12935
- before data: {'address': '080d26cc', 'min': '080d26cc', 'max': '080d26cf', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26cc', 'min': '080d26cc', 'max': '080d26cf', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d26d0 tick_zone_card_list_field_view_ptr_zone_card_list_field_view_finish_080d26d0

- action: REF_PRESERVE; raw=0x080d29f4; bytes=f4290d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_finish; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12936
- before data: {'address': '080d26d0', 'min': '080d26d0', 'max': '080d26d3', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26d0', 'min': '080d26d0', 'max': '080d26d3', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d26d4 tick_zone_card_list_field_view_ptr_zone_card_list_field_view_case_description_080d26d4

- action: REF_PRESERVE; raw=0x080d29d4; bytes=d4290d08; source_kind=EXISTING_WORD
- expression: zone_card_list_field_view_case_description; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:12937
- before data: {'address': '080d26d4', 'min': '080d26d4', 'max': '080d26d7', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d26d4', 'min': '080d26d4', 'max': '080d26d7', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d26e0 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d26e0

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d26e0, literal @080d26d8
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d2750 tick_zone_card_list_field_view_ptr_gduelfieldstate_080d2750

- action: REF_ADD; raw=0x02023130; bytes=30310202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2750, literal @080d26e4
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel-field display state, including detail cache+8, effect flags+0x215 and shared animation flags+0x222.
```

## 080d2754 tick_zone_card_list_field_view_duel_field_ui_effect_flags_off_080d2754

- action: EQ; raw=0x00000215; bytes=15020000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_UI_EFFECT_FLAGS_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2754, literal @080d2718
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelFieldState byte+0x215: field-view transition clears or sets bit2 while preserving the other effect flags.
```

## 080d2758 tick_zone_card_list_field_view_ptr_card_display_frame_bg_map_left_080d2758

- action: REF_ADD; raw=0x0600f00a; bytes=0af00006; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: card_display_frame_bg_map_left; REUSE_EXISTING_EQU constants/gba_mem.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2758, literal @080d2726
- before data: None; containing: None
- after EOL (ASCII):

```text
Existing shared card-list BG map left edge atrow0,col5; field-view transition clears a25x16 region.
```

## 080d275c tick_zone_card_list_field_view_ptr_gduelctx_080d275c

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d275c, literal @080d272a
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2760 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d2760

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2760, literal @080d2748
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d27d0 tick_zone_card_list_field_view_ptr_gprng_080d27d0

- action: REF_ADD; raw=0x03000040; bytes=40000003; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gPrng; REUSE_EXISTING_EQU constants/iwram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d27d0, literal @080d2764
- before data: None; containing: None
- after EOL (ASCII):

```text
Existing gPrng/input base; current control paths read held/repeat input fields at+0x146/+0x148 and adjacent flags.
```

## 080d27d4 tick_zone_card_list_field_view_ptr_gduelfieldstate_080d27d4

- action: REF_ADD; raw=0x02023130; bytes=30310202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d27d4, literal @080d2774
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel-field display state, including detail cache+8, effect flags+0x215 and shared animation flags+0x222.
```

## 080d27d8 tick_zone_card_list_field_view_duel_field_prng_anim_flag_off_080d27d8

- action: EQ; raw=0x00000222; bytes=22020000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_PRNG_ANIM_FLAG_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d27d8, literal @080d277a
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared DuelFieldState flags byte+0x222; current paths test bits2/3 or set/clear bit4 for description/info-page display.
```

## 080d27dc tick_zone_card_list_field_view_ptr_gduelscenebase_080d27dc

- action: REF_ADD; raw=0x02023360; bytes=60330202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelSceneBase; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d27dc, literal @080d278c
- before data: None; containing: None
- after EOL (ASCII):

```text
Existing shared duel-scene base; field-view polling reads timer configuration bits at+0x37.
```

## 080d27e0 tick_zone_card_list_field_view_ptr_gduelctx_080d27e0

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d27e0, literal @080d27c4
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d27e4 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d27e4

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d27e4, literal @080d27c6
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d27fc tick_zone_card_list_field_view_duel_field_ui_effect_flags_off_080d27fc

- action: EQ; raw=0x00000215; bytes=15020000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_UI_EFFECT_FLAGS_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d27fc, literal @080d27e8
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelFieldState byte+0x215: field-view transition clears or sets bit2 while preserving the other effect flags.
```

## 080d2800 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d2800

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2800, literal @080d27f4
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d283c tick_zone_card_list_field_view_ptr_win0h_080d283c

- action: REF_ADD; raw=0x04000040; bytes=40000004; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: WIN0H; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d283c, literal @080d2804
- before data: None; containing: None
- after EOL (ASCII):

```text
WIN0H register base; current paths also reach WIN0V/WININ/WINOUT through explicit relative increments.
```

## 080d2840 tick_zone_card_list_field_view_duel_field_main_win_h_bounds_080d2840

- action: EQ; raw=0x000028f0; bytes=f0280000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_MAIN_WIN_H_BOUNDS; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2840, literal @080d2806
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed horizontal window bounds40..240, used for current field/list WIN0H and description WIN1H.
```

## 080d2844 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d2844

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2844, literal @080d282e
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d2884 tick_zone_card_list_field_view_ptr_gduelctx_080d2884

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2884, literal @080d284c
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2888 tick_zone_card_list_field_view_duel_ctx_list_control_2f53_off_080d2888

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2888, literal @080d284e
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d288c tick_zone_card_list_field_view_duel_ctx_list_control_2f54_off_080d288c

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d288c, literal @080d2856
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2890 tick_zone_card_list_field_view_duel_ctx_list_visible_selection_packed_off_080d2890

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2890, literal @080d286e
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2924 tick_zone_card_list_field_view_duel_ctx_list_visible_selection_packed_off_080d2924

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2924, literal @080d289a
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2928 tick_zone_card_list_field_view_ptr_gequipeffectzonebase_080d2928

- action: REF_ADD; raw=0x0201e4f0; bytes=f0e40102; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gEquipEffectZoneBase; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2928, literal @080d28b4
- before data: None; containing: None
- after EOL (ASCII):

```text
Existing equip/effect context base; +4 supplies context/phase and+0x10 contains packed zone-entry words.
```

## 080d292c tick_zone_card_list_field_view_ptr_gp1lifepoints_080d292c

- action: REF_ADD; raw=0x0201c4e0; bytes=e0c40102; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gP1LifePoints; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d292c, literal @080d28d8
- before data: None; containing: None
- after EOL (ASCII):

```text
Existing player0 state base; use the resolved player bit and PLAYER_BLOCK_STRIDE to read the current record visibility byte.
```

## 080d2930 tick_zone_card_list_field_view_player_block_stride_080d2930

- action: EQ; raw=0x00000868; bytes=68080000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: PLAYER_BLOCK_STRIDE; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2930, literal @080d28e0
- before data: None; containing: None
- after EOL (ASCII):

```text
Player-block stride0x868 after masking the resolved player code with1.
```

## 080d2934 tick_zone_card_list_field_view_ptr_gduelctx_080d2934

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2934, literal @080d28f6
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2938 tick_zone_card_list_field_view_duel_ctx_list_control_2f53_off_080d2938

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2938, literal @080d28f8
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d293c tick_zone_card_list_field_view_duel_ctx_list_control_2f54_off_080d293c

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d293c, literal @080d2900
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2940 tick_zone_card_list_field_view_duel_ctx_list_entry_count_hi_off_080d2940

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2940, literal @080d2914
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2974 tick_zone_card_list_field_view_duel_ctx_list_entry_count_lo_off_080d2974

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2974, literal @080d2944
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d2978 tick_zone_card_list_field_view_duel_ctx_list_entry_count_hi_off_080d2978

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2978, literal @080d294c
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d297c tick_zone_card_list_field_view_ptr_zone_card_list_frame_map_body_dest_080d297c

- action: REF_ADD; raw=0x0600f08a; bytes=8af00006; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_body_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d297c, literal @080d295e
- before data: None; containing: None
- after EOL (ASCII):

```text
BG tilemap body destination atrow2,col5 ofmap0600f000; current copies25x14 with64-byte row stride.
```

## 080d2980 tick_zone_card_list_field_view_ptr_zone_card_list_frame_map_large_080d2980

- action: REF_ADD; raw=0x0988b434; bytes=34b48809; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_large; REUSE_EXISTING_EQU constants/rom_data.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2980, literal @080d2960
- before data: None; containing: None
- after EOL (ASCII):

```text
Existing reviewed25x14 large-list frame map; palette11 and tile-index offset386.
```

## 080d2984 tick_zone_card_list_field_view_zone_card_list_frame_map_size_080d2984

- action: EQ; raw=0x00000e19; bytes=190e0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: ZONE_CARD_LIST_FRAME_MAP_SIZE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2984, literal @080d2962
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed BG map copy size25x14: low8 width25, high8 height14.
```

## 080d29bc tick_zone_card_list_field_view_ptr_zone_card_list_frame_map_body_dest_080d29bc

- action: REF_ADD; raw=0x0600f08a; bytes=8af00006; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_body_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29bc, literal @080d2988
- before data: None; containing: None
- after EOL (ASCII):

```text
BG tilemap body destination atrow2,col5 ofmap0600f000; current copies25x14 with64-byte row stride.
```

## 080d29c0 tick_zone_card_list_field_view_ptr_zone_card_list_frame_map_small_080d29c0

- action: REF_ADD; raw=0x0988b178; bytes=78b18809; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: zone_card_list_frame_map_small; REUSE_EXISTING_EQU constants/rom_data.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29c0, literal @080d298a
- before data: None; containing: None
- after EOL (ASCII):

```text
Existing reviewed25x14 small-list frame map; palette11 and tile-index offset386.
```

## 080d29c4 tick_zone_card_list_field_view_zone_card_list_frame_map_size_080d29c4

- action: EQ; raw=0x00000e19; bytes=190e0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: ZONE_CARD_LIST_FRAME_MAP_SIZE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29c4, literal @080d298c
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed BG map copy size25x14: low8 width25, high8 height14.
```

## 080d29c8 tick_zone_card_list_field_view_dispcnt_win0_clear_mask_080d29c8

- action: EQ; raw=0x0000dfff; bytes=ffdf0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DISPCNT_WIN0_CLEAR_MASK; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29c8, literal @080d29a8
- before data: None; containing: None
- after EOL (ASCII):

```text
DISPCNT mask0xdfff clears only WIN0 enable bit13.
```

## 080d29cc tick_zone_card_list_field_view_ptr_gduelctx_080d29cc

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29cc, literal @080d29ae
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d29d0 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d29d0

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29d0, literal @080d29b0
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d29ec tick_zone_card_list_field_view_ptr_gduelctx_080d29ec

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29ec, literal @080d29de
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d29f0 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d29f0

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d29f0, literal @080d29e0
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d2a04 tick_zone_card_list_field_view_duel_ctx_list_action_phase_off_080d2a04

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2690 tick_zone_card_list_field_view
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12950, literal @080d29f4
- before data: {'address': '080d2a04', 'min': '080d2a04', 'max': '080d2a07', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2a04', 'min': '080d2a04', 'max': '080d2a07', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d2a44 tick_zone_card_list_description_window_ptr_gduelctx_080d2a44

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:12985, literal @080d2a0a
- before data: {'address': '080d2a44', 'min': '080d2a44', 'max': '080d2a47', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2a44', 'min': '080d2a44', 'max': '080d2a47', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2a48 tick_zone_card_list_description_window_duel_ctx_list_control_2f53_off_080d2a48

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12987, literal @080d2a0c
- before data: {'address': '080d2a48', 'min': '080d2a48', 'max': '080d2a4b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2a48', 'min': '080d2a48', 'max': '080d2a4b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d2a4c tick_zone_card_list_description_window_duel_ctx_list_control_2f54_off_080d2a4c

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12989, literal @080d2a14
- before data: {'address': '080d2a4c', 'min': '080d2a4c', 'max': '080d2a4f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2a4c', 'min': '080d2a4c', 'max': '080d2a4f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2a50 tick_zone_card_list_description_window_duel_ctx_list_visible_selection_packed_off_080d2a50

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:12991, literal @080d2a2e
- before data: {'address': '080d2a50', 'min': '080d2a50', 'max': '080d2a53', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2a50', 'min': '080d2a50', 'max': '080d2a53', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2a94 tick_zone_card_list_description_window_duel_ctx_list_visible_selection_packed_off_080d2a94

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13028, literal @080d2a5a
- before data: {'address': '080d2a94', 'min': '080d2a94', 'max': '080d2a97', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2a94', 'min': '080d2a94', 'max': '080d2a97', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2a98 tick_zone_card_list_description_window_duel_ctx_list_description_phase_off_080d2a98

- action: EQ; raw=0x00002f4f; bytes=4f2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13030, literal @080d2a7c
- before data: {'address': '080d2a98', 'min': '080d2a98', 'max': '080d2a9b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2a98', 'min': '080d2a98', 'max': '080d2a9b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
u8 description-window phase atDuelCtx+2F4F; states0..6 plusdefault reset.
```

## 080d2a9c tick_zone_card_list_description_window_ptr_zone_card_list_description_case_table_080d2a9c

- action: REF_PRESERVE; raw=0x080d2aa0; bytes=a02a0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_table; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13032, literal @080d2a8a
- before data: {'address': '080d2a9c', 'min': '080d2a9c', 'max': '080d2a9f', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2a9c', 'min': '080d2a9c', 'max': '080d2a9f', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Even-address inline Thumb case table consumed by mov pc,r0; the first word and tablebase share one USER primary.
```

## 080d2aa0 zone_card_list_description_case_table

- action: REF_PRESERVE; raw=0x080d2abc; bytes=bc2a0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_initialize; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13034
- before data: {'address': '080d2aa0', 'min': '080d2aa0', 'max': '080d2aa3', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2aa0', 'min': '080d2aa0', 'max': '080d2aa3', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d2aa4 tick_zone_card_list_description_window_ptr_zone_card_list_description_case_enable_windows_080d2aa4

- action: REF_PRESERVE; raw=0x080d2b2c; bytes=2c2b0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_enable_windows; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13035
- before data: {'address': '080d2aa4', 'min': '080d2aa4', 'max': '080d2aa7', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2aa4', 'min': '080d2aa4', 'max': '080d2aa7', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d2aa8 tick_zone_card_list_description_window_ptr_zone_card_list_description_case_dim_background_080d2aa8

- action: REF_PRESERVE; raw=0x080d2b48; bytes=482b0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_dim_background; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13036
- before data: {'address': '080d2aa8', 'min': '080d2aa8', 'max': '080d2aab', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2aa8', 'min': '080d2aa8', 'max': '080d2aab', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d2aac tick_zone_card_list_description_window_ptr_zone_card_list_description_case_tick_scroll_080d2aac

- action: REF_PRESERVE; raw=0x080d2b8c; bytes=8c2b0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_tick_scroll; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13037
- before data: {'address': '080d2aac', 'min': '080d2aac', 'max': '080d2aaf', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2aac', 'min': '080d2aac', 'max': '080d2aaf', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d2ab0 tick_zone_card_list_description_window_ptr_zone_card_list_description_case_restore_brightness_080d2ab0

- action: REF_PRESERVE; raw=0x080d2bc4; bytes=c42b0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_restore_brightness; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13038
- before data: {'address': '080d2ab0', 'min': '080d2ab0', 'max': '080d2ab3', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2ab0', 'min': '080d2ab0', 'max': '080d2ab3', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d2ab4 tick_zone_card_list_description_window_ptr_zone_card_list_description_case_disable_windows_080d2ab4

- action: REF_PRESERVE; raw=0x080d2bf4; bytes=f42b0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_disable_windows; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13039
- before data: {'address': '080d2ab4', 'min': '080d2ab4', 'max': '080d2ab7', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2ab4', 'min': '080d2ab4', 'max': '080d2ab7', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d2ab8 tick_zone_card_list_description_window_ptr_zone_card_list_description_case_restore_field_window_080d2ab8

- action: REF_PRESERVE; raw=0x080d2c18; bytes=182c0d08; source_kind=EXISTING_WORD
- expression: zone_card_list_description_case_restore_field_window; DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13040
- before data: {'address': '080d2ab8', 'min': '080d2ab8', 'max': '080d2abb', 'length': 4, 'type': '/undefined *'}; containing: {'address': '080d2ab8', 'min': '080d2ab8', 'max': '080d2abb', 'length': 4, 'type': '/undefined *'}
- after EOL (ASCII):

```text
Inline Thumb state/filter case entry; preserve its even table address because mov pc,r0 retains Thumb state.
```

## 080d2b08 tick_zone_card_list_description_window_ptr_win1h_080d2b08

- action: REF_ADD; raw=0x04000042; bytes=42000004; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: WIN1H; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b08, literal @080d2abc
- before data: None; containing: None
- after EOL (ASCII):

```text
WIN1H register base for two-window card-description layout; subsequent relative stores reach other window registers.
```

## 080d2b0c tick_zone_card_list_description_window_duel_field_main_win_h_bounds_080d2b0c

- action: EQ; raw=0x000028f0; bytes=f0280000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_MAIN_WIN_H_BOUNDS; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b0c, literal @080d2abe
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed horizontal window bounds40..240, used for current field/list WIN0H and description WIN1H.
```

## 080d2b10 tick_zone_card_list_description_window_card_description_win0h_bounds_080d2b10

- action: EQ; raw=0x00004ccc; bytes=cc4c0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: CARD_DESCRIPTION_WIN0H_BOUNDS; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b10, literal @080d2acc
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed WIN0H horizontal bounds76..204 for the card-description window.
```

## 080d2b14 tick_zone_card_list_description_window_field_background_win_v_bounds_080d2b14

- action: EQ; raw=0x00001878; bytes=78180000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: FIELD_BACKGROUND_WIN_V_BOUNDS; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b14, literal @080d2ad4
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed WIN0V vertical bounds24..120 for the card-description window.
```

## 080d2b18 tick_zone_card_list_description_window_card_description_winin_flags_080d2b18

- action: EQ; raw=0x00002f3f; bytes=3f2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: CARD_DESCRIPTION_WININ_FLAGS; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b18, literal @080d2adc
- before data: None; containing: None
- after EOL (ASCII):

```text
WININ control0x2f3f for the two-window card-description display.
```

## 080d2b1c tick_zone_card_list_description_window_ptr_bldy_080d2b1c

- action: REF_ADD; raw=0x04000054; bytes=54000004; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: BLDY; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b1c, literal @080d2aee
- before data: None; containing: None
- after EOL (ASCII):

```text
BLDY brightness coefficient register; description-window phases step0,2,4,6,8 then8,6,4,2,0.
```

## 080d2b20 tick_zone_card_list_description_window_ptr_gduelctx_080d2b20

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b20, literal @080d2afa
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2b24 tick_zone_card_list_description_window_duel_ctx_list_target_control_off_080d2b24

- action: EQ; raw=0x00002f50; bytes=502f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_TARGET_CONTROL_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b24, literal @080d2afc
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f50; the description-window path uses it as the BLDY fade counter.
```

## 080d2b28 tick_zone_card_list_description_window_duel_ctx_list_description_phase_off_080d2b28

- action: EQ; raw=0x00002f4f; bytes=4f2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b28, literal @080d2b02
- before data: None; containing: None
- after EOL (ASCII):

```text
u8 description-window phase atDuelCtx+2F4F; states0..6 plusdefault reset.
```

## 080d2b44 tick_zone_card_list_description_window_duel_ctx_list_description_phase_off_080d2b44

- action: EQ; raw=0x00002f4f; bytes=4f2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b44, literal @080d2b3c
- before data: None; containing: None
- after EOL (ASCII):

```text
u8 description-window phase atDuelCtx+2F4F; states0..6 plusdefault reset.
```

## 080d2b7c tick_zone_card_list_description_window_ptr_bldy_080d2b7c

- action: REF_ADD; raw=0x04000054; bytes=54000004; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: BLDY; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b7c, literal @080d2b48
- before data: None; containing: None
- after EOL (ASCII):

```text
BLDY brightness coefficient register; description-window phases step0,2,4,6,8 then8,6,4,2,0.
```

## 080d2b80 tick_zone_card_list_description_window_duel_ctx_list_target_control_off_080d2b80

- action: EQ; raw=0x00002f50; bytes=502f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_TARGET_CONTROL_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b80, literal @080d2b4a
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f50; the description-window path uses it as the BLDY fade counter.
```

## 080d2b84 tick_zone_card_list_description_window_ptr_gduelfieldstate_080d2b84

- action: REF_ADD; raw=0x02023130; bytes=30310202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b84, literal @080d2b68
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel-field display state, including detail cache+8, effect flags+0x215 and shared animation flags+0x222.
```

## 080d2b88 tick_zone_card_list_description_window_duel_field_prng_anim_flag_off_080d2b88

- action: EQ; raw=0x00000222; bytes=22020000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_PRNG_ANIM_FLAG_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2b88, literal @080d2b6a
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared DuelFieldState flags byte+0x222; current paths test bits2/3 or set/clear bit4 for description/info-page display.
```

## 080d2bb4 tick_zone_card_list_description_window_ptr_gduelctx_080d2bb4

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2bb4, literal @080d2b96
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2bb8 tick_zone_card_list_description_window_duel_ctx_list_description_phase_off_080d2bb8

- action: EQ; raw=0x00002f4f; bytes=4f2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2bb8, literal @080d2b98
- before data: None; containing: None
- after EOL (ASCII):

```text
u8 description-window phase atDuelCtx+2F4F; states0..6 plusdefault reset.
```

## 080d2bbc tick_zone_card_list_description_window_ptr_gduelfieldstate_080d2bbc

- action: REF_ADD; raw=0x02023130; bytes=30310202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2bbc, literal @080d2ba2
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel-field display state, including detail cache+8, effect flags+0x215 and shared animation flags+0x222.
```

## 080d2bc0 tick_zone_card_list_description_window_duel_field_prng_anim_flag_off_080d2bc0

- action: EQ; raw=0x00000222; bytes=22020000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_PRNG_ANIM_FLAG_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2bc0, literal @080d2ba4
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared DuelFieldState flags byte+0x222; current paths test bits2/3 or set/clear bit4 for description/info-page display.
```

## 080d2be8 tick_zone_card_list_description_window_ptr_bldy_080d2be8

- action: REF_ADD; raw=0x04000054; bytes=54000004; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: BLDY; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2be8, literal @080d2bc4
- before data: None; containing: None
- after EOL (ASCII):

```text
BLDY brightness coefficient register; description-window phases step0,2,4,6,8 then8,6,4,2,0.
```

## 080d2bec tick_zone_card_list_description_window_duel_ctx_list_target_control_off_080d2bec

- action: EQ; raw=0x00002f50; bytes=502f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_TARGET_CONTROL_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2bec, literal @080d2bc6
- before data: None; containing: None
- after EOL (ASCII):

```text
DuelCtx byte+0x2f50; the description-window path uses it as the BLDY fade counter.
```

## 080d2bf0 tick_zone_card_list_description_window_duel_ctx_list_description_phase_off_080d2bf0

- action: EQ; raw=0x00002f4f; bytes=4f2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2bf0, literal @080d2be2
- before data: None; containing: None
- after EOL (ASCII):

```text
u8 description-window phase atDuelCtx+2F4F; states0..6 plusdefault reset.
```

## 080d2c10 tick_zone_card_list_description_window_dispcnt_win0_win1_clear_mask_080d2c10

- action: EQ; raw=0x00009fff; bytes=ff9f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DISPCNT_WIN0_WIN1_CLEAR_MASK; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2c10, literal @080d2bfa
- before data: None; containing: None
- after EOL (ASCII):

```text
DISPCNT mask0x9fff clears WIN0/WIN1 enable bits13/14 and preserves the remaining bits.
```

## 080d2c14 tick_zone_card_list_description_window_duel_ctx_list_description_phase_off_080d2c14

- action: EQ; raw=0x00002f4f; bytes=4f2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2c14, literal @080d2c00
- before data: None; containing: None
- after EOL (ASCII):

```text
u8 description-window phase atDuelCtx+2F4F; states0..6 plusdefault reset.
```

## 080d2c44 tick_zone_card_list_description_window_ptr_win0h_080d2c44

- action: REF_ADD; raw=0x04000040; bytes=40000004; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: WIN0H; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2c44, literal @080d2c18
- before data: None; containing: None
- after EOL (ASCII):

```text
WIN0H register base; current paths also reach WIN0V/WININ/WINOUT through explicit relative increments.
```

## 080d2c48 tick_zone_card_list_description_window_duel_field_main_win_h_bounds_080d2c48

- action: EQ; raw=0x000028f0; bytes=f0280000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_FIELD_MAIN_WIN_H_BOUNDS; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2c48, literal @080d2c1a
- before data: None; containing: None
- after EOL (ASCII):

```text
Packed horizontal window bounds40..240, used for current field/list WIN0H and description WIN1H.
```

## 080d2c4c tick_zone_card_list_description_window_ptr_gduelctx_080d2c4c

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2c4c, literal @080d2c36
- before data: None; containing: None
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2c50 tick_zone_card_list_description_window_duel_ctx_list_description_phase_off_080d2c50

- action: EQ; raw=0x00002f4f; bytes=4f2f0000; source_kind=R4_NEW_DWORD_IN_RAW_BLOCK
- expression: DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2a08 tick_zone_card_list_description_window
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: f17-seg7-R4-native-bound-body-plan-partial-v1.json @080d2c50, literal @080d2c38
- before data: None; containing: None
- after EOL (ASCII):

```text
u8 description-window phase atDuelCtx+2F4F; states0..6 plusdefault reset.
```

## 080d2c7c tick_zone_card_list_info_page_ptr_gduelctx_080d2c7c

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13068, literal @080d2c64
- before data: {'address': '080d2c7c', 'min': '080d2c7c', 'max': '080d2c7f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2c7c', 'min': '080d2c7c', 'max': '080d2c7f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2c80 tick_zone_card_list_info_page_duel_ctx_list_action_phase_off_080d2c80

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13070, literal @080d2c66
- before data: {'address': '080d2c80', 'min': '080d2c80', 'max': '080d2c83', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2c80', 'min': '080d2c80', 'max': '080d2c83', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d2cd0 tick_zone_card_list_info_page_duel_ctx_list_control_2f53_off_080d2cd0

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13113, literal @080d2c9a
- before data: {'address': '080d2cd0', 'min': '080d2cd0', 'max': '080d2cd3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2cd0', 'min': '080d2cd0', 'max': '080d2cd3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d2cd4 tick_zone_card_list_info_page_duel_ctx_list_control_2f54_off_080d2cd4

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13115, literal @080d2ca2
- before data: {'address': '080d2cd4', 'min': '080d2cd4', 'max': '080d2cd7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2cd4', 'min': '080d2cd4', 'max': '080d2cd7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2cd8 tick_zone_card_list_info_page_duel_ctx_list_visible_selection_packed_off_080d2cd8

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13117, literal @080d2cba
- before data: {'address': '080d2cd8', 'min': '080d2cd8', 'max': '080d2cdb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2cd8', 'min': '080d2cd8', 'max': '080d2cdb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2d34 tick_zone_card_list_info_page_duel_ctx_list_visible_selection_packed_off_080d2d34

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13164, literal @080d2ce2
- before data: {'address': '080d2d34', 'min': '080d2d34', 'max': '080d2d37', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d34', 'min': '080d2d34', 'max': '080d2d37', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2d38 tick_zone_card_list_info_page_ptr_gduelctx_080d2d38

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13166, literal @080d2cfa
- before data: {'address': '080d2d38', 'min': '080d2d38', 'max': '080d2d3b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d38', 'min': '080d2d38', 'max': '080d2d3b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2d3c tick_zone_card_list_info_page_ptr_gdueldispctx_080d2d3c

- action: REF_ADD; raw=0x0203eeb0; bytes=b0ee0302; source_kind=EXISTING_WORD
- expression: gDuelDispCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13168, literal @080d2d06
- before data: {'address': '080d2d3c', 'min': '080d2d3c', 'max': '080d2d3f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d3c', 'min': '080d2d3c', 'max': '080d2d3f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing duel display context passed as the third argument when opening the full card-info page.
```

## 080d2d40 tick_zone_card_list_info_page_ptr_gvijastate_080d2d40

- action: REF_ADD; raw=0x02029eb0; bytes=b09e0202; source_kind=EXISTING_WORD
- expression: gVijaState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13170, literal @080d2d08
- before data: {'address': '080d2d40', 'min': '080d2d40', 'max': '080d2d43', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d40', 'min': '080d2d40', 'max': '080d2d43', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing shared UI context passed as the fourth argument when opening the full card-info page.
```

## 080d2d44 tick_zone_card_list_info_page_ptr_gduelfieldstate_080d2d44

- action: REF_ADD; raw=0x02023130; bytes=30310202; source_kind=EXISTING_WORD
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13172, literal @080d2d10
- before data: {'address': '080d2d44', 'min': '080d2d44', 'max': '080d2d47', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d44', 'min': '080d2d44', 'max': '080d2d47', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-field display state, including detail cache+8, effect flags+0x215 and shared animation flags+0x222.
```

## 080d2d48 tick_zone_card_list_info_page_duel_field_prng_anim_flag_off_080d2d48

- action: EQ; raw=0x00000222; bytes=22020000; source_kind=EXISTING_WORD
- expression: DUEL_FIELD_PRNG_ANIM_FLAG_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13174, literal @080d2d12
- before data: {'address': '080d2d48', 'min': '080d2d48', 'max': '080d2d4b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d48', 'min': '080d2d48', 'max': '080d2d4b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared DuelFieldState flags byte+0x222; current paths test bits2/3 or set/clear bit4 for description/info-page display.
```

## 080d2d4c tick_zone_card_list_info_page_duel_ctx_list_action_phase_off_080d2d4c

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13176, literal @080d2d26
- before data: {'address': '080d2d4c', 'min': '080d2d4c', 'max': '080d2d4f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d4c', 'min': '080d2d4c', 'max': '080d2d4f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d2d98 tick_zone_card_list_info_page_duel_ctx_list_control_2f53_off_080d2d98

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13216, literal @080d2d62
- before data: {'address': '080d2d98', 'min': '080d2d98', 'max': '080d2d9b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d98', 'min': '080d2d98', 'max': '080d2d9b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d2d9c tick_zone_card_list_info_page_duel_ctx_list_control_2f54_off_080d2d9c

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13218, literal @080d2d6a
- before data: {'address': '080d2d9c', 'min': '080d2d9c', 'max': '080d2d9f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2d9c', 'min': '080d2d9c', 'max': '080d2d9f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2da0 tick_zone_card_list_info_page_duel_ctx_list_visible_selection_packed_off_080d2da0

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13220, literal @080d2d82
- before data: {'address': '080d2da0', 'min': '080d2da0', 'max': '080d2da3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2da0', 'min': '080d2da0', 'max': '080d2da3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2e08 tick_zone_card_list_info_page_duel_ctx_list_visible_selection_packed_off_080d2e08

- action: EQ; raw=0x00002f56; bytes=562f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13270, literal @080d2daa
- before data: {'address': '080d2e08', 'min': '080d2e08', 'max': '080d2e0b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e08', 'min': '080d2e08', 'max': '080d2e0b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx u16+0x2f56 bits12:5 hold visible selection; rebuilding clears only that field.
```

## 080d2e0c tick_zone_card_list_info_page_ptr_gduelctx_080d2e0c

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13272, literal @080d2dd8
- before data: {'address': '080d2e0c', 'min': '080d2e0c', 'max': '080d2e0f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e0c', 'min': '080d2e0c', 'max': '080d2e0f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2e10 tick_zone_card_list_info_page_duel_ctx_list_control_2f53_off_080d2e10

- action: EQ; raw=0x00002f53; bytes=532f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F53_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13274, literal @080d2dda
- before data: {'address': '080d2e10', 'min': '080d2e10', 'max': '080d2e13', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e10', 'min': '080d2e10', 'max': '080d2e13', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f53 high3 bits are the low3 bits of the filter selector; combine with byte+0x2f54 low5 bits shifted3.
```

## 080d2e14 tick_zone_card_list_info_page_duel_ctx_list_control_2f54_off_080d2e14

- action: EQ; raw=0x00002f54; bytes=542f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_CONTROL_2F54_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13276, literal @080d2de2
- before data: {'address': '080d2e14', 'min': '080d2e14', 'max': '080d2e17', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e14', 'min': '080d2e14', 'max': '080d2e17', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx packed list state+0x2f54: low5 byte bits complete the filter selector, u16 bits12:5 hold mode, and u32 bits20:13 hold window start.
```

## 080d2e18 tick_zone_card_list_info_page_duel_ctx_list_entry_count_hi_off_080d2e18

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13278, literal @080d2df6
- before data: {'address': '080d2e18', 'min': '080d2e18', 'max': '080d2e1b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e18', 'min': '080d2e18', 'max': '080d2e1b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2e4c tick_zone_card_list_info_page_duel_ctx_list_entry_count_lo_off_080d2e4c

- action: EQ; raw=0x00002f57; bytes=572f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13305, literal @080d2e1c
- before data: {'address': '080d2e4c', 'min': '080d2e4c', 'max': '080d2e4f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e4c', 'min': '080d2e4c', 'max': '080d2e4f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f57 high3 bits hold entry-count low3; combine with byte+0x2f58 low5 bits shifted3.
```

## 080d2e50 tick_zone_card_list_info_page_duel_ctx_list_entry_count_hi_off_080d2e50

- action: EQ; raw=0x00002f58; bytes=582f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF; REUSE_EXISTING_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13307, literal @080d2e24
- before data: {'address': '080d2e50', 'min': '080d2e50', 'max': '080d2e53', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e50', 'min': '080d2e50', 'max': '080d2e53', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
DuelCtx byte+0x2f58 low5 bits complete entry count; u16 bits12:5 hold the filtered-list count.
```

## 080d2e54 tick_zone_card_list_info_page_ptr_zone_card_list_frame_map_body_dest_080d2e54

- action: REF_ADD; raw=0x0600f08a; bytes=8af00006; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_body_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13309, literal @080d2e36
- before data: {'address': '080d2e54', 'min': '080d2e54', 'max': '080d2e57', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e54', 'min': '080d2e54', 'max': '080d2e57', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG tilemap body destination atrow2,col5 ofmap0600f000; current copies25x14 with64-byte row stride.
```

## 080d2e58 tick_zone_card_list_info_page_ptr_zone_card_list_frame_map_large_080d2e58

- action: REF_ADD; raw=0x0988b434; bytes=34b48809; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_large; REUSE_EXISTING_EQU constants/rom_data.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13311, literal @080d2e38
- before data: {'address': '080d2e58', 'min': '080d2e58', 'max': '080d2e5b', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e58', 'min': '080d2e58', 'max': '080d2e5b', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing reviewed25x14 large-list frame map; palette11 and tile-index offset386.
```

## 080d2e5c tick_zone_card_list_info_page_zone_card_list_frame_map_size_080d2e5c

- action: EQ; raw=0x00000e19; bytes=190e0000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_FRAME_MAP_SIZE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13313, literal @080d2e3a
- before data: {'address': '080d2e5c', 'min': '080d2e5c', 'max': '080d2e5f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e5c', 'min': '080d2e5c', 'max': '080d2e5f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Packed BG map copy size25x14: low8 width25, high8 height14.
```

## 080d2e9c tick_zone_card_list_info_page_ptr_zone_card_list_frame_map_body_dest_080d2e9c

- action: REF_ADD; raw=0x0600f08a; bytes=8af00006; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_body_dest; NEW_ADDRESS_EQU constants/gba_mem.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13347, literal @080d2e60
- before data: {'address': '080d2e9c', 'min': '080d2e9c', 'max': '080d2e9f', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2e9c', 'min': '080d2e9c', 'max': '080d2e9f', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
BG tilemap body destination atrow2,col5 ofmap0600f000; current copies25x14 with64-byte row stride.
```

## 080d2ea0 tick_zone_card_list_info_page_ptr_zone_card_list_frame_map_small_080d2ea0

- action: REF_ADD; raw=0x0988b178; bytes=78b18809; source_kind=EXISTING_WORD
- expression: zone_card_list_frame_map_small; REUSE_EXISTING_EQU constants/rom_data.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13349, literal @080d2e62
- before data: {'address': '080d2ea0', 'min': '080d2ea0', 'max': '080d2ea3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2ea0', 'min': '080d2ea0', 'max': '080d2ea3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Existing reviewed25x14 small-list frame map; palette11 and tile-index offset386.
```

## 080d2ea4 tick_zone_card_list_info_page_zone_card_list_frame_map_size_080d2ea4

- action: EQ; raw=0x00000e19; bytes=190e0000; source_kind=EXISTING_WORD
- expression: ZONE_CARD_LIST_FRAME_MAP_SIZE; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13351, literal @080d2e64
- before data: {'address': '080d2ea4', 'min': '080d2ea4', 'max': '080d2ea7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2ea4', 'min': '080d2ea4', 'max': '080d2ea7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Packed BG map copy size25x14: low8 width25, high8 height14.
```

## 080d2ea8 tick_zone_card_list_info_page_ptr_win0h_080d2ea8

- action: REF_PRESERVE; raw=0x04000040; bytes=40000004; source_kind=EXISTING_WORD
- expression: WIN0H; REUSE_EXISTING_EQU constants/gba_io.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: PRESERVE_EXISTING_DATA_REF_EXACTLY
- evidence: asm/17_duelfield_pack_frame.s:13353, literal @080d2e72
- before data: {'address': '080d2ea8', 'min': '080d2ea8', 'max': '080d2eab', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2ea8', 'min': '080d2ea8', 'max': '080d2eab', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
WIN0H register base; current paths also reach WIN0V/WININ/WINOUT through explicit relative increments.
```

## 080d2eac tick_zone_card_list_info_page_duel_field_main_win_h_bounds_080d2eac

- action: EQ; raw=0x000028f0; bytes=f0280000; source_kind=EXISTING_WORD
- expression: DUEL_FIELD_MAIN_WIN_H_BOUNDS; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13355, literal @080d2e74
- before data: {'address': '080d2eac', 'min': '080d2eac', 'max': '080d2eaf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2eac', 'min': '080d2eac', 'max': '080d2eaf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Packed horizontal window bounds40..240, used for current field/list WIN0H and description WIN1H.
```

## 080d2eb0 tick_zone_card_list_info_page_ptr_gduelctx_080d2eb0

- action: REF_ADD; raw=0x02020160; bytes=60010202; source_kind=EXISTING_WORD
- expression: gDuelCtx; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13357, literal @080d2e8c
- before data: {'address': '080d2eb0', 'min': '080d2eb0', 'max': '080d2eb3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2eb0', 'min': '080d2eb0', 'max': '080d2eb3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel context: zone records, original/filtered lists, packed counts/selectors and action phases.
```

## 080d2eb4 tick_zone_card_list_info_page_duel_ctx_list_action_phase_off_080d2eb4

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13359, literal @080d2e8e
- before data: {'address': '080d2eb4', 'min': '080d2eb4', 'max': '080d2eb7', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2eb4', 'min': '080d2eb4', 'max': '080d2eb7', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```

## 080d2ed8 tick_zone_card_list_info_page_ptr_gduelfieldstate_080d2ed8

- action: REF_ADD; raw=0x02023130; bytes=30310202; source_kind=EXISTING_WORD
- expression: gDuelFieldState; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_USER_DATA_FROM_SLOT_TO_EXACT_TARGET_OPERAND0; PRESERVE_OTHER_REFS
- evidence: asm/17_duelfield_pack_frame.s:13377, literal @080d2ec0
- before data: {'address': '080d2ed8', 'min': '080d2ed8', 'max': '080d2edb', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2ed8', 'min': '080d2ed8', 'max': '080d2edb', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared duel-field display state, including detail cache+8, effect flags+0x215 and shared animation flags+0x222.
```

## 080d2edc tick_zone_card_list_info_page_duel_field_prng_anim_flag_off_080d2edc

- action: EQ; raw=0x00000222; bytes=22020000; source_kind=EXISTING_WORD
- expression: DUEL_FIELD_PRNG_ANIM_FLAG_OFF; REUSE_EXISTING_EQU constants/ewram.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13379, literal @080d2ec2
- before data: {'address': '080d2edc', 'min': '080d2edc', 'max': '080d2edf', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2edc', 'min': '080d2edc', 'max': '080d2edf', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared DuelFieldState flags byte+0x222; current paths test bits2/3 or set/clear bit4 for description/info-page display.
```

## 080d2ef0 tick_zone_card_list_info_page_duel_ctx_list_action_phase_off_080d2ef0

- action: EQ; raw=0x00002f4e; bytes=4e2f0000; source_kind=EXISTING_WORD
- expression: DUEL_CTX_LIST_ACTION_PHASE_OFF; NEW_NUMERIC_EQU constants/duel_field.inc
- owner after: 080d2c60 tick_zone_card_list_info_page
- native ref policy: ADD_DATA_EQUATE_OPERAND0; PRESERVE_ALL_EXISTING_REFS
- evidence: asm/17_duelfield_pack_frame.s:13391, literal @080d2ee0
- before data: {'address': '080d2ef0', 'min': '080d2ef0', 'max': '080d2ef3', 'length': 4, 'type': '/dword'}; containing: {'address': '080d2ef0', 'min': '080d2ef0', 'max': '080d2ef3', 'length': 4, 'type': '/dword'}
- after EOL (ASCII):

```text
Shared u8 action phase atDuelCtx+2F4E for field-view and full info-page paths.
```
