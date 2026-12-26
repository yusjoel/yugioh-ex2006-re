# Refine Proposal: F18-Seg-9b [0x080ddd3c..0x080ddde4)

专项补录 `R5-F18-PASSWORD-ENTRY-DDDD4-01`。本段以现有 `asm/18_pack_card_info.s` 为基线，订正 Get Cards 菜单两层入口的名称及其引用。区间覆盖两处已有入口并止于右端池字之后，逐地址核对派发至显示初始化的路径。

## 段测绘

| Thumb 入口 | 现行名 | 动作 |
|---|---|---|
| `080ddd3c` | `enter_pack_scene_from_shop` | 订正名称与 plate，指令区间 `[080ddd3c,080ddd56)`。 |
| `080ddd5c` | `dispatch_pack_page_state` | 共用页面分派，现名保留。 |
| `080dddb0` | `return_pack_page_step_complete` | 三套序列共用的常量返回叶函数。 |
| `080dddb4` | `tick_pack_scene_entry_sequence` | `09e49578` 序列入口。 |
| `080dddc4` | `tick_pack_list_entry_sequence` | `09e49588` 序列入口。 |
| `080dddd4` | `tick_pack_shop_entry_sequence` | 订正名称与 plate，指令区间 `[080dddd4,080ddde0)`。 |

六个既有池字位于 `080ddd58/080ddd8c/080ddd90/080dddc0/080dddd0/080ddde0`，GAS 均已有符号。段内 162 B 的现行指令和数据编码以及 6 B 零对齐逐字节与原 ROM 相符。`ref_scan.py scan --module asm/18_pack_card_info.s --range 0x080ddd3c 0x080ddde4` 输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。右界取 `080ddde4`，其后的既有 §5.1 记录在本段外。已有对齐和 §5.1 处理沿用 F18-Seg-9，R4、R7 carve 和新增 §5.1 均为空。

## 入口指针与消费者 (R6)

| 偶址入口 | 全 ROM 任意字节位置 raw 偶值 | 全 ROM `THUMB\|1` | 实际来源 |
|---|---:|---|---|
| `080ddd3c` | 0 | `09e49598 → 080ddd3d`，仅这一处 | 专用四项序列的第 0 项，`asm/rom.s:2164-2169`。 |
| `080dddd4` | 0 | `09e5ed10 → 080dddd5`，仅这一处 | `get_cards_rows[1].row_init_fn`，`data/main-menu.s:76-82`。 |

对两个指令区间分别运行 `ref_scan.py scan --block 0x080ddd3c:0x1a --block 0x080dddd4:0x0c`，两块均报 `NEEDS_REVIEW`，仅有表中两个数据区 word 入边，直接 BL/B 零命中。源码中的两个 `.word` 与 ROM 记录及以下真实间接调用相符。表值各自仍为函数首地址 `+ 1`。Ghidra 只读检查确认两个表项原址都未定型、均无原生出边，表项的符号引用在构建侧更新。

1. `data/main-menu.s:125-133,174-182` 中标准和替代布局的 Get Cards 主项均使用 `get_cards_rows`。原 ROM `09e5ed04..09e5ed14` 的四个 word 是 `00000bcc 080dddc5 00000bcd 080dddd5`，第 1 项标题 `0x0bcd` 为 `PASSWORD`。`tick_main_menu_scene` 的 case `0x11` 按主项宽度 20 B 取 `page+0xc` 的子项表，按 8 B 步长定位选中子项，在 `080e841e` 读 `row+4`，`080e8420` 调用 `invoke_r0`（`asm/19_pack_eligibility_anim.s:18879-18898`）。
2. `080dddd4` 从 `080ddde0` 载入固定表地址 `09e49598`，以该地址调用 `tick_pack_page_step` 并转发其返回值（`asm/18_pack_card_info.s:16661-16669`）。驱动从 `gPrng+0x204` 半字的 bits 13:6 取步号并通过 `invoke_r0` 调用表项（同文件 `16403-16436`）。原表四词依次为 `080ddd3d 080ddd5d 080dddb1 00000000`。
3. `080ddd3c` 先调用共用的 `init_pack_scene_full_state`，再写 `pack_ui_state+0x02` 的 u16 为 2，并置 `+0x08` 字节 bit 1，固定返回 1（`asm/18_pack_card_info.s:16571-16587`）。共享驱动随后按返回值推进序列。`dispatch_pack_page_state` 读同一个 `+0x02` 选择下一层，`09e495a8[2]=080e0fb9` 进入现有 `dispatch_password_entry_substep`（同文件 `16589-16617`，`asm/rom.s:2170-2175`）。
4. `dispatch_password_entry_substep` 按 `pack_ui_state+0x04` 的 u16 索引表 `09e495f4`。表前两项 `080dfb51 080dfc19` 指向 `init_password_ui_animation_state` 和 `init_password_entry_display`。显示函数的 `080dfc34` 调用 `render_password_entry_screen`，后者的提示字符串槽 `080de72c` 值为 `0x1389`（`asm/19_pack_eligibility_anim.s:3691-3714,1138-1153`，`asm/rom.s:2194-2198`，`asm/18_pack_card_info.s:17541,17895-17896`）。

在同一用户原 ROM 上从 Get Cards 选择 Password，采集记录的 `password` 行给出 `(首次帧, 调用次数)`。入口 `080dddd4=(891,75)`，初始化 `080ddd3c=(891,1)`，共用分派 `080ddd5c=(900,74)`，标题显示初始化 `080dfc18=(907,1)`。菜单表来源、静态状态写入、实际运行顺序三者一致，置信度 high。

## 符号和注释计划 (R2/R3/R5)

| 地址 | 现行函数名 | 新函数名 |
|---|---|---|
| `080ddd3c` | `enter_pack_scene_from_shop` | `init_password_entry_transition` |
| `080dddd4` | `tick_pack_shop_entry_sequence` | `tick_password_entry_sequence` |

`init` 对应一次性重置和页面选择，`tick` 对应菜单的逐次调用与驱动返回值转发。两个入口均已有原生 USER 函数，符号 ID 分别为 5733/15900。按址改名和重写 plate，保留函数体、调用约定和引用属性。已定名的 `init_password_entry_display` 归后续显示阶段。口径限定在此路径，保留三套序列共用的 `init_pack_scene_full_state`、`tick_pack_page_step`、`dispatch_pack_page_state`、`return_pack_page_step_complete`、`pack_ui_state` 和 `pack_page_state_callbacks`。表 `09e495a8` 的第 0/1 项仍分别分派 `dispatch_pack_exchange_substep` 和 `tick_pack_shop_scene_step`，函数和相关共享命名按各自消费者保留。

| 地址 | 专用数据现名 | 新名或导出名 | 整数原值 / 目标 |
|---|---|---|---|
| `080ddd58` | `pack_shop_entry_ui_state_base_080ddd58` | `password_entry_transition_ui_state_base_080ddd58` | `03005850` / `pack_ui_state` |
| `080ddde0` | `pack_shop_entry_callbacks_ptr_080ddde0` | `password_entry_sequence_callbacks_ptr_080ddde0` | `09e49598` / 序列表基址 |
| `09e49598` | `pack_shop_entry_page_callbacks` | `password_entry_sequence_callbacks` | 原四项专用表 |

当前工程只读检查确认两池均已使用表中的现行主 USER 名，符号 ID 分别为 42531、42536，数据类型分别为 `/undefined4` 和 `/dword`。原址改名并替换 EOL，保留符号记录及字宽。保留 `080ddd3e→080ddd58`、`080dddd6→080ddde0` 两条 `DEFAULT READ` operand 1 主引用，以及两池至 `03005850`、`09e49598` 的 `USER_DEFINED DATA` operand 0 主引用。两池各自只有这一条装载入边。专用序列表根为 USER 主符号 ID 42586，未定型，随同改名。整张表 `[09e49598,09e495a8)` 排在 `09e49588` 的共用派发序列后，新版表名与下游 `password_entry_step_callbacks` 区分。

### ASCII plates 和池说明

- `080ddd3c` `First callback of password_entry_sequence_callbacks. Initialize the shared pack scene, set u16 pack_ui_state+0x02 to page 2, and set bit 1 at pack_ui_state+0x08. Return 1 to advance to the shared page dispatcher.`
- `080dddd4` `Run the Password submenu entry sequence from Get Cards. Pass password_entry_sequence_callbacks to tick_pack_page_step and return its result. The sequence initializes the transition, dispatches the selected page, then runs the completion callback before the NULL terminator.`
- `080ddd58` `Shared UI state for the Password transition. Select page 2 and set bit 1 of the flags byte.`
- `080ddde0` `Fixed Password entry sequence with the transition, shared page dispatcher, completion callback, and NULL.`

## 落地和逐字节验收

1. 在 Ghidra 原址改名两处函数、两处池及专用表根，更新两处函数 plate 和两处池 EOL。回读五个原符号记录、两个函数体、两个池的数据类型与引用、两个表项和入口指针的原址原值。导出并拆分模块，在 `asm/18_pack_card_info.s` 统一显示名、LDR 引用和说明。
2. `asm/rom.s:2164-2169` 的 `.global` 与表根改用 `password_entry_sequence_callbacks`，第 0 项改为 `.word init_password_entry_transition+1`。其余三项仍对应既有共享分派、常量返回和零。`doc/dev/naming-proposals.csv:4004,4009` 只替换相同地址的 `name` 列。此次 proposal 记录两份新版 plate，早期提案、评审和旧版 plate 文件作为历史证据保留。
3. 更新真正的生成来源 `tools/rom-export/export_main_menu.py:72-75` 的 `INIT_FN_LABEL[0x080dddd4]`。同文件 `88-98,174-193` 从原始奇指针取偶地址查名，再生成 `label + 1`。用原生成器在隔离输出中仅替换映射名后，重生成结果与当前 `data/main-menu.s` 的差异正好是第 82 行的一处函数名。`tools/rom-export/export_all.py:76` 已纳入该生产者。同步范围限定当前原生定义、有效源引用、CSV、plate、生成器和派生源，旧符号无兼容别名。同步进度和 backlog 由落地阶段记录。
4. 构建原 ROM 后比较全 `33,554,432` B，并检查新 Ghidra 导出、两张表的原值和 `data/main-menu.s` 的生成可复现性。实际二进制锚点为 `09e49598=080ddd3d`、`09e5ed10=080dddd5`、`080ddd58=03005850`、`080ddde0=09e49598`。两处中间既有分派和显示节点的地址不受影响。
