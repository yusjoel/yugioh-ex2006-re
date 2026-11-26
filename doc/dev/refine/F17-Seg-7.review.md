# Refine Review: F17-Seg-7

2026-11-27。范围 `[080d1bb4,080d2ef4)`，4928B/7Fn。正式 firststage **v1**、primitive **v1** 独立语义审查 PASS；实际源码落地、完整模型、实现、回滚、保存与 ROM 验收继续按顺序执行。

## 输入与独立执行

唯一 manifest：`output/refine-run-20261120-f17/f17-seg7-semantic-firststage-final-v1.json`（5214B，SHA256 `464585cecebc0945ffe64c6c202f3eb5eced3bde1672361e209e47a99a943cee`）。唯一原语：`f17-seg7-semantic-primitives-v1.json`（4443917B，SHA256 `6ccbde21039c9af4a7fee07c4dd846d1049b34ea1385338efba82d4a60e6b45d`）。proposal、slots、plates 三份正式文档及完整 fresh BEFORE、Pseudo、R8、R5 supplement、常量与结构化 label 证据逐文件大小/SHA256核实。

独立P0证据为 `f17-seg7-reviewer-p0-independent-partial-v1.json`（20618B，SHA256 `bc1a0ea13d752a683d4eeffbf7142c7f19cdc1fb79294234e63f57cbb3480f91`）。自行重建源码字节、扫描raw/odd全ROM引用、由Thumb opcode重建可达CFG、复核原生Pseudo模板及36个初采完整Function的ROM body hash；正式阶段逐项连接264Fn fresh DTO、全部word/target/join/primary、完整消费者和引用。未调用Program/JVM/Ghidra，未构建，未修改生产源码、进度或Git。

## 核验（C1–C13）

| # | 检查 | 结果 | 独立证据 |
| --- | --- | --- | --- |
| C1 | Rule1 / 顺序 | ✅ | Seg6已单段提交c18c9d11；当前[080d1bb4,080d2ef4)4928B/7Fn与活动路线§五相接，未跳段。 |
| C2 | Rule2 / raw | ✅ | 独立从994个源码单元重建4928B并逐ROM相等；3INCBIN+2BYTE_RUN共2662B，精确分为1057指令2174B、115DWORD460B、14个zero pad28B，五块全部R4。 |
| C3 | Rule3 / ref-scan | ✅ | 自行对1331raw半字的raw/THUMB-bit两种值重扫全ROM所有字节偏移，含重叠/非对齐命中；完整hit lists与生产扫描相等。三even表有7/6/7个控制入口，两byte块有真实PC-relative READ，§5.1为0。 |
| C4 | R1 / 字值 | ✅ | 235word逐个little-endian重读ROM，127EQ值全等；221literal消费者与opcode/实际Pseudo相符，D2208新增D21A4的READ已纳入。 |
| C5 | R1 / 常量复用 | ✅ | 独立求值6652.equ+13.set=6665唯一常量且0未解；20复用、6新numeric的同值别名集合全等。119/E19是packed地图尺寸，28F0是当前field/list窗口域；7新address无既有常量别名或源码定义碰撞。 |
| C6 | R2 / 名称 | ✅ | 316primary地址与名字均唯一、满足snake_case，逐项对38029当前static symbols无碰撞。235source+31target去3共享tablebase再加47join为310新USER；6Function更名另计。 |
| C7 | R3 / 接通 | ✅ | 82REF_ADD明示operand0 USER DATA；26preserve完整保持24even表项DEFAULT DATA及gPrng/WIN0H两USER DATA核心。24typed source_primary与24target_primary逐完整before行核对，2114拓扑及重复次数保持。 |
| C8 | R5 / 现名 | ✅ | 全264Fn注释扫描含6旧名及F1E6F4旧地址别名，相关7PLATE与另3条订正均纳入10PLATE；0旧名EOL残留。1831唯一registry tuple中10个before精确匹配，replace10、append0。 |
| C9 | ASCII | ✅ | 10PLATE+235word EOL共245条，全部ASCII、每条不超过500字符，最长431；after PLATE无FUN/DAT/DWORD/LAB自动名引用。 |
| C10 | R7 / 指针值 | ✅ | 没有R7 carve或函数指针类型新增。21case/3tablebase属于mov pc,r0 even跳转表，ROM值与既有/undefined *及DEFAULT DATA保持，不附加THUMB位。 |
| C11 | 误名订正 | ✅ | 完整7Fn控制路径和消费者支持6个列表过滤/输入/aux删除/field view/description/info page名称；D25E0现名与精确阈值保持。四段外R5仅PLATE/DOC_ONLY语义订正，native ABI保持。 |
| C12 | R6 / 语义证据 | ✅ | 235槽均有file:line/ROM及high证据。独读sticky可见性、bits12:5八位字段、各状态返回、原filtered索引；实际view与43504像素独立ROM解码相等。EE3A8按packed宽高/u8 bank/u16 tile-add/低12位与bank相加解释。 |
| C13 | 自动名覆盖 | ✅ | 105段内原auto定义全部进入primary计划，120旧word+115pool全覆盖；D29F4为case5/default finish唯一授权旧LAB变化，其余67普通LAB名字/ID/namespace完整保持。 |

## R1–R9 与完整性

R1：235word值全等；127EQ、82REF_ADD、26REF_PRESERVE。20numeric复用和6新增依照当前消费域区分，同值别名全量检查。7address equate中两个footer分别是原地图基址+650；card_stats_table复用data/card-stats.s已有结构化label，不建立重复GNU别名。

R2/R3：316primary为310新USER与6Function rename。三tablebase同时是首word，只创建一个primary。24even pointer DATA既有类型、operand、source、primary及值保持；gPrng/WIN0H的两USER DATA保持。151个source ref holder逐条与实际Main.references_from相等；19个段外ANALYSIS引用保留核心，更新所指目标primary元数据。所有新控制引用目标均有明确新USER或既有命名Function/保留LAB，无新增无计划自动label。

R4：五raw块为D1C2C..D21CE、D21FC..D2208、D220C..D2210、D26D8..D29F4、D2ABC..D2C54。全ROM扫描包括所有1331半字raw和THUMB-bit值、全部字节偏移、重叠命中；资产内偶合记录完整，真实控制来源由表与opcode证实。独立CFG与真实只读Pseudo同为1057heads/2174B/26spans；229新引用为121READ、47CJUMP、31UJUMP、30CALL。静态branch CFG不把call作为遍历流；正式native instruction/property模板采用实际Pseudo的30个BL callee flows，不能用静态空call列表替代。

三个Function body仅作旧body与新代码的规范化并集：

- D1BB4：410+1264=1674B/14ranges，SHA256 `283332b670ce3f6077e2ee3c2671462d7a57d6e126cf7f7ef8262a9490ad16af`。
- D2690：46+616=662B/12ranges，SHA256 `54e70e9d1a2878ae6112bbc55461f76c71eaf8144232d2c7b1df90008d627dd6`。
- D2A08：132+294=426B/10ranges，SHA256 `4bc98f146c6b1a1cd4cf513f0b3703705f93aab6f273c326039fb00e0b65acd8`。

115pool460B、14pad28B不入body；14pad保持未定义，非代码不设TMode1。所有原body字节和其余Function属性保持，不创建新Function、computed-switch flow或FlowOverride。D29F4为现有even case5和invalid reset出口，唯一授权旧LAB→USER finish；其余67个普通LAB全部保持。

R5/R6：6Fn更名、10PLATE、235word EOL。D1BB4过滤common image路径的sp+4可见性标志为sticky，不能解读为每record重置。D2390所有路径返回1。D2634只消费原r0完整值，与u16元素比较，输入不预先截断。D2690 phase5/default清phase并返回0、其余返回1；D2A08 states0..6返回1、default清零返回0；D2C60 states0..3返回1、default清零返回0。D25E0现有阈值与名称保持。

四段外R5为F1E6F4、D3820、D4268、EE3A8。F1E6F4的前两参截低16且r2/r3继续传递；D3820跳入共享父frame出口；D4268处理排序、inverse positions及过滤重建。EE3A8新PLATE的宽高、bank、tile-add单位已用完整body复核；native参数/返回/存储/签名不写。

R7：无pointer carve。even mov-pc跳转表维持原值，不能套函数入口加1规则。R8：实际view图像，并独立4bpp/H-V flip/RGB解码与43504非透明像素相等。两25x14 frame与两25x1 footer、BG bank11、tile-add386、footer=map+650、VRAM row2到row15及0x40行stride相符。EE3A8跳过低10位index为0的源元素，写值为 `u16(((src+u16(tile_add))&0x0fff)|((src&0xf000)+(u8(bank)<<12)))`；源连续、目标行stride0x40。09E4F1C4前15类别与record subtype消费相符，六过滤比较值精确为0/1/2/3/7/8。

## 完整 before 与后续验收边界

实际fresh Main264Fn/1522word/5650state/224target/40824B；Properties35492rows，2239显式PC精确分为848真实InstructionAt与1391nullable。Main与Tiny的5650seed完全相等，所有显式PC都在两者中；不能用owner替代InstructionAt。115pool全部460byte与右边界去重487地址、14pad全部28byte已显式seed，新增DWORD闭包不能遗漏odd内部字节。1057未来heads使用真实只读Pseudo模板，after Properties期望36549，余334nullable。

Tiny19909rows/17741incoming/2114edges中24source_primary与24target_primary逐完整行核实，pointer类型/边拓扑/重复次数保持。现有目标、所有before DTO和全局static命名碰撞均已核。所有R4 raw前态真实Instruction/Data/owner空且TMode0，Root getter的Contextwrites0/事务0证据保持。

R9：此结论只评正式语义方案。后续需SourcePlan独立subset、完整三树模型、candidate所有实际读取与INPUT_HASHES闭包、实际同Program ownedFalse POST/完整before及全ID恢复、唯一保存、新进程check/独立getter、源码与资产验收、全ROM逐字节相等。物理source274/DB15权威与当前冻结前置继续由Root管理；本审查不授权生产Program修改或持久保存。

## 状态: PASS

必须修复项：0。R5新增EE3A8单位订正已由明确supplement纳入正式包，原scope/arrays保持冻结。正式review没有降低检查标准，历史冻结产物保持。

## Reviewer Verdict: F17-Seg-7 = PASS
