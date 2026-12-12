# F22-Seg-2 独立评审

基线 `b07c01d9`。评审对象：[提案](F22-Seg-2.proposal.md)（SHA256 `6880f25ae1df81c134d20cb53586751e7bff53d9bbd99a5ecac2cf05b672b702`），以及落地时使用的 `output/ghidra-runs/F22-Seg-2/plan.json`（SHA256 `b35762a0f4c8e5385e7b3e61227821e4bf7378e85c46e7ae017ae8b45966e64e`）。提案非空，不含 `[降级]/[跳过]/[待补全]`，P0 通过。核对依据为 `roms/2343.gba`、`native-before.json`（79 个数据项、21 个函数、32 个目标）、`all-equates.json`（3,245 项）、`check.log`，以及 `asm/22_cardlist_scene.s:3047..4997` 的段内源码。段范围 `[080ff430,08100238)`，3,592 B。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md:34` 路线图第 2 段为 `0x080ff430..0x08100238`，和提案一致。起点紧接 Seg-1（`:33`）的终点，终点 `08100238` 是 `render_card_list_entry_row` 的入口（`asm/22:4998`），也就是 Seg-3 的起点。段内有 21 个函数入口，从 `return_one_scene_card_list` 到 `write_card_list_slot_tiles_to_vram`，与原生库存的 21 个函数一一对应。|
|C2 原始块归属|✅|段内源码中 `ROM_INCBIN`/`.byte` 数为 0，`.zero 0x2` 共 16 处，与 §一 一致。|
|C3 全 ROM 引用|✅|本段不新增 §5.1。提案称 `select_card_at_scroll_position`（080ff980）没有入边。复核结果：`ref_scan.py scan --block 0x080ff980:0x40` 为 ZERO 1，退出码 0；全 ROM 中原值 `080ff980` 和奇值 `080ff981` 都出现 0 次；对 `0x08000000..0x09000000` 解码 BL，没有一条以它为目标；原生 `incoming=[]`。三条独立路径都证实 0 引用，函数保留为已解码，plate 也写明了这一点。|
|C4 字值|✅|按 plan.json 逐个读取 62 个池槽的 ROM 小端 4 字节，全部与 `value` 相符，也与 `native-before.json` 中的 `word` 相符。79 个 word 由 62 个池槽和 17 个跳表项组成。跳表项分别是 `080ff764` 起的 6 项和 `080ff850` 起的 11 项，不属于 slots，由 pins 处理（见 C10）。提案 §四 的 62 行与 plan.json 的地址、原值、类型、符号、槽名和 EOL 逐字段一致。|
|C5 常量复用|✅|`GSETTINGS_OFFSET` 在 Ghidra 中是真实 equate，值为 0x6c2c，复用正确。16 个新常量中，15 个在 Ghidra equate 和 `constants/*.inc` 中都没有同值的同域名字。`0x4ccc` 只与 `CARD_DESCRIPTION_WIN0H_BOUNDS` 同值，但那个名字属于寄存器值域，不能复用。`0xffff` 的同值名都属于其他语义，提案已说明另建的理由。另外，这些常量与 Seg-1 的 `CARD_LIST_DECK_COUNT_OFFSET`（0x1a16，即 0x1a14 表第 1 项）同属一个体系，彼此一致。9 个 `existing` 都是 `native-before.json` targets 中 `USER_DEFINED` 的标签，值也相符，没有出现 Seg-1 那种把标签当成 equate 的问题。|
|C6 命名|✅|62 个槽名和 2 个目标标签都符合规则。`gCardListFontBuf` 采用 EWRAM 全局命名约定。16 个新函数名都符合 `^[a-z][a-z0-9_]+$`，且互不重复。这些名字和 16 个新常量名在 `asm/*.s`、`data/*.s`、`constants/*.inc`、`include/*.inc` 和 Ghidra equate 中都没有冲突（整词检索结果为 0）。|
|C7 引用接通|✅|51 个 REF 槽都能解析：要么指向 `existing` 中的 USER 标签，要么指向 `target_labels`（`0202f440`→`gCardListFontBuf`，原名为动态的 `DAT_0202f440`；`09e5fda0`→`card_list_bg3_panels`，原名为 `DWORD_09e5fda0`）。`gCardListFontBuf` 需要在 `constants/ewram.inc` 中新增 `.equ`，提案已写明。`card_list_bg3_panels` 由 `rom.s` 切出后定义。|
|C8 现名随动|❌|21 份 plate 和 62 条 EOL 都不含 `FUN_/DAT_/DWORD_/PTR_/LAB_`，也不含 16 个旧名。我对 `asm/*.s` 的全部注释和 `doc/dev/eval/*.plate.txt` 按整词检索旧名，注释中共 13 处 plate 命中：段内 10 处，段外 `080fe308`（`asm/22:763`）、`08102828`（`:10048`）和 `08106b94`（`:19028`）。这与 `check.log` 列出的 13 个地址相同，也没有带 `__addr` 后缀的变体。问题在于术语前后不一：§二 和 `08100048`/`080fffc4` 的 plate 都把 `gCardListState+4` 称为当前区段（section），但 `080ff9e0` 的 plate 和槽 `080ffa30` 的 EOL 写成 "entry +4"；槽 `080ff9dc` 的 EOL 写的是 "cursor entry"，而 `+0x12` 缓存的其实是区段号。见修改项 2。|
|C9 ASCII|✅|21 份 plate 和 62 条 EOL 全部为 ASCII。plan.py 第 141–142 行也对两者做了 `encode("ascii")` 断言。|
|C10 表与指针|✅|两张跳表都由 `mov pc,r0`（`.hword 0x4687`，位于 080ff75e/080ff842）使用，表项是偶址，不加 +1。22 个 pin 都按 ROM 原值核对过：`080fff7c`=0202f438=`gCardListView+0x78`；`081001dc`=0600f800 和 `08100234`=06008000 对应现有 USER 标签；两个基址槽分别为 080ff764/080ff850；17 个表项依次对应 `switchD_080ff75e__caseD_0..5`（080ff77c..080ff790）和 `switchD_080ff842__caseD_0..a`（080ff87c..080ff8a4）。逐个在源码中定位标签地址，19 个 switch 标签名都存在，且地址与 ROM 值完全一致。`asm/17:19364` 等处已有 `.word switchD_…__caseD_N` 的写法，可作先例。|
|C11 函数语义|❌|16 个改名都与代码相符（逐函数核对见下文）。问题出在保留的原名：提案 §三 自己认定 `compute_card_list_scroll_position` 返回的是“光标所指条目下标，不是滚动位置”，却保留了 `render_card_stats_panel_if_scrolled`（080ff918，执行条件是光标处有条目，与滚动无关）和 `select_card_at_scroll_position`（080ff980，取光标处的卡并设置消息 0xb），两者名中的 "scroll" 与提案自己的结论矛盾。见修改项 1。|
|C12 证据|❌|§二 的结构与容量结论都经代码证实（见下文）。`080ff56c` 的 plate 写 "Open the large card frame"，但代码和被调函数中都找不到 "large" 的依据：`render_card_frame_slot_to_vram` 和 `compute_card_slot_size_bounds` 的 plate 只说明卡帧槽位和坐标。见修改项 3。|
|C13 残留|✅|段内数据自动名定义共 62 个（`DAT_` 60 个，`PTR_card_stats_table_080ff6a8` 和 `PTR_switchdataD_080ff764_080ff760` 各 1 个），与 62 个 slots 一一对应。原生 79 个数据项中，不在 slots 中的恰好是 17 个跳表项，它们由 ANALYSIS 的 `switchD_` 名和 pins 覆盖。|

### 逐函数核对（源码 `asm/22_cardlist_scene.s`）

- `080ff434`：取条目时先 `lsl 20 / lsr 20` 得低 12 位，原 plate 写 "20-bit" 是错的，新 plate 已更正。第 4 参数为 `0202f440`。语言判定为 `EWRAM_BASE+0x6c2c & 7 == 0`，判定后把 `+0x16` bit1 复制到 `gCardInfoPageState` bit0（`and ~1 | bit`）。之后清 DISPCNT 和 `05000000`。全部与 plate 相符。
- 计时模式：`080ff4b8/528/7e0/8d0` 都是 `mode==1 && (+0x16 & 0x20) && query_deck_timer_remaining()==0` 这一结构；`8d0` 还额外检查 `view+0x38 != 0x12`。命中后，`528/7e0/8d0` 置 `view+0x1e |= 0x20` 并返回 1，未命中则调用各自的函数，返回 `(+0x1e>>5)&1`。`4b8` 未命中时调用 `tick_card_info_page_by_state`，返回非零才进入 `card_list_screen_init`。各 plate 与代码相符。
- `080ff56c`：页 0 要求 `+0==1 && +8==1`，帧号 0xb；页 1 的 `+0xa` 为 1/2 时，帧号分别为 0xc/0xa；页 2 的帧号 1..9 由模式、区段、`+0x16` bit6、`card_stats_table` 字段 8（`(11*id+8)*2`）和 `card_subtype_category_table` 共同决定（类别 3 对应帧 2）；页 3 的 `+0x12` 为 1..6 时，帧号为 0xd..0x12，位置取 `card_list_page3_cursor_xy[v]` 再做 X-8、Y+10。帧号的说明与代码相符，问题仅在措辞，见修改项 3。
- `080ff824`：消息 1..11 依次映射到 0,1,2,3,4,5,0x10,0x11,0x12,0x19,0xf；调用 `render_card_frame_scene(frame, view+8)`；页保存到 `+0x46` 后设为 5。正确。
- `080ff9c0/9e0`：缓存布局为 `+0x12` 区段、`+0x14` 页、`+0x16/18/1a` 光标。两个计数都在 `≤0x1d` 时加 1，上限为 30。`+0xe` 在 5 个字段都不变时递增；`+0x10` 在有字段变化时递增，不变时清零；不在页 2 时两个计数都清零。正确。
- `080ffaa4`：网格视图下返回 `(+0x10 + +0xe)*10 + +0xc`，否则返回 `+0x10 + +0xe`；结果 `≥ view+0x78` 时返回 -1。`080ffaf8` 用 `%10`、`/10` 定位列和行；`08100048` 的行数为 `(count+9)/10`。这些都说明 bit0 表示每行 10 张的网格视图，结论成立（high）。
- `080ffbec`：模式 1 下区段 1..3 的上限为 `0x80<<1=256`；其他模式下依次为 0x50/0xf/0x1e，即 80/15/30。`state+0x1a14+2k ≥ cap` 时，分别设消息 4/5/6。`state+4==0` 时，对类型 1/2/3 调用 `count_valid_cards_by_slot_type`，三者之和大于 2 时设消息 1。无光标条目时，把栈上 0 写入 `view+6`。随后调用 `update_deck_slot_card_entry(r7, state+4, card, 1)`，`ldrb [entry+1]>>4 == 1` 时调整光标。正确。
- `080ffe38`：类别为 `view+0x44+1`，与 `read_card_list_type_hi_nibble` 的结果相等时返回 0；之后调用 `write_deck_entry_type_nibble`，再对 0..3 调用 `init_deck_slot_data`。正确。
- `080fffc4`：模式 0..3 的面板号依次为 4/9/0xc/0x11 加区段号，最大为 20，与 Seg-1 中 `080fe212..080fe266` 的调用一致（最大 `0x11+3`）。`view+0/2/4` 写入 0xf。正确。
- `08100048`：12 个偏移常量与分支完全对应；区段 0 只有一个数组（0x2b9c，计数在 0x4ed4）；其他区段走 `LAB_08100070`，不修改 `+0x74` 和 `+0x78`。正确。
- `0810017c`：tilemap 目标为 `0600f800 + ((+0xd+row)<<6) + col*2`，值为 `src + (+0x10) | ((+0x14+12)<<12)`；tile 写到 `06008000 + (+0x10+i)*32`；调色板写到 `05000000 + (i+12+(+0x14))*32`。这与 Seg-1 的 `CARD_LIST_BG3CNT`=0x1f0b（屏幕块 31、字符块 2）一致。
- `gCardListFontBuf`（med）：`0202f440` 共出现 9 次。F23 的 `081086f0`、`08108a24` 和 F22 的 `08104910` 都把它作为 r0 传给 `store_ewram_ctx_ptr_and_clear_mode_flags`，该函数的 plate 在 `asm/21:199`。它恰好位于 `gCardListView` 0x80 B 之后，命名依据成立。

### 段外数据切分

`09e5fda0` 共 21 条记录，24 B 一条，逐条读 ROM，结果与 §五 的列表完全相同。`+0xc` 和 `+0x16/+0x17` 全为 0。前后记录的 tilemap 指针差值等于 `宽*高*2`（例如 0x78=30·2·2），tile 指针差值等于 `tile 数*32`（例如 0x360=27·32），调色板指针步长为 0x20，互相吻合。第 22 条位置 `09e5ff98` 的内容明显不是这种格式，并且有 `081003d4/08100534/08100c08/08100d6c` 四处池槽引用；`09e5fda0` 只被 `081001d8` 引用一次。`0x258 = 504 + 0x60`，切分后剩下的 `.incbin 0x1E5FF98, 0x60` 正好止于 Seg-1 已结构化的 `09e5fff8`。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C11 — 两个保留名与提案自己的结论矛盾，需要改名

在 plan.py 的 `RENAMES` 中增加两项（`COMMENT_TOKENS` 由 `RENAMES` 自动生成），重新生成 plan.json。提案 §三 改名表增加两行，并从“保留原名”列表中删去这两个名字：

|入口|原名|新名|依据|
|---|---|---|---|
|080ff918|render_card_stats_panel_if_scrolled|render_cursor_card_stats_panel|只在 get_card_list_cursor_entry_index ≥ 0 时，用光标处卡号调用 render_card_stats_panel，与滚动无关。|
|080ff980|select_card_at_scroll_position|queue_cursor_card_message_frame|把光标处卡号存到 view+8，设消息 0xb（open_card_list_message_frame 映射到帧 0xf）和 +0x1f bit0。|

新名在 `asm/`、`data/`、`constants/`、`include/` 和 Ghidra equate 中都不存在，我已检索过。旧名在注释中只出现在两处的段内 plate，这两份 plate 会整份替换，段外只有 `asm/22:2702` 的 `bl` 操作数，重导出后自动更新。如果坚持保留原名，必须在 §三 写出不改的理由（含 file:line），两种做法任选其一。

### #2 — C8 — 统一 `gCardListState+4` 的术语为 section（plan.py `PLATES`、`S` 和提案 §三、§四 同步修改）

- `080ff9e0` 的 plate 开头 "Compare entry gCardListState+4, page +6 ..." 改为 "Compare section gCardListState+4, page +6 ..."。
- 槽 `080ffa30` 的 EOL "Entry +4, page +6 and cursor fields +0xc, +0xe and +0x10." 改为 "Section +4, page +6 and cursor fields +0xc, +0xe and +0x10."。
- 槽 `080ff9dc` 的 EOL "Cached entry value that never matches a cursor entry." 改为 "Cached section at +0x12 that never matches gCardListState+4."。

### #3 — C12 — 删去 `080ff56c` plate 中没有依据的 "large"（plan.py `PLATES` 和提案 §三 同步修改）

把 "Open the large card frame for page gCardListState+6:" 改为 "Open the card frame for page gCardListState+6:"，其余文字不变。

### 非阻断说明

- `constants/ewram.inc:284` 中 `gCardListState` 的注释写 "+4 条目"。按本段结论，建议在落地时改为 "+4 区段"，并补上 "+0x16 标志（bit0 网格视图）"。
- 段外注释中还有指向本段函数的 `FUN_` 自动名，整词记号不会处理它们：`asm/22:3809/5934/7213/7446/7461/9538/10185/10650/18517/19028`、`asm/23:757/802/815/3141/3513/3921/4032`、`doc/dev/eval/08102c6c.plate.txt`。这些位置在后续段或 F23 中，可以留到对应段细化时处理，也可以现在顺带改。
- `080ffe38` 的 plate 没有写出一条分支：当 `read_card_list_field_by_index(section) == find_card_in_type_table_by_mode(2,10)` 时，直接清零 `+0xc/+0xe/+0x10`。可以补一句，不补也不影响验收。
- 我没能在副本目录中重跑 plan.py（脚本按 `run.parents[2]` 定位 ROM）。plan.json 与提案已逐字段比对一致，修改后请 fixer 在原目录重新生成。

## Reviewer Verdict: F22-Seg-2 = NEEDS_FIX(3 items)

## Mode A 复审

复审对象：修订后的提案（SHA256 `38696837c3b7a2209b7a63d323ec6b1fe1d1e56b13c93d0d1bc840843811dfea`）和 plan.json（SHA256 `9eca05b74657b68c76d5bfcbb959274223fa08354ebfa1336af1bd8774213738`）。初评另存为 `output/ghidra-runs/F22-Seg-2/review-v1.md`。复审仍以 ROM、`native-before.json`、`all-equates.json` 和源码为准独立核验，不依据修订说明下结论。

### 逐项核验

|项|结果|记录|
|---|---|---|
|#1 C11|✅|`renames` 增至 18 项。新增两项：`0x80ff918 render_card_stats_panel_if_scrolled→render_cursor_card_stats_panel`、`0x80ff980 select_card_at_scroll_position→queue_cursor_card_message_frame`。`comment_tokens` 随之增至 18 对。§三 改名表已有这两行，"保留原名" 只剩 `return_one_scene_card_list`、`reinit_card_list_scroll_view`、`render_card_stats_panel_with_icon`。两个新名在 `asm/`、`data/`、`constants/`、`include/` 和 Ghidra equate 中都不存在，18 个新名互不重复，均符合 `^[a-z][a-z0-9_]+$`。|
|#2 C8|✅|`080ff9e0` 的 plate 已改为 "Compare section gCardListState+4, ..."；`080ffa30` 的 EOL 为 "Section +4, page +6 and cursor fields +0xc, +0xe and +0x10."；`080ff9dc` 的 EOL 为 "Cached section at +0x12 that never matches gCardListState+4."。三处都与代码一致：`080ff9f6` 比较 `+4` 与缓存 `+0x12`，`080ff9ca` 向 `+0x12` 写 0xffff。|
|#3 C12|✅|`080ff56c` 的 plate 开头已改为 "Open the card frame for page gCardListState+6:"，其余文字不变。|
|非阻断 080ffe38|✅|plate 已补上 `read_card_list_field_by_index(gCardListState+4) == find_card_in_type_table_by_mode(2, 10)` 时清零光标字段的分支，与 `080ffed6..080ffef4` 一致。|
|非阻断 ewram.inc|✅|`constants/ewram.inc:284` 已把 "+4 条目" 改为 "+4 区段"，只改了注释，不影响字节。建议补的 "+0x16 bit0 网格视图" 没有加，不影响验收。|

### 回归检查

- 62 个池槽重新逐个读 ROM，全部相符。提案 §四 的 62 行与 plan.json 的地址、原值、类型、符号、槽名和 EOL 逐字段一致。21 份 plate 与提案逐字一致，全部为 ASCII，不含 `FUN_/DAT_/DWORD_/PTR_/LAB_`，也不含 18 个旧名中的任何一个。
- `existing` 9 项都是 USER 标签，值相符。`target_labels` 2 项，`new_equates` 16 项，`reused_equates` 只有 `GSETTINGS_OFFSET`。22 个 pin 按 ROM 值和源码标签地址重新核对，全部正确。以上内容都与初评一致。
- 在注释中按整词检索 18 个旧名：Ghidra 注释地址仍为 13 个。新增的记号 `render_card_stats_panel_if_scrolled` 只出现在 `080ff94c` 的段内 plate，这份 plate 会整份替换。段外仍是 `080fe308`、`08102828`、`08106b94` 三处。plan.json 修订后 `check.log` 没有重跑，但它记录的 13 个地址与本次检索结果相同，对应的记号替换都在 `comment_tokens` 中。
- 提案中没有零容忍词。

C1–C13 全部通过。

## 状态: PASS

## Reviewer Verdict (Mode A): F22-Seg-2 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg2-db15`、`.gpr.bak-20261212-f22-seg2`，逐文件一致），`ref_scan.py snapshot` 记录段内 0 个原始块。`ApplyPlan.py` 只读 `check` 重跑通过后 `apply`，回读一致。
- Ghidra：62 个池槽改名并写 ASCII EOL；17 个 equate 绑定（16 个新常量）、41 条 USER DATA 引用、2 个新标签；18 个函数改名；21 份 plate；段外 3 份 plate 按记号同步。
- 源码：重导出后按地址投影，仅模块 22 变化，段外只有改名与注释同步，冲突为零；22 项按原值钉住（2 个 VRAM 槽、1 个 `gCardListView+0x78`、两张跳表基址与 17 项）。段内无数据自动名、无原始数值 `.word`。
- `asm/rom.s` 结构化 `card_list_bg3_panels` 21 条记录 504 B，其后保留 `.incbin 0x1E5FF98, 0x60`；`constants/card_list.inc` 新增 16 个常量，`constants/ewram.inc` 新增 `gCardListFontBuf`。
- ROM 标签候选与现行 `rom_data.inc` 相同，`verify_rom_labels.py --apply` 隔离构建 44 步 PASS；`export_all.py` 44/44，`build.bat` 后 `fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 退出码 0，无新增或起止变化的原始块。
- CSV 同步 18 行；`doc/dev/eval/` 写入 21 份段内 plate，段外 `080fe308` 按记号同步。

本地验收记录位于 `output/ghidra-runs/F22-Seg-2/`。
