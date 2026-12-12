# F22-Seg-5 独立评审

基线 `03445343`。评审对象：[提案](F22-Seg-5.proposal.md)（SHA256 `c492015696ed3ea5979cd108f3d3867103c6ace1a31be43d5106c9df2fef352d`）、`output/ghidra-runs/F22-Seg-5/plan.py`（SHA256 `e0176963d0bf8ec53b67bfb4f3de4ebbb5c05868bcc98036242eef5945a50f8e`）及其输出 `plan.json`（SHA256 `6390f8caf19e10795ebdc41e95e83969f3e7c77d67deedc55f7400e470bc1616`，重跑 plan.py 输出 `99 EQ 62/REF 33/KEEP 4, pins 8, renames 12, plates 16, new_eq 17, labels 2`，断言全部通过）。提案非空，不含 `[降级]/[跳过]/[待补全]`，P0 通过。核对依据：`roms/2343.gba`、`native-before.json`、`all-equates.json`、`check.log`（`[PASS] check slots=99 labels=2 renames=12 plates=16 Program_writes=0`，注释替换 16 处）、`asm/22_cardlist_scene.s` L8654..10619 段内源码（16 个函数逐条通读）。段范围 `[08101e2c,08102c6c)`，3,648 B。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md` §五第 5 段为 `0x08101e2c..0x08102c6c`，起点即 Seg-4 终点，终点 `08102c6c` 为 Seg-6 起点。16 个函数入口与 `native-before.json` 一一对应，plan 断言 `seg_entries == PLATES`。|
|C2 原始块归属|✅|段内 `ROM_INCBIN`/`.byte`/`.incbin` 为 0（grep 复核，仅 `.zero 0x2` 对齐）；`ref_scan.py scan --range 0x08101e2c 0x08102c6c` 输出 `blocks=0`。段外读取的 ROM 数据 `card_catalog_last_id_u16`（`constants/card_info.inc:2381` `.equ`）与 `card_stats_table`（`data/card-stats.s:23`）均已定义，无需 carve。|
|C3 全 ROM 引用|✅|本段不新增 §5.1。我另做全 ROM 4 字节对齐扫描：`0x08103c91` 仅命中 `08102528/08102a18/08102ae8`，`0x08103c90` 0 命中，`0x02006c34` 仅 `0810211c`，`0x020053f0` 0 命中，与提案 §二 一致。|
|C4 字值|✅|段内 `.word` 99 个，地址集合与 slots 完全相同（无跳表项）；逐个读 ROM 小端字全部等于 `value`。EQ 值与新建/复用 equate 值逐个一致；REF 值与 `existing`/`target_labels` 地址一致。|
|C5 常量复用|✅|12 个复用名在 `all-equates.json` 中同名同值。17 个新名在 Ghidra equate 与 `asm/ constants/ include/` 中整词为 0。同值现有名逐一排除：`GSETTINGS_FONT_TABLE_OFF`（`ewram.inc:271`，基址 gSettings=0x02006c2c，`name_input.inc:18`，与 EWRAM_BASE 基址不同）、0xfff 四个（`CATAPULT_TURTLE_CID` 等）、0xfffff000 三个、`DIMENSIONHOLE_CID`/`YELLOW_GADGET_CID`（卡 ID），均为他义；0x9f93/0x9be0..0x9be9/0x3e1/0xffff9800/0x5afc/0x1a1c/0x1a0c/0x160c 无同值 equate。新建成立。|
|C6 命名|✅|99 个槽标签全部匹配 `^lit_[a-z0-9_]+_<槽地址低 4 位>$`、无重复、在源码与常量中整词为 0。两个目标标签 `gCardListField0Save`、`compare_card_list_entry_ids` 与 12 个新函数名整词为 0，函数名均为 verb_object 形式。|
|C7 引用接通|✅|9 个 `existing` 在 `native-before.json` targets 中均为 `USER_DEFINED` 且地址相符（plan 断言）；它们在源码可解析：`gCardListState/gCardListView`（`ewram.inc:284/285`）、`run_campaign_card_select_handler_10_proto_row`（`ewram.inc:225`）、`gCampaignSpriteCtxBase`（`ewram.inc:281`）、`player_card_inventory_base`（`ewram.inc:736`）、`EWRAM_BASE`（`gba_mem.inc:8`）、`gPrng`（`iwram.inc:7`）、`card_catalog_last_id_u16`、`card_stats_table`。8 个 pins 求值均等于 ROM 字：5 个 `gCardListDisplayBuf`（`ewram.inc:223` `.equ` 0x02001138）覆盖全部 0x02001138 槽；3 个 `compare_card_list_entry_ids+1` 覆盖全部 0x08103c91 槽。段内无 VRAM/PALRAM 槽。代码标签接通见下文「0x08103c90」。|
|C8 现名随动|❌|16 份 plate 与 99 条 EOL 不含 `FUN_/DAT_/PTR_` 与 12 个旧名（plan 断言 + 复核）。F22 前段（`0x080fdd3c..0x08101e2c`）引用本段函数的 plate 逐一核对：`080ffaf8` 仅 token 替换，替换后语义成立；`080ffbec` `add_selected_card_to_deck_section`（L4102）“a card with three copies in sections 1 to 3 sets message 1” 与 `080ffcee..080ffd18`（三区段和 >2）一致；`tick_card_list_input_and_render`（L763）未复述。但 Seg-3 `08100238` `redraw_card_list_entry_rows` plate 写 “the search_card_list_subtable_by_key counts (keys 0, 1+3 and 2)”：本段证实该函数 r0 是区段号、r1 是卡号、返回的是张数（`08102498..081024f8`，调用处 `0810073e/08100756/08100760/0810077a` 传 r0=0/1/3/2、r1=卡号），"keys" 把区段号写成了键，属已证伪的普通措辞；后续段不会回到 `08100238`，须在本段 plan 订正（修改项 1）。|
|C9 ASCII|✅|16 份 plate、99 条 EOL 全 ASCII（逐字符检查）。`equ_comments`/`ram_labels` 中文只进 constants 源码注释，不进 Ghidra。|
|C10 表与指针|✅|3 个比较器指针 `.word compare_card_list_entry_ids+1` = 0x08103c91 = ROM 原值（Thumb 位）；无跳表。|
|C11 函数语义|✅|12 个改名逐个与代码一致，4 个保留名与行为不矛盾（见逐函数核对）。|
|C12 证据|❌|关键结构均有 file:line 与置信度，无零容忍词（grep 提案复核）。`08102034` plate 中 “Write section field 0 = 0 and fields 1..3 = 1 with write_card_list_field_by_index” 把区段号写成 “field 0 / fields 1..3”，与同段 `08102124`/`0810236c` plate 中 “write section field 1/8”（该处数字是写入值）的用法冲突，读者会把 0..3 读成字段号（修改项 2）。|
|C13 残留|✅|段内自动名定义 `DAT_`×97、`PTR_card_stats_table_0810261c`、`PTR_gPrng_08102b64`，共 99，与 slots 一一对应，与提案 §一 计数一致。|

### 0x08103c90 代码标签（pins 前提）

- ROM `0x103c90..0x103c9f` = `00680005000d09680905090d401a7047`，即 `ldr r0,[r0]; lsl/lsr #20; ldr r1,[r1]; lsl/lsr #20; sub r0,r0,r1; bx lr`（`asm/22_cardlist_scene.s:12904..12911`）。它紧接 `apply_card_obj_attr_by_type` 的池 `DAT_08103c88/DAT_08103c8c`，前一条指令 `bx lr`（`08103c86`）结束该函数，0x08103c90 不可由其控制流到达，是独立入口而非某函数体内部的落点；其后 `08103ca0` 为 `compare_deck_slot_entries_for_sort`。0x08103c90 是真实的 Thumb 指令边界（现源码已按指令导出）。
- 回调约定：`bsearch_index_by_callback`（`asm/21_font_title_scene.s` 080f5d1c）从 `[sp,#0x28]` 取第 5 参数存 r10，`invoke_r10(r0=key 指针, r1=元素指针)`（080f5d50..080f5d56）；本段 3 个调用点 `08102504/081029ac/08102aa0` 把 0x08103c91 写到 `[sp]` 作为第 5 参数。比较 bits 11:0（卡号），命名 `compare_card_list_entry_ids` 成立。
- 导出：`tools/asm-regen/ghidra/ExportRangeToGas.py` 的 `emit_label_if_any_or_forced`（L259..274，L685/L901 每个代码单元调用）对任何有符号的地址输出 `<name>:`，因此 USER 标签会在 `08103c90` 指令前写出；`project.py` 对该地址 before/tracked 前缀相同，采用新导出前缀，标签进入源码。KEEP 槽导出为 `0x08103c91` 后由 pin 改写（`project.py` 断言原值相符）。GAS `.word` 前向引用可解析。
- 备注（不阻塞）：Ghidra 在 0x08103c90 无函数，plate 无处挂载；该地址属 Seg-7，届时应建函数并写 plate。

### 逐函数核对（源码 `asm/22_cardlist_scene.s`）

- `08101e2c` render_card_list_scrollbar_oam（保留）：+0x7a ≤4 直接返回 1；h=0x148/rows，<4 取 4；轨道 11 tile 拆 4/4/2/1，形状 0x8040/0x8040/0x8000/0，Y 0x37+8·累计，末段 0x89-8=0x81；顶 0x2f、底 0x89；滑块 Y=0x37+(0x52-h)·top/(rows-4)；上帽 Y-8、下帽 Y+h；h≤7 时 X 0xed 画 `(0x3e1+h)|0xffff9800` 的低半字；否则 (h+7)/8 个 0x9be9，末个 Y+h-8；+0x1c 写 Y+h/2。attr2 解码：0x9f93 = 调色板 9/优先级 3/tile 0x393，0x9be0..9 = 调色板 9/优先级 2/tile 0x3e0..9。plate/EOL 全部成立。
- `08102034` → load_card_list_from_current_deck：`copy_bytes_by_halfword(+0x6c, 0x02001138, 0x118)`（参数为 dst,src,n，由 `08027d9e..08027da4` 拷入 SIO 负载交叉证实）；区段 0..3 的 `write_card_list_field_by_index` 写 0/1/1/1；字节 `0x02001138+0x5afc = 0x02006c34`[s]，1..5 以外取 3，写 (s,0)，(s,1..6) 写 -1；`reinit_deck_slots_and_data`。改名成立（措辞见修改项 2）。
- `081020e0` → save_card_list_to_current_deck：(s,0) 存入 0x02006c34[s]，`build_card_list_slot_display_entries`，+0x184 的 0x118 B 拷到 0x02001138。成立。
- `08102124` → load_card_list_from_iwram_deck_record：0x03000288 → +0x6c，reset/populate；s=0..3 拷 +0x1a14→+0x1a1c；s=1,2 写索引字段 1、(s,0)=1、(s,1..6)=-1、`init_deck_slot_data`。成立。
- `081021ac` → save_card_list_to_iwram_deck_record：r0≠0 时 build 并拷到 0x03000288。成立。
- `081021dc` → load_deck_record_into_card_list：种类 0 查 `EWRAM_BASE+0x53f0` u32 位图位 r1；种类 1 要求 0≤r1<`get_card_data_format_id()`；失败返回 0；build；源 0x02001250+r1·0x118（35·8=0x118）/`load_card_name_from_fs_by_index`/0x02001138；区段 1..3 保存字段、写 1/1/-1、init、写回。成立。
- `0810230c` → restore_card_list_from_deck_snapshot：+0x184→+0x6c、reset/populate、区段 1..3 init，再拷 0x02001138→+0x6c 并从 +0x184 补回 0x17 B 与字节 0x17。成立。
- `0810236c` → populate_card_list_from_banlist：卡号 1..[0x095b7cca]=0x820；byte0&0xf0≠0 且 byte1&3≤2 的卡追加到 +0x2dc，张数位写 2（`(b1&0xf)|0x20`）；+0x1a0c 条目数、+0x1a14 张数和；逐条 `move(l+1, 0, card, 1)`；区段 0..3 写索引字段 8、(s,0)=1、(s,1..6)=-1、init。由 `enter_forb_ltd_lists_page` 槽 0（`asm/23:1748`）调用。成立。
- `08102490` return_one_card_list_slot_stub（保留）：`movs r0,#1; bx lr`。
- `08102494` search_card_list_subtable_by_key（保留）：区段表基 +0x2dc/0x140c/0x160c/0x180c，条目数 +0x1a0c+2s，`bsearch_index_by_callback(&key, base, n, 2, cmp)`，命中返回 byte1>>4。名称 “subtable/key” 与机制不矛盾，保留可接受；plate 成立。
- `08102538` → count_same_card_copies_in_section：r10 = card_stats_table[r1·0x16] 半字 0，逐条目 `check_card_pair_allowed(r10, 条目 ID)`，命中加张数；r2≠NULL 时按张数在 r2+累计·4 处写卡号。`check_card_pair_allowed`（`asm/05:3582` plate）对同 ID 及特定异 ID 组返回 1，“same card” 与 plate 中 “accepts as card r1” 均成立。
- `08102620` → find_card_over_copy_limit：区段 1..3 每条目三区段同卡张数和 > `player_card_inventory_base` byte1&3 时返回卡号，否则 0。调用方 `080fe94c` 把返回值写 `gCardListView+8` 并设消息，佐证。成立。
- `081026f4` → find_deck_record_card_over_limit：失败 -1；记录载入 +0x184（无 build）；三表 +0x1c/+0xbc/+0xda、计数 +0x18/+0x19/+0x1a；`collect_valid_card_pairs_to_buf(record, card, 0)` > 上限返回卡号；0。调用方 `080fe9b2` 以 (2,0) 调用，非 0 设消息 0xa。成立。
- `08102828` → find_card_in_section_view_list：区段 0 用 +0x2b9c；1..3 按 r2 选网格/列表数组；计数 r2≠0 且 s≠0 用 +0x4edc+2s，否则 +0x4ed4+2s；线性比对 bits 11:0，命中返回下标，否则 0。成立。
- `08102914` read_card_list_type_hi_nibble（保留）：`[0x02000006+2·r0] >> 4`。成立。
- `08102924` → move_card_copies_between_sections：源 r1：命中且张数 ≤r3 时总数减原张数、后续前移、条目数 -1；否则张数与总数各减 r3；未命中不动。目标 r0：命中时张数+r3>8 则总数 +9-原张数、张数置 9，否则各 +r3；未命中且空表写第 0 条、条目数=1；否则从 `gPrng+0x176`（=0x030001b6 `gCallbackSearchLastIndex`）线性定位、后移插入、条目数+1；总数 +r3。返回 1。plate 全部成立。

### 新增全局与常量证据

- `gCardListField0Save` 0x02006c34：唯一 ROM 引用 `0810211c`，另由 `0x02001138+0x5afc` 计算得到（`08102068..0810206a`），读写语义见上，标签与 `ram_labels` 成立。
- `DECK_RECIPE_VALID_BITS_OFFSET`：补充佐证 `0x02001250 + 60·0x118 = 0x020053f0`，记录数组恰好止于位图起点，`0x020053f8` 为 `gRamBanlistTable`，8 B 位图对应 60 份记录；提案 §三 的 med 可提为 high。另 `0x02001138+0x118 = 0x02001250`，当前卡组记录紧邻配方数组。
- `CARD_LIST_INITIAL_COUNT_TABLE_OFFSET` 0x1a1c：+0x1a1e = Seg-1 `CARD_LIST_COUNT_SLOT5_OFFSET`，模式 1 张数差基准，成立。

### 跨模块备注（不阻塞，不在 F22 规则 1 范围）

- token 替换后，F23（未开始细化）`0810ad98` plate（`asm/23_sound_cardlist_libc.s:7147`）将读作 “calls load_card_list_from_iwram_deck_record to rebuild all slots”，`08108b38`（L2488，中文）将读作 “调用 load_card_list_from_current_deck 初始化卡片属性显示域”。两者属 F23，留给 F23 细化时整份重写。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C8 — 订正 Seg-3 `08100238` redraw_card_list_entry_rows plate 中的 “keys”

依据：`search_card_list_subtable_by_key` r0=区段号、r1=卡号、返回张数（`08102498..0810252e`）；`0810073e..0810077e` 依次以 r0=0、1、3、2 调用，1 与 3 的结果相加。

在 plan.py 的 `COMMENT_TOKENS` 末尾追加一对（`ApplyPlan.py` L104、`project.py`、`sync_docs.py` 都按 `re.escape` 处理任意字符串，可直接用于短语替换）：

- old：`the search_card_list_subtable_by_key counts (keys 0, 1+3 and 2)`
- new：`the card copies in sections 0, 1+3 and 2 (search_card_list_subtable_by_key)`

该短语在 `asm/22_cardlist_scene.s` 中只出现 1 次（L4972），`doc/dev/eval/08100238.plate.txt` 同样含此句。重跑 plan.py 与只读 check，确认注释替换由 16 处变为 17 处、新增项为 `08100238 type=3`。

### #2 — C12 — 改写 `08102034` plate 第二句，消除区段号与字段号歧义

在 plan.py `PLATES[0x08102034]` 中，把
`Write section field 0 = 0 and fields 1..3 = 1 with write_card_list_field_by_index.`
替换为
`Set the section field (write_card_list_field_by_index) of section 0 to 0 and of sections 1..3 to 1.`
其余句子不变（ASCII）。依据 `08102046..08102062`：`write_card_list_field_by_index(0,0)`、`(1,1)`、`(2,1)`、`(3,1)`。同步更新提案 §八 对应行。

## Reviewer Verdict: F22-Seg-5 = NEEDS_FIX(2 items)

## Mode A 复审

复审对象：fixer 模式 A 修订后的 `plan.py`、重新生成的 `plan.json` 与提案（v1 评审另存为 `output/ghidra-runs/F22-Seg-5/review-v1.md`，与本文件前 82 行一致）。

|项|结果|核验|
|---|---|---|
|#1 Seg-3 `08100238` 措辞|✅|`comment_tokens` 第 13 对为 `the search_card_list_subtable_by_key counts (keys 0, 1+3 and 2)` → `the card copies in sections 0, 1+3 and 2 (search_card_list_subtable_by_key)`，ASCII；旧短语在 `asm/22_cardlist_scene.s` 与 `doc/dev/eval/08100238.plate.txt` 各出现 1 次，可被 ApplyPlan/project.py/sync_docs.py 命中。`check.log`：`comment substitutions pending=17`，新增 `08100238 type=3`，`[PASS] check slots=99 labels=2 renames=12 plates=16 Program_writes=0`。|
|#2 `08102034` plate|✅|`PLATES[0x08102034]` 第二句已为 `Set the section field (write_card_list_field_by_index) of section 0 to 0 and of sections 1..3 to 1.`，其余句子未变；提案 §八 同步（第 96 行），旧句已不存在。|
|回归|✅|重跑 `plan.py` 全部断言通过：99 槽（EQ 62 / REF 33 / KEEP 4）、pins 8、renames 12、plates 16、new_eq 17、target_labels 2（`gCardListField0Save`、`compare_card_list_entry_ids`）不变；plate 与 token 全 ASCII；前 12 对 token 仍为改名对。C1–C13 其余结论不受影响。|

## 状态: PASS

## Reviewer Verdict: F22-Seg-5 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg5-db15`、`.gpr.bak-20261212-f22-seg5`），段内 0 个原始块。只读检查通过后 `apply`：99 个池槽、62 个 equate 绑定、33 条 USER DATA 引用、2 个新标签、12 个函数改名、16 份 plate、17 处注释记号同步。
- 重导出后模块 22、23 变化，段外仅改名与注释同步，投影冲突为零；8 项钉住（3 个 `compare_card_list_entry_ids+1`、5 个 `gCardListDisplayBuf`）。比较回调标签已导出到源码。
- `constants/card_list.inc` 新增 17 个常量，`constants/ewram.inc` 新增 `gCardListField0Save`。ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块。
- CSV 同步 12 行，`doc/dev/eval/` 写入 16 份段内 plate，段外 7 份记号同步。
- 跨模块命名待定（不在本段改）：`run_campaign_card_select_handler_10_proto_row`（0x02001138，实为当前卡组记录）、`gCampaignSpriteCtxBase`（0x02001250，配方数组）、`IWRAM_OBJ_SCRATCH_BUF`（0x03000288，IWRAM 卡组记录）。F23 `0810ad98`、`08108b38` 的 plate 待 F23 细化时改写。

本地验收记录位于 `output/ghidra-runs/F22-Seg-5/`。
