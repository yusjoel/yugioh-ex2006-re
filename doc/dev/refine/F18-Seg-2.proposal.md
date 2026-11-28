# Refine Proposal: F18-Seg-2 [080d6d30..080d7c88)

日期: 2026-11-28. 范围3928B. 唯一前态为Root FULL BEFORE2, SHA256 573d439a1e91fc49132674e75831fbccb732065f1e9a99abad69b93738b2ba25. 采用fresh Main2/Properties1/Tiny1, 不用Seg-1旧BEFORE替代. 仅executor静态计划, 未实施或保存.

## 段测绘

| 入口 | 当前名称 | body字节 |
|---|---|---:|
| 0x080d6d30 | tick_pack_card_detail_page_setup | 458 |
| 0x080d6f28 | init_pack_card_detail_blend_regs | 110 |
| 0x080d6fbc | tick_pack_slot_selection_list_setup | 70 |
| 0x080d7014 | tick_pack_card_info_step | 66 |
| 0x080d7064 | init_pack_card_info_bg_and_vram | 92 |
| 0x080d70e0 | get_pack_slot_screen_y | 16 |
| 0x080d70f0 | load_pack_card_info_tiles_and_palette | 52 |
| 0x080d713c | render_pack_info_label_sprites_and_palette | 32 |
| 0x080d715c | render_pack_stat_byte_to_info_slot | 36 |
| 0x080d7184 | fill_pack_info_card_tiles | 50 |
| 0x080d71bc | fill_pack_info_card_name_tiles | 44 |
| 0x080d71f4 | write_pack_card_obj_attr_by_affine_toggle | 68 |
| 0x080d7244 | render_pack_info_card_highlight_sprite | 56 |
| 0x080d7288 | render_pack_info_card_presence_sprites | 102 |
| 0x080d72f8 | init_pack_card_info_overlay_and_card_ptr | 60 |
| 0x080d733c | init_pack_card_info_detail_screen | 246 |
| 0x080d7458 | tick_pack_card_reveal_animation | 278 |
| 0x080d7578 | init_pack_card_info_display_state | 268 |
| 0x080d76b4 | tick_pack_card_info_fade_and_bg_mode | 238 |
| 0x080d77c4 | tick_pack_info_card_scroll_input | 1142 |

102个.word均为当前DEFAULT源槽. 103条literal LDR,137条BL,57个直接callee均已完整保护. 75普通LAB,37条高寄存器.hword和18处.zero共36B保持. 段内ROM_INCBIN/.byte为0. 逐槽详见F18-Seg-2.slots.md.

## 数据块分类 (Rule2/3)

| 块 | ref-scan raw / THUMB+1 | 判定 | 消费者证据 |
|---|---|---|---|
| 09e49438..09e49480,72B | base raw1@080d8530 / odd0 | carve,R7 | 080d850c加载,080d8514读取,080d851a invoke_r0. 17callback+NULL,当前6项/未来11项仅保护 |

全ROM每字节偏移扫描20函数入口的raw/odd清单见冻结query证据. 五改名仅080d72f8存在odd引用,位于新表首cell; 其余四个raw/odd均0. 这些计数不用于把有名函数转入未引用登记.

## 符号化计划 (R1/R2/R3)

### EQ_SLOTS

31槽,19个复用名和6个新numeric. 每槽四字节对ROM, equate引用仅该槽operand0. 复用BANLIST_PASS_BG1CNT_VAL=1d0d,因为是同一BG1CNT位域; 当前EOL明确4bpp,不扩大修订旧name_input注释.

| 名称 | 值 | 复用/新增文件 | 槽数 |
|---|---|---|---:|
| PACK_DESCRIPTOR_TABLE_PTR_OFF | 0x000006fc | 复用constants/card_info.inc:2331 | 1 |
| PACK_CURRENT_RECORD_INDEX_OFF | 0x000006fa | 复用constants/card_info.inc:2330 | 1 |
| PACK_CARD_ENTRY_LIST_PTR_OFF | 0x00000704 | 复用constants/card_info.inc:2332 | 1 |
| PACK_SCENE_RECORD_INDEX_REL_OFF | 0x000006ee | 复用constants/card_info.inc:2329 | 1 |
| PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF | 0x00000719 | 复用constants/card_info.inc:2354 | 1 |
| PACK_SCROLL_BLEND_CONTROL | 0x000002da | 复用constants/card_info.inc:2357 | 1 |
| PACK_SCROLL_WINDOW_IN_FLAGS | 0x00003f3f | 复用constants/gba_mem.inc:175 | 1 |
| FIELD_BACKGROUND_WININ_FLAGS | 0x00003f1f | 复用constants/duel_field.inc:766 | 1 |
| PACK_CARD_NAME_WIN0_VERTICAL_BOUNDS | 0x00001030 | 复用constants/card_info.inc:2364 | 1 |
| PACK_CARD_NAME_WIN1_VERTICAL_BOUNDS | 0x00007090 | 复用constants/card_info.inc:2365 | 1 |
| PACK_SCENE_FLAGS_OFF | 0x00000724 | 复用constants/card_info.inc:2333 | 3 |
| PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | 0x000080c0 | 复用constants/card_info.inc:2335 | 2 |
| PACK_ACTION_LABEL_TILE_DIMENSIONS | 0x0002000d | 复用constants/card_info.inc:2350 | 1 |
| PACK_SCENE_TEXT_FLAGS_OFF | 0x00000725 | 复用constants/card_info.inc:2358 | 1 |
| BG_CONTROL_PRIORITY_CLEAR_U16_MASK | 0x0000fffc | 复用constants/gba_mem.inc:173 | 3 |
| PACK_OPENING_BLEND_CONTROL | 0x00001748 | 复用constants/card_info.inc:2355 | 1 |
| PACK_ALL_LAYER_BLEND_CONTROL | 0x00003f3f | 复用constants/card_info.inc:2356 | 1 |
| BLEND_ALPHA_BOTH_FULL | 0x00001010 | 复用constants/gba_mem.inc:174 | 1 |
| BANLIST_PASS_BG1CNT_VAL | 0x00001d0d | 复用constants/name_input.inc:32 | 1 |
| DISPCNT_BG1_CLEAR_U16_MASK | 0x0000fdff | 新增constants/gba_mem.inc | 1 |
| PACK_INFO_BG2_CONTROL | 0x00001e8a | 新增constants/card_info.inc | 1 |
| PACK_INFO_TOTAL_DP_BG_MAP_OFF | 0x00000404 | 新增constants/card_info.inc | 2 |
| PACK_INFO_EXCHANGE_LABEL_PACKED_XY | 0x00900044 | 新增constants/card_info.inc | 1 |
| PACK_INFO_RETURN_LABEL_PACKED_XY | 0x0090fff4 | 新增constants/card_info.inc | 1 |
| PACK_INFO_OK_MARKER_TILE_PALETTE | 0x0000c00c | 新增constants/card_info.inc | 1 |

### REF_SLOTS

当前71槽为21REF_ADD和50REF_PRESERVE; 新R7外源080d8530另增1条DATA. 新引用均USER_DEFINED/DATA/operand0/primaryTrue. 保留已有全部reference字段与multiplicity. 25个现USER目标的ID/name/source/ns完整保持.

| 新USER目标 | 名称 | 前态 | GNU职责 |
|---|---|---|
| 06008000 | bg_character_block2_base | DEFAULT | NEW_ADDRESS_EQUATE constants/gba_mem.inc |
| 06000680 | pack_total_dp_bg_buffer1_base | EMPTY | NEW_ADDRESS_EQUATE constants/gba_mem.inc |
| 06008040 | bg_character_block2_tile1_8bpp | DEFAULT | NEW_ADDRESS_EQUATE constants/gba_mem.inc |
| 0600e426 | pack_dp_balance_bg_map | DEFAULT | NEW_ADDRESS_EQUATE constants/gba_mem.inc |
| 09e49438 | pack_card_info_step_callbacks | DEFAULT | STRUCTURED_ROM_LABEL asm/rom.s |

### RENAME_SLOTS

102源槽全部使用<consumer>_<role>_<hex>语义名,不重命名75普通LAB. 外源080d8530仅连接DATA/EOL,保留原DEFAULT DAT名/ID,所属段后续R2.

### FUNC_RENAME

| 完整地址 | 旧名 | 新名 | even/odd入度 |
|---|---|---|---|
| 080d70e0 | get_pack_slot_screen_y | get_pack_info_control_outline_x | 10/0 |
| 080d715c | render_pack_stat_byte_to_info_slot | render_pack_info_total_dp_bg_text | 3/0 |
| 080d71bc | fill_pack_info_card_name_tiles | fill_pack_info_total_dp_bg_map | 3/0 |
| 080d7244 | render_pack_info_card_highlight_sprite | render_pack_info_exchange_return_labels_oam | 13/0 |
| 080d72f8 | init_pack_card_info_overlay_and_card_ptr | init_pack_card_info_overlay_and_selection_cache | 0/1 |

080d70e0的40/120是控制行X,所有10条caller将其作为r0 targetX并以r1=152 targetY调用080d4988. 080d715c渲染Total+数值+DP至BG双buffer. 080d71bc映射其2x17 BG tilemap. 080d7244发Exchange/Return条带OAM,不是高亮框. 080d72f8缓存record+14选择bitmap,由080d7cf8/7d60/7d62/7d64按bit测试/XOR证实,不是数据指针. 每项完整file:line/ROM/入度见原语.

### PLATE (R5)

36完整PLATE=20本段+16必要外部,全部属于模块18. 102word EOL+12instruction EOL+外源1EOL,合151ASCII注释. 每PLATE<=500字符. 全522Function和所有Main EOL扫描五旧名/FUN别名,5处命中均已覆盖. 旧模块17四字段POST严格相等. 完整before/after和doc-only签名见F18-Seg-2.plates.md.

## carve计划 (R7)

拆原单行incbin1E49438,+8D4,新增完整72B结构后续1E49480,+88C. 现17个/undefined *及DEFAULT odd DATA逐字段保留,只在NULL09e4947c新建DWORD. 首cell兼tablebase创建1个USER,其他17cell源primaryNone/symbols[]保持,不得制造PTR. 080d72f9 DEFAULT odd ID4611686018562487033自动派生现名,无setter; base旧PTR DEFAULT另由批准USER替换.

```asm
.global pack_card_info_step_callbacks
pack_card_info_step_callbacks:
    .word init_pack_card_info_overlay_and_selection_cache+1
    .word init_pack_card_info_detail_screen+1
    .word tick_pack_card_reveal_animation+1
    .word init_pack_card_info_display_state+1
    .word tick_pack_card_info_fade_and_bg_mode+1
    .word tick_pack_info_card_scroll_input+1
    .word tick_pack_info_card_scroll_step+1
    .word tick_pack_info_card_select_toggle+1
    .word tick_pack_card_info_selection_input+1
    .word tick_pack_card_info_label_vram+1
    .word tick_pack_card_info_input_with_scroll+1
    .word tick_pack_card_info_confirm_input+1
    .word tick_pack_card_info_scroll_interp+1
    .word tick_pack_card_info_overlay_scroll+1
    .word tick_pack_card_info_fadein_bg_a+1
    .word tick_pack_card_info_fadein_bg_b+1
    .word tick_pack_frame_delay_counter+1
    .word 0x00000000
	.incbin "roms/2343.gba", 0x1E49480, 0x88C
```

## disasm计划 (R4)

无. 当前及历史raw5/2574B只保护,无代码/Function/body/ABI新增或改变.

## 新增constants/全局

10个GNU equate=6numeric+4VRAM地址,另有1个rom.s结构化label. 不给R7base重复.equ. 不改gba_io.inc/rom_data.inc和duplicate4. 全6745个equ/set已安全AST求值,同值别名/不复用理由逐项见原语.

## §5.1登记 (Rule3)

新增0. 本段raw0,外部新表有正引用并按R7处理. 模块其余5raw/2574B保留所属段分类,不在本段先行归类.

## 消费者证据 (R6/R8)

| 语义 | file:line或完整PC | 置信度 |
|---|---|---|
| BG1控制/复用alias | asm18:080d70c4/080d7070/080d7072 | high |
| 字节清零单位 | asm21:080f4e74..080f4ea0; asm18:080dc1e8 | high |
| Total/DP双buffer与map | asm18:2440..2542,080dc1f8..080dc2fe | high |
| Exchange/Return与OK资源 | asm18:2418..2435,2598..2693; R8 manifest六语言原字节 | high |
| bitmap缓存 | asm18:080d7326/7328与080d7cf8/7d60/7d62/7d64 | high |
| 实际LZ77 VRAM | asm23:0810e418=12df; 两资源header10; asm18:080d7104/710e | high |

图像已经实际view并由Root独立view. 13个4bpp BG tile/32x20 map/palette13和4x4 OK marker/palette12均逐ROM提取; EN Total保留两个尾空格. 不改历史bios_huff_uncomp名,正文按实际SWI/header解释.

## 验证与保护契约

完整前态522Fn/2598word/24877Main slots/401targets, Properties55157, Tiny41267/2239edges/21133incoming. allstates24939单独分栏,不冒充Main slots. 107新USER中106替DEFAULT和1个EMPTY; 5Fn ID/ABI保留,仅1个odd自动改名. 全局预期static38928/dynamic45534/total84462,不得假定新ID连续. Typed拓扑2239不变; NULL仅新DWORD,22条DATA新增不改变已有引用. Root独占实际回滚/保存/重导/构建和逐字节验证.

## 求助

无. 本文件只提出方案,不自评或实施.
