# Refine Review: F18-Seg-8

日期: 2026-11-28

## 状态: PASS

独立语义终审，finding_count=0。唯一受审 FS2 `46f4f4a81713581fbbf9f71a61377b2878a55b0d7e9b7c806989d668be12f439` 与 P1 `d263c5965d01b20a66564bf981c59e832db4208d8a60b0d7eeb2a5881d49bbd6`，三份 canonical proposal/slots/plates 已实际落盘且精确绑定。

## 核验 (C1-C13)

| # | 检查 | 结果 | 独立证据与边界 |
|---|---|---|---|
| C1 | Rule1 地址顺序 | PASS | 活动进度为 F18 7/10 后的 Seg8；[080dc6bc,080dd5e4)3880B，24 个完整 Function 所有 exclusive body_ranges 不跨边界。 |
| C2 | Rule2 数据块归宿 | PASS | 段内唯一 raw [080dcafc,080dcb44)72B 明确登记 §5.1；两个段外正引用源表分别 source-only carve32B/16B，Native type0；无静默保留的本段 raw。 |
| C3 | Rule3 独立 ref-scan | PASS | 已自主重扫72个 byte 地址的全 ROM raw/THUMB|1，全部0；25模块实际 branch/ADR/LDR 目标无入块。正式绑定检查再次核全 ROM raw/odd0；不由 Thumb 形态建立 Function。 |
| C4 | R1 ROM值 | PASS | 110源4字节与原 ROM、完整实际 BEFORE及源码注释一致；116 literal LDR 按原始 opcode 解出 pool 地址/寄存器；34EQ各槽原 equates/ref 列表空。 |
| C5 | R1 常量复用 | PASS | 独立解析 constants 与完整 global_equates；22名称=16新域名+6旧名，34槽均新绑定。旧6对象的完整refs保留后追加。CEC8复用CARD_FRAME_OBJ_TILE_SLOT1，保06010020 DEFAULT及外部PARAM/source01表达式。 |
| C6 | R2 名称/身份 | PASS | 110源+5目标均实际DEFAULT替换，EMPTY0；16Fnrename。131个拟用新名全lowercase、唯一、当前static无碰撞；rename namespace后代0、odd DEFAULT身份0、115新primary内部动态offcut身份0。真实API碰撞和新ID留实际Phase1验证。 |
| C7 | R3 按名接通 | PASS | 34 owned REF_ADD+3必要external DATA/EOL=37；所有目标已有真实Tiny行。42旧引用核心保持。仅5个明确target USER，外源DD830/DD8B0/DDD90无源USER setter，已有DEFAULT名/ID/type保。 |
| C8 | R5 当前名传播 | PASS | 自主全25模块含FUN别名扫描=16definition/34BL/6comment；完整550Fn旧名PLATE命中均覆盖，EOL命中0。27 after与registry逐字同步，必要外部仅DD5E4/F2A44/F2A60。 |
| C9 | ASCII | PASS | 27PLATE+110wordEOL+3externalEOL=140条全ASCII；最长PLATE470字节。文档中文不进入Ghidra。 |
| C10 | carve/THUMB | PASS | 9558..9578矩阵16u16/12合法+4FFFF；95A8..95B8三Fn+1与NULL逐值吻合ROM。两个base旧DWORD4及所有cell类型保持，无新pointer/halfword/NULLDWORD/odd身份/cellDATA。 |
| C11 | 全局/函数名一致 | PASS | 16改名覆盖实际OBJ标签tile、全cardID bitmap、cards-per-pack、无affine的OAM分块和palette loader；未把文档参数解释写回Native ABI。 |
| C12 | R6/R8 消费者 | PASS | 独立指令/ROM及已view静态PNG核证。CB54/CD7C用overlay+8缓存variant；DD3A8加载variant0至PALRAM并使用fullr3地址；DD5E4完整input==1、+20X/+22Y修订闭合。292保身份/缺键与旧refs核心，仅批准owner名及DD3A4新入边。 |
| C13 | 残留/观察闭包 | PASS | 110全部源码自动名槽均有源USER/EOL计划，无漏项；550Fn/2821word/27486slots/27508allstates/56789Props/44624Tiny/2326edges观察绑定真实Before。prior17四字段wholeKEEP；38 typed source primary元数据精确列出，拓扑/顺序/type/operand/source/primary标志保持。 |

## 已闭合的 planning 订正

- DD5E4: `080dd70a` 比较完整输入与1，`080dd70c` 在不相等时绕过置位；`080dd726/734` 从+0x20读取 signed X，`080dd72a/738` 从+0x22读取 signed Y。Plate4、Registry3、P1与canonical plates同步。
- R7: 无cell级setter/type0不等于base和incoming整行KEEP。9558/A8基址按target计划建立USER，现有入引用metadata随新primary投影，新增入边只取显式literal linkages；其余独立身份/缺键/类型与旧引用核心保持。
- 09CCD292: 独立DEFAULT ID4611686018591806098、`name_o_palette_data+2`、ContainingDWORD290与缺失data_at键保持；原incoming中仅DD378 owner.name改为load_text_overlay_palette_variant，DE00C不变，DD3A4的新DATA单列。

## 文档准确性窄复审 (FS2)

原proposal中“其余cell实际None保持”的概括已精确订正。实际09E49564和09E4956C各有既有/undefined2、length2；9558/A8的DWORD4、955A的Containing9558、这两个2B单元以及其余各cell的实际DataAt/Containing均逐项KEEP。P1原完整before已经保留这两项，Native动作始终为0，三份expected1及完整独立模型投影均不变。

独立核对确认：canonical proposal仅1句UTF-8字节替换；slots、plates、P1、BEFORE、Scope、Roles和动作向量完全不变。FS1→FS2仅13个明确文档记录/版本/来源路径变化；旧proposal、FS1与Review1均作为不可变历史叶，不递归把其旧canonical路径当成当前文件。Root尚未安装本ReviewMD2；JSON中的review记录仅指本RUN TEXT的预期canonical投影，需Root归档Review1后精确CAS。

## 冻结动作向量

34EQ绑定、34owned DATA+3external DATA、42REF_PRESERVE；115DEFAULT转USER、16Fnrename、27PLATE、113EOL。16新numeric+3address GNU，2结构ROMlabel另列；registry13替换14按地址追加，2031→2045。Native R4/type/derived/newDEFAULT均0。source-only carve48B，raw72进入§5.1；既有92manual words/NULL词法与16mask halfwords保留。

## 审计来源与后续边界

独立范围验收`26c384d7...`、raw72 refscan`4276feb2...`、实际R7/R8核验`e98259c9...`、语义预核`4f985ddd...`以及actual formal绑定检查`08e7d2a8...`共同支撑本结论。字节/指令/三树与常量检查使用reviewer自有只读分析，未执行Root helper、model、producer、renderer、collector、fixture、JVM或Program。

本PASS只评价语义方案。完整独立POST模型、SourcePlan/真实exporter、实现闭包、实际prestate/dry/fullrollback、唯一保存与源码/build/整ROM验证仍由后续各门禁完成。本审查不发Program、source或save授权，不声明实际写入或构建已通过。

## Reviewer Verdict: F18-Seg-8 = PASS
