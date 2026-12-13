# Refine Review: F23-Seg-3  [0x08109608..0x0810a52c)

评审对象：`doc/dev/refine/F23-Seg-3.proposal.md`、`output/ghidra-runs/F23-Seg-3/plan.py`（plan.json SHA256 `5e5c7249…b235c`）、`carve.py`、`check.log`。评审方重跑 `plan.py`：输出 `94 Counter({'REF': 61, 'EQ': 24, 'KEEP': 9}) pins 44 renames 12 create 1 plates 13 new_eq 6 labels 25`，断言全部通过，重新生成的 plan.json 与原文件逐字节相同。check.log（晚于 plan.py 生成）：`[PASS] check slots=94 labels=25 renames=12 plates=13 Program_writes=0`，待替换注释 20 处。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
|---|---|---|---|
| C1 Rule1 | 段范围 | ✅ | 与 `23_sound_cardlist_libc.md` L43 路线图 `0x08109608..0x0810a52c` 一致，紧接已验收的 Seg-2；asm L3899（08109608 `push`）至 L5984（0810a52c 前）。 |
| C2 Rule2 | 原始块归宿 | ✅ | 段内只有 2 处 `.byte`（L5578 `0x0810a224` 8 B、L5975 `0x0810a526` 6 B），无 `ROM_INCBIN`；两块均进 §5.1。段内 `.hword 0x46xx` 均为 hi-register `mov` 指令的编码，非数据。段外被引用的 ROM 数据（0x09e60fc0..0x09e61168、0x09e56828..0x09e56d0e、9 张图标 sheet）由 carve 结构化；0x09e61168..0x09e6118c 由 Seg-4 与 08015084 读取，本段不读，保留 `.incbin` 合理。 |
| C3 Rule3 | §5.1 零引用 | ✅ | 评审方自跑 `ref_scan.py scan --block 0x0810a224:8 --expect-zero`、`--block 0x0810a526:6 --expect-zero`：均 `ZERO`，退出码 0。独立路径（评审方脚本）：全 ROM 每 2 字节对齐 u32 与两块内各偏移（原值与 \|1）比较 0 命中；0x08000000..0x08400000 Thumb BL 目标 0 命中；0x08109000..0x0810b000 B/Bcond 目标 0 命中；asm/data 按地址 grep 0。字节为 `01 20 70 47`×2 与 `00 00 01 20 70 47`，静态解码与提案一致。 |
| C4 R1 值 | EQ 值 = ROM | ✅ | plan.py 对 94 槽逐一断言 `w(at) == value`，评审方重跑通过；另手核 0x08109a40/48/4c = 0x06017280/0x060172a0/0x06017300（OBJ tile 0x394/0x395/0x398）、0x08109f94 = 0xffe7、0x08109fc4/0x0810a044 = 0xfffc0000、0x0810a094 = 0x1fd，与代码用法一致。 |
| C5 R1 复用 | 新建前查同值 | ✅ | 6 个新常量的值在 `constants/*.inc`、`include/*.inc` 与 `all-equates.json` 中均无同值项（评审方 grep/脚本）；9 个复用 equate 在 all-equates.json 与 inc 中值一致（plan.py 断言）。 |
| C6 R2 名 | 形式/碰撞 | ✅ | 94 个槽标签唯一、符合 `^[a-z][a-z0-9_]+$`、不与现有 `lit_` 重名；12 个新函数名 + `compare_sjis_code_halfwords` + 25 个新标签在 asm/data/constants/include 及 `doc/dev/naming-proposals.csv` 整词 0 出现（评审方 grep）。 |
| C7 R3 接通 | carve/全局槽 | ✅ | 61 个 REF 槽：14 个引用现有 USER 标签（check 预检通过），其余引用 25 个新标签中的 21 个（另 4 个只被 carve 的 `.word` 引用）；carve.py 的 `SYM` 与 plan `target_labels` 25 项逐项相同（plan.py 断言 `'0x%08x: "%s"' in carve_src`）。 |
| C8 R5 现名 | plate 无旧名 | ✅ | plan.json 中 plate/EOL/comment_tokens 无 `FUN_/DAT_/PTR_/DWORD_/UNK_`，无 12 个旧名；plate 中出现的每个小写下划线名均在源码中有定义或属新名/新标签（plan.py 断言）。 |
| C9 ASCII | plate/EOL | ✅ | 141 条写入 Ghidra 的文本（94 EOL、13 plate、34 条令牌两侧文本）全部 ASCII；CJK 只在 `equ_comments`（写 constants）与 carve 生成的 rom.s 注释中。 |
| C10 carve | 指针/字节 | ✅ | 评审方独立在系统临时目录复制 `asm/rom.s` 执行 carve.py：首次 `carved: grid record comments, icon maps + pointers, icon sheet labels, sheet comment, sjis tables`，二次 `already carved`；用 devkitARM 汇编链接得 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`（与原 ROM 相同）；diff 与 `carve-test.diff` 完全一致，文件为 LF/UTF-8。pin `compare_sjis_code_halfwords+1` = 0x0810a20d = ROM 0x0810a1f8 处 word；`gCardListView+0x54` = 0x0202f414；38 个 switch pin 的标签在 asm 唯一、标签下首条地址 = ROM 表项。 |
| C11 误名 | 改名成立 | ✅ | 12 个改名逐一读码成立（见“函数通读”）；`0x0810a20c` 不在任何函数体内（native-before：`lookup_sjis_font_index_by_char` 体止于 0x0810a209），全 ROM 只有 0x0810a1f8 一处 word 指向它（值 0x0810a20d），BL/B 无命中，作为 `bsearch_index_by_callback` 第 5 参（`str r0,[sp]` at 0810a1d4）——建函数并命名成立。 |
| C12 R6 | 证据/措辞 | ❌ | 结构证据均有地址区间与置信度，无零容忍词（grep 为 0）。两处事实表述需订正：① `0810a190` plate 与 carve 注释把折叠表概括为“small and voiced kana to the plain kana”，但折叠键的后半（0x8340..0x8396）是片假名，全部折到平假名（ア→あ、カ→か、ヴ→ふ、ヵ→か、ヶ→け，评审方从 ROM 解码 176 对核对），说明缺“片假名→平假名”这一项 → 修改 #1；② `08109a50` plate “rows below 2 * rows + 2 start at column 2 * cols + 2, other rows fully” 中 “below” 在屏幕行语境下会被读成行号更大的一侧，与代码相反（08109af0..08109b2e：行号 < 2*rows+2 时从列 2*cols+2 清到 31，其余行整行清）→ 修改 #2。 |
| C13 残留 | 自动名覆盖 | ✅ | 段内 129 个 `.word`：94 个前一行为 `DAT_`(89)/`PTR_`(5) 的池槽与 plan slots 集合完全相等；其余 35 个为三张跳表项，全部 pin。段内无 `DWORD_/UNK_`。 |

## 函数通读要点（独立核对）

- **`08109608` place_card_list_option_grid_at_xy**：x -= R+8×16、y -= R+9×16（08109656..08109660），x ≤ 3 → 4，否则上限 0xec − R+6×16；y 同理 0x9c − R+7×16；写 +0x34/+0x36，bit 3 置位时 `set_card_list_cursor_sprite_xy(0, +0x34 + col*16 + 8, +0x36 + row*16 + 8)`。4 个调用点 080ff5c8/600/634/7cc 均在 `open_card_list_option_grid_for_page`（080ff56c..080ff7e0）内、紧跟 `open_card_list_option_grid`。ROM 两表各 19 条记录 +8 恒等 +0xa、+9 恒等 +0xb（评审方脚本），“定位锚格”命名成立。
- **`081096d4`**：r8 = v，按行列扫 R+0xc 半字（行步长 cols×2），命中写 +0x40 = col、+0x42 = row 返回 1。调用点 081095c6（open_card_list_option_grid）、080ff648（前接 `resolve_card_gfx_row_by_type(2|3, …)`）。
- **`08109788`**：`cmp #0xc; bhi` → 13 项跳表，各 case `ldr r2` 取 sheet 基址，返回 基址 + r1<<8；case 顺序 0..9、a、b、c 对应槽位与 plan 一致。13 张 sheet 首尾相接至 0x09e2feb4（carve 断言）。
- **`08109848` / `0810991c`**：`subs #2; cmp #0xa; bhi`，跳表 8/9/10 复用 6/7/8 的 case；一者比 `[r1+0]` 返 `[r1+2]`，另一者相反，未命中 −1。8 张对表起点与 `movs r3,#n`（11/5/9/4/10/22/8/33）首尾相接恰至 0x09e61158；每表的“项”列恰为 0..n−1 的排列，n 与 sheet 2..9 项数相等（评审方脚本）。sheet 2 命名依据：对表为恒等映射，080ff63c 以 `read_card_list_field_by_index`（gCardListState+0x29c 区段排序字段，F23-Seg-1 review L27）为值查它。
- **`081099f0`**：`tile_2d_row_copy(0x06017280, NULL, 4, 4)` 清零（其 plate 写明 null 源清零）、再拷 3×3 `card_list_window_frame_tiles`；4 列 × 4 行把 0x060172a0 + row*0x400 的 0x20 B 拷到 0x06017300 + i*0x20 + row*0x400。
- **`08109a50`**：R+2 = 4 时按 col 0 取 2、否则 3；清 BG1（行规则见修改 #2）、清 0x800 B 文字 tile、字串 id = R+0x10[row*cols+col]，负值返回 1；w = 5×min(strlen, 32)；方位 0/1 时 +0x4a = −w/2 并夹到 X 5..0xe7；tilemap 2 行 × 20 项 `0xc0 + 20*line + i | 0xffff9000`，四方位行/列（08109c8c..08109cd8）与 plate 一致；文本坐标 08109d60..08109dda 与 plate 一致。调用者 081092b2 在 +0x1e bit 6 时调用并清位。
- **`08109e08`**：方位偏移四种（08109f88..08109fda）、(w+7)/8 拆 4/2/1 段（≤16）、负坐标 +0x200/+0x100、X = 0x1fc 改 0x1fd、左右端 0x9b94/0x9b96 + 8x32、填充段旗标 1/2/4 tile → 0x8040/0x8080/0x80，均与 plate/EOL 一致。081092c0 处无条件调用，所在路径由 081091e6 `+0x1e bit 5` 未置位进入，plate “while bit 5 is clear” 成立。
- **`0810a0e8` / `0810a0fc`**：前者仅 `expand_format_decimal_to_buf(r0, "%d", r1)`；后者 |v| 按 10 拆位（≤16）、负数先写表第 10 项、高位在前、末尾 0 字节。调用点 08100e30/3c/58/64 与 08107782/90 按语言二选一，且 08100e2c `rsbs` 后传 |d|，原 pos/neg 名不成立。
- **`0810a190` / `0810a20c`**：c ≤ 0xff 查 256 项表；否则键 = swap16(c)，`bsearch_index_by_callback(&key, keys, strlen/2, 2, 0x0810a20d)`，下标 < 条数取折叠表，否则返回原 c（不经交换）；比较函数 = swap16(*r0) − swap16(*r1)。256 项表内容（ASCII→全角、À..Å→Ａ、未定义 0x819a）与 carve 注释相符。
- **`0810a22c`**：+0x1f bit 1 门控；等级标记 (X, Y+1)、等级数字 0x360+L | 0x8400（L > 9 时 X−1）、+0x5a..+0x61 两行数字 tile 0x3a0/0x380 + d 于 (X+6+4i, Y+6*line)、+0x4e 个 8bpp 图标、+0x58 计时与 +0x56 滚动公式均与 plate 一致。唯一调用者 080ff202（render_card_list_frame_tail，前置 `+0x1f bit 1` 测试）。
- **注释同步**：评审方把 34 条令牌（5 短语对 + 12 旧名对，lookaround 匹配）作用到 asm 投影注释上：Ghidra 侧命中恰为 check.log 列出的 20 处（12 plate + 8 EOL），替换后句意逐条成立（如 08107788 EOL、0810823c plate、0810903c/08109300 记录格式）；rom.s 中两处选项格框记录注释与 3 处 sheet 标签注释由 carve.py 改写。0810a0e8/0810a0fc 的旧 CJK plate 先被令牌替换、后被新 plate 覆盖，无副作用。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C12 — 折叠表说明补“片假名→平假名”
1. plan.py `PLATES[0x0810a190]`：把 `"+4 (small and voiced kana to the plain kana), else c itself."` 中括号内文字改为 `(small, voiced and semi-voiced kana to the plain hiragana, katakana to hiragana, fullwidth 1..3 and D, K, T, U to fixed hiragana)`（ASCII）。
2. carve.py 第 2 节折叠结果注释：`（小写/浊音/半浊音假名折为清音假名，另有１→し、Ｄ→て 等）` 改为 `（小写/浊音/半浊音假名折为清音平假名，片假名折为对应平假名，另有１→し、Ｄ→て 等）`（只改注释，不影响字节；改后在临时副本重测一次 SHA1 与幂等）。
3. 提案“关键结构证据·卡名首字符折叠”中 `折叠表内容：ぁ→あ、が→か 等` 补 `、ア→あ、ヴ→ふ`；PLATE 节同步新 plate。

### #2 — C12 — 订正 08109a50 plate 的清屏行描述
plan.py `PLATES[0x08109a50]`：把 `"(rows below 2 * rows + 2 start at column 2 * cols + 2, other rows fully)"` 改为 `"(rows 0 .. 2 * rows + 1 from column 2 * cols + 2 to 31, rows 2 * rows + 2 .. 31 fully)"`（依据 08109af0..08109b2e：`cmp r4, 2*rows+2; bge` 整行清 0x40 B，否则从列 2*cols+2 清 (32 − 列)×2 B）；提案 PLATE 节同步。

修改后重跑 `plan.py`（预期统计不变：94 槽、pins 44、renames 12、create 1、plates 13、new_eq 6、labels 25）与只读 check（预期仍 `[PASS]`，待替换注释 20 处）。

### 非阻塞建议（不计入修改项）
- carve 删除的 sheet 块头 14 行中，有一部分是可从图像核对的外观事实（评审方查看 `work/sheets.png`：sheet 1 为带数字 1..5 的心形 + 一个放大镜、sheet 3 为带 1..5 与上箭头的心形、sheet 6 为属性徽章）。可在 9 个新标签行注释中保留“外观”描述（不带“HP”“印章”等用途推断），便于后续段按 F22 选项格框答案分派给 sheet 0/1/3/4/5 定名。

## Reviewer Verdict: F23-Seg-3 = NEEDS_FIX(2 items)

## Mode A 复审

复审对象：plan.py SHA256 `b0d5eabb…4b4d`、plan.json `3e3774a5…7c91`、carve.py `b33c1477…e895`、提案 `1275c379…6c31`。评审方重跑 plan.py：输出 `94 Counter({'REF': 61, 'EQ': 24, 'KEEP': 9}) pins 44 renames 12 create 1 plates 13 new_eq 6 labels 25`，断言通过，重新生成的 plan.json 与现文件逐字节相同。check.log（16:40，晚于 plan.py 16:38）：`[PASS] check slots=94 labels=25 renames=12 plates=13 Program_writes=0`，待替换注释 20 处。

| 项 | 结果 | 核验 |
|---|---|---|
| #1 折叠表说明 | ✅ | `0810a190` plate 括号为 `(small, voiced and semi-voiced kana to the plain hiragana, katakana to hiragana, fullwidth 1..3 and D, K, T, U to fixed hiragana)`，与 ROM 176 对逐项解码一致；carve.py 注释为“小写/浊音/半浊音假名折为清音平假名，片假名折为对应平假名，另有１→し、Ｄ→て 等”；提案 L54 补“ア→あ、ヴ→ふ（后半键为片假名，全部折到平假名）”，PLATE 节同步。 |
| #2 08109a50 清屏行 | ✅ | plate 为 `(rows 0 .. 2 * rows + 1 from column 2 * cols + 2 to 31, rows 2 * rows + 2 .. 31 fully)`，与 08109af0..08109b2e 一致；提案同步。 |
| 回归（plan） | ✅ | 与首轮 plan.json 逐键比较：只有 `plates` 中 0x08109a50、0x0810a190 两项变化，slots/pins/equates/labels/renames/create_functions/comment_tokens 不变；plate/EOL 全 ASCII；提案、plan.py、carve.py 零容忍词 grep 为 0。 |
| carve 重测 | ✅ | 评审方在系统临时目录复制 `asm/rom.s` 执行：首次 `carved: …`，二次 `already carved`；devkitARM 汇编链接 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；diff 与 `carve-test.diff` 一致；LF/UTF-8；25 个标签各定义一次（carve 断言）。 |
| 新增外观注释 | ❌ | 5 条（carve.py L94..96 `LOOK`）均只描述外观、不含用途推断，这一点成立。评审方放大查看 `graphics/images/ui-misc/switch_sheets/case_{0,1,3,4,a}.png` 逐项核对，其中两条与图像不符：① sheet 0 写“4 个箱/包状图标与 1 个放大镜”，但第 3 项（下标 2）是紫底绿角的 S 形花纹图案，不是箱/包，箱/包状只有下标 0、1、3 共 3 个；② sheet 4 写“9 个不同框色的卡片图标”，实际 9 项外框都是同一种暗红色，不同的是卡面颜色（红/褐/黑/黄）；下标 0 是 4 张小卡组合，下标 3、6 是两张卡组合，其余为单张。sheet 1（带数字 1..5 的心形 5 个 + 放大镜）、sheet 3（小心形 + 数字 1..5，前 4 项带上箭头）、sheet 10（外圈带彩色环的属性徽章）三条与图像一致。 |

## 最终状态: NEEDS_FIX

## 修改清单（Mode A 第 2 轮）

### #3 — C12 — 订正 sheet 0 外观
carve.py `LOOK["0"]` 改为 `"箱/包状图标 3 个（下标 0、1、3）、S 形花纹图案 1 个（下标 2）与 1 个放大镜（下标 4）"`。

### #4 — C12 — 订正 sheet 4 外观
carve.py `LOOK["4"]` 改为 `"暗红外框的卡片图标 9 个，卡面红/褐/黑/黄色不等；下标 0 为 4 张小卡组合，下标 3、6 为两张卡组合，其余为单张"`。

改后在临时副本重测 carve：首次 carved、二次 already carved、SHA1 不变；更新 `carve-test.diff`。plan.py/plan.json 不受影响，无需重跑只读 check。提案 Mode A 记录行如提到外观注释，按新文字同步。

## Reviewer Verdict: F23-Seg-3 (Mode A) = NEEDS_FIX(2 items)

## 第三轮复审

复审对象：carve.py 现版本（`LOOK` 字典已按 #3/#4 改写）。plan.py/plan.json 未变（评审方重跑 plan.py，plan.json SHA256 仍为 `3e3774a5…7c91`，不需重跑只读 check）。

| 项 | 结果 | 核验 |
|---|---|---|
| carve 重测 | ✅ | 评审方在系统临时目录复制 `asm/rom.s` 执行：首次 `carved: …`，二次 `already carved`；devkitARM 汇编链接 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；diff 与 `carve-test.diff` 一致；LF/UTF-8。零容忍词 grep 为 0。 |
| #3 sheet 0 | ✅ | `箱/包状图标 3 个（下标 0、1、3）、S 形花纹图案 1 个（下标 2）与 1 个放大镜（下标 4）`，与 `case_0.png` 放大图逐项一致。 |
| #4 sheet 4 | ❌ | 文字照搬了评审方上一轮给出的措辞，但这句措辞本身有误：评审方把 `case_4.png` 下标 0..2 再放大 4 倍逐像素查看（下标 0 = 黑底，四周无暗红色环；下标 1、2 = 暗红外框 + 黑色内框 + 单张卡），下标 0 并没有暗红外框，“暗红外框的卡片图标 9 个”对下标 0 不成立。下标 0 为 4 张小卡组合、下标 3/6 为两张卡组合、卡面红/褐/黑/黄色不等，这几点与图像一致。此处是评审方上一轮建议文字的错误，不是 fixer 执行偏差。 |
| 其余外观注释 | ✅ | sheet 1、3、10 三条不变，首轮已核。 |

## 最终状态: NEEDS_FIX

## 修改清单（第 3 轮）

### #5 — C12 — 订正 sheet 4 外观（更正评审方 #4 建议文字）
carve.py `LOOK["4"]` 改为 `"卡片图标 9 个：下标 0 为黑底上的 4 张小卡组合；下标 1..8 带暗红外框，卡面红/褐/黑/黄色不等，其中下标 3、6 为两张卡组合，其余为单张"`。改后在临时副本重测 carve（首次 carved、二次 already carved、SHA1 不变）并更新 `carve-test.diff`；提案中如引用 sheet 4 外观文字，同步修改。plan 与只读 check 不受影响。

## Reviewer Verdict: F23-Seg-3 (第三轮) = NEEDS_FIX(1 item)

## 第四轮复审

- carve.py `LOOK["4"]` 与 #5 文字逐字相同（评审方脚本按完整字符串匹配）。
- 临时副本重测：首次 `carved: …`，二次 `already carved`；生成行 `card_list_icon_sheet_4:  @ 0x09e280b4 sheet 4，9 项；外观：卡片图标 9 个：下标 0 为黑底上的 4 张小卡组合；下标 1..8 带暗红外框，…`；diff 与刷新后的 `carve-test.diff` 一致；无 CR（LF）。评审方另做一次隔离构建，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致。
- 提案中不再有旧措辞“暗红外框的卡片图标 9 个”。plan.py/plan.json 未变，前几轮 C1–C13 结论保持。

## 最终状态: PASS

## Reviewer Verdict: F23-Seg-3 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f23-seg3-db15`、`.gpr.bak-20261212-f23-seg3`），段内 0 个 `ROM_INCBIN`。只读检查通过后 `apply`：94 个池槽、24 个 equate 绑定、61 条 USER DATA 引用、25 个新标签、新建函数 1 个、12 个函数改名、13 份 plate、20 处注释同步。
- 重导出后模块 22、23 变化，投影冲突为零，44 项钉住。`carve.py` 对 `asm/rom.s` 结构化映射表、Shift-JIS 表并加图标表标签与外观注释；`constants/card_list.inc` 新增 6 个常量。
- ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块；两处 `.byte` 经 `--expect-zero` 与独立扫描确认零引用。
- CSV 同步 12 行，`doc/dev/eval/` 写入 13 份段内 plate，段外 10 份记号同步。

本地验收记录位于 `output/ghidra-runs/F23-Seg-3/`。
