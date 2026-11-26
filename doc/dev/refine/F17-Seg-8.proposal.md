# Refine Proposal: F17-Seg-8 [080d2ef4..080d3e50)

日期: 2026-11-26。范围3932B, 10个既有Function, 141个池字, 141个数据自动名, 段内raw为0。本文为静态语义方案; 实际Program、保存、源码落地、构建与Git由Root执行。正式原语和第一阶段清单以本文末尾绑定记录为准。

## 段测绘

段内源码1741个带地址单元共3898B, 另17处零对齐34B, 合计3932B, 全部逐字节匹配原ROM。141池字由142条PC相对LDR读取; 67个BL目标按Thumb编码独立核对。121个普通LAB、78处高寄存器操作及全部既有指令、Function body和ABI保持。

141个自动名含 `PTR_card_stats_table_080d3e08`; 不能只计DAT/DWORD前缀。完整逐槽数值、标签和EOL列于同名slots文档。三个共享入口D3820/D3826/D3828没有各自的push序言, 必须按真实Function入口列入测绘。

## 数据块分类 (Rule 2/3)

段内没有ROM_INCBIN或.byte块, 不新增R4, 不登记零引用块。全ROM按所有字节偏移扫描10个Function入口的raw和THUMB|1值: 前五个Function均为0/0; 后五个比较器各有一个odd引用, 集中于外部 `09e5abdc..09e5abfc` 比较回调表。该正引用表已由Root批准纳入本段R7。

| 块 | ref-scan | 判定 | 理由 |
|---|---|---|---|
| 09e5abdc..09e5abfc, 32B | 表基址raw=2, odd=0; 当前5个回调odd各1 | carve | 两个排序消费者按style-1索引, 加载r2后通过invoke_r2执行BX r2; 不是未引用数据 |

## 符号化计划 (R1/R2/R3)

141个段内池字分为87个EQ、47个新增DATA引用和7个既有DATA引用保留。所有141源槽创建全局USER主标签。22个目标中, 18个既有USER的ID、名字、来源和namespace保持; 新建两个OBJ缓存目标、名称排序键表和外部回调表基址共4个USER主标签。

外部R7链接源D40E4/D41E4只新增DATA引用、ASCII EOL和按名导出表达式。它们的DEFAULT主标签、ID、DataType和所有旧引用保持, 不计入本段自动名清除。七个既有回调Pointer及其DEFAULT odd DATA引用完整保留; 只在NULL单元09E5ABF8创建一个DWORD, 不为NULL创建符号或引用。

合计145个新USER, 148个主符号变化地址含3个Function改名。全部旧static ID保持, 除明确批准的3个Function名字变化; 自动派生的 `compare_zone_list_card_categories+1` 保持原D3DC5 DEFAULT符号ID、来源、类型和namespace。

### EQ_SLOTS

先独立求值当前source279中的6678个定义, 包括6665个.equ和13个.set, 无未解项。复用12个数值常量, 新建4个数值常量, 所有值逐槽比对ROM。具体消费者和全部同值别名集合见正式原语与slots文档。

8C08的bit15选择扩大字形mask, 先以调色板索引8绘制轮廓; 0C07随后以索引7绘制普通前景。300个字形样本的mask包含关系以及字库指针/步长经独立核验。短名8008/7两个pass也遵循相同角色。当前方案已统一修正相关常量名、槽标签与EOL, 不把轮廓称为前景或把普通前景称为阴影。

### REF_SLOTS

四个新目标分别为 `zone_card_list_entry_name_obj_tiles`, `zone_card_list_entry_icon_obj_tiles`, `card_name_sort_keys`, `zone_card_list_compare_callbacks`。前两个为五行环形OBJ缓存, 名称位于06013C00, 右侧图标位于06013C20, 每逻辑entry按index mod5选择128B横向偏移, OBJ行距为400。名称排序键表由当前列表和既有deck比较器共同消费, 不限定为当前UI私有数据。

四个旧CARD_FRAME图集别名保留。R8实读证明它们在当前消费者中分别是20种族tile/palette和6种魔陷细分tile/共用palette; 语义说明写入槽EOL, 不扩展为历史USER全局改名。

### FUNC_RENAME

| 地址 | 旧名 | 新名 | 消费者理由 |
|---|---|---|---|
| 080d3820 | advance_zone_card_anim | tick_zone_card_list_filter_and_exit_frame | BL过滤输入后B共享父栈出口; 没有本地frame |
| 080d3830 | render_zone_slot_card_icon_tile | render_zone_card_list_entry_name_or_icon | 一个逻辑entry可绘名称、属性、种族或魔陷细分图标 |
| 080d3dc4 | compare_zone_slot_card_stat_pair_win | compare_zone_list_card_categories | hidden key为9, visible key来自subtype类别表; 返回first-second, 9不是成功状态 |

其余四个比较器保留现名, PLATE明确其名称键、ATK、DEF和level的取值、隐藏/魔陷哨兵及相减顺序。所有签名仅DOC_ONLY, 不写native ABI。

### PLATE (R5)

10个本段Function重写PLATE, 另按Root批准订正直接callee F37D4一条参数PLATE, 共11条。F370C仅纳入完整fresh保护, 不改其名字或注释。

F37D4的r0为目标tile地址, 源与宽高来自gFontJpCtx; r2入口值被覆盖。普通路径以r1低nibble作非零背景预填, r1为0时保留背景; context+14 bit7路径转F370C, 按非零源mask位置使用u16(r1)的低/高byte覆写目标, 即使r1为0也写0。两个路径的目标tile行距均为400。完整ASCII文本见plates文档。

全部154条注释为ASCII且不超过500字符: 141池字EOL、2条外部data EOL和11条PLATE。不新增instruction EOL。完整271个Function注释扫描只发现两个本段PLATE引用这三个旧函数名, 均已覆盖。

## carve计划 (R7)

把asm/rom.s中独立 `.incbin "roms/2343.gba", 0x1E5ABDC, 0x20` 替换为结构化比较回调表。七项必须是Function+1, 末项为0。前七项既有Pointer类型和DEFAULT引用不重建, 后续两个FunctionD3E50/D3F4C仅保护现名、body和ABI。前置step表和后置pack-card-lists include以及09E5ABFC边界保持。

## disasm计划 (R4)

无。本段raw0, 不设置TMode、不反汇编、不扩展body、不创建Function, 不继承Seg7的未来NULL指令请求。

## 新增constants与全局

新建4个numeric EQU和3个地址EQU, 复用现有inc; 回调表使用asm/rom.s结构化label, 不另造同值EQU。card_stats_table复用data/card-stats.s既有label。完整列表和原生EQ before记录由正式原语给出。

## 5.1登记

无。外部32B表有正引用并完整carve。

## 消费者证据 (R6)

- asm/17_duelfield_pack_frame.s:14773起, D2EF4完整体: 有效可见数上限5, packed mode分派、滚动窗口及aux membership; 通过共享出口返回frame状态。high。
- 同文件:15992起, D3820/D3826/D3828: B和BL均可进入共享出口, 它们使用父Function的r4-r7/LR栈帧, 不回到局部BL下一条。high。
- 同文件:16008起, D3830完整体: 先清4x2 OBJ tile; style0/1名称、6属性、7种族或细分; 长名JP2字形/非JP4字节。high。
- 同文件:230/235/244/250/256, CBF58记录生产者: record+4 race, +8 attribute, +10 level, +14 signedATK, +18 signedDEF; runtime card_stats_table的dummy首行20B必须计入偏移解释。high。
- 同文件:16420起, 五个比较器完整体: 明确u16输入截断、隐藏哨兵和相减方向; D3DC4类别键不能作win状态。high。
- 同文件:17135/17253, D403C/D4148: style为u16+2F52的bits12:5共8位, 减1后索引比较表, 通过invoke_r2分派; 没有本地range检查。high。
- asm/20_anim_jp_tileblit.s:20544起及F370C完整体: F37D4真实参数和两种目标写入路径。high。
- 08103CD8/08103CE6/08104102/08104110: 既有deck比较器使用同一六语言u16名称排序键表。high。

## 原生观测与守卫

Root完整before覆盖271个Function、1530word、5903state、37121条指令属性和20150条闭包行; 2121条typed pointer边全部保护。2478个显式Properties请求中2144个必须为真实Instruction, 334个为从实际Saved7后态继承的NULL; Main包含全部Properties地址, Tiny seeds与Main slots完全相同。只有两个typed source primary更新和一个Function+1自动名字投影, 不改变旧typed拓扑、引用类型、operand、来源或primary。

## 求助

无。独立语义审查与完整POST模型通过后, 由Root执行实际落地及33554432B ROM逐字节验证。

## 机器绑定与附表

### Function inventory

| Entry | Current name | Current body bytes |
|---|---|---:|
| 080d2ef4 | tick_zone_card_list_view | 1960 |
| 080d3820 | advance_zone_card_anim | 6 |
| 080d3826 | signal_zone_tick_done | 2 |
| 080d3828 | exit_zone_tick_frame | 6 |
| 080d3830 | render_zone_slot_card_icon_tile | 694 |
| 080d3b6c | compare_zone_slot_visibility_pair | 112 |
| 080d3bf0 | compare_zone_slot_stat_with_type_alt | 152 |
| 080d3c8c | compare_zone_slot_card_stat_pair | 152 |
| 080d3d28 | compare_zone_slot_card_stat_pair_alt | 152 |
| 080d3dc4 | compare_zone_slot_card_stat_pair_win | 124 |

### New numeric EQU definitions

| Name | Value | File |
|---|---|---|
| DUEL_CTX_LIST_WINDOW_SELECTION_TEST_MASK | 0x1fffe000 | constants/duel_field.inc |
| ZONE_CARD_LIST_NAME_OUTLINE_GLYPH_PARAM | 0x00008c08 | constants/duel_field.inc |
| ZONE_CARD_LIST_NAME_FOREGROUND_GLYPH_PARAM | 0x00000c07 | constants/duel_field.inc |
| ZONE_CARD_LIST_ENTRY_ICON_TILE_BASE | 0x000001e1 | constants/duel_field.inc |

### Reused numeric definitions

| Name | Value | File | Slots |
|---|---|---|---:|
| DUEL_CTX_LIST_CONTROL_2F53_OFF | 0x00002f53 | constants/duel_field.inc | 13 |
| DUEL_CTX_LIST_CONTROL_2F54_OFF | 0x00002f54 | constants/duel_field.inc | 20 |
| DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | 0x00002f58 | constants/duel_field.inc | 7 |
| DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | 0x00002f57 | constants/duel_field.inc | 4 |
| DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | 0xffffe01f | constants/duel_field.inc | 14 |
| DUEL_FIELD_PRNG_ANIM_FLAG_OFF | 0x00000222 | constants/ewram.inc | 1 |
| DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | 0x00002f56 | constants/duel_field.inc | 13 |
| DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK | 0xffe01fff | constants/duel_field.inc | 2 |
| DUEL_CTX_ZONE_STATE_OFF | 0x00002f51 | constants/ewram.inc | 2 |
| DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | 0x00002f52 | constants/duel_field.inc | 1 |
| GSETTINGS_OFFSET | 0x00006c2c | constants/name_input.inc | 2 |
| CARD_DESC_RENDER_PARAM | 0x00008008 | constants/card_info.inc | 1 |

### New target definitions

| Address | Name | GNU definition |
|---|---|---|
| 06013c00 | zone_card_list_entry_name_obj_tiles | constants/gba_mem.inc |
| 06013c20 | zone_card_list_entry_icon_obj_tiles | constants/gba_mem.inc |
| 09832604 | card_name_sort_keys | constants/rom_data.inc |
| 09e5abdc | zone_card_list_compare_callbacks | asm/rom.s |

### Exact R7 cells

| Address | Raw word | GNU expression | Native action |
|---|---|---|---|
| 09e5abdc | 0x080d3b6d | `compare_zone_slot_visibility_pair+1` | PRESERVE_EXACT_EXISTING_POINTER_DATATYPE |
| 09e5abe0 | 0x080d3bf1 | `compare_zone_slot_stat_with_type_alt+1` | PRESERVE_EXACT_EXISTING_POINTER_DATATYPE |
| 09e5abe4 | 0x080d3c8d | `compare_zone_slot_card_stat_pair+1` | PRESERVE_EXACT_EXISTING_POINTER_DATATYPE |
| 09e5abe8 | 0x080d3d29 | `compare_zone_slot_card_stat_pair_alt+1` | PRESERVE_EXACT_EXISTING_POINTER_DATATYPE |
| 09e5abec | 0x080d3dc5 | `compare_zone_list_card_categories+1` | PRESERVE_EXACT_EXISTING_POINTER_DATATYPE |
| 09e5abf0 | 0x080d3e51 | `compare_zone_slot_card_stat_with_atk+1` | PRESERVE_EXACT_EXISTING_POINTER_DATATYPE |
| 09e5abf4 | 0x080d3f4d | `compare_zone_slot_card_stat_with_level+1` | PRESERVE_EXACT_EXISTING_POINTER_DATATYPE |
| 09e5abf8 | 0x00000000 | `0` | CREATE_DWORD_ONLY_IF_EXACT_UNDEFINED4_BYTES |

```asm
.global zone_card_list_compare_callbacks
zone_card_list_compare_callbacks:
    .word compare_zone_slot_visibility_pair+1
    .word compare_zone_slot_stat_with_type_alt+1
    .word compare_zone_slot_card_stat_pair+1
    .word compare_zone_slot_card_stat_pair_alt+1
    .word compare_zone_list_card_categories+1
    .word compare_zone_slot_card_stat_with_atk+1
    .word compare_zone_slot_card_stat_with_level+1
    .word 0
```

### Frozen semantic authority

- `f17-seg8-semantic-primitives-v2.json`: 2960698B, SHA256 `9d161d977608b0aad19f4405475dc51b36d7d71cab12de5dfc911ba3bc7c409f`.
- `root-seg8-full-before-final-v2.json`: 4305B, SHA256 `8efc45cc90d1e26f202e64e16807178ccda41559a562a93387095d09e8151e14`.
- `f17-seg8-full-scope-partial-manifest-v3.json`: 54804B, SHA256 `96b4cd365c2602bf46c6b01ac25389327edd19cd5dbf6ee033ebd90822410954`.
- `f17-seg8-r8-evidence-final-v3.json`: 25935B, SHA256 `bf484b950fd99a7acb78abaa0d578cf55c6546d184e5d5dfb658583ce64d3958`.
- `f17-seg8-R5-scope-supplement-final-v1.json`: 76738B, SHA256 `c72e7885fd868f8e561323513ecffb41a9052b1b32b6cecd894ce62ce02aa6da`.

### Executor report

EQ=87; REF_ADD=47 plus2 externalR7 links; REF_PRESERVE=7 plus7 R7pointer refs; FUNC_RENAME=3; PLATE=11; newUSER=145; primary addresses=148; carve=1 external32B table; disasm=0; section5.1=0; newGNU=7. Help: none. ActualProgram/source/build/Git: Root only.
