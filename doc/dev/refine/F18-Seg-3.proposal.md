# Refine Proposal: F18-Seg-3 [080d7c88..080d8a88)

日期: 2026-11-29. 仅executor方案, 不授权Program写入/保存/源码落地/构建/Git.

## 段测绘

- 连续3584B, 18个完整Function, 87word/87源码自动名, raw0.
- 91 literal LDR, 99 BL/29个直接callee, 58个高寄存器.hword, 97普通LAB, 16处32B零对齐均保护.
- 源码单位3552B加32B对齐完整重构ROM; 每个Function body hash逐ROM核对.

- 0x080d7c88 tick_pack_info_card_scroll_step; body=70B.
- 0x080d7cd8 tick_pack_info_card_select_toggle; body=212B.
- 0x080d7dbc tick_pack_card_info_selection_input; body=292B.
- 0x080d7ef4 tick_pack_card_info_label_vram; body=66B.
- 0x080d7f3c tick_pack_card_info_input_with_scroll; body=372B.
- 0x080d80d4 tick_pack_card_info_overlay_scroll; body=68B.
- 0x080d811c tick_pack_card_info_confirm_input; body=82B.
- 0x080d8178 tick_pack_card_info_scroll_interp; body=50B.
- 0x080d81b0 tick_pack_card_info_fadein_bg_a; body=324B.
- 0x080d8330 tick_pack_card_info_fadein_bg_b; body=330B.
- 0x080d84b8 tick_pack_frame_delay_counter; body=66B.
- 0x080d8504 tick_pack_card_select_step; body=48B.
- 0x080d853c build_pack_card_select_slot_data; body=422B.
- 0x080d8704 shuffle_pack_card_select_slots; body=186B.
- 0x080d87d0 init_pack_confirm_panel_overlay; body=44B.
- 0x080d8804 init_duel_puzzle_result_text_overlay; body=70B.
- 0x080d8868 tick_pack_card_flip_wait; body=54B.
- 0x080d88a8 tick_pack_card_reveal_slot_loop; body=448B.

## 数据块分类 (Rule 2/3)

本段无ROM_INCBIN/.byte. 外部当前4个回调的真实正引用表必须整表处理:

| 块 | raw / THUMB1 | 判定 | 消费者与保护 |
|---|---|---|---|
| [09e49480,09e494a8),40B | base raw=1 (080d8d78), odd=0 | R7 carve | 9个既有Thumb pointer及NULL; 前NULL DWORD和后4B完整保持 |

## 符号化计划 (R1/R2/R3)

30 EQ /12 REF_ADD /45 REF_PRESERVE. 外部080d8d78另增1条USER DATA, 保留其DEFAULT名/ID/namespace. 87源+2全局+1表base共90新USER, 全90个DEFAULT替换, 无EMPTY; 92个primary动作地址含2函数改名. 完整逐槽before/after见slots.md和唯一primitive.

### EQ_SLOTS

复用9已有同域名, 新建6numeric, 全部值/同值aliases/每个消费者PC已核. 两个0x6fc基址不混用: 当前UI+6fc写stream pointer, 复用PACK_DESCRIPTOR_TABLE_PTR_OFF; scene+6ee是UI+6fa的索引.
- 复用 BG_CONTROL_PRIORITY_CLEAR_U16_MASK=0xfffc; constants/gba_mem.inc:173.
- 复用 BLEND_ALPHA_BOTH_FULL=0x1010; constants/gba_mem.inc:174.
- 复用 GSETTINGS_OFFSET=0x6c2c; constants/name_input.inc:18.
- 复用 PACK_ALL_LAYER_BLEND_CONTROL=0x3f3f; constants/card_info.inc:2356.
- 复用 PACK_DESCRIPTOR_TABLE_PTR_OFF=0x6fc; constants/card_info.inc:2331.
- 复用 PACK_OPENING_BLEND_CONTROL=0x1748; constants/card_info.inc:2355.
- 复用 PACK_SCENE_FLAGS_OFF=0x724; constants/card_info.inc:2333.
- 复用 PACK_SCENE_RECORD_INDEX_REL_OFF=0x6ee; constants/card_info.inc:2329.
- 复用 PACK_SCENE_TEXT_FLAGS_FROM_SCROLL_OFF=0x719; constants/card_info.inc:2354.
- 新建 GAME_STR_SAVING_WARNING_ID=0x000013f6; constants/card_info.inc. 同值旧名不描述当前领域, 不把卡ID借给字符串或寄存器.
- 新建 PACK_CARD_SAMPLE_DUPLICATE_RETRY_LIMIT=0x000003e7; constants/card_info.inc. 同值旧名不描述当前领域, 不把卡ID借给字符串或寄存器.
- 新建 PACK_CARD_SAMPLE_ID_U16_MASK=0x0000fff0; constants/card_info.inc. 同值旧名不描述当前领域, 不把卡ID借给字符串或寄存器.
- 新建 PACK_RARITY_STREAM_END_FROM_SCENE_OFF=0x000006f4; constants/card_info.inc. 同值旧名不描述当前领域, 不把卡ID借给字符串或寄存器.
- 新建 PACK_SAVING_TEXT_DIMENSIONS=0x0010001e; constants/card_info.inc. 同值旧名不描述当前领域, 不把卡ID借给字符串或寄存器.
- 新建 PRNG_RAND15_RESULT_MASK=0x00007fff; constants/card_info.inc. 同值旧名不描述当前领域, 不把卡ID借给字符串或寄存器.

### REF_SLOTS

- 保留15个既有USER目标名/ID/类型/refs. gFsDecompBuf与gVijaState均为共享内存, 仅说明本段候选池/rarity stream职责, 不重命名共享全局.
- 新建player_card_inventory_base@02000006, 每cardID2B/low4数量; card_catalog_last_id_u16@095b7cca, u16=2080. 后者位于已结构化card-image-index最后半字, 不切资产/不改类型. GNU分别放ewram.inc与card_info.inc.
- 全53个外部同值literal refs_from均空, source为45 DAT/7 DWORD/1 USER, 没有PTR源派生. 42外部word只保护, 不做未来R2/PLATE. 完整实际exporter AST后续仍须独立核出源码允许范围.

### FUNC_RENAME
- 080d8704 shuffle_pack_card_select_slots -> sample_pack_card_select_slots; even indeg=2, odd indeg=0.
- 080d8804 init_duel_puzzle_result_text_overlay -> init_pack_saving_text_overlay; even indeg=0, odd indeg=1.

- 080d8704是按候选抽样写输出, 不是in-place Fisher-Yates. 重复第1000次后仍接受, 不声称保证无放回; void返回.
- 080d8804原始13F6串是Saving警告, 30x16是文本区域尺寸, 不是XY或duel-puzzle结果文本.
- 唯一080d8805 DEFAULT +1自动显示名同步, 原ID/source/namespace/type保持, 不调用setter/不创建PTR源.

### PLATE (R5)

21条完整ASCII PLATE:18本段+必要D8A88/D8D4C/DC6BC, 最大475字符. 另87word EOL+8instruction EOL+1外literal EOL, 共117comments. 未来函数仅必要现名传播/类型单位订正, 名/ABI/body/R2保持.
- D853C只消费r0 packID/r1 tierMask, r2/r3不消费; r10是内部常量1. 候选4B stride只更新低16, 高16保持.
- D8868写DISPCNT bit12, 不是BLDALPHA.
- DC6BC方向实证: balance>=cost进入13F3确认并返回1;不足13F2返回0;未选13F4返回0. 所有路径创建30x16文本, 仅确认路径以输入tileIndex<<5+06010000绘YES/NO.

## carve计划 (R7)

- 完整[09e49480,09e494a8) -> pack_card_reveal_step_callbacks. 9项.word fn+1及NULL .word0, 仅NULL@09e494a4新增DWORD4; 9pointer及其DEFAULT odd DATA核心字段保持.
- 原incbin(1E49480,88C)变为40B结构和剩余(1E494A8,864). 前一NULL DWORD/后边界及其余字节、LF逐字保护.
- 后5callback只保护完整Fn与pointer, 不提前处理其R2/名称.

## disasm计划 (R4)

无. 不新增Function、不改body/ABI/flow/TMode/override.

## 新增constants /全局

GNU equate8=6numeric+2address, 结构ROM label1另列. Registry真实AST11REPLACE+10地址序APPEND1938->1948; 两CSV各2name cell/TXT2, body lengths0.

## 5.1登记

新增0. 本段raw0, 原模块5raw/2574B全部保留到所属段分类, 不在本段作5.1判定.

## 消费者证据 (R6/R8)

- 所有87word的91个LDR PC、寄存器、file:line在primitive.words中逐项列出, confidence high.
- Saving及确认/失败/未选/YES/NO的六语言原始bytes、row/relative pointer/ROM SHA见f18-seg3-r6-r8-evidence-partial-v2.json. 继承原已目视图形资源, 没有新graphics语义命名或运行时截图声明.
- 51个pack records与rarity编码逐ROM解码; 不承诺随机概率/均匀性.

## 完整前态与红线

唯一Before3 SHA256 30dc7d30e0b95b178f54693c0995686de8fcc0a96b9f60fb0e24d5c516746efd. Scope3/实际Main2/Props1/Tiny2绑定. 526Fn/2656word/25110Main slots/25169状态union/411targets; Props55285; Tiny41679/2251edges/21376incoming. 9table+后边界10odd均有真实rows/typed edges.
旧17四字段、既有Seg1/2全部body/ABI和未批准metadata精确保留. 新90USER ID须实际distinct/disjoint, 不假定连续. 全局预期39018static/45444dynamic/84462总数, Fn5414. 实施由Root做完整POST/回滚/唯一保存/独立后验/49资产/33554432B整ROM验证; 本executor不执行.

## 求助

none.
