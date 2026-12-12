# F22-Seg-1 独立评审

基线 `4ad60efe`。核验对象：[提案](F22-Seg-1.proposal.md)（SHA256 `17340ad347d01e38c24cf11aa57e662b04d3c2b8e2d9ee7b87b2d8f593266ddb`）和落地用的 `output/ghidra-runs/F22-Seg-1/plan.json`（SHA256 `87997d4e1a4b8a497638913f0d6bbd10eb1c62a18884990b9513a37c7646f4c9`）。提案非空，不含 `[降级]/[跳过]/[待补全]`，前置检查通过。独立读取 `roms/2343.gba` 共 33,554,432 B，SHA1 为 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。段 `[080fdd3c,080ff430)` 5,876 B，原字节 SHA256 为 `d24dfb01a61e825938b36b8af24b7d208fd69fcfdf415c4f9dc2fc7900b9411b`。

## C1–C13

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`split_manifest.tsv:30-31` 给出模块范围 `[080fdd3c,081078d4)`。`route.json` 共十段，首尾相接无空洞，末段止于 `081078d4`。十个起点都在 `module-native.json` 的 139 个函数入口中，源码中均为函数标签（`init_puzzle_scene_or_pack_by_ewram_flag`、`return_one_scene_card_list`、`render_card_list_entry_row` …… `update_card_info_name_display`）。不在 `080fefaa/080ff418/080ff41a` 切段的理由成立：`080fefa6` 的 BL 返回后顺序落入 `080fefaa`，该处没有入栈；`080ff414..080ff416` 顺序落入 `080ff418`，后者再落入 `080ff41a`。现有 15 条 BL 和 36 条 B 指向 `080fefaa`，2 条 BL 和 4 条 B（`beq` 1、`b` 3）指向 `080ff418`，1 条 BL 指向 `080ff41a`，全部出自 `080fe308` 函数内部，与提案一致。|
|C2 原始块归属|✅|段内仅一处 `ROM_INCBIN 0xfe430, 0x1e2`（`asm/22_cardlist_scene.s:891`），提案按反汇编处理。另有 18 处 `.zero 0x2`，ROM 原字节均为 0，全 ROM 偶值和奇值扫描都为 0 次。|
|C3 全 ROM 引用|✅|`[080fe430,080fe612)` 不进 §5.1。自扫偶值：`080fe430` 9 次、`080fe4ca` 2 次，`080fe49a/4f4/518/53c/560/584/5a8/5d2` 各 1 次，来源全部在 `080fe3e4..080fe42c` 跳表内。奇值命中 2 次，见 C12，均不是真实消费者。|
|C4 字值|✅|按 plan.json 读 82 个池槽，逐个读 ROM 小端 4 字节，全部相符；19 个跳表项也与 ROM 相符。提案 §五 的 82 行与 plan.json 逐字段一致（原值、类型、符号、槽名、EOL）。|
|C5 常量复用|❌|`GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET`、`NAME_INPUT_PAGE_STATE_CLEAR`（注释即 gPrng+0x204 bits 21:14）、`GSETTINGS_OFFSET`、`DISPCNT_*` 的复用同域；`GPRNG_STEP_CTR_MASK` 的注释写的是 +0x202，但 F21 已在 `asm/21_font_title_scene.s:16133..16497` 的 gPrng+0x204 路径中使用它，本段沿用 F21 先例可以接受。问题：`bg_character_block2_base`、`vram_bg_charblock3_base`、`BG_PALRAM_SLOT_9_BASE` 在 Ghidra 中**不是 equate**（`all-equates.json` 3,230 项中没有），而是 `06008000/0600c000/05000120` 处的 USER 标签（`native-before.json` targets）。plan.json 把它们列入 `reused_equates`，用 EQ 落地，实际会新建三个与标签同名的 equate。F16-Seg-9、F18-Seg-2、F18-Seg-7 对这三个名字都用 REF。见修改项 1。另外 0x107 已有同域的 `PACK_TEXT_FOREGROUND_PARAM`（`constants/card_info.inc:2413`，JP 文本渲染的字形参数），0xfffc 已有 `MENU_BG1_HOFS_MINUS4`，提案没有说明不复用的原因。见修改项 6。|
|C6 命名|✅|82 个槽名、21 个目标标签、7 个新函数名和 2 个 F21 槽名都符合 `^[a-z][a-z0-9_]+$`（`gCardListState/gCardListView` 按 EWRAM 全局约定），127 个名字互不相同。与 `asm/*.s`、`data/*.s` 的所有标签、`constants/*.inc`/`include/*.inc` 的 `.equ` 以及 Ghidra equate 均无冲突。15 个新常量名在 Ghidra 和 inc 中都没有，同值也无其他同域名字（0x107、0xfffc 除外，见 C5）。|
|C7 引用接通|❌|21 个 `target_labels` 与 REF 槽一一对应。`card_list_slot_type_case_table` 和 10 个跳表目标替换原有动态 `DAT_` 名；`gCardListState/gCardListView` 替换 `DAT_0202a4d0/DAT_0202f3c0`；7 个段外数据目标替换 `DWORD_09e5…/09e60…` 并在 `rom.s` 切出。`EXISTING` 中的 4 个 USER 标签都存在且值相符。C5 中的 4 个槽（`080fe018/080fe188/080fe01c/080fe1e4`）应改为 REF，接到现有 USER 标签。|
|C8 现名随动|❌|段内 plate/EOL 全部使用新名，没有 `FUN_/DAT_/DWORD_/PTR_` 残留，也没有 7 个旧名。段外有两处问题：(a) F21 `080fc850` 的 EOL 仍为 "Install the Thumb game text handler when leaving the erase warning."，改名后语义已经过时；(b) 提案规定 `tick_card_list_scene_frame` "只在调用 080fe308 的函数注释内替换"，这会漏掉 `asm/22_cardlist_scene.s:3764`。该处是被调函数 `update_card_list_scroll_page_state`（080ffaf8）的 plate，原文为 "tick_card_list_scene_frame (FUN_080fe308)"，指的就是本函数。plan.json 也没有段外注释同步清单。见修改项 5。|
|C9 ASCII|✅|11 份 plate、82 条 EOL 全部为 ASCII（plan.py 也做了 `encode("ascii")` 断言）。|
|C10 表与指针|✅|`09e5fd84` 的 7 个字依次为 `080fddd1/080fde91/080fd2f1/080fd5d5/080fda05/080fdd3d/0`，对应 `select_save_language_by_region+1`、`invoke_language_selection_page+1`、`init_gl_scene_hardware+1`、`load_title_ex_obj_resource_set_step+1`、`tick_title_ex_scene_state_machine+1`、`install_main_menu_or_new_game_handler+1` 和 0，28 B 止于另有引用的 `09e5fda0`（`081001d8`）。跳表经 `mov pc,r0` 使用，19 项都是偶址，按标签原值导出，不加 +1，正确。|
|C11 函数语义|❌|7 个改名都有代码依据（见下文）。`080ff41a` 的 plate 写 "Reached by B from the frame tail"，与代码不符：全 ROM 源码中没有 B 指向 `080ff41a`，它只由 `080ff418` 顺序落入，以及 `080fe686` 的 BL（r0=1）进入。见修改项 3。|
|C12 证据|❌|R4、R6、R8 的主要证据成立。§二写 "奇值 0 次" 有误。独立扫描得到两处奇值窗口：`080fe4df` 出现在 `0813ce58`（`asm/24_libc_runtime.s:7838` 的 `ROM_INCBIN 0x12b12c, 0x3e50c` 数据区），`080fe555` 出现在 `08a6fa9c`（卡图 tile 区，`asm/rom.s:146`）。两处都在纯数据中，代码里没有 LDR 读取，不是消费者，结论不变，但须更正文字。见修改项 2。|
|C13 覆盖|❌|源码段内 84 个自动名为 82 个池槽主名（含 `PTR_PTR_080fe3e0`）、跳表首 `PTR_DAT_080fe3e4` 和 `DAT_080fe430`，全部有对应新名，覆盖完整。§一的拆分 "63 个池槽主名 + 跳表首 + `PTR_PTR_080fe3e0` + 10 个动态 `DAT_`" 合计 75，与 84 不符，口径也不对（`PTR_PTR_080fe3e0` 本身就是池槽）。见修改项 4。|

## 独立核验要点

### 原始块与跳表

- `080fe3aa..080fe3de`：`r4 = view+0x44`（调用前保存），`ldrsh r0,[r7,#0x38]`，`cmp #0x12; bls`，越界时 BL 长跳到 `080fefaa`；否则 `lsl 2` 加 `080fe3e4` 取表项后 `mov pc,r0`。19 项的索引分布：0–7 和 9 指向 `080fe430`，8 指向 `080fe49a`，10、11 指向 `080fe4ca`，12–18 依次为 `080fe4f4..080fe5d2`，与提案表一致。
- objdump（`-Mforce-thumb`）把 `[080fe430,080fe612)` 解码为 191 条指令，其中 BL 50 条：191×2 + 50×2 = 482 B，无字面量，无填充，块尾 `080fe60e` 的 BL 后紧接已有的 `080fe612 mov r0,r8`。21 条 BL 指向 `080fefaa`。其余 29 条为真调用：`apply_card_list_scroll_selection`（080ff434）×2、`update_card_list_scroll_position`、`advance_card_list_scroll_entry`、`dispatch_card_list_render_by_scroll_mode`×3、`render_deck_count_diff_label`、`clear_all_card_list_slot_flags`、`find_card_in_type_table_by_mode`×8（模式参数 2..9）、`read/write_card_list_field_by_index`、`read_card_list_field_by_row_col`×7（列参数 0..6）、`write_card_list_field_by_row_col`×2、`init_deck_slot_data`。块内短分支都不出块。各入口行为与提案表一致。
- 长跳 BL：段内现有 18 条（15/2/1）加新块 21 条，共 39 条，全部位于 `[080fe308,080ff42c)`；全库其它位置没有 BL 指向这三个地址。目标都以 `pop {r1}; bx r1` 收尾，不依赖 lr，设 `FlowOverride.BRANCH` 正确。

### 函数改名与注释抽查

- `080fdd3c`：`[gVijaState+0x390]` bit 2 复制到 `gPrng+0x23a` bit 0（`lsl 0x1d; lsr 0x1f`，`ands ~1; orr`）。置位时安装 `tick_main_menu_scene`；清零时安装 `dispatch_new_game_setup_frame`，再按存档校验结果把半字 `gPrng+0x204` 的 bits 13:6 设为 11（`0xb0<<2=0x2c0`）或 20（`0xa0<<3=0x500`）。它是启动表第 6 项。plate 与新名都正确。
- `080fddd0`：存档有效时把 bits 21:14 设为 2（`0x80<<8=0x8000`）。否则读 `[080000ae]>>8`：`J`(0x4a) 调 `set_save_language_index(0)` 并设步 2；`E`(0x45) 调 `(1)` 并设步 2；`P`(0x50) 调 `(1)` 并把步号 +1（0→1，进入语言页）；其它区域不改。函数不选字符集，新名 `select_save_language_by_region` 成立。
- `080fde9c`：`[gPrng+0x204]` 的 bits 21:14（`lsl 10; lsr 24`）索引 `09e5fd84`；空项返回 1；`invoke_r0` 结果非零时步号 +1 取模 256；然后调 `return_void_handler` 返回 0。表内是启动流程处理器，新名成立。（`080fc850` 离开擦除警告时也安装此处理器，plate 只写 "after the splash screen"，可补充，不强制。）
- `080fdef4`：BG0..3CNT 依次为 0x1c0a/0x1d09/0x1e83/0x1f0b，位域解码（优先级、字符块、256 色、屏幕块 28..31）全部正确。BG0HOFS=1，BG2HOFS=-4，BG2VOFS=-48。`0400001c+0x2c=04000048` 起清 4 字节（WININ/WINOUT）。DISPCNT=`0xe8<<5=0x1d00`。`gPrng+0x174`（`0xba<<1`）写入 0x5001。五个 VRAM 块各清 0x40 字节（`zero_fill_by_halfword` 的参数是字节数）。banlist 索引取 gSettings 半字 bits 9:4，≤9 时取字符串 `0x1069+idx`，否则取 `idx*0x204+EWRAM_BASE+0x3fd0`（`(r1<<7)+r1` 再 `<<2`）交给 `resolve_prhlist_entry_name_ptr`。`ldrsh [09e5fff8+0x10]` 是第 4 对 `(0x230,0x28)`。`0x05000000` 写 0x120 字节 `pack_banner_obj_palette`，`05000120` 写 32 字节调色板 9，两段不重叠。
- `080fe2b4`（`reset_card_list_scene_state`）：模式 2 存 2 到 +6；模式 0、1、3 存 0；模式 <0 或 >3 跳过 +6；随后清 +8..+0x12 共 6 个半字，返回 1。plate 正确。
- `0x1a16/0x1a1e`：`080fe928` 是模式 0 分支（`080fe91c cmp r5,#0; beq`），`count ≤ 0x27` 时 view+6=3；`080fe966` 是模式 1 分支，两值相等时设 7，否则设 8。`080ffc96` 以 `+0x1a14+2k` 索引，k=1/2/3 的上限分别为 80/15/30。0x1a16 是该表第 1 项，配合 ≤39 判定命名为卡组张数，med 置信度合理。0x1a1e 是第 5 项，按位置命名正确。
- `0x3fd0` 的用法见上，`gCardListState` 长度 0x4ee4、`gCardListView` 长度 0x80，与 `init_card_list_scene_state`（`asm/23_sound_cardlist_libc.s:1749..1767`、`DAT_081086dc=0x4ee4`）一致。`0x0202a4d0+0x4ee4=0x0202f3b4`，在 `0x0202f3c0` 之前。
- 尾部：`080fefaa` 对 k=1..6 调 `read_card_list_field_by_row_col`，只要有一个 ≥0 就置 view+0x1f bit 5。BG1：`(0x1e & 0x88) && (0x1e & 0x10)` 时取 8-view+0x34/0x36；`0x1e & 0x12 == 0x12` 时取负值；`0x1f & 0xa` 时跟随面板；都不满足时 DISPCNT `&0xfdff`。WIN0：`0x1f` bit 1 时 `WIN0H=(x<<8)|(x+5w+1)`、`WIN0V=(y<<8)|(y+15)`；`0x1e` bit 1 时固定为 0x38b8（56..184）和 0x1888（24..136），bit 2 时改用 `0x82<<6=0x2080`。WININ=0x3f，WINOUT=0x3d，否则 DISPCNT `&0xdfff`。BLD：`0x1f` bit 6 清零时调 `tick_blend_step_by_delta(2)`；否则 `0x1e` bit 1 时设 0xfd/0x10/8，`0x1f` bit 5 时设 0x2fd0（OBJ 为第一目标、变暗、BG0–3 加背景为第二目标）/0x10/6，其余情况清 BLDCNT。各 EOL 正确。
- `080ff418`：`movs r0,#0` 后落入 `080ff41a`。`080ff41a`：`add sp,#0x1c`，恢复 r8–r10 和 r4–r7，`bx r1`。入口只有顺序落入和 `080fe686` 的 BL（前一条为 `movs r0,#1`）。

### 段外数据切分

- `09e5fff8`：6 对、24 B，下一个被引用的地址是 `09e60010`（`081017c4`）。`09e60000` 的三处命中（`0980a5c6`、奇值 `083172a7`、`095f7b6a`）都未按 4 字节对齐，不是指针。
- 光标表 `09e600d4/e4/f4/110/11c` 分别为 4/4/7/3/4 项，每张表都止于下一个被引用的地址（`09e6012c` 由 `0810105c` 引用）。页 1 的索引 +0xa 按 `cmp #3` 分支取 0..3。
- `09e60134` 共 16 色，止于另有引用的 `09e60154`。按 BGR555 解码，前 8 色依次为黑、蓝、红、品红、绿、青、黄、白，与提案相符。

## 状态: NEEDS_FIX

## 修改清单

### 1 — C5/C7 — 三个地址名改为 REF

plan.py / plan.json 和提案 §五 同步修改：

|槽|原值|现类型|改为|符号|
|---|---|---|---|---|
|080fe018|06008000|EQ|REF|bg_character_block2_base|
|080fe188|06008000|EQ|REF|bg_character_block2_base|
|080fe01c|0600c000|EQ|REF|vram_bg_charblock3_base|
|080fe1e4|05000120|EQ|REF|BG_PALRAM_SLOT_9_BASE|

从 `REUSED_EQUATES` 删去这三个名字，加入 `EXISTING`（值分别为 `0x06008000/0x0600c000/0x05000120`，均为 Ghidra 现有 USER 标签）。槽名和 EOL 不变。§五 文末的 "复用" 列表相应改为 "复用 USER 标签"。`BG_CHAR_VRAM_CB2`、`OBJ_TILE_VRAM_BASE` 是 Ghidra 中真实存在的 equate，维持 EQ。

### 2 — C12 — 更正 §二 的奇值扫描结论

把 "奇值 0 次" 改为：奇值命中 2 次，分别为 `080fe4df` 位于 `0813ce58`（`asm/24_libc_runtime.s:7838` 的 `ROM_INCBIN 0x12b12c, 0x3e50c` 数据区）和 `080fe555` 位于 `08a6fa9c`（卡图 tile 数据，`asm/rom.s:146`）。两处都在纯数据中，代码没有读取，不构成入边，不影响处理结论。

### 3 — C11 — 修正 `080ff41a` 的 plate（plan.py `PLATES` 和提案 §四 同步）

将末句 "Reached by B from the frame tail and by a long-branch BL with r0 = 1." 改为：

`Entered by fall-through from return_zero_from_card_list_frame and by a long-branch BL with r0 = 1.`

### 4 — C13 — 更正 §一 第 22 行的自动名拆分

改为：84 个源码数据自动名为 82 个池槽主名（含 `PTR_PTR_080fe3e0`）、跳表首 `PTR_DAT_080fe3e4` 和 `DAT_080fe430`。另外 Ghidra 中还有 9 个跳表目标的动态 `DAT_` 名，以及段外的 `DAT_0202a4d0/DAT_0202f3c0` 和 7 个 `DWORD_09e5fff8..09e60134`，均由 `target_labels` 覆盖。

### 5 — C8 — 段外注释同步写成明确清单（提案 §四 "段外同步" 段落，并在 plan.json 中增加对应字段或单独的同步清单）

- `080fc850` EOL（`asm/21_font_title_scene.s:18216`）改为 `Install the Thumb boot sequence handler when leaving the erase warning.`
- `tick_card_list_scene_frame` 的替换规则改为 "凡指向 080fe308 的注释都替换"，不再限于调用者，并逐条列出：`asm/22_cardlist_scene.s:3764`（080ffaf8 的 plate）、`asm/23_sound_cardlist_libc.s:1961/2689/3087`、`doc/dev/eval/08108788.plate.txt`。明确排除指向 F16 `080c868a` 的 `asm/01_vija_scene_text.s:4070` 和 `doc/dev/eval/0801e984.plate.txt`。
- 其余旧名出现位置：`asm/21_font_title_scene.s:16527`（`doc/dev/eval/080fbab4.plate.txt`）、`asm/22_cardlist_scene.s:3608/7297/7554`、`asm/23_sound_cardlist_libc.s:432/3903`，按名称替换。

### 6 — C5 — 说明 0x107、0xfffc 为何不复用现有常量

在 §五 新建常量说明后补一句：`PACK_TEXT_FOREGROUND_PARAM`（0x107，同为 JP 文本渲染的字形参数）和 `MENU_BG1_HOFS_MINUS4`（0xfffc）都带有场景或寄存器限定前缀，用在本场景的标题字形和 BG2HOFS 会造成误名，所以新建 `CARD_LIST_TITLE_TEXT_STYLE` 和 `CARD_LIST_BG2HOFS_INIT`。也可以改为复用 `PACK_TEXT_FOREGROUND_PARAM`，二选一，但必须写明理由。

### 非阻断说明

- §一 写 "延伸到 `0x080ff42a` 的 `bx r1`"，实际 `bx r1` 位于 `080ff428`，`080ff42a` 是对齐半字。建议改为 "到 `080ff428` 的 `bx r1`（含 `080ff42a` 对齐）"。
- `080fde9c` 的 plate 可补充 "or after the erase warning"（安装来源还有 `080fc850`）。

## Reviewer Verdict: F22-Seg-1 = NEEDS_FIX(6 items)

## Mode A 复审

复审对象：修订后的提案（SHA256 `05801477ce153efc6522ae836d19c3882f9dba3ed75d25899c4579ae6e3d2acb`）和 plan.json（SHA256 `71117c142383a2b8547de2ba2fbe3972a420c9f48dca9606caf85f8c8b3ea825`）。初评另存为 `output/ghidra-runs/F22-Seg-1/review-v1.md`。重新以 ROM、`native-before.json`、`all-equates.json` 和导出器源码作为基准核验，不采信修订说明。

### 六项逐条核验

|项|结果|记录|
|---|---|---|
|1 C5/C7|✅|`080fe018/080fe188`、`080fe01c`、`080fe1e4` 已改为 REF，符号分别为 `bg_character_block2_base`、`vram_bg_charblock3_base`、`BG_PALRAM_SLOT_9_BASE`。三个名字已从 `reused_equates` 移入 `existing`，值与 `native-before.json` 中 `06008000/0600c000/05000120` 的 USER 标签一致。`reused_equates` 剩 8 个，全部是 `all-equates.json` 中真实存在的 equate。修订说明称导出器不解析 0x05–0x07 目标，查 `tools/asm-regen/ghidra/ExportRangeToGas.py:544-547`，只接受 `0x02000000..0x04FFFFFF` 和 `0x08000000..0x09FFFFFF`，属实。因此导出后按 `pins` 钉住符号的做法成立，F21-Seg-1 的 `prepare_actual_pins.py`/`word-pins.tsv` 有先例，`asm/16:20071`、`asm/18:2335/11953` 的现有写法也一致。四个 pin 的地址、符号和 ROM 原值一一对应。|
|2 C12|✅|§二 已改为奇值 2 次，两处来源地址和区域与独立扫描一致，并判为非入边。|
|3 C11|✅|`080ff41a` 的 plate 末句已改为 `Entered by fall-through from return_zero_from_card_list_frame and by a long-branch BL with r0 = 1.`，plan.json 与提案一致，符合代码。`080fde9c` 的 plate 补了 "Installed after the splash screen and after the erase warning."，与 `080fbacc/080fc850` 两处安装点一致。|
|4 C13|✅|§一 已改为 82 个池槽主名 + `PTR_DAT_080fe3e4` + `DAT_080fe430` = 84，另列 9 个跳表 `DAT_`、2 个 EWRAM 名和 7 个 `DWORD_` 由目标标签覆盖，与源码和原生库存一致。|
|5 C8|❌|`eol_set` 已给出 `080fc850` 的新 EOL（ASCII）。`comment_tokens` 收录 7 个旧函数名和 2 个旧槽名，`comment_exclude` 排除 `0801e984`（即 `asm/01:4070` 与 `doc/dev/eval/0801e984.plate.txt`，指 F16 同名函数）。按整词规则独立扫描，命中 `asm/22:3764`、`asm/23:1961/2689/3087` 和 `08108788.plate.txt`，都应替换，规则正确。新发现一处遗漏：`0810af00` 的 plate（`asm/23_sound_cardlist_libc.s:7335`、`doc/dev/eval/0810af00.plate.txt`）原文含 `tick_card_list_scene_frame__080fe308 (main tick)`，指的就是 080fe308。整词规则把 `__080fe308` 后缀视为标识符的一部分，不会替换，改名后该处会残留旧名。v1 清单也漏了这一处。|
|6 C5|✅|§五 已写明不复用 `PACK_TEXT_FOREGROUND_PARAM`(0x107) 和 `MENU_BG1_HOFS_MINUS4`(0xfffc) 的理由（前缀分别限定卡包文本和菜单 BG1）。|

### 回归检查

- 82 个槽重新逐个读 ROM，值全部相符；提案 §五 82 行与 plan.json 逐字段一致。EQ 名均有值，REF 均能解析到 `target_labels` 或现有 USER 标签。槽名格式正确且不重复，EOL 全为 ASCII。
- 11 份 plate 与提案逐字一致，全为 ASCII，没有 `FUN_/DAT_/DWORD_/PTR_` 残留，也不含 `comment_tokens` 中的旧名。
- `renames`、`label_renames`、`target_labels`、`far_targets/far_range`、`disasm` 未变，与初评核验结果相同。
- §一 已采纳非阻断说明，改为 "`0x080ff428` 的 `bx r1`（`0x080ff42a` 为对齐半字）"。提案无零容忍词。

## 状态: NEEDS_FIX

## 修改清单（Mode A 复审）

### #1 — C8 — 为 `0810af00` 的 plate 补带后缀的旧名记号

在 plan.py 的 `COMMENT_TOKENS` 中，**排在** `tick_card_list_scene_frame` 之前加一对 `("tick_card_list_scene_frame__080fe308", "tick_card_list_input_and_render")`，重新生成 plan.json。提案 §四 "段外同步" 的预计命中中补上 F23 `0810af00` plate（`asm/23_sound_cardlist_libc.s:7335`）和 `doc/dev/eval/0810af00.plate.txt`。替换后该句为 `tick_card_list_input_and_render (main tick)`。

非阻断：`asm/23_sound_cardlist_libc.s:3903`（`doc/dev/eval` 中对应的 plate）还有自动名 `FUN_080fe308`，可顺带改为 `tick_card_list_input_and_render`；不改也不影响本段验收，可留到 F23 细化时处理。

## Reviewer Verdict (Mode A): F22-Seg-1 = NEEDS_FIX(1 item)

## 第三轮复审

复审对象：提案 SHA256 `bdcbfa082c8d3817f6ffccf0e488d6be10ac758330b30058ae1fe4db569af574`，plan.json SHA256 `1131d91d77572885a4d81bb2ea8c9ec97c62a43bfed05c19ed0dca06ba6ae4a8`。在 `output/ghidra-runs/F22-Seg-1/` 下重跑 `plan.py`，生成的 plan.json 与现存文件逐字节相同（先备份再比对）。

- **Mode A #1（C8）✅**：`comment_tokens` 共 10 对，第 1 对为 `("tick_card_list_scene_frame__080fe308", "tick_card_list_input_and_render")`，排在通用的 `tick_card_list_scene_frame` 之前。§四 "段外同步" 已列出 `0810af00` plate（`asm/23_sound_cardlist_libc.s:7335`、`doc/dev/eval/0810af00.plate.txt`）。
- **替换模拟**：对 `asm/*.s` 的全部注释（plate 行和指令行 EOL）及 `doc/dev/eval/*.plate.txt`，按整词规则依次应用 10 对记号，跳过 `comment_exclude` 的 `0801e984`（`asm/01:4070` 与对应 eval plate）。替换后找不到任何旧名残留；`tick_card_list_scene_frame_with_bg0cnt` 这个不同函数名不受影响。`asm/23:3903` 的 `FUN_080fe308` 按约定留给 F23 处理，不影响本段验收。
- **回归**：82 个槽按 ROM 重验全部相符；提案 §五 82 行与 plan.json 的地址、原值、类型、槽名、EOL 逐项一致；11 份 plate 与提案逐字一致且为 ASCII；`pins`（4 项）、`eol_set`（`080fc850`）、`comment_exclude` 与第二轮核验结果一致。提案无零容忍词。

C1–C13 全部通过。

## 状态: PASS

## Reviewer Verdict (第三轮): F22-Seg-1 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程：`ghidra/Yu-Gi-Oh WCT 2006.rep.bak-20261212-f22-seg1-db15` 与 `.gpr.bak-20261212-f22-seg1`，逐文件比对一致。`ApplyF22Seg1.py` 先以只读 `check` 通过全部前置检查，再 `apply`，回读一致。
- Ghidra：82 个池槽改名并写 ASCII EOL；29 个 equate 绑定（15 个新常量）、23 条 USER DATA 引用、21 个目标标签；`[0x080fe430,0x080fe612)` 恢复 191 条 Thumb 指令并并入 `0x080fe308` 函数体；39 条长跳 BL 设 `FlowOverride.BRANCH`；7 个函数、2 个 F21 槽改名；11 份 plate；段外 13 份 plate 按记号同步，`0x0801e984` 按约定未动；`0x080fc850` EOL 更新。
- 源码：全量重导出后按地址投影。段外只接受改名与注释同步，原有 6 处手工钉住（含 `dispatch_new_game_setup_frame+1`、`tick_main_menu_scene+1`）保留，冲突为零；四个 VRAM/PALRAM 槽按原值钉为符号。F23 中文 plate 除旧名记号外逐字节不变。段内无数据自动名、无原始块。
- `asm/rom.s` 结构化 172 B（启动步骤表 28 B、文字图块区间 24 B、五张光标表 88 B、调色板 32 B），其余区间保留 `.incbin`；新增 `constants/card_list.inc` 并 include；`constants/ewram.inc` 新增 `gCardListState`、`gCardListView`。
- ROM 标签候选与现行 `constants/rom_data.inc` 相同；`verify_rom_labels.py --apply` 隔离构建 44 步 PASS。`export_all.py` 44/44 完成，`build.bat` 后 `fc /b` 无差异，33,554,432 B，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。汇编器仅有既有的 `r13` 弃用提示。
- `naming-proposals.csv` 同步 7 行名称；`doc/dev/eval/` 更新 4 份、新建 7 份段内 plate，段外 3 份按记号同步。

本地验收记录位于 `output/ghidra-runs/F22-Seg-1/`。
