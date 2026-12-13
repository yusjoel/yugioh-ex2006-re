# Refine Proposal: F23-Seg-3  [0x08109608..0x0810a52c)

模块 `asm/23_sound_cardlist_libc.s`（L3899..L5982），路线图见 `doc/dev/refine/23_sound_cardlist_libc.md`。计划单一来源 `output/ghidra-runs/F23-Seg-3/plan.py`（生成 `plan.json`），carve 脚本 `output/ghidra-runs/F23-Seg-3/carve.py`。只读检查 `output/ghidra-runs/F23-Seg-3/check.log`：`[PASS] check slots=94 labels=25 renames=12 plates=13 Program_writes=0`，待替换注释 20 处（080ff56c、080ffe38、08100238、08100d70、081014fc、08107198、08107ec4、0810823c、0810903c、08109300、0810a0e8、0810a0fc 的 plate；08100558、08100560、081005c4、081005cc、08107788、08108108、0810813c、08108170 的 EOL）。plan.py 输出：`94 Counter({'REF': 61, 'EQ': 24, 'KEEP': 9}) pins 44 renames 12 create 1 plates 13 new_eq 6 labels 25`。

## 段测绘

- 函数入口 12 个（Ghidra 原生）：`08109608` compute_card_slot_size_bounds、`081096d4` compute_card_slot_display_offset、`08109788` resolve_card_frame_palette_by_type、`08109848` resolve_card_gfx_row_by_type、`0810991c` find_card_in_type_table_by_mode、`081099f0` copy_card_frame_tile_rows_to_vram、`08109a50` render_card_jp_text_to_vram、`08109e08` render_card_stats_text_full、`0810a0e8` format_decimal_with_sign_pos、`0810a0fc` format_decimal_with_sign_neg、`0810a190` lookup_sjis_font_index_by_char、`0810a22c` render_card_name_panel。
- 另有一个无函数的代码入口 `0810a20c..0810a224`（已反汇编、无标签、不属任何函数体）：唯一引用是池槽 `0810a1f8` = 0x0810a20d（Thumb 指针），作为 `bsearch_index_by_callback` 的第 5 参（比较函数）。→ `create_functions` 建为 `compare_sjis_code_halfwords`。
- word 129 个：池槽 94 个（89 `DAT_` + 5 `PTR_`，全部自动名，无 equate、无 EOL），跳表项 35 个（`081097a0` 13 项、`08109864` 11 项、`08109938` 11 项）。
- 原始块 2 处（`ref_scan.py --range` 输出 `blocks=0`，该工具不列 `.byte`）：`0x0810a224..0x0810a22c`（L5578，8 B）与 `0x0810a526..0x0810a52c`（L5975，6 B）。

## 数据块分类 (Rule 2/3)

| 块 | ref-scan | 判定 | 理由 |
|---|---|---|---|
| 0x0810a224 8 B | `ZERO 0x810a224 +0x8 : label=None`，`blocks=1 REFERENCED=0 NEEDS_REVIEW=0 ZERO=1`；`--expect-zero` 退出码 0 | §5.1 | 静态解码两个 `movs r0,#1; bx lr`（`01 20 70 47` ×2），位于比较函数 `bx lr`（0x0810a222）之后、`render_card_name_panel`（0x0810a22c）之前。 |
| 0x0810a526 6 B | `ZERO 0x810a526 +0x6 : label=None`，`blocks=1 REFERENCED=0 NEEDS_REVIEW=0 ZERO=1`；`--expect-zero` 退出码 0 | §5.1 | `00 00` 对齐填充 + `movs r0,#1; bx lr`（0x0810a528），位于 `render_card_name_panel` 的 `bx r1`（0x0810a524）之后、`render_card_stats_panel`（0x0810a52c）之前。 |

独立扫描（一次性 Python 脚本）：全 ROM 每个 2 字节对齐偏移的 u32 与 0x0810a224/226/228/22a、0x0810a526/528/52a（原值与 |1）比较，命中 0；0x08000000..0x08400000 每个 2 字节位置的 Thumb BL 目标落入上述地址者 0；0x08109000..0x0810b000 内 B/Bcond 目标落入者 0；源码（asm/*.s、asm/rom.s）按地址/名引用 0。同一扫描对 0x0810a20c 的结果：对齐 word 命中仅 `0x0810a1f8`（值 0x0810a20d），BL/B 命中 0 —— 与“只作回调指针”一致。

段外 ROM 数据（全 ROM 对齐 word 扫描 0x09e60fc0..0x09e6118c）：

```
0x9e60fc0 ['0x8109898', '0x810996c']   0x9e60fec ['0x81098a4', '0x8109978']
0x9e61000 ['0x81098b0', '0x8109984']   0x9e61024 ['0x81098bc', '0x8109990']
0x9e61034 ['0x81098c8', '0x810999c']   0x9e6105c ['0x81098d4', '0x81099a8']
0x9e610b4 ['0x81098e0', '0x81099b4']   0x9e610d4 ['0x81098f0', '0x81099c4']
0x9e61158 ['0x810a1b0']  0x9e6115c ['0x810a1f4']  0x9e61164 ['0x810a18c']
0x9e61168 ['0x810ad78']  0x9e61178 ['0x8015084']
```

- `0x09e60fc0..0x09e61158`：8 张 (值, 项) s16 对表，起点即两函数各 case 的 `ldr r1`，条数即同 case 的 `movs r3,#n`（11、5、9、4、10、22、8、33；L4243..L4300、L4364..L4421）。8 表首尾相接恰到 0x09e61158（plan.py 断言）。→ carve。
- `0x09e61158..0x09e61168`：4 个指针 word：0x09e56828、0x09e56b90、0x09e56a2c、0x09e56cf8，分别由 `0810a1a2`（`ldr r0,[r0]`）、`0810a1b6`/`0810a1cc`（`[r7+0]`）与 `0810a1e2`（`[r7+4]`）、`0810a13e`（`ldr r0,[r0]`）读取。→ carve 为 `.word <label>`。
- `0x09e61168..0x09e6118c`（0x24 B）：由他段 `0810ad78`（F23-Seg-4）与 `08015084` 引用，本段不读，保留 `.incbin 0x1E61168, 0x24`。
- `0x09e56828..0x09e56d0e`（在 `asm/rom.s:2749` 的 `.incbin 0x1E52808, 0x5FCC` 内）：
  - `0x09e56828` 256 个 Shift-JIS 码（0x200 B），`0810a19e cmp r5,#0xff; bhi` 后以 c*2 取半字 → 256 项；内容为 ASCII/Latin-1 → 全角（0x41 → Ａ，0xC0..0xC5 → Ａ，未定义 → 0x819a）。
  - `0x09e56b90` 按码值升序的 Shift-JIS 串 352 B + NUL（0x09e56cf0）：`0810a1b8 bl strlen` 后 `lsrs r4,#1` 为条数 176，作 `bsearch_index_by_callback` 的数组（步长 2）。
  - `0x09e56a2c` 176 个折叠结果（0x160 B，止于 0x09e56b8c），`0810a1e2..0810a1e8` 以 bsearch 下标（< 176）取半字。
  - `0x09e56cf4` `"%d"`（`0810a0ec ldr r1` → `expand_format_decimal_to_buf` 格式串）。
  - `0x09e56cf8` 11 个全角字符 `０１２３４５６７８９－`：`0810a160..0810a166` 以数字 0..9 取半字，`0810a140 ldrh r0,[r0,#0x14]` 取第 10 项负号 → 11 项。
  - 各段之间的 4/4/3/1 B 均为 0（carve 断言），作 `.zero`；0x09e56d0e 起其余部分保留 `.incbin`。
- `0x09e265b4..0x09e2feb4`（13 张图标 sheet，`asm/rom.s:1279..1309` 已按文件 `.incbin graphics/bin/ui-misc/switch_sheets/case_*.bin`）：`08109788` 的 13 项跳表各 case `ldr r2` 取基址（L4139..L4207）；sheet k 的基址 + 项数×0x100 = 下一张基址（plan.py/carve.py 断言），sheet 2..9 的项数与对表条数逐一相等。已有标签 4 个（6/7/8/9），补 9 个标签。

## 关键结构证据 (R6)

- **选项格框定位（high）**：`08109608` 以 r0/r1 为屏幕 x/y，格框打开（+0x1e bit 3，`08109610..08109618`）时 x -= R+8×16、y -= R+9×16（`08109656..08109660`），x ≤ 3 改 4，否则上限 0xec − R+6×16（`08109662..0810967c`）；y 同理用 0x9c − R+7×16（`0810967e..08109692`）；写 +0x34/+0x36（`08109694`），再按 +0x40/+0x42 摆光标（`081096a2..081096c8`）。调用点 `080ff5c8`（框 0xb，x 0x18 y 0x14）、`080ff600`（框 0xc，0x30/0x26）、`080ff634`（框 0xa，0x50/0x26）、`080ff7cc`，均紧跟 `open_card_list_option_grid`。→ 记录 +8/+9 为“定位锚格”列/行（两表 19 条中 +8 恒等于 +0xa、+9 恒等于 +0xb）。
- **按值选格（high）**：`081096d4` 以 r0 为值 v（`mov r8,r0`，0x081096de），逐行逐列比较 R+0xc[row*cols+col]（`08109754..0810975e`），相等则写 +0x40=col、+0x42=row 返回 1（`08109720..0810972c`），否则 0。`08109300` 以其 r1（`ldr r0,[sp,#4]`，081095c0）在 ≥ 0 时调用；`080ff644/080ff648` 先以 `resolve_card_gfx_row_by_type(2|3, 字段)` 得 v 再调用。
- **图标 sheet 取址（high）**：`08109788` `cmp r0,#0xc; bhi` → 13 项跳表，各 case 载入 sheet 基址，结果 = 基址 + r1<<8（`0810983a..0810983c`），r2 = 0 时返回 0。0x100 B = 16x16 8bpp（4x2 tile），与 `08109300` 的 `tile_2d_row_copy 4 x 2` 一致。原名 “frame palette” 与代码无关（返回的是图块数据地址）。
- **(值, 项) 对表（high）**：`08109848` `subs r0,#2; cmp #0xa; bhi`，跳表 11 项中下标 8/9/10（s = 10/11/12）指向 s = 6/7/8 的 case（`08109884..0810988c` = 0x081098c0/cc/d8）；循环比较 `[r1+0]` 与 r4，相等返回 `[r1+2]`（`08109900..08109906`、`081098f4..081098f6`），否则 −1。`0810991c` 同构但比较 `[r1+2]`、返回 `[r1+0]`（`081099d4..081099da`、`081099c8..081099ca`）→ 互逆。调用：`080ff644` 以 (2, 区段字段) / (3, 字段) 取格值；`080fe4ce..080fe5d6`（F22 选项格框答案分派）以 `find…(s, 答案)` 还原字段值；`081080e4/08108118/0810814c`（排序键浮窗）以 s = 10/11/12。原名 `resolve_card_gfx_row_by_type` / `find_card_in_type_table_by_mode` 中 “type/mode” 实为 sheet 号，“card” 无据。
- **浮窗框 OBJ tile（high）**：`081099f0` 与 Seg-4 `copy_card_icon_tiles_to_vram`（0x0810a8e4）指令与池值相同：清 4x4 tile @0x06017280（OBJ tile 0x394），放 `card_list_window_frame_tiles` 3x3，再把 tile 0x395 一列（4 行）复制到 0x398..0x39b。`CARD_LIST_SORT_POPUP_LEFT/RIGHT/FILL_OAM_TILE` 即 0x394/0x396/0x398（`constants/card_list.inc:180..182`）。
- **格框说明文字（high）**：`08109a50` 读 R+2（`08109ab4`）：= 4 时 col = 0 取 2、否则 3（`08109ab6..08109ad0`）；按 R+0x10[row*cols+col] 取 game string（`08109b4e..08109b9a`），宽 w = 5×min(strlen, 32)（`08109bc4..08109bdc`）；2 行 × 20 个 tilemap 项 0xc0+20*line+i | 调色板 9 写入 BG1 屏幕块 29（`08109c58..08109d34`），四种方位的行/列见 `08109c8c..08109cd8`；`text_render_wrapper` 的 x/y 见 `08109d60..08109dda`。调用者 `handle_card_list_option_grid_input` 在 +0x1e bit 6 时调用并清位（Seg-2 plate），bit 6 由 `open_card_list_option_grid` 与光标移动置位。原名 “card jp text” 与代码不符（各语言均执行，内容是格的说明串）。
- **说明框 OBJ 边框（high）**：`08109e08` 同样取 R+2 方位与说明串宽 w，(w+7)/8 tile 拆为 4/2/1 tile 的段（`08109f48..08109f6e`），四方位偏移（`08109f88..08109fda`），左右端 8x32 精灵与填充段（`0810a04a..0810a0c2`），tile 即上一条的 0x394/0x396/0x398。原名 “card stats text full” 与代码不符。
- **十进制格式化（high）**：`0810a0e8` = `expand_format_decimal_to_buf(r0, "%d", r1)`；`0810a0fc` 取 |v| 按 10 拆位（≤ 16 位），负数先写全角负号（表第 10 项），再由高位写全角数字、末尾 0 字节（`0810a10c..0810a17a`）。两个调用点（`08100e30/3c/58/64`、`08107782/90`）按日文路径/其他路径二选一，并非“正数/负数”分工（`08100e2c rsbs r1,r5,#0` 后传入的是 |d|，两条路径都可传正数）。
- **卡名首字符折叠（high）**：`0810a190` ≤ 0xff 查 256 项表，否则 bsearch（比较函数 `0810a20c`：两半字各自高低字节交换后相减），命中取折叠表，未命中返回原值 c（`mov r0,r8`，0x0810a1fc）；结果字节交换后返回。折叠表内容：ぁ→あ、が→か、ア→あ、ヴ→ふ 等（后半键为片假名，全部折到平假名）（见 carve 输出注释）。原名 “font index” 不符（返回的是 Shift-JIS 字符码，调用者把它当作一字符字符串的两个字节，0x081082b4..0x081082c0）。
- **卡片属性面板逐帧精灵（high）**：`0810a22c` 仅在 +0x1f bit 1 置位时工作；该位由 `render_card_stats_panel`（Seg-4）打开、`clear_card_stats_render_flags` 清除，调用者 `render_card_list_frame_tail` 在 bit 1 置位时调用（`080ff1f8..080ff202`）。函数内容：重绘卡名（+0x1e bit 6）、`render_card_type_icon_oam`、等级标记与等级数字、+0x5a..+0x61 两行数字、+0x4e 个图标、卡名滚动计时（`0810a4a4..0810a512`）。0x0202f414 = gCardListView+0x54（`constants/ewram.inc` gCardListView = 0x0202f3c0）。原名 “name panel” 只覆盖其中一项。

## 符号化计划

### 新建 equate（6，追加到 `constants/card_list.inc`）

| 名 | 值 | 注释 |
|---|---|---|
| CARD_LIST_POPUP_FRAME_OBJ_TILES_VRAM | 0x06017280 | OBJ tile 0x394：浮窗框 4x4 tile 区（清零后放 card_list_window_frame_tiles 3x3；0x394 左端、0x396 右端，8x32 精灵） |
| CARD_LIST_POPUP_FRAME_EDGE_OBJ_TILES_VRAM | 0x060172a0 | OBJ tile 0x395：浮窗框中列（4 行），复制为中段填充 tile 的源 |
| CARD_LIST_POPUP_FILL_OBJ_TILES_VRAM | 0x06017300 | OBJ tile 0x398..0x39b：浮窗中段填充 tile（tile 0x395 列的四份副本） |
| CARD_LIST_OPTION_GRID_CAPTION_ABOVE_DY | 0xffe7 | u16 -25：说明框在上方（记录 +2 = 0）时相对格框 Y 的偏移 |
| CARD_LIST_OPTION_GRID_CAPTION_SIDE_DY | 0xfffc0000 | 高半字 -4：(row<<20)+本值 再 >>16 得 row*16-4，说明框在左/右侧时的 Y 偏移 |
| CARD_LIST_OPTION_GRID_CAPTION_X_1FC_SUBST | 0x1fd | 说明框左端精灵 X 回绕后为 0x1fc 时改写为 0x1fd |

`constants/*.inc` 中无同值的 OBJ VRAM 常量（0x06017280/0x060172a0/0x06017300 只在本段与 Seg-4 `copy_card_icon_tiles_to_vram` 的池中出现）；Seg-4 的同值槽可复用这三个名。

### 复用 equate（9）

GSETTINGS_OFFSET、CARD_LIST_MESSAGE_TEXT_TILES_VRAM、CARD_LIST_TILEMAP_PAL9、OBJ_SHAPE_SIZE_VERTICAL_8X32、CARD_LIST_SORT_POPUP_LEFT_OAM_TILE、CARD_LIST_SORT_POPUP_RIGHT_OAM_TILE、CARD_LIST_SORT_POPUP_FILL_OAM_TILE、CARD_LIST_SORT_POPUP_LEVEL_OAM_TILE、CARD_LIST_OAM_PAL8_PRIO1（均已是 Ghidra equate，值经 plan.py 与 all-equates.json/inc 双重核对）。

### 新增 USER 标签（25，carve 定义）

- 图标 sheet（9）：`card_list_icon_sheet_0` 0x09e265b4（5 项）、`card_list_icon_sheet_1` 0x09e26ab4（6）、`card_list_sort_key_icon_sheet` 0x09e270b4（11）、`card_list_icon_sheet_3` 0x09e27bb4（5）、`card_list_icon_sheet_4` 0x09e280b4（9）、`card_list_icon_sheet_5` 0x09e289b4（4）、`card_attribute_icon_sheet_alt` 0x09e297b4（10）、`card_race_icon_sheet_alt` 0x09e2b7b4（22）、`card_spell_trap_icon_sheet_alt` 0x09e2d5b4（8）。sheet 2 命名依据：其对表为恒等 0..10，`080ff63c..080ff644` 以 `read_card_list_field_by_index`（排序键，Seg-1 结论）查它；_alt 依据：s = 10/11/12 沿用 6/7/8 的对表、项数相同，排序键浮窗用 s = 10/11/12（Seg-1 plate）。sheet 0/1/3/4/5 的消费者只给出“选项格框记录 +0”，内容语义无代码证据，按 sheet 号命名（求助节不需要：编号名不含推断）。
- 对表（8）：`card_list_sort_key_icon_map`、`card_list_icon_map_3`、`card_list_icon_map_4`、`card_list_icon_map_5`、`card_attribute_icon_map`、`card_race_icon_map`、`card_spell_trap_icon_map`、`card_status_icon_map`（6/7/8 依据 F22 plate：`resolve_card_gfx_row_by_type(6, attribute)` 0x08100558、`(7, race)` 0x081005cc、`(8, field 9)` 0x08100560；9 对应已有 `card_status_sprite_sheet`）。
- 指针与字符表（8）：`latin1_fullwidth_sjis_map_ptr` 0x09e61158、`card_name_initial_fold_table` 0x09e6115c（+0 键串指针，+4 折叠结果指针）、`sjis_fullwidth_digits_ptr` 0x09e61164、`latin1_fullwidth_sjis_map` 0x09e56828、`card_name_initial_fold_chars` 0x09e56a2c、`card_name_initial_fold_keys` 0x09e56b90、`decimal_format_str` 0x09e56cf4、`sjis_fullwidth_digits` 0x09e56cf8。

全部名称在 asm/data/constants/include 中 0 出现，地址在 Ghidra 中无 USER 符号（`DAT_09e61158`、`DWORD_09e56cf4` 为 DEFAULT 动态名）。

### pin（44）

- 跳表 35 项 + 3 个跳表基址槽（`switchD_08109798__switchdataD_081097a0`、`switchD_0810985c__switchdataD_08109864`、`switchD_08109930__switchdataD_08109938`），标签名与 asm 现行文本逐字核对，标签下首条指令地址 = ROM 表项。
- `BG_SCREENBLOCK_29_BASE`（0x08109b1c、0x08109d4c；VRAM 值导出器不解析，沿用 Seg-2 KEEP + pin 做法）。
- `gCardListView+0x54`（0x0810a31c、0x0810a41c、0x0810a4f4；0x0202f414 无独立全局，struct+offset 表达）。
- `compare_sjis_code_halfwords+1`（0x0810a1f8；Thumb 函数指针，函数由 create_functions 建立）。
- 所有 pin 槽为 KEEP；EQ/REF 槽无 pin（plan.py 断言）。

### 槽表（94）

| 槽 | 值 | 类 | 名 | 槽标签 | EOL |
|---|---|---|---|---|---|
| `08109638` | `0x0202f3c0` | REF | gCardListView | `lit_gcardlistview_9638` | r5: grid open bit 3 of +0x1e, frame +0x38, position +0x34/+0x36, cursor col/row +0x40/+0x42. |
| `0810963c` | `0x02000000` | REF | EWRAM_BASE | `lit_ewram_base_963c` | Record table selection: EWRAM base of gSettings. |
| `08109640` | `0x00006c2c` | EQ | GSETTINGS_OFFSET | `lit_gsettings_offset_9640` | Record table selection: gSettings bits 2:0 = language (0 Japanese). |
| `08109644` | `0x09e60cc8` | REF | card_list_option_grid_frames_ja | `lit_card_list_option_grid_frames_ja_9644` | Japanese: record +0x38 (20 bytes); +8/+9 anchor col/row, +6 cols, +7 rows. |
| `0810966c` | `0x09e60e44` | REF | card_list_option_grid_frames_intl | `lit_card_list_option_grid_frames_intl_966c` | Other languages: record +0x38 (20 bytes). |
| `08109710` | `0x0202f3c0` | REF | gCardListView | `lit_gcardlistview_9710` | r9: grid open bit 3 of +0x1e, frame +0x38; the match sets col +0x40 and row +0x42. |
| `08109714` | `0x02000000` | REF | EWRAM_BASE | `lit_ewram_base_9714` | Record table selection: EWRAM base of gSettings. |
| `08109718` | `0x00006c2c` | EQ | GSETTINGS_OFFSET | `lit_gsettings_offset_9718` | Record table selection: gSettings bits 2:0 = language (0 Japanese). |
| `0810971c` | `0x09e60cc8` | REF | card_list_option_grid_frames_ja | `lit_card_list_option_grid_frames_ja_971c` | Japanese: record +0x38; cell values +0xc scanned row by row (+6 cols, +7 rows). |
| `08109784` | `0x09e60e44` | REF | card_list_option_grid_frames_intl | `lit_card_list_option_grid_frames_intl_9784` | Other languages: record +0x38. |
| `0810979c` | `0x081097a0` | KEEP | pin `switchD_08109798__switchdataD_081097a0` | `lit_icon_sheet_switch_table_979c` | 13 cases for sheet 0..12; above 12 (unsigned) returns 0. |
| `081097d8` | `0x09e265b4` | REF | card_list_icon_sheet_0 | `lit_card_list_icon_sheet_0_97d8` | Sheet 0: 5 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `081097e0` | `0x09e26ab4` | REF | card_list_icon_sheet_1 | `lit_card_list_icon_sheet_1_97e0` | Sheet 1: 6 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `081097e8` | `0x09e270b4` | REF | card_list_sort_key_icon_sheet | `lit_card_list_sort_key_icon_sheet_97e8` | Sheet 2: 11 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `081097f0` | `0x09e27bb4` | REF | card_list_icon_sheet_3 | `lit_card_list_icon_sheet_3_97f0` | Sheet 3: 5 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `081097f8` | `0x09e280b4` | REF | card_list_icon_sheet_4 | `lit_card_list_icon_sheet_4_97f8` | Sheet 4: 9 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109800` | `0x09e289b4` | REF | card_list_icon_sheet_5 | `lit_card_list_icon_sheet_5_9800` | Sheet 5: 4 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109808` | `0x09e28db4` | REF | card_attribute_icon_sheet | `lit_card_attribute_icon_sheet_9808` | Sheet 6: 10 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109810` | `0x09e297b4` | REF | card_attribute_icon_sheet_alt | `lit_card_attribute_icon_sheet_alt_9810` | Sheet 10: 10 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109818` | `0x09e2a1b4` | REF | card_race_icon_sheet | `lit_card_race_icon_sheet_9818` | Sheet 7: 22 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109820` | `0x09e2b7b4` | REF | card_race_icon_sheet_alt | `lit_card_race_icon_sheet_alt_9820` | Sheet 11: 22 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109828` | `0x09e2cdb4` | REF | card_spell_trap_icon_sheet | `lit_card_spell_trap_icon_sheet_9828` | Sheet 8: 8 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109830` | `0x09e2d5b4` | REF | card_spell_trap_icon_sheet_alt | `lit_card_spell_trap_icon_sheet_alt_9830` | Sheet 12: 8 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109840` | `0x09e2ddb4` | REF | card_status_sprite_sheet | `lit_card_status_sprite_sheet_9840` | Sheet 9: 33 items of 0x100 bytes (16x16 8bpp, 4x2 tiles). |
| `08109860` | `0x08109864` | KEEP | pin `switchD_0810985c__switchdataD_08109864` | `lit_value_to_icon_switch_table_9860` | 11 cases for sheet s - 2 = 0..10 (sheets 10..12 share 6..8). |
| `08109934` | `0x08109938` | KEEP | pin `switchD_08109930__switchdataD_08109938` | `lit_icon_to_value_switch_table_9934` | 11 cases for sheet s - 2 = 0..10 (sheets 10..12 share 6..8). |
| `08109898` | `0x09e60fc0` | REF | card_list_sort_key_icon_map | `lit_card_list_sort_key_icon_map_9898` | Sheet 2: 11 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `081098a4` | `0x09e60fec` | REF | card_list_icon_map_3 | `lit_card_list_icon_map_3_98a4` | Sheet 3: 5 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `081098b0` | `0x09e61000` | REF | card_list_icon_map_4 | `lit_card_list_icon_map_4_98b0` | Sheet 4: 9 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `081098bc` | `0x09e61024` | REF | card_list_icon_map_5 | `lit_card_list_icon_map_5_98bc` | Sheet 5: 4 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `081098c8` | `0x09e61034` | REF | card_attribute_icon_map | `lit_card_attribute_icon_map_98c8` | Sheet 6 and 10: 10 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `081098d4` | `0x09e6105c` | REF | card_race_icon_map | `lit_card_race_icon_map_98d4` | Sheet 7 and 11: 22 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `081098e0` | `0x09e610b4` | REF | card_spell_trap_icon_map | `lit_card_spell_trap_icon_map_98e0` | Sheet 8 and 12: 8 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `081098f0` | `0x09e610d4` | REF | card_status_icon_map | `lit_card_status_icon_map_98f0` | Sheet 9: 33 (value, item) s16 pairs; the first pair whose value equals r1 gives the item. |
| `0810996c` | `0x09e60fc0` | REF | card_list_sort_key_icon_map | `lit_card_list_sort_key_icon_map_996c` | Sheet 2: 11 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `08109978` | `0x09e60fec` | REF | card_list_icon_map_3 | `lit_card_list_icon_map_3_9978` | Sheet 3: 5 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `08109984` | `0x09e61000` | REF | card_list_icon_map_4 | `lit_card_list_icon_map_4_9984` | Sheet 4: 9 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `08109990` | `0x09e61024` | REF | card_list_icon_map_5 | `lit_card_list_icon_map_5_9990` | Sheet 5: 4 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `0810999c` | `0x09e61034` | REF | card_attribute_icon_map | `lit_card_attribute_icon_map_999c` | Sheet 6 and 10: 10 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `081099a8` | `0x09e6105c` | REF | card_race_icon_map | `lit_card_race_icon_map_99a8` | Sheet 7 and 11: 22 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `081099b4` | `0x09e610b4` | REF | card_spell_trap_icon_map | `lit_card_spell_trap_icon_map_99b4` | Sheet 8 and 12: 8 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `081099c4` | `0x09e610d4` | REF | card_status_icon_map | `lit_card_status_icon_map_99c4` | Sheet 9: 33 (value, item) s16 pairs; the first pair whose item equals r1 gives the value. |
| `08109a40` | `0x06017280` | EQ | CARD_LIST_POPUP_FRAME_OBJ_TILES_VRAM | `lit_card_list_popup_frame_obj_tiles_vram_9a40` | OBJ tile 0x394: clear 4 x 4 tiles, then the 3 x 3 window frame tiles. |
| `08109a44` | `0x09e25554` | REF | card_list_window_frame_tiles | `lit_card_list_window_frame_tiles_9a44` | 3 x 3 frame tiles (corners, edges, center) copied to tile 0x394. |
| `08109a48` | `0x060172a0` | EQ | CARD_LIST_POPUP_FRAME_EDGE_OBJ_TILES_VRAM | `lit_card_list_popup_frame_edge_obj_tiles_vram_9a48` | Tile 0x395 column (rows 0..3, 0x400 apart): source of the fill tiles. |
| `08109a4c` | `0x06017300` | EQ | CARD_LIST_POPUP_FILL_OBJ_TILES_VRAM | `lit_card_list_popup_fill_obj_tiles_vram_9a4c` | Tiles 0x398..0x39b: four copies of the tile 0x395 column. |
| `08109a70` | `0x0202f3c0` | REF | gCardListView | `lit_gcardlistview_9a70` | r8: grid open bit 3 of +0x1e; frame +0x38, col/row +0x40/+0x42, caption X/Y offsets +0x4a/+0x4c. |
| `08109a94` | `0x02000000` | REF | EWRAM_BASE | `lit_ewram_base_9a94` | Record table selection: EWRAM base of gSettings. |
| `08109a98` | `0x00006c2c` | EQ | GSETTINGS_OFFSET | `lit_gsettings_offset_9a98` | Record table selection: gSettings bits 2:0 = language (0 Japanese). |
| `08109a9c` | `0x09e60cc8` | REF | card_list_option_grid_frames_ja | `lit_card_list_option_grid_frames_ja_9a9c` | Japanese: record +0x38; +2 caption side, +0x10 cell game string IDs. |
| `08109ad4` | `0x09e60e44` | REF | card_list_option_grid_frames_intl | `lit_card_list_option_grid_frames_intl_9ad4` | Other languages: record +0x38. |
| `08109b1c` | `0x0600e800` | KEEP | pin `BG_SCREENBLOCK_29_BASE` | `lit_bg_screenblock_29_base_9b1c` | BG1 tilemap of the grid: clear right of the frame on rows < 2 * rows + 2, whole rows below. |
| `08109ba0` | `0x06009800` | EQ | CARD_LIST_MESSAGE_TEXT_TILES_VRAM | `lit_card_list_message_text_tiles_vram_9ba0` | BG tiles 0xc0..0xe7: clear 0x800 bytes before rendering the caption. |
| `08109ba4` | `0x02006ed0` | REF | gFontJpCtx | `lit_gfontjpctx_9ba4` | Clear selector bit 1 of byte +8 after setup_line_buf_pos_and_font(0x14, 2). |
| `08109ba8` | `0x08000f40` | REF | game_str_pointer_table | `lit_game_str_pointer_table_9ba8` | Caption string of cell row * cols + col: six language offsets per row of game_str_id_to_row. |
| `08109bac` | `0x02000000` | REF | EWRAM_BASE | `lit_ewram_base_9bac` | Caption string of cell row * cols + col: EWRAM base of gSettings. |
| `08109bb0` | `0x00006c2c` | EQ | GSETTINGS_OFFSET | `lit_gsettings_offset_9bb0` | Caption string of cell row * cols + col: gSettings bits 2:0 select the language column. |
| `08109bb4` | `0x09db9c10` | REF | game_str_ja | `lit_game_str_ja_9bb4` | Caption string of cell row * cols + col: base added to the selected string offset. |
| `08109d4c` | `0x0600e800` | KEEP | pin `BG_SCREENBLOCK_29_BASE` | `lit_bg_screenblock_29_base_9d4c` | Caption tilemap entries 0xc0 + 20 * line + i (2 lines of 20) at the caption side. |
| `08109d50` | `0xffff9000` | EQ | CARD_LIST_TILEMAP_PAL9 | `lit_card_list_tilemap_pal9_9d50` | OR into each caption tilemap entry: palette 9. |
| `08109dcc` | `0x02000000` | REF | EWRAM_BASE | `lit_ewram_base_9dcc` | Side 2 (left): EWRAM base of gSettings. |
| `08109dd0` | `0x00006c2c` | EQ | GSETTINGS_OFFSET | `lit_gsettings_offset_9dd0` | Side 2: language not 0 moves the right-aligned text X = 0xa0 - w one pixel left. |
| `08109e04` | `0x06009800` | EQ | CARD_LIST_MESSAGE_TEXT_TILES_VRAM | `lit_card_list_message_text_tiles_vram_9e04` | commit_font_tiles_to_vram destination (tile 0xc0). |
| `08109e24` | `0x0202f3c0` | REF | gCardListView | `lit_gcardlistview_9e24` | r5: grid open bit 3 of +0x1e; frame +0x38, col/row +0x40/+0x42, grid X/Y +0x34/+0x36, offsets +0x4a/+0x4c. |
| `08109e48` | `0x02000000` | REF | EWRAM_BASE | `lit_ewram_base_9e48` | Record table selection: EWRAM base of gSettings. |
| `08109e4c` | `0x00006c2c` | EQ | GSETTINGS_OFFSET | `lit_gsettings_offset_9e4c` | Record table selection: gSettings bits 2:0 = language (0 Japanese). |
| `08109e50` | `0x09e60cc8` | REF | card_list_option_grid_frames_ja | `lit_card_list_option_grid_frames_ja_9e50` | Japanese: record +0x38; +2 caption side, +6/+7 cols/rows, +0x10 game string IDs. |
| `08109e7c` | `0x09e60e44` | REF | card_list_option_grid_frames_intl | `lit_card_list_option_grid_frames_intl_9e7c` | Other languages: record +0x38. |
| `08109edc` | `0x08000f40` | REF | game_str_pointer_table | `lit_game_str_pointer_table_9edc` | Caption string (width w = 5 * min(strlen, 32)): six language offsets per row of game_str_id_to_row. |
| `08109ee0` | `0x02000000` | REF | EWRAM_BASE | `lit_ewram_base_9ee0` | Caption string (width w = 5 * min(strlen, 32)): EWRAM base of gSettings. |
| `08109ee4` | `0x00006c2c` | EQ | GSETTINGS_OFFSET | `lit_gsettings_offset_9ee4` | Caption string (width w = 5 * min(strlen, 32)): gSettings bits 2:0 select the language column. |
| `08109ee8` | `0x09db9c10` | REF | game_str_ja | `lit_game_str_ja_9ee8` | Caption string (width w = 5 * min(strlen, 32)): base added to the selected string offset. |
| `08109f94` | `0x0000ffe7` | EQ | CARD_LIST_OPTION_GRID_CAPTION_ABOVE_DY | `lit_card_list_option_grid_caption_above_dy_9f94` | Side 0 (above): frame Y offset -25; X offset col * 16. |
| `08109fc4` | `0xfffc0000` | EQ | CARD_LIST_OPTION_GRID_CAPTION_SIDE_DY | `lit_card_list_option_grid_caption_side_dy_9fc4` | Side 2 (left): Y offset (row << 20) - 4 << 16 = row * 16 - 4; X offset -(w + 15). |
| `0810a044` | `0xfffc0000` | EQ | CARD_LIST_OPTION_GRID_CAPTION_SIDE_DY | `lit_card_list_option_grid_caption_side_dy_a044` | Side 3 (right): Y offset row * 16 - 4; X offset cols * 16. |
| `0810a094` | `0x000001fd` | EQ | CARD_LIST_OPTION_GRID_CAPTION_X_1FC_SUBST | `lit_card_list_option_grid_caption_x_1fc_subst_a094` | Left cap X 0x1fc (after the +0x200 wrap) is written as 0x1fd. |
| `0810a098` | `0x00008040` | EQ | OBJ_SHAPE_SIZE_VERTICAL_8X32 | `lit_obj_shape_size_vertical_8x32_a098` | Flags of the left and right caps (8x32). |
| `0810a09c` | `0x00009b94` | EQ | CARD_LIST_SORT_POPUP_LEFT_OAM_TILE | `lit_card_list_sort_popup_left_oam_tile_a09c` | Left cap tile 0x394 palette 9 priority 2 at (X, Y). |
| `0810a0a0` | `0x00009b96` | EQ | CARD_LIST_SORT_POPUP_RIGHT_OAM_TILE | `lit_card_list_sort_popup_right_oam_tile_a0a0` | Right cap tile 0x396 at (X + w + 8, Y). |
| `0810a0b8` | `0x00008040` | EQ | OBJ_SHAPE_SIZE_VERTICAL_8X32 | `lit_obj_shape_size_vertical_8x32_a0b8` | Fill run flags: 8 px 0x8040, 16 px 0x8080, 32 px 0x80. |
| `0810a0e4` | `0x00009b98` | EQ | CARD_LIST_SORT_POPUP_FILL_OAM_TILE | `lit_card_list_sort_popup_fill_oam_tile_a0e4` | Fill tile 0x398 for each 8/16/32 px run from X + 8; the last run ends at X + w + 8. |
| `0810a0f8` | `0x09e56cf4` | REF | decimal_format_str | `lit_decimal_format_str_a0f8` | Format "%d" for expand_format_decimal_to_buf (language picks fullwidth or ASCII digits). |
| `0810a18c` | `0x09e61164` | REF | sjis_fullwidth_digits_ptr | `lit_sjis_fullwidth_digits_ptr_a18c` | Pointer to the 11 Shift-JIS characters 0..9 and minus (entry 10, +0x14). |
| `0810a1b0` | `0x09e61158` | REF | latin1_fullwidth_sjis_map_ptr | `lit_latin1_fullwidth_sjis_map_ptr_a1b0` | Pointer to 256 Shift-JIS codes indexed by a byte character (<= 0xff). |
| `0810a1f4` | `0x09e6115c` | REF | card_name_initial_fold_table | `lit_card_name_initial_fold_table_a1f4` | r7: +0 sorted key string (count = strlen / 2), +4 folded characters. |
| `0810a1f8` | `0x0810a20d` | KEEP | pin `compare_sjis_code_halfwords+1` | `lit_compare_sjis_code_halfwords_fn_a1f8` | Comparator of bsearch_index_by_callback (Thumb). |
| `0810a318` | `0x0202f3c0` | REF | gCardListView | `lit_gcardlistview_a318` | r8: +0x1f bits 1 (panel) and 2 (level), +0x1e bit 6, X/Y +0x34/+0x36 + offsets +0x4a/+0x4c, card +0x50. |
| `0810a31c` | `0x0202f414` | KEEP | pin `gCardListView+0x54` | `lit_gcardlistview_panel_width_a31c` | gCardListView+0x54: name field width in 5 px units; level sprites at X + 5 * width + 2. |
| `0810a320` | `0x098169b8` | REF | card_stats_table | `lit_card_stats_table_a320` | Halfword 5 of the 11-halfword record of card +0x50: level L. |
| `0810a324` | `0x000097c7` | EQ | CARD_LIST_SORT_POPUP_LEVEL_OAM_TILE | `lit_card_list_sort_popup_level_oam_tile_a324` | Level mark tile 0x3c7 at (X, Y + 1); digit tile 0x360 + L at (X, X - 1 for L > 9; Y + 6). |
| `0810a3a0` | `0xffff8400` | EQ | CARD_LIST_OAM_PAL8_PRIO1 | `lit_card_list_oam_pal8_prio1_a3a0` | OR into the level digit tile 0x360 + L: palette 8 priority 1. |
| `0810a41c` | `0x0202f414` | KEEP | pin `gCardListView+0x54` | `lit_gcardlistview_panel_width_a41c` | Icon i at X + 5 * width + 3 + 14 * i (+0x16 with +0x1f bit 2, -8 unless gCardListState+0x16 & 5 == 5). |
| `0810a420` | `0x0202a4d0` | REF | gCardListState | `lit_gcardliststate_a420` | Byte +0x16: icon X moves 8 px left unless bits 0 and 2 are both set. |
| `0810a4f4` | `0x0202f414` | KEEP | pin `gCardListView+0x54` | `lit_gcardlistview_panel_width_a4f4` | Name scroll when +0x52 > width: d = (+0x52 - width) * 10; timer +0x58 wraps at d + 0xb4. |

跳表 35 项（不建槽，逐项 pin 到 ANALYSIS 标签）：`081097a0`×13 → `switchD_08109798__caseD_0..c`；`08109864`×11 → `switchD_0810985c__caseD_2,3,4,5,6,7,8,9,6,7,8`；`08109938`×11 → `switchD_08109930__caseD_2,3,4,5,6,7,8,9,6,7,8`。

## 函数改名 (FUNC_RENAME，12) 与新建函数 (1)

| 地址 | 旧名 | 新名 | indeg | 理由 |
|---|---|---|---:|---|
| `08109608` | compute_card_slot_size_bounds | place_card_list_option_grid_at_xy | 4 | 以 x/y 与记录 +8/+9/+6/+7 定位并夹紧格框、写 +0x34/+0x36、摆光标；与 card slot 无关（`08109656..081096c8`） |
| `081096d4` | compute_card_slot_display_offset | select_card_list_option_grid_cell_by_value | 2 | 把光标移到首个值 = r0 的格（写 +0x40/+0x42，`08109720..0810972c`） |
| `08109788` | resolve_card_frame_palette_by_type | get_card_list_icon_sheet_item_ptr | 11 | 返回图标 sheet s 第 i 项（0x100 B 图块）地址，非调色板（`0810983a`） |
| `08109848` | resolve_card_gfx_row_by_type | map_value_to_card_list_icon_item | 16 | 按 sheet 号查 (值, 项) 对表，值 → 项 |
| `0810991c` | find_card_in_type_table_by_mode | map_card_list_icon_item_to_value | 9 | 同表逆向，项 → 值 |
| `081099f0` | copy_card_frame_tile_rows_to_vram | build_card_list_popup_frame_obj_tiles | 1 | 在 OBJ tile 0x394..0x39b 生成浮窗左端/右端/填充 tile；非卡框 |
| `08109a50` | render_card_jp_text_to_vram | draw_card_list_option_grid_caption | 1 | 在 BG1 按记录 +2 方位画当前格的说明串；各语言均执行 |
| `08109e08` | render_card_stats_text_full | draw_card_list_option_grid_caption_frame | 1 | 画说明串外框的 OBJ（左右端 8x32 + 填充段） |
| `0810a0e8` | format_decimal_with_sign_pos | format_decimal_with_percent_d | 3 | `expand_format_decimal_to_buf(r0, "%d", r1)`，与符号无关 |
| `0810a0fc` | format_decimal_with_sign_neg | format_signed_decimal_fullwidth_sjis | 3 | 有符号值 → 全角 Shift-JIS 数字串（负号在前），正负数均处理 |
| `0810a190` | lookup_sjis_font_index_by_char | map_card_name_initial_to_sjis | 1 | 卡名首字符折叠为排序键浮窗显示的 Shift-JIS 字符，非字体下标 |
| `0810a22c` | render_card_name_panel | tick_card_stats_panel_sprites | 1 | 卡片属性面板（+0x1f bit 1）逐帧精灵与卡名滚动计时，卡名只是其中一项；与 Seg-4 `render_card_stats_panel` 配套 |
| `0810a20c` | （无函数） | compare_sjis_code_halfwords（create_functions） | 1 (指针) | `bsearch_index_by_callback` 比较函数：swap16(*r0) − swap16(*r1) |

所有新名在 asm/data/constants/include/naming CSV 中整词 0 出现；旧名在 asm 中无 GAS 后缀副本（plan.py 断言）。asm/rom.s 中按名引用旧名的只有注释（`resolve_card_gfx_row_by_type` ×3、`resolve_card_frame_palette_by_type` ×2），由 carve.py 改写。

## PLATE（13，全 ASCII）

- `08109608` place_card_list_option_grid_at_xy: Place the option grid at x = r0, y = r1. With gCardListView+0x1e bit 3 set: R = card_list_option_grid_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_option_grid_frames_intl entry gCardListView+0x38; x -= R+8 * 16 and y -= R+9 * 16 (anchor col/row), then x below 4 becomes 4, else x is capped at 0xec - R+6 * 16 (cols); y below 4 becomes 4, else y is capped at 0x9c - R+7 * 16 (rows). Store x at +0x34 and y at +0x36 (unchanged values when bit 3 is clear). With bit 3 set call set_card_list_cursor_sprite_xy(0, x + col * 16 + 8, y + row * 16 + 8), col +0x40, row +0x42. Return 1. Called by open_card_list_option_grid_for_page after open_card_list_option_grid.
- `081096d4` select_card_list_option_grid_cell_by_value: Move the option grid cursor to the first cell holding value v (r0). Return 0 when gCardListView+0x1e bit 3 is clear. R = card_list_option_grid_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_option_grid_frames_intl entry gCardListView+0x38; scan rows 0..R+7 - 1 and cols 0..R+6 - 1; when R+0xc[row * R+6 + col] equals v set col +0x40 and row +0x42 and return 1. Return 0 when no cell matches. Called by open_card_list_option_grid (its r1 when not negative) and open_card_list_option_grid_for_page (map_value_to_card_list_icon_item(2 or 3, list field) as v).
- `08109788` get_card_list_icon_sheet_item_ptr: Return the address of item i (r1) of icon sheet s (r0): sheet base + i * 0x100 (one 16x16 8bpp icon, 4x2 tiles). s 0..12 through a 13-entry jump table: card_list_icon_sheet_0, card_list_icon_sheet_1, card_list_sort_key_icon_sheet, card_list_icon_sheet_3, card_list_icon_sheet_4, card_list_icon_sheet_5, card_attribute_icon_sheet, card_race_icon_sheet, card_spell_trap_icon_sheet, card_status_sprite_sheet, card_attribute_icon_sheet_alt, card_race_icon_sheet_alt, card_spell_trap_icon_sheet_alt. s above 12 (unsigned compare) returns 0. Option grid record +0 and the sort key popup select the sheet.
- `08109848` map_value_to_card_list_icon_item: Map value v (r1) to an item of icon sheet s (r0, 2..12). s - 2 through an 11-entry jump table selects a table of (value, item) s16 pairs and its count: 2 card_list_sort_key_icon_map (11), 3 card_list_icon_map_3 (5), 4 card_list_icon_map_4 (9), 5 card_list_icon_map_5 (4), 6 and 10 card_attribute_icon_map (10), 7 and 11 card_race_icon_map (22), 8 and 12 card_spell_trap_icon_map (8), 9 card_status_icon_map (33). Return the item of the first pair whose value equals v; return -1 when none matches or s - 2 is above 10 (unsigned). The counts equal the item counts of the sheets read by get_card_list_icon_sheet_item_ptr.
- `0810991c` map_card_list_icon_item_to_value: Inverse of map_value_to_card_list_icon_item: map item k (r1) of icon sheet s (r0, 2..12) back to its value. Same 11-entry jump table and pair tables (card_list_sort_key_icon_map .. card_status_icon_map, sheets 10..12 share 6..8). Return the value of the first pair whose item equals k; return -1 when none matches or s - 2 is above 10 (unsigned). Used on option grid answers (cell values are items).
- `081099f0` build_card_list_popup_frame_obj_tiles: Build the popup frame OBJ tiles. tile_2d_row_copy with a null source clears 4 x 4 tiles at CARD_LIST_POPUP_FRAME_OBJ_TILES_VRAM (OBJ tile 0x394, rows 0x400 bytes apart), then copies the 3 x 3 tiles of card_list_window_frame_tiles there. For columns i 0..3, copy_bytes_by_halfword copies the 0x20-byte tiles of the CARD_LIST_POPUP_FRAME_EDGE_OBJ_TILES_VRAM column (tile 0x395, rows 0..3) to CARD_LIST_POPUP_FILL_OBJ_TILES_VRAM + i * 0x20 (tiles 0x398..0x39b). Tiles 0x394, 0x396 and 0x398 are the caps and fill of draw_card_list_option_grid_caption_frame. Return 1. Called by open_card_list_option_grid.
- `08109a50` draw_card_list_option_grid_caption: Draw the caption of the current option grid cell on BG1. Return 0 when gCardListView+0x1e bit 3 is clear. R = card_list_option_grid_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_option_grid_frames_intl entry gCardListView+0x38; side p = R+2 (0 above, 1 below, 2 left, 3 right; 4 means 2 when col +0x40 is 0, else 3). Clear the BG1 tilemap BG_SCREENBLOCK_29_BASE outside the grid frame (rows 0 .. 2 * rows + 1 from column 2 * cols + 2 to 31, rows 2 * rows + 2 .. 31 fully), clear 0x800 bytes of CARD_LIST_MESSAGE_TEXT_TILES_VRAM, setup_line_buf_pos_and_font(0x14, 2), clear gFontJpCtx+8 bit 1. String id = R+0x10[row * cols + col] (row +0x42); a negative id returns 1 with nothing drawn; else the string game_str_ja + game_str_pointer_table[game_str_id_to_row(id) * 6 + language]. w = 5 * min(strlen, 32); +0x4a = +0x4c = 0; sides 0/1 set +0x4a = -w / 2, moved so the caption spans X 5..0xe7 around column x = +0x34 + (2 * col + 1) * 8. Write 2 lines of 20 tilemap entries 0xc0 + 20 * line + i | CARD_LIST_TILEMAP_PAL9: side 0 rows 30..31 (above), side 1 rows 2 * rows + 2.., both from column 2 * col + 2; side 2 rows 2 * row + 1.., columns 12..31 (left of the grid after the 32-column wrap); side 3 same rows from column 2 * cols + 2; +0x4a / 8 and +0x4c / 8 shift the entries. Text position: side 0 x = +0x4a mod 8, y 6; side 1 x = +0x4a mod 8, y 0; side 2 x = 0xa0 - w (one less for language not 0), y 3; side 3 x 0, y 3. text_render_wrapper(x, y, 7, string), commit_font_tiles_to_vram(CARD_LIST_MESSAGE_TEXT_TILES_VRAM, 0). Return 1. Called by handle_card_list_option_grid_input while gCardListView+0x1e bit 6 is set (set by open_card_list_option_grid and by each cursor move), which then clears the bit.
- `08109e08` draw_card_list_option_grid_caption_frame: Draw the OBJ frame of the option grid caption. Return 0 when gCardListView+0x1e bit 3 is clear. R = card_list_option_grid_frames_ja (Japanese, gSettings bits 2:0 zero) or card_list_option_grid_frames_intl entry gCardListView+0x38; side p from R+2 as in draw_card_list_option_grid_caption; a negative caption string id returns 1. w = 5 * min(strlen, 32); split (w + 7) / 8 tiles into runs of 4, 2 or 1 tiles (at most 16). Offsets: side 0 (col * 16, CARD_LIST_OPTION_GRID_CAPTION_ABOVE_DY), side 1 (col * 16, rows * 16 + 1), side 2 (-(w + 15), row * 16 - 4), side 3 (cols * 16, row * 16 - 4). X = +0x34 + +0x4a + dx, Y = +0x36 + +0x4c + dy, negatives wrapped by 0x200 / 0x100, X 0x1fc written as CARD_LIST_OPTION_GRID_CAPTION_X_1FC_SUBST. dispatch_oam_write_by_mode: CARD_LIST_SORT_POPUP_LEFT_OAM_TILE at (X, Y) and CARD_LIST_SORT_POPUP_RIGHT_OAM_TILE at (X + w + 8, Y) as OBJ_SHAPE_SIZE_VERTICAL_8X32, then CARD_LIST_SORT_POPUP_FILL_OAM_TILE runs from X + 8 (8, 16 or 32 px wide), the last one ending at X + w + 8. Return 1. Called by handle_card_list_option_grid_input each frame while gCardListView+0x1e bit 5 (answer taken) is clear.
- `0810a0e8` format_decimal_with_percent_d: Format r1 into the buffer r0 with expand_format_decimal_to_buf(r0, decimal_format_str, r1) (language 0 gives Shift-JIS fullwidth digits, others ASCII). Return 1. Called by draw_card_list_message_frame and render_deck_count_diff_label for languages other than Japanese (or the non-Japanese font).
- `0810a0fc` format_signed_decimal_fullwidth_sjis: Format the signed value r1 into the buffer r0 as Shift-JIS fullwidth characters. Split |r1| into decimal digits with __modsi3 / __divsi3 (at most 16). A negative value first writes the minus (entry 10 of the 11 characters at sjis_fullwidth_digits_ptr); then the digits from the most significant, two bytes each, and a 0 byte. Return 1. Called by draw_card_list_message_frame and render_deck_count_diff_label on the Japanese path.
- `0810a190` map_card_name_initial_to_sjis: Fold the initial character c (r0, u16) of a card name to the character shown by the sort key popup. c <= 0xff: entry c of the 256 Shift-JIS codes at latin1_fullwidth_sjis_map_ptr (ASCII and Latin-1 to fullwidth, accented letters to their base letter). Otherwise bsearch_index_by_callback(&c in byte order, card_name_initial_fold_table+0 keys, strlen / 2, 2, compare_sjis_code_halfwords); an index below the count returns the entry of the folded characters at +4 (small, voiced and semi-voiced kana to the plain hiragana, katakana to hiragana, fullwidth 1..3 and D, K, T, U to fixed hiragana), else c itself. Table entries are stored high byte first and byte-swapped on return. Called by render_card_list_sort_key_popup_initial.
- `0810a20c` compare_sjis_code_halfwords: bsearch_index_by_callback comparator: return swap16(*r0) - swap16(*r1), the difference of two Shift-JIS codes stored high byte first. Used by map_card_name_initial_to_sjis.
- `0810a22c` tick_card_stats_panel_sprites: Per-frame sprites of the card stats panel; return 1. Nothing when gCardListView+0x1f bit 1 is clear. +0x1e bit 6 set: render_card_name_text_to_vram and clear it. render_card_type_icon_oam. With +0x1f bit 2 (level): X = +0x34 + +0x4a + 5 * gCardListView+0x54 + 2, Y = +0x36 + +0x4c (wrapped); L = halfword 5 of the card_stats_table record of card +0x50; CARD_LIST_SORT_POPUP_LEVEL_OAM_TILE at (X, Y + 1), tile 0x360 + L | CARD_LIST_OAM_PAL8_PRIO1 at (X, X - 1 for L > 9; Y + 6); bytes +0x5a..+0x5d and +0x5e..+0x61 not negative give digit tiles 0x3a0 + d (line 0) and 0x380 + d (line 1) at (X + 6 + 4 * i, Y + 6 * line). Then +0x4e icons i: 8bpp 16x16 tile ((i / 8) * 64 + (i % 8) * 4 + 0x80) / 2, priority 1, at (+0x34 + +0x4a + 5 * width + 3 + 14 * i (+0x16 with bit 2, -8 unless gCardListState+0x16 & 5 is 5), +0x36 + +0x4c - 1). Name scroll when +0x52 exceeds the width: d = (+0x52 - width) * 10, timer +0x58 counts up and wraps to 0 at d + 0xb4; timer <= 0x3c gives scroll +0x56 = 0, up to d + 0x3c gives (timer - 0x3c) / 2. Called by render_card_list_frame_tail when +0x1f bit 1 is set.

## 注释同步 (Rule 1)

comment_tokens = 5 组短语对（先执行）+ 12 组旧名 → 新名：

1. `08107788` EOL：`Kind 4 digits: language 0 uses format_decimal_with_sign_neg, others the _pos variant.` → `… uses format_signed_decimal_fullwidth_sjis, others format_decimal_with_percent_d.`（“_pos variant” 在改名后失去指代）。
2. `0810823c` plate：`lookup_sjis_font_index_by_char gives the glyph code g` → `map_card_name_initial_to_sjis folds it to the shown Shift-JIS character g`（返回值为字符码而非字形码）。
3. `0810903c`、`08109300` plate（Seg-2 记录格式，各 1 处）：`+0 icon group, … +6 cols, +7 rows, +0xa/+0xb initial col/row` → 补 `+0 icon sheet, +2 caption side, … +8/+9 anchor col/row`。
4. `080ff56c` plate：`then place it with compute_card_slot_size_bounds` → `… place_card_list_option_grid_at_xy`。
5. `08109300` plate：`r1 >= 0 calls compute_card_slot_display_offset` → `… select_card_list_option_grid_cell_by_value(r1)`。

其余由旧名令牌直接替换，替换后句意逐条核对成立：`080ffe38`（`map_card_list_icon_item_to_value(2, 10)`）、`08100238`（行来自 `map_value_to_card_list_icon_item` 类型 6/7）、`08100d70`（`format_signed_decimal_fullwidth_sjis (Japanese) or format_decimal_with_percent_d`）、`081014fc`、`08107198`、`08107ec4`、`0810903c`（`bit 6 runs draw_card_list_option_grid_caption …; then draw_card_list_option_grid_caption_frame`）及 EOL `08100558/560/5c4/5cc`、`08108108/813c/8170`。`0810a0e8`/`0810a0fc` 的旧 plate 先被令牌替换、后被本段新 plate 覆盖。

## carve 计划 (R7)

`output/ghidra-runs/F23-Seg-3/carve.py`（幂等；临时副本测试：首次 `carved: grid record comments, icon maps + pointers, icon sheet labels, sheet comment, sjis tables`，再次 `already carved`；副本汇编链接 SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，与原 ROM 一致；diff 见 `carve-test.diff`，LF/UTF-8 保持）。carve 不引用任何函数名，可在投影前后任意时点运行。

1. 图标 sheet：在 9 个 `case_*.bin` `.incbin` 行前插入标签；块头 14 行旧注释（含无依据的“心形 HP”“棕印章”等）改为 3 行事实说明；已有 3 个标签行注释与模块图 L986 的 `FUN_08109788` 改为新函数名。新标签行注释附图像可核对的外观（sheet 0/1/3/4/10，取自 `graphics/images/ui-misc/switch_sheets/case_*.png`，不含用途推断）。
2. `.incbin 0x1E52808, 0x5FCC` → `.incbin 0x1E52808, 0x4020` + `latin1_fullwidth_sjis_map`（256 码）+ `.zero 4` + `card_name_initial_fold_chars`（176 码）+ `.zero 4` + `card_name_initial_fold_keys`（176 码 + `.byte 0`）+ `.zero 3` + `decimal_format_str`（`.asciz "%d"` + `.zero 1`）+ `sjis_fullwidth_digits`（11 码）+ `.incbin 0x1E56D0E, 0x1AC6`。字符码以 `.byte` 高字节在前写出，可解码行附中文注释。折叠结果注释写明“小写/浊音/半浊音假名折为清音平假名，片假名折为对应平假名”。断言：键串升序、各填充为 0、数字串 = `０１２３４５６７８９－`。
3. `.incbin 0x1E60FC0, 0x1CC` → 8 张对表（`.hword 值, 项`，条数 11/5/9/4/10/22/8/33）+ `latin1_fullwidth_sjis_map_ptr` / `card_name_initial_fold_table`（2 word）/ `sjis_fullwidth_digits_ptr` 的 `.word <label>`（各与 ROM 值断言相等）+ `.incbin 0x1E61168, 0x24`；字节总数断言 0x1CC。
4. Seg-2 生成的选项格框记录注释（2 组）：`+0 图标组…、+2 半字` → `+0 图标 sheet…、+2 说明框方位…`，`+8..+9` → `+8/+9 定位锚格列/行`。

## §5.1 登记 (Rule 3)

| 所属段 | 范围（右端不含） | 字节 | 引用证据 |
|---|---|---:|---|
| F23-Seg-3 | `0x0810a224..0x0810a22c` | 8 | `ref_scan.py --expect-zero` 为 ZERO；全 ROM 2 字节对齐 word（原值与 +1）、Thumb BL、附近 B/Bcond、按名引用均为零。两个 `movs r0,#1; bx lr` 返回桩。 |
| F23-Seg-3 | `0x0810a526..0x0810a52c` | 6 | 同上检查均为零。2 B 对齐填充 + `movs r0,#1; bx lr` 返回桩。 |

## 新增 constants / 全局

6 个 equate（见上表，`constants/card_list.inc`）；无新 RAM 全局（0x0202f414 以 `gCardListView+0x54` 表达）。

## 待办登记（交 driver 写入 backlog）

- F23-Seg-4 `copy_card_icon_tiles_to_vram`（0x0810a8e4）与本段 `build_card_list_popup_frame_obj_tiles` 指令相同（同样生成 OBJ tile 0x394..0x39b 的浮窗框），其名称中的 card icon 与代码不符；池槽可复用本段三个 `CARD_LIST_POPUP_*_OBJ_TILES_VRAM`。
- F23-Seg-4 `render_card_type_icon_oam`、`render_card_name_text_to_vram`、`render_card_stats_panel`：gCardListView+0x4e（图标数）、+0x52（卡名宽）、+0x54（显示宽，5 px 单位）、+0x56（滚动量）、+0x58（滚动计时）的写入方在该段，宜在该段确认后为 gCardListView 字段补充说明。
- 图标 sheet 0/1/3/4/5 与对表 3/4/5 的内容语义（对应选项格框 0..9、0xc、0xd、0xe 所选的列表属性）留待读取 F22 选项格框答案分派（`card_list_option_grid_case_*`）时按字段确定后改名。

## Mode A 修订（F23-Seg-3.review.md NEEDS_FIX 2 项）

- #1 `0810a190` plate 括号改为 `(small, voiced and semi-voiced kana to the plain hiragana, katakana to hiragana, fullwidth 1..3 and D, K, T, U to fixed hiragana)`；carve.py 折叠结果注释补“片假名折为对应平假名”；关键结构证据补 ア→あ、ヴ→ふ。
- #2 `08109a50` plate 清屏描述改为 `(rows 0 .. 2 * rows + 1 from column 2 * cols + 2 to 31, rows 2 * rows + 2 .. 31 fully)`（08109af0..08109b2e）。
- 非阻塞建议：采纳，新 sheet 标签注释附外观描述。carve.py 临时副本重测：首次 carved、再次 already carved，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
- 复审 #3/#4：carve.py `LOOK["0"]`、`LOOK["4"]` 按复审给定文字订正（sheet 0 下标 2 为 S 形花纹图案；sheet 4 外框同为暗红、卡面颜色不同）；临时副本重测首次 carved、再次 already carved，SHA1 不变。

## 求助

无。
