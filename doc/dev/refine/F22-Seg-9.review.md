# F22-Seg-9 独立评审

基线 `a7106b7a`。评审对象：[提案](F22-Seg-9.proposal.md)（SHA256 `310b454e79ae47af03859427a3a62815f3bba8d1f0d67d385273d238e0afdd49`）、`output/ghidra-runs/F22-Seg-9/plan.py`（SHA256 `0698e672acdcac199765201f863f48f47bd1e9ecab3ef87b7bd604c3b6d0fba2`）及其输出 `plan.json`（SHA256 `7267b7e06986a87f5bc400bc4cd86f9d467d0cfda8706ccb0c533c6b9e801b47`；重跑 plan.py 输出 `128 REF 68/EQ 55/KEEP 5, pins 5, renames 14, plates 16, new_eq 23, labels 14`，断言全部通过）、`carve.py`（SHA256 `aa38b2ffa5cd16461c433067f684827466f9c22d04824ab11641d8651c024162`）。提案非空，不含 `[降级]/[跳过]/[待补全]`，零容忍词 grep 为 0，文件为 UTF-8、LF，P0 通过。

核对依据：`roms/2343.gba`、`native-before.json`、`all-equates.json`、`check.log`（`[PASS] check slots=128 labels=14 renames=14 plates=16 Program_writes=0`，注释替换 pending 11 处）、`asm/22_cardlist_scene.s` L16473..18658 全段通读（16 个函数入口、3 张跳表、全部池）、F23 调用点 `asm/23_sound_cardlist_libc.s` L1820/2352/2858/2867、`F22-common/ApplyPlan.py`、`F22-common/project.py`（pin 投影）与 `tools/asm-regen/ghidra/ExportRangeToGas.py` `resolve_word_symbol`（L506..583）。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md` §五 第 97 行 Seg-9 = `0x08105784..0x081067e0`，16 函数 / 150 word / 128 自动名 / 1 块 8 B；起点为 Seg-8 终点，终点为 `update_card_info_name_display`（L18658）。|
|C2 原始块归属|✅|段内 grep：`ROM_INCBIN` 0 个，`.byte` 1 行（L18655，0x081067d8..0x081067e0），另 25 个 `.zero 0x2` 对齐填充（50 B；`native-before` undefined_count 58 = 50 + 8）。唯一原始块进 §5.1，无静默保留。|
|C3 全 ROM 引用|✅|自跑 `ref_scan.py scan --block 0x081067d8:8 --expect-zero`：`ZERO ... blocks=1 REFERENCED=0 NEEDS_REVIEW=0 ZERO=1`，退出码 0；`--module --range 0x08105784 0x081067e0`：`blocks=0`。独立脚本：块内 4 个半字对齐地址的 raw 与 \|1 共 8 个值在全 ROM 4 字节对齐 word 中 0 命中；0x08000000..0x08400000 全部 Thumb BL 对的目标落入本块 0 处；`asm/ constants/` 中无 081067d8/081067dc 文本引用。字节为两组 `movs r0,#1; bx lr`。|
|C4 字值|✅|按源码 `@ 地址 原字节` 解析段内 `.word` 共 150 个：128 个 = plan 普通槽，22 个 = 3 张跳表（10+6+6）。128 个槽值逐个 = ROM 小端字；28 个 EQ 名（23 新 + 13 复用中实际用到的）值与槽值一致（plan 断言 + 独立读 ROM）。|
|C5 常量复用|✅|13 个复用名在 Ghidra 与 `constants/*.inc` 同名同值。新名同值现有项：0x06000040 `BG_SCREEN_ROW1_OFF`/`CARD_LIST_THUMBNAIL_BG_TILES_VRAM`、0x06000800 `BG_SCREENBLOCK_1_BASE`/`CARD_DESC_BG_VRAM_A`、0x00010002 `FIELD_COPY_COUNT_FLAG`，语义均不符本场景 BG0 tile 区与打包文字色，新建成立；其余 18 个新值在 Ghidra 与 inc 中无同值项。0x53f8 对应 `gRamBanlistTable`（ewram.inc:779，地址 0x020053f8），槽内是相对 EWRAM_BASE 的偏移，新建 `CUSTOM_BANLIST_TABLE_OFFSET` 成立。`DECK_RULE_KEY_20038/20040/20041` 与已有 `DECK_RULE_KEY_20039`（card_info.inc:2636）同属 check_standard_challenge_unlock_condition 的 20000 起编码（`asm/19_pack_eligibility_anim.s:3757` plate），命名一致；新三项写入 card_list.inc 而 20039 位于 card_info.inc，跨文件但不冲突（备注，不计 ❌）。0x69c 两个新名（`CARD_LIST_MENU_ITEM_STR_BASE` 基址用法、`CARD_LIST_STR_SAVE_RECIPE` 标题用法）分别挂在不同槽，用途不同，成立。|
|C6 命名|✅|128 个槽标签 `^lit_[a-z0-9_]+_<低 4 位>$` 无重复且源码中未定义；14 个 target_labels 与 14 个新函数名在 `asm/ constants/ include/` 整词为 0（plan 断言 + 独立 grep）。|
|C7 引用接通|✅|10 个 `existing` 在 `native-before` targets 中均为 USER；REF 槽 outgoing 引用全部指向槽值（plan 断言）。14 个新 ROM 标签由 carve.py 在 rom.s 定义、Ghidra 同址建 USER LABEL，`resolve_word_symbol` 对 ROM LABEL 放行。|
|C8 现名随动|✅|16 份 plate、128 条 EOL 不含 `FUN_/DAT_` 与 14 个旧名（plan 断言）。评审方用 comment_tokens 对 asm 源码全部 `@` 注释行做替换演练：08105520（两句短语对后语义为“行光标 / 滚动箭头”）、081045c4、081047e8、081085d0（短语对）、081089d8、08108da4 替换后句意成立；段内 5 处旧 plate 被新 plate 覆盖。|
|C9 ASCII|✅|16 份 plate、128 条 EOL、comment_tokens 新文本全 ASCII（逐字符检查）；提案 plate 段与槽表中的标签/EOL 与 plan.json 逐字相同。|
|C10 表与指针|❌|段内无 Thumb 函数指针槽；3 个跳表基址槽已 pin 为 `switchD_..__switchdataD_..`。**22 个跳表项未 pin**：源码 L16616..16625、L16775..16780、L17582..17587 均为裸 `.word 0x081058c0` 等，目标是 ANALYSIS 标签 `switchD_0810585e__caseD_n` / `switchD_08105982__caseD_n` / `switchD_08105f8c__caseD_n`；`resolve_word_symbol` 对非 USER 符号返回 None（L572），`project.py` 只对 `plan["pins"]` 内地址改写操作数，故不加 pin 时这 22 项在细化后仍是裸十六进制代码地址。Seg-2/6/8 均把指向 ANALYSIS switch 标签的表项逐项 pin（Seg-8 pin 21 项含 caseD 6 项），本段漏项，见修改项 1。|
|C11 函数语义|❌|14 个改名与代码一致（见下文逐函数核对）。`check_card_list_entry_valid` plate 的返回值与调用者描述与代码不符，`check_builtin_banlist_unlocked` plate 的参数列举写法易误读为 4 参数调用，见修改项 2、3。|
|C12 证据|❌|关键结构节给出地址区间与置信度，game string 映射独立核对一致。提案有两处计数错误，并需随修改项 1 更新跳表说明，见修改项 4。|
|C13 残留|✅|段内自动名定义 128 个（`DAT_`/`PTR_`），与 128 个槽一一对应，无遗漏；3 个跳表数据标签为 ANALYSIS `switchD_..__switchdataD_..`，不属自动名残留。|

## 逐函数核对（全部 16 个入口通读）

- `08105784` check_card_list_entry_valid：范围检查 kind 4 `i < get_card_data_format_id()`、kind 5/6 `i < +0x24 + 12`、其它 `i <= 0x3b`（081057a0..081057b8）与 plate 一致。返回值：kind 4 与 kind 5/6 的有效分支返回 `r5 = 1`（081057d2），配方种类分支返回 `word & (1 << bit)`（0810583c..0810583e），非 1 的非零值；plate “Return 1 when ... valid” 不准确。调用者：transition_banlist_pass_to_card_list 08108a40 从 `+0x24` 起扫描，遇到返回 0 停止（找第一个空闲自定义槽）；tick_deck_edit_card_list_frame 08108e20（kind 1）遇返回 0 停止、08108e32（其它 kind）遇非 0 停止。plate “to pick the first valid entry” 只覆盖后者。见修改项 2。改名成立（条目可为配方/禁卡表/牌组文件，非卡号）。
- `08105850` check_builtin_banlist_unlocked：`cmp r0,#9; bhi → 0`；表项 0..4 → `movs r0,#0`（081058c0），5..8 依次 `ldr r0,=0x4e49/48/47/46; bl check_standard_challenge_unlock_condition`，9 → 1。唯一调用者 F23 0810865c。game string 0x1069..0x1072 = “List - August, 1999” .. “List - September, 2005”（en.txt 行号 974..983，与 0x699→752 同一偏移规律），“内建禁卡表”成立。
- `081058c8` cycle_card_list_row_cursor_palette：c ∈ 11..14 时取 `11 + (c - 7 - p) mod 4`，`p = +0x28 / 8`（081058d6..081058fe）；`copy_bytes_by_halfword(0x05000360, sp, 0x20)`（r0 目标、r1 源，对照 `asm/21_font_title_scene.s:1755` plate 与函数体 `strh r0,[r2]` / `ldrh r0,[r1]`）；+0x28 > 31 归 0。调用者 0810557c 无条件，“every frame” 成立。
- `08105948` tick_card_list_scroll_arrow_phase：+0x2a 自增，`cmp #0x1d; ble`，>29 归 0，周期 30；调用者 0810558a 在 kind != 0 时调用。
- `08105964` get_card_list_entry_row_status：switch(kind-1) 6 项逐条走读：kind 1 有效 → `find_deck_record_card_over_limit(0,i) != 0`、无效 → 0；kind 2/3 有效同上、无效 → 2（08105b72）；kind 4 有效 → `find(1,i) != 0`、无效 → 2；kind 5 `0 <= i < +0x24` → 2、其余 0；kind 6 有效 → 0、无效 → 2；default 0。与 plate 一致。
- `08105bfc` init_card_list_picker_bg_and_text：4bpp/8bpp 资源包参数（r2 = R+0x18/+0x1a 半字，r3 = R+0x10/+0x14 指针，第 5 参数 0x1f03/0x1e03）、清 0x0600f000、BG2HOFS/VOFS 取负、BG0 tilemap 标题 2 行 30 列、kind 0 菜单行 / 其它 kind 提示行 18..19 + write_vram_bg_tilemap_card_list + render_card_list_title_and_rows、R+4 → 0x05000140，均与代码一致；不涉及 OAM，改名成立。
- `08105d94` render_card_list_menu_text：标题 0x699 于 (6,2) 色 0x30001；牌组名 +0x6c 于 (0x66,2)，字体 `font_jp_base_table[bit1 + 2*bit0]`；菜单项循环 `copy_bytes_by_halfword(0x06000800 + n*0x600, record+0, 0x600)`，项 ID = `ldrsh (record+4)[n]` + 0x69c（08105e8a..08105e94）。en.txt 752..763 依次为 Deck Menu、(not used)、START: View contents、Save Recipe .. Card desc. display settings，0x69c + n 菜单语义成立。
- `08105f34` render_card_list_title_and_rows：switch(kind-1) 6 项对应 0x69c/4、0x69d/5、0x69e/6、0x69d/5、0x6cd/4、0x6cc/5（表项 3 复用 caseD_1）；X = 120 - 3*strlen，色 r6 | 0x10000；提示 0x69b 于 (6,3)；`render_card_list_entry_row((top+i)%8, top+i)` i = 0..7。调用者 081049fe、08105d68。
- `081060e4` render_text_dual_pass_with_shadow：第一遍 `(r2>>16 & 0xff) | 0x8100`，第二遍 `(r2 & 0xff) | 0x100`，字符串经 r8 传入第 4 参数。名称保留成立。
- `08106130` write_vram_bg_tilemap_card_list：s = (top%8 + r)%8（top >= 0 时等于 (top + r)%8），行 2+2r+half，列 3，24 项 tile `0x40 + s*48 + half*24 + k`。
- `081061d0` render_card_list_entry_row：0x600 行底复制、状态 1/2/其它 → 色 8/7/2、两位数字加冒号于 (6,3)；kind 4 取路径 `+5` 长 `strlen-9`、X = min(96 - 3*strlen, 30)；kind 5/6 内建 `0x1069 + (s8)+0x26[i]` 或 `resolve_prhlist_entry_name_ptr(EWRAM_BASE+0x53f8 + j*0x204)`（`j*129*4`）；配方名 `EWRAM_BASE+0x1250 + i*0x118` 截 22 字、X 30；无效条目 0x69a。与 plate 一致；调用者 5 处，改名成立。
- `08106588` copy_card_list_row_bg_tiles、`081065c0` load_card_list_row_cursor_gfx（`tile_2d_row_copy(0x06016a80, record+8, 12, 2)` + 调色板 record+0xc → 0x05000360）、`081066fc` load_card_list_scroll_arrow_gfx（`tile_2d_row_copy(0x06016300, 0x09e310b4, 8, 2)` + 0x09e31794 → 0x05000300）：参数顺序 r0 目标、r1 源，plate 正确，旧 CJK plate 源/目标写反属实。
- `081065fc` draw_card_list_row_cursor_sprites：组 g 记录 `0x09e605e8 + 12g`，部件 `[+8] + 8p`；X = 120 + 组 dX + 部件 dX，Y = 行*16 + 组 dY + 部件 dY + 24/25；负值 +512/+256；tile `0x354 + 部件[1]*32 + 部件[0]`，attr2 0xb800（行 0，优先级 2）/0xbc00（优先级 3），调色板 11。
- `0810672c` draw_card_list_scroll_arrow_sprites：`o = (225 - (phase-15)^2)*4/225`；上箭头 top > 0、Y 16+o、0x8f18（+0x2e 非 0 时 +4）；下箭头阈值 kind 4 `format_id - 8`、kind 5/6 `+0x24 + 4`、其它 `top <= 51`，Y 128-o、0x8f1e（+0x30 为 0 时 -4）；attr1 0x40。0x318*32 + 0x06010000 = 0x06016300，与 load 目标一致。

## carve 独立复测

评审方把 `asm/rom.s` 复制为临时 `asm/rom_rv9.s`，连续两次运行 carve.py：第一次 `carved: row tiles, arrow tiles, palettes, kind gfx sets, hdr x6`，第二次 `already carved`（幂等）。devkitARM `as → ld → objcopy` 产物 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致；临时文件已删除。diff 与提案 §carve 一致：rom.s 4 处结构改动（0x1E2FEB4 拆 4 段、箭头注释行换标签、0x1E31714 拆 2 段 + 3 个调色板标签、0x1E60568 结构化 0x178 B + `.incbin 0x1E606E0, 0xAAC`）+ 6 行段首注释，14 个标签各定义一次。全 ROM word 扫描：0x09e60600 被本段 5 槽引用，0x09e605e8 被 08106668 引用，0x09e60568/0x09e605a8 只被组记录引用，tile/调色板块只被 kind 记录引用，0x09e606e0 由他段 08107758 引用，7 x 32 B 边界成立。kind 记录 +0x10/+0x14 保留原值 `.word 0x09e3…`，与提案备注一致。备注：箭头 tile 注释称第 3、4 个 2x2 块为“高亮”，代码只证明其在计时器 +0x2e 非 0 / +0x30 非 0 时替换显示，可在落地前改为“计时器激活时的替换帧”（非阻塞）。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C10 — 为 22 个跳表项补 pin

在 plan.py `PINS` 中逐项加入（值 = ROM 字，名称为源码中目标地址的现有 ANALYSIS 标签），并加断言：每个名称在 asm 源码中以 `^<name>:` 定义、紧随其后的首条指令行地址 = 表项 ROM 字。重跑 plan.py（应输出 `pins 27`）与只读 check。

|表项|值|pin|
|---|---|---|
|08105864 / 08105868 / 0810586c / 08105870 / 08105874|081058c0|`switchD_0810585e__caseD_0`|
|08105878|0810588c|`switchD_0810585e__caseD_5`|
|0810587c|08105898|`switchD_0810585e__caseD_6`|
|08105880|081058a4|`switchD_0810585e__caseD_7`|
|08105884|081058b0|`switchD_0810585e__caseD_8`|
|08105888|081058bc|`switchD_0810585e__caseD_9`|
|0810598c|081059a4|`switchD_08105982__caseD_0`|
|08105990 / 08105994|08105a38|`switchD_08105982__caseD_1`|
|08105998|08105ac8|`switchD_08105982__caseD_3`|
|0810599c|08105b64|`switchD_08105982__caseD_4`|
|081059a0|08105b76|`switchD_08105982__caseD_5`|
|08105fa8|08105fc0|`switchD_08105f8c__caseD_0`|
|08105fac / 08105fb4|08105fcc|`switchD_08105f8c__caseD_1`|
|08105fb0|08105fd4|`switchD_08105f8c__caseD_2`|
|08105fb8|08105fe0|`switchD_08105f8c__caseD_4`|
|08105fbc|08105fec|`switchD_08105f8c__caseD_5`|

### #2 — C11 — 订正 `08105784` check_card_list_entry_valid plate

- 首句 `Return 1 when entry i (r0) of list kind k = gCardListState+0x18 exists and is valid, else 0.` 改为 `Return nonzero when entry i (r0) of list kind k = gCardListState+0x18 exists and is valid, else 0: 1 for kinds 4, 5 and 6, the masked bitmap bit for the recipe kinds.`
- 末句 `Called by the F23 card list handlers to pick the first valid entry.` 改为 `F23 callers scan entries with it: transition_banlist_pass_to_card_list and tick_deck_edit_card_list_frame (kind 1) stop at the first entry where it returns 0 (first free slot); tick_deck_edit_card_list_frame for kinds 2..4 stops at the first nonzero.`（证据 08108a40..08108a48、08108e1a..08108e3a；两个函数名均为现有 asm 标签。）
- 同步更新提案 §Plates 对应条目。

### #3 — C11 — `08105850` check_builtin_banlist_unlocked plate 参数列举改为逐项对应

`n 5..8 return check_standard_challenge_unlock_condition(DECK_RULE_KEY_20041, DECK_RULE_KEY_20040, DECK_RULE_KEY_20039, DECK_RULE_KEY_20038)` 改为 `n 5, 6, 7 and 8 return check_standard_challenge_unlock_condition of DECK_RULE_KEY_20041, DECK_RULE_KEY_20040, DECK_RULE_KEY_20039 and DECK_RULE_KEY_20038 respectively`，避免读成单次 4 参数调用；同步提案。

### #4 — C12 — 提案文字订正

- §段测绘：“22 个跳表项……表项保持原样”改为“22 个跳表项逐项 pin 为 ANALYSIS caseD 标签”（随 #1），并在 Executor Report / 槽统计中写明 pins 27（3 基址 + 22 表项 + 2 BG0）。
- §段测绘：“其余 58 个未定义字节为池前 2 字节 `.zero` 对齐填充”改为“未定义字节 58 = 25 个 `.zero 0x2` 对齐填充 50 B + 原始块 8 B”。
- §Rule 1：“段内 6 处（08105964、081060e4、081061d0、081065c0、081066fc 原 plate）”改为“段内 5 处”（5 + 段外 6 = check.log 11 处）。

## Reviewer Verdict: F22-Seg-9 = NEEDS_FIX(4 items)

## Mode A 复审

复审对象：提案 SHA256 `760c08402c5eb0368306943ca6e0052b7328b4ade81cc73fe0317b9c893f2fef`、plan.py `31634c5a4a834fe13837cb6b6c0df6cb23a55d163853dbdf39b0557543a15305`、plan.json `dbe51382a201d36d34ef155dee35581ddba009893962fc21316d8a2284479d21`、carve.py `6dc9178f42bdb5b62b107361ad36200b2e374063a9c580f6297dba26bd3d699c`。重跑 plan.py：`128 REF 68/EQ 55/KEEP 5, pins 27, renames 14, plates 16, new_eq 23, labels 14`，断言全部通过。`check.log`（17:04，晚于 plan.py 17:00）为 `[PASS] check slots=128 labels=14 renames=14 plates=16 Program_writes=0`，注释替换 pending 11 处不变。

|项|结果|复核记录|
|---|---|---|
|#1 跳表项 pin|✅|plan.py L200..204 生成 22 个 caseD pin 并断言。评审方用独立脚本逐项核对：每个 pin 名在 `asm/22_cardlist_scene.s` 以 `^<name>:` 定义，其后首条指令地址 = 表项 ROM 字；22 项名称与首轮修改清单表格一一相同。pins 共 27 = 3 基址 + 22 表项 + 2 `BG_SCREENBLOCK_28_BASE`。|
|#2 08105784 plate|✅|首句改为 nonzero（kind 4/5/6 返回 1，配方种类返回掩码位），末句按 08108a40 / 08108e20 / 08108e32 三个调用点描述扫描终止条件，与代码一致；所引 `transition_banlist_pass_to_card_list`、`tick_deck_edit_card_list_frame` 为现有 asm 标签。|
|#3 08105850 plate|✅|改为 `n 5, 6, 7 and 8 return check_standard_challenge_unlock_condition of ... respectively`，与 0810588c..081058b6 逐项对应。|
|#4 提案文字|✅|L8 写明 22 项逐项 pin（并新增 §跳表项 pin 表，27 个 pin 全部出现在提案中）；L9 为“58 = 25 个 `.zero 0x2` 50 B + 原始块 8 B”；L146 为“段内 5 处 … 5 + 段外 6 = 11”；Executor Report 写明 pins 27。|
|可选：箭头注释|✅|carve 注释改为“上箭头、下箭头，以及计时器 +0x2e / +0x30 非 0 时替换显示的上、下箭头帧”，与 0810675a..08106764、081067b4..081067be 一致。|
|回归|✅|16 份 plate 与 128 条 EOL 全 ASCII，且逐字出现在提案中；提案 UTF-8、LF，零容忍词 grep 为 0。carve.py 在临时副本 `asm/rom_rv9.s` 上连续运行两次（`carved: ...` / `already carved`），devkitARM 构建 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；diff 新增 106 行，除注释措辞外与首轮相同。临时文件已删除，`asm/` 无改动。|

## 状态: PASS

## Reviewer Verdict: F22-Seg-9 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg9-db15`、`.gpr.bak-20261212-f22-seg9`），段内 0 个 `ROM_INCBIN`。只读检查通过后 `apply`：128 个池槽、55 个 equate 绑定、68 条 USER DATA 引用、14 个新标签、14 个函数改名、16 份 plate、11 处注释同步。
- 重导出后模块 22、23 变化，投影冲突为零，27 项钉住（3 个跳表基址、22 项表项、2 个 BG0 tilemap）。`carve.py` 对 `asm/rom.s` 做 4 处结构化与 6 行头注释更新；`constants/card_list.inc` 新增 23 个常量。
- ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块。`0x081067d8` 8 B 经 `ref_scan.py scan --block --expect-zero` 与独立扫描确认零引用，登记 §5.1。
- CSV 同步 14 行，`doc/dev/eval/` 写入 16 份段内 plate，段外 5 份记号同步。

本地验收记录位于 `output/ghidra-runs/F22-Seg-9/`。
