# Refine Slots: F18-Seg-9

日期: 2026-11-28

78 word：原77与R4新literal DDE18。2 ANALYSIS/9匿名switch源保身份，四池的原始None与实际结构DEFAULT分栏；67源码USER不包含15目标USER。

| 槽 | ROM值 | 动作 | 表达式 | 新源名/保留 | 消费者 |
|---|---|---|---|---|---|
| 080dd5fc | 0x03000040 | REF_PRESERVE | gPrng | overlay_animation_prng_base_080dd5fc | asm/18_pack_card_info.s:15575 @080dd5e8 |
| 080dd614 | 0x080dd618 | REF_ADD | switchD_080dd610__switchdataD_080dd618 | overlay_animation_switch_table_ptr_080dd614 | asm/18_pack_card_info.s:15594 @080dd60a |
| 080dd618 | 0x080dd62c | REF_PRESERVE | switchD_080dd610__caseD_0 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd618 |
| 080dd61c | 0x080dd658 | REF_PRESERVE | switchD_080dd610__caseD_1 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd61c |
| 080dd620 | 0x080dd678 | REF_PRESERVE | switchD_080dd610__caseD_2 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd620 |
| 080dd624 | 0x080dd6d0 | REF_PRESERVE | switchD_080dd610__caseD_3 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd624 |
| 080dd628 | 0x080dd702 | REF_PRESERVE | switchD_080dd610__caseD_4 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd628 |
| 080dd830 | 0x09e49558 | REF_PRESERVE | obj_shape_size_flags_by_log2_tile_dims | overlay_tiled_shape_size_matrix_ptr_080dd830 | asm/18_pack_card_info.s:15877 @080dd810 |
| 080dd834 | 0x0000ffff | EQ | OAM_SHAPE_SIZE_UNSUPPORTED | overlay_tiled_unsupported_shape_080dd834 | asm/18_pack_card_info.s:15879 @080dd814 |
| 080dd8b0 | 0x09e49558 | REF_PRESERVE | obj_shape_size_flags_by_log2_tile_dims | overlay_tiled_shape_size_flags_ptr_080dd8b0 | asm/18_pack_card_info.s:15914 @080dd854 |
| 080dda0c | 0x080dda10 | REF_ADD | switchD_080dda08__switchdataD_080dda10 | hsv_rgb_sector_switch_table_ptr_080dda0c | asm/18_pack_card_info.s:16147 @080dda02 |
| 080dda10 | 0x080dda28 | REF_PRESERVE | switchD_080dda08__caseD_0 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda10 |
| 080dda14 | 0x080dda30 | REF_PRESERVE | switchD_080dda08__caseD_1 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda14 |
| 080dda18 | 0x080dda38 | REF_PRESERVE | switchD_080dda08__caseD_2 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda18 |
| 080dda1c | 0x080dda40 | REF_PRESERVE | switchD_080dda08__caseD_3 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda1c |
| 080dda20 | 0x080dda48 | REF_PRESERVE | switchD_080dda08__caseD_4 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda20 |
| 080dda24 | 0x080dda50 | REF_PRESERVE | switchD_080dda08__caseD_5 | KEEP_ANALYSIS_OR_NONE | No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda24 |
| 080ddca4 | 0x03000040 | REF_PRESERVE | gPrng | pack_page_sequence_prng_base_080ddca4 | asm/18_pack_card_info.s:16448 @080ddbfc; asm/18_pack_card_info.s:16466 @080ddc20 |
| 080ddca8 | 0xffffc03f | EQ | GPRNG_STEP_CTR_MASK | pack_page_index_clear_mask_080ddca8 | asm/18_pack_card_info.s:16486 @080ddc4a |
| 080ddcac | 0xffc03fff | EQ | NAME_INPUT_PAGE_STATE_CLEAR | pack_page_companion_state_clear_mask_080ddcac | asm/18_pack_card_info.s:16492 @080ddc56 |
| 080ddcb0 | 0x00000206 | EQ | GPRNG_PACK_PAGE_HIGH_U16_OFFSET | pack_page_high_halfword_offset_080ddcb0 | asm/18_pack_card_info.s:16495 @080ddc5c |
| 080ddcb4 | 0x00000207 | EQ | GPRNG_PACK_PAGE_HIGH_U8_OFFSET | pack_page_high_byte_offset_080ddcb4 | asm/18_pack_card_info.s:16500 @080ddc66 |
| 080ddcb8 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_page_ui_state_base_080ddcb8 | asm/18_pack_card_info.s:16514 @080ddc82 |
| 080ddd08 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_scene_init_ui_state_base_080ddd08 | asm/18_pack_card_info.s:16563 @080ddcc6 |
| 080ddd0c | 0x02035fb0 | REF_ADD | pack_scene_obj_list_buffer | pack_scene_obj_list_buffer_ptr_080ddd0c | asm/18_pack_card_info.s:16568 @080ddcd2 |
| 080ddd10 | 0x0200af20 | REF_ADD | gFsDecompBuf | pack_scene_ewram_context_ptr_080ddd10 | asm/18_pack_card_info.s:16571 @080ddcdc |
| 080ddd14 | 0x03000040 | REF_PRESERVE | gPrng | pack_scene_init_prng_base_080ddd14 | asm/18_pack_card_info.s:16573 @080ddce2 |
| 080ddd18 | 0x00001001 | EQ | PACK_SCENE_STATE_174_INITIAL_VALUE | pack_scene_state_174_initial_value_080ddd18 | asm/18_pack_card_info.s:16578 @080ddcec |
| 080ddd38 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_list_entry_ui_state_base_080ddd38 | asm/18_pack_card_info.s:16606 @080ddd1e |
| 080ddd58 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_shop_entry_ui_state_base_080ddd58 | asm/18_pack_card_info.s:16624 @080ddd3e |
| 080ddd8c | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_page_dispatch_ui_state_base_080ddd8c | asm/18_pack_card_info.s:16646 @080ddd5e |
| 080ddd90 | 0x09e495a8 | REF_PRESERVE | pack_page_state_callbacks | pack_page_dispatch_callbacks_ptr_080ddd90 | asm/18_pack_card_info.s:16647 @080ddd60 |
| 080dddc0 | 0x09e49578 | REF_ADD | pack_scene_entry_page_callbacks | pack_scene_entry_callbacks_ptr_080dddc0 | asm/18_pack_card_info.s:16701 @080dddb6 |
| 080dddd0 | 0x09e49588 | REF_ADD | pack_list_entry_page_callbacks | pack_list_entry_callbacks_ptr_080dddd0 | asm/18_pack_card_info.s:16709 @080dddc6 |
| 080ddde0 | 0x09e49598 | REF_ADD | pack_shop_entry_page_callbacks | pack_shop_entry_callbacks_ptr_080ddde0 | asm/18_pack_card_info.s:16717 @080dddd6 |
| 080dde18 | 0x03005850 | REF_ADD | pack_ui_state | pack_exchange_display_state_ptr_dde18 | ROM/captured actual Instruction @080dddf2 |
| 080ddeb4 | 0x04000008 | REF_PRESERVE | BG0CNT | pack_exchange_text_bg0_control_ptr_ddeb4 | Captured restored literal LDR @080dde22 |
| 080ddeb8 | 0x02006ed0 | REF_ADD | gFontJpCtx | pack_exchange_text_font_context_ptr_ddeb8 | Captured restored literal LDR @080dde32 |
| 080ddebc | 0x09e5f854 | REF_PRESERVE | font_jp_base_table | pack_exchange_text_font_table_ptr_ddebc | Captured restored literal LDR @080dde4e |
| 080ddec0 | 0x00000107 | EQ | PACK_TEXT_FOREGROUND_PARAM | pack_exchange_text_foreground_param_080ddec0 | asm/18_pack_card_info.s:16732 @080dde64 |
| 080ddec4 | 0x09e5e618 | REF_ADD | pack_exchange_get_pack_text_ptr | pack_exchange_get_pack_text_ptr_080ddec4 | asm/18_pack_card_info.s:16733 @080dde66 |
| 080ddec8 | 0x09e5e61c | REF_ADD | pack_exchange_password_text_ptr | pack_exchange_password_text_ptr_080ddec8 | asm/18_pack_card_info.s:16739 @080dde74 |
| 080ddecc | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | pack_exchange_text_bg_map_base_080ddecc | asm/18_pack_card_info.s:16749 @080dde8c |
| 080dded0 | 0x000003ff | EQ | PACK_BANNER_LAST_HALFWORD_INDEX | pack_exchange_bg_map_last_halfword_index_080dded0 | asm/18_pack_card_info.s:16751 @080dde90 |
| 080dded4 | 0x09ccd290 | REF_ADD | name_o_palette_data | pack_exchange_bg_palette_source_080dded4 | asm/18_pack_card_info.s:16760 @080ddea0 |
| 080ddf34 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_exchange_input_ui_state_base_080ddf34 | asm/18_pack_card_info.s:16818 @080ddefa |
| 080ddf38 | 0x03000040 | REF_PRESERVE | gPrng | pack_exchange_direction_keys_base_080ddf38 | asm/18_pack_card_info.s:16822 @080ddf02 |
| 080ddf6c | 0x03000040 | REF_PRESERVE | gPrng | pack_exchange_completion_keys_base_080ddf6c | asm/18_pack_card_info.s:16863 @080ddf4c |
| 080ddfc0 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_exchange_result_ui_state_base_080ddfc0 | asm/18_pack_card_info.s:16925 @080ddfa2 |
| 080ddffc | 0x09e495d8 | REF_ADD | pack_exchange_page_callbacks | pack_exchange_substep_callbacks_ptr_080ddffc | asm/18_pack_card_info.s:16965 @080ddfda |
| 080de000 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_exchange_substep_ui_state_base_080de000 | asm/18_pack_card_info.s:16966 @080ddfdc |
| 080de054 | 0x05000200 | REF_ADD | OBJ_PALRAM_BASE | pack_slot_obj_palette_base_080de054 | asm/18_pack_card_info.s:17022 @080de02e |
| 080de058 | 0x09cebf30 | REF_ADD | pack_slot_obj_palette_resource_ptrs | pack_slot_obj_palette_resource_ptrs_080de058 | asm/18_pack_card_info.s:17024 @080de032 |
| 080de05c | 0x05000202 | REF_ADD | obj_palram_color1_base | pack_slot_obj_palette_color1_base_080de05c | asm/18_pack_card_info.s:17030 @080de040 |
| 080de060 | 0x09ccd292 | REF_ADD | name_o_palette_data+2 | pack_slot_text_palette_colors_source_080de060 | asm/18_pack_card_info.s:17032 @080de044 |
| 080de154 | 0x0091008f | EQ | PACK_SELECTION_TYPE2_CURSOR_XY | pack_selection_type2_cursor_xy_080de154 | asm/18_pack_card_info.s:17243 @080de150 |
| 080de1c4 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_selection_motion_ui_state_base_080de1c4 | asm/18_pack_card_info.s:17261 @080de16a |
| 080de224 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_selection_tick_ui_state_base_080de224 | asm/18_pack_card_info.s:17315 @080de1ca |
| 080de228 | 0x03000040 | REF_PRESERVE | gPrng | pack_selection_input_keys_base_080de228 | asm/18_pack_card_info.s:17319 @080de1d2 |
| 080de278 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_row_motion_ui_state_base_080de278 | asm/18_pack_card_info.s:17379 @080de236 |
| 080de2a4 | 0x09ceb930 | REF_ADD | pack_scene_bg_tiles_resource_ptr | pack_scene_bg_tiles_resource_ptr_080de2a4 | asm/18_pack_card_info.s:17429 @080de27e |
| 080de2a8 | 0x06004020 | REF_ADD | vram_bg_tile_base_04020 | pack_scene_bg_tiles_destination_080de2a8 | asm/18_pack_card_info.s:17431 @080de282 |
| 080de2ac | 0x09ceb938 | REF_ADD | pack_scene_bg_map_resource_ptr | pack_scene_bg_map_resource_ptr_080de2ac | asm/18_pack_card_info.s:17433 @080de288 |
| 080de2b0 | 0x0600e000 | REF_ADD | BG_SCREENBLOCK_28_BASE | pack_scene_bg_map_destination_080de2b0 | asm/18_pack_card_info.s:17435 @080de28c |
| 080de2b4 | 0x050001c0 | REF_ADD | BG_PALRAM_SLOT14_BASE | pack_scene_bg_palette_destination_080de2b4 | asm/18_pack_card_info.s:17437 @080de292 |
| 080de2b8 | 0x09ceb934 | REF_ADD | pack_scene_bg_palette_resource_ptr | pack_scene_bg_palette_resource_ptr_080de2b8 | asm/18_pack_card_info.s:17438 @080de294 |
| 080de3b8 | 0x03005850 | REF_PRESERVE | pack_ui_state | pack_dp_balance_ui_state_base_080de3b8 | asm/18_pack_card_info.s:17476 @080de2c4 |
| 080de3bc | 0x02000000 | REF_ADD | EWRAM_BASE | pack_dp_balance_ewram_base_080de3bc | asm/18_pack_card_info.s:17477 @080de2c6 |
| 080de3c0 | 0x00006c38 | EQ | MONEY_DP_EWRAM_OFFSET | pack_dp_balance_money_offset_080de3c0 | asm/18_pack_card_info.s:17479 @080de2ca |
| 080de3c4 | 0x05f5e0ff | EQ | PACK_DP_DISPLAY_MAX | pack_dp_balance_display_max_080de3c4 | asm/18_pack_card_info.s:17482 @080de2d0 |
| 080de3c8 | 0x0600f8e8 | REF_ADD | vram_bg_map_base_0f8e8 | pack_dp_balance_bg_map_cells_080de3c8 | asm/18_pack_card_info.s:17496 @080de2ea |
| 080de3cc | 0x02006ed0 | REF_ADD | gFontJpCtx | pack_dp_balance_font_ctx_base_080de3cc | asm/18_pack_card_info.s:17498 @080de2ee |
| 080de3d0 | 0x09e5f854 | REF_PRESERVE | font_jp_base_table | pack_dp_balance_font_table_base_080de3d0 | asm/18_pack_card_info.s:17514 @080de30e |
| 080de3d4 | 0x00008008 | EQ | CARD_DESC_RENDER_PARAM | pack_dp_balance_first_pass_text_param_080de3d4 | asm/18_pack_card_info.s:17524 @080de324 |
| 080de3d8 | 0x0000138f | EQ | GAME_STR_DP_SUFFIX_ID | pack_dp_balance_suffix_string_id_080de3d8 | asm/18_pack_card_info.s:17535 @080de33e |
| 080de3dc | 0x08000f40 | REF_PRESERVE | game_str_pointer_table | pack_dp_balance_string_pointer_table_080de3dc | asm/18_pack_card_info.s:17537 @080de344 |
| 080de3e0 | 0x00006c2c | EQ | GSETTINGS_OFFSET | pack_dp_balance_settings_offset_080de3e0 | asm/18_pack_card_info.s:17543 @080de350 |
| 080de3e4 | 0x09db9c10 | REF_PRESERVE | game_str_ja | pack_dp_balance_game_strings_base_080de3e4 | asm/18_pack_card_info.s:17552 @080de362 |

## ASCII EOL / R6 / 两阶段前态

### 080dd5fc

```text
gPrng base; active overlay pointer is at+1D0.
```

证据: asm/18_pack_card_info.s:15575 @080dd5e8. 置信度high. 原始primary: PTR_gPrng_080dd5fc; R4 effective primary: PTR_gPrng_080dd5fc. 完整原始与有效前态及target wrapper见primitive.

### 080dd614

```text
Even MOV-PC dispatch table for overlay steps0..4; preserve ANALYSIS table/case namespace and values.
```

证据: asm/18_pack_card_info.s:15594 @080dd60a. 置信度high. 原始primary: DAT_080dd614; R4 effective primary: DAT_080dd614. 完整原始与有效前态及target wrapper见primitive.

### 080dd618

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd618. 置信度high. 原始primary: switchdataD_080dd618; R4 effective primary: switchdataD_080dd618. 完整原始与有效前态及target wrapper见primitive.

### 080dd61c

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd61c. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dd620

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd620. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dd624

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd624. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dd628

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dd628. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dd830

```text
Shared OAM shape/size flags matrix; index(height_exp<<2)+width_exp.
```

证据: asm/18_pack_card_info.s:15877 @080dd810. 置信度high. 原始primary: DAT_080dd830; R4 effective primary: DAT_080dd830. 完整原始与有效前态及target wrapper见primitive.

### 080dd834

```text
Unsupported OAM shape/size sentinel; reduce chunk dimensions before emitting an entry.
```

证据: asm/18_pack_card_info.s:15879 @080dd814. 置信度high. 原始primary: DAT_080dd834; R4 effective primary: DAT_080dd834. 完整原始与有效前态及target wrapper见primitive.

### 080dd8b0

```text
Shared matrix supplying packed attr0/attr1 shape and size flags.
```

证据: asm/18_pack_card_info.s:15914 @080dd854. 置信度high. 原始primary: DAT_080dd8b0; R4 effective primary: DAT_080dd8b0. 完整原始与有效前态及target wrapper见primitive.

### 080dda0c

```text
Even MOV-PC dispatch table for HSV sectors0..5; no Thumb+1 values.
```

证据: asm/18_pack_card_info.s:16147 @080dda02. 置信度high. 原始primary: DAT_080dda0c; R4 effective primary: DAT_080dda0c. 完整原始与有效前态及target wrapper见primitive.

### 080dda10

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda10. 置信度high. 原始primary: switchdataD_080dda10; R4 effective primary: switchdataD_080dda10. 完整原始与有效前态及target wrapper见primitive.

### 080dda14

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda14. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dda18

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda18. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dda1c

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda1c. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dda20

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda20. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080dda24

```text
Existing even Thumb MOV-PC case address; preserve ANALYSIS case label/value/namespace and anonymous source identity.
```

证据: No literal-LDR consumer in source inventory; complete switch/control-flow reference evidence in primitive @080dda24. 置信度high. 原始primary: actual None; R4 effective primary: actual None. 完整原始与有效前态及target wrapper见primitive.

### 080ddca4

```text
gPrng base; page callback index is(u16 at+204 >>6)&255.
```

证据: asm/18_pack_card_info.s:16448 @080ddbfc; asm/18_pack_card_info.s:16466 @080ddc20. 置信度high. 原始primary: PTR_gPrng_080ddca4; R4 effective primary: PTR_gPrng_080ddca4. 完整原始与有效前态及target wrapper见primitive.

### 080ddca8

```text
Clear counter bits13:6 before inserting the incremented8bit page-sequence index.
```

证据: asm/18_pack_card_info.s:16486 @080ddc4a. 置信度high. 原始primary: DAT_080ddca8; R4 effective primary: DAT_080ddca8. 完整原始与有效前态及target wrapper见primitive.

### 080ddcac

```text
Clear bits21:14 of packed u32 at gPrng+204 after a callback completes.
```

证据: asm/18_pack_card_info.s:16492 @080ddc56. 置信度high. 原始primary: DAT_080ddcac; R4 effective primary: DAT_080ddcac. 完整原始与有效前态及target wrapper见primitive.

### 080ddcb0

```text
Offset206 from gPrng; clear bits13:6 in the packed state high halfword.
```

证据: asm/18_pack_card_info.s:16495 @080ddc5c. 置信度high. 原始primary: DAT_080ddcb0; R4 effective primary: DAT_080ddcb0. 完整原始与有效前态及target wrapper见primitive.

### 080ddcb4

```text
Offset207 from gPrng; clear its high2 bits after a completed callback.
```

证据: asm/18_pack_card_info.s:16500 @080ddc66. 置信度high. 原始primary: DAT_080ddcb4; R4 effective primary: DAT_080ddcb4. 完整原始与有效前态及target wrapper见primitive.

### 080ddcb8

```text
UI state base; completed page callbacks clear UI+8 bit1.
```

证据: asm/18_pack_card_info.s:16514 @080ddc82. 置信度high. 原始primary: DAT_080ddcb8; R4 effective primary: DAT_080ddcb8. 完整原始与有效前态及target wrapper见primitive.

### 080ddd08

```text
Clear exactly0x728 bytes at this UI base; initialize scene page fields.
```

证据: asm/18_pack_card_info.s:16563 @080ddcc6. 置信度high. 原始primary: DAT_080ddd08; R4 effective primary: DAT_080ddd08. 完整原始与有效前态及target wrapper见primitive.

### 080ddd0c

```text
Existing OBJ-list EWRAM buffer supplied to reset_display_and_obj_vram.
```

证据: asm/18_pack_card_info.s:16568 @080ddcd2. 置信度high. 原始primary: DAT_080ddd0c; R4 effective primary: DAT_080ddd0c. 完整原始与有效前态及target wrapper见primitive.

### 080ddd10

```text
Existing shared EWRAM context supplied to store_ewram_ctx_ptr_and_clear_mode_flags.
```

证据: asm/18_pack_card_info.s:16571 @080ddcdc. 置信度high. 原始primary: DAT_080ddd10; R4 effective primary: DAT_080ddd10. 完整原始与有效前态及target wrapper见primitive.

### 080ddd14

```text
gPrng base; write initialization value1001 to its u16 field+174.
```

证据: asm/18_pack_card_info.s:16573 @080ddce2. 置信度high. 原始primary: PTR_gPrng_080ddd14; R4 effective primary: PTR_gPrng_080ddd14. 完整原始与有效前态及target wrapper见primitive.

### 080ddd18

```text
Initial u16 value for gPrng+174; the helper also clears UI page/substep fields.
```

证据: asm/18_pack_card_info.s:16578 @080ddcec. 置信度high. 原始primary: DAT_080ddd18; R4 effective primary: DAT_080ddd18. 完整原始与有效前态及target wrapper见primitive.

### 080ddd38

```text
Entry callback writes UI+2=1 and sets UI+8 bit1.
```

证据: asm/18_pack_card_info.s:16606 @080ddd1e. 置信度high. 原始primary: DAT_080ddd38; R4 effective primary: DAT_080ddd38. 完整原始与有效前态及target wrapper见primitive.

### 080ddd58

```text
Entry callback writes UI+2=2 and sets UI+8 bit1.
```

证据: asm/18_pack_card_info.s:16624 @080ddd3e. 置信度high. 原始primary: DAT_080ddd58; R4 effective primary: DAT_080ddd58. 完整原始与有效前态及target wrapper见primitive.

### 080ddd8c

```text
UI+2 selects a page callback; UI+4 is reset on a result exactly1.
```

证据: asm/18_pack_card_info.s:16646 @080ddd5e. 置信度high. 原始primary: DAT_080ddd8c; R4 effective primary: DAT_080ddd8c. 完整原始与有效前态及target wrapper见primitive.

### 080ddd90

```text
Existing three-page-callback-plus-NULL table; no new carve or cell types here.
```

证据: asm/18_pack_card_info.s:16647 @080ddd60. 置信度high. 原始primary: DAT_080ddd90; R4 effective primary: DAT_080ddd90. 完整原始与有效前态及target wrapper见primitive.

### 080dddc0

```text
Fixed page sequence: full scene init, page dispatcher, constant1 leaf, NULL.
```

证据: asm/18_pack_card_info.s:16701 @080dddb6. 置信度high. 原始primary: DWORD_080dddc0; R4 effective primary: DWORD_080dddc0. 完整原始与有效前态及target wrapper见primitive.

### 080dddd0

```text
Fixed page sequence: entry-state1 initializer, page dispatcher, constant1 leaf, NULL.
```

证据: asm/18_pack_card_info.s:16709 @080dddc6. 置信度high. 原始primary: DWORD_080dddd0; R4 effective primary: DWORD_080dddd0. 完整原始与有效前态及target wrapper见primitive.

### 080ddde0

```text
Fixed page sequence: entry-state2 initializer, page dispatcher, constant1 leaf, NULL.
```

证据: asm/18_pack_card_info.s:16717 @080dddd6. 置信度high. 原始primary: DWORD_080ddde0; R4 effective primary: DWORD_080ddde0. 完整原始与有效前态及target wrapper见primitive.

### 080dde18

```text
Pack exchange display state base pack_ui_state; the consumer adds0C before clearing8 bytes.
```

证据: ROM/captured actual Instruction @080dddf2. 置信度high. 原始primary: actual None; R4 effective primary: DWORD_080dde18. 完整原始与有效前态及target wrapper见primitive.

### 080ddeb4

```text
BG0CNT destination for the exchange text screen; the consumer writes1C00.
```

证据: Captured restored literal LDR @080dde22. 置信度high. 原始primary: actual None; R4 effective primary: PTR_BG0CNT_080ddeb4. 完整原始与有效前态及target wrapper见primitive.

### 080ddeb8

```text
Existing gFontJpCtx context for exchange text rendering; update mode/flag bytes before drawing.
```

证据: Captured restored literal LDR @080dde32. 置信度high. 原始primary: actual None; R4 effective primary: DAT_080ddeb8. 完整原始与有效前态及target wrapper见primitive.

### 080ddebc

```text
Existing font_jp_base_table used by exchange text rendering.
```

证据: Captured restored literal LDR @080dde4e. 置信度high. 原始primary: actual None; R4 effective primary: PTR_font_jp_base_table_080ddebc. 完整原始与有效前态及target wrapper见primitive.

### 080ddec0

```text
JP glyph foreground parameter for Get Pack and Password at(32,16)/(32,32).
```

证据: asm/18_pack_card_info.s:16732 @080dde64. 置信度high. 原始primary: DAT_080ddec0; R4 effective primary: DAT_080ddec0. 完整原始与有效前态及target wrapper见primitive.

### 080ddec4

```text
Address of one pointer word, then dereference to raw ASCII Get Pack.
```

证据: asm/18_pack_card_info.s:16733 @080dde66. 置信度high. 原始primary: DAT_080ddec4; R4 effective primary: DAT_080ddec4. 完整原始与有效前态及target wrapper见primitive.

### 080ddec8

```text
Address of one pointer word, then dereference to raw ASCII Password.
```

证据: asm/18_pack_card_info.s:16739 @080dde74. 置信度high. 原始primary: DAT_080ddec8; R4 effective primary: DAT_080ddec8. 完整原始与有效前态及target wrapper见primitive.

### 080ddecc

```text
BG screenblock28; fill1024 sequential tile indices after writing text tiles.
```

证据: asm/18_pack_card_info.s:16749 @080dde8c. 置信度high. 原始primary: DAT_080ddecc; R4 effective primary: DAT_080ddecc. 完整原始与有效前态及target wrapper见primitive.

### 080dded0

```text
Last inclusive map-entry index1023; not an OAM tile-name mask at this site.
```

证据: asm/18_pack_card_info.s:16751 @080dde90. 置信度high. 原始primary: DAT_080dded0; R4 effective primary: DAT_080dded0. 完整原始与有效前态及target wrapper见primitive.

### 080dded4

```text
Existing name_o palette: copy32 bytes to BG PALRAM.
```

证据: asm/18_pack_card_info.s:16760 @080ddea0. 置信度high. 原始primary: DAT_080dded4; R4 effective primary: DAT_080dded4. 完整原始与有效前态及target wrapper见primitive.

### 080ddf34

```text
UI+0E selection and UI+10 cancel flag; keys80/40 choose down/up.
```

证据: asm/18_pack_card_info.s:16818 @080ddefa. 置信度high. 原始primary: DAT_080ddf34; R4 effective primary: DAT_080ddf34. 完整原始与有效前态及target wrapper见primitive.

### 080ddf38

```text
gPrng+148 repeated keys: bit80 selects1, bit40 selects0.
```

证据: asm/18_pack_card_info.s:16822 @080ddf02. 置信度high. 原始primary: PTR_gPrng_080ddf38; R4 effective primary: PTR_gPrng_080ddf38. 完整原始与有效前态及target wrapper见primitive.

### 080ddf6c

```text
gPrng+148: A bit1 completes; otherwise B bit2 sets cancel and completes.
```

证据: asm/18_pack_card_info.s:16863 @080ddf4c. 置信度high. 原始primary: PTR_gPrng_080ddf6c; R4 effective primary: PTR_gPrng_080ddf6c. 完整原始与有效前态及target wrapper见primitive.

### 080ddfc0

```text
UI+6 gets result1/2 from selection or3 on cancel; other selections leave it unchanged.
```

证据: asm/18_pack_card_info.s:16925 @080ddfa2. 置信度high. 原始primary: DAT_080ddfc0; R4 effective primary: DAT_080ddfc0. 完整原始与有效前态及target wrapper见primitive.

### 080ddffc

```text
Six existing callback pointers plus NULL, indexed by u16 UI+4 without clamping.
```

证据: asm/18_pack_card_info.s:16965 @080ddfda. 置信度high. 原始primary: DAT_080ddffc; R4 effective primary: DAT_080ddffc. 完整原始与有效前态及target wrapper见primitive.

### 080de000

```text
UI+4 increments after any nonzero callback result; NULL returns sequence complete.
```

证据: asm/18_pack_card_info.s:16966 @080ddfdc. 置信度high. 原始primary: DAT_080de000; R4 effective primary: DAT_080de000. 完整原始与有效前态及target wrapper见primitive.

### 080de054

```text
OBJ PALRAM base; selected source slot0..2 maps to palette bank1..3.
```

证据: asm/18_pack_card_info.s:17022 @080de02e. 置信度high. 原始primary: DAT_080de054; R4 effective primary: DAT_080de054. 完整原始与有效前态及target wrapper见primitive.

### 080de058

```text
Three ROM palette pointers indexed by clamped slot0..2.
```

证据: asm/18_pack_card_info.s:17024 @080de032. 置信度high. 原始primary: DAT_080de058; R4 effective primary: DAT_080de058. 完整原始与有效前态及target wrapper见primitive.

### 080de05c

```text
OBJ color1 address plus bank*32; overwrite8 colors from name_o_palette_data+2.
```

证据: asm/18_pack_card_info.s:17030 @080de040. 置信度high. 原始primary: DAT_080de05c; R4 effective primary: DAT_080de05c. 完整原始与有效前态及target wrapper见primitive.

### 080de060

```text
Existing independent DEFAULT name_o_palette_data+2 identity; copy16 bytes, do not rename target.
```

证据: asm/18_pack_card_info.s:17032 @080de044. 置信度high. 原始primary: DAT_080de060; R4 effective primary: DAT_080de060. 完整原始与有效前态及target wrapper见primitive.

### 080de154

```text
Fixed packed cursor XY X143/Y145 for target type2.
```

证据: asm/18_pack_card_info.s:17243 @080de150. 置信度high. 原始primary: DAT_080de154; R4 effective primary: DAT_080de154. 完整原始与有效前态及target wrapper见primitive.

### 080de1c4

```text
Selection motion state at UI+44: old/new logical target, from/to XY and two7-frame counters.
```

证据: asm/18_pack_card_info.s:17261 @080de16a. 置信度high. 原始primary: DAT_080de1c4; R4 effective primary: DAT_080de1c4. 完整原始与有效前态及target wrapper见primitive.

### 080de224

```text
Decrement UI+52 modulo65536; on zero clear motion endpoints/duration and update target type.
```

证据: asm/18_pack_card_info.s:17315 @080de1ca. 置信度high. 原始primary: DAT_080de224; R4 effective primary: DAT_080de224. 完整原始与有效前态及target wrapper见primitive.

### 080de228

```text
gPrng+148 A bit1 requests UI+140 bit3 while ticking the selection countdown.
```

证据: asm/18_pack_card_info.s:17319 @080de1d2. 置信度high. 原始primary: PTR_gPrng_080de228; R4 effective primary: PTR_gPrng_080de228. 完整原始与有效前态及target wrapper见primitive.

### 080de278

```text
Row motion state at UI+30; keep previous/new XY and initialize counters7.
```

证据: asm/18_pack_card_info.s:17379 @080de236. 置信度high. 原始primary: DAT_080de278; R4 effective primary: DAT_080de278. 完整原始与有效前态及target wrapper见primitive.

### 080de2a4

```text
Pointer word for LZ77 BG tiles, header10; dereference before SWI12.
```

证据: asm/18_pack_card_info.s:17429 @080de27e. 置信度high. 原始primary: DAT_080de2a4; R4 effective primary: DAT_080de2a4. 完整原始与有效前态及target wrapper见primitive.

### 080de2a8

```text
BG charblock1 tile1 at06004020; not OBJ VRAM.
```

证据: asm/18_pack_card_info.s:17431 @080de282. 置信度high. 原始primary: DAT_080de2a8; R4 effective primary: DAT_080de2a8. 完整原始与有效前态及target wrapper见primitive.

### 080de2ac

```text
Pointer word for the LZ77 32x32 BG map; dereference before SWI12.
```

证据: asm/18_pack_card_info.s:17433 @080de288. 置信度high. 原始primary: DAT_080de2ac; R4 effective primary: DAT_080de2ac. 完整原始与有效前态及target wrapper见primitive.

### 080de2b0

```text
Existing BG screenblock28 base for the2048-byte decompressed map.
```

证据: asm/18_pack_card_info.s:17435 @080de28c. 置信度high. 原始primary: DAT_080de2b0; R4 effective primary: DAT_080de2b0. 完整原始与有效前态及target wrapper见primitive.

### 080de2b4

```text
Existing BG palette rows14/15 base; copy64 bytes.
```

证据: asm/18_pack_card_info.s:17437 @080de292. 置信度high. 原始primary: DAT_080de2b4; R4 effective primary: DAT_080de2b4. 完整原始与有效前态及target wrapper见primitive.

### 080de2b8

```text
Pointer word for the32-color BG palette data.
```

证据: asm/18_pack_card_info.s:17438 @080de294. 置信度high. 原始primary: DAT_080de2b8; R4 effective primary: DAT_080de2b8. 完整原始与有效前态及target wrapper见primitive.

### 080de3b8

```text
UI+114 supplies the text destination tile index, then20 map cells are filled.
```

证据: asm/18_pack_card_info.s:17476 @080de2c4. 置信度high. 原始primary: DAT_080de3b8; R4 effective primary: DAT_080de3b8. 完整原始与有效前态及target wrapper见primitive.

### 080de3bc

```text
Existing EWRAM_BASE label; offsets6C38 and6C2C are separate DP/settings fields.
```

证据: asm/18_pack_card_info.s:17477 @080de2c6. 置信度high. 原始primary: DAT_080de3bc; R4 effective primary: DAT_080de3bc. 完整原始与有效前态及target wrapper见primitive.

### 080de3c0

```text
Offset6C38 from EWRAM_BASE loads current DP.
```

证据: asm/18_pack_card_info.s:17479 @080de2ca. 置信度high. 原始primary: DAT_080de3c0; R4 effective primary: DAT_080de3c0. 完整原始与有效前态及target wrapper见primitive.

### 080de3c4

```text
Clamp unsigned current DP to99999999 before rendering.
```

证据: asm/18_pack_card_info.s:17482 @080de2d0. 置信度high. 原始primary: DAT_080de3c4; R4 effective primary: DAT_080de3c4. 完整原始与有效前态及target wrapper见primitive.

### 080de3c8

```text
BG screenblock31 row3 column20; two rows of10 entries with64-byte row stride.
```

证据: asm/18_pack_card_info.s:17496 @080de2ea. 置信度high. 原始primary: DAT_080de3c8; R4 effective primary: DAT_080de3c8. 完整原始与有效前态及target wrapper见primitive.

### 080de3cc

```text
Existing JP font context; clear/select its per-render flags and font pointer.
```

证据: asm/18_pack_card_info.s:17498 @080de2ee. 置信度high. 原始primary: DAT_080de3cc; R4 effective primary: DAT_080de3cc. 完整原始与有效前态及target wrapper见primitive.

### 080de3d0

```text
Existing JP font base table for the current text-render mode.
```

证据: asm/18_pack_card_info.s:17514 @080de30e. 置信度high. 原始primary: PTR_font_jp_base_table_080de3d0; R4 effective primary: PTR_font_jp_base_table_080de3d0. 完整原始与有效前态及target wrapper见primitive.

### 080de3d4

```text
Packed JP glyph parameter8008 for the first number/suffix pass; the second pass uses7.
```

证据: asm/18_pack_card_info.s:17524 @080de324. 置信度high. 原始primary: DAT_080de3d4; R4 effective primary: DAT_080de3d4. 完整原始与有效前态及target wrapper见primitive.

### 080de3d8

```text
Game-string138F: localized DP suffix, not a card ID.
```

证据: asm/18_pack_card_info.s:17535 @080de33e. 置信度high. 原始primary: DAT_080de3d8; R4 effective primary: DAT_080de3d8. 完整原始与有效前态及target wrapper见primitive.

### 080de3dc

```text
Existing six-language game-string offset table; row remap then language-column lookup.
```

证据: asm/18_pack_card_info.s:17537 @080de344. 置信度high. 原始primary: PTR_game_str_pointer_table_080de3dc; R4 effective primary: PTR_game_str_pointer_table_080de3dc. 完整原始与有效前态及target wrapper见primitive.

### 080de3e0

```text
EWRAM settings offset6C2C; low3 language bits select the localized string.
```

证据: asm/18_pack_card_info.s:17543 @080de350. 置信度high. 原始primary: DAT_080de3e0; R4 effective primary: DAT_080de3e0. 完整原始与有效前态及target wrapper见primitive.

### 080de3e4

```text
Existing common game-string data base; add the language-table offset.
```

证据: asm/18_pack_card_info.s:17552 @080de362. 置信度high. 原始primary: PTR_game_str_ja_080de3e4; R4 effective primary: PTR_game_str_ja_080de3e4. 完整原始与有效前态及target wrapper见primitive.

## 外部linkage (不新增source R2)

### 09e5e618 -> 09e495c0

```text
Pointer to the existing9-byte ASCII option string; preserve old READ/PARAM refs and add explicit DATA linkage.
```

该地址USER标签仅由已批准target计划创建一次；新增DATA/EOL不重复source USER setter，dtype/既有引用核心保留。

### 09e5e61c -> 09e495cc

```text
Pointer to the existing9-byte ASCII option string; preserve old READ/PARAM refs and add explicit DATA linkage.
```

该地址USER标签仅由已批准target计划创建一次；新增DATA/EOL不重复source USER setter，dtype/既有引用核心保留。

