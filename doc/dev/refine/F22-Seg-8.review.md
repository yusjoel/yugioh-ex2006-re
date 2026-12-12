# F22-Seg-8 独立评审

基线 `c4c95b13`。评审对象：[提案](F22-Seg-8.proposal.md)（SHA256 `0c6a336b8463cec7a9b7635e366374cb20bb34b13b54f0f7cad04226fa4488a4`）、`output/ghidra-runs/F22-Seg-8/plan.py`（SHA256 `db9950cc5931862d0bc74378cc81047ce3d07f6ad22af56ac22b3b2855c8986d`）及其输出 `plan.json`（SHA256 `c6e1ee8639b1cadfe2ab4fa472bdc37f0235ed20bfd15fff8e129ebdf0d6b8f3`；重跑 plan.py 输出 `80 REF 42/EQ 29/KEEP 9, pins 21, renames 3, plates 8, new_eq 6, labels 24, disasm 4, data_words 4`，断言全部通过）、`carve.py`（SHA256 `c71cb8d16992c18c6e30fc65b70d6f08817bb150efba813fee55ffd1dda1136f`）。提案非空，不含 `[降级]/[跳过]/[待补全]`，零容忍词 grep 为 0，P0 通过。

核对依据：`roms/2343.gba`、`native-before.json`、`all-equates.json`、`asm/22_cardlist_scene.s` L14400..16245 全段通读（8 个函数入口、4 张跳表、全部池）、devkitARM objdump 对 4 个原始块逐字节 Thumb 解码、全 ROM Thumb BL 扫描与 4 字节 word 扫描、`F22-common/ApplyPlan.py`（已含 `rename_global_ns`）与 `ExportRangeToGas.py` `resolve_word_symbol`（L506..583）。`check.log` 早于 ApplyPlan 加入 `rename_global_ns`（15:58 对 16:00），评审方用当前 ApplyPlan 重跑只读检查：`[PASS] check slots=80 labels=24 renames=3 plates=8 Program_writes=0`，注释替换 pending 6 处（08102fc4/08103020/081030c4/08103100/08105740/081089d8），与提案一致。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md` §五 第 88 行 Seg-8 = `0x081047e8..0x08105784`，8 函数 / 124 word / 83 自动名 / 4 块 472 B；起点为 Seg-7 终点，终点为 `check_card_index_in_format_range`（L16245）。|
|C2 原始块归属|✅|段内 grep：`ROM_INCBIN` 3 个 + `.byte` 1 个，另 20 个 `.zero 0x2` 对齐填充（40 B；`native-before` undefined_count 512 = 472 + 40）。4 块全部进 `disasm`，无静默保留。逐块见下文“原始块逐字节分类”。|
|C3 全 ROM 引用|✅（§5.1 无新增）|自跑 `ref_scan.py scan --block` 四次，均 `REFERENCED`、退出码 0，输出与提案逐行相同；`--module --range` 为 `blocks=3 REFERENCED=3 NEEDS_REVIEW=0 ZERO=0`。3 条 `data-region` 命中源 0x08aab59c/0x08c71cd0/0x08701898 都在代码区终点 0x084c7638 之后的 `.incbin` 数据内，目标 0x08104b3c（BL 首半字）、0x08104bdb（0x08104bda\|1）、0x08104d6a（`strh` 指令）都由块内执行流到达，不影响入口集合。|
|C4 字值|✅|按源码 `@ 地址 原字节` 解析段内 `.word` 共 124 个：76 个 = plan 普通槽，48 个 = 4 张跳表（16+17+9+6），124 个原字节 = ROM 小端字。4 个 `data_words` 0x08104bf0/bf4/bf8/bfc 的 ROM 值 0x020053f8/0x0202a2c0/0x00001830/0x00001834 = plan 槽值。80 个槽值逐个 = ROM；21 个 pin 的目标值逐个 = ROM 字（14 个 0x08105520、6 个 switch 表项、1 个表头 0x08104f38）。|
|C5 常量复用|✅|6 个复用名在 Ghidra 与 `constants/*.inc` 同名同值。新名同值现有项：0x1250 `GSETTINGS_TEXT_FIELD_A_OFF`、0x1267 `GSETTINGS_TEXT_FIELD_B_OFF`（注释为 gSettings 基址，本段基址是 EWRAM_BASE；0x1250 + 60×0x118 = 0x53f0 = `DECK_RECIPE_VALID_BITS_OFFSET`，配方数组语义成立）、0x1834 `MIRAGE_DRAGON_CID`（卡号）；0x6c28/0x1830/0x3e41 无同值 equate。新建成立。|
|C6 命名|✅|80 个槽标签 `^lit_[a-z0-9_]+_<低 4 位>$` 无重复，24 个 target_labels 与 3 个新函数名在 `asm/ constants/ include/` 整词为 0（plan 断言 + 独立 grep）。|
|C7 引用接通|✅|10 个 `existing` 均为 USER（`gRamBanlistTable`/`gMenuTextTileBuffer` 目前只被原始块引用，ApplyPlan 预检通过）。跳表 42 个非 pin 表项在 `native-before` 中各有 DEFAULT 主引用指向表项值，目标建 USER LABEL 后由 `resolve_word_symbol` 导出为标签名；指向函数 0x08105520 的 14 项因 ROM FUNCTION 目标返回 None（L574），故 pin。switch 6 项 pin 名与源码 L15084..15442 标签地址逐一相符。|
|C7a rename_global_ns|✅|`native-before` targets 0x08105520 仅一个符号 `default`（ANALYSIS，Function，qualified `switchD_08104f32::default`）；ApplyPlan apply 第 6 步对该入口 `setNameAndNamespace(new, global, USER)` 并回读命名空间，预检接受旧名 `default`。迁移后 `getName(True)` = `render_card_list_scene_frame_tail`，16 处 `bl/b/beq switchD_08104f32__default` 随之导出新名；caseD/switchdataD 仍留在 `switchD_08104f32`，pin 不变。|
|C8 现名随动|❌|8 份 plate、80 条 EOL 不含 `FUN_/DAT_/PTR_/LAB_/DWORD_` 与旧名（plan 断言）。081089d8 plate 的 `query_card_list_max_index` 替换后语义成立；08105740 旧 CJK plate 先替换后被新 plate 覆盖。问题：Seg-6 四份 plate 的短语对新文本 `in card_list_scene_action_case_table` 会产生 “(BL at 0x08104ad6, in card_list_scene_action_case_table)”，而 0x08104ad6/b08/b0e/b1e 的 BL 位于表项目标代码（`card_list_action_case_*`），不在表 0x08104a94..0x08104ad3 内，见修改项 2。|
|C9 ASCII|✅|8 份 plate、80 条 EOL、80 个标签、comment_tokens 新文本全 ASCII（逐字符检查）；提案 plate 段与 plan.json 逐字相同，槽表 80 行的类型/标签/EOL 与 plan.json 逐项相同。|
|C10 表与指针|✅|段内无 Thumb 函数指针槽；跳表值为偶地址。评审方在临时副本上把 14 个 `.word 0x08105520` 改为标签名并套用 carve.py，devkitARM 构建 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（源码无 `.thumb_func`，代码标签取偶地址），pin 方案成立。|
|C11 函数语义|❌|3 个改名与代码一致（见下文）。08105520 与 081047e8 的 plate 各有一处与代码不符的概括，见修改项 3。|
|C12 证据|❌|关键结构节给出地址区间与置信度。提案文件本身有 GBK 字节与混合换行、悬空的 “§七” 引用和过期的 rename_global_ns 说明，见修改项 1、4。|
|C13 残留|✅|段内自动名定义 83 个：76 个普通槽 + 3 个表头 `PTR_DAT_08104a94/c40/d38` + 4 个块首 `DAT_08104ad4/c84/d5c/db0`，后 7 个全部由 target_labels 覆盖，无遗漏。|

## 原始块逐字节分类（objdump -Mforce-thumb 独立解码）

- `0x08104ad4 +0x12c`：0x08104ad4..0x08104bef 共 142 条 Thumb 指令，末条 0x08104bec `bl 0x08105520`（远跳，不回落），其后 0x08104bf0..0x08104bff 为 4 个对齐池 word，分别被 08104b6a/08104b6e/08104b8c/08104bc2 的 `ldr pc-rel` 读取。入口 ad4/afa/b0e/b16/b1e/b26/b5c 覆盖全部表项；b0e 前为 `b 0x081052a8`、b5c 前为 `bl 0x08105740`，必须作为独立入口，已列入。b42/b48 由块内条件/无条件分支到达。disasm 区间 rng 止于 0x08104bf0，0x08104bec 的 BL 回落不会把池解码为指令。
- `0x08104c84 +0x6e`：全部代码，4 段相同结构（读 view+0x44，非 0 则 BL 帧尾，否则置 +0x1f bit 0 再 BL 帧尾；cd8 段在答 0 时写 +0x20 = 0 并 BL 08105740，r0 = 1）。入口 c84/ca0/cbc/cd8；c94/cb0/ccc/ce8 为块内 `beq` 目标。末条 0x08104cee `bl 0x08105740` 后接现有 `LAB_08104cf2`，区间正好止于 0x08104cf2。
- `0x08104d5c +0x3a`：全部代码。入口 d5c/d66/d72/d7e/d82/d86 为表项，d92 为 0x08104d8c `beq` 目标且前一条为 `b`，已列入。
- `0x08104db0 +4`：`movs r0,#0xe; b 0x0810529a`，菜单表第 9 项。
- 4 个区间字节和 + 16 B 池 = 0x12c+0x6e+0x3a+4（plan 断言）。

## 远跳与片段

- 全 ROM BL 扫描（独立脚本）：08105520 有 17 个 BL 来源（原 5 + 原始块内 12），081052aa 1 个（08104a52），08105702 3 个（081048f2/08104a0c/08104da8），0810573e 2 个（081048aa/0810499a），08105740 7 个（08104b58/08104cee/08104d62/08104d6e/08104d7a/08104dcc/08104efc），全部位于 `[0x081047e8,0x08105754)`，均为长 BL 形式。段内其余 BL 命中目标的段外来源（0x081fce1a 等 16 处）不在任何 asm 指令行上，属数据区偶合；0x08103a50 是 `.word CARD_LIST_ENTRY_CARD_CLEAR_MASK` 数据。0x081047e8/08105754/08105758 的段外调用者为 tick_card_list_scene_mode0_exit、tick_deck_edit_card_list_frame、tick_deck_edit_name_input_frame、transition_banlist_pass_to_card_list，符合预期。
- 5 个片段无序言：081052aa `mov r7,r10; strh r0,[r7,#0x20]; movs r0,#1; b 08105740`；08105520 首条 `ldrh r1,[r5,#0x2c]`；08105702 `strb r0,[r5,#0x1f]; b 0810573e`；0810573e `movs r0,#0`；08105740 `add sp,#0xc; pop {r3-r5}; mov r8-r10; pop {r4-r7}; pop {r1}; bx r1`，与 081047e8 序言 `push {r4-r7,lr}; push {r5-r7}(r8-r10); sub sp,#0xc` 成对。
- `native-before` 函数体：08105520 体止于 0x08105701，08105702 体为 0x08105702..05，0810573e 起于 0x0810573e，0x0810570c..0x0810573d（BLDCNT/BLDALPHA 写入）不属于任何函数体，提案说法成立；ApplyPlan 无对应键，按登记处理即可。

## 逐函数核对

- `081047e8` dispatch_card_list_scene_state（保留）：名称输入段（08104826..08104a30）、倒计时（08104a34..08104a52，>59 时以 `[sp+4]` = 0 为结果）、动作表/确认表/菜单表、Start（08104e44..08104efc，种类 1..4）、A 键 switch（k-1，6 项）、B 键（08105278..081052a8）、四方向滚动（081052b2..0810551c，8 行可见，`render_banlist_card_row_text` 重绘）逐段与 plate 对照，除修改项 3a 外一致。
- `081052aa` → `exit_card_list_scene_with_result` ✅：写的是 `gCardListState+0x20` 场景结果后返回 1；08104ef6..08104efa Start 路径对同一字段写 1、+0x22 写下标，旧名 “slot count” 不成立。plate 中的 3 种进入方式（081052a8 顺序落入、08104b0c `b 0x081052a8`、08104a52 长 BL）属实。
- `08105520` → `render_card_list_scene_frame_tail` ✅（名）/ 修改项 3b（plate）：倒计时 0、8..15、24..31、40..59 时画槽行；种类非 0 画光标并递减 +0x2e/+0x30；BG1 显隐（+0x1e & 0x90 == 0x90，DISPCNT \|0x200 / &0xfdff）；WIN0 X 0xf0、Y 0x90/0xa0、WININ 0x3f、WINOUT 0x3e、DISPCNT \|0x2000，种类 0 &0xdfff；+0x1f bit 6 未置时 `tick_blend_step_by_delta(0x10)`，非 0 时 \|0x40 落入 08105702；置位后 BLDCNT 0x3e41、BLDALPHA 0xe2<<3 = 0x710（种类 0）/ 0xa2<<3 = 0x510，落入 0810573e 返回 0。BLDCNT 0x3e41 位解码与新常量注释一致。
- `08105702`/`0810573e`/`08105740`/`08105754`（保留）✅：plate 所列进入方式与 BL 扫描一致。
- `08105758` → `get_card_list_kind_entry_count` ✅：返回 format_id / +0x24+12 / 60，是条目数（排他上界），081089d8 用作扫描上界“up to but excluding”，旧名 “max index” 不成立。

## 跳表标签名

动作表 16 项按码 6..21：6/7 → ad4（`save_card_list_to_deck_recipe`）、8 → afa（`load_deck_record_and_rebuild_sections`，随后 `b 081052a8` 结果 0）、9 → b0e（`reset_sections_and_rebuild_view_lists`）、10 → b16（`rebuild_sections_from_deck_record`）、11 → b1e（`return_over_limit_copies_to_section0`）、12..18 → 帧尾、19 → b26（i < +0x24 时 `write_banlist_limits_to_ewram(+0x26[i])`，否则 `write_fw_banlist_limits_to_ewram(i-+0x24)`，再 `populate_card_list_from_banlist`、存档、+0x20 = 0、返回 1）、20/21 → b5c（`copy_bytes_by_halfword(0x020053f8 + j*0x204, 0x0202a2c0, 0x204)`、置 0x02006c28 位 j、gSettings 位 9:4 == j+10 时重载、存档、置 view+0x20 bit 0、+0x2c = 1）。确认表 17 项：c84 ← 8/11、ca0 ← 9/19、cbc ← 6/7/10/20/21、cd8 ← 22。菜单表 9 项：result_1/2/3 写 +0x1e = 1/2/3 返回 1，message_9/10/13/14，check_copy_limit（`find_card_over_copy_limit` 非 0 → 11，否则 12），0x08104d96 进入名称输入（亦为 08105124 种类 3 A 的 `b` 目标）。24 个标签名与代码一致。

## carve

- 0x09e52804 处 4 个 0 字节，前为断言串 `handle != NNS_G2D_INVALID_CELL_TRANSFER_STATE_HANDLE` 的 NUL 与对齐 0，后接 `inc/nitro/g2_oam.h`；全 ROM 4 字节对齐与 2 字节对齐扫描 0x09e52804/0x09e52805 命中仅 081048f8、08104a10。
- 临时副本自跑 carve.py：首次 `carved card_list_empty_name_str`，再跑 `already carved`（幂等）；`asm/rom.s` L2716 `.incbin 0x1E50FF6, 0x77DE` → `0x180E` + 标签 + `.asciz ""` + `.zero 3` + `.incbin 0x1E52808, 0x5FCC`，总量 0x77DE；构建 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，nm `09e52804 card_list_empty_name_str`。临时目录已删除，工作区 `asm/ constants/` 无改动。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C12 — 提案编码与换行统一

`doc/dev/refine/F22-Seg-8.proposal.md` 第 164 行表头为 GBK 字节，改为 UTF-8 `|槽|值|类型|名称|标签|EOL|`；第 203、229、230、237、238、239、241、243、244 行 KEEP 行名称列的 GBK `\xa1\xaa` 改为 UTF-8 `—`。第 153..245 行的 CRLF 改为 LF（全文件统一 LF）。改后 `python -c "open(p,'rb').read().decode('utf-8')"` 不报错，且 `b'\r' not in open(p,'rb').read()`。

### #2 — C8 / Rule 1 — Seg-6 短语对新文本

`plan.py` 中 `PH_NEW = "in card_list_scene_action_case_table"` 改为 `PH_NEW = "reached through card_list_scene_action_case_table"`；提案 §Rule 1 第一条同步改写。替换后 4 份 plate 为 “(BL at 0x08104ad6, reached through card_list_scene_action_case_table)” 等，BL 位置与表的关系正确（BL 在 `card_list_action_case_save_recipe/_load_record/_reset_sections/_return_over_limit` 内）。

### #3 — C11 — 两份 plate 的概括订正（plan.py `PLATES` 与提案 §Plates 同步，ASCII）

a. `PLATES[0x081047e8]`：
   - `Kind 0 (menu): A runs card_list_menu_item_case_table for the item under the cursor, B stores menu result 0 at gCardListState+0x1e and returns 1,` 改为 `Kind 0 (menu): A runs card_list_menu_item_case_table for the item under the cursor (items 0..2 store menu result 1..3 at gCardListState+0x1e and return 1, 3/4/7/8 open messages 9/10/13/14, 5 opens 11 or 12 by find_card_over_copy_limit(), 6 starts the name input), B stores menu result 0 at gCardListState+0x1e and returns 1,`
   - `Exits store the result at gCardListState+0x20 and return 1;` 改为 `Other exits store the result at gCardListState+0x20 and return 1;`
   
   依据：08104d5c..08104d7a 写 `gCardListState+0x1e` 后以 r0 = 1 进 08105740，不写 +0x20。
b. `PLATES[0x08105520]`：`Shared tail of dispatch_card_list_scene_state, entered by long-branch BL and by B.` 改为 `Shared tail of dispatch_card_list_scene_state, entered by long-branch BL, by B, through 14 entries of card_list_scene_action_case_table and card_list_scene_confirm_case_table, and by fall-through after the row redraw.` 依据：0x08104aac..ac4、0x08104c58..c70 共 14 项表项指向 0x08105520；0x0810551c `bl render_banlist_card_row_text` 返回后顺序落入 0x08105520。

### #4 — C12 — 提案文字订正

1. 第 3 行 “见 §七” 改为 “见 §Rule 1”；第 22 行 “登记 §七” 改为 “登记于 §5.1 登记节的‘遗留’条目”，并在 §5.1 登记节追加一条：`0x0810570c..0x0810573d`（淡入完成后的 BLDCNT/BLDALPHA 写入，属 dispatch_card_list_scene_state 逻辑，不属于任何 Ghidra 函数体；ApplyPlan 无函数体扩展键，本段不改）。
2. “命名空间”段中 “需 fixer 在 apply 时……（ApplyPlan 当前忽略此键，check 不受影响）” 与 Executor Report “fixer 须实现 rename_global_ns” 改为现状：`F22-common/ApplyPlan.py` apply 第 6 步对 `rename_global_ns` 中的入口调用 `setNameAndNamespace(new, globalNamespace, USER_DEFINED)` 并回读命名空间。
3. Executor Report `RENAME=9` 改为 `KEEP=9`。

### #5 — 回归

重跑 `python output/ghidra-runs/F22-Seg-8/plan.py`（须仍为 `80 REF 42/EQ 29/KEEP 9 … pins 21 renames 3 plates 8`）与只读 `ApplyPlan.py check F22-Seg-8`，须 `[PASS] check slots=80 labels=24 renames=3 plates=8 Program_writes=0`，pending 仍为同 6 处。

## 非阻塞备注（落地时核对）

- 导出后核对：0x08105520 定义行为 `render_card_list_scene_frame_tail:`（无 `switchD_08104f32__` 前缀）；14 个表项 pin 后为该名；`08104bf8/08104bfc` 两个新建池 word 导出为 `CUSTOM_BANLIST_VALID_BITS_FROM_TABLE`/`GSETTINGS_FROM_RAM_BANLIST_TABLE` 而非裸值或误解析的标签（新建 dword 若被分析器附带引用需先清除）；`08104bf0/08104bf4` 导出为 `gRamBanlistTable`/`gMenuTextTileBuffer`；`08104d50/08104d54/08104d58` 导出为 `card_list_start_name_input`/`card_list_menu_item_case_message_13`/`_14`。
- 0x0202a2c0 现名 `gMenuTextTileBuffer`（F20 字体图块用途），本段用作禁卡表密码输入缓冲；EOL 已写明，全局改名留待该全局的归属段处理。
- `naming-proposals.csv` 同步 3 行（0x081052aa、0x08105520、0x08105758）。

## Reviewer Verdict: F22-Seg-8 = NEEDS_FIX(5 items)

## Mode A 复审

复审对象：提案 SHA256 `faccd27623e4feb60aa9caef427c17f5719a1396b9470cc31edbed63f110c600`、`plan.py` SHA256 `42feb91c9ab6afa1121121ff47e203ded8a9b18fecf18ecd391db291db41d672`、`plan.json` SHA256 `641aaf7a0d7cdf2df7504b2cb7cd328d6f3b7f9cc08681872513eae7088f7aca`、`carve.py` 未改（SHA256 `c71cb8d1…f1d1136f`，与首审相同，首审已验幂等与 byte-identical）。重跑 plan.py：`80 REF 42/EQ 29/KEEP 9, pins 21, renames 3, plates 8, new_eq 6, labels 24, disasm 4, data_words 4`，断言全部通过。`check.log`（16:16，晚于 ApplyPlan 16:00 修改）：`[PASS] check slots=80 labels=24 renames=3 plates=8 Program_writes=0`，pending 6 处（08102fc4/08103020/081030c4/08103100/08105740/081089d8），与首审一致。

|项|结果|记录|
|---|---|---|
|#1 编码与换行|✅|全文件 `decode('utf-8')` 通过，`\r` 计数 0；第 165 行表头为 `|槽|值|类型|名称|标签|EOL|`，KEEP 行名称列为 `—`。|
|#2 Rule 1 短语|✅|comment_tokens 第 1 项为 `inside the ROM_INCBIN block 0x08104ad4..0x08104c00` → `reached through card_list_scene_action_case_table`。以同正则模拟源码注释替换，4 处结果为 `(BL at 0x08104ad6/0x08104b08/0x08104b0e/0x08104b1e, reached through card_list_scene_action_case_table)`，语义正确；提案 §Rule 1 同步。|
|#3a `081047e8` plate|✅|含 `(items 0..2 store menu result 1..3 at gCardListState+0x1e and return 1, 3/4/7/8 open messages 9/10/13/14, 5 opens 11 or 12 by find_card_over_copy_limit(), 6 starts the name input)` 与 `Other exits store the result at gCardListState+0x20 and return 1;`，与 08104d5c..08104db2 一致。|
|#3b `08105520` plate|✅|首句为 `Shared tail of dispatch_card_list_scene_state, entered by long-branch BL, by B, through 14 entries of card_list_scene_action_case_table and card_list_scene_confirm_case_table, and by fall-through after the row redraw.`|
|#4 提案文字|✅|`§七` 0 处；§函数真实范围 改为“登记于 §5.1 登记节的‘遗留’条目”，§5.1 节新增 `0x0810570c..0x0810573d` 遗留条目；命名空间段改写为 ApplyPlan apply 第 6 步已实现 `setNameAndNamespace`；Executor Report 为 `KEEP=9`，求助行同步。|
|#5 回归|✅|8 份 plate 与提案 §Plates 逐字相同且全 ASCII；80 个槽的类型/标签/EOL 与提案槽表逐项相同；renames、rename_global_ns、far_targets/far_range、21 个 pin、4 个 disasm 区间与入口数（7/4/7/1）、data_words、24 个 target_labels、其余 3 对 comment_tokens 与首审相同。提案 grep 零容忍词与 `[降级]/[跳过]/[待补全]` 为 0。|

落地时仍按首审“非阻塞备注”核对导出名（`render_card_list_scene_frame_tail:` 无前缀、14 个 pin、08104bf0..bfc 四个新建池 word、08104d50..d58 表项标签）并同步 `naming-proposals.csv` 3 行。

## 状态: PASS

## Reviewer Verdict: F22-Seg-8 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg8-db15`、`.gpr.bak-20261212-f22-seg8`），`ref_scan.py snapshot` 记录段内 3 个 `ROM_INCBIN`。只读检查通过后 `apply`：4 个代码区间反汇编并入 `dispatch_card_list_scene_state`，4 个池 word 建为数据，30 条长跳 BL 设分支覆盖；80 个池槽、24 个新标签、3 个函数改名（`0x08105520` 经 `setNameAndNamespace` 移入全局命名空间）、8 份 plate、6 处注释同步。
- 重导出后模块 22、23 变化，投影冲突为零，21 项钉住。`render_card_list_scene_frame_tail:` 无命名空间前缀，14 个跳表项导出为该名；新池 word 与新表项均导出为符号。段内无数据自动名、原始块与原始数值 `.word`。
- `carve.py` 拆出 `card_list_empty_name_str`；`constants/card_list.inc` 新增 6 个常量。ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 落地前 3、落地后 0。
- CSV 同步 3 行，`doc/dev/eval/` 写入 8 份段内 plate，段外 5 份记号同步。

本地验收记录位于 `output/ghidra-runs/F22-Seg-8/`。
