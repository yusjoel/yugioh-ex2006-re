# F22-Seg-6 独立评审

基线 `8db98cc2`。评审对象：[提案](F22-Seg-6.proposal.md)（SHA256 `3bded70e812eb60f54d76731a0568c2ff1ad8b7ba54d53d5aa18a3982764375c`）、`output/ghidra-runs/F22-Seg-6/plan.py`（SHA256 `e9028a4d888dfd0c7d75c580ff27463f6982395756c16dfb6a1b78f5d091d87b`）及其输出 `plan.json`（SHA256 `9860c3797b3325b7a08fd08cdba910b0769be9c3cdc3753d500d336bc384a256`；重跑 plan.py 输出 `121 EQ 79/REF 32/KEEP 10, pins 18, renames 16, plates 20, new_eq 12, labels 0`，断言全部通过，plan.json 重写后哈希不变）。提案非空，不含 `[降级]/[跳过]/[待补全]`，P0 通过。核对依据：`roms/2343.gba`、`native-before.json`、`all-equates.json`、`check.log`（`[PASS] check slots=121 labels=0 renames=16 plates=20 Program_writes=0`，注释替换 27 处）、`asm/22_cardlist_scene.s` L10611..12698 段内源码（20 个函数逐条通读）、objdump 对 `0x08104ad4..0x08104c00` 的反汇编。段范围 `[08102c6c,08103b3c)`，3,792 B。

## 核验（C1–C13）

|项|结果|独立核验记录|
|---|---|---|
|C1 地址顺序|✅|`22_cardlist_scene.md` §五第 6 段为 `0x08102c6c..0x08103b3c`，起点即 Seg-5 终点，终点 `08103b3c`（`collect_valid_card_pairs_to_buf`）为 Seg-7 起点。20 个函数入口与 plates 键一一对应。|
|C2 原始块归属|✅|段内 `ROM_INCBIN`/`.byte`/`.incbin` 为 0（grep 复核；`.hword 0x46xx` 为高寄存器 mov 指令，`.zero 0x2` 为对齐）。`ref_scan.py scan --range 0x08102c6c 0x08103b3c` 自跑输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。段外 ROM 读取对象 `card_stats_table`（`data/card-stats.s:23`）、`card_subtype_category_table`（`asm/rom.s:2549`）均已结构化，无需 carve。|
|C3 全 ROM 引用|✅（§5.1 无新增）/ 见 C12|本段不新增 §5.1。|
|C4 字值|✅|段内 `.word` 130 个（脚本解析源码 `@ 地址` 注释），地址集合 = 121 slots ∪ 跳表 9 项（`08103a60..08103a80`），无遗漏无多余。121 个 slot 的 ROM 小端字逐个等于 `value`。|
|C5 常量复用|✅|19 个复用名在 `all-equates.json` 与 `constants/*.inc` 中同名同值（`CARD_LIST_ENTRY_CARD_CLEAR_MASK` Ghidra 存 -4096 = 0xfffff000）。12 个新名在 Ghidra equate 与 `constants/ include/` 中为 0。同值现有名：0x1130 仅 `cid_1130`/`EQUIP_CHAIN_STEP_BASE_OFF`（卡 ID / 连锁偏移，他义）；0x1a6c/0x3ccc/0x42cc/0x48cc/0x4ecc/0x1a0e/0x1a10/0x1a12/0x897/0x41a0/0x1a34 无同值 equate。新建成立。|
|C6 命名|✅|121 个槽标签全部匹配 `^lit_[a-z0-9_]+_<槽地址低 4 位>$`、无重复、在 `asm/ constants/ include/` 中整词为 0。16 个新函数名整词为 0，均为 verb_object 形式。|
|C7 引用接通|✅|9 个 `existing` 在 `native-before.json` targets 中均为 `USER_DEFINED` 且地址相符。18 个 pin 逐个求值等于 ROM 字：`gCardListState+CARD_LIST_SECTION0_COUNT_OFFSET` = 0x0202a4d0+0x4ed4 = 0x0202f3a4（`ewram.inc:284` + `card_list.inc:20`，覆盖全部 3 个 0x0202f3a4 槽 `08102da0/08102e7c/08102f60`）；`compare_deck_slot_entries_for_sort+1` = 0x08103ca1（标签 `asm/22_cardlist_scene.s:12904` @08103ca0，3 槽）；`gCardListDisplayBuf`（`ewram.inc:223`，与 Seg-5 同做法）；`gCardFsDataBlock`（`ewram.inc:221`）；表基址 `switchD_08103a48__switchdataD_08103a60`（源码 L12581）；9 项 `switchD_08103a48__caseD_0/1/2/3/4/4/4/7/8` 与源码 L12591..12608 标签逐字相同，标签地址 08103a84/88/8c/90/9a/9a/9a/94/98 = ROM 表项原值（跳表经 `mov pc,r0`，表项无 Thumb 位）。段内无 VRAM/PALRAM 槽。|
|C7a gCardFsDataBlock 处理|✅|Ghidra 0x0201e2b4 仅 `DAT_0201e2b4`（DEFAULT，7 处入边）；源码其它模块均已以 `gCardFsDataBlock` 引用（`01_vija_scene_text.s:3903/4054`、`11_effect_slot_puzzletext.s:31068`）。本段 KEEP + pin 不改 Ghidra 全局标签、与既有源码表示一致，决定成立。|
|C8 现名随动|✅（附备注）|20 份 plate、121 条 EOL 不含 `FUN_/DAT_/PTR_/LAB_` 与 16 个旧名；plate/EOL 中的全部标识符在源码/常量中有定义或属本段新名（`card_stats_table` 定义于 `data/card-stats.s:23`）。前段（0x080fdd3c..0x08102c6c）含旧名的 plate 逐一核对：L4102 `080ffbec`、L4424 `080ffe38`（phrase pair 2）、L8926 `08102034`（phrase pair 1）、L9004 `081020e0`、L9039 `08102124`、L9107 `081021ac`、L9133 `081021dc`、L9287 `0810230c`、L9334 `0810236c`、L9832 `081026f4`、L10138 `08102914` 及 EOL L9129 `081021d4`。两条 phrase pair 原文在源码中逐字存在（L8926、L4424），ApplyPlan 按列表顺序先替换短语再替换名称 token（`ApplyPlan.py:104` 整词正则），替换后语义与本段代码一致：`rebuild_sections_from_deck_record` = reset_sections_to_owned_cards + move_deck_record_cards_into_sections（记录卡移入区段 1..3，08103360..081033ba）+ 4 个视图重建（081030e0..081030f6）。其余为纯名称替换，替换后语义成立（如 L9334 `clear_section_card_list(s, 0)` 即清卡表，08103846..081038ec）。asm 其它模块无旧名。`constants/card_list.inc:81/90` 两条注释含旧名 `build_deck_slot_count_table`，提案 §五 已交 fixer 手动改。|
|C9 ASCII|✅|20 份 plate、121 条 EOL、comment_tokens 全 ASCII（逐字符检查）。`equ_comments` 中文只进 constants 源码注释。|
|C10 表与指针|✅|3 个比较器指针 `+1` = ROM 原值 0x08103ca1；跳表见 C7。|
|C11 函数语义|✅|16 个改名逐个与代码一致，4 个保留名（字段存取）与行为不矛盾（见逐函数核对）。|
|C12 证据|❌|关键结构有 file:line 与置信度，无零容忍词（grep 复核）。但提案 §一 与 4 份 plate 断言 “No callers found.” 为**错误事实**：我对 ROM 0..0x400000 做 Thumb BL 对解码扫描，四个入口均有直接 BL 调用，调用点位于 Seg-8 尚未反汇编的 `ROM_INCBIN 0x104ad4, 0x12c`（`asm/22_cardlist_scene.s:14802`）内，即 `dispatch_card_list_scene_state`（L14440，@081047e8）在 08104a86..08104a8e 以 `gCardListView+0x38 - 6`（r5 = gCardListView，`DAT_0810486c`）为下标的 16 项跳表 `08104a94..08104ad0` 的分支代码（objdump 复核）：`08104ad6 bl 0x08102fc4`（表项 0/1 → 08104ad4，+0x38 = 6/7）、`08104b08 bl 0x08103020`（表项 2 → 08104afa，+0x38 = 8）、`08104b0e bl 0x081030c4`（表项 3，+0x38 = 9）、`08104b16 bl 0x081030e0`（表项 4，+0x38 = 10）、`08104b1e bl 0x08103100`（表项 5，+0x38 = 11）。提案仅做了 4 字节 word（指针）扫描，未做 BL 扫描（`function-naming.md` 所述 pointer-scan 反模式）。见修改项 1–2。|
|C13 残留|✅|段内自动名定义 `DAT_`×118、`PTR_gPrng_08102eb8`、`PTR_card_stats_table_08103a54/08103adc`，共 121，与 slots 一一对应；另 ANALYSIS 跳表标签 `switchD_08103a48__switchdataD_08103a60` 由 pin 覆盖，与提案 §一 一致。|

### 逐函数核对（源码 `asm/22_cardlist_scene.s`）

- `08102c6c` → `move_card_copies_and_update_view_lists` ✅：08102c80 先 `move_card_copies_between_sections`；r9 循环 0..3，只处理 = dst（sp+8）或 = src（sp+0xc）的区段；`filter_deck_slot_candidates(s)` + `check_card_valid_for_deck_slot(s, card)` 为 0 则跳过（08102cc8..08102ccc）。src 分支：bsearch 命中后 `copies - n <= 0` 删除并后移、计数 -1 写 `0x0202f3a4 + src*2`（08102d6a..08102d92），否则减 n；dst 分支：命中则 `copies + n > 8` 置 9（08102f72..08102f80），未命中且计数 0 写条目 0、计数 1（08102e48..08102e6e），否则从 `gPrng+0x176`（= `gCallbackSearchLastIndex` 0x030001b6，`iwram.inc:64`）起比较扫描插入、计数 +1（08102e88..08102f58）。每个处理过的区段调 `build_deck_slot_count_table(s)`（08102fa4）。plate 与 EOL 一致。
- `08102fc4` → `save_card_list_to_deck_recipe` ✅（名）/ ❌（plate 末句）：+0x184（`0xc2<<1`）由 `build_card_list_slot_display_entries` 构建后 `copy_bytes_by_halfword(gCampaignSpriteCtxBase + r0*0x118, +0x184, 0x118)`，再置 `gCampaignSpriteCtxBase+0x41a0`（= 0x020053f0 = EWRAM_BASE+0x53f0）位 r0（08102fec..0810300a）。方向为写出，旧名 “load…mark_seen” 错。
- `08103020` → `load_deck_record_and_rebuild_sections` ✅ / ❌（plate 末句）：kind 0 校验位图、kind 1 校验 `0 <= r1 < get_card_data_format_id()`，三路填 +0x6c 后调 `reinit_deck_slots_and_data`（081030b2）。
- `081030c4` → `reset_sections_and_rebuild_view_lists` ✅ / ❌（plate 末句）。
- `081030e0` → `rebuild_sections_from_deck_record` ✅。
- `08103100` → `return_over_limit_copies_to_section0` ✅ / ❌（plate 末句）：`find_card_over_copy_limit` 驱动，区段 3/2/1 依次 `count_same_card_copies_in_section(s, c, sp)`，首个非 0 者 `move_card_copies_between_sections(0, s, buf[n-1], 1)`；三区段均 0 时退出（08103150 → 0810316e），之后重建 0..3。
- `08103188` → `write_card_inventory_category_nibble` ✅：`player_card_inventory_base + r0*2` 字节 bits7:4 ← r1。
- `081031a4` → `rebuild_section_view_list` ✅：filter → copy(s,1) → apply_card_obj_attr_by_type → qsort(+0x4ed4[s] 项, 比较器 0x08103ca1) → count table。`apply_card_obj_attr_by_type`（08103c3c..08103c7e）写 gCardListView+0x7c，比较器 08103cb2 读 +0x7c，plate “sort keys” 成立。
- `0810322c/08103244/0810325c/08103280` 保留 ✅：+0x29c（`0xa7<<2`）线性、+0x2a4（`0xa9<<2`）+ (r0*7+r1)*2。
- `0810329c` → `reset_sections_to_owned_cards` ✅：4 区段 `zero_deck_slot_range_by_type(s,0)`；卡号 1..0x897（`ble`，含端点）中库存半字 byte0 & 0xf 非 0 者写入 +0x2dc（`0xb7<<2`），张数 = byte0 bits3:0 移入条目 bits15:12（081032f8..08103306）；条目数 → +0x1a0c、张数和 → +0x1a14。
- `08103350` → `move_deck_record_cards_into_sections` ✅：+0x6c 记录三表 0x1c/0xbc/0xda（计数 0x18/0x19/0x1a）逐张 `move(1/2/3, 0, card, 1)`。
- `081033c4` → `build_deck_record_from_sections` ✅：清 +0x184 共 0x118 B，拷 0x17 B 名 + +0x83 字节到 0x17，区段 1..3 按张数展开卡号写入三表，计数写 0x18..0x1a；0x1a0e/0x1a10/0x1a12 为 +0x1a0c 表第 1..3 项。
- `08103524` → `load_deck_record_from_fs_by_index` ✅：`lookup_card_entry_by_index` 取 `card_deck_fs_path_table` 项（`01_vija_scene_text.s:3821..3829`），`load_card_fs_entry_to_struct(0, path)` 载入 `gCardFsDataBlock` 槽 0，`strncpy(dst, path+5, strlen-9)`，gSettings bits2:0 → 0x17，u32 计数 +0/+4/+8 → 0x18..0x1a，ID +0xc/+0xac/+0xca 经 `internal_card_id_to_card_id`。
- `081035f4` → `filter_section_cards_by_fields` ✅：清 gCardListView+0x7e，字段 (s,k)≥0 置位 k；条目数 +0x1a0c[s]；通过 `check_card_valid_for_deck_slot` 的条目连张数写入 +0x1a6c/0x3ccc/0x42cc/0x48cc；计数 → +0x4ecc[s]。区间连续性：0x1a6c+0x1130 = 0x2b9c、0x3ccc+0x200 = 0x3ecc、0x42cc+0x200 = 0x44cc、0x48cc+0x200 = 0x4acc，与布局表一致。
- `0810372c` → `copy_section_cards_to_view_list` ✅：r1≠0 源为过滤列表与 +0x4ecc，r1=0 源为卡表与 +0x1a0c；区段 0 0x1130 B，其余 0x200（`0x80<<2`）；计数 → +0x4ed4[s]。
- `08103820` → `clear_section_card_list` ✅：r1≠0 清过滤列表与 +0x4ecc[s]；r1=0 清卡表、+0x1a0c[s] 与 +0x1a14[s]（`adds r2,#8`，081038e6）。
- `081038fc` → `build_section_grid_list_and_category_counts` ✅：自 +0x1a34 + s*18 向下清 9 半字；区段 0 仅累加张数，区段 1..3 每张写一条 1 张的网格条目（`orr #0x10`，08103a04）；分类：`card_subtype_category_table[card_stats_table 字段 8]`（行 0xb 半字 = 0x16 B），r3 初值 -1，值 0/1/2/3/7/8 → 槽 0..5，4..6 与 >8 走 `caseD_4`（`cmp r3,#0; blt`）不计；等级字段 5：>6 → 8，5..6 → 7，1..4 → 6，≤0 不计；张数和 → +0x4edc[s]。

## 状态: NEEDS_FIX

## 修改清单

### #1 — C12 — 订正 4 份 plate 的调用者事实（plan.py `PLATES`）

把末句 `No callers found.` 分别替换为（ASCII，逐字）：

- `08102fc4`：`Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 6 or 7 (BL at 0x08104ad6, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).`
- `08103020`：`Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 8 (BL at 0x08104b08, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).`
- `081030c4`：`Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 9 (BL at 0x08104b0e, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).`
- `08103100`：`Called by the dispatch_card_list_scene_state jump-table case for gCardListView+0x38 = 11 (BL at 0x08104b1e, inside the ROM_INCBIN block 0x08104ad4..0x08104c00).`

（可选：`081030e0` plate 补 `Also called by the gCardListView+0x38 = 10 case (BL at 0x08104b16).`）改后重跑 `python output/ghidra-runs/F22-Seg-6/plan.py` 与只读 `ApplyPlan.py check F22-Seg-6`，须 `[PASS]`。

### #2 — C12 — 订正提案文字

1. §一 “入边 0 的四个函数……plate 写 “No callers found.”” 一段改为：Ghidra 入边 0，但 Thumb BL 扫描在 Seg-8 未反汇编块 `0x08104ad4..0x08104c00`（`dispatch_card_list_scene_state` 以 `gCardListView+0x38 - 6` 为下标的跳表分支）内找到直接调用：`08104ad6→08102fc4`、`08104b08→08103020`、`08104b0e→081030c4`、`08104b1e→08103100`；word 指针扫描结果可保留作补充。
2. §一 表 `081030e0` 行入边补 `08104b16`（未反汇编块内 BL）。
3. §五 “其中 20 处为本段 plate” 改为 “其中 13 处为本段 plate”（check.log 段内入口为 08102c6c/2fc4/3020/30c4/30e0/3100/31a4/329c/3350/35f4/372c/3820/38fc 共 13 处；前段 11 处 plate + 1 处 EOL，Seg-7 2 处，合计 27）。
4. §七 增一条：Seg-8 的 §5.2 块 `0x08104ad4..0x08104c00` 是 `dispatch_card_list_scene_state` 跳表 `08104a94` 的分支代码（含对本段 5 个函数的 BL），Seg-8 须按 R4 反汇编（入口 08104ad4/08104afa/08104b0e/08104b16/08104b1e/08104b26/08104b5c 等跳表目标），不可登记 §5.1。

## Reviewer Verdict: F22-Seg-6 = NEEDS_FIX(2 items)

## Mode A 复审

复审对象：提案 SHA256 `5b365a6660f5362f89c959c8befb8d2b3e263894d00231d7c88efcdeb53b8cca`、`plan.py` SHA256 `433f84d6e02df158c61afd35e0c19d46a1b67d40c756d57ae2453f5e30754d7b`、`plan.json` SHA256 `6f25809eadf28577a68c71fa3245839ca910284876068d8f5194731e8b85c000`（重跑 plan.py：`121 EQ 79/REF 32/KEEP 10, pins 18, renames 16, plates 20, new_eq 12, labels 0`，断言全部通过）；`check.log` 为 `[PASS] check slots=121 labels=0 renames=16 plates=20 Program_writes=0`，注释替换 27 处（与首审一致）。

|项|结果|记录|
|---|---|---|
|#1 plate 调用者|✅|`08102fc4/08103020/081030c4/08103100` 四份 plate 末句已逐字换为首审给出的 ASCII 句（BL 地址 08104ad6/08104b08/08104b0e/08104b1e，`gCardListView+0x38` = 6 或 7 / 8 / 9 / 11）；`081030e0` 追加 `Also called by the gCardListView+0x38 = 10 case (BL at 0x08104b16).`。上述 BL 地址与首审 objdump/BL 扫描结果相符。plates 中 `No callers` 为 0。|
|#2 提案文字|✅|§一 改为 BL 扫描结论并列出 4 处调用；§一 表 `081030e0` 行补 `08104b16`；§五 改为“其中 13 处为本段 plate”并列出 13 个入口及 11+1+2 的构成；§七 增 Seg-8 块 `0x08104ad4..0x08104c00` 须按 R4 反汇编的说明（含跳表目标入口）。|
|回归|✅|重跑独立核验脚本：130 个 word = 121 slots ∪ 9 跳表项，121 个值等于 ROM 字，9 个跳表 pin 与源码标签一致；类别计数 EQ 79/REF 32/KEEP 10、REF 目标分布、18 个 pin、16 个 rename、18 对 comment_tokens（两条整句替换仍居首）均与首审相同。20 份 plate 与 121 条 EOL 全 ASCII，无 `FUN_/DAT_/PTR_/LAB_`。提案 grep 零容忍词与 `[降级]/[跳过]/[待补全]` 为 0。|

遗留（非本段阻塞，fixer 落地时处理）：`constants/card_list.inc:81/90` 注释中的旧名 `build_deck_slot_count_table` 按提案 §五 手动改为 `build_section_grid_list_and_category_counts`。

## 状态: PASS

## Reviewer Verdict: F22-Seg-6 = PASS

## 落地验收（2026-12-12）

- 写入前完整备份工程（`.rep.bak-20261212-f22-seg6-db15`、`.gpr.bak-20261212-f22-seg6`），段内 0 个原始块。只读检查通过后 `apply`：121 个池槽、79 个 equate 绑定、32 条 USER DATA 引用、16 个函数改名、20 份 plate、27 处注释同步（含两处整句）。
- 重导出后仅模块 22 变化，投影冲突为零，18 项钉住。`constants/card_list.inc` 新增 12 个常量，并把两条旧注释中的 `build_deck_slot_count_table` 改为现名。
- ROM 标签候选经隔离构建 44 步 PASS；`export_all.py` 44/44，`fc /b` 无差异，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。`ref_scan.py diff` 无新增原始块。CSV 同步 16 行，`doc/dev/eval/` 写入 20 份段内 plate，段外 11 份记号同步。

本地验收记录位于 `output/ghidra-runs/F22-Seg-6/`。
