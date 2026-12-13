# F23-Seg-1 独立评审

基线 `7c441f94`。评审对象：[提案](F23-Seg-1.proposal.md)（SHA256 `a7c50e0ebaea485262b44264cba7fa43f5b302accb01f33097a3f6bb1e3fbafb`）、`output/ghidra-runs/F23-Seg-1/plan.py`（SHA256 `59259c67ac429ff82e90d7f5b43b4b6c5c7cac304d244fb0dd03d7c2d7db1273`）及其输出 `plan.json`（SHA256 `4fcf4859203e977687a4f3243a394aba2335ee0f928652badfb87b261860d817`；评审方重跑 plan.py 输出 `92 REF 46/EQ 38/KEEP 8, pins 44, renames 15, plates 18, new_eq 13, labels 1`，断言全部通过，重写出的 plan.json 与原文件逐字节相同）、`carve.py`（SHA256 `8c531c811eae3d8ba7aa2c9fb5da594e6b31741aa6c9d9172dea5090cecbf670`）、`F23-common/ApplyPlan.py`、`F23-common/EXECUTOR_BRIEF.md`。提案非空，不含 `[降级]/[跳过]/[待补全]`，提案与 plan.py 零容忍词 grep 为 0，P0 通过。

核对依据：`roms/2343.gba`、`native-before.json`、`all-equates.json`、`check.log`（`[PASS] check slots=92 labels=1 renames=15 plates=18 Program_writes=0`，pending 18 处）、`asm/23_sound_cardlist_libc.s` L1..1968 全段通读（18 个函数入口、全部池与 4 张跳表）、F22 调用者 `render_card_list_frame_tail`（`asm/22_cardlist_scene.s:2440`，重点 080ff13a..080ff214）、`render_cursor_card_stats_panel`/`render_card_stats_panel_with_icon`（L3716..3772）、`update_card_list_cursor_idle_counters`（L3821 plate）、`render_card_list_scrollbar_oam`（L8652 plate）、`compare_deck_slot_entries_for_sort`（L12862 plate）、`read_card_list_field_by_index`（L11412）、`append_8bpp_obj`/`append_8bpp_alpha_obj`/`write_obj_attr_packed`（`asm/21_font_title_scene.s:4392/4730/4886`）、`copy_card_icon_tiles_to_vram`（`asm/23_sound_cardlist_libc.s:6499`）、`data/main-menu.s:138/187`。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`23_sound_cardlist_libc.md` §五 第 25 行 F23-Seg-1 = `0x081078d4..0x08108788`，18 函数 / 128 word / 92 自动名 / 3 块 24 B；起点为 F22 模块末（F22-Seg-10 终点），终点 `08108788` 为 `tick_card_list_scene_mode2_init` 入口（L1969 `push {r4,r5,r6,r7,lr}`）。|
|C2 原始块归属|✅|段内（L1..1968）grep：`ROM_INCBIN`/`.incbin` 0 个，`.byte` 3 行（L430 8 B、L755 4 B、L1200 12 B），其余为 21 个 `.zero 0x2` 对齐填充。3 块全进 §5.1，无静默保留；段内无 disasm 需求。|
|C3 全 ROM 引用|✅|自跑 `ref_scan.py scan --block 0x08107bd4:8 / 0x08107e58:4 / 0x081081b0:12 --expect-zero`：均 `ZERO ... blocks=1 REFERENCED=0 NEEDS_REVIEW=0 ZERO=1`，退出码 0（另拆 `0x08107bd4:4`、`0x08107bd8:4` 亦 ZERO）。独立路径：全 ROM 每个 2 字节对齐偏移读 u32，与三块内每个半字地址的 raw 及 \|1 比较，0 命中；0x08000000..0x084c8000 每个半字解码 Thumb BL 对，目标落入三块 0 处；三块无标签，源码无文本引用。`0x081081b0` 块内 BL（`f002 fb97`）目标复算 = 0x0810a8e4（copy_card_icon_tiles_to_vram），与提案一致。|
|C4 字值|✅|解析段内 128 个 `.word`（`@ 地址`）：92 个 = plan 槽集合，其余 36 个 = 4 张跳表 × 9 项；92 个槽值逐个 = ROM 小端字（独立读 ROM）。38 个 EQ 槽名值与槽值一致（13 新 + 11 复用）。|
|C5 常量复用|✅|独立扫描 constants/include 全部 `.equ` 同值项：0x10f 仅 `CHALLENGE_TEXT_ATTR_PAIR_01_0F`/`DRAW_DECIMAL_WIN_LABEL_ARG`（他域）；0xffff0000 仅校验/哨兵/掩码类；0x06011000 为卡片信息图标与对手卡标签（他域）；0x97c8/0x6002/0xffff8400/0x97c7/0x97c6/0x9b94/0x9b96/0x9b98/0x4ee4/0x6c30 无同值项 → 新建成立。11 个复用名在 inc 中值一致；`CARD_LIST_*` 四个为 F22 同域；`NAME_INPUT_PAGE_STATE_CLEAR`/`GPRNG_STEP_CTR_MASK`/`GPRNG_PACK_PAGE_HIGH_U*_OFFSET` 为 gPrng+0x204 步骤字段通用掩码/偏移，与 F22-Seg-1 用法一致。|
|C6 命名|✅|92 个槽标签全部 `^lit_[a-z0-9_]+_[0-9a-f]{4}$`、无重复；15 个新函数名与 `forb_ltd_lists_page_step_fns` 在 `asm/ data/ constants/ include/ doc/dev/naming-proposals.csv` 整词 0 出现（独立 grep）。|
|C7 引用接通|✅|15 个 `existing` 均为 USER 标签（plan 断言 native-before targets）；REF 槽 outgoing 全指向槽值。`forb_ltd_lists_page_step_fns` 由 ApplyPlan 建 USER 标签、carve.py 在 rom.s 定义，与 F22-Seg-10 `card_list_message_frames_ja` 同法；`081085b0` REF 接通。|
|C8 现名随动|✅|18 份 plate、92 条 EOL 不含 `FUN_/DAT_/PTR_/DWORD_/UNK_` 与 15 个旧名（独立检查）。plate 中出现的蛇形名全部是 asm 现有函数标签、新名或 rom.s/data 数据标签。comment_tokens 演练：F22 plate 080fefaa（短语对先替换）、080ff918、080ff94c、08100cc4、08101574、081016a4、08106eb8、08106ebc、08107198 及 EOL 08101194 替换后句意成立；F23 后续段 plate 名称随动，由各段重写。|
|C9 ASCII|✅|plan.json 解码后 18 份 plate、92 条 EOL、comment_tokens 新文本全 ASCII；carve.py 中文仅写入 rom.s 注释（非 Ghidra）。|
|C10 表与指针|✅|36 个跳表项 pin 到 `switchD_<addr>__caseD_n`：评审方逐项在 asm 源码找到同名标签（各唯一），标签下第一条指令地址 = ROM 表项值（4 张表 cases 与提案完全一致：`2,3,4,4,6,4,8,8,a` / `2,3,4,5,6,7,8,8,a` / `2,2,4,4,6,4,6,6,6` / `2,2,4,4,6,4,8,8,6`）；4 个 `switchdataD` 基址 pin 同样核对；`gCardListView+0x5a`=0x0202f41a ×2、`gCardListState+0x26`=0x0202a4f6、`BG_SCREENBLOCK_29_BASE`=0x0600e800（gba_mem.inc:92）复算一致。步骤表 0x09e60a64 读 ROM：9 个奇数指针，减 1 后分别为 `init_card_list_scene_state`、`tick_card_list_scene_mode2_init`、`init_puzzle_card_list_scene`、`init_card_list_bg_scroll`、`tick_card_list_scene_mode0_exit`、`return_one_puzzle_card_list_stub__0810893c`、`clear_card_display_work_buf`、`transition_banlist_pass_to_card_list`、`return_one_puzzle_deck_init_stub__081089d4` 的入口；第 10 项 0，第 11 项起 0x08108b39 属第二组表（留给 Seg-2）。|
|C11 函数语义|❌|15 个段内改名与代码一致（见下文逐函数）。**Rule 1：F22 的 `render_card_stats_panel_with_icon`（080ff94c）名称经本段确认错误**，只登记待办不符合“F22 不再回访”，须在本段改名，见修改项 3。`08107e5c` plate/EOL 把清零的 +0x62 写成 +0x60，见修改项 1。|
|C12 证据|❌|关键结构节给出地址区间与置信度，排序键、浮窗、消息框、步骤表证据独立核对成立。EOL `08107fb0`/`08108040` 的 “0xffff gives value 0” 描述的是被后续有符号判断覆盖的效果，见修改项 2。|
|C13 残留|✅|段内自动名定义 92 个（`DAT_`/`PTR_`），每个紧跟 `.word`，与 92 槽一一对应；native-before 中段内数据单元无 equate；无遗漏。|

## 排序键浮窗解释的交叉验证（high）

- `read_card_list_field_by_index(gCardListState+4)` 读 `gCardListState+0x29c + 区段*2`（`asm/22_cardlist_scene.s:11412`），即 `set_sort_keys_from_section_field` 使用的区段排序字段 v；`compare_deck_slot_entries_for_sort` plate（L12862）给出 v 与排序位的对应：2/3 ATK/DEF、4 属性、5 种族、6 等级、7 魔陷细分、10 库存字节 0 位 7:4。本段 `set_card_list_sort_key_popup_card` 跳表（08107f48）对 v=2/3 取字段 3/4、v=4/5/7 取字段 7/6/9 对应图标、v=6 字段 5、v=10 `player_card_inventory_base` 字节 0 >> 4，完全对上。
- F22 调用者 `render_card_list_frame_tail`：080ff13a 起 `gCardListView+0x10 > 0` 时，行数 `+0x7a > 4` 调 `set_card_stats_display_position(0xf0, +0x1c - 7)`，否则 `(0xf0, 0x19)`（080ff142..080ff160）；+0x1c 由 `render_card_list_scrollbar_oam` 写滑块中心 Y（L8652 plate）。080ff1b8 起模式 0：+0x10 == 3 → `render_card_stats_panel_with_icon`；≤ 2 → `clear_card_display_flag_bits`；> 3 → 每帧 `render_card_attribute_badge_oam(光标卡或 0)`（080ff1d8..080ff1f4）；080ff206 起 +0x1f bit 3 → `tick_card_stats_render_panel`。+0x10 在光标变动时递增（L3821 plate）。故“光标连续移动 3 帧后在滚动条滑块旁弹出、显示当前排序键值”的解释成立；v 为 0/1/8/9 时显示卡名首字符（`render_card_name_glyph_to_vram` 仅对 v ∉ 2..7、10 渲染），与按名称/分类排序的定位用途一致。

## 逐函数核对（18 个入口通读）

- `081078d4` → close_card_list_message_frame：`hide_card_list_cursor_sprite(1)`、`(2)`，+0x1e `&= 0x7f`；调用者 080fe64a（tick_card_list_input_and_render）、08104c1c（dispatch_card_list_scene_state），与 native-before incoming 一致。
- `081078f8` → draw_card_list_message_text_shadowed：ctx+8 置 bit 1；`text_render_wrapper(x+1, y+1, 0x104, r3)`，再 `(x, y, 0x10f 或 0x108, r3)`（0810790c..08107926）；6 处调用均在 draw_card_list_message_frame 内。
- `0810793c` → load_card_list_count_glyph_obj_tiles_and_pal：`tile_2d_row_copy(0x06017800, card_list_count_glyph_tiles, 9, 1)`、0x20 B card_mini_frame_pal_144 → 0x05000320。
- `0810796c` → draw_card_list_message_setting_marks：bit 7 清返回 0；种类 2/3/4 → 行数 1/3/1、dX -19/-19/-10；`calc(frame, 1, +0x3a+i*2, i)`，`dispatch_oam_write_by_mode((x+dX) | (y-4)<<16, 0, 0x97c8, 0)`。
- `08107a48` → calc_card_list_message_option_xy：三种 X 公式、Y = R+8 + R+0xc - (n-row-1)*16 - 8、r1 != 0 加 +0x34/+0x36、输出至栈参 5/6 均与 08107ab2..08107b3c 一致；调用者 r1 实参：08106ebc 内为 1，draw_card_list_message_frame 三处为 0。
- `08107b4c` dispatch_oam_write_by_mode（保留名）/ `08107b90` → dispatch_8bpp_oam_write_by_mode：u16 +0x1e & 0x6002 == 0x6000 且 r3 == 0 → `write_obj_attr_packed` / `append_8bpp_alpha_obj`，否则 `write_oam_entry_from_packed_args` / `append_8bpp_obj`；与优先级无关，改名成立。
- `08107bdc` → draw_card_list_sort_key_popup：+0x1f bit 3 门控；+0x1e bit 6 → BG1 映射并 `&= ~0x41`；+0x1f bit 4 → 首字符渲染并 `&= ~0x11`；框绘制条件、X/Y 负值 +512/+256、跳表各 case 的 tile（0x3a0+g / 0x380+g / 0x3c7 + 0x360+L / 0x3c6 + 0x360+n / 8bpp 0x440 于 (X-2, Y-1)）全部复核。`append_8bpp_obj` 将 tile 号加倍（L4730 plate），0x40 → OBJ tile 0x80 = 0x06011000，与 set_card 写入图标的位置一致。
- `08107e5c` → open_card_list_sort_key_popup：`copy_card_icon_tiles_to_vram`（写 0x06017280 = OBJ tile 0x394，源 0x09e25554 = card_list_window_frame_tiles，rom.s:1260）；+0x5a..+0x5d `|= 0xff`；`strh 0` 依次写 +0x50、+0x56、+0x58、**+0x62**（08107e7c `+0x50`，08107e82 `+6`，08107e86 `+2`，08107e8a `+0xa`）；+0x1f `|8 & ~0x11`，+0x1e `|0x40`。
- `08107eb0` → hide_card_list_sort_key_popup：+0x1f `&= ~9`。
- `08107ec4` → set_card_list_sort_key_popup_card：各 case 已在上节核对；c ≤ 0 直接到 caseD_8 仍写 +0x50 = c 并置 +0x1f bit 4。
- `081081a0` → set_card_list_panel_position：`strh r0,[+0x34]; strh r1,[+0x36]`。
- `081081bc` → map_card_list_sort_key_popup_bg1：bit 3 门控；清 0x0600e800 0x800 B；2×2 项 `0xc0 + row*2 + col | 0x9000`；清 0x06009800 0x800 B。
- `0810823c` → render_card_list_sort_key_popup_initial：首字符取法、宽度表、+0x4a 夹取、v 条件与 +0x62 缓存比较、`setup_line_buf_pos_and_font(2,2)`、ctx+8 清 bit 0/1、`text_render_wrapper(0,2,7,sp)`、`commit_font_tiles_to_vram(0x06009800, 0)` 全部复核。
- `081083b0` → draw_card_list_sort_key_popup_frame：宽度 11/6/5，(w+7)/8 列分段（剩余 > 4 取 4，> 2 取 2，否则 1，至多 16 段），端帽 0x9b94/0x9b96 于 X0 / X0+w+8，填充 0x9b98，尺寸标志 0x80/0x8080/0x8040。
- `08108558` enter_forb_ltd_lists_page（保留名）：步骤 = 半字 +0x204 位 13:6；空项返回 1；非零结果清 word +0x204 位 21:14、半字 +0x206 位 13:6、字节 +0x207 位 7:6、字节 +0x208 位 5:0，返回 0。主菜单 entry[4]/[10] `init_fn`（data/main-menu.s:138/187）。
- `081085d0` init_card_list_scene_state（保留名）：plate 所述清零、+0x244 bit 0 分支、选项位 0..4 回读、0..9 内置禁卡表筛选、各初始化调用、置步骤 1 全部复核。
- `081086f8` → finish_card_list_page_and_save_options：5 个调用后把 +0x16 位 0..4 写回 EWRAM_BASE+0x6c30（位 7:5 保留），`write_save_image_to_sram`，`(old & 0xc03f) | (0x204+0x3c=0x240)` 置步骤 9，表项 9 为 0 → 页面结束。改名成立。

## carve 独立复测

评审方复制 `asm/rom.s` 到 `output/tmp-review/rom.s`，连续两次运行 carve.py：第一次 `carved: step table`，第二次 `already carved`（幂等）。carve.py 经 `RENAMED` 映射，在 project 前后运行都输出新名。把 `finish_card_list_page_and_save_options+1` 换回 `init_puzzle_card_list_scene+1` 后以 devkitARM `as -mcpu=arm7tdmi → ld -T ld_script.txt → objcopy`（`/d/devkitPro/devkitARM/bin`）构建，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致；diff 与 `carve-test.diff` 相同（10 个 `.word` + `.incbin 0x1E60A8C, 0x700`，0x28 + 0x700 = 0x728）。`asm/` 未改动，临时目录已删除。

## 备注（非阻塞）

- `gPuzzleCursorState`（`constants/ewram.inc:782`，0x02006c30）：F21 `asm/21_font_title_scene.s:728` plate 把它当 8 字节光标状态，本段把字节 0 位 0..4 当卡表选项存档；两处语义需联合分析后再改 RAM 名，按提案登记 backlog 可接受。
- `081083b0` plate “split into runs of 4, 2 and 1” 未写明分段规则（剩余 > 4 才取 4），可选补充；`08107bdc` plate “v 10 ... likewise” 实际不做 0xf 判断，可选补充。
- carve 让 rom.s 按名引用 9 个步骤函数（含 `__0810893c`/`__081089d4` GAS 后缀名），Seg-2 改名时须同步 rom.s，提案已写明。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C11 — `08107e5c` 清零的是 +0x62（首字符缓存），不是 +0x60

- plan.py plate `0x08107e5c`：`clear +0x50, +0x56, +0x58 and +0x60` 改为 `clear +0x50, +0x56, +0x58 and +0x62 (cached initial glyph)`。
- plan.py 槽 `0x08107eac` EOL：`clear +0x50/+0x56/+0x58/+0x60` 改为 `clear +0x50/+0x56/+0x58/+0x62`。
- 提案 §PLATE `08107e5c` 与槽表 `08107eac` 行同步。证据：08107e7c..08107e8c（`adds r0,#0x50` → `#0x6` → `#0x2` → `#0xa`）。

### #2 — C12 — EOL `08107fb0` / `08108040` 订正 0xffff 的实际效果

0xffff 比较只决定 r9 是否保持 0，紧接着的 `ldrsh` 有符号判断把 0xffff 与其他负值一并送到 glyph 0xd（08107f9c..08107faa、0810802c..0810803a），“0xffff gives value 0”不会显现。

- `0x08107fb0` EOL 改为：`ATK 0xffff keeps value 0, but the signed test that follows sends 0xffff and any negative field to glyph 0xd at +0x5d.`
- `0x08108040` EOL 改为：`DEF 0xffff keeps value 0, but the signed test that follows sends 0xffff and any negative field to glyph 0xd at +0x5d.`
- 提案槽表同步。

### #3 — C11 / Rule 1 — 在本段改名 F22 `render_card_stats_panel_with_icon`（080ff94c）

函数体（`asm/22_cardlist_scene.s:3744..3772`）：`clear_card_display_flag_bits`（本段改为 hide_card_list_sort_key_popup）、`clear_card_stats_render_flags`、`init_card_icon_tile_slots`（→ open_card_list_sort_key_popup），再对光标条目卡号调 `render_card_attribute_badge_oam`（→ set_card_list_sort_key_popup_card），返回 1；唯一调用点 080ff1c8（render_card_list_frame_tail 模式 0、+0x10 == 3）。它不渲染统计面板，作用是为光标卡打开排序键浮窗。F22 已完结、不再回访，名称错误只能在本段修正。

- plan.py `RENAMES` 追加 `(0x080ff94c, "render_card_stats_panel_with_icon", "open_card_list_sort_key_popup_for_cursor")`，注释 `# Rule 1: F22 caller whose name contradicts the renamed popup callees`。
- 仿 `F22-Seg-7/plan.py` 的 `OUTSIDE` 写法：`OUTSIDE = {0x080ff94c}`；对 OUTSIDE 项断言 `re.search(r"^render_card_stats_panel_with_icon:\r?\n\s+push \{r4,lr\}\s+@ 080ff94c ", src, re.M)`，其余仍断言 `names_now`。新名唯一性断言照旧（评审方已 grep：0 出现）。
- plan.py plate `0x08107e5c` 中 `Called by render_card_stats_panel_with_icon` 改为 `Called by open_card_list_sort_key_popup_for_cursor`（plate 名称断言靠 `newn` 通过）。
- 080ff94c 的 plate 不必另设：comment_tokens 自动带上这对名称，check.log 已列 080ff94c pending，替换后为 `Call hide_card_list_sort_key_popup, clear_card_stats_render_flags and open_card_list_sort_key_popup. If get_card_list_cursor_entry_index finds an entry, call set_card_list_sort_key_popup_card with its card ID. Return 1.`，句意与代码一致。
- 提案：改名表增为 16 行（加本项与理由）；§待办删去 `render_card_stats_panel_with_icon` 一句（`copy_card_icon_tiles_to_vram`、`set_card_stats_sprite_position` 属 F23-Seg-4，保留）；§注释同步说明 080ff94c 随新增名称对一并替换。
- 重跑 `python output/ghidra-runs/F23-Seg-1/plan.py`（应输出 `renames 16`）与只读 check（应 `[PASS] check ... renames=16`，pending 仍含 080ff94c）。落地后 `doc/dev/naming-proposals.csv:4659` 由 sync_docs 同步。

## Reviewer Verdict: F23-Seg-1 = NEEDS_FIX(3 items)

## Mode A 复审

评审方重跑 `plan.py`：输出 `92 REF 46/EQ 38/KEEP 8, pins 44, renames 16, plates 18, new_eq 13, labels 1`，断言全部通过，重写出的 plan.json 与 fixer 留下的文件逐字节相同；`check.log` 为 `[PASS] check slots=92 labels=1 renames=16 plates=18 Program_writes=0`，pending 18 处（含 080ff94c）。carve.py 未改（SHA256 `8c531c81…f670` 与首审相同），首审 carve 复测结论继续有效。

|项|结果|核验|
|---|---|---|
|#1 +0x62|✅|plate `08107e5c` 为 `clear +0x50, +0x56, +0x58 and +0x62 (cached initial glyph)`，EOL `08107eac` 为 `clear +0x50/+0x56/+0x58/+0x62`，与 08107e7c..08107e8c 一致；提案同步。|
|#2 0xffff EOL|✅|`08107fb0`/`08108040` 与修改项给定文本逐字相同，符合 08107f9c..08107faa / 0810802c..0810803a。|
|#3 Rule 1 改名|✅|`RENAMES` 含 `(0x080ff94c, render_card_stats_panel_with_icon, open_card_list_sort_key_popup_for_cursor)`，`OUTSIDE` 源码断言已加；新名在 asm/data/constants/include 0 出现；plate `08107e5c` 改用新名；comment_tokens 自动带上该对，080ff94c plate 替换后句意成立；提案改名表 16 行，待办已删该句。|
|可选 `081083b0`|✅|`remaining > 4 takes 4, > 2 takes 2, else 1; 32x32, 16x32, 8x32; at most 16 runs` 与 0810845a..08108480（`cmp r4,#4; ble` / `cmp r4,#2; ble`，r9 ≤ 0xf）及尺寸标志 0x80/0x8080/0x8040 一致。|
|可选 `08107bdc`|✅|`v 10 (+0x5d = n not negative, no 0xf test): ... at (X + 1, Y + 4) and tile 0x360 + n at (X + 6, Y + 3)` 与 caseD_a 08107dd0..08107e16 一致（仅 `blt`，无 0xf 比较；前置精灵 Y + 0x40000，数值精灵 X + 6、Y + 3）。|
|回归|✅|18 份 plate、92 条 EOL 全 ASCII，无 `FUN_/DAT_/PTR_` 与 16 个旧名；提案 §PLATE 与槽表的标签/EOL 与 plan.json 逐字相同；槽数、pin 数、equate 数不变；提案零容忍词 0。|

## 复审状态: PASS

## Reviewer Verdict: F23-Seg-1 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f23-seg1-db15`、`.gpr.bak-20261212-f23-seg1`），段内 0 个 `ROM_INCBIN`。只读检查通过后 `apply`：92 个池槽、38 个 equate 绑定、46 条 USER DATA 引用、1 个新标签、16 个函数改名、18 份 plate、18 处注释同步。
- 重导出后模块 22、23 变化，投影冲突为零，44 项钉住。`carve.py` 在投影之后结构化步骤表；`constants/card_list.inc` 新增 13 个常量。
- ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块；三处 `.byte` 经 `--expect-zero` 与独立扫描确认零引用。
- CSV 同步 16 行，`doc/dev/eval/` 写入 18 份段内 plate，段外 11 份记号同步。

本地验收记录位于 `output/ghidra-runs/F23-Seg-1/`。
