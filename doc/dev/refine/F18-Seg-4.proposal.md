# Refine Proposal: F18-Seg-4 [080d8a88..080d9a00)

> 2026-11-29. 只读分析完成, 3960B/31Function/118word/118source auto/raw0. 独立review前不得生成POST授权或实施.

## 段测绘

- 唯一原生前态: `f18-seg4-full-before-final-v1.json` SHA256 `3454f2386b0456fc66338f120c2ca1322b5bbf50f4f67d0590d7c702a5572f5c`. 532Fn/2708word/25472Main slots/25526allstates/440target/178EQ; Properties55477, nullable3213; Tiny42119/2273edges/21612incoming.
- query scope2与metadata scope3经Root独立逐字段等价确认; metadata scope4按正式补充NF6仅增加DC1B8必要PLATE目录/计数, 三query input原bytes不变, 不代表新采集或Function/body动作.
- 本段code/source重构3960B与ROM精确, 119literal LDR/126BL/70highreg/94ordinaryLAB/36paddingB均保护. raw0, 无R4/新增Function/ABI/body或§5.1动作.

| Entry | Current name | Body bytes |
|---|---|---|
| 0x080d8a88 | build_pack_card_select_slots_for_pack | 314 |
| 0x080d8be0 | finalize_pack_deal | 208 |
| 0x080d8cc8 | tick_pack_deal_countdown | 42 |
| 0x080d8cf8 | tick_pack_overlay_fadeout | 42 |
| 0x080d8d2c | set_pack_card_state_init_flag | 24 |
| 0x080d8d4c | tick_pack_duel_puzzle_step | 48 |
| 0x080d8d84 | pack_list_bg_setup | 68 |
| 0x080d8ddc | pack_visible_count | 22 |
| 0x080d8df8 | compute_pack_slot_scroll_x | 68 |
| 0x080d8e3c | get_pack_icon_y_by_dir | 16 |
| 0x080d8e4c | update_pack_slot_scroll_positions | 70 |
| 0x080d8e98 | pack_entry_init | 96 |
| 0x080d8f08 | pack_list_tilemap_load | 38 |
| 0x080d8f48 | pack_banner_obj_setup | 56 |
| 0x080d8f84 | pack_detail_bg_tile_load | 76 |
| 0x080d8fec | tick_pack_scroll_angle_strip | 74 |
| 0x080d9040 | render_pack_banner_tile_row_a | 60 |
| 0x080d909c | render_pack_banner_tile_row_b | 60 |
| 0x080d90f8 | render_pack_info_stat_tile_row | 36 |
| 0x080d912c | render_pack_slot_counts_to_bg_vram | 160 |
| 0x080d91e0 | render_pack_list_label_sprites_and_palette | 32 |
| 0x080d9200 | write_pack_banner_oam_entry_sq | 86 |
| 0x080d925c | write_pack_banner_oam_entry_stacked | 100 |
| 0x080d92c4 | write_pack_banner_oam_for_all_slots | 112 |
| 0x080d933c | render_pack_card_highlight_pulse_by_mode | 424 |
| 0x080d9500 | render_pack_icon_oam_entries | 168 |
| 0x080d95d0 | render_pack_slot_arrow_oam | 120 |
| 0x080d9650 | render_pack_slot_highlight_oam | 56 |
| 0x080d9694 | init_pack_list_scroll_to_selected_slot | 120 |
| 0x080d971c | pack_list_page_init | 320 |
| 0x080d98a4 | render_pack_slots_after_scroll_in | 336 |

## 数据块分类(Rule2/3)

| Block | Positive reference | Classification |
|---|---|---|
| 09e494a8..09e49500,88B | tablebase RAW at080dae70;21 Thumb+1 callbacks | R7完整21pointer+NULL;保21既有pointer/ref,仅NULLfc新DWORD |
| 09e49500..09e49506,6B | RAW at080d95b0/080d97f4 | R7三u16 R-button tile indices;保现dword type |
| 09e49506..09e49508,2B | bounded alignment between the two referenced arrays | R7保持zero bytes/undefined type |
| 09e49508..09e4951c,20B | RAW at080d95ac | R7五frame/cumulative-boundary records;保现undefined2 type |

完整124B观察周界`[09e494a4,09e49520)`及所有22odd target均显式Main/Tiny seeds, 逐表项typed forward edge保留. 旧9pointer+NULL表末A4和后继51C pointer不更改. 原rom.s单incbin`0x1E494A8,+0x864`仅切出116B, 尾片从`0x1E4951C,+0x7F0`续接.

## 符号化计划(R1/R2/R3)

- 118槽: EQ45, REF_ADD44, REF_PRESERVE29; 两外部literal再加DATA/EOL, 保默认源名/ID, 共46新DATA ref. 完整逐槽见[F18-Seg-4.slots.md](F18-Seg-4.slots.md).
- 131newUSER=118source+13target, 130DEFAULT replacement+1EMPTY;13Function rename保原Function IDs. 旧USER25个全保持, ordinaryLAB94不改.
-20new numeric+13existing numeric reuse;新地址GNU9, 共29新.equ;3ROM结构label另列. 06001180仅复用既有GAS名, native名小写中性, 两slot显式alias-equivalent投影.

### FUNC_RENAME

| Entry | Before | After | Even incoming | Odd refs |
|---|---|---|---|---|
| 0x080d8d4c | tick_pack_duel_puzzle_step | tick_pack_card_reveal_step | 0 | 1 |
| 0x080d8e3c | get_pack_icon_y_by_dir | get_pack_list_control_outline_x | 8 | 0 |
| 0x080d8fec | tick_pack_scroll_angle_strip | tick_pack_name_scroll_tilemap | 1 | 0 |
| 0x080d9040 | render_pack_banner_tile_row_a | render_pack_list_cached_price_bg_row | 5 | 0 |
| 0x080d909c | render_pack_banner_tile_row_b | render_pack_list_cached_owned_percentage_bg_row | 5 | 0 |
| 0x080d90f8 | render_pack_info_stat_tile_row | render_pack_list_total_dp_bg_row | 2 | 0 |
| 0x080d912c | render_pack_slot_counts_to_bg_vram | render_pack_selected_counts_to_obj_tiles | 2 | 0 |
| 0x080d9200 | write_pack_banner_oam_entry_sq | render_pack_banner_oam | 1 | 0 |
| 0x080d925c | write_pack_banner_oam_entry_stacked | render_pack_banner_affine_oam | 1 | 0 |
| 0x080d933c | render_pack_card_highlight_pulse_by_mode | render_pack_list_new_badges_and_arrows_pulse_oam | 10 | 0 |
| 0x080d95d0 | render_pack_slot_arrow_oam | render_pack_selected_count_oam | 9 | 0 |
| 0x080d9650 | render_pack_slot_highlight_oam | render_pack_list_action_labels_oam | 16 | 0 |
| 0x080d9694 | init_pack_list_scroll_to_selected_slot | init_pack_list_selection_state | 0 | 1 |

这些订正由真实R6消费者证明: reveal dispatch非puzzle, control helper返回X40/120, pack-name BG tilemap非angle, price/percentage/TotalDP均BG, quantity与action labels均OBJ, NEW badge/arrow是实际ROM图像, selection initializer不做scroll/draw; banner正常/仿射都是单32x64 8bpp OAM. 所有13函数native ABI/body/flow保持. 仅D8D4D/D9695两个既有DEFAULT odd显示名自动更新并保ID; 不制造PTR源.

### PLATE / R5

48PLATE=31owned+17necessary external. 11外部是完整532Fn旧13名字/FUN别名扫描闭包, 另外6是直接调用实参证伪的单位修正(F0BB4/DBC88/DBF30/DC088/DC058/DC1B8). 全部完整body已读, 逐条ASCII文本/证据见[F18-Seg-4.plates.md](F18-Seg-4.plates.md). 已扫描全部EOL, 旧名EOL命中0. 共48PLATE+120数据EOL=168comments.

## R7 carve计划

```asm
.global pack_list_scene_step_callbacks
pack_list_scene_step_callbacks:
    .word init_pack_list_selection_state+1
    .word pack_list_page_init+1
    .word render_pack_slots_after_scroll_in+1
    .word render_pack_card_detail_full_screen+1
    .word tick_pack_list_scroll_fadein+1
    .word tick_pack_list_navigation+1
    .word tick_pack_list_scroll_interp+1
    .word tick_pack_list_banner_tiles+1
    .word layout_pack_slots_scroll_collapsed+1
    .word advance_pack_entry_with_slot_highlight+1
    .word layout_pack_slots_scroll_fanned+1
    .word layout_pack_slots_scroll_centered+1
    .word layout_pack_slots_scroll_out+1
    .word tick_pack_list_label_vram+1
    .word tick_pack_list_input_vertical+1
    .word tick_pack_list_confirm_input+1
    .word tick_pack_list_scroll_interp_vertical+1
    .word tick_pack_list_overlay_scroll+1
    .word tick_pack_list_fadein_bg+1
    .word tick_pack_list_overlay_anim+1
    .word tick_pack_entry_reveal_timer+1
    .word 0x00000000
.global pack_list_r_button_obj_tiles
pack_list_r_button_obj_tiles:
    .hword 0x034e,0x038c,0x038e
    .zero 0x2
.global pack_list_r_button_animation_timing
pack_list_r_button_animation_timing:
    .hword 0,30,1,36,2,60,1,66,0,90
	.incbin "roms/2343.gba", 0x1E4951C, 0x7F0
```

21个callback都用`fn+1`核对ROM原值. 仅首个owned callback D9694按当前rename换名;未来18Fn只保护ABI/body,不提前做其R2. 6B图块编号固定读取3项,无哨兵;时序是(0,30)/(1,36)/(2,60)/(1,66)/(0,90). 不把已有dword4/undefined2改array,不把padding定义数据.

## 消费者与资源证据(R6/R8)

- D8E3C -> D9C22/D9C2A -> D4988: 返回值传r0 targetX, r1=152 targetY.
- D912C -> D9198/D91A4/D91B8: 2x2 linebuffer/decimal passes/OBJ06017AC0, 非BG stock digits.
- D9200 -> D924C/F6450: 单8bpp OAM; 80C0=vertical32x64, slotIndex没有clamp. D925C -> D92B2/F6CCC -> F6E96使用scale/angle, 不混同F6EC8对角缩放约定.
- D8FEC -> D9030/DBC88: BG map two32-entry rows,48-column logical text,无angle.
- D9500 -> D951C..D9552:5timing records+3tileID;实际ROM解码为R-button三帧,非cards/coins.
- BG2 index1 tiles/map header0x10,真实BIOS SVC0x12 LZ77到VRAM;原历史wrapper符号保留,不据huff旧名解释内容.
- R8两PNG已实际view: NEW badge32x16,index2/palette14;arrow16x16,index4/palette12;BG2 tilebias128/palette13. 六logical×六语言raw bytes已独立核,不trim、不伪称运行时截图.

## 保护与后续门禁

全部已完成Seg1..3与模块17四字段保护;0x08026808 source01原USER/equate/expr不动,仅观察LDR08026748. 无跨段R2/未来function rename/ABI/type扩展. registry实际1948→1983=13replace35append,旧tuple顺序/3nonFUN keys保持,新增按entry排序. SourcePlan需复现完整真实exporter AST,保400旧pin前缀并按actual numeric/alias路径单列.

R9落地前须独立semantic PASS, SourcePlan独审, Root备份/事务/实际回滚/保存后Java验证/全局ID/49资产/33554432B逐字节ROM相等(SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`), 本executor没有执行上述动作.

## §5.1登记

新增0. 本段raw0, 外部正引用表均完整R7, 不登记为零引用. 旧5raw/2574B仅保护, 后续所属段分类.

## 求助

none. 独立review PENDING, 未评分.

