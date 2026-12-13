# F23-Seg-2 独立评审

基线 `bd95a353`。评审对象：[提案](F23-Seg-2.proposal.md)（SHA256 `fdeb532e3af15cce43602c7bb5f66106a1a8a428fe003de0e12d472be042bb84`）、`output/ghidra-runs/F23-Seg-2/plan.py`（SHA256 `c86ccfa5b610bbecbd7ba0ffc16b681d2f7ae76f440380eb8a01865187fc1864`）及其输出 `plan.json`（SHA256 `0a880af4b095bc844029b27be1759f33cf15707ce7ca1067c7aa1f04e96ec535`；评审方重跑 plan.py，输出 `117 REF 66/EQ 47/KEEP 4, pins 9, renames 23, plates 25, new_eq 10, labels 6`，断言全部通过，重写出的 plan.json 与原文件逐字节相同）、`carve.py`（SHA256 `9a17e486f7a526695912d19a702bd448938eddb0e944a2f7115aa1c78288ae5d`）、`F23-common/ApplyPlan.py`、`F23-common/EXECUTOR_BRIEF.md`。提案非空，不含 `[降级]/[跳过]/[待补全]`；提案、plan.py、carve.py 的零容忍词 grep 均为 0。P0 通过。

核对依据：`roms/2343.gba`、`native-before.json`、`all-equates.json`、`check.log`（`[PASS] check slots=117 labels=6 renames=23 plates=25 Program_writes=0`，待替换注释 10 处）；`asm/23_sound_cardlist_libc.s` L1968..L3919 全段通读（25 个入口、全部池、跳表 0x08108ddc）；F22 调用者 `open_card_frame_view_for_page`（`asm/22_cardlist_scene.s:3217..3545`，5 处 `bl render_card_frame_slot_to_vram` 及框号）、`render_card_stats_text_unless_timed_out`（L3547..3580）、`tick_card_list_input_and_render` 中 080fe39e..080fe3e0（+0x38 `cmp #0x12; bls` 后 19 项跳表）、`return_one_puzzle_card_list_stub`（L19573..19577）；`asm/23_sound_cardlist_libc.s:1892..1896`（081086f8）、L7293..7303（0810aeb4）；`data/card-mini-frame-palette.s`、`data/main-menu.s:106/155`、`constants/*.inc`。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`23_sound_cardlist_libc.md` §五 第 34 行 F23-Seg-2 = `0x08108788..0x08109608`，25 函数 / 122 word / 117 自动名 / 1 块 4 B。起点为 Seg-1 终点，终点 `08109608` 为 `compute_card_slot_size_bounds` 入口（L3921 `push {r4,r5,lr}`）。|
|C2 原始块归属|✅|段内（L1968..L3919）`ROM_INCBIN`/`.incbin` 0 个，`.byte` 1 行（L3511 `0x01,0x20,0x70,0x47` @ 0x081092fc），进 §5.1，无静默保留；无 disasm 需求。段外被读 ROM 数据：0x09e60a8c 起 0x700 B `.incbin` 被 carve（见 C10），0x09e26334 加标签，0x09e315fa 为生成文件 `card_mini_frame_pal_gap`+0x66（pin）。|
|C3 全 ROM 引用|✅|自跑 `ref_scan.py scan --block 0x081092fc:4 --expect-zero` → `ZERO 0x81092fc +0x4 : label=None`，`blocks=1 REFERENCED=0 NEEDS_REVIEW=0 ZERO=1`，退出码 0。独立路径：全 ROM 每个 2 字节对齐偏移读 u32，与 0x081092fc..0x081092ff 各半字地址的原值及 \|1 比较，0 命中；0x08000000..0x084c8000 每个半字解码 Thumb BL 对，目标落入块内 0 处；0x08108000..0x0810a400 内 B/Bcond 目标落入块内 0 处；块无标签，源码无文本引用。字节 `01 20 70 47` = `movs r0,#1; bx lr`。|
|C4 字值|✅|解析段内 122 个 `.word`（`@ 地址`）：117 个 = plan 槽集合（93 个 `DAT_`、24 个 `PTR_` 标签，全部覆盖），其余 5 个 = 跳表 0x08108ddc..0x08108dec。117 个槽值逐个 = ROM 小端字（独立读 ROM，0 不一致）。47 个 EQ 槽的名称值与槽值一致（10 新 + 11 复用）。|
|C5 常量复用|✅|独立扫描 constants/include 全部 `.equ` 同值项：0xfff6、0xb0a4、0x05000166 无同值；0x06011000 仅 `ICON_SLOT_OBJ_TILE_VRAM_BASE`/`CARD_LIST_SORT_POPUP_ICON_OBJ_TILES_VRAM`/`OPP_CARD_LABEL_TILE_VRAM_A`（他域或 Seg-1 浮窗）；0xb0a0/0xb0a2/0xb0a5..0xb0a7 仅 `CARD_LIST_MSG_FRAME_*`（消息框 9 tile 布局，角/边位置与本格框不同：如 0xb0a2 在消息框为右上、本格框为左下）；0xffff 现有项为他域或 +0x44/+0x12/+0x6e 专用名，+0x1a 用新名成立。11 个复用名在 inc 中存在且值一致。|
|C6 命名|❌|117 个槽标签无重复、在 asm/data/constants/include 整词 0 出现；23 个新函数名与 6 个新数据标签整词 0 出现（含 naming CSV）。**但** `08108a2c` 标签为 `lit_gprng_input_flags_offset_8a2c_8a2c`，地址后缀重复（plan.py L66 的 `eq()` 自动追加后缀，调用时又手写了 `_8a2c`），不符合 `lit_<semantic>_<低 4 hex>` 规范 → 修改 #2。|
|C7 引用接通|✅|7 个 `existing`（gCardListState、gCardListView、EWRAM_BASE、gPrng、gMenuTextTileBuffer、gVijaState、gCardListFontBuf）均为 USER 标签且值一致（check PASS）。6 个 `target_labels` 由 ApplyPlan 建 USER 标签、carve.py 在 rom.s 定义，地址一致；REF 槽 66 个 outgoing 全指向槽值。|
|C8 现名随动|❌|25 份 plate、117 条 EOL 不含 `FUN_/DAT_/PTR_/DWORD_/UNK_` 与段内旧名；comment_tokens 演练（0801b6a0、080ff56c 短语对、080ff7e0、08105754、08105784、08106eb8、081086f8、0810aeb4）替换后句意成立。**但**本段新 plate `08108c4c`、`08109038` 仍引用 `return_one_puzzle_card_list_stub`，该名本身为误名（见 C11），须随修改 #1 改为新名。|
|C9 ASCII|✅|plan.json 解码后 25 份 plate、117 条 EOL、comment_tokens 新文本全 ASCII；carve.py 的中文只写入 rom.s 注释（非 Ghidra）。|
|C10 carve / 表与指针|✅|ROM 0x09e60a8c 读出 13 个 word：12 个奇数指针 −1 依次 = 08108b38、08108cdc、08108c4c、08108d70、08108da4、08108da0、08108eb8、08108eec、08108ee8、08108f80、08108fd8、08108fd4 的入口，第 13 项为 0，第 14 项 0x00010004 即回答值数组首格（4, 1）。步骤写入核对：各步骤函数写入 1、2、3、4、6、7、9、10、12（`(old & 0xc03f) \| step << 6`；08108cb8 `adds r3,#0xfc` 得 0x300 = 步骤 12），无 5/8/11 → 13 项与“三项一组”设计成立。选项格框：两表各读 19 条 20 B 记录，记录 k 的 +0xc ∈ [0x09e60ac0,0x09e60bc4)、+0x10 − +0xc 恒为 0x104；按首个使用记录的列×行×2 复算各数组跨度全部首尾相接（框 0xa/0xb 共用 +0x38，框 0x12 5×7 止于 0x09e60bc4），共 130 格；记录数 19 与消费者一致：`open_card_frame_view_for_page` 传入框号 1..9（r6 = 1..7、080ff6c4 的 8、080ff69e 的 9）、0xa、0xb、0xc、0xd..0x12，`tick_card_list_input_and_render` 080fe3ce `cmp r0,#0x12; bls` 后接 19 项跳表；0x09e60cc8 + 19×20 = 0x09e60e44，0x09e60e44 + 19×20 = 0x09e60fc0（另一表，记录 19 处字节明显不同）。跳表 5 项 pin 到 `switchD_08108dd2__caseD_0..4`：标签在 asm 唯一，标签下首条指令地址 = ROM 表项（0x08108e78/df0/df4/df8/dfc）；`switchD_08108dd2__switchdataD_08108ddc` pin 同样核对；`BG_SCREENBLOCK_29_BASE` = 0x0600e800（`gba_mem.inc:92`）；`card_mini_frame_pal_gap` = 0x09e31554 + 0x20 + 0x20，+0x66 = 0x09e315fa。carve 自测：评审方把 `asm/rom.s` 复制到临时目录连续运行 carve.py 两次（第一次 `carved: forb step names, deck step table + option grid tables, frame tiles label`，第二次 `already carved`），diff 与 `carve-test.diff` 逐字节相同；按 carve.py 的 RENAMED 反向替回旧名后在仓库根目录以 devkitARM as/ld/objcopy 构建，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致。carve 依赖本段新名，须在 Ghidra 投影之后运行（land.sh 顺序满足）。|
|C11 误名|❌|段内 21 个改名与 F22 两个规则 1 改名（080ff56c、080ff7e0）逐一对照代码成立（见下“函数通读”）。**未处理的误名**：`08106eb8 return_one_puzzle_card_list_stub`（F22）。其 3 个调用者（081086fa、08108c4e、0810aeb6）与 08109038 的调用者完全相同，且每处都是先 08106eb8、再 08109038、再 `return_one_card_list_stub`、`init_card_list_display_and_objs` 的固定退出序列；其中 081086f8 是禁卡表页退出、08108c4c 是 Deck Edit 页退出，名称中的 puzzle 无代码依据。提案已把 08109038 由同类理由改为 `return_one_card_list_exit_stub`，并在“待办登记”中自认 08106eb8 名称无依据——按规则 1 应在本计划内一并订正 → 修改 #1。另：080ff56c 函数内的 F22 槽标签 `lit_card_frame_page3_switch_table_f760` 仍沿用已被否定的 card frame 概念，与本计划给该函数的新名矛盾 → 修改 #3。|
|C12 证据|❌|关键结论均给 file:line / 地址区间与置信度，无零容忍词。**一处事实不精确**：`08108da4` plate 写“r 0 or above 4”走恢复分支；代码为 `ldrsh r1,[r0,#0x1e]; cmp r1,#4; bhi caseD_0`（08108dc2..08108dc8），`bhi` 为无符号比较，负值（如 0xffff 取消值）同样进入 case 0 → 修改 #4。|
|C13 残留|✅|段内 117 个自动名槽全部在 plan 中（93 `DAT_` + 24 `PTR_`），段内无 `DWORD_/UNK_` 标签、无非 `.word` 处的自动名。|

## 函数通读要点（独立核对）

- **禁卡表页步骤 1、3..8**：`08108788` 出口码 1 置 gPrng+0x244 bit 2 → 步骤 2（0x80）；2 → 种类 6、+0x1a = 0xffff、+0x1c = +4，b = gSettings 位 9:4（`lsls #0x16; lsrs #0x1a`），b ≤ 9 在 +0x26 字节表中查找，否则 `b + 0xfff6 + (+0x24)` → 步骤 3（0xc0）；3 → `apply_blend_fadeout_flat` → 步骤 6（0x180）；其他清 bit 2 → 步骤 2。`0810890c` → 步骤 4；`08108940` 关闭后 +4 = +0x1c、置 0x244 bit 0、步骤 0；`0810899c` 清 gMenuTextTileBuffer 0x204 B → 步骤 7（0x1c0）；`081089d8` 按 gPrng+0x23a bit 0 分两路（种类 5 + 首个 `check_card_list_entry_valid` 为 0 的槽 → 步骤 3；或恢复 +4、置 0x244 bit 0 → 步骤 0）。plate 与代码一致。
- **Deck Edit 页**：`enter_deck_edit_page` 与 Seg-1 `enter_forb_ltd_lists_page` 同构（位 13:6 取步骤、空项返回 1、非零结果清 +0x204 位 21:14 等）。`08108b38` 的 gPrng+0x244 测试/清除均为 bit 0（`r8 = 1`；`movs r0,#2; rsbs` = ~1）。步骤 2 置 12；步骤 1 出口码 1 → 步骤 3，其余 → 步骤 2；步骤 4 结果 1..4 → 种类 r（种类 1 找首个无效项，2..4 找首个有效项）→ 步骤 6；步骤 7 +0x20 == 1 → 步骤 9（0x240），其余 +0x1a = 种类、种类 = 0 → 步骤 3；步骤 9 模式 2、`load_deck_record_into_card_list(种类 == 4, +0x22)` → 步骤 10（0x280）；步骤 10 → `restore_card_list_from_deck_snapshot`、模式 0 → 步骤 6。新名全部成立。
- **选项格框**：`0810903c` 首帧仅置 bit 4；A 取 `R+0xc[row*cols+col]`，≥0 播 0x24、写 +0x44、置 bit 5，<0 播 2；B 播 1、写 0xffff、置 bit 5；方向键（行/列数 > 1）环绕并置 bit 6；bit 5 未置位时画格图标精灵（tile `(((i/8)*64 + (i%8)*4 + 0x80) >> 1) \| 0x400`）与光标。`08109300` 拷 0x280 B 框 tile 到 0x06009400（BG tile 0xa0..0xb3），按格拷图标到 0x06011000 + (i/8)*0x800 + (i%8)*0x80，BG1 tilemap 画 (2c+2)×(2r+2) 边框与 2x2 格底（`(k*4 + 8) + 0xa0..0xa3`），+0x1e 置 3/6、清 0/4/5（`&~0x11`、`&~0x21`），r1 ≥ 0 时调 `compute_card_slot_display_offset`（F22 五个调用点 r1 均为 −1）。`081095e8` 隐藏光标 0、清 bit 0/3。与“卡片统计文字渲染/卡帧槽渲染”无关，三个新名与 F22 两个规则 1 新名成立。
- **重名与注释令牌**：0810893c/081089d4 以 GAS 后缀名对替换；`return_one_puzzle_deck_init_stub` 裸名在注释中只出现于 08109038 调用者语境（081086f8、0810aeb4 plate），081089d4 自身旧 plate 被新 plate 覆盖（ApplyPlan 先替换注释、后写 plate）。该方案正确；修改 #1 后裸名 `return_one_puzzle_card_list_stub` 也可直接作为令牌（`(?<![A-Za-z0-9_])…(?![A-Za-z0-9_])` 不会命中 `…__0810893c`）。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C11/C8（规则 1）— 订正 08106eb8 并使退出桩成对命名
1. plan.py `RENAMES` 增加 `(0x08106eb8, "return_one_puzzle_card_list_stub", "return_one_card_list_exit_first_stub")`（不入 `DUP`；ApplyPlan 以地址核对，Ghidra 中 0810893c 同名不影响）。
2. 为成对一致，把 08109038 的新名由 `return_one_card_list_exit_stub` 改为 `return_one_card_list_exit_second_stub`（两名在 asm/data/constants/include/naming CSV 整词 0 出现，评审方已 grep）。
3. comment_tokens 随之自动生成裸名对 `return_one_puzzle_card_list_stub → return_one_card_list_exit_first_stub`、`return_one_puzzle_deck_init_stub → return_one_card_list_exit_second_stub`；保留两个 GAS 后缀名对。
4. 改写本段 plate：`08108c4c` 改为 “Call return_one_card_list_exit_first_stub, return_one_card_list_exit_second_stub, return_one_card_list_stub, …”；`08109038` 改为 “Return 1 (movs r0, #1; bx lr). Called by finish_card_list_page_and_save_options, finish_deck_edit_page_and_save_deck and init_puzzle_card_list_display, right after return_one_card_list_exit_first_stub.”。08106eb8 自身 F22 plate 由令牌替换即可（句意成立）。
5. plan.py 的旧名断言（`olds`）须覆盖 `return_one_puzzle_card_list_stub` 裸名（08106eb8 不在 DUP 中即自动纳入）；重跑 plan.py 与只读 check，预期 `renames=24`，待替换注释仍含 081086f8、0810aeb4、08106eb8（以及 08109608 等）。
6. 提案：改名表加 08106eb8 一行（理由：三个调用者均为卡表页退出步骤的固定序列首桩，081086fa/08108c4e/0810aeb6）、08109038 新名改为 `…_second_stub`；删除“待办登记”第 1 条；“注释同步”与统计（改名 24）同步更新。carve.py 不引用这两个函数，无需改动。

### #2 — C6 — 修正 08108a2c 槽标签的重复后缀
plan.py L66 `eq(0x08108a2c, 0x23a, "GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET", "gprng_input_flags_offset_8a2c", …)` 的标签参数改为 `"gprng_input_flags_offset"`，生成 `lit_gprng_input_flags_offset_8a2c`；提案槽表同行同步。

### #3 — C11（规则 1）— 订正 080ff56c 内的 F22 槽标签
plan.py `label_renames` 增加 `["0x80ff760", "lit_card_frame_page3_switch_table_f760", "lit_option_grid_page3_frame_switch_table_f760"]`（新名整词 0 出现，评审方已 grep）；该槽 EOL “Six frame cases for gCardListState+0x12 values 1 through 6.” 保留。提案“注释同步”中登记此项。只读 check 须通过 `label mismatch` 校验。

### #4 — C12 — 订正 08108da4 plate 的分支条件
把 “r 0 or above 4: section +4 = +0x1c, …” 改为 “r outside 1..4 (bhi is an unsigned compare, so 0, negative values and values above 4): section +4 = +0x1c, …”；提案 PLATE 节同步。

### 交 driver 的待办（不阻塞本段）
- F22 `tick_card_list_input_and_render` 的 `card_list_slot_type_case_table`（0x080fe3e4，19 项，按 gCardListView+0x38 分派）、`card_list_slot_type_case_*` 标签与 080fe370 EOL “slot type +0x38”：+0x38 已确认是选项格框框号，名称中的 slot type 宜在后续 F22 跟进中改为 option grid frame 语义。
- `0810aeb4 init_puzzle_card_list_display`：其体为退出序列（三个桩、`init_card_list_display_and_objs`、`save_card_list_to_iwram_deck_record`、置步骤 3），名称中的 init/display 与代码不符，留待所属 F23 段订正。
- 提案原待办第 2、3 条（记录 +2/+8/+9 与 0x09e60fc0 表、gPrng+0x244 bit 2 消费者）保留。

## Reviewer Verdict: F23-Seg-2 = NEEDS_FIX(4 items)

## Mode A 复审

复审对象：提案 SHA256 `c8590c2d7da53ca78cbaf7270694c5657a44bde8235aa6e9c32d8fa79bc3adc9`、plan.py `d01133a064a2a5f4e5f474755c5f51cdf85b543a3004e234a8d50284f703e9e3`、plan.json `d84895a4ff786f23842154a1403154b1cbd571da5874b2f4543c41fc98223648`（评审方重跑 plan.py：`117 REF 66/EQ 47/KEEP 4, pins 9, renames 24, label_renames 13, plates 25, new_eq 10, labels 6`，断言通过，输出与现文件逐字节相同）；carve.py 未变（SHA256 `9a17e486…ae5d`，首轮已验证 byte-identical，本轮改动不涉及它引用的函数与标签）。check.log：`[PASS] check slots=117 labels=6 renames=24 plates=25 Program_writes=0`，待替换注释 12 处（0801b6a0、080fe308、080ff56c、080ff7e0、08105754、08105784、08106eb8、081086f8、081089d4、08108fd4、08109608、0810aeb4）。

|项|结果|核验|
|---|---|---|
|#1 08106eb8 / 08109038|✅|renames 含 `0x8106eb8 return_one_puzzle_card_list_stub → return_one_card_list_exit_first_stub`、`0x8109038 return_one_puzzle_deck_init_stub → return_one_card_list_exit_second_stub`；comment_tokens 含两个裸名对与两个 GAS 后缀名对（lookaround 保证裸名不命中 `…__0810893c/__081089d4`）。plate 08108c4c、08109038 已用新名；提案改名表、注释同步与待办同步更新（原 puzzle 待办已删）。新增待处理 081089d4：其旧 plate 含裸名 `return_one_puzzle_card_list_stub`，ApplyPlan 先做注释替换（步骤 1）、后写 plate（步骤 7），最终被本段新 plate 覆盖，无副作用。|
|#2 08108a2c 标签|✅|`lit_gprng_input_flags_offset_8a2c`，提案槽表同步。|
|#3 + 待办 F22 标签|✅|13 个 label_renames 逐个核对：旧名在 `asm/22_cardlist_scene.s` 唯一定义，定义后首条指令/数据的地址 = 计划地址（0x080fe3e4、0x080fe430、0x080fe49a、0x080fe4ca、0x080fe4f4..0x080fe5d2 七个 row_col、0x080fe3e0、0x080ff760 全部一致）；ApplyPlan 只读预检要求 Ghidra 主符号名 ∈ {旧, 新}，check PASS 即确认 13 个旧名为现主符号。新名（含 24 个函数新名）在 asm/data/constants/include/naming CSV 整词 0 出现。|
|源码一致性|✅|旧名全仓只出现在 `asm/22_cardlist_scene.s`（标签定义、`ldr` 操作数、跳表 `.word` 19 行、slot `.word` 1 行），均由 Ghidra 投影重导出自动随动；`asm/rom.s`、`data/*.s`、constants/include、plan pins 中 0 处引用旧名。comment_tokens 为 13 个旧标签名各备一对，plate/EOL 中的引用一并替换。|
|080fe370 EOL / 080fe308 plate|✅|eol_set `r7: view flags +0x1e and +0x1f, option grid frame number +0x38.`（ASCII）；短语对原文在源码中恰出现 1 次（L763），替换后句子 “…and bit 3 (option grid; its answer runs card_list_option_grid_case_table indexed by the frame number gCardListView+0x38) and the input for page…” 语法与事实成立（+0x38 由 open_card_list_option_grid 写入框号，080fe3ce `cmp #0x12; bls` 后按其分派）。|
|#4 08108da4 plate|✅|“r outside 1..4 (bhi is an unsigned compare, so 0, negative values and values above 4)” 与 08108dc2..08108dc8 一致。|
|回归|✅|plan.json 中写入 Ghidra 的 plate/EOL/eol_set/comment_tokens 全 ASCII（唯一含 CJK 的键为 `equ_comments`，只写 constants/card_list.inc）；无 `FUN_/DAT_` 与旧名残留（plan.py 断言 + 评审 grep）；提案与 plan.py 零容忍词 grep 为 0；slots/pins/equates/target_labels 与首轮相同，C1–C13 首轮结论保持。|

## 最终状态: PASS

## Reviewer Verdict: F23-Seg-2 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f23-seg2-db15`、`.gpr.bak-20261212-f23-seg2`），段内 0 个 `ROM_INCBIN`。只读检查通过后 `apply`：117 个池槽、47 个 equate 绑定、66 条 USER DATA 引用、6 个新标签、24 个函数改名、13 个标签改名、25 份 plate、12 处注释同步。
- 重导出后模块 00、22、23 变化（00 为注释中旧名记号），投影冲突为零，9 项钉住。`carve.py` 在投影后更新步骤表函数名并结构化选项网格表；`constants/card_list.inc` 新增 10 个常量。
- ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块；`0x081092fc` 经 `--expect-zero` 与独立扫描确认零引用。
- CSV 同步 24 行，`doc/dev/eval/` 写入 25 份段内 plate，段外 8 份记号同步。

本地验收记录位于 `output/ghidra-runs/F23-Seg-2/`。
