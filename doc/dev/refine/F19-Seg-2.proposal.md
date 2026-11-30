# Refine Proposal: F19-Seg-2 [080e02c8..080e1310)

本文件记录完整静态语义提案。当前真实 Before 为 root-f19-seg2-full-before-manifest-v1.json (fcfcb0a6...)。本版 P/FS 已绑定独立 full-scope PASS；语义仍待独立C1-C13审查，不授予模型、Program、Source 或保存执行。

## 段测绘

- 范围4168B；23既有 Function；154 word；106 DEFAULT、2 ANALYSIS、46无primary；raw/incbin/.byte块0。
- 逐字节重构3502 code +616 word +50 zero =4168B，ROM全span吻合；25个既有2B零padding完整KEEP。
- 124条直接CALL/39unique callees；新增完整观察仅EF370/F5148及EF388池，Root actual getter现已725Fn/4511word/49772slot/907target/71825Props/Tiny72728rows。

| Entry | Current | Proposed | Native body bytes |
|---|---|---|---|
| 080e02c8 | advance_pack_card_list_cursor | resolve_password_card_and_dp_cost | 340 |
| 080e0448 | tick_pack_slot_overlay_anim_frame | tick_password_digit_row_blink | 78 |
| 080e049c | create_pack_purchase_text_overlay | create_password_invalid_message_overlay | 88 |
| 080e0510 | tick_pack_overlay_animation_step | tick_password_invalid_message_overlay | 164 |
| 080e05c4 | tick_pack_card_select_cover_hide_step | tick_password_return_action_hide | 60 |
| 080e0604 | tick_pack_card_list_step | tick_password_card_preview | 52 |
| 080e063c | tick_pack_cover_scroll_anim | tick_password_card_preview_scale_restore | 146 |
| 080e06d8 | tick_pack_blend_fadeout_step | tick_password_card_preview_fade_from_white | 112 |
| 080e0758 | create_pack_purchase_confirm_overlay | create_password_status_message_overlay | 210 |
| 080e0858 | tick_pack_confirm_overlay_step | tick_password_status_message_dismissal | 66 |
| 080e08a4 | create_pack_purchase_result_overlay | create_password_purchase_prompt_overlay | 114 |
| 080e0938 | tick_pack_result_overlay_step | tick_password_purchase_prompt_reveal | 60 |
| 080e097c | tick_pack_card_select_overlay_init_step | tick_password_purchase_choice_input | 362 |
| 080e0af8 | tick_pack_card_select_anim_overlay_step | tick_password_purchase_choice_motion | 64 |
| 080e0b3c | tick_pack_card_list_scene_step | tick_password_card_details_transition | 212 |
| 080e0c58 | tick_pack_cover_fadein_blend | tick_password_card_preview_hide | 202 |
| 080e0d40 | tick_pack_reveal_card_name_step | tick_password_card_acquisition | 396 |
| 080e0f08 | tick_pack_name_reveal_anim | tick_password_acquired_message_dismissal | 152 |
| 080e0fa8 | set_pack_page_result_cancel | set_password_page_result_cancel | 10 |
| 080e0fb8 | dispatch_pack_card_select_substep | dispatch_password_entry_substep | 44 |
| 080e0fec | get_standard_challenge_count | get_standard_challenge_count | 4 |
| 080e0ff0 | find_standard_challenge_index | find_standard_challenge_index | 42 |
| 080e1020 | check_standard_challenge_unlock_condition | check_standard_challenge_unlock_condition | 524 |

## 数据块分类和结构化zero保护

无待分类raw块，不新增R4/carve/section5_1。以下是既有结构化padding，Main/Tiny每byte实际undefined/unowned/symbol0/ref0，全部在真实Function body_ranges外；全25模块branch/LDR/ADR解码无入目标。raw/odd扫描保留6处物理数值命中，均处于module24的既有opaque incbin，不把它们称作已证真实入口，也不写成全ROM0引用。

| Span | Size | Proposed |
|---|---:|---|
| 080e0316..080e0318 | 2 | Whole current state/source KEEP |
| 080e039a..080e039c | 2 | Whole current state/source KEEP |
| 080e041e..080e0420 | 2 | Whole current state/source KEEP |
| 080e0442..080e0444 | 2 | Whole current state/source KEEP |
| 080e049a..080e049c | 2 | Whole current state/source KEEP |
| 080e0532..080e0534 | 2 | Whole current state/source KEEP |
| 080e05be..080e05c0 | 2 | Whole current state/source KEEP |
| 080e06ce..080e06d0 | 2 | Whole current state/source KEEP |
| 080e07be..080e07c0 | 2 | Whole current state/source KEEP |
| 080e089a..080e089c | 2 | Whole current state/source KEEP |
| 080e0916..080e0918 | 2 | Whole current state/source KEEP |
| 080e0af6..080e0af8 | 2 | Whole current state/source KEEP |
| 080e0b5a..080e0b5c | 2 | Whole current state/source KEEP |
| 080e0b96..080e0b98 | 2 | Whole current state/source KEEP |
| 080e0c02..080e0c04 | 2 | Whole current state/source KEEP |
| 080e0c4e..080e0c50 | 2 | Whole current state/source KEEP |
| 080e0d22..080e0d24 | 2 | Whole current state/source KEEP |
| 080e0fb2..080e0fb4 | 2 | Whole current state/source KEEP |
| 080e0ffa..080e0ffc | 2 | Whole current state/source KEEP |
| 080e1036..080e1038 | 2 | Whole current state/source KEEP |
| 080e1186..080e1188 | 2 | Whole current state/source KEEP |
| 080e11a2..080e11a4 | 2 | Whole current state/source KEEP |
| 080e11be..080e11c0 | 2 | Whole current state/source KEEP |
| 080e11da..080e11dc | 2 | Whole current state/source KEEP |
| 080e11f6..080e11f8 | 2 | Whole current state/source KEEP |

完整扫描/源块locator见source-rom-and-zero-refscan-partial-v1和zero-source-context-addendum-v1。

## 符号化计划 R1/R2/R3

32EQ全部before无equate/ref，均新slot binding；对象15新建/3复用。20新DATA、102REF_PRESERVE；106源DEFAULT及2目标DEFAULT转USER，无EMPTY、新DEFAULT、Function创建或Native类型动作。48跳转表cell保持2 ANALYSIS+46无primary的完整bag，even值不加1。

### EQ_SLOTS

| Slot | Value | Constant | Global object | Slot USER label |
|---|---|---|---|---|
| 080e039c | 0000012b | PASSWORD_CARD_SCAN_LAST_ITERATION | NEW | password_card_scan_last_iteration_080e039c |
| 080e04f8 | 0000138a | PASSWORD_INVALID_STRING_ID | NEW | password_invalid_string_id_080e04f8 |
| 080e0504 | 00006c2c | GSETTINGS_OFFSET | REUSE | password_gsettings_offset_080e0504 |
| 080e050c | 0014001e | PASSWORD_MESSAGE_OVERLAY_PACKED_XY | NEW | password_message_overlay_packed_xy_080e050c |
| 080e05c0 | fffffbff | DISPCNT_BG2_CLEAR_MASK_U32 | NEW | password_dispcnt_bg2_clear_mask_u32_080e05c0 |
| 080e0738 | 00003f84 | PASSWORD_BG2_WHITE_BLEND_CONTROL | NEW | password_bg2_white_blend_control_080e0738 |
| 080e07c4 | 0000138a | PASSWORD_INVALID_STRING_ID | NEW | password_invalid_string_id_080e07c4 |
| 080e07d0 | 00006c2c | GSETTINGS_OFFSET | REUSE | password_gsettings_offset_080e07d0 |
| 080e07d8 | 0000138b | PASSWORD_ALREADY_USED_STRING_ID | NEW | password_already_used_string_id_080e07d8 |
| 080e0848 | 0000138d | PASSWORD_INSUFFICIENT_DP_STRING_ID | NEW | password_insufficient_dp_string_id_080e0848 |
| 080e0850 | 0014001e | PASSWORD_MESSAGE_OVERLAY_PACKED_XY | NEW | password_message_overlay_packed_xy_080e0850 |
| 080e091c | 0000138c | PASSWORD_PURCHASE_PROMPT_STRING_ID | NEW | password_purchase_prompt_string_id_080e091c |
| 080e0928 | 00006c2c | GSETTINGS_OFFSET | REUSE | password_gsettings_offset_080e0928 |
| 080e0934 | 0014001e | PASSWORD_MESSAGE_OVERLAY_PACKED_XY | NEW | password_message_overlay_packed_xy_080e0934 |
| 080e0c08 | ffffc000 | PASSWORD_CARD_PREVIEW_BG2_X_INITIAL | NEW | password_card_preview_bg2_x_initial_080e0c08 |
| 080e0c50 | 00001701 | PASSWORD_CARD_PREVIEW_DISPLAY_CONTROL | NEW | password_card_preview_display_control_080e0c50 |
| 080e0d30 | 00001b44 | PASSWORD_CARD_PREVIEW_BLEND_CONTROL | NEW | password_card_preview_blend_control_080e0d30 |
| 080e0d38 | fffffbff | DISPCNT_BG2_CLEAR_MASK_U32 | NEW | password_dispcnt_bg2_clear_mask_u32_080e0d38 |
| 080e0d3c | 00003f3f | PACK_ALL_LAYER_BLEND_CONTROL | REUSE | password_pack_all_layer_blend_control_080e0d3c |
| 080e0ed8 | 00001b44 | PASSWORD_CARD_PREVIEW_BLEND_CONTROL | NEW | password_card_preview_blend_control_080e0ed8 |
| 080e0ee0 | fffffbff | DISPCNT_BG2_CLEAR_MASK_U32 | NEW | password_dispcnt_bg2_clear_mask_u32_080e0ee0 |
| 080e0ee4 | 00003f3f | PACK_ALL_LAYER_BLEND_CONTROL | REUSE | password_pack_all_layer_blend_control_080e0ee4 |
| 080e0eec | 00006c32 | CARD_INVENTORY_DP_BALANCE_OFF | NEW | password_card_inventory_dp_balance_off_080e0eec |
| 080e0ef4 | 0000138e | PASSWORD_ACQUIRED_CARD_STRING_ID | NEW | password_acquired_card_string_id_080e0ef4 |
| 080e0efc | 00006c26 | CARD_INVENTORY_SETTINGS_OFF | NEW | password_card_inventory_settings_off_080e0efc |
| 080e0f04 | 0014001e | PASSWORD_MESSAGE_OVERLAY_PACKED_XY | NEW | password_message_overlay_packed_xy_080e0f04 |
| 080e1038 | ffffb1e0 | STANDARD_CHALLENGE_ID_TO_SWITCH_INDEX_DELTA | NEW | standard_challenge_id_to_switch_index_delta_080e1038 |
| 080e118c | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | REUSE | standard_challenge_pack_unlock_counter_ewram_off_080e118c |
| 080e11a8 | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | REUSE | standard_challenge_pack_unlock_counter_ewram_off_080e11a8 |
| 080e11c4 | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | REUSE | standard_challenge_pack_unlock_counter_ewram_off_080e11c4 |
| 080e11e0 | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | REUSE | standard_challenge_pack_unlock_counter_ewram_off_080e11e0 |
| 080e11fc | 00006e34 | PACK_UNLOCK_COUNTER_EWRAM_OFF | REUSE | standard_challenge_pack_unlock_counter_ewram_off_080e11fc |

### REF_SLOTS and RENAME_SLOTS

| Slot | Value | Ref action | Source primary | GAS expression candidate | Slot label |
|---|---|---|---|---|---|
| 080e0318 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0318 |
| 080e031c | 095b7cca | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | card_catalog_last_id_u16 | password_card_id_limit_ptr_080e031c |
| 080e03a0 | 095b7cca | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | card_catalog_last_id_u16 | password_card_id_limit_ptr_080e03a0 |
| 080e03a4 | 02006c38 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | gMoneyDp | password_dp_balance_ptr_080e03a4 |
| 080e03a8 | 09cedfa4 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | password_card_dp_cost_table | password_dp_cost_table_ptr_080e03a8 |
| 080e0410 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0410 |
| 080e0420 | 095b7cca | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | card_catalog_last_id_u16 | password_card_id_limit_ptr_080e0420 |
| 080e0444 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0444 |
| 080e047c | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e047c |
| 080e04f4 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e04f4 |
| 080e04fc | 08000f40 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_pointer_table | password_text_pointer_table_080e04fc |
| 080e0500 | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | password_ewram_base_080e0500 |
| 080e0508 | 09db9c10 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_ja | password_text_data_base_080e0508 |
| 080e0534 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0534 |
| 080e0538 | 03000040 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | gPrng | password_input_context_ptr_080e0538 |
| 080e0600 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0600 |
| 080e0638 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0638 |
| 080e06d0 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e06d0 |
| 080e06d4 | 04000028 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BG2X | password_bg2_x_register_080e06d4 |
| 080e0730 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0730 |
| 080e0734 | 04000050 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BLDCNT | password_blend_control_register_080e0734 |
| 080e073c | 04000054 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BLDY | password_brightness_register_080e073c |
| 080e07c0 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e07c0 |
| 080e07c8 | 08000f40 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_pointer_table | password_text_pointer_table_080e07c8 |
| 080e07cc | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | password_ewram_base_080e07cc |
| 080e07d4 | 09db9c10 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_ja | password_text_data_base_080e07d4 |
| 080e084c | 02035eb0 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | password_message_text_buffer | password_message_buffer_080e084c |
| 080e0854 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0854 |
| 080e089c | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e089c |
| 080e08a0 | 03000040 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | gPrng | password_input_context_ptr_080e08a0 |
| 080e0918 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0918 |
| 080e0920 | 08000f40 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_pointer_table | password_text_pointer_table_080e0920 |
| 080e0924 | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | password_ewram_base_080e0924 |
| 080e092c | 09db9c10 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_ja | password_text_data_base_080e092c |
| 080e0930 | 02035eb0 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | password_message_text_buffer | password_message_buffer_080e0930 |
| 080e0974 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0974 |
| 080e0978 | 03000040 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | gPrng | password_input_context_ptr_080e0978 |
| 080e09b8 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e09b8 |
| 080e09bc | 03000040 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | gPrng | password_input_context_ptr_080e09bc |
| 080e0ab4 | 03000040 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | gPrng | password_input_context_ptr_080e0ab4 |
| 080e0ab8 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0ab8 |
| 080e0b38 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0b38 |
| 080e0b5c | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0b5c |
| 080e0b60 | 080e0b64 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | switchD_080e0b58__switchdataD_080e0b64 | password_card_details_switch_base_080e0b60 |
| 080e0b64 | 080e0b7c | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e0b58__caseD_0 | KEEP |
| 080e0b68 | 080e0b88 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e0b58__caseD_1 | KEEP |
| 080e0b6c | 080e0ba0 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e0b58__caseD_2 | KEEP |
| 080e0b70 | 080e0bb2 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e0b58__caseD_3 | KEEP |
| 080e0b74 | 080e0bbc | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e0b58__caseD_4 | KEEP |
| 080e0b78 | 080e0c14 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e0b58__caseD_5 | KEEP |
| 080e0b98 | 02035fb0 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_scene_obj_list_buffer | password_card_info_obj_list_080e0b98 |
| 080e0b9c | 0200af20 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | gFsDecompBuf | password_card_info_work_buffer_080e0b9c |
| 080e0c04 | 04000028 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BG2X | password_bg2_x_register_080e0c04 |
| 080e0c0c | 0400002c | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BG2Y | password_bg2_y_register_080e0c0c |
| 080e0c10 | 0200af20 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | gFsDecompBuf | password_card_info_work_buffer_080e0c10 |
| 080e0c54 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0c54 |
| 080e0d24 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0d24 |
| 080e0d28 | 04000028 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BG2X | password_bg2_x_register_080e0d28 |
| 080e0d2c | 04000050 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BLDCNT | password_blend_control_register_080e0d2c |
| 080e0d34 | 04000052 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BLDALPHA | password_blend_alpha_register_080e0d34 |
| 080e0ecc | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0ecc |
| 080e0ed0 | 04000028 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BG2X | password_bg2_x_register_080e0ed0 |
| 080e0ed4 | 04000050 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BLDCNT | password_blend_control_register_080e0ed4 |
| 080e0edc | 04000052 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | BLDALPHA | password_blend_alpha_register_080e0edc |
| 080e0ee8 | 02000006 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | player_card_inventory_base | password_card_inventory_base_080e0ee8 |
| 080e0ef0 | 02035eb0 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | password_message_text_buffer | password_message_buffer_080e0ef0 |
| 080e0ef8 | 08000f40 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_pointer_table | password_text_pointer_table_080e0ef8 |
| 080e0f00 | 09db9c10 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | game_str_ja | password_text_data_base_080e0f00 |
| 080e0fa0 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0fa0 |
| 080e0fa4 | 03000040 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | gPrng | password_input_context_ptr_080e0fa4 |
| 080e0fb4 | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0fb4 |
| 080e0fdc | 03005850 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | pack_ui_state | password_ui_state_base_080e0fdc |
| 080e0fe0 | 09e495f4 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | password_entry_step_callbacks | password_callback_table_080e0fe0 |
| 080e0ffc | 09e5e620 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | standard_challenge_record_array | standard_challenge_record_array_080e0ffc |
| 080e103c | 080e1040 | REF_PRESERVE | REPLACE_EXISTING_DEFAULT_WITH_USER | switchD_080e1034__switchdataD_080e1040 | standard_challenge_unlock_switch_base_080e103c |
| 080e1040 | 080e11ac | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e20 | KEEP |
| 080e1044 | 080e1200 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e21 | KEEP |
| 080e1048 | 080e10e8 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e22 | KEEP |
| 080e104c | 080e1190 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e23 | KEEP |
| 080e1050 | 080e1144 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e24 | KEEP |
| 080e1054 | 080e1174 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e25 | KEEP |
| 080e1058 | 080e1240 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e26 | KEEP |
| 080e105c | 080e1154 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e27 | KEEP |
| 080e1060 | 080e10e8 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e22 | KEEP |
| 080e1064 | 080e1280 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e29 | KEEP |
| 080e1068 | 080e10e8 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e22 | KEEP |
| 080e106c | 080e1144 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e24 | KEEP |
| 080e1070 | 080e11c8 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e2c | KEEP |
| 080e1074 | 080e10e8 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e22 | KEEP |
| 080e1078 | 080e10ec | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e2e | KEEP |
| 080e107c | 080e1308 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e2f | KEEP |
| 080e1080 | 080e10e8 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e22 | KEEP |
| 080e1084 | 080e1114 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e31 | KEEP |
| 080e1088 | 080e10fc | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e32 | KEEP |
| 080e108c | 080e1144 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e24 | KEEP |
| 080e1090 | 080e10ec | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e2e | KEEP |
| 080e1094 | 080e10fc | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e32 | KEEP |
| 080e1098 | 080e1280 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e29 | KEEP |
| 080e109c | 080e1220 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e37 | KEEP |
| 080e10a0 | 080e11e4 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e38 | KEEP |
| 080e10a4 | 080e10ec | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e2e | KEEP |
| 080e10a8 | 080e12a0 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e3a | KEEP |
| 080e10ac | 080e1154 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e27 | KEEP |
| 080e10b0 | 080e1220 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e37 | KEEP |
| 080e10b4 | 080e1200 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e21 | KEEP |
| 080e10b8 | 080e1154 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e27 | KEEP |
| 080e10bc | 080e1164 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e3f | KEEP |
| 080e10c0 | 080e12c0 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e40 | KEEP |
| 080e10c4 | 080e1220 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e37 | KEEP |
| 080e10c8 | 080e110c | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e42 | KEEP |
| 080e10cc | 080e1200 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e21 | KEEP |
| 080e10d0 | 080e12ec | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e44 | KEEP |
| 080e10d4 | 080e12e0 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e45 | KEEP |
| 080e10d8 | 080e1260 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e46 | KEEP |
| 080e10dc | 080e1124 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e47 | KEEP |
| 080e10e0 | 080e1134 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e48 | KEEP |
| 080e10e4 | 080e12f8 | REF_PRESERVE | KEEP_COMPLETE_EXISTING_SYMBOL_BAG | switchD_080e1034__caseD_4e49 | KEEP |
| 080e1188 | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | standard_challenge_ewram_base_080e1188 |
| 080e11a4 | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | standard_challenge_ewram_base_080e11a4 |
| 080e11c0 | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | standard_challenge_ewram_base_080e11c0 |
| 080e11dc | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | standard_challenge_ewram_base_080e11dc |
| 080e11f8 | 02000000 | REF_ADD | REPLACE_EXISTING_DEFAULT_WITH_USER | EWRAM_BASE | standard_challenge_ewram_base_080e11f8 |

各槽完整before/effective_before、target wrapper、consumer PC/源行和ASCII EOL在words-constants-targets-partial-v3.json逐行给出。两个base源0B60/103C的DEFAULT按批准目录转USER；其目标switchdata ANALYSIS身份、even值、原dtype和refsFrom=[]保持。48case源2ANALYSIS+46无primary及现有DATA边核心保持；50现有ANALYSIS-label源码表达式与old79地址完全不重叠，不改exporter whitelist。新numeric pins数量须Root实际AST再判。

### New target labels

- 09cedfa4 -> password_card_dp_cost_table: u32 card-ID-indexed DP prices used by resolve_password_card_and_dp_cost; preserve existing DWORD4 and incoming reference core.
- 02035eb0 -> password_message_text_buffer: Shared work buffer for the three observed password-message formatters; preserve undefined data status and all PARAM reference cores.
对108个被替换primary及全部84620 named symbols作完整substring依赖扫描，除108自身外没有PTR/派生命名依赖；base+1/+2/+3现有身份0。26条现有source_primary typed metadata投影含03A4->gMoneyDp；两新target没有typedPointer出边入边，所有incoming reference core和各原dtype保持，完整target行在target-global-name-closure-partial-v1。

## FUNC_RENAME / PLATE R5

20个owned误名修正；3个challenge函数名保持。前19个Fn+1各保真实DEFAULT ID/namespace/flags，仅派生name/qualified_name随Fn名更新；dispatcher080e0fb9实际匿名，不造符号。Native ABI、return、parameters、signature_source、body与context保持；prototype中仅批准的Function name token同步。

### 080e02c8 resolve_password_card_and_dp_cost

```text
Search up to300 candidate card IDs per call, comparing get_card_passcode_hash(ID) with packed UI+20 and storing a match at UI+24. After the scan passes the catalog end, resolve u32 UI+28 from the DP-cost table (zero for either sentinel ID), set UI+26 bit1 when the cost exceeds gMoneyDp, and choose substep11 for a sentinel or15 for a card. Return1 on resolution, otherwise advance the candidate at UI+2C and return0. Caller inputs are ignored.
```

### 080e0448 tick_password_digit_row_blink

```text
Advance u16 UI+10C and compare it with UI+10E. When elapsed reaches or exceeds the target, clear both counts, call render_password_digit_row_overlay(2), choose substep12 and return1. Otherwise draw that row overlay only when the signed remainder of elapsed/12 is greater than5, then return0. Caller inputs are ignored.
```

### 080e049c create_password_invalid_message_overlay

```text
Create the localized invalid-password message138A at X30/Y20, clear UI+140 bit4 and draw render_password_digit_row_overlay(2). Set the u16 substep at UI+4 to13 and return1. Text lookup uses game_str_id_to_row and the current low3 language bits. Caller inputs are ignored.
```

### 080e0510 tick_password_invalid_message_overlay

```text
Determine the overlay trigger from u16(*(gPrng+1D0)+1C), UI+140 bit4 and key bit0. For state4, clear bit4, set UI+10C/UI+10E=30, disable DISPCNT BG2 and select substep14. Always advance the overlay with the computed trigger and call render_password_digit_row_overlay(2). Return1 for the state4 branch, otherwise0.
```

### 080e05c4 tick_password_return_action_hide

```text
Decrement u16 UI+10C and call render_password_return_action_oam(1). When the count reaches0, clear UI+10C/UI+10E, choose substep2 and return1. Always call render_password_digits_and_side_overlays(2); return0 while the count remains nonzero. Caller inputs are ignored.
```

### 080e0604 tick_password_card_preview

```text
Call render_card_preview_step for the u16 card ID at UI+24. If its result is exactly1, set UI+10C and UI+10E to20 and UI+4 to16. Always call render_password_digits_and_side_overlays(2), then return the preview-helper result. The UI+24 field supplies a card ID, not a pointer to a card list.
```

### 080e063c tick_password_card_preview_scale_restore

```text
Enable DISPCNT BG2, decrement UI+10C and recompute the BG2 affine origin/matrix from remaining and UI+10E. Call render_password_digits_and_side_overlays(2). At zero, set both counts to60, call sync_state_and_init_sprite(13), select substep17 and return1; otherwise return0. Caller inputs are ignored.
```

### 080e06d8 tick_password_card_preview_fade_from_white

```text
Decrement u16 UI+10C and write BLDY=remaining*16/UI+10E with BLDCNT=3F84: BG2 brightness-increase fades from white as the coefficient falls to0. At zero, clear both counts and choose substep18 when either low status bit at UI+26 is set, otherwise20. Always draw render_password_digits_and_side_overlays(2). Return1 at zero and0 otherwise; caller inputs are ignored.
```

### 080e0758 create_password_status_message_overlay

```text
Create a status overlay at X30/Y20: default138A reports an invalid password, UI+26 bit0 selects138B for an already-used password, or bit1 alone expands138D with u32 UI+28 for insufficient DP. Clear UI+140 bit4, draw render_password_digits_and_side_overlays(2), set substep19 and return1. Caller inputs are ignored.
```

### 080e0858 tick_password_status_message_dismissal

```text
On key bit0 from u16(gPrng+148), clear UI+140 bit4, select substep25 and set the completion result to1. Always call tick_overlay_animation_step(0) and render_password_digits_and_side_overlays(2). Return0 without that key; caller inputs are ignored.
```

### 080e08a4 create_password_purchase_prompt_overlay

```text
Expand localized purchase prompt138C with the u32 DP cost at UI+28 into the password message buffer, then create the overlay at X30/Y20. Clear UI+140 bit4, draw render_password_digits_and_side_overlays(2), select substep21 and return1. Caller inputs are ignored.
```

### 080e0938 tick_password_purchase_prompt_reveal

```text
Read u16(*(gPrng+1D0)+1C). For value2, set the UI+44 record fields+0/+2/+10 to0/3/3, choose substep22 and report1. Always call tick_overlay_animation_step(0) and render_password_digits_and_side_overlays(2). Return0 for other values; caller inputs are ignored.
```

### 080e097c tick_password_purchase_choice_input

```text
Handle A/B and directional keys using the selection at UI+44, updating its motion fields and substep UI+4. Advance the text overlay, then draw render_password_digits_and_side_overlays(2), render_password_selection_focus_oam(1) and the YES/NO/DETAIL action OAM at priority1. Return whether a transition began. Caller inputs are ignored.
```

### 080e0af8 tick_password_purchase_choice_motion

```text
Call tick_pack_slot_anim_frame; when it returns1, choose substep22 and report1. Always advance the text overlay with0, then draw render_password_digits_and_side_overlays(2), render_password_selection_focus_oam(1) and YES/NO/DETAIL action OAM at priority1. Return0 while the motion helper is incomplete; caller inputs are ignored.
```

### 080e0b3c tick_password_card_details_transition

```text
Dispatch the u16 UI+0C state through six existing even Thumb MOV-PC case targets. Fade to the card-info page for UI+24, tick that page, rebuild the password display, then run render_card_preview_step and initialize the BG2 text overlay. The return path writes DISPCNT=1701 and advances its blend; at completion clear UI+0C and set substep20. Draw the text overlay and password OAM on the preview/return paths. Return1 only when that return transition completes; otherwise0.
```

### 080e0c58 tick_password_card_preview_hide

```text
When UI+136 is nonzero, update BG2 affine values and BLDCNT/BLDALPHA from its15-frame interpolation. Call tick_overlay_animation_step(1). On completion, disable BG2, write BLDCNT=3F3F/BLDALPHA=10, set the UI+44 record to5/1/1, set UI+10C/UI+10E=30 and choose substep14. Always call render_password_digits_and_side_overlays(2); return the completion flag.
```

### 080e0d40 tick_password_card_acquisition

```text
Animate BG2 scale/blend using the UI+10C countdown. If UI+140 bit4 is clear when the count reaches0, disable BG2, mark the UI+24 card as password-acquired, add1 to its inventory count, subtract UI+28 DP and refresh the checksum and DP display. Expand acquired-card template138E with its localized name, create the overlay and choose substep27. Advance the overlay with trigger1 when latched, clear the latch only on result1, and always draw password OAM. Return the acquisition completion flag.
```

### 080e0f08 tick_password_acquired_message_dismissal

```text
Latch key bit0 into UI+140 bit4 and pass that trigger to tick_overlay_animation_step. On completion, clear UI+44 fields+0/+2/+10, the UI+30 cursor index and all eight entered digits, set UI+10C/UI+10E=30, select substep14 and return1. Always call render_password_digits_and_side_overlays(2); otherwise return0. Caller inputs are ignored.
```

### 080e0fa8 set_password_page_result_cancel

```text
Store3 to the u16 page-result field at pack_ui_state+6 and return1. No caller inputs are consumed; no other state is written. The fixed password-entry callback table uses this leaf as its cancel/terminal result step.
```

### 080e0fb8 dispatch_password_entry_substep

```text
Dispatch the u16 substep at UI+4 through the fixed30callback table at09E495F4, using index*4. Return1 for a NULL pointer. Otherwise invoke the callback and increment UI+4 when its result is nonzero; return0. The table base is loaded from literal080E0FE0 and is not stored into UI+4. No index clamp is performed.
```

### 080e0fec get_standard_challenge_count

```text
Return41, the number of12-byte records in standard_challenge_record_array. No caller inputs or memory writes. This is a record count, distinct from the42 logical challenge codes handled by check_standard_challenge_unlock_condition.
```

### 080e0ff0 find_standard_challenge_index

```text
Search the41 records of standard_challenge_record_array in order, comparing each first u16 field with the full r0 input value. Advance by12 bytes per record. Return its zero-based index on equality, or signed-1 when no record matches. No input truncation and no memory writes.
```

### 080e1020 check_standard_challenge_unlock_condition

```text
Apply u32 delta-20000 to the input challenge code and dispatch indices0..41 through42 existing even Thumb MOV-PC targets; reject all other indices. Cases test the EWRAM+6E34 counter, victory counts by mode, clear counts over the puzzle range, or the total challenge-clear count against their fixed thresholds. The shared always/never cases return1/0; every threshold comparison returns a Boolean unlock result. Native ABI and all case labels/values remain unchanged.
```

## Constants C5

全constants/*.inc实际解析6896定义，未解析0；Native2783个global equates。

- PASSWORD_CARD_SCAN_LAST_ITERATION =0x0000012b (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Search-loop retry index299; <=299 permits at most300 candidate checks in one call. 同值旧名: ZONE_SCORE_THRESHOLD_299.
- PASSWORD_INVALID_STRING_ID =0x0000138a (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Logical message138A: incorrect password or card unavailable in this game; English master row1068. 同值旧名: VALKYRION_THE_MAGNA_WARRIOR_CID.
- PASSWORD_ALREADY_USED_STRING_ID =0x0000138b (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Logical message138B: this password was already used; English master row1069. 同值旧名: none.
- PASSWORD_PURCHASE_PROMPT_STRING_ID =0x0000138c (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Logical format138C asks whether to pay the interpolated DP cost; English master row1070. 同值旧名: VORSE_RAIDER_CID.
- PASSWORD_INSUFFICIENT_DP_STRING_ID =0x0000138d (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Logical format138D reports insufficient DP; English master row1071. 同值旧名: RING_OF_DESTRUCTION_CID.
- PASSWORD_ACQUIRED_CARD_STRING_ID =0x0000138e (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Unexpanded localized format138E embeds a card name with percent-s; English master row1072. 同值旧名: AQUA_CHORUS_CID.
- PASSWORD_CARD_PREVIEW_DISPLAY_CONTROL =0x00001701 (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): DISPCNT1701: mode1, BG0/BG1/BG2 and OBJ enabled. 同值旧名: BLACK_TYRANNO_CID.
- PASSWORD_CARD_PREVIEW_BLEND_CONTROL =0x00001b44 (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): BLDCNT1B44: BG2 first target, alpha mode, BG0/BG1/BG3/OBJ second targets. 同值旧名: none.
- PACK_ALL_LAYER_BLEND_CONTROL =0x00003f3f (REUSE_EXISTING_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Reuse BLDCNT3F3F: all first/second target flags, effect mode0; same register/value/domain as the approved existing preset. 同值旧名: PACK_ALL_LAYER_BLEND_CONTROL, CARD_PREVIEW_ART_PIXEL_PAIR_MASK, PACK_SCROLL_WINDOW_IN_FLAGS.
- PASSWORD_BG2_WHITE_BLEND_CONTROL =0x00003f84 (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): BLDCNT3F84: BG2 first target and brightness-increase effect; BLDY remaining*16/total decreases from white. 同值旧名: none.
- CARD_INVENTORY_SETTINGS_OFF =0x00006c26 (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Relative offset from player_card_inventory_base02000006 to gSettings02006C2C; do not confuse with EWRAM-relative6C2C. 同值旧名: none.
- GSETTINGS_OFFSET =0x00006c2c (REUSE_EXISTING_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Reuse the existing EWRAM-relative gSettings byte offset; only its low3 language bits are consumed. 同值旧名: GSETTINGS_OFFSET.
- CARD_INVENTORY_DP_BALANCE_OFF =0x00006c32 (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Relative offset from player_card_inventory_base02000006 to gMoneyDp02006C38; the acquisition subtracts its DP cost there. 同值旧名: none.
- PACK_UNLOCK_COUNTER_EWRAM_OFF =0x00006e34 (REUSE_EXISTING_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Reuse the exact same saved u16 counter at EWRAM+6E34 already used by the pack-unlock summary; these cases compare that physical field against thresholds. 同值旧名: PACK_UNLOCK_COUNTER_EWRAM_OFF.
- PASSWORD_MESSAGE_OVERLAY_PACKED_XY =0x0014001e (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Packed text-overlay position: low16 X30, high16 Y20. 同值旧名: none.
- STANDARD_CHALLENGE_ID_TO_SWITCH_INDEX_DELTA =0xffffb1e0 (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Unsigned32 delta-20000 converts logical challenge IDs20000..20041 to switch indices0..41; out-of-range values return0. 同值旧名: none.
- PASSWORD_CARD_PREVIEW_BG2_X_INITIAL =0xffffc000 (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Signed BG2X fixed-point initial coordinate-64 pixels (-16384 in8 fractional bits); this is not a text-attribute mask. 同值旧名: TEXT_OVERLAY_TILE_ATTRIBUTE_CLEAR_MASK.
- DISPCNT_BG2_CLEAR_MASK_U32 =0xfffffbff (CREATE_GLOBAL_EQUATE_AND_ADD_NEW_SLOT_BINDING): Full32-bit mask clearing DISPCNT bit10 (BG2); the equal OAM attribute mask has a different hardware-field domain. 同值旧名: OAM_SPRITE_ATTR_CLR_BIT10.

138A..138E必须按ROM logical-ID remap及English master rows1068..1072解释为invalid/already-used/pay-DP/insufficient-DP/acquired-card，不复用同值卡片CID。299是scan retry index，不复用score阈值；FFFFC000是BG2X固定点坐标，不复用text attribute mask；FFFFFBFF是DISPCNT bit10清位，不复用OAM属性域。3F3F/6C2C/6E34有相同物理字段/语义的现有名可复用，15新numeric+2address GNU预计17定义。

## R6 Consumer evidence

- asm19 PC E02DE..E0432: packed password UI+20 vs card hash，UI+2C候选scan，UI+24匹配cardID，UI+28 DP cost，UI+26 bit1余额不足；E03B8/E03BC按cardID*4读09CEDFA4。high。
- asm21 PC EF370..EF388: u16 cardID到card_passcode_table，再调用xor_with_lcg_rand@EF35C；不外段改名。high。
- asm19 E04A0/E0766/E079C/E07E4/E08AE/E0E44实际logical IDs，asm21 game_str_id_to_row@F4E18二分remap；English原文为上述password业务。high。
- asm19 E059C..E05A2、E0646..E0652、E0CDA..E0CE4、E0DF6..E0E00: DISPCNT bit10=BG2，保其它位；非OBJ。E0708/E070C: BLDCNT3F84/BLDY表示白色brightness-increase。high。
- asm19 E0E12..E0E38和asm21 F9054..F90A6: 02000006+2*cardID的库存flag/low4 count，扣02006C38余额；E0E46..E0E86格式138E嵌入卡名。callee旧名里的OAM/puzzle不当作业务证据。high。
- asm19 E0B4A..E0C44: u16 UI+0C与5比较后6-case even MOV-PC，不截低3bit；E1022..E130E: u32 logical-code delta、42case，41record getter另计。high。

## R7 / Source-only propagation

新carve0；现有148manual word/62halfword及其Native类型/符号/引用核心保持，仅20个callback Function token按批准rename传播，旧 +1/顺序/全部ROM值不变。

| Address | Before | After |
|---|---|---|
| 09e495b0 | dispatch_pack_card_select_substep+1 | dispatch_password_entry_substep+1 |
| 09e49620 | advance_pack_card_list_cursor+1 | resolve_password_card_and_dp_cost+1 |
| 09e49624 | tick_pack_slot_overlay_anim_frame+1 | tick_password_digit_row_blink+1 |
| 09e49628 | create_pack_purchase_text_overlay+1 | create_password_invalid_message_overlay+1 |
| 09e4962c | tick_pack_overlay_animation_step+1 | tick_password_invalid_message_overlay+1 |
| 09e49630 | tick_pack_card_select_cover_hide_step+1 | tick_password_return_action_hide+1 |
| 09e49634 | tick_pack_card_list_step+1 | tick_password_card_preview+1 |
| 09e49638 | tick_pack_cover_scroll_anim+1 | tick_password_card_preview_scale_restore+1 |
| 09e4963c | tick_pack_blend_fadeout_step+1 | tick_password_card_preview_fade_from_white+1 |
| 09e49640 | create_pack_purchase_confirm_overlay+1 | create_password_status_message_overlay+1 |
| 09e49644 | tick_pack_confirm_overlay_step+1 | tick_password_status_message_dismissal+1 |
| 09e49648 | create_pack_purchase_result_overlay+1 | create_password_purchase_prompt_overlay+1 |
| 09e4964c | tick_pack_result_overlay_step+1 | tick_password_purchase_prompt_reveal+1 |
| 09e49650 | tick_pack_card_select_overlay_init_step+1 | tick_password_purchase_choice_input+1 |
| 09e49654 | tick_pack_card_select_anim_overlay_step+1 | tick_password_purchase_choice_motion+1 |
| 09e49658 | tick_pack_card_list_scene_step+1 | tick_password_card_details_transition+1 |
| 09e4965c | tick_pack_cover_fadein_blend+1 | tick_password_card_preview_hide+1 |
| 09e49660 | tick_pack_reveal_card_name_step+1 | tick_password_card_acquisition+1 |
| 09e49664 | tick_pack_name_reveal_anim+1 | tick_password_acquired_message_dismissal+1 |
| 09e49668 | set_pack_page_result_cancel+1 | set_password_page_result_cancel+1 |

standard_challenge_record_array的既有USER base/492B labeled incbin保持；未证明的record其它field不补类型，不扩本段外carve。源码扫描25模块只asm19的20DEF+1COMMENT；89实际build include+623生产text中asm19/rom/registry命中，exporters0；历史eval plate.txt不改。registry实际17REPLACE+6APPEND，2128->2134；20 CSV/TXT name-only，3nameKEEP的PLATE另计。现有489pin prefix/79ANA/CAMP2/OPP1及LF-only/duplicate4保护。

## R8 / R9 / pending gates

未新增图形形状/调色板断言；继续继承Seg1已实际目视的十进制glyph和UI parts。两新target是DP价格表和消息缓冲，语义来自实际消费者，不按图形命名。
本提案没有执行Ghidra/Program/模型/formatter/build/Git。Root后续独立语义、实际全AST SourcePlan和真实ROM byte-identical门禁必需；不预授实现/保存。E1@09CEBF64->09CED65C整体KEEP。R5-DDDD4 OPEN与positive-reference backlog1保留，不回改。

## 求助

当前无低置信度语义决策；完整Scope独审已通过，本提案等待独立语义终审。

## Executor Report: F19-Seg-2
- EQ=32 REF_ADD=20 REF_PRESERVE=102 SOURCE_RENAME=106 FUNC_RENAME=20 PLATE=23.
- carve=0 disasm=0 new_section5_1=0 structured_zero_KEEP=25/50B.
- New constants/labels:15 numeric+2 address;108 USER replacements;19 same-ID odd display updates.
- Canonical proposal materialized by Root; this semantic proposal is not an implementation/save approval receipt.
