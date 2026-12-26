# Refine Proposal: F23-Seg-3b [0x08109788..0x081099f0)

处理 F23-Seg-3 跟进中的五个卡表图标集、三张值与图标项映射表。范围内函数为 `get_card_list_icon_sheet_item_ptr`、`map_value_to_card_list_icon_item`、`map_card_list_icon_item_to_value`，实际函数入口为 `08109788/08109848/0810991c`。原生 USER Function ID 和体大小依次为 `721/82 B`、`722/112 B`、`6011/112 B`。保留函数名、体、调用与相邻 `081099f0` 边界。

## 表根、资产及语义 (R6/R7)

| 表根和原长度 | 现行 USER 名 / ID | 新名 | 可验证用途 |
|---|---|---|---|
| `09e265b4` / `0x500` B | `card_list_icon_sheet_0` / `47941` | `card_list_card_action_icon_sheet` | 框 0..7/9，卡详情和移至 Trunk/Main/Side/Fusion 的操作。 |
| `09e26ab4` / `0x600` B | `card_list_icon_sheet_1` / `47933` | `card_list_category_action_icon_sheet` | 框 8，从卡详情与分类 1..5 中选择。 |
| `09e27bb4` / `0x500` B | `card_list_icon_sheet_3` / `47936` | `card_list_category_threshold_icon_sheet` | 框 0xc，设置最低分类。 |
| `09e280b4` / `0x900` B | `card_list_icon_sheet_4` / `47940` | `card_list_card_type_filter_icon_sheet` | 框 0xd，卡种类和组合种类。 |
| `09e289b4` / `0x400` B | `card_list_icon_sheet_5` / `47937` | `card_list_level_range_filter_icon_sheet` | 框 0xe，卡片等级区间。 |
| `09e60fec` / `0x14` B | `card_list_icon_map_3` / `47927` | `card_list_category_threshold_icon_map` | 分类阈值 ↔ 图标项，5 对。 |
| `09e61000` / `0x24` B | `card_list_icon_map_4` / `47951` | `card_list_card_type_filter_icon_map` | 卡种类过滤值 ↔ 图标项，9 对。 |
| `09e61024` / `0x10` B | `card_list_icon_map_5` / `47947` | `card_list_level_range_filter_icon_map` | 等级档位过滤值 ↔ 图标项，4 对。 |

日文 `09e60cc8` 与国际 `09e60e44` 各为 19 条 20 B 格框。读取 `+0` 的 sheet、`+6/+7` 网格大小、`+0xc` 的 s16 格项/回答索引以及 `+0x10` 并行文字逻辑 ID。`asm/23_sound_cardlist_libc.s` 的 `08109380`、`081093a8..081093ae` 使用格框字段选择图标，`0810983a..08109844` 对项目索引乘 `0x100` 后加 sheet 基址。文字 ID 在原 ROM `08000250` 起的 1651 项有序表中查找，`game_str_id_to_row` 返回索引，`draw_card_list_option_grid_caption` 据此从六语言表取文字。两个语言版本的对应格框把这些 sheet 和项目用在同一操作上。其不同的说明框位置仍随各表保存。

- 操作与分类图标。`080fe434/080fe44c` 打开卡详情或将卡移到回答指定的区域。`080fe49e/080fe4b6` 打开详情或调用 `assign_selected_card_category`。后一动作经 `080ffec0` 路径，在 `08103198` 更新库存字节的分类高半字节。证据为 F22 的回答分派与 F23 格项消费者。
- 三种过滤图标。F22 `080fe4f8/080fe51c/080fe540` 用反查值分别设置字段 0/1/2。`08104150..08104166` 对库存分类做下限比较，界面最高项的文案 `5 only` 仍走该比较。`08104178..081041d2` 根据卡数据字段 8 查种类及 Normal/Effect、Spell/Trap 组合。`081041de..08104228` 根据卡数据字段 5 比较 1..4、5..6、7 以上三个范围。置信度 high。

| 映射表原地址 | 顺序保持的原 `(value, item)` s16 对 |
|---|---|
| `09e60fec` | `(1,0) (2,1) (3,2) (4,3) (5,4)` |
| `09e61000` | `(0,1) (1,2) (2,7) (3,8) (7,4) (8,5) (240,3) (241,6) (-1,0)` |
| `09e61024` | `(-1,0) (0,1) (1,2) (2,3)` |

正查优先取首个 `value` 相等项，反查优先取首个 `item` 相等项。`(-1,0)` 对应 All，有别于格框项数组中由图标路径跳过的负项。全 ROM 任意源字节扫描中，五个图块表绝对基址各只有其一个池位置，三个映射表绝对基址各只有正、反两个池位置。五个 `graphics/bin/ui-misc/switch_sheets/case_*` 源文件已经分别与原 ROM 区间逐字节比较，五段共 7,424 B。映射表 72 B 核实际 `.hword` 和原 ROM 的顺序。`asm/rom.s:1305-1316,4267-4273` 的八个现有标签原址随名更新。五条 `.incbin` 路径、长度和所有资产原字节、映射项顺序继续使用原有源文件。

## 池操作与原生守卫 (R2/R3/R5)

| 池 | 现行后缀 / USER ID | 原 4 B | 实际 LDR | 新池标签 |
|---|---|---|---|---|
| `081097d8` | `sheet_0_97d8` / `47963` | `b4 65 e2 09` | `081097d4` | `lit_card_list_card_action_icon_sheet_97d8` |
| `081097e0` | `sheet_1_97e0` / `47964` | `b4 6a e2 09` | `081097dc` | `lit_card_list_category_action_icon_sheet_97e0` |
| `081097f0` | `sheet_3_97f0` / `47966` | `b4 7b e2 09` | `081097ec` | `lit_card_list_category_threshold_icon_sheet_97f0` |
| `081097f8` | `sheet_4_97f8` / `47967` | `b4 80 e2 09` | `081097f4` | `lit_card_list_card_type_filter_icon_sheet_97f8` |
| `08109800` | `sheet_5_9800` / `47968` | `b4 89 e2 09` | `081097fc` | `lit_card_list_level_range_filter_icon_sheet_9800` |
| `081098a4` | `map_3_98a4` / `47979` | `ec 0f e6 09` | `0810989c` | `lit_card_list_category_threshold_icon_map_98a4` |
| `081098b0` | `map_4_98b0` / `47980` | `00 10 e6 09` | `081098a8` | `lit_card_list_card_type_filter_icon_map_98b0` |
| `081098bc` | `map_5_98bc` / `47981` | `24 10 e6 09` | `081098b4` | `lit_card_list_level_range_filter_icon_map_98bc` |
| `08109978` | `map_3_9978` / `47987` | `ec 0f e6 09` | `08109970` | `lit_card_list_category_threshold_icon_map_9978` |
| `08109984` | `map_4_9984` / `47988` | `00 10 e6 09` | `0810997c` | `lit_card_list_card_type_filter_icon_map_9984` |
| `08109990` | `map_5_9990` / `47989` | `24 10 e6 09` | `08109988` | `lit_card_list_level_range_filter_icon_map_9990` |

旧槽标签的公共前缀为 `lit_card_list_icon_`。所有 11 池均为 `/undefined4`，各有一条表中 LDR 发出的 `DEFAULT READ` operand 1 主入边和相应 `USER_DEFINED DATA` operand 0 主出边，均无 equate。8 个表根均为已有 USER 主符号，原生表根无定型数据。19 个符号原址更名并保留 ID 与主次关系。依原表保留全部 DATA 目标、入出引用属性及字宽。GAS 转译用同址目标名钉住 11 个 `.word` 与对应 LDR。原 EOL 已指出表编号、数据格式或查找方向，把编号处补为确切用途即可。

| 地址 | ASCII EOL |
|---|---|
| `081097d8` | `Card action sheet 0. Five 0x100-byte icons for card details and deck section actions.` |
| `081097e0` | `Category action sheet 1. Six 0x100-byte icons for card details and category selection.` |
| `081097f0` | `Category threshold sheet 3. Five 0x100-byte icons for the minimum category filter.` |
| `081097f8` | `Card type filter sheet 4. Nine 0x100-byte icons for type and combined type choices.` |
| `08109800` | `Level range filter sheet 5. Four 0x100-byte icons for level range choices.` |
| `081098a4` | `Five category threshold pairs in value and item order. Return the item for the matching value.` |
| `081098b0` | `Nine card type filter pairs in value and item order. Return the item for the matching value.` |
| `081098bc` | `Four level range filter pairs in value and item order. Return the item for the matching value.` |
| `08109978` | `Five category threshold pairs in value and item order. Return the value for the matching item.` |
| `08109984` | `Nine card type filter pairs in value and item order. Return the value for the matching item.` |
| `08109990` | `Four level range filter pairs in value and item order. Return the value for the matching item.` |

`08109788` 的 plate 中 5 个 sheet 名、`08109848` 的 plate 中 3 个 map 名按表替换，其他文字和表项顺序保持。同步现行 `doc/dev/eval/08109788.plate.txt`、`doc/dev/eval/08109848.plate.txt`，`0810991c` 的反查 plate 已按当前语义说明且无旧目标名，作为原样守卫。跳表、其他 sheet、映射表与 `doc/dev/naming-proposals.csv` 无新增或改名。

## 验证边界

`ref_scan.py scan --module asm/23_sound_cardlist_libc.s --range 0x08109788 0x081099f0` 返回 `blocks=0`。原段 616 B 包含既有对齐，其 SHA256 为 `c1af92a69fe66a4cbd313753e54c34f8a5aa9e2f9b58ff1d1a69e2f15314800f`。11 个池字、独立解码的全部 11 条 LDR、三个函数的原生身份及八个资源对象的逐段原始摘要已绑定到计划。保留 F23-Seg-3 原范围外的零引用记录。落地后回读 Ghidra、汇编及五个 `.incbin` 的实际产物，复核 72 B 映射原字节和整 ROM 33,554,432 B，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
