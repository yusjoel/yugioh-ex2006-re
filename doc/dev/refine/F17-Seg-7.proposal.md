# Refine Proposal: F17-Seg-7 [080d1bb4..080d2ef4)

日期: 2026-11-27.

## 段测绘

- 严格地址范围[080d1bb4,080d2ef4), 4928B, 7函数, 120原word, 105残留自动数据名, 5raw共2662B.
- R4新增115DWORD后235槽; 100原literal LDR加121新READ共221消费者. 28个原.hword高寄存器MOV已解码. 68原普通LAB中D29F4是已引用case5/reset出口并获Root明确USER改名, 其余67名字/ID/namespace保持.
- 唯一权威原语: output/refine-run-20261120-f17/f17-seg7-semantic-primitives-v1.json. Root完整fresh-before1三树及只读nativePseudo已通过, source274/DB15均精确保持. executor Program/source/build/Git操作0.

| 入口 | 原名 | 结果名 | 源码 |
| --- | --- | --- | --- |
| 080d1bb4 | dispatch_zone_card_anim_by_type | rebuild_zone_card_list_for_filter | asm/17_duelfield_pack_frame.s:12206 |
| 080d2390 | tick_zone_card_anim_state | tick_zone_card_list_filter_input | asm/17_duelfield_pack_frame.s:12489 |
| 080d25e0 | check_field_scroll_phase_ready | check_field_scroll_phase_ready | asm/17_duelfield_pack_frame.s:12803 |
| 080d2634 | update_zone_anim_queue_entry | remove_zone_list_aux_record | asm/17_duelfield_pack_frame.s:12852 |
| 080d2690 | dispatch_zone_card_anim_by_subtype | tick_zone_card_list_field_view | asm/17_duelfield_pack_frame.s:12906 |
| 080d2a08 | dispatch_zone_card_anim_by_type_alt | tick_zone_card_list_description_window | asm/17_duelfield_pack_frame.s:12953 |
| 080d2c60 | tick_zone_card_detail_view | tick_zone_card_list_info_page | asm/17_duelfield_pack_frame.s:13052 |

## 数据块分类 (Rule 2/3)

| 块 | 全ROM所有半字地址raw/odd命中 | 真实消费者 | 判定 |
| --- | --- | --- | --- |
| 080d1c2c size1442 | 21/11 | 前置even mov-pc表真实指向块内case, 递归Thumb与PC-relative literal READ完整覆盖 | R4 inline代码/池字结构化 |
| 080d21fc size12 | 1/0 | 隐藏case中PC-relative LDR真实读此inline pool; 绝对地址字节偶合不充作指针 | R4 inline代码/池字结构化 |
| 080d220c size4 | 0/1 | 隐藏case中PC-relative LDR真实读此inline pool; 绝对地址字节偶合不充作指针 | R4 inline代码/池字结构化 |
| 080d26d8 size796 | 10/3 | 前置even mov-pc表真实指向块内case, 递归Thumb与PC-relative literal READ完整覆盖 | R4 inline代码/池字结构化 |
| 080d2abc size408 | 9/2 | 前置even mov-pc表真实指向块内case, 递归Thumb与PC-relative literal READ完整覆盖 | R4 inline代码/池字结构化 |

全ROM每个raw半字地址及其odd值在所有byte offset扫描, 不仅检查块入口. 真even表共有21case项, 20目标在raw内, 另一目标D29F4已是现有指令. 其余资产中的even/odd值偶合完整保留在raw-all-halfword-refscan-partial-v1, 不转成新回调引用. 七函数入口全ROM raw/THUMB1均0, 当前仅由直接控制流消费.

3个ROM_INCBIN逐Thumb可达代码分成26精确span共1057指令/2174B. 5raw同时包含115池字/460B与14处2B零对齐/28B. D21FC12B和D220C4B两个.byte块是4个真实literal DWORD, 原生before均undefined, 不臆定array. 五块全部处理, 不新增5.1.

## 符号化计划 (R1/R2/R3)

完整235槽见[F17-Seg-7.slots.md](F17-Seg-7.slots.md), 每槽ROM值/字节/精确消费者/新USER名/ASCII EOL均列出. 所有值与原ROM小端4B一致.

- EQ127; REF108=82新增USER DATA和26完整保留. 26既有含24even switch DATA以及gPrng/WIN0H两个USER DATA, operand0与primaryTrue保持.
- 创建235 literal USER、31 target USER, 三tablebase与首word共享primary减3, 再创建47 branch-join USER, 共310新USER. 六Function仅改名, 总316唯一primary地址.
- 21case语义名及47真实join语义名由原语target_plans/join_plans冻结. D29F4唯一已存在LAB目标明确变化, 其余67普通LAB保持. 不显式删除symbol, 不改namespace, 不修改未声明ABI.

### 新建6个numeric equate

| 名称 | 值 | 文件 | 消费者槽 |
| --- | --- | --- | --- |
| ZONE_CARD_LIST_FOOTER_MAP_SIZE | 0x00000119 | constants/duel_field.inc | 080d1dc0,080d2318,080d2360 |
| ZONE_CARD_LIST_FRAME_MAP_SIZE | 0x00000e19 | constants/duel_field.inc | 080d2984,080d29c4,080d2e5c,080d2ea4 |
| DUEL_FIELD_MAIN_WIN_H_BOUNDS | 0x000028f0 | constants/duel_field.inc | 080d2840,080d2b0c,080d2c48,080d2eac |
| DUEL_CTX_LIST_AUX_RECORDS_PREBASE_OFF | 0x00002dfe | constants/duel_field.inc | 080d2660 |
| DUEL_CTX_LIST_ACTION_PHASE_OFF | 0x00002f4e | constants/duel_field.inc | 080d26b4,080d26e0,080d2760,080d27e4,080d2800,080d2844,080d29d0,080d29f0,080d2a04,080d2c80,080d2d4c,080d2eb4,080d2ef0 |
| DUEL_CTX_LIST_DESCRIPTION_PHASE_OFF | 0x00002f4f | constants/duel_field.inc | 080d2a98,080d2b28,080d2b44,080d2bb8,080d2bf0,080d2c14,080d2c50 |

### 复用20个numeric equate

| 名称 | 值 | 文件 |
| --- | --- | --- |
| DUEL_FIELD_UI_EFFECT_FLAGS_OFF | 0x00000215 | constants/ewram.inc |
| DUEL_FIELD_PRNG_ANIM_FLAG_OFF | 0x00000222 | constants/ewram.inc |
| PLAYER_BLOCK_STRIDE | 0x00000868 | constants/ewram.inc |
| FIELD_BACKGROUND_WIN_V_BOUNDS | 0x00001878 | constants/duel_field.inc |
| DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF | 0x00002e42 | constants/duel_field.inc |
| CARD_DESCRIPTION_WININ_FLAGS | 0x00002f3f | constants/duel_field.inc |
| DUEL_CTX_LIST_STEP_OFF | 0x00002f4d | constants/duel_field.inc |
| DUEL_CTX_LIST_TARGET_CONTROL_OFF | 0x00002f50 | constants/duel_field.inc |
| DUEL_CTX_ZONE_STATE_OFF | 0x00002f51 | constants/ewram.inc |
| DUEL_CTX_LIST_CONTROL_2F53_OFF | 0x00002f53 | constants/duel_field.inc |
| DUEL_CTX_LIST_CONTROL_2F54_OFF | 0x00002f54 | constants/duel_field.inc |
| DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | 0x00002f56 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | 0x00002f57 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | 0x00002f58 | constants/duel_field.inc |
| CARD_DESCRIPTION_WIN0H_BOUNDS | 0x00004ccc | constants/duel_field.inc |
| DISPCNT_WIN0_WIN1_CLEAR_MASK | 0x00009fff | constants/gba_io.inc |
| DISPCNT_WIN0_CLEAR_MASK | 0x0000dfff | constants/gba_io.inc |
| DUEL_FIELD_DETAIL_CACHE_INVALID | 0x0000ffff | constants/duel_field.inc |
| DUEL_CTX_LIST_TARGET_CODE_CLEAR_MASK | 0xffe01fff | constants/duel_field.inc |
| DUEL_CTX_LIST_COUNT_FIELD_CLEAR_MASK | 0xffffe01f | constants/duel_field.inc |

R1对当前source274全部6652个.equ及13个.set共6665定义完整求值, 无失败. 119现有同值op-ID与result-font offset不表示当前25x1 map尺寸; 28F0旧VIJA intro别名不表示当前field/list WIN0及description WIN1共同视口, 新建当前域名称. E19为25x14, 不是裸tile_count. 其余新字段无同职责同值别名. 六新GNU numeric也恰是六个native缺失EQ, 复用20项已有native EQ完整保留其余refs.

### 新建7个address equate和既有label复用

| 目标 | 名称 | GNU文件/表达式 |
| --- | --- | --- |
| 02022b60 | zone_card_list_filtered_records | constants/ewram.inc / 0x02022b60 |
| 020230ad | zone_card_list_step | constants/ewram.inc / 0x020230ad |
| 0600f08a | zone_card_list_frame_map_body_dest | constants/gba_mem.inc / 0x0600f08a |
| 0600f3ca | zone_card_list_frame_map_footer_dest | constants/gba_mem.inc / 0x0600f3ca |
| 0988b402 | zone_card_list_frame_map_small_footer | constants/rom_data.inc / zone_card_list_frame_map_small+0x28a |
| 0988b6be | zone_card_list_frame_map_large_footer | constants/rom_data.inc / zone_card_list_frame_map_large+0x28a |
| 09e4f1c4 | card_subtype_category_table | constants/rom_data.inc / 0x09e4f1c4 |

15个既有USER目标保持. card_stats_table明确复用data/card-stats.s:23现有结构化label, before /dword及USER元数据不动. 两frame map基址复用现有equate; footer是map+650的25x1最后行. 三even case表和21case在asm17定义, 不额外造重复address equate.

card_subtype_category_table是多个pack/icon/frame/deck-count/sort消费者共享的u32 subtype类别表, 不限定zone-list. zone_card_list_step是DuelCtx+2F4D共享u8 field, 同时用于filter-input及sorted-view phase. 19个既有段外ANALYSIS DATA/PARAM/WRITE引用保持type/source/operand/primary, 只投影目标primary元数据. 源码段外word表达式不得随global名字扩改.

### FUNC_RENAME与PLATE (R5)

6改名证据、native入度/incoming和文档签名在原语FUNC_RENAME. 264完整Fn逐PLATE/EOL扫描6旧名及FUN地址同义名, 命中7PLATE/0EOL. 6当前完整重写加F1E6F4/D3820/D4268三外部R5, 再加Root批准EE3A8参数单位窄补, 共10PLATE; D25E0沿用Seg6已准确plate. 235word EOL+10PLATE共245ASCII注释, 最长431字符. 外部D2EF4已有u32文档/ABI保持.

EE3A8补正: r2低8宽/高8高, bank=u8(r3), 第五参tile_add取u16; 源连续, 目标row stride40. 仅当(src&3FF)!=0才写u16(((src+tile_add)&FFF)|((src&F000)+(bank<<12))). bank不是4bit截取, tile-add不是palette mask, skip也不是src整entry等于0. 只改现有PLATE/registry, ABI/code/refs不变. R5-scope-supplement-final-v1明确批准, 原scope1与三输入字节未改.

## carve计划 (R7)

不切rom.s, 不在后地址段carve共享表或图形. 两inline .byte literal池随所属R4 materialization变成带USER/EQ/REF的DWORD, 不是外部回调表. case表值由mov pc,r0消费且保持偶地址, 不添加THUMB+1.

## disasm计划 (R4)

完整26个end-exclusive代码span、1057个instruction start与115pool/14pad在原语R4. 按真实case/branch目标逐stub, 仅2174B代码TMode设1. DWORD与pad均留TMode0, pool/pad不加入body. 原有D2208类型保持, 额外新增READ@D21A4与原READ并存.

| 父Fn | before代码B | 新代码B | after代码B/ranges | after body SHA256 |
| --- | --- | --- | --- | --- |
| 080d1bb4 | 410 | 1264 | 1674/14 | 283332b670ce3f6077e2ee3c2671462d7a57d6e126cf7f7ef8262a9490ad16af |
| 080d2690 | 46 | 616 | 662/12 | 54e70e9d1a2878ae6112bbc55461f76c71eaf8144232d2c7b1df90008d627dd6 |
| 080d2a08 | 132 | 294 | 426/10 | 4bc98f146c6b1a1cd4cf513f0b3703705f93aab6f273c326039fb00e0b65acd8 |

body_ranges全部end-exclusive, 只对三个父体做规范化并集, 所有旧body字节保护. 229新DEFAULT refs=121READ+47conditional jump+31unconditional jump+30CALL, 均primaryTrue. BL真实native getFlows包含callee, 使用Root actualPseudo.property_template, 不把只用于CFG遍历的空call分支数组当native flows. 无createFunction、无computed-switch flow和flowoverride.

全段最终代码3928B+235word940B+零对齐60B=4928B; 原有16处2B对齐和新增14处2B均保留. 模块133Function不变, 当前1402word变1517word. 执行验收后剩余数据auto预计351, raw2/56B仅属于后续Seg9; 这些只是静态预期, 最终进度由Root真实验收决定.

## 消费者证据 (R6)

- asm/17_duelfield_pack_frame.s:12206及R4 D1C2C..D21CE: 原/过滤列表、窗口/count/selection重建和图像/图标/detail/footer. subtype从u16[card_stats_table+22*cardID+16]取, shared类别表映射当前六过滤值0/1/2/3/7/8. normal类别也包括Token. high.
- asm17:12489 @D2390..D25E0: filter键盘和三step, 每条返回1. high.
- asm17:12852 @D2634..D2690: full r0对u16 aux entries, u8 count, 首命中移除压缩; r1入口覆盖, 不是入参. high.
- asm17:12906及R4 D26D8..D29F4: held L场地查看及列表恢复, phase5/default完成0. high.
- asm17:12953及R4 D2ABC..D2C54: 描述窗口packed几何、两window和BLDY0..8/8..0, phase0..6活动1/default0. high.
- asm17:13052 @D2C60..D2EF4: 完整card-info页面往返与field重建, 0..3活动1/default0. high.
- asm/20_anim_jp_tileblit.s:9132 @EE3A8全body: map尺寸/skip/add/bank/stride精确单位. high.
- asm/01_vija_scene_text.s:3743 F1E6F4及asm17:14613 D3820/15989 D4268: 段外R5全body已读. high.
- 235逐槽READ PC、冻结来源和Root native before在slots与原语逐项绑定, 新代码Root实际只读Pseudo1057/2174/229全核. high.

## R8图形核对

f17-seg7-r8-evidence-final-v1.json已绑定实际view_image和逐tile/palette/map ROM SHA. 两25x14 frame、两25x1 footer按31tile atlas988AD78、BGbank11 palette988B158与tile-add386重建. small footer菱形条, large footer带端帽横向箭头. Footer源=map+650, 目标bodyF08A是row2/col5, footerF3CA是row15/col5, 目标stride64. 子类型类别表前15u32和card-stats结构化字段验证过滤含义, 不臆造图标效果名.

## 观察闭包与SourcePlan约束

fresh完整264Fn/1522word/5650state/224target, Props35492行和2239显式PC(848Instr+1391NULL), Tiny19909行/2114edges/17741incoming/5650seeds. 新115DWORD全部460B及含+4边界的487地址、14pad全部28B显式Main和Tiny同集; Props包含于Main. 原saved6所有Main/Props/Tiny子集全字段保持. typed仅24source/24target元数据更新, 拓扑及type/source/operand/primary保持.

SourcePlan必须继承saved6实际332pins, 真实exporter AST前1402/后1517word, 新115word以3incbin+2.byte字节锚不伪造before.word. 初步实际AST已证235中226native/9VRAM fallback, 段外module表达式变化0; 正式SourcePlan待语义PASS再独立subset核. 68code label变化需区分65块内、2旧code新join和1旧LAB改名, 18旧匿名word新增label; R4逆操作须精确恢复5raw. Root独占所有实际Program/source/export/build/ROM逐字节验证与提交.

## 新增constants / 全局

6numeric置duel_field.inc; 7address置ewram2/gba_mem2/rom_data3. 235slot/31target/47join按3共享tablebase去重得310新USER. 不新建存储、不增Function, 数据表/图形不越过当前地址序carve.

## 5.1登记 (Rule 3)

无. 五raw均有真实even table控制流或PC-relative literal READ, 本段不能留下ROM_INCBIN/.byte裸块.

## 求助

无. 所有语义有high置信度证据; native字段/bytes/skip/Null集合以Root正式before权威, SourcePlan独立验收后才进入落地.
