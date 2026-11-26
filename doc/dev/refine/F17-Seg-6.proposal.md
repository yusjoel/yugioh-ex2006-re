# Refine Proposal: F17-Seg-6 [080d1088..080d1bb4)

## 段测绘

- 严格地址范围[080d1088,080d1bb4), 2860B, 3函数, 78原word, 69残留自动数据名, 2个raw块共326B.
- R4后新增4word, 共82槽; 83原literal LDR加4新LDR. 72个原.hword高寄存器MOV, 连同已文本化操作共97个high-register操作; 59个原普通Global LAB保持.
- 唯一正式原语: output/refine-run-20261120-f17/f17-seg6-semantic-primitives-v3.json. before为Root fresh完整Main/Props/Tiny及只读Pseudo, source269/DB15精确保持.
- native82槽primary为67DEFAULT与15None; 69原auto另含两个raw入口. 新USER100, 函数rename3, 共103个唯一primary地址. 参数签名只文档化.

| 入口 | 原名 | 结果名 | 源码 |
| --- | --- | --- | --- |
| 080d1088 | render_zone_card_anim_oam_frame | render_zone_card_list_cursor_oam | asm/17_duelfield_pack_frame.s:10749 |
| 080d136c | render_zone_card_anim_oam_with_base | render_zone_card_list_entries_oam | asm/17_duelfield_pack_frame.s:11122 |
| 080d1b2c | render_zone_card_anim_dual_pass | render_zone_card_list_oam | asm/17_duelfield_pack_frame.s:11959 |

## 数据块分类 (Rule 2/3)

| 块 | ref-scan raw / THUMB1 | 判定 | 理由 |
| --- | --- | --- | --- |
| 080d174c size28 | 候选入口合计5/0 | R4 disasm | 原生even表真实指向逐case入口; mov pc,r0保持Thumb. |
| 080d19cc size298 | 候选入口合计8/0 | R4 disasm | 原生even表真实指向逐case入口; mov pc,r0保持Thumb. |

D174C块28B全为代码; D19CC块298B由276B代码、4个DWORD共16B及3个2B零对齐共6B构成. 两块共142条指令304B, 不是新函数. 全ROM每个候选入口raw/odd命中地址及字节在raw-refscan-partial-v1与R4-static-plan-partial-v1冻结. 另对17个ROM/table/case/函数目标全ROM扫描; 字节偶合命中不当作函数指针表. 不新增5.1登记.

## 符号化计划 (R1/R2/R3)

82槽完整值/消费者/新名/ASCII EOL见[F17-Seg-6.slots.md](F17-Seg-6.slots.md). EQ51, REF31(11ADD/20PRESERVE), RENAME-only0. 原20个DATA保持operand/type/source/primary, 其中5个gPrng USER与15个switch DEFAULT. 4新pool创建/dword, 其余类型保留.

### 新建12个numeric equate

| 名称 | 值 | 文件 | 消费者槽 |
| --- | --- | --- | --- |
| DUEL_CTX_LIST_STYLE_SELECTOR_PACKED_OFF | 0x00002f52 | constants/duel_field.inc | 080d1368,080d19a4 |
| DUEL_CTX_LIST_VISIBLE_SELECTION_PACKED_OFF | 0x00002f56 | constants/duel_field.inc | 080d1204,080d152c |
| DUEL_CTX_LIST_AUX_ICON_SELECTIONS_OFF | 0x00002e42 | constants/duel_field.inc | 080d1614,080d1994 |
| ZONE_CARD_LIST_FIXED_MARKER_XY | 0x0080007c | constants/duel_field.inc | 080d1354,080d1b28 |
| ZONE_CARD_LIST_SECONDARY_ARROW_TILE | 0x00000141 | constants/duel_field.inc | 080d1228 |
| ZONE_CARD_LIST_RECORD_MARKER_ATTR_HIGH_BITS | 0xffffa400 | constants/duel_field.inc | 080d198c |
| ZONE_CARD_LIST_ZONE_BADGE_TILE_BASE | 0x000002b2 | constants/duel_field.inc | 080d1998 |
| ZONE_CARD_LIST_EFFECT_BADGE_TILE_BASE | 0x000002f2 | constants/duel_field.inc | 080d19a0 |
| ZONE_CARD_LIST_STYLE2_ICON_ATTR2 | 0x000025a4 | constants/duel_field.inc | 080d1a14 |
| ZONE_CARD_LIST_STYLE3_ICON_ATTR2 | 0x000005a6 | constants/duel_field.inc | 080d1a34 |
| ZONE_CARD_LIST_STYLE4_ICON_ATTR2 | 0x000025a8 | constants/duel_field.inc | 080d1a54 |
| ZONE_CARD_LIST_STYLE5_ICON_ATTR2 | 0x000005aa | constants/duel_field.inc | 080d1a78 |

### 复用5个numeric equate

| 名称 | 值 | 文件 |
| --- | --- | --- |
| DUEL_CTX_LIST_CONTROL_2F53_OFF | 0x00002f53 | constants/duel_field.inc |
| DUEL_CTX_LIST_CONTROL_2F54_OFF | 0x00002f54 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_LO_OFF | 0x00002f57 | constants/duel_field.inc |
| DUEL_CTX_LIST_ENTRY_COUNT_HI_OFF | 0x00002f58 | constants/duel_field.inc |
| DUEL_CTX_ZONE_STATE_OFF | 0x00002f51 | constants/ewram.inc |

R1对当前source269的6638个.equ及13个.set共6651定义完整求值, 无未解. 141的CARD_DISPLAY_FRAME_MIDDLE_ROW_LEFT_TILE属于BG框边, EQUIP_CARD_DISPLAY_SUB_ID_141属于op31子ID; 当前消费者使用OBJ cyan side-arrow, 因此新建精确域别名. FFFFA400保留32位原值, writer取u16后A400表示palette10/priority1. 所有u16的LSL19/LSR24保留bits12:5共8位.

### REF目标与同址primary

| 目标 | 名称 | GNU动作 | native动作 |
| --- | --- | --- | --- |
| 02020160 | gDuelCtx | REUSE_EXISTING_EQU constants/ewram.inc | PRESERVE_EXISTING_USER_PRIMARY |
| 03000040 | gPrng | REUSE_EXISTING_EQU constants/iwram.inc | PRESERVE_EXISTING_USER_PRIMARY |
| 080d1738 | zone_card_list_zone_badge_case_table | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d174c | zone_card_list_zone_badge_case_b | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1752 | zone_card_list_zone_badge_case_c | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1756 | zone_card_list_zone_badge_case_d | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d175c | zone_card_list_zone_badge_case_e | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1762 | zone_card_list_zone_badge_case_f | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d19ac | zone_card_list_record_marker_case_table | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d19cc | zone_card_list_record_marker_case_0_1 | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d19f8 | zone_card_list_record_marker_case_2 | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1a18 | zone_card_list_record_marker_case_3 | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1a38 | zone_card_list_record_marker_case_4 | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1a58 | zone_card_list_record_marker_case_5 | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1a7c | zone_card_list_record_marker_case_6 | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 080d1aba | zone_card_list_record_marker_case_7 | DEFINE_ASM_LABEL asm/17_duelfield_pack_frame.s | CREATE_GLOBAL_USER_PRIMARY |
| 09e493c0 | zone_card_list_header_palette_banks_a | NEW_ADDRESS_EQU constants/rom_data.inc | CREATE_GLOBAL_USER_PRIMARY |
| 09e493d0 | zone_card_list_header_palette_banks_b | NEW_ADDRESS_EQU constants/rom_data.inc | CREATE_GLOBAL_USER_PRIMARY |

两tablebase D1738/D19AC也是首word槽, 共用一个USER primary, 不重复创建. 12case与4join显式USER, 其余59普通LAB与ID/namespace全部保留; D1AF6原LAB保持. 新ROM目标2为u16 palette bank索引数组, 不是color数据; 当前仅address equate, 不在后地址段执行carve.

### FUNC_RENAME及PLATE (R5)

3当前函数改名. native入度与完整incoming列表在原语FUNC_RENAME逐项记录. 全247完整Fn的PLATE/EOL检索3旧名和FUN地址同义名, 命中5PLATE/0EOL; 6条PLATE覆盖这5处及D136C完整职责重写. 段外仅F94398/D25E0/D2EF4这3条, 压缩为ASCII且最多500字符. D1088 styles1/2是箭头X位移1像素, 不是visibility blink. D25E0按body纠正0、1..5、6..38、39..71、>71区间.

## carve计划 (R7)

无rom.s切割, 无THUMB回调表. 现有even computed-goto表保持偶地址, 不添加+1.

## disasm计划 (R4)

6段精确代码范围均为end-exclusive:

- [080d174c,080d1768) THUMB, 按各case入口逐stub解码.
- [080d19cc,080d1a12) THUMB, 按各case入口逐stub解码.
- [080d1a18,080d1a32) THUMB, 按各case入口逐stub解码.
- [080d1a38,080d1a52) THUMB, 按各case入口逐stub解码.
- [080d1a58,080d1a78) THUMB, 按各case入口逐stub解码.
- [080d1a7c,080d1af6) THUMB, 按各case入口逐stub解码.

4pool D1A14=25A4/D1A34=05A6/D1A54=25A8/D1A78=05AA创建/dword; 3pad D1A12/D1A32/D1A52各2B零保持非指令/非数据. pool与pad TMode保持0, 仅代码304B设Thumb. 25新增DEFAULT引用=4READ+10CALL(7div+3writer)+11JUMP, 全primaryTrue. 不制造computed-switch flow或flowoverride, 不createFunction.

父D136C body原1466B/9ranges与304B新代码做规范化并集, 得1770B/13ranges, SHA256 ce3a036d1b60f6037e54f4f5e6739d5798c1dec4fb94f93eec784b38e49d1603. 原1466B每字节保持; pool/pad排除. 函数其他ABI、参数、namespace、返回、引用属性保持.

## R8图形与消费者证据 (R6)

f17-seg6-r8-evidence-final-v1.json绑定已view_image图2和逐资源ROM SHA. header两行使用8/7个u16 palette bank索引; 四固定style为sword/shield/starburst/four-squares且bank2/0/2/0, record圆角标记bank10来自085104A0, side arrows bank0. 额外r3=1000由F684C并入attr1为horizontal flip, 不当作palette.

高置信度消费者:
- asm/17_duelfield_pack_frame.s:10749-11120, 完整D1088体: count/style、双row箭头和X一像素位移.
- asm/17_duelfield_pack_frame.s:11122-11956, 完整D136C及两个raw逐stub: header、ring entries、badge与record marker.
- asm/17_duelfield_pack_frame.s:11959-12035, D1B2C控制门、两pass与scrollbar.
- asm/12_equip_activation_scan.s:272, F94398全body返回装饰flag.
- asm/17_duelfield_pack_frame.s:12627, D25E0全body证实阈值区间.
- asm/17_duelfield_pack_frame.s:13218及D305C, 当前caller使用总OAM渲染器.
- 每槽精确literal PC及原文件行在slots和原语consumer_literal_loads; 新R4四LDR与142只读Pseudo逐项核对.

## 观察者闭包与落地约束

当前fresh完整范围247Fn/1407word/5214states/223targets; Props755显式地址分577实际InstructionAt、163raw空halfword、15DATA源. Tiny5214seeds与Main slots全等, Props包含于Main. 2114 typed edges中15source_primary、15target_primary元数据变化, 拓扑/type/source/operand/primary均保持. 非body变化只限声明的primary/6PLATE/82EOL/51EQ/11DATA/四DWORD/142指令与精确body并集.

SourcePlan单独冻结, 必须真实继承saved5的332pin三元组, exporter AST实算4新word后拼写, 显式16个非word新ASM label及R4逆操作. Root独占所有Program/source/export/build; executor Program操作0. ROM逐字节验证与提交由Root完成.

## 新增constants / 全局

12numeric置constants/duel_field.inc; 两ROM address equate置constants/rom_data.inc. gDuelCtx/gPrng复用. 100个新USER及所有目标精确计划在原语, 不新建RAM全局.

## 5.1登记 (Rule 3)

无. 两raw块均有真实even table引用, 完成本段R4后不得保留ROM_INCBIN.

## 求助

无. semantic_missing_evidence为空; 待独立review与SourcePlan subset门禁.
