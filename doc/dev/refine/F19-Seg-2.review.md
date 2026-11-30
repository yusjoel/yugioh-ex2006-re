# Refine Review: F19-Seg-2

日期：2026-11-30。状态：PASS，finding_count=0。

本审查只批准当前语义提案及其纯模型生成。Program 修改、Native 演练、保存、源码落地、构建及提交均未由本收据授权。当前实际 Before 为 root-f19-seg2-full-before-manifest-v1.json，独立范围收据为 f19-seg2-readonly-scope-review-v1.json。

## 核验（C1-C13）

| # | 检查 | 结果 | 独立证据与边界 |
|---|---|---|---|
| C1 | 地址序与路线图 | ✅ | 活动文档已验收 Seg-1，当前 Seg-2 为 [080E02C8,080E1310)，4168B、23个既有函数；不跨段。 |
| C2 | 数据块归宿 | ✅ | 段内 ROM_INCBIN/.byte 为0。独立按当前源码重构3502B code、616B word、50B zero，整段4168B逐字节等于ROM；25处既有结构化padding保持。 |
| C3 | §5.1引用规则 | ✅ | 新§5.1条目0。审查者自行扫描全部50个padding字节的 raw 与 THUMB_OR_1，得到6个不同物理命中，均处module24已有opaque incbin；不称全ROM零引用。25模块机器branch/ADR/LDR目标无入padding。 |
| C4 | EQ及字值 | ✅ | 全154槽值/源码定位/实际Before复核；32EQ值等于各4字节小端ROM值，均新增槽绑定。106个源拥有实际PC-relative LDR消费者。 |
| C5 | 常量复用 | ✅ | 独立解析constants下6896个定义，全部求值；18个数值对象分15新建、3复用。6C2C/6E34/3F3F复用原物理字段语义；SID、BG2X、DISPCNT与同值CID/OAM/text-mask分域。 |
| C6 | 命名与碰撞 | ✅ | 106源+2目标USER名称、20函数新名满足形式且无全84620 named身份碰撞。108处均真实DEFAULT替换，EMPTY为0。 |
| C7 | 引用接通 | ✅ | 20新增DATA、102既有引用袋保持；所有目标使用实际完整wrapper。两switch-base源E0B60/E103C按USER计划替换，目标ANALYSIS身份、even值、dtype和refsFrom空袋保持，不新增DATA。 |
| C8 | 现名传播 | ✅ | 23个after PLATE及154个EOL无已退休20函数名；全25模块、790个生产文本与当前主库存独立宽扫，无额外exporter/producer缺口。20个已存在manual callback表达式仅同步批准函数token；duplicate4保持。 |
| C9 | ASCII | ✅ | 23PLATE+154EOL共177段新增Ghidra文本均ASCII；最长PLATE494字符。本文中文只用于审查文档。 |
| C10 | 指针与位0 | ✅ | 20个manual表达式保原+1、ROM值、顺序及NULL。48个MOV-PC case原even值不加1；其2 ANALYSIS和46无primary的符号袋保持。 |
| C11 | 误名订正 | ✅ | 20个password业务旧pack误名按完整函数体订正；3个standard challenge函数名保持。19个既有odd DEFAULT仅同ID显示名更新，080E0FB9实际匿名稀疏对象不补符号或None键。 |
| C12 | 消费者语义 | ✅ | 已逐体读23函数及必要callee。E02C8扫描上限300、UI+24卡ID、UI+28费用、两sentinel费用0与余额比较吻合。asm19:2475/2569/3462确认BG2 bit10、3F84亮度16→0；asm19:3488确认02000006+6C32=02006C38。ROM SID138A..138E独立映射English1068..1072。 |
| C13 | 残留与完整域 | ✅ | 全154word覆盖32EQ/20ADD/102KEEP；106DEFAULT源全列，48case不造USER。当前SourceOnly50与旧79 ANALYSIS地址不交；489pin、CAMP2、OPP1分栏继承。actual725函数及全七角色、五观测均绑定实际Scope；不构造缺失DTO。 |

## R1-R9复核

| 项 | 结果 | 结论 |
|---|---|---|
| R1 | ✅ | 32绑定、15新数值对象、3复用对象、2地址GNU；所有旧equate references保留后再追加。 |
| R2 | ✅ | 108实际DEFAULT→USER；没有EMPTY、Native新DEFAULT或Function创建。 |
| R3 | ✅ | 20DATA有明确源/目标，26个typed source-primary元数据边与19个typed target-primary元数据边均来自实际Tiny。19条目标边的源无primary，不补造身份。 |
| R4 | ✅ | 新反汇编、类型、Function、flow动作均0。 |
| R5 | ✅ | 20函数改名、23PLATE、154EOL及20源回调表达式传播闭合；registry2128→2134为17replace+6append。旧历史eval与duplicate4不改。 |
| R6 | ✅ | 参数宽度、UI偏移、返回、u32费用与DP扣减均按真实指令核验；E0448明确无符号elapsed>=target。Native return/parameters/signature_source/storage/body/context保持，prototype仅批准函数名称token同步。 |
| R7 | ✅ | 新carve0；继承148word/62halfword的值、类型、顺序及引用核心保持，仅20个名字token可变。既有standard-challenge record资源不扩型或重切。 |
| R8 | ✅ | 本段不新增图形或运行时画面断言；继承已核静态glyph/UI资料，新目标为费用表和格式化文本buffer。 |
| R9 | ✅ | 当前为语义静态准入。后续独立完整模型、实现、实际rollback、唯一保存与Source/整ROM门禁仍必需；不把未执行阶段称作PASS。 |

## 预审问题闭合

1. E0448已写明 reaches or exceeds，符合asm19:2222-2224的CMP/BCC。
2. prototype整体KEEP已改为保持真实ABI/return/parameters/signature_source/storage/body/context，仅同步批准的Function-name token。
3. E0B60/E103C已明确源DEFAULT变USER；保持的是目标switchdata ANALYSIS身份、even值、原dtype及空出引用袋。48case源袋保持规则不变。

上述订正无动作范围变化。Formal P1、FS1、当前proposal及无环index均已逐个物理size/SHA验证；所有before/effective/original别名回到实际当前Main/Tiny/完整Function对象。

## 保护与后续边界

Previous17/18四字段整体保持，E1整体保持。080E0FB9在Main中primary为null，在Tiny中primary_symbol/data_at/data_containing键缺失；后续必须保留该wire区别。提案global计数为39968 static+44652 dynamic=84620，Function5415；这是模型预期，未宣称实际后态。108个USER身份必须实测晚绑定，严格正整数、唯一并与整个Before84620身份不交，不限定连续性或after-max。

当前仅model_generation_authorized=True；persistent_apply_authorized=False、source_execution_authorized=False。历史positive-reference backlog1及R5-F18-PASSWORD-ENTRY-DDDD4-01保持OPEN。

## 状态: PASS

修改清单：空。

## Reviewer Verdict: F19-Seg-2 = PASS
