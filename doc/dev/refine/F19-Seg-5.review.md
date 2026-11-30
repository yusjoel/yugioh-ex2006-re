# Refine Review: F19-Seg-5

审查日期：2026-12-01。当前段[080e3258,080e3ee8)，模块asm/19_pack_eligibility_anim.s。

当前权威：Primitive2 8de77a39、FirstStage2 4ca7e604、proposal 94e1f761、实际Before c6fc1267、Scope独审6cea53d0。正式输入目录1db9225e与物化目录1d3baf3d分别绑定；原P1/FS1保留历史。

## 核验 (C1-C13)

| # | 检查 | 结果 | 独立证据 |
|---|---|---|---|
| C1 | Rule1/address order | ✅ | 连续Seg4至Seg5，精确范围080e3258至080e3ee8，9个owned完整函数、197个WORD。 |
| C2 | Rule2/data disposition | ✅ | 段内ROM_INCBIN/.incbin/.byte块0；17处既有结构化零共34B保持；R7只订正现有表源边界。 |
| C3 | Rule3/independent refscan | ✅ | 自有5791ba99对17处填充每个字节重扫全ROM raw与THUMB_OR_1，均0；实际Main/Tiny及控制流无入口。未新增§5.1。 |
| C4 | R1/ROM values | ✅ | 197处4B小端值、完整before/effective DTO、100EQ逐项核ROM；197个GAS意图表达式独立求值回同一ROM。 |
| C5 | R1/reuse | ✅ | 独立解析7003 GNU定义并求7003值、核2828实际Native EQ；71名为5new/66reuse；53个ICID经ROM remap逐名核英文。 |
| C6 | R2/names | ✅ | 148新USER与8函数名均符合小写命名形式、唯一且完整84822目录无冲突；137 source与11 target分栏。 |
| C7 | R3/labels+refs | ✅ | 143DEFAULT真实dynamic+5EMPTY；23ADD原from袋空，仅添USER DATA operand0；74KEEP含空袋完整保持；EQ不覆盖原ref。 |
| C8 | R5/current names | ✅ | 9owned+10必要external PLATE完整核；8名全传播，新PLATE无旧函数token或自动名；全743函数旧名PLATE命中均在19动作内。 |
| C9 | ASCII | ✅ | 19PLATE、197EOL逐条ASCII且≤500字节，最大PLATE408；中文说明只入文档。 |
| C10 | pointer bytes | ✅ | 52unlock与8page MOV-PC条目保持偶地址；两条真正回调保+1；menu producer/consumer各1token且ROM09e5ecf8仍080e3905。 |
| C11 | function semantics | ✅ | Theme Duel、rule key与slot区分、持续tick、packed counters与精确low2==1由实际完整行为命名；不外段rename/不动ABI。 |
| C12 | R6/evidence | ✅ | 197槽199份机器位置证据全核：139实际READ、60有界表读取；file/line/PC/opcode与ROM一致。 |
| C13 | residual coverage | ✅ | 源197WORD与全部动作地址集合相等；130DAT+7PTR_gPrng共137DEFAULT源完整覆盖；62ANALYSIS只是现有表达意图。 |

## R1-R9

| 规则 | 结果 | 核验内容 |
|---|---|---|
| R1 | ✅ | 100EQ、71名、5新Native/66复用；GNU仅4数值+11地址。KAZEJIN复用既有GNU名值，只创建实际缺失的Native对象。 |
| R2 | ✅ | 名称吻合消费者；共享USER puzzle_challenge_record_array保身份。5EMPTY不合成旧symbol，143被替换ID均真实dynamic。 |
| R3 | ✅ | 148USER未知ID仅准实测晚绑定；旧namespace/flags保护。7typed source-primary、0target-primary、2700拓扑KEEP，incoming只增23DATA。 |
| R4 | ✅ | raw0，无反汇编/newFn/type/flow/context/noreturn动作；17既有零填充KEEP。 |
| R5 | ✅ | 19完整Fn before/effective来自显式743；body/ABI/参数/namespace保持。25模块109处旧名位置=87BL+8定义+14注释，87实际Thumb BL目标独立解码。 |
| R6 | ✅ | 50记录与52key域分开；subtype7种子0034BB13；counter12/10/10；low2精确等于1；required-card字符串与语言链有实际字节。 |
| R7 | ✅ | 49/588至50/600，余段0xBC至0xB0并同步起点；连续776B独立重构一致；608实际字节/边界DTO逐项核。 |
| R8 | ✅ | 审阅者已读取50图atlas；资源边界/哈希与消费者链见8a59cbdb。05000000调色板、06004000图块、06000000映射证明静态BG资源，不推运行画面或卡身份。 |
| R9 | ✅ | 当前只有语义计划。Before/Source360/DB15沿Scope与继承保护；后续完整模型/实施/ownedFalse/唯一保存/fresh Java/Source/整ROM各另审，不声称已落地。 |

## 关键语义与边界

- E325C比较row+0的u16与完整传入r0；E328C先32位减2711，再无符号判结果>33返回0。50表记录缺10032/10033，两key分支到返回0入口；row+8是独立subtype。
- E386C按slot访问gDuelPuzzleProgress+4*(slot+76)，仅low2为0才初始化；subtype4归3，subtype7由E0FC与status3运算得0034BB13，当前50条中无subtype7。F4564批量初始化同运算。
- E3904消费gPrng+200 bits21:14，是跨帧tick。实际英文标题Theme Duel，资源走BG上传链。Shared selector默认/max、subtype4/min、subtype7/min条件保留，不给未证实数量添单位。
- E3DE8遍历27个4B记录：低12始终加，r0==0才另加中10与高10。中性名称不指派胜/负/平或Expert/Standard类别。E3E30要求low2==1，状态3不计，signed count≤0返回0。
- E3E74空destination不写；英文模板为带引号的required-card-in-Deck文本，模式1..4直址、5西语offset、其他基址。
- PC0801FC74实际Native owner为None，Main/Props一致；不依据旧源码声明区域扩展1F444 body、补PLATE或建Fn。
- 外E17BC阈值signed严格大于；F8F1C先32位相加，再无符号上界99999998/99999999处理；F9944 offsets0/35/76、整数完成率、u16+6E34与后续计数阈值按机器行为描述。所有外部名称/body/ABI保持。
- odd386D只更新原ID派生name/qname，其余7个odd实际symbols空，不建DEFAULT。8函数无namespace子项/参数，完整目录无额外PTR显示名依赖。
- Proposed global84827=40527static+44300dynamic/F5416，由原84822删除143被替换dynamic并加148未知USER；8Fn与1odd保原ID更新名称。本审查无实际ID分配或连续序列假设。

## Source闭包与计数勘误

独立重读25模块38049个带地址WORD并核ROM；所有本段label/函数名称影响的外段WORD命中0。三份CSV/TXT仅各8个name词法替换，其余完整字节正逆；registry2153经9replace+10append到2163。menu producer/ignored consumer各1token，THUMB+1机器值不变；未来assets只允许该文本after-image，其余18199KEEP。既有数值常量在外段的同值出现不构成标签/函数名传播，也未加入外段动作。

P2只将R7错误键改为manual_WORD148_HALFWORD76_cells224_physical_rows182_wholeKEEP；独立反向改键后与P1全对象相等。148WORD占148物理行，76HALFWORD占34行（旧62cells/32行，新14cells/2行），合224cells/182行。旧immutable lexical-intents-v1的“224physical_rows”键名属于已纠正历史标签，不能作为当前计数权威。62ANALYSIS仅意图，实际归一化数量等待原formatter AST和真实导出，不预把183改245。

R7既有600B与边界8B保护type/label/ref core；5条普通DATA incoming是显式批准增量，不能要求after incoming与before全袋相等。历史SourceOnly10未加入当前Native七角色。

## 独立材料

- f19-seg5-independent-formal-semantic-checks-v1.json：497b605a，完整197DTO/ROM、7003常量、53remap、全命名/typed-edge、R7/registry/menu。
- f19-seg5-independent-source-closure-checks-v1.json：eaa45e30，25模块/38049WORD/109旧名位置/87实际BL与词法正逆。
- f19-seg5-independent-semantic-baseline-v2.json：8a59cbdb，完整九函数/关键消费者/50资源。
- f19-seg5-scope-candidate-precheck-v1.json：5791ba99，自主raw/THUMB_OR_1全ROM复扫。
- f19-seg5-readonly-scope-review-v1.json：6cea53d0，实际Before与七角色。
- f19-seg5-inherited-source-vectors-review-v1.json：dd1e490d，继承源向量与物理计数。

## 状态: PASS

未修finding0。只授权当前P2/FS2的独立纯模型生成：先由实际Before与批准动作自主构造并冻结五树，再读Root expected完整比较，不能用普通POST作oracle。模型与实施另审之前不授Native试演、持久化保存或Source执行。

## Reviewer Verdict: F19-Seg-5 = PASS
