# Refine Review: F18-Seg-7

日期：2026-11-28。唯一当前：primitive3 / firststage2。本稿为RUN审稿TEXT，canonical由Root按精确旧SHA执行后续安装。

## 状态: PASS

本轮复审四项全部闭合，finding_count=0。此次只批准当前语义提案；不授权Program、源码、build、保存或最终Phase1。

## 核验 (C1-C13)

| # | 检查 | 结果 | 独立证据与结论 |
| --- | --- | --- | --- |
| C1 | 段序与边界 | PASS | 活动路线图Seg6已完成；Seg7 DB7C4..DC6BC/3832B/37Fn，未越界。 |
| C2 | 数据块归宿 | PASS | 唯一owned raw16登记§5.1；mask32正引用source carve，pattern只资源base标签/链接，禁止大blob切割。 |
| C3 | 全ROM零引用 | PASS | 独立重跑raw16逐byte raw/Thumb全0；25模块branch/LDR/ADR独立证据不变，Native无owner/xref。 |
| C4 | R1值 | PASS | 119词ROM重构/35EQ精确，119完整before与目标wrapper、124primary.before和51fullFn.before已逐字段核对。 |
| C5 | R1复用 | PASS | 独立安全AST解6817定义、0未解；12numeric新名同值别名异域，5reuse及4地址GNU策略正确。 |
| C6 | R2命名 | PASS | 150个新名全lowercase/unique；39331静态名0冲突。26Fn namespace无后裔，新四odd无身份，不造新ID。 |
| C7 | R3接通 | PASS | 119源USER+5目标USER，52DATA/32preserve明确；Namespace0，mask/资源只base，既有READ与别名完整保护。 |
| C8 | R5现名 | PASS | 26定义/56BL/21注释全25模块独立精确token扫描闭合；953A唯一批准Tiny owner.name投影已单列。 |
| C9 | ASCII | PASS | 51PLATE+119EOL=170条全ASCII，max383；DOC_ONLY不改原生签名。 |
| C10 | R7字节与类型 | PASS | mask16u16字节精确，9538/953A两个undefined2与其它14个None头保持，9534/9558边界保留，无Native type动作。 |
| C11 | 误名 | PASS | 四loader现为NEW badge/分页箭头/OK/R键提示对象名，26Fnrename；保全部actual body/ABI/ID及旧22rename行。 |
| C12 | R6消费者 | PASS | Total DP两段指针偏移合计0x18；C664已本地化但未格式展开；其它DP、percentage、glyph/PTN/stride参数均有actual asm/ROM证据。 |
| C13 | 残留覆盖 | PASS | 119 DEFAULT源槽全覆盖；其它72LAB/89高寄存器/44padding与旧自动身份保留，未扩旧段R2。 |

## 四项复审闭合

### NF1 — Total DP双偏移

asm/18_pack_card_info.s:13027@DC206读取pack_ui_state，13028@DC208先加0x0c，13069@DC25E再从+0x0c读取完整u32，有效地址03005868/scene+0x18。D715C与DC1F8两条after PLATE、registry.after及proposal R6已逐字采用review1推荐；所有实际旧before文本保留。

### NF2 — 四个资源对象改名

| 入口 | 当前批准名 | ROM对象证据 |
| --- | --- | --- |
| 080dc378 | load_pack_new_badge_obj_tiles | field2→09ce890c，32x16 NEW badge |
| 080dc3b8 | load_pack_paging_arrow_obj_tiles | field4→09ce8c0c，16x16 paging arrow |
| 080dc3f8 | load_pack_ok_marker_obj_tiles | field3→09ce8a0c，32x32 OK marker |
| 080dc438 | load_pack_r_button_hint_obj_tiles | field5→09ce8c8c，三帧16x16 R-button hint |

既有三份R8 PNG均已实际查看，资源/调色板字节与索引独核。四条完整after PLATE逐字等review1建议；DOC_ONLY签名名称、16个源槽after-prefix/owner名、primary after名及registry同步。旧22rename行按entry精确不变。独立全544Fn旧名扫描未产生新增外部PLATE范围；全部51完整before保持。

### NF3 — 本地化与格式展开

DC664按language low3选取0x13f9原串，然后直接调用centered renderer，未执行数值格式展开。after已精确采用unexpanded localized format template，同步registry与canonical plates。六语言原始指针、原串、终止字节与Total两个尾空格均保留。

### NF4 — 953A精确owner投影

Main953A全字段守恒；Tiny953A只有incoming[0].source_function.name从render_pack_card_name_to_sprite投影为render_pack_card_name_tiles。owner entry080dbcfc/id6908、独立DEFAULT id4611686018593363258/name DAT_09e4953a、undefined2、READ080dbde0/op1/ANALYSIS/primaryfalse、全部其它键/类型/顺序/multiplicity均保持。旧before证据对象未改，FS2/P3/三文档明确after政策。8288 Main/Tiny整体守恒。

## 差分与批准边界

P2→P3只含本四项所需七条after PLATE、四Fnrename、16源after前缀/名称及registry/证明与政策metadata。35EQ/52ADD/32KEEP、124USER/123DEFAULT+1EMPTY、119word/51PLATE/170comments、16个GNU定义、R7source32B、Native type0、odd0、新DEFAULT0、2320typed边核心、实际Before/Scope/Role数组完整不变。唯一count修正为Fnrename22→26。

当前三份canonical文档逐字等manifest3 TEXT；Root DocCAS回执已核，旧三文档和旧review均有不可变原字节。FS2四records、Before/Scope/Roles、R8与各current支持叶均重新按实际size/SHA核对。retired FS1/review1只作历史叶，不递归将旧canonical路径当current。

prior17前态四字段完整保留；未来仅批准D4D5C/D4E48/D508C/D50E4四PLATE行的text/characters/sha256同步，其他1662行及批准行其它键/顺序、body/ABI/symbols全部精确保留。

后续完整模型、collector接缝、SourcePlan/actual exporter、Phase1a/实际POST/回滚、唯一保存、源码资产与ROM byte-identical仍分别由Root按实际证据推进；本审查不声称其已经执行。

## 修改清单

无未闭合项。

## Reviewer Verdict: F18-Seg-7 = PASS
