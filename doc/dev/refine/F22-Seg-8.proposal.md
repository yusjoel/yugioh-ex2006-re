# Refine Proposal: F22-Seg-8  [0x081047e8..0x08105784)

模块 `asm/22_cardlist_scene.s`（L14400..L16242），3,996 B。执行脚本 `output/ghidra-runs/F22-Seg-8/plan.py`（写 `plan.json`）与 `carve.py`；只读检查 `check.log` 为 `[PASS] check slots=80 labels=24 renames=3 plates=8 Program_writes=0`（comment substitutions pending=6，见 §Rule 1）。

## 段测绘

- 函数入口 8 个（Ghidra 原生）：`081047e8` dispatch_card_list_scene_state、`081052aa` set_card_list_slot_count、`08105520` default（ANALYSIS 命名空间 `switchD_08104f32`，asm 标签 `switchD_08104f32__default`）、`08105702` set_scene_mode_flag、`0810573e` return_zero_from_scene_dispatch、`08105740` return_one_from_scene_dispatch、`08105754` return_one_scene_stub、`08105758` query_card_list_max_index。
- 池 word 124 个：76 个普通字面量（全部 `DAT_`/`DWORD_`/`PTR_` 自动名）+ 48 个跳表项（0x08104a94 16 项、0x08104c40 17 项、0x08104d38 9 项、0x08104f38 6 项 ANALYSIS switch）。
- 原始块 4 个，共 472 B：`ROM_INCBIN 0x104ad4, 0x12c`（L14761）、`ROM_INCBIN 0x104c84, 0x6e`（L14812）、`ROM_INCBIN 0x104d5c, 0x3a`（L14860）、`.byte 0x0e, 0x20, 0x72, 0xe2`（L14873，0x08104db0）。其余 40 B 未定义字节为 20 个 2 字节 `.zero` 对齐填充（池前），保持 `.zero`。

## 函数真实范围（far BL，同 Seg-1）

`dispatch_card_list_scene_state` 实际覆盖 0x081047e8..0x08105754（末条 `bx r1` 在 0x0810574e，池 word 0x08105750 属本函数）。证据（high）：

- 序言 `push {r4-r7,lr}; mov r7..r5,r10..r8; push {r5-r7}; sub sp,#0xc`（081047e8..081047f2），唯一尾声在 08105740..0810574e（`add sp,#0xc; pop {r3-r5}; mov r8-r10; pop {r4-r7}; pop {r1}; bx r1`）。081052aa、08105520、08105702、0810573e、08105740 均无序言；08105754 与 08105758 是独立叶函数。
- `08105520`（default）：被 `bl` 从 08104a4a/08104a82/08104c18/08104c2c/08104d24 及新反汇编块内 12 处调用、被 `b` 从 08104dd8 等 11 处跳入，并作为两张跳表的缺省项 14 次；`08105520..0810573c` 不返回调用者，而是落入 0810573e。为帧尾公共段。
- `081052aa`（set_card_list_slot_count）：前一条 081052a8 `movs r0,#0` 顺序落入；08104b0c `b 0x081052a8`；08104a52 `bl`。写 `gCardListState+0x20`（r7 = r10）后 `b return_one_from_scene_dispatch`。+0x20 是场景结果（08104ef6..08104efa Start 时写 1 并在 +0x22 写下标；`asm/23_sound_cardlist_libc.s:2967` 调用者 plate 读 +0x20 == 1 进入名称输入），不是“slot 数量”。
- `08105702`（set_scene_mode_flag）：081056fc..08105700 顺序落入；`strb r0,[r5,#0x1f]`（r5 = gCardListView）后 `b return_zero_from_scene_dispatch`。
- `0810573e`/`08105740`：0810573c `strh` 顺序落入 0810573e，0810573e `movs r0,#0` 落入 08105740 尾声。
- 全部 BL 来源都在 0x081047e8..0x08105754 内（plan.py 对 native-before 的 incoming 断言）。

计划：`far_targets` = 08105520、081052aa、08105702、0810573e、08105740，`far_range` = [0x081047e8, 0x08105754)。片段保留为独立 Ghidra 函数（同 Seg-1 处理 render_card_list_frame_tail），改名/plate 说明其片段身份。0x0810570c..0x0810573d（淡入完成后的 BLDCNT/BLDALPHA 写入）当前不属于任何函数体，ApplyPlan 无对应键，登记于 §5.1 登记节的“遗留”条目。

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/22_cardlist_scene.s --range 0x081047e8 0x08105784` → `blocks=3 REFERENCED=3 NEEDS_REVIEW=0 ZERO=0`（`.byte` 块不在模块扫描内，单独扫描）。逐块：

```
$ python tools/asm-regen/ref_scan.py scan --block 0x08104ad4:0x12c
REFERENCED   0x8104ad4 +0x12c : label=DAT_08104ad4
    WORD  0x8104a94 -> 0x8104ad4  asm.word  prev8=46876800 08104a94
    WORD  0x8104a98 -> 0x8104ad4  asm.word  prev8=08104a94 08104ad4
    WORD  0x8104a9c -> 0x8104afa  asm.word  prev8=08104ad4 08104ad4
    WORD  0x8104aa0 -> 0x8104b0e  asm.word  prev8=08104ad4 08104afa
    WORD  0x8104aa4 -> 0x8104b16  asm.word  prev8=08104afa 08104b0e
    WORD  0x8104aa8 -> 0x8104b1e  asm.word  prev8=08104b0e 08104b16
    WORD  0x8104ac8 -> 0x8104b26  asm.word  prev8=08105520 08105520
    WORD  0x8aab59c -> 0x8104b3c  data-region  prev8=4b2c1088 20450810
    WORD  0x8104acc -> 0x8104b5c  asm.word  prev8=08105520 08104b26
    WORD  0x8104ad0 -> 0x8104b5c  asm.word  prev8=08104b26 08104b5c
    WORD  0x8c71cd0 -> 0x8104bdb  data-region  prev8=8cdbad1d efe90420
blocks=1 REFERENCED=1 NEEDS_REVIEW=0 ZERO=0

$ python tools/asm-regen/ref_scan.py scan --block 0x08104c84:0x6e
REFERENCED   0x8104c84 +0x6e : label=DAT_08104c84
    WORD  0x8104c48 -> 0x8104c84  asm.word  prev8=08104cbc 08104cbc
    WORD  0x8104c54 -> 0x8104c84  asm.word  prev8=08104ca0 08104cbc
    WORD  0x8104c4c -> 0x8104ca0  asm.word  prev8=08104cbc 08104c84
    WORD  0x8104c74 -> 0x8104ca0  asm.word  prev8=08105520 08105520
    WORD  0x8104c40 -> 0x8104cbc  asm.word  prev8=00004687 08104c40
    WORD  0x8104c44 -> 0x8104cbc  asm.word  prev8=08104c40 08104cbc
    WORD  0x8104c50 -> 0x8104cbc  asm.word  prev8=08104c84 08104ca0
    WORD  0x8104c78 -> 0x8104cbc  asm.word  prev8=08105520 08104ca0
    WORD  0x8104c7c -> 0x8104cbc  asm.word  prev8=08104ca0 08104cbc
    WORD  0x8104c80 -> 0x8104cd8  asm.word  prev8=08104cbc 08104cbc
blocks=1 REFERENCED=1 NEEDS_REVIEW=0 ZERO=0

$ python tools/asm-regen/ref_scan.py scan --block 0x08104d5c:0x3a
REFERENCED   0x8104d5c +0x3a : label=DAT_08104d5c
    WORD  0x8104d38 -> 0x8104d5c  asm.word  prev8=00004687 08104d38
    WORD  0x8104d3c -> 0x8104d66  asm.word  prev8=08104d38 08104d5c
    WORD  0x8701898 -> 0x8104d6a  data-region  prev8=948aabb5 5ab11870
    WORD  0x8104d40 -> 0x8104d72  asm.word  prev8=08104d5c 08104d66
    WORD  0x8104d44 -> 0x8104d7e  asm.word  prev8=08104d66 08104d72
    WORD  0x8104d48 -> 0x8104d82  asm.word  prev8=08104d72 08104d7e
    WORD  0x8104d4c -> 0x8104d86  asm.word  prev8=08104d7e 08104d82
blocks=1 REFERENCED=1 NEEDS_REVIEW=0 ZERO=0

$ python tools/asm-regen/ref_scan.py scan --block 0x08104db0:4
REFERENCED   0x8104db0 +0x4 : label=None
    WORD  0x8104d58 -> 0x8104db0  asm.word  prev8=08104d96 08104dac
blocks=1 REFERENCED=1 NEEDS_REVIEW=0 ZERO=0
```

三条 `data-region` 命中（源 0x08aab59c、0x08c71cd0、0x08701898）的目标 0x08104b3c、0x08104bdb、0x08104d6a 分别是 BL 前半字、BL 前半字地址|1、`mov r2,r10` 指令内部，非入口；判定由同块的 asm.word 跳表命中决定，不受影响。

|块|判定|逐字节分类（objdump -Mforce-thumb 全解码）|入口|
|---|---|---|---|
|0x08104ad4 +0x12c|disasm + 池|0x08104ad4..0x08104bf0 代码（0x11c B）；0x08104bf0..0x08104c00 4 个对齐池 word：0x020053f8、0x0202a2c0、0x00001830、0x00001834（被 08104b6a/08104b6e/08104b8c/08104bc2 的 `ldr pc-rel` 读取）|跳表项 ad4、afa、b0e、b16、b1e、b26、b5c（afa/b0e/b16/b1e 同时是前一条 `bl render_card_list_scene_frame_tail` 的顺序后继）|
|0x08104c84 +0x6e|disasm|全部代码（4 段相同模式：读 view+0x44，非 0 则 BL 帧尾，否则置 +0x1f bit0 / 写结果 0）|c84、ca0、cbc、cd8|
|0x08104d5c +0x3a|disasm|全部代码|d5c、d66、d72、d7e、d82、d86（表项）+ d92（d8c `beq` 目标）|
|0x08104db0 +4|disasm|`movs r0,#0xe; b 0x0810529a`|db0（菜单条目 8 的表项）|

`disasm` 计划为 4 个纯代码区间（`function` = 0x081047e8，加入 dispatch 函数体）；`data_words` = 0x08104bf0/bf4/bf8/bfc，同时列入 `slots`。§5.1 无新增。

## 关键结构证据 (R6)

- **列表种类 k = gCardListState+0x18**（high）：k=4 的条目数为 `get_card_data_format_id()`，k=5/6 为 `gCardListState+0x24 + 12`，其余 60（08105758..08105782；同式出现在 Start/A/滚动/窗口判定 20 余处）。有效条目判定三分支：k=4 `0<=i<format_id`；k=5/6 `i<+0x24` 或 EWRAM_BASE+0x6c28 位图位 `i-+0x24`；其余 EWRAM_BASE+0x53f0 位图位 i（Seg-5 DECK_RECIPE_VALID_BITS_OFFSET）。调用者 plate（`asm/23_sound_cardlist_libc.s:2794`）称状态 1..4 写 slot_type 1..4 至 +0x18；`asm/23_sound_cardlist_libc.s:2300` 在禁卡表密码输入后写 +0x18 = 5。
- **0x0202a2c0 / gRamBanlistTable / 0x6c28**（high）：动作 20/21（08104b5c..08104bec）`copy_bytes_by_halfword(0x020053f8 + j*0x204, 0x0202a2c0, 0x204)`，j = i - gCardListState+0x24；再置 `0x020053f8+0x1830 = 0x02006c28` 位图位 j。`gRamBanlistTable`（`constants/ewram.inc:779`）+ j*0x204 = EWRAM_BASE+CUSTOM_BANLIST_TABLE_EWRAM_OFFSET(0x3fd0)+(j+10)*0x204（`constants/card_list.inc:12`，索引 >=10 为自定义），0x1830 = 12*0x204，故位图紧随 12 个自定义槽；0x1834 处为 gSettings（0x02006c2c），08104bc6..08104bcc 取位 9:4 与 j+10 比较，相等则 `write_fw_banlist_limits_to_ewram(j)` + `populate_card_list_from_banlist()`。0x0202a2c0 是 `dispatch_banlist_pass_input_frame(0x0202a2c0)` 的缓冲（`asm/23_sound_cardlist_libc.s:2300`）；Ghidra 现名 `gMenuTextTileBuffer`（F20 字体图块用途，同址复用），本段 REF 沿用现名，EOL 写明用途。
- **名称输入**（high）：gCardListView+0x1f bit7 置位期间（08104826..08104834），以 `page_state_dispatcher(text, limit)`（`asm/00_system_str_vija.s:13073`，首步调用 commit_input_name_to_buf）跑名称输入；limit = 语言非 0 ? 0x16 : 0xb（08104892..0810489e）。k=0 时文本为 gCardListState+0x6c，存语言字节 +0x83；其余 k 为配方 i = EWRAM_BASE+0x1250+i*0x118（gCampaignSpriteCtxBase），语言字节 +0x17（EWRAM_BASE+0x1267+i*0x118）。存储语言字节零值性与当前语言零值性不一致时初值改用 0x09e52804 处空串（0810485c..0810488a / 0810494a..08104978）。结束后 gPrng+0x23a bit0 为 0 才 `strcpy(name, gPrng+0x21a)` 并写语言位（`asm/00_system_str_vija.s:13003` 注 gPrng+0x21a 为已提交名称）。配方路径额外 `write_save_image_to_sram`（08104a02）。
- **0x09e52804 = 空串**（high）：4 个 0 字节，前为断言串 "handle != NNS_G2D_INVALID_CELL_TRANSFER_STATE_HANDLE" 的 NUL 与对齐 0，后接 "inc/nitro/g2_oam.h"。全 ROM 对齐 word 命中仅 081048f8、08104a10（本段）。carve 为 `card_list_empty_name_str`。
- **动作码 gCardListView+0x38**（high）：+0x1f bit0 置位时按 `+0x38 - 6` 跳 0x08104a94 表（08104a76..08104a8e）；对话动画完成（+0x1e bit5）后按同下标跳 0x08104c40 表（08104c20..08104c38），view+0x44 为 0 则置 +0x1f bit0（下帧执行）或对 22 直接以结果 0 退出。A 键调用 `render_card_frame_scene(id, 0)` 传入的 id（2、6、7、8、9、10、11、12、13、14、0x13、0x14、0x15、0x16、0x17）与两表处理的码值同一编号域；render_card_frame_scene 内部写 +0x38 的位置未在本段核实（med）。
- **菜单 (k=0)**（high）：r8 = card_list_menu_item_lists[view+0x22]（u32 条目数、条目 ID 指针，Seg-7 carve）；A 取当前行条目 ID 跳 0x08104d38 表：0/1/2 写 gCardListState+0x1e = 1/2/3 并返回 1（调用者 `asm/23_sound_cardlist_libc.s:2794` 读 +0x1e 5 路分派）；3/4 消息 9/10；5 `find_card_over_copy_limit()` 非 0 消息 11 否则 12；6 进入名称输入（`return_one_card_list_stub`、`clear_dispcnt_backdrop_and_obj_list`、`apply_blend_fadeout_flat`，置 +0x1f bit7，返回 0）；7/8 消息 13/14。Seg-7 关于 0x08105ca2 的备注不在本段范围（段止 0x08105784），本段内 card_list_menu_item_lists 的用法为 08104800..08104804（r8）、08104d14..08104d1e（条目 ID）、08104dfe/08104e0a（条目数回绕），与 Seg-7 结论一致。
- **帧尾**（high）：见 08105520 plate；BLDCNT 0x3e41 = BG0 第一目标 | alpha 模式 | BG1..BG3/OBJ/BD 第二目标；BLDALPHA 0xe2<<3 = 0x710、0xa2<<3 = 0x510（08105720..0810573a）。

## 函数改名 (FUNC_RENAME)

|地址|旧名|新名|indeg|理由|
|---|---|---|---|---|
|08105520|default（`switchD_08104f32__default`）|render_card_list_scene_frame_tail|30|dispatch 的公共帧尾（行/光标 OAM、BG1、WIN0、淡入/混合），不是 switch 缺省分支专用；须同时移入全局命名空间|
|081052aa|set_card_list_slot_count|exit_card_list_scene_with_result|1 BL + 落入 + B|写的是场景结果 gCardListState+0x20 后返回 1，与“slot 数量”不符|
|08105758|query_card_list_max_index|get_card_list_kind_entry_count|2|返回条目数（排他上界 60 / +0x24+12 / format_id），不是最大下标|

保留：dispatch_card_list_scene_state、set_scene_mode_flag（写 gCardListView+0x1f 标志字节，名称不矛盾）、return_zero_from_scene_dispatch、return_one_from_scene_dispatch、return_one_scene_stub。

**命名空间**：08105520 的函数符号在 ANALYSIS 命名空间 `switchD_08104f32` 内，`ExportRangeToGas.py:152` 用 `getName(True)` 导出定义名。仅用 `f.setName` 不改命名空间，导出会得到 `switchD_08104f32__render_card_list_scene_frame_tail`。plan.json 键 `rename_global_ns: ["0x8105520"]`：`F22-common/ApplyPlan.py` apply 第 6 步对 `rename_global_ns` 中的入口调用 `setNameAndNamespace(new, globalNamespace, USER_DEFINED)` 并回读命名空间。14 个指向 08105520 的跳表项 pin 为 `render_card_list_scene_frame_tail`（ExportRangeToGas 对 ROM 非 LABEL 符号目标输出裸值，见其 `in_rom and sym.getSymbolType() != SymbolType.LABEL`），依赖上述命名空间迁移。

## 新标签 (target_labels, 24)

|地址|名|
|---|---|
|08104a94|card_list_scene_action_case_table（16 项）|
|08104ad4 / afa / b0e / b16 / b1e / b26 / b5c|card_list_action_case_save_recipe / _load_record / _reset_sections / _rebuild_sections / _return_over_limit / _load_banlist / _save_custom_banlist|
|08104c40|card_list_scene_confirm_case_table（17 项）|
|08104c84 / ca0 / cbc / cd8|card_list_confirm_case_arm_8_11 / _arm_9_19 / _arm_6_7_10_20_21 / _exit_22（名中数字为使用该项的动作码）|
|08104d38|card_list_menu_item_case_table（9 项）|
|08104d5c / d66 / d72 / d7e / d82 / d86 / d96 / dac / db0|card_list_menu_item_case_result_1 / _result_2 / _result_3 / _message_9 / _message_10 / _check_copy_limit、card_list_start_name_input（亦为 k=3 A 的 B 目标 08105124）、card_list_menu_item_case_message_13 / _message_14|
|09e52804|card_list_empty_name_str（carve.py 同名定义）|

ANALYSIS switch `switchD_08104f32`（按 k-1 分派 A 键，6 项 caseD_0,1,2,1,4,5）沿用 Seg-2/Seg-6 方式：表头槽 KEEP + pin `switchD_08104f32__switchdataD_08104f38`，6 个表项 pin 到现有 `switchD_08104f32__caseD_n`（plan.py 断言 asm 中标签地址 = ROM 表项值）。

## 新增 constants

`constants/card_list.inc`（equ_comments 已备中文注释）：

|名|值|理由|
|---|---|---|
|DECK_RECIPE_TABLE_OFFSET|0x1250|EWRAM_BASE 基址；现有同值 GSETTINGS_TEXT_FIELD_A_OFF 描述 gSettings+0x1250，基址不符（同 Seg-5 DECK_RECIPE_VALID_BITS_OFFSET 先例）|
|DECK_RECIPE_NAME_LANG_OFFSET|0x1267|同上，对应 GSETTINGS_TEXT_FIELD_B_OFF|
|CUSTOM_BANLIST_VALID_BITS_OFFSET|0x6c28|无现有 equate|
|CUSTOM_BANLIST_VALID_BITS_FROM_TABLE|0x1830|gRamBanlistTable 基址偏移|
|GSETTINGS_FROM_RAM_BANLIST_TABLE|0x1834|gRamBanlistTable 基址偏移；现有同值 MIRAGE_DRAGON_CID 为卡号|
|CARD_LIST_SCENE_BLDCNT_BG0_ALPHA|0x3e41|无现有 equate|

复用：GSETTINGS_OFFSET、GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET（gPrng+0x23a，同 Seg-1）、DECK_RECIPE_VALID_BITS_OFFSET、CARD_LIST_DECK_COUNT_OFFSET、DISPCNT_BG1_CLEAR_U16_MASK、DISPCNT_WIN0_CLEAR_MASK。无新 RAM 全局。

## carve 计划 (R7)

`carve.py`：`asm/rom.s:2716` `.incbin 0x1E50FF6, 0x77DE` → `.incbin 0x1E50FF6, 0x180E` + `card_list_empty_name_str: .asciz ""` + `.zero 3` + `.incbin 0x1E52808, 0x5FCC`（总量断言 0x77DE）。幂等（第二次运行输出 already carved）；临时副本 `carvetest/rom.s` 汇编链接结果 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（`carve-test-sha1.txt`、`carve-test.diff`）。

## Rule 1（段前 plate 订正）

- Seg-6 的 4 个 plate（08102fc4、08103020、081030c4、08103100）结尾 "inside the ROM_INCBIN block 0x08104ad4..0x08104c00" → "reached through card_list_scene_action_case_table"（comment_tokens 短语对；check 列出 4 处待替换）。替换后为 "(BL at 0x08104ad6, reached through card_list_scene_action_case_table)" 等，BL 位于 card_list_action_case_save_recipe/_load_record/_reset_sections/_return_over_limit 内。
- `asm/23_sound_cardlist_libc.s:2300`（081089d8）plate 中 query_card_list_max_index → get_card_list_kind_entry_count（名称 token）。
- 08105740 旧 plate 含 set_card_list_slot_count，token 替换后再被本段新 plate 覆盖。

## §5.1 登记

- 原始块：无新增（4 个原始块全部 REFERENCED 且为代码/池）。
- 遗留：`0x0810570c..0x0810573d`（淡入完成后的 BLDCNT/BLDALPHA 写入，属 dispatch_card_list_scene_state 逻辑，不属于任何 Ghidra 函数体；ApplyPlan 无函数体扩展键，本段不改）。

## Plates (8)

- `081047e8`: Per-frame handler of the card list picker scene; list kind k = gCardListState+0x18. r10 = gCardListState, r5 = gCardListView, r8 = card_list_menu_item_lists record gCardListView+0x22, r2 = keys gPrng+0x148, r4 = r2 & ~gPrng+0x14e, i = top row +0x26 plus row +0x24. Name input (gCardListView+0x1f bit 7): run page_state_dispatcher(text, 0x16, or 0xb for language 0) with the deck name gCardListState+0x6c (k = 0) or the name of deck recipe i, or with card_list_empty_name_str when the zero-ness of the stored language byte (+0x83, recipe +0x17) differs from that of the language; return 0 until it ends. Then, unless gPrng+0x23a bit 0 is set, copy the name from gPrng+0x21a and store the language (recipes are written with write_save_image_to_sram after the redraw), reinitialize with init_card_list_scene_display_and_cursor, keep the cursor and clear bit 7. Otherwise a positive exit countdown gCardListView+0x2c counts up and after 59 frames exits with result 0. gCardListView+0x1f bit 0 runs action gCardListView+0x38 through card_list_scene_action_case_table: 6, 7 save recipe i; 8 load record i; 9 reset sections; 10 rebuild sections; 11 return over-limit copies; 19 load banlist i; 20, 21 save the password banlist to custom slot i - gCardListState+0x24. gCardListView+0x1e bit 7 ticks the slot animation; once bit 5 is set card_list_scene_confirm_case_table arms the action (+0x1f bit 0) when the answer gCardListView+0x44 is 0, or exits with result 0 for 22. Kind 0 (menu): A runs card_list_menu_item_case_table for the item under the cursor (items 0..2 store menu result 1..3 at gCardListState+0x1e and return 1, 3/4/7/8 open messages 9/10/13/14, 5 opens 11 or 12 by find_card_over_copy_limit(), 6 starts the name input), B stores menu result 0 at gCardListState+0x1e and returns 1, up/down move the row with wrap. Other kinds: Start (k 1..4) returns valid i as result 1 at +0x20 with i at +0x22; A opens message 2 (k 1, 39 or fewer deck cards), 6/7 (k 1), 8 (k 2, 4), the name input (k 3), 0x17/0x14/0x15 (k 5) or 0x13 (k 6) with render_card_frame_scene(id, 0); B exits with result 0 or opens message 0x16 (k 5, gCardListView+0x20 bit 0 clear); directions scroll 8 visible rows and redraw with render_banlist_card_row_text. Other exits store the result at gCardListState+0x20 and return 1; other paths return 0 through render_card_list_scene_frame_tail. BL to render_card_list_scene_frame_tail, exit_card_list_scene_with_result, set_scene_mode_flag, return_zero_from_scene_dispatch and return_one_from_scene_dispatch are long branches inside this function. Valid entry i: kind 4 needs 0 <= i < get_card_data_format_id(); kinds 5 and 6 need 0 <= i < gCardListState+0x24 or bit i - gCardListState+0x24 of the u32 bitmap at EWRAM_BASE+CUSTOM_BANLIST_VALID_BITS_OFFSET; other kinds need bit i at EWRAM_BASE+DECK_RECIPE_VALID_BITS_OFFSET.
- `081052aa`: Fragment of dispatch_card_list_scene_state: store r0 as the scene result at gCardListState+0x20 and return 1 through return_one_from_scene_dispatch. Entered by fall-through from the preceding movs r0,#0 (B key, reached also by B from card_list_action_case_load_record) and by a long-branch BL from the exit countdown.
- `08105520`: Shared tail of dispatch_card_list_scene_state, entered by long-branch BL, by B, through 14 entries of card_list_scene_action_case_table and card_list_scene_confirm_case_table, and by fall-through after the row redraw. Draw the slot rows with write_card_slot_oam_all_rows unless the exit countdown gCardListView+0x2c is in 1..7, 16..23, 32..39 or above 59. For list kinds other than 0 draw the cursor with write_card_cursor_oam_by_scroll and decrement the arrow timers +0x2e and +0x30. Call build_palette_row_to_obj_pal_slot and, for kinds other than 0, tick_scene_anim_counter_mod29. With gCardListView+0x1e bits 4 and 7 set show BG1 at offsets 8 - +0x34 and 8 - +0x36, else hide BG1. Kinds other than 0 set WIN0 to X 0..240 and Y 0..144, or Y 0..160 when entry top+row is valid, the kind is not 5 or 6, +0x1f bit 0 is clear and the countdown is not positive, with WININ 0x3f, WINOUT 0x3e and DISPCNT WIN0 on; kind 0 turns WIN0 off. Until gCardListView+0x1f bit 6 is set call tick_blend_step_by_delta(0x10) and set bit 6 through set_scene_mode_flag when it returns nonzero; afterwards write BLDCNT CARD_LIST_SCENE_BLDCNT_BG0_ALPHA and BLDALPHA 0x710 (kind 0) or 0x510. Return 0.
- `08105702`: Fragment of dispatch_card_list_scene_state: store r0 to the flag byte gCardListView+0x1f and return 0 through return_zero_from_scene_dispatch. Entered by long-branch BL (clear bit 7 after the name input, set bit 7 in card_list_start_name_input) and by fall-through from render_card_list_scene_frame_tail when the fade sets bit 6.
- `0810573e`: Return path of dispatch_card_list_scene_state: set r0 to 0 and fall into return_one_from_scene_dispatch. Entered by fall-through from render_card_list_scene_frame_tail, by B and by long-branch BL.
- `08105740`: Epilogue of dispatch_card_list_scene_state: release 0xc stack bytes, restore r8 through r10 and r4 through r7 and return r0. Entered by fall-through from return_zero_from_scene_dispatch and by long-branch BL or B with r0 = 1.
- `08105754`: Return 1 without side effects. Called next to dispatch_card_list_scene_state by tick_card_list_scene_mode0_exit, tick_deck_edit_card_list_frame and tick_deck_edit_name_input_frame.
- `08105758`: Return the number of entries of list kind gCardListState+0x18: get_card_data_format_id() for kind 4, gCardListState+0x24 + 12 (built-in banlists plus 12 custom slots) for kinds 5 and 6, and 60 deck recipes for other kinds.

## 完整槽表 (80；* = data_words 新建)

|槽|值|类型|名称|标签|EOL|
|---|---|---|---|---|---|
|08104868|0202a4d0|REF|gCardListState|lit_gcardliststate_4868|r10: +0x18 list kind, +0x1e menu result, +0x20 result, +0x22 index, +0x24 built-in banlist count.|
|0810486c|0202f3c0|REF|gCardListView|lit_gcardlistview_486c|r5: +0x1e/+0x1f flags, +0x22 menu set, +0x24 row, +0x26 top row, +0x2c exit countdown, +0x38 action.|
|08104870|09e60558|REF|card_list_menu_item_lists|lit_card_list_menu_item_lists_4870|r8 = record gCardListView+0x22 * 8: u32 item count, pointer to item IDs.|
|08104874|03000040|REF|gPrng|lit_gprng_4874|Keys: r2 = gPrng+0x148, r4 = r2 & ~gPrng+0x14e.|
|08104878|02000000|REF|EWRAM_BASE|lit_ewram_base_4878|Kind 0 name input: gSettings base for the language test.|
|0810487c|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_487c|Language 0 sets r3; the deck name +0x6c is kept when +0x83 is zero exactly when r3 is set.|
|081048f8|09e52804|REF|card_list_empty_name_str|lit_card_list_empty_name_str_48f8|Initial input text when the stored name language class differs.|
|081048fc|02000000|REF|EWRAM_BASE|lit_ewram_base_48fc|gSettings base: language bits 2:0 pick limit 0x16 (nonzero) or 0xb.|
|08104900|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_4900|Language bits 2:0 are stored at gCardListState+0x83 after the input.|
|08104904|03000040|REF|gPrng|lit_gprng_4904|Name input flag byte at +0x23a; committed name at +0x21a.|
|08104908|0000023a|EQ|GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET|lit_gprng_name_input_flags_off_4908|Bit 0 clear: strcpy gCardListState+0x6c from gPrng+0x21a (+0x23a - 0x20).|
|0810490c|02029eb0|REF|gVijaState|lit_gvijastate_490c|reset_obj_palette_vram_and_list argument when the input ends.|
|08104910|0202f440|REF|gCardListFontBuf|lit_gcardlistfontbuf_4910|store_ewram_ctx_ptr_and_clear_mode_flags argument when the input ends.|
|08104954|02000000|REF|EWRAM_BASE|lit_ewram_base_4954|Recipe rename: gSettings base and recipe language byte base.|
|08104958|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_4958|Language 0 sets r3 for the keep-name test.|
|0810495c|00001267|EQ|DECK_RECIPE_NAME_LANG_OFFSET|lit_deck_recipe_name_lang_offset_495c|EWRAM_BASE+0x1267 + i * 0x118: language byte (+0x17) of deck recipe i.|
|08104974|02001250|REF|gCampaignSpriteCtxBase|lit_gcampaignspritectxbase_4974|Name of recipe i at +i * 0x118 is the initial input text.|
|08104a10|09e52804|REF|card_list_empty_name_str|lit_card_list_empty_name_str_4a10|Initial input text when the recipe name language class differs.|
|08104a14|02000000|REF|EWRAM_BASE|lit_ewram_base_4a14|gSettings base; recipe array base for the name copy and language byte.|
|08104a18|00006c2c|EQ|GSETTINGS_OFFSET|lit_gsettings_offset_4a18|Language bits 2:0 pick limit 0x16 (nonzero) or 0xb.|
|08104a1c|03000040|REF|gPrng|lit_gprng_4a1c|Name input flag byte at +0x23a; committed name at +0x21a.|
|08104a20|0000023a|EQ|GPRNG_MAIN_MENU_LAYOUT_FLAGS_OFFSET|lit_gprng_name_input_flags_off_4a20|Bit 0 clear: strcpy recipe i name from gPrng+0x21a (+0x23a - 0x20).|
|08104a24|00001250|EQ|DECK_RECIPE_TABLE_OFFSET|lit_deck_recipe_table_offset_4a24|EWRAM_BASE+0x1250 + i * 0x118 = name of deck recipe i (gCampaignSpriteCtxBase).|
|08104a28|00001267|EQ|DECK_RECIPE_NAME_LANG_OFFSET|lit_deck_recipe_name_lang_offset_4a28|Language bits 2:0 stored at byte +0x17 of recipe i.|
|08104a2c|02029eb0|REF|gVijaState|lit_gvijastate_4a2c|reset_obj_palette_vram_and_list argument when the input ends.|
|08104a30|0202f440|REF|gCardListFontBuf|lit_gcardlistfontbuf_4a30|store_ewram_ctx_ptr_and_clear_mode_flags argument when the input ends.|
|08104a90|08104a94|REF|card_list_scene_action_case_table|lit_card_list_scene_action_case_table_4a90|16 cases for gCardListView+0x38 - 6 when +0x1f bit 0 is set.|
|08104bf0*|020053f8|REF|gRamBanlistTable|lit_grambanlisttable_4bf0|Custom banlist j = i - gCardListState+0x24 at +j * 0x204 receives the copy.|
|08104bf4*|0202a2c0|REF|gMenuTextTileBuffer|lit_gmenutexttilebuffer_4bf4|Source of the 0x204-byte banlist block (banlist password input buffer).|
|08104bf8*|00001830|EQ|CUSTOM_BANLIST_VALID_BITS_FROM_TABLE|lit_custom_banlist_valid_bits_from_table_4bf8|gRamBanlistTable+0x1830 = EWRAM_BASE+0x6c28: bit j = custom slot j saved.|
|08104bfc*|00001834|EQ|GSETTINGS_FROM_RAM_BANLIST_TABLE|lit_gsettings_from_ram_banlist_table_4bfc|gRamBanlistTable+0x1834 = gSettings; bits 9:4 == j + 10 reload the banlist.|
|08104c3c|08104c40|REF|card_list_scene_confirm_case_table|lit_card_list_scene_confirm_case_table_4c3c|17 cases for gCardListView+0x38 - 6 after the confirm animation.|
|08104d34|08104d38|REF|card_list_menu_item_case_table|lit_card_list_menu_item_case_table_4d34|9 cases for the menu item ID under the cursor (kind 0, A).|
|08104ec0|02000000|REF|EWRAM_BASE|lit_ewram_base_4ec0|Start, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|08104ec4|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_4ec4|Start, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08104f00|02000000|REF|EWRAM_BASE|lit_ewram_base_4f00|Start, kinds 1..3: EWRAM base of the saved-slot bitmap.|
|08104f04|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_4f04|Start, kinds 1..3: bit i = deck recipe i saved.|
|08104f34|08104f38|KEEP|—|lit_card_list_kind_a_switch_table_4f34|6 cases for list kind gCardListState+0x18 - 1 on A.|
|08104f64|00001a16|EQ|CARD_LIST_DECK_COUNT_OFFSET|lit_card_list_deck_count_off_4f64|Kind 1: 39 or fewer deck cards opens message 2.|
|08104f80|0202a4d0|REF|gCardListState|lit_gcardliststate_4f80|Kind 1: +0x18 kind and +0x24 built-in banlist count for the entry test.|
|08104fc4|02000000|REF|EWRAM_BASE|lit_ewram_base_4fc4|Kind 1 A, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|08104fc8|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_4fc8|Kind 1 A, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08104ff4|02000000|REF|EWRAM_BASE|lit_ewram_base_4ff4|Kind 1 A, recipes: EWRAM base of the saved-slot bitmap.|
|08104ff8|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_4ff8|Kind 1 A, recipes: bit i = deck recipe i saved.|
|08105058|02000000|REF|EWRAM_BASE|lit_ewram_base_5058|Kinds 2/4 A, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|0810505c|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_505c|Kinds 2/4 A, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105090|02000000|REF|EWRAM_BASE|lit_ewram_base_5090|Kinds 2/4 A, recipes: EWRAM base of the saved-slot bitmap.|
|08105094|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_5094|Kinds 2/4 A, recipes: bit i = deck recipe i saved.|
|081050f0|02000000|REF|EWRAM_BASE|lit_ewram_base_50f0|Kind 3 A, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|081050f4|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_50f4|Kind 3 A, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105128|02000000|REF|EWRAM_BASE|lit_ewram_base_5128|Kind 3 A, recipes: EWRAM base of the saved-slot bitmap.|
|0810512c|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_512c|Kind 3 A, recipes: bit i = deck recipe i saved.|
|0810515c|0202a4d0|REF|gCardListState|lit_gcardliststate_515c|Kind 5: +0x18 kind and +0x24 built-in banlist count.|
|081051a0|02000000|REF|EWRAM_BASE|lit_ewram_base_51a0|Kind 5 A, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|081051a4|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_51a4|Kind 5 A, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|081051d0|02000000|REF|EWRAM_BASE|lit_ewram_base_51d0|Kind 5 A, recipes: EWRAM base of the saved-slot bitmap.|
|081051d4|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_51d4|Kind 5 A, recipes: bit i = deck recipe i saved.|
|08105230|02000000|REF|EWRAM_BASE|lit_ewram_base_5230|Kind 6 A, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|08105234|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_5234|Kind 6 A, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|08105268|02000000|REF|EWRAM_BASE|lit_ewram_base_5268|Kind 6 A, recipes: EWRAM base of the saved-slot bitmap.|
|0810526c|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_526c|Kind 6 A, recipes: bit i = deck recipe i saved.|
|0810539c|0202a4d0|REF|gCardListState|lit_gcardliststate_539c|Down: list size from +0x18 kind (get_card_data_format_id, +0x24 + 12, 60).|
|08105488|0202a4d0|REF|gCardListState|lit_gcardliststate_5488|Right: list size from +0x18 kind for the last top row.|
|081055bc|04000014|KEEP|—|lit_bg1hofs_55bc|View+0x1e bits 4 and 7: BG1HOFS = 8 - view+0x34.|
|081055c0|04000016|KEEP|—|lit_bg1vofs_55c0|BG1VOFS = 8 - view+0x36.|
|08105600|0000fdff|EQ|DISPCNT_BG1_CLEAR_U16_MASK|lit_dispcnt_bg1_clear_mask_5600|Hide BG1 when view+0x1e bits 4 and 7 are not both set.|
|08105604|0202a4d0|REF|gCardListState|lit_gcardliststate_5604|+0x18 kind and +0x24 count for the window test of entry top+row.|
|08105648|02000000|REF|EWRAM_BASE|lit_ewram_base_5648|Window test, kinds 5/6: EWRAM base of the saved-slot bitmap.|
|0810564c|00006c28|EQ|CUSTOM_BANLIST_VALID_BITS_OFFSET|lit_custom_banlist_valid_bits_offset_564c|Window test, kinds 5/6: bit i - gCardListState+0x24 = custom banlist slot saved.|
|081056a4|02000000|REF|EWRAM_BASE|lit_ewram_base_56a4|Window test, recipes: EWRAM base of the saved-slot bitmap.|
|081056a8|000053f0|EQ|DECK_RECIPE_VALID_BITS_OFFSET|lit_deck_recipe_valid_bits_offset_56a8|Window test, recipes: bit i = deck recipe i saved.|
|081056ac|04000040|KEEP|—|lit_win0h_56ac|WIN0 X range 0 to 240.|
|081056d4|04000044|KEEP|—|lit_win0v_56d4|WIN0 Y range 0 to 144, or 0 to 160 for a valid entry.|
|081056d8|04000048|KEEP|—|lit_winin_56d8|WININ 0x3f and WINOUT 0x3e.|
|08105708|0000dfff|EQ|DISPCNT_WIN0_CLEAR_MASK|lit_dispcnt_win0_clear_mask_5708|Kind 0: disable WIN0.|
|08105728|04000050|KEEP|—|lit_card_list_scene_bldcnt_5728|After the fade (view+0x1f bit 6): BG0 alpha blend.|
|0810572c|00003e41|EQ|CARD_LIST_SCENE_BLDCNT_BG0_ALPHA|lit_card_list_scene_bldcnt_bg0_alpha_572c|BG0 first target, alpha blend, BG1-BG3, OBJ and backdrop second target.|
|08105730|04000052|KEEP|—|lit_card_list_scene_bldalpha_5730|Kind 0: BLDALPHA 0x710.|
|08105750|04000052|KEEP|—|lit_card_list_scene_bldalpha_5750|Kinds other than 0: BLDALPHA 0x510.|
|08105768|0202a4d0|REF|gCardListState|lit_gcardliststate_5768|+0x18 list kind; +0x24 built-in banlist count for kinds 5 and 6.|

## 求助

无。

## Executor Report: F22-Seg-8
- 槽: EQ=29 REF=42 KEEP=9 FUNC_RENAME=3 PLATE=8
- carve=1 disasm=4 range §5.1=0（另登记 1 条遗留：0x0810570c..0x0810573d 不属任何函数体）
- 新增 constants/全局: DECK_RECIPE_TABLE_OFFSET, DECK_RECIPE_NAME_LANG_OFFSET, CUSTOM_BANLIST_VALID_BITS_OFFSET, CUSTOM_BANLIST_VALID_BITS_FROM_TABLE, GSETTINGS_FROM_RAM_BANLIST_TABLE, CARD_LIST_SCENE_BLDCNT_BG0_ALPHA
- 求助: none（rename_global_ns 已由 F22-common/ApplyPlan.py apply 第 6 步实现）
- proposal: doc/dev/refine/F22-Seg-8.proposal.md
