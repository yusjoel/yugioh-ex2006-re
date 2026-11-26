# F17-Seg-8逐槽计划

以下141行均为当前段源槽; 外部R7两个链接源单列, 保持原DEFAULT名和ID。after标签和EOL为ASCII; 数值均与原ROM核对。完整before DTO、同值别名和引用策略见正式unique primitive。

## Current141 word slots

| Address | Action | Raw value | Constant / target | New USER slot label | ASCII EOL |
|---|---|---|---|---|---|
| 080d2f28 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d2f28 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d2f2c | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d2f2c | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d2f30 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d2f30 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d2f34 | EQ | 0x00002f58 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_hi_off_080d2f34 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. DuelCtx+0x2f58: byte low5 bits extend original count; u16 bits12:5 hold the filtered count. |
| 080d2f7c | EQ | 0x00002f57 | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_lo_off_080d2f7c | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF=0x00002f57. DuelCtx byte+0x2f57 high3 bits supply original-count low3; combine with byte+0x2f58 low5 shifted3. |
| 080d2f80 | EQ | 0x00002f58 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_hi_off_080d2f80 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. DuelCtx+0x2f58: byte low5 bits extend original count; u16 bits12:5 hold the filtered count. |
| 080d2f84 | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d2f84 | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d2f88 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d2f88 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d2fa4 | EQ | 0x00002f57 | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_lo_off_080d2fa4 | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF=0x00002f57. DuelCtx byte+0x2f57 high3 bits supply original-count low3; combine with byte+0x2f58 low5 shifted3. |
| 080d2fa8 | EQ | 0x00002f58 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_hi_off_080d2fa8 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. DuelCtx+0x2f58: byte low5 bits extend original count; u16 bits12:5 hold the filtered count. |
| 080d2fc8 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d2fc8 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d2fec | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d2fec | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3008 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d3008 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3024 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d3024 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3050 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3050 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3054 | REF_ADD | 0x02023130 | gDuelFieldState | tick_zone_card_list_view_ptr_g_duel_field_state_080d3054 | Duel-field state base; add0x222 and test flagbits2/3 before idle list rendering/input. |
| 080d3058 | EQ | 0x00000222 | DUEL_FIELD_PRNG_ANIM_FLAG_OFF | tick_zone_card_list_view_duel_field_prng_anim_flag_off_080d3058 | DUEL_FIELD_PRNG_ANIM_FLAG_OFF=0x00000222. Field-state byte+0x222: bits2/3 are tested before the list rendering/input path at0x080d3042. |
| 080d3084 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3084 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3088 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3088 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d30b8 | REF_PRESERVE | 0x03000040 | gPrng | tick_zone_card_list_view_ptr_g_prng_080d30b8 | Shared system-state base; current list consumers read key event/repeat bits at+0x148. |
| 080d30bc | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d30bc | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d30d4 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d30d4 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3124 | REF_ADD | 0x0201e4f0 | gEquipEffectZoneBase | tick_zone_card_list_view_ptr_g_equip_effect_zone_base_080d3124 | Shared effect-selection context; its word+4 selects auxiliary-list confirmation/cancellation policy. |
| 080d3128 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3128 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d316c | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d316c | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3170 | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d3170 | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d3174 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3174 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3178 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3178 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d31b8 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d31b8 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d31bc | REF_PRESERVE | 0x0201c4e0 | gP1LifePoints | tick_zone_card_list_view_ptr_g_p1_life_points_080d31bc | Player-block base; this consumer writes the auxiliary selection count to+0x1d40. |
| 080d31c0 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d31c0 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d31d8 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d31d8 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d31fc | REF_PRESERVE | 0x03000040 | gPrng | tick_zone_card_list_view_ptr_g_prng_080d31fc | Shared system-state base; current list consumers read key event/repeat bits at+0x148. |
| 080d3200 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d3200 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3240 | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d3240 | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d3244 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3244 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d3280 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3280 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d3284 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3284 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3288 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3288 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d328c | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d328c | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d32d8 | REF_PRESERVE | 0x03000040 | gPrng | tick_zone_card_list_view_ptr_g_prng_080d32d8 | Shared system-state base; current list consumers read key event/repeat bits at+0x148. |
| 080d32dc | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d32dc | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d32e0 | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d32e0 | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d32e4 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d32e4 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d32e8 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d32e8 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d3328 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3328 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d332c | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d332c | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3330 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3330 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3334 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d3334 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3350 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3350 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3354 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3354 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3358 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d3358 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3374 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3374 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3378 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3378 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d338c | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d338c | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3390 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3390 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3394 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d3394 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d3408 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3408 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d340c | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d340c | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3410 | EQ | 0x1fffe000 | DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK | tick_zone_card_list_view_duel_ctx_list_window_selection_test_mask_080d3410 | DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK=0x1fffe000. u32+0x2f54 bits28:13 combine window-start bits20:13 and visible-selection bits28:21; test their combined nonzero state. |
| 080d3414 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3414 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d3418 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d3418 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d341c | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d341c | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d3498 | EQ | 0xffe01fff | DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_target_code_clear_mask_080d3498 | DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK=0xffe01fff. Clear u32 bits20:13 to update the eight-bit list window start; preserve neighboring mode and selected-row fields. |
| 080d349c | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d349c | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d34d4 | EQ | 0x00002f51 | DUEL_CTX_ZONE_STATE_OFF | tick_zone_card_list_view_duel_ctx_zone_state_off_080d34d4 | DUEL_CTX_ZONE_STATE_OFF=0x00002f51. DuelCtx byte+0x2f51 holds list/UI flags; this path sets bit2 when the visible window changes. |
| 080d3524 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3524 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3528 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3528 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d352c | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d352c | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3530 | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d3530 | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d3534 | EQ | 0x00002f58 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_hi_off_080d3534 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. DuelCtx+0x2f58: byte low5 bits extend original count; u16 bits12:5 hold the filtered count. |
| 080d35a4 | EQ | 0x00002f57 | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_lo_off_080d35a4 | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF=0x00002f57. DuelCtx byte+0x2f57 high3 bits supply original-count low3; combine with byte+0x2f58 low5 shifted3. |
| 080d35a8 | EQ | 0x00002f58 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_hi_off_080d35a8 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. DuelCtx+0x2f58: byte low5 bits extend original count; u16 bits12:5 hold the filtered count. |
| 080d35ac | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d35ac | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d35b0 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d35b0 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d35b4 | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d35b4 | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d35b8 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d35b8 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3618 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3618 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d361c | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d361c | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d3620 | EQ | 0x00002f58 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_hi_off_080d3620 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. DuelCtx+0x2f58: byte low5 bits extend original count; u16 bits12:5 hold the filtered count. |
| 080d368c | EQ | 0x00002f57 | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_lo_off_080d368c | DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF=0x00002f57. DuelCtx byte+0x2f57 high3 bits supply original-count low3; combine with byte+0x2f58 low5 shifted3. |
| 080d3690 | EQ | 0x00002f58 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | tick_zone_card_list_view_duel_ctx_list_entry_count_hi_off_080d3690 | DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF=0x00002f58. DuelCtx+0x2f58: byte low5 bits extend original count; u16 bits12:5 hold the filtered count. |
| 080d3694 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d3694 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3698 | EQ | 0xffe01fff | DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_target_code_clear_mask_080d3698 | DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK=0xffe01fff. Clear u32 bits20:13 to update the eight-bit list window start; preserve neighboring mode and selected-row fields. |
| 080d369c | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d369c | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d36a0 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d36a0 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d36dc | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d36dc | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d36e0 | EQ | 0x00002f51 | DUEL_CTX_ZONE_STATE_OFF | tick_zone_card_list_view_duel_ctx_zone_state_off_080d36e0 | DUEL_CTX_ZONE_STATE_OFF=0x00002f51. DuelCtx byte+0x2f51 holds list/UI flags; this path sets bit2 when the visible window changes. |
| 080d3730 | REF_ADD | 0x0201e4f0 | gEquipEffectZoneBase | tick_zone_card_list_view_ptr_g_equip_effect_zone_base_080d3730 | Shared effect-selection context; its word+4 selects auxiliary-list confirmation/cancellation policy. |
| 080d3734 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3734 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3738 | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f53_off_080d3738 | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d373c | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d373c | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d3740 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3740 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d3774 | EQ | 0x00002f56 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | tick_zone_card_list_view_duel_ctx_list_visible_selection_packed_off_080d3774 | DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF=0x00002f56. DuelCtx u16+0x2f56 bits12:5 hold the visible selected row. Add it to the current list window start. |
| 080d37b8 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d37b8 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d37bc | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | tick_zone_card_list_view_duel_ctx_list_control_2f54_off_080d37bc | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d37c0 | EQ | 0xffffe01f | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | tick_zone_card_list_view_duel_ctx_list_count_field_clear_mask_080d37c0 | DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK=0xffffe01f. Clear packed halfword bits12:5 for mode or visible-selection updates, keeping all other halfword bits. |
| 080d37dc | REF_ADD | 0x0201e4f0 | gEquipEffectZoneBase | tick_zone_card_list_view_ptr_g_equip_effect_zone_base_080d37dc | Shared effect-selection context; its word+4 selects auxiliary-list confirmation/cancellation policy. |
| 080d3808 | REF_ADD | 0x02020160 | gDuelCtx | tick_zone_card_list_view_ptr_g_duel_ctx_080d3808 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3868 | REF_ADD | 0x02020160 | gDuelCtx | render_zone_card_list_entry_name_or_icon_ptr_g_duel_ctx_080d3868 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d386c | EQ | 0x00002f53 | DUEL_CTX_LIST_CONTROL_2F53_OFF | render_zone_card_list_entry_name_or_icon_duel_ctx_list_control_2f53_off_080d386c | DUEL_CTX_LIST_CONTROL_2F53_OFF=0x00002f53. DuelCtx byte+0x2f53 high3 bits supply filter low3; combine with byte+0x2f54 low5 shifted3. |
| 080d3870 | EQ | 0x00002f54 | DUEL_CTX_LIST_CONTROL_2F54_OFF | render_zone_card_list_entry_name_or_icon_duel_ctx_list_control_2f54_off_080d3870 | DUEL_CTX_LIST_CONTROL_2F54_OFF=0x00002f54. DuelCtx+0x2f54: low5 bits extend filter; u16 bits12:5 are action mode; u32 bits20:13 are window start. |
| 080d38dc | REF_ADD | 0x06010000 | OBJ_TILE_VRAM_BASE | render_zone_card_list_entry_name_or_icon_ptr_obj_tile_vram_base_080d38dc | OBJ tile VRAM base. Clear4x2 tiles at tile0x1e0+4*(entry_index mod5), using destination row stride0x400. |
| 080d38e0 | EQ | 0x00002f52 | DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | render_zone_card_list_entry_name_or_icon_duel_ctx_list_style_selector_packed_off_080d38e0 | DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF=0x00002f52. DuelCtx u16+0x2f52 bits12:5 select the list display/sort style. |
| 080d3988 | REF_ADD | 0x02000000 | EWRAM_BASE | render_zone_card_list_entry_name_or_icon_ptr_ewram_base_080d3988 | EWRAM base; add GSETTINGS_OFFSET to read the language selector in gSettings. |
| 080d398c | EQ | 0x00006c2c | GSETTINGS_OFFSET | render_zone_card_list_entry_name_or_icon_gsettings_offset_080d398c | GSETTINGS_OFFSET=0x00006c2c. Offset from EWRAM_BASE to gSettings; current consumers use its low3 bits as language ID. |
| 080d3990 | REF_ADD | 0x02006ed0 | gFontJpCtx | render_zone_card_list_entry_name_or_icon_ptr_g_font_jp_ctx_080d3990 | Shared font/line-buffer context: source buffer, packed tile dimensions, charset and glyph-render flags. |
| 080d3994 | REF_PRESERVE | 0x09e5f854 | font_jp_base_table | render_zone_card_list_entry_name_or_icon_ptr_font_jp_base_table_080d3994 | Existing font pointer table selected by gFontJpCtx charset/size flagbits when configuring localized list names. |
| 080d3998 | EQ | 0x00008c08 | ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM | render_zone_card_list_entry_name_or_icon_zone_card_list_name_outline_glyph_param_080d3998 | ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM=0x00008c08. Packed outline glyph parameter0x8c08: palette index8, bit15 selects the expanded mask shifted(-1,-1); draw before plain foreground. |
| 080d399c | EQ | 0x00000c07 | ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM | render_zone_card_list_entry_name_or_icon_zone_card_list_name_foreground_glyph_param_080d399c | ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM=0x00000c07. Packed plain foreground glyph parameter0x0c07: palette index7, bit15 clear; draw after the outline pass. |
| 080d39e4 | EQ | 0x00008008 | CARD_DESC_RENDER_PARAM | render_zone_card_list_entry_name_or_icon_card_desc_render_param_080d39e4 | CARD_DESC_RENDER_PARAM=0x00008008. Packed glyph parameter0x8008 for centered outline with palette index8; following parameter7 draws plain foreground. |
| 080d3a24 | EQ | 0x00008c08 | ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM | render_zone_card_list_entry_name_or_icon_zone_card_list_name_outline_glyph_param_080d3a24 | ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM=0x00008c08. Packed outline glyph parameter0x8c08: palette index8, bit15 selects the expanded mask shifted(-1,-1); draw before plain foreground. |
| 080d3a28 | EQ | 0x00000c07 | ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM | render_zone_card_list_entry_name_or_icon_zone_card_list_name_foreground_glyph_param_080d3a28 | ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM=0x00000c07. Packed plain foreground glyph parameter0x0c07: palette index7, bit15 clear; draw after the outline pass. |
| 080d3a2c | REF_ADD | 0x06013c00 | zone_card_list_entry_name_obj_tiles | render_zone_card_list_entry_name_or_icon_ptr_zone_card_list_entry_name_obj_tiles_080d3a2c | List-entry name OBJ tiles at tile0x1e0. Add128*(entry_index mod5); the configured4x2 line buffer supplies32x16 pixels. |
| 080d3a6c | REF_ADD | 0x05000260 | OBJ_PALRAM_SLOT_3 | render_zone_card_list_entry_name_or_icon_ptr_obj_palram_slot_3_080d3a6c | OBJ palette bank3 base; add32*(entry_index mod5), yielding one palette bank for each cached list row. |
| 080d3a70 | REF_ADD | 0x0984e30c | card_attribute_icon_palettes | render_zone_card_list_entry_name_or_icon_ptr_card_attribute_icon_palettes_080d3a70 | Nine32B attribute palettes. Normal attribute uses(attribute-1); race0x16/0x17 selects palette indices7/8. |
| 080d3a74 | EQ | 0x000001e1 | ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE | render_zone_card_list_entry_name_or_icon_zone_card_list_entry_icon_tile_base_080d3a74 | ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE=0x000001e1. OBJ2D tile base0x1e1 for the right-hand2x2 icon; add4*(entry_index mod5). |
| 080d3a78 | REF_ADD | 0x0984de8c | card_attribute_icon_tiles | render_zone_card_list_entry_name_or_icon_ptr_card_attribute_icon_tiles_080d3a78 | Nine16x16 attribute icon tiles,128B per item. Indices7/8 also supply SPELL/TRAP icons for race0x16/0x17. |
| 080d3aac | REF_ADD | 0x05000260 | OBJ_PALRAM_SLOT_3 | render_zone_card_list_entry_name_or_icon_ptr_obj_palram_slot_3_080d3aac | OBJ palette bank3 base; add32*(entry_index mod5), yielding one palette bank for each cached list row. |
| 080d3ab0 | REF_ADD | 0x0984e30c | card_attribute_icon_palettes | render_zone_card_list_entry_name_or_icon_ptr_card_attribute_icon_palettes_080d3ab0 | Nine32B attribute palettes. Normal attribute uses(attribute-1); race0x16/0x17 selects palette indices7/8. |
| 080d3ab4 | REF_ADD | 0x06013c20 | zone_card_list_entry_icon_obj_tiles | render_zone_card_list_entry_name_or_icon_ptr_zone_card_list_entry_icon_obj_tiles_080d3ab4 | List-entry right-hand icon OBJ tiles at tile0x1e1. Add128*(entry_index mod5); copy2x2 source tiles with row stride0x400. |
| 080d3ab8 | REF_ADD | 0x0984de8c | card_attribute_icon_tiles | render_zone_card_list_entry_name_or_icon_ptr_card_attribute_icon_tiles_080d3ab8 | Nine16x16 attribute icon tiles,128B per item. Indices7/8 also supply SPELL/TRAP icons for race0x16/0x17. |
| 080d3b04 | REF_PRESERVE | 0x098169b8 | card_stats_table | render_zone_card_list_entry_name_or_icon_ptr_card_stats_table_080d3b04 | Runtime card-stats base, stride22. The dummy row is20B; subtype is runtimebase+16 and Spell/Trap subtype is+18. |
| 080d3b08 | REF_ADD | 0x05000260 | OBJ_PALRAM_SLOT_3 | render_zone_card_list_entry_name_or_icon_ptr_obj_palram_slot_3_080d3b08 | OBJ palette bank3 base; add32*(entry_index mod5), yielding one palette bank for each cached list row. |
| 080d3b0c | REF_ADD | 0x0984f3ac | CARD_FRAME_PAL_SRC_ICON_B | render_zone_card_list_entry_name_or_icon_ptr_spell_trap_subtype_icon_palette_080d3b0c | Shared32B palette for the six Spell/Trap subtype icons; preserve existing CARD_FRAME_PAL_SRC_ICON_B alias. |
| 080d3b10 | EQ | 0x000001e1 | ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE | render_zone_card_list_entry_name_or_icon_zone_card_list_entry_icon_tile_base_080d3b10 | ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE=0x000001e1. OBJ2D tile base0x1e1 for the right-hand2x2 icon; add4*(entry_index mod5). |
| 080d3b14 | REF_ADD | 0x0984f0ac | CARD_FRAME_TILE_SRC_ICON | render_zone_card_list_entry_name_or_icon_ptr_spell_trap_subtype_icon_tiles_080d3b14 | Six16x16 Spell/Trap subtype icons,128B per item, indexed by(spsub-1); spsub0 leaves the icon region clear. |
| 080d3b5c | REF_ADD | 0x05000260 | OBJ_PALRAM_SLOT_3 | render_zone_card_list_entry_name_or_icon_ptr_obj_palram_slot_3_080d3b5c | OBJ palette bank3 base; add32*(entry_index mod5), yielding one palette bank for each cached list row. |
| 080d3b60 | REF_ADD | 0x0984ee2c | CARD_FRAME_PAL_SRC_ICON_A | render_zone_card_list_entry_name_or_icon_ptr_race_icon_palettes_080d3b60 | Twenty32B monster-race palettes. Select(race-1); preserve existing CARD_FRAME_PAL_SRC_ICON_A alias. |
| 080d3b64 | REF_ADD | 0x06013c20 | zone_card_list_entry_icon_obj_tiles | render_zone_card_list_entry_name_or_icon_ptr_zone_card_list_entry_icon_obj_tiles_080d3b64 | List-entry right-hand icon OBJ tiles at tile0x1e1. Add128*(entry_index mod5); copy2x2 source tiles with row stride0x400. |
| 080d3b68 | REF_ADD | 0x0984e42c | CARD_FRAME_TILE_SRC_SPELL_B | render_zone_card_list_entry_name_or_icon_ptr_race_icon_tiles_080d3b68 | Twenty16x16 monster-race icon tiles,128B per item. Preserve the existing CARD_FRAME_TILE_SRC_SPELL_B alias. |
| 080d3b98 | REF_ADD | 0x02020160 | gDuelCtx | compare_zone_slot_visibility_pair_ptr_g_duel_ctx_080d3b98 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3bd8 | REF_ADD | 0x09832604 | card_name_sort_keys | compare_zone_slot_visibility_pair_ptr_card_name_sort_keys_080d3bd8 | Shared card-name collation keys: six u16 language columns per card ID. List and deck comparators subtract the selected keys. |
| 080d3bdc | REF_ADD | 0x02000000 | EWRAM_BASE | compare_zone_slot_visibility_pair_ptr_ewram_base_080d3bdc | EWRAM base; add GSETTINGS_OFFSET to read the language selector in gSettings. |
| 080d3be0 | EQ | 0x00006c2c | GSETTINGS_OFFSET | compare_zone_slot_visibility_pair_gsettings_offset_080d3be0 | GSETTINGS_OFFSET=0x00006c2c. Offset from EWRAM_BASE to gSettings; current consumers use its low3 bits as language ID. |
| 080d3c2c | REF_ADD | 0x02020160 | gDuelCtx | compare_zone_slot_stat_with_type_alt_ptr_g_duel_ctx_080d3c2c | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3cc8 | REF_ADD | 0x02020160 | gDuelCtx | compare_zone_slot_card_stat_pair_ptr_g_duel_ctx_080d3cc8 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3d64 | REF_ADD | 0x02020160 | gDuelCtx | compare_zone_slot_card_stat_pair_alt_ptr_g_duel_ctx_080d3d64 | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |
| 080d3e04 | REF_ADD | 0x09e4f1c4 | card_subtype_category_table | compare_zone_list_card_categories_ptr_card_subtype_category_table_080d3e04 | Shared u32 category lookup indexed by runtime card subtype. The comparator uses hidden key9 and visible table values. |
| 080d3e08 | REF_PRESERVE | 0x098169b8 | card_stats_table | compare_zone_list_card_categories_ptr_card_stats_table_080d3e08 | Runtime card-stats base, stride22. The dummy row is20B; subtype is runtimebase+16 and Spell/Trap subtype is+18. |
| 080d3e0c | REF_ADD | 0x02020160 | gDuelCtx | compare_zone_list_card_categories_ptr_g_duel_ctx_080d3e0c | Shared duel context:40-byte card records, original/filtered index arrays, packed modes/windows and auxiliary selections. |

## Two external R7 base links

| Address | Preserved DEFAULT name | Preserved ID | DATA target | ASCII EOL |
|---|---|---:|---|---|
| 080d40e4 | DAT_080d40e4 | 4611686018562474212 | zone_card_list_compare_callbacks | Comparison callback table: seven Thumb callbacks and NULL, indexed by eight-bit list style minus1. |
| 080d41e4 | DWORD_080d41e4 | 4611686018562474468 | zone_card_list_compare_callbacks | Comparison callback table: seven Thumb callbacks and NULL, indexed by eight-bit list style minus1. |

## Consumer source lines

| Word | Function | Literal-load PCs | Source lines |
|---|---|---|---|
| 080d2f28 | tick_zone_card_list_view | 080d2ef6 | 14774 |
| 080d2f2c | tick_zone_card_list_view | 080d2ef8 | 14775 |
| 080d2f30 | tick_zone_card_list_view | 080d2f00 | 14779 |
| 080d2f34 | tick_zone_card_list_view | 080d2f16 | 14790 |
| 080d2f7c | tick_zone_card_list_view | 080d2f38 | 14808 |
| 080d2f80 | tick_zone_card_list_view | 080d2f40, 080d2f6e | 14812, 14836 |
| 080d2f84 | tick_zone_card_list_view | 080d2f52 | 14822 |
| 080d2f88 | tick_zone_card_list_view | 080d2f5a | 14826 |
| 080d2fa4 | tick_zone_card_list_view | 080d2f8c | 14852 |
| 080d2fa8 | tick_zone_card_list_view | 080d2f94 | 14856 |
| 080d2fc8 | tick_zone_card_list_view | 080d2fae | 14871 |
| 080d2fec | tick_zone_card_list_view | 080d2fde | 14896 |
| 080d3008 | tick_zone_card_list_view | 080d2ffc | 14910 |
| 080d3024 | tick_zone_card_list_view | 080d3018 | 14923 |
| 080d3050 | tick_zone_card_list_view | 080d3028 | 14931 |
| 080d3054 | tick_zone_card_list_view | 080d3038 | 14939 |
| 080d3058 | tick_zone_card_list_view | 080d303a | 14940 |
| 080d3084 | tick_zone_card_list_view | 080d3060 | 14959 |
| 080d3088 | tick_zone_card_list_view | 080d3062 | 14960 |
| 080d30b8 | tick_zone_card_list_view | 080d3098 | 14990 |
| 080d30bc | tick_zone_card_list_view | 080d30aa | 14999 |
| 080d30d4 | tick_zone_card_list_view | 080d30c8 | 15016 |
| 080d3124 | tick_zone_card_list_view | 080d310c | 15052 |
| 080d3128 | tick_zone_card_list_view | 080d3114 | 15056 |
| 080d316c | tick_zone_card_list_view | 080d312c | 15068 |
| 080d3170 | tick_zone_card_list_view | 080d312e | 15069 |
| 080d3174 | tick_zone_card_list_view | 080d3136 | 15073 |
| 080d3178 | tick_zone_card_list_view | 080d314e | 15085 |
| 080d31b8 | tick_zone_card_list_view | 080d3182 | 15111 |
| 080d31bc | tick_zone_card_list_view | 080d319e | 15125 |
| 080d31c0 | tick_zone_card_list_view | 080d31a6 | 15129 |
| 080d31d8 | tick_zone_card_list_view | 080d31ce | 15151 |
| 080d31fc | tick_zone_card_list_view | 080d31dc | 15159 |
| 080d3200 | tick_zone_card_list_view | 080d31f0 | 15169 |
| 080d3240 | tick_zone_card_list_view | 080d320e | 15185 |
| 080d3244 | tick_zone_card_list_view | 080d322a | 15199 |
| 080d3280 | tick_zone_card_list_view | 080d324e | 15218 |
| 080d3284 | tick_zone_card_list_view | 080d326e | 15234 |
| 080d3288 | tick_zone_card_list_view | 080d3270 | 15235 |
| 080d328c | tick_zone_card_list_view | 080d3274 | 15237 |
| 080d32d8 | tick_zone_card_list_view | 080d3290 | 15252 |
| 080d32dc | tick_zone_card_list_view | 080d32a2 | 15261 |
| 080d32e0 | tick_zone_card_list_view | 080d32a4 | 15262 |
| 080d32e4 | tick_zone_card_list_view | 080d32ac | 15266 |
| 080d32e8 | tick_zone_card_list_view | 080d32c4 | 15278 |
| 080d3328 | tick_zone_card_list_view | 080d32f2 | 15302 |
| 080d332c | tick_zone_card_list_view | 080d3316 | 15321 |
| 080d3330 | tick_zone_card_list_view | 080d3318 | 15322 |
| 080d3334 | tick_zone_card_list_view | 080d331c | 15324 |
| 080d3350 | tick_zone_card_list_view | 080d3340 | 15343 |
| 080d3354 | tick_zone_card_list_view | 080d3342 | 15344 |
| 080d3358 | tick_zone_card_list_view | 080d3346 | 15346 |
| 080d3374 | tick_zone_card_list_view | 080d336c | 15365 |
| 080d3378 | tick_zone_card_list_view | 080d336e | 15366 |
| 080d338c | tick_zone_card_list_view | 080d337c | 15374 |
| 080d3390 | tick_zone_card_list_view | 080d337e | 15375 |
| 080d3394 | tick_zone_card_list_view | 080d3382 | 15377 |
| 080d3408 | tick_zone_card_list_view | 080d33a2 | 15395 |
| 080d340c | tick_zone_card_list_view | 080d33a4 | 15396 |
| 080d3410 | tick_zone_card_list_view | 080d33aa | 15399 |
| 080d3414 | tick_zone_card_list_view | 080d33b6 | 15406 |
| 080d3418 | tick_zone_card_list_view | 080d33d2 | 15420 |
| 080d341c | tick_zone_card_list_view | 080d33da | 15424 |
| 080d3498 | tick_zone_card_list_view | 080d3464 | 15495 |
| 080d349c | tick_zone_card_list_view | 080d346c | 15499 |
| 080d34d4 | tick_zone_card_list_view | 080d34b8 | 15539 |
| 080d3524 | tick_zone_card_list_view | 080d34e2 | 15560 |
| 080d3528 | tick_zone_card_list_view | 080d34e4 | 15561 |
| 080d352c | tick_zone_card_list_view | 080d34f6 | 15570 |
| 080d3530 | tick_zone_card_list_view | 080d3500 | 15575 |
| 080d3534 | tick_zone_card_list_view | 080d3518 | 15587 |
| 080d35a4 | tick_zone_card_list_view | 080d3538 | 15604 |
| 080d35a8 | tick_zone_card_list_view | 080d3540 | 15608 |
| 080d35ac | tick_zone_card_list_view | 080d3556 | 15621 |
| 080d35b0 | tick_zone_card_list_view | 080d356c | 15632 |
| 080d35b4 | tick_zone_card_list_view | 080d3574 | 15636 |
| 080d35b8 | tick_zone_card_list_view | 080d357c | 15640 |
| 080d3618 | tick_zone_card_list_view | 080d35e4 | 15693 |
| 080d361c | tick_zone_card_list_view | 080d35ee | 15698 |
| 080d3620 | tick_zone_card_list_view | 080d3606 | 15710 |
| 080d368c | tick_zone_card_list_view | 080d3624 | 15726 |
| 080d3690 | tick_zone_card_list_view | 080d362c | 15730 |
| 080d3694 | tick_zone_card_list_view | 080d3642 | 15742 |
| 080d3698 | tick_zone_card_list_view | 080d3654 | 15751 |
| 080d369c | tick_zone_card_list_view | 080d365c | 15755 |
| 080d36a0 | tick_zone_card_list_view | 080d3676 | 15768 |
| 080d36dc | tick_zone_card_list_view | 080d36a8 | 15794 |
| 080d36e0 | tick_zone_card_list_view | 080d36c0 | 15807 |
| 080d3730 | tick_zone_card_list_view | 080d36ec | 15828 |
| 080d3734 | tick_zone_card_list_view | 080d36fa | 15836 |
| 080d3738 | tick_zone_card_list_view | 080d36fc | 15837 |
| 080d373c | tick_zone_card_list_view | 080d3704 | 15841 |
| 080d3740 | tick_zone_card_list_view | 080d371c | 15853 |
| 080d3774 | tick_zone_card_list_view | 080d374a | 15877 |
| 080d37b8 | tick_zone_card_list_view | 080d377c | 15902 |
| 080d37bc | tick_zone_card_list_view | 080d37a6 | 15922 |
| 080d37c0 | tick_zone_card_list_view | 080d37aa | 15925 |
| 080d37dc | tick_zone_card_list_view | 080d37cc | 15944 |
| 080d3808 | tick_zone_card_list_view | 080d37e4 | 15958 |
| 080d3868 | render_zone_card_list_entry_name_or_icon | 080d383c | 16014 |
| 080d386c | render_zone_card_list_entry_name_or_icon | 080d383e | 16015 |
| 080d3870 | render_zone_card_list_entry_name_or_icon | 080d3846 | 16019 |
| 080d38dc | render_zone_card_list_entry_name_or_icon | 080d38ae | 16072 |
| 080d38e0 | render_zone_card_list_entry_name_or_icon | 080d38be | 16079 |
| 080d3988 | render_zone_card_list_entry_name_or_icon | 080d38f0 | 16109 |
| 080d398c | render_zone_card_list_entry_name_or_icon | 080d38f2 | 16110 |
| 080d3990 | render_zone_card_list_entry_name_or_icon | 080d3910 | 16123 |
| 080d3994 | render_zone_card_list_entry_name_or_icon | 080d392c | 16137 |
| 080d3998 | render_zone_card_list_entry_name_or_icon | 080d396a | 16168 |
| 080d399c | render_zone_card_list_entry_name_or_icon | 080d3976 | 16173 |
| 080d39e4 | render_zone_card_list_entry_name_or_icon | 080d39bc | 16207 |
| 080d3a24 | render_zone_card_list_entry_name_or_icon | 080d39f2 | 16233 |
| 080d3a28 | render_zone_card_list_entry_name_or_icon | 080d39fe | 16238 |
| 080d3a2c | render_zone_card_list_entry_name_or_icon | 080d3a18 | 16250 |
| 080d3a6c | render_zone_card_list_entry_name_or_icon | 080d3a46 | 16273 |
| 080d3a70 | render_zone_card_list_entry_name_or_icon | 080d3a4e | 16277 |
| 080d3a74 | render_zone_card_list_entry_name_or_icon | 080d3a58 | 16281 |
| 080d3a78 | render_zone_card_list_entry_name_or_icon | 080d3a62 | 16286 |
| 080d3aac | render_zone_card_list_entry_name_or_icon | 080d3a88 | 16305 |
| 080d3ab0 | render_zone_card_list_entry_name_or_icon | 080d3a90 | 16309 |
| 080d3ab4 | render_zone_card_list_entry_name_or_icon | 080d3a9c | 16314 |
| 080d3ab8 | render_zone_card_list_entry_name_or_icon | 080d3aa2 | 16317 |
| 080d3b04 | render_zone_card_list_entry_name_or_icon | 080d3aca | 16338 |
| 080d3b08 | render_zone_card_list_entry_name_or_icon | 080d3ade | 16348 |
| 080d3b0c | render_zone_card_list_entry_name_or_icon | 080d3ae2 | 16350 |
| 080d3b10 | render_zone_card_list_entry_name_or_icon | 080d3aea | 16353 |
| 080d3b14 | render_zone_card_list_entry_name_or_icon | 080d3af6 | 16359 |
| 080d3b5c | render_zone_card_list_entry_name_or_icon | 080d3b24 | 16382 |
| 080d3b60 | render_zone_card_list_entry_name_or_icon | 080d3b2c | 16386 |
| 080d3b64 | render_zone_card_list_entry_name_or_icon | 080d3b38 | 16391 |
| 080d3b68 | render_zone_card_list_entry_name_or_icon | 080d3b3e | 16394 |
| 080d3b98 | compare_zone_slot_visibility_pair | 080d3b76 | 16425 |
| 080d3bd8 | compare_zone_slot_visibility_pair | 080d3ba6 | 16448 |
| 080d3bdc | compare_zone_slot_visibility_pair | 080d3bae | 16452 |
| 080d3be0 | compare_zone_slot_visibility_pair | 080d3bb0 | 16453 |
| 080d3c2c | compare_zone_slot_stat_with_type_alt | 080d3c10 | 16506 |
| 080d3cc8 | compare_zone_slot_card_stat_pair | 080d3cac | 16592 |
| 080d3d64 | compare_zone_slot_card_stat_pair_alt | 080d3d48 | 16678 |
| 080d3e04 | compare_zone_list_card_categories | 080d3de0 | 16762 |
| 080d3e08 | compare_zone_list_card_categories | 080d3de4 | 16764 |
| 080d3e0c | compare_zone_list_card_categories | 080d3dea | 16767 |
