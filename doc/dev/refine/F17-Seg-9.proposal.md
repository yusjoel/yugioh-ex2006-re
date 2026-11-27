# Refine Proposal: F17-Seg-9 [080d3e50..080d4e8c)

日期: 2026-11-26。当前状态: 等待独立 semantic review。

唯一原语: `output/refine-run-20261120-f17/f17-seg9-semantic-primitives-v4.json`; SHA256 `29d22b377e30bce4a3e1925d6ccc7684eb6bae961736b7ff7633f3be033ebd26`。
前态: Root fresh full-before-final-v1, Main367Fn/1595word/6461state, Props46583, Tiny2121typed edges。所有原生 DTO、NULL、符号 ID 和引用来源直接绑定实际 getter。

## 段测绘

- 范围4156B, 24个既有函数, 106个既有word/106个自动名槽, 1739个指令单元, 29段zero共58B。
- 两处raw共56B, 全部28个半字入口的全ROM raw/THUMB+1扫描为0。全ROM半字BL和已定义B/BL/条件跳转/ADR进入任一raw字节均为0。

| 入口 | 当前名 | 提案名 |
|---|---|---|
| 080d3e50 | compare_zone_slot_card_stat_with_atk | compare_zone_list_card_attributes |
| 080d3f4c | compare_zone_slot_card_stat_with_level | compare_zone_list_card_races |
| 080d403c | sort_zone_slots_by_stat_insertion | sort_zone_slots_by_stat_selection |
| 080d4148 | sort_zone_slots_by_stat_quicksort | sort_zone_slots_by_stat_quicksort |
| 080d4268 | setup_zone_slot_sorted_view | setup_zone_slot_sorted_view |
| 080d4478 | tick_zone_card_list_state_machine | tick_zone_card_list_state_machine |
| 080d45fc | load_pack_card_tiles_to_vram | load_pack_card_outline_obj_tiles |
| 080d46a8 | render_pack_card_sprite_by_flip_state | render_pack_card_outline_obj |
| 080d48c8 | tick_pack_scroll_interp_step | tick_pack_scroll_interp_step |
| 080d4940 | set_pack_scroll_start_pos | set_pack_card_outline_position |
| 080d4978 | set_pack_scroll_step_mode | set_pack_card_outline_layout |
| 080d4988 | init_pack_scroll_animation | init_pack_scroll_animation |
| 080d49dc | init_pack_scene_bg_and_vram | init_pack_scene_bg_and_vram |
| 080d4a5c | dispatch_pack_card_image_render_by_state | dispatch_pack_card_image_render_by_state |
| 080d4af0 | fill_pack_card_slots_up_to_count | fill_pack_card_slots_up_to_count |
| 080d4b28 | render_pack_label_text_by_flags | render_pack_label_text_by_flags |
| 080d4b80 | render_pack_label_text_default_pair | render_pack_label_text_default_pair |
| 080d4b98 | tick_pack_card_image_scroll_forward | tick_pack_card_image_scroll_forward |
| 080d4c58 | tick_pack_card_image_scroll_back | tick_pack_card_image_scroll_back |
| 080d4d1c | load_pack_bg_tiles_and_palette | load_pack_bg_tiles_and_palette |
| 080d4d5c | render_pack_card_frame_to_slot | render_pack_card_frame_to_slot |
| 080d4d98 | render_pack_name_to_obj_sprite_row | render_pack_name_to_bg_tile_row |
| 080d4de4 | render_pack_card_name_to_sprite_row | render_pack_card_name_to_bg_tile_row |
| 080d4e48 | render_pack_owned_count_to_sprite_row | render_pack_owned_count_to_bg_tile_row |

## 数据块分类 (Rule2/3)

| 块 | 大小 | raw/THUMB+1 | 判定 |
|---|---:|---|---|
| 080d4124..080d4148 | 36B | 全18个半字入口均0/0 | §5.1, 保留原始ROM_INCBIN |
| 080d4964..080d4978 | 20B | 全10个半字入口均0/0 | §5.1, 保留原始ROM_INCBIN |

第一块解码形态为交换DuelCtx+2800两个u16条目(30B)、padding2B和基址池4B。第二块为写pack_ui_state+6BE低16(10B)、padding2B和池8B。这些描述不产生代码/函数/数据创建权限。Root fresh全部56字节的Instruction/DataAt/DataContaining/owner均NULL, TMode0, incoming为空。两个末端既有函数边界保持。

## 符号化计划 (R1/R2/R3)

- EQ52, REF_ADD35, REF_PRESERVE19。19条既有DATA中4条DEFAULT和15条USER_DEFINED, 全部完整保留。
- 106源槽转USER语义标签并写ASCII EOL。15个目标建立USER主符号, 11个既有USER目标完整保留。
- 12个新numeric和12个既有numeric复用; 14个新地址GNU equate, 06004000复用既有BG_CHAR_VRAM_CB2。
- 全部106逐槽动作及26目标完整DTO见 `.slots.md` 和原语; 没有datatype/ABI/body修改。

### 新numeric (复用优先已全量求值)

| 名称 | 数值 | 文件 |
|---|---|---|
| PACK_CARD_OUTLINE_X_OFF | 0x000006b2 | constants/card_info.inc |
| PACK_CARD_OUTLINE_Y_OFF | 0x000006b4 | constants/card_info.inc |
| PACK_CARD_OUTLINE_START_X_OFF | 0x000006b6 | constants/card_info.inc |
| PACK_CARD_OUTLINE_TARGET_X_OFF | 0x000006ba | constants/card_info.inc |
| PACK_CARD_OUTLINE_FRAME_TOTAL_OFF | 0x000006c2 | constants/card_info.inc |
| PACK_SCENE_RECORD_INDEX_REL_OFF | 0x000006ee | constants/card_info.inc |
| PACK_CURRENT_RECORD_INDEX_OFF | 0x000006fa | constants/card_info.inc |
| PACK_DESCRIPTOR_TABLE_PTR_OFF | 0x000006fc | constants/card_info.inc |
| PACK_CARD_ENTRY_LIST_PTR_OFF | 0x00000704 | constants/card_info.inc |
| PACK_SCENE_FLAGS_OFF | 0x00000724 | constants/card_info.inc |
| PACK_BG1CNT_INITIAL | 0x00001d86 | constants/card_info.inc |
| PACK_OUTLINE_OBJ_32X64_PACKED_ATTR | 0x000080c0 | constants/card_info.inc |

### 既有numeric复用

| 名称 | 数值 | 文件 |
|---|---|---|
| OAM_ATTR2_CHARNAME_MASK | 0x000003ff | constants/oam_attr.inc |
| DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF | 0x00002e42 | constants/duel_field.inc |
| DUEL_CTX_LIST_STEP_OFF | 0x00002f4d | constants/duel_field.inc |
| DUEL_CTX_ZONE_STATE_OFF | 0x00002f51 | constants/ewram.inc |
| DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | 0x00002f52 | constants/duel_field.inc |
| DUEL_CTX_LIST_CONTROL_2F53_OFF | 0x00002f53 | constants/duel_field.inc |
| DUEL_CTX_LIST_CONTROL_2F54_OFF | 0x00002f54 | constants/duel_field.inc |
| DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | 0x00002f56 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | 0x00002f57 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | 0x00002f58 | constants/duel_field.inc |
| DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK | 0xffe01fff | constants/duel_field.inc |
| DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | 0xffffe01f | constants/duel_field.inc |

## FUNC_RENAME / R5

10个当前误名订正按原语中的完整body/consumer/file:line证据执行。D3E50/D3F4C分别按record+8属性和record+4种族构键; D403C内层只选候选、每外层交换一次, 是selection sort。quicksort取首元素pivot并递归较小区, 大区tail-loop。
pack图形实际为蓝色outline, loader输入是OBJ tile索引; renderer输入r0是OAM priority, palette bank来自状态, pulse修改该bank内颜色14/15。80px资源与96px OAM拼接分别描述。
三条文本行函数写06000000 BG字符数据及0600E000地图, 因而改名为BG tile row。
67 PLATE=24当前+43段外; 段外42属于module17/18, 另1为module21 F68EC。所有旧名48处注释命中均覆盖; 唯一段外指令EOL是D62CE。ASCII注释<=500, 全部签名仅DOC_ONLY。

## R4 / R7

R4为空。没有新增Function、Instruction、TMode、DWORD或body扩展。外部资源/排序表按R3资源label+GNU equate+当前池DATA处理, 保护既有datatype/字节/共享consumer, 不切资产incbin。既有R7回调表09E5ABDC的7pointer+NULL不重复carve; 仅ABF0/ABF4指向两比较器的既有DEFAULT奇地址名自动随函数变更。

## DEFAULT派生与观测闭包

- D3E51/D3F4D保ID/source/namespace/type, 仅自动Function+1名称更新。
- 080D70D0保既有pointer DATA和动态符号ID; 目标0600D000建立USER后, 自动名由PTR_DAT变为PTR_pack_scene_bg_tiles_080d70d0。
- 全部2121typed边拓扑/类型/来源/operand/primary/multiplicity不变; 当前槽4个source-primary、目标1条边、两odd名及一个自动pointer源名精确投影。
- 121新USER和10Fn改名共131primary动作。13 DEFAULT目标+2原NULL目标导致global static38605/dynamic45852/total84457。新ID按实际getter验证唯一/不相交, 不假定连续。

## 消费者证据 (R6/R8)

- asm17:16877..16946 /17009..17073: 属性/种族key与spell/trap subtype map; confidence high。
- asm17:17101..17197 /17249..17356: selection/first-pivot quicksort; confidence high。
- asm17:17862..18214及R8三图: outline资源/坐标/布局/priority/palette; confidence high。
- asm17:18308..18382: outline当前位置、layout和插值起点/目标/帧字段; confidence high。
- asm17:18869..18882及asm23:15110..15112: header10与SVC12 LZ77 VRAM, 旧bios_huff_uncomp名称保护; confidence high。
- asm17:18949..19078及asm18相关callee: BG字符/地图和计数字符串; confidence high。
- R8 own-final-v1已实际view, ROM pointer/palette SHA与tile/map解码全核。D4D98 even唯一命中08AFEB26属于tb1295原始6bpp像素, 4800B完整对ROM, 不作为函数指针。

## §5.1 登记

两行登记必须落入活动模块文档: 080d4124/36B/Seg9/未引用u16交换leaf变体; 080d4964/20B/Seg9/未引用pack+6BE setter变体。登记只在Root落地进度阶段进行。

## 求助

none。执行/保存/导出/构建/ROM逐字节验证/Git由Root独占。

## 修订2独立审查闭合

9条R5 PLATE按独立body核验订正: D5CF0仅BG滚动、D733C地图slot、D7CD8/D7DBC限额分支直接step10并绕过正常刷新、D81B0/D8330负counter才完成且不渲染文本、D9694选择记录和overlay初始化、D9AE8不写scene step、D9C10 layout1/目标Y152/4帧。全部word/target/primary/引用/函数名/ABI/body动作不变。

Source registry已按当前1831条完整AST核对: 7条既有tuple替换, 60个原来缺失的pack tuple按入口追加, 1831->1891; 其余原tuple顺序和字段完整保留。

修订3仅补NF1所要求的地图slot尺寸4x8, 其余原语和落地动作保持修订2。

修订4仅订正既有R5 callee F68EC的r3打包参数: high16为Q8统一scale, low16为模128角度; F609C完整fresh before已在367函数scope内, 无需扩大任何原生动作。
