# Refine Proposal: F18-Seg-6 [080da924..080db7c4)

日期: 2026-11-28. 状态: executor提案, 待独立语义审查.

唯一机器原语: output/refine-run-20261128-f18/f18-seg6-semantic-primitives-v3.json. 第一阶段冻结清单: f18-seg6-semantic-firststage-final-v1.json.

Root完整Before: f18-seg6-full-before-final-v2.json / af565fb998f091fecd61deb0c2fdcbde26b13576d03a1f4339909eaaeb93cea2. Scope bcf0416b1325e68331300b9b78b304c092da38ba23f663ebfa7869472a5d52a5, Role7 6d1816c601eb8490306a9305c0ec32a5d060b02bd6dadc6100716250e1398c3f.

## 段测绘

3744B =3052B现有指令+644B字面量/表词+48B原有对齐. 24原生Function/161word/99source auto. 其余62项为3 ANALYSIS switch base+59 primary=None匿名cell, 不当作USER或EMPTY. 100 literal LDR,75BL/30unique callee,173branch,48高寄存器源码操作,95普通LAB.

| Entry | Current Function | Body bytes |
| --- | --- | --- |
| 0x080da924 | tick_pack_list_label_vram | 74 |
| 0x080da974 | tick_pack_list_input_vertical | 384 |
| 0x080dab24 | tick_pack_list_confirm_input | 94 |
| 0x080dab8c | tick_pack_list_scroll_interp_vertical | 62 |
| 0x080dabd0 | tick_pack_list_overlay_scroll | 80 |
| 0x080dac24 | tick_pack_list_fadein_bg | 330 |
| 0x080dada8 | tick_pack_list_overlay_anim | 72 |
| 0x080dadf8 | tick_pack_entry_reveal_timer | 66 |
| 0x080dae44 | tick_pack_list_scene_step | 48 |
| 0x080dae7c | get_pack_total_card_count | 66 |
| 0x080daee4 | check_pack_card_slot_filter | 160 |
| 0x080dafc4 | aggregate_challenge_clear_stats | 402 |
| 0x080db1b4 | check_pack_slot_purchase_eligible | 228 |
| 0x080db368 | init_pack_scene_selection_state | 150 |
| 0x080db418 | init_pack_card_detail_view | 16 |
| 0x080db428 | tick_pack_fadeout_step | 32 |
| 0x080db448 | dispatch_pack_shop_scene_by_state | 92 |
| 0x080db4bc | tick_pack_fadein_step | 38 |
| 0x080db4e4 | clear_pack_shop_scene_step | 10 |
| 0x080db4f4 | build_pack_slot_selection_list | 236 |
| 0x080db5fc | count_owned_cards_in_pack_slot | 170 |
| 0x080db6b8 | increment_pack_slot_selection_count | 64 |
| 0x080db700 | decrement_pack_slot_selection_count | 64 |
| 0x080db748 | recompute_pack_selection_totals | 114 |

完整161槽见F18-Seg-6.slots.md. 99自动名实际为76DAT+23PTR; 所有现有body/ABI/context保持.

## 数据块分类 (Rule 2/3)

段内ROM_INCBIN/.byte为0. 段外正引用数据仍按完整消费者处理.

| Block | Full-ROM raw / Thumb+1 | Decision | Evidence |
| --- | --- | --- | --- |
| [09e4951c,09e49538),28B | base raw1 / odd-base0; six callback odd words | carve R7 | 唯一base池080dc8ac, consumer080dc884; u16 UI+4索引当前项. 六个已存在Function加NULL, 保护完整36B周界和六个odd. |

DAC24偶数入口值在08dde0f6的命中位于graphics/bin/card-images/tiles/tb1923.bin [08ddde80,08ddf140), offset630,tile13 byte6. 全4800B与ROM相等, SHA256 7638fa88da86c8ba6080ad10fc26584e838d0c90d9dc055b7f2485e74ea538b6. 它是6bpp像素内容, 不按函数指针处理.

## 符号化计划 (R1/R2/R3)

### EQ_SLOTS

38槽/29名称: 复用6个, 新建23个numeric. 六个已有原生Equate实际对象保持. 新23名字以完整global_equates2701字典缺键证明, selected178不添None.

| Constant | Value | Policy | GNU file |
| --- | --- | --- | --- |
| PACK_RARITY_STREAM_END_FROM_SCENE_OFF | 0x000006f4 | reuse | constants/card_info.inc |
| PACK_SCENE_FLAGS_OFF | 0x00000724 | reuse | constants/card_info.inc |
| BLEND_ALPHA_BOTH_FULL | 0x00001010 | reuse | constants/gba_mem.inc |
| PACK_OPENING_BLEND_CONTROL | 0x00001748 | reuse | constants/card_info.inc |
| GWINS_BASE_OFFSET | 0x00006e60 | reuse | constants/duel_field.inc |
| BG_CONTROL_PRIORITY_CLEAR_U16_MASK | 0x0000fffc | reuse | constants/gba_mem.inc |
| PACK_SELECTED_CARD_TOTAL_FROM_SCENE_OFF | 0x000006ec | new numeric | constants/card_info.inc |
| PACK_SCENE_STATE_CLEAR_BYTES | 0x0000071c | new numeric | constants/card_info.inc |
| PACK_UNLOCK_COUNTER_EWRAM_OFF | 0x00006e34 | new numeric | constants/card_info.inc |
| GWINS_SKULL_SERVANT_OFFSET | 0x00006e68 | new numeric | constants/ewram.inc |
| GWINS_WATAPON_OFFSET | 0x00006e6c | new numeric | constants/ewram.inc |
| GWINS_WHITE_MAGICIAN_PIKERU_OFFSET | 0x00006e70 | new numeric | constants/ewram.inc |
| GWINS_BATTERYMAN_C_OFFSET | 0x00006e74 | new numeric | constants/ewram.inc |
| GWINS_OJAMA_YELLOW_OFFSET | 0x00006e78 | new numeric | constants/ewram.inc |
| GWINS_GOBLIN_KING_OFFSET | 0x00006e7c | new numeric | constants/ewram.inc |
| GWINS_WATER_DRAGON_OFFSET | 0x00006e84 | new numeric | constants/ewram.inc |
| GWINS_RED_EYES_DARKNESS_DRAGON_OFFSET | 0x00006e88 | new numeric | constants/ewram.inc |
| GWINS_VAMPIRE_GENESIS_OFFSET | 0x00006e8c | new numeric | constants/ewram.inc |
| GWINS_INFERNAL_FLAME_EMPEROR_OFFSET | 0x00006e90 | new numeric | constants/ewram.inc |
| GWINS_OCEAN_DRAGON_LORD_OFFSET | 0x00006e94 | new numeric | constants/ewram.inc |
| GWINS_HELIOS_DUO_MEGISTE_OFFSET | 0x00006e98 | new numeric | constants/ewram.inc |
| GWINS_GILFORD_THE_LEGEND_OFFSET | 0x00006e9c | new numeric | constants/ewram.inc |
| GWINS_DARK_ERADICATOR_WARLOCK_OFFSET | 0x00006ea0 | new numeric | constants/ewram.inc |
| GWINS_GUARDIAN_EXODE_OFFSET | 0x00006ea4 | new numeric | constants/ewram.inc |
| GWINS_GOLDD_OFFSET | 0x00006ea8 | new numeric | constants/ewram.inc |
| GWINS_ELEMENTAL_HERO_ERIKSHIELER_OFFSET | 0x00006eac | new numeric | constants/ewram.inc |
| GWINS_RAVIEL_LORD_OF_PHANTASMS_OFFSET | 0x00006eb0 | new numeric | constants/ewram.inc |
| GWINS_HORUS_LV8_OFFSET | 0x00006eb4 | new numeric | constants/ewram.inc |
| GWINS_STRONGHOLD_OFFSET | 0x00006eb8 | new numeric | constants/ewram.inc |

全constants安全AST求值6793定义(6780.equ+13.set),0未解. 新20个GWINS offset对应既有绝对gWins地址减EWRAM_BASE. 1748复用BLDCNT域PACK_OPENING_BLEND_CONTROL而非同值卡ID;1010复用BLDALPHA域;6f4复用相同scene-relative stream-end字段.

### REF_SLOTS

123槽=18新增USER DATA+105原有完整reference bag保留. 外部080dc8ac另加1条DATA/1个ASCII EOL, 保DEFAULT source ID/name/type, 不提前做未来R2.

新全局020363c0 -> card_owned_presence_bitmap: 保原undefined2和全部共享READ/WRITE/DATA/PARAM, GNU地址equate写ewram.inc. 新09e4951c -> pack_shop_scene_step_callbacks作为rom.s结构label, 不重复equate. 其余15既有USER target ID/name/source保持.

三个switch及63cell保持ANALYSIS/匿名source身份与even MOV-PC值. 66个existing-ANALYSIS引用有逐source/value/namespace/已有GNU定义验证的source-only等值投影. 与NativeExact分列, 不改exporter白名单、不造USER/Equate、不加Thumb+1.

### RENAME_SLOTS

只对99个当前DEFAULT source设置小写语义名, 详见slots表. 3 ANALYSIS和59 None不建label. 所有未批准dtype/context/refs保持.

### FUNC_RENAME

| Entry | Before | After | Reason |
| --- | --- | --- | --- |
| 0x080da974 | tick_pack_list_input_vertical | tick_pack_list_control_input | Masks2/1/0x10/0x20 control input and horizontal choices; outline targets X40/120 with fixed Y152. |
| 0x080dab8c | tick_pack_list_scroll_interp_vertical | tick_pack_list_control_outline_interp | Ticks the initialized control-outline interpolation, not vertical scrolling. |
| 0x080dafc4 | aggregate_challenge_clear_stats | collect_pack_unlock_progress | Collects percentage and grouped minimum wins as a pack-unlock progress summary. |
| 0x080db4e4 | clear_pack_shop_scene_step | clear_pack_page_return_state | Clears UI+6 page return-state; DDD94/96 restore it to UI+2. Animation step uses UI+4. |

DA975/DAB8D/DB4E5三个现存DEFAULT odd只自动同ID同步名称. AFC5无原生旧身份, 不制造. DAE45 before实际None/0symbol/0incoming; DB478新增DATA后产生的DEFAULT作为after自动身份单列, 不建USER/无symbol setter. 动态ID和名称机制绑定Ghidra12.0.3 exact-source leaf c05d00913a68aa27e719c8e26cf6235a8bd6169e6f7186886146da6175e91adf, 后态仍须核actual公共getter.

C2不是S4 DWORD offcut. bitmapBaseC0的undefined2止于C1;C2独立DAT_020363c2且data_at/containing为空, 全字段/原ID/PARAM保持. Tiny原本缺失datatype键, 不补None.

### PLATE (R5)

27=24owned+3必要external:080248a4(当前聚合Fn旧FUN传播及percentage单位),080dc884(当前项/次帧NULL终止),080dcae0(EWRAM/full-ID bitmap索引). 全after ASCII,max429;签名doc-only. 全535Fn旧名扫描3PLATE命中全覆盖, instruction EOL命中0.

## carve计划 (R7)

原incbin0x1e4951c/0x7f0拆为完整28B表及剩余0x1e49538/0x7d4.

~~~asm
.global pack_shop_scene_step_callbacks
pack_shop_scene_step_callbacks:
    .word init_pack_scene_selection_state+1
    .word init_pack_card_detail_view+1
    .word tick_pack_fadeout_step+1
    .word dispatch_pack_shop_scene_by_state+1
    .word tick_pack_fadein_step+1
    .word clear_pack_page_return_state+1
    .word 0
	.incbin "roms/2343.gba", 0x1E49538, 0x7D4
~~~

前9518与后9538完整4B均保护. 后续32B半字AND数据不并入表. 保六个既有undefined-pointer4及全部DEFAULT oddDATA;仅NULL@49534建DWORD4. 旧S4的116B不重carve, 仅E494E0/E8两fn+1表达随当前改名传播. 原85manual词保值/词法/类型/refs, 新7词后92.

## disasm计划 (R4)

无. 所有现有指令/48高寄存器操作/body/TMode保持.

## 新增constants / 全局

23numeric+1RAM地址equate=24GNU定义, 另1个ROM结构label. 复用6个numeric与全部既有全局. 唯一新dtype是NULL DWORD4.

## Section 5.1登记 (Rule 3)

本段新增0. 模块既有5raw/2574B保留所属后续段分类, 本段不把它们登记为零引用.

## 消费者证据 (R6/R8)

- asm/18_pack_card_info.s:9708-9917和9974-9998: masks2/1/0x10/0x20, targetX/固定Y152, 插值完成step13. confidence high.
- asm/18_pack_card_info.s:10369-10557: pack45 normal,46 effect,47 fusion(category3),48 trap,49 spell,50 all. card_stats运行时+12 race/+16 subtype, dummy20B对齐已核. confidence high.
- data/card-stats.s:28/197/223/3694/3798/4110/7737和ROM: decimal ID1/14/16/283/291/315/594核normal/fusion/effect/spell/trap/ritual/fusion-effect. category3=subtype2/3, ritual4/5为category2. confidence high.
- asm/18_pack_card_info.s:10568-10785,asm/01_vija_scene_text.s:16030-16068: 摘要u32 counter/u16 percentage/5,5,5,5,3组low12 win minima, 非max;pop r0/bx没有语义返回值. confidence high.
- asm/18_pack_card_info.s:11308-11442,11559-11712: 先catalog位图再pack0..50条目, UI+6f8总数非df8. confidence high.
- asm/18_pack_card_info.s:14082-14109,14481-14494,17121-17125: current callback/NULL时序,EWRAM bitmap,u32 ID>>4,UI+6 return-state与UI+4 step区分. confidence high.

## 保持与实施边界

实际Before535Fn/2719word/25577Main slots/25626allstates/445target. Properties55528均为defined instructions;3265NULLheads由Main实际None和getter拒定义证明, 不能补造None rows. Tiny42227/2278edges/21725incoming/25578seeds, 保旧D8D4D额外seed、502整行和C2. prior17四字段及既有完成段未批准字段严格保持.

本提案不授权Program/保存/源码/build/Git. module保持220Fn/218源码声明/990word;source auto422->323(DAT237/DWORD4/PTR82),native429->330. SourcePlan须完整actual renderer AST,426实际pin前缀与历史CAMP2恢复, 各NativeExact/ANALYSIS等值/Fn+1 fallback分类数量实算.

## 求助

语义无未决项. 独立semantic PASS之前不执行后态模型或实际实施.
