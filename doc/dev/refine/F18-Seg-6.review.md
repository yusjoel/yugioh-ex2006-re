# Refine Review: F18-Seg-6

日期：2026-11-28。范围：[080da924,080db7c4)，3744B。仅独立语义审查，未执行模型、JVM、Program、源码流水线或Git操作。

唯一受审版本：firststage-v1（8fc0e9bb…）、semantic-primitives-v3（47c2666d…）；三份canonical文档逐size/SHA绑定。实际观测采用Before-v2（af565fb9…）、Scope-v2（bcf0416b…）、Roles-v2（6d1816c6…）与独立scope-v2结论（d58bd1ba…）。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
| --- | --- | --- | --- |
| C1 | Rule1 地址序 | ✅ | 活动路线图第6段一致；24个完整Function均在段界内，前段已验收。 |
| C2 | Rule2 数据块 | ✅ | 段内raw0；段外正引用表[09e4951c,09e49538)完整28B进入R7，既有116B表不重复carve。 |
| C3 | Rule3 引用扫描 | ✅ | 自行读取整ROM，对表内每个byte地址及Thumb位重扫；基址raw仅命中080dc8ac，表内其余地址无命中。新增§5.1为0，不替后段raw作分类。 |
| C4 | R1 数值 | ✅ | 161word逐个小端回读与正式before核对；38EQ、六个Thumb指针及NULL均等于ROM。 |
| C5 | R1 复用 | ✅ | 独立早审安全AST求值6793定义，23新numeric无同值可复用项，6个已有常量按实际域复用；20个GWINS偏移对应既有EWRAM绝对地址。正式向量保持。 |
| C6 | R2 名称 | ✅ | 99DEFAULT源及2目标共101新USER，另4Fnrename。105名小写、互异、与39230静态名称零碰撞；四Fn静态/动态namespace子符号均0。动态rows不冒称具有name字段，实际API检查留待演练。 |
| C7 | R3 接通 | ✅ | 当前18条新增DATA与外源C8AC一条DATA明确；bitmap/table有USER目标。105原池引用完整保持；3ANALYSIS和59无primary不创建USER。C8AC旧DEFAULT名/ID保持。 |
| C8 | R5 现名 | ✅ | 自行扫完整535Fn旧函数名、FUN别名及源自动名，3个PLATE命中全覆盖。189条新注释无旧名引用；registry9替换/18追加的现名与PLATE同步。 |
| C9 | ASCII | ✅ | 27PLATE+161word EOL+1外源EOL=189条，全部ASCII，最长429字符；与canonical plates/slots逐条一致。 |
| C10 | carve / Thumb | ✅ | 六项现名+1逐项等ROM，NULL仅09e49534..37新增DWORD。六个pointer dtype、DEFAULT DATA和odd身份保留；前后各完整4B及相邻资源不并表。 |
| C11 | 误名 | ✅ | DA974/DAB8C的水平控制输入与插值、DAFC4的百分比/min摘要、DB4E4的page-return字段由函数体和调用者反证旧名，四项改名完整覆盖。 |
| C12 | R6 / R8 | ✅ | 完整27体预审后，正式after文本逐项保持；新增file:line和literal-LDR PC已独立解码。参数、单位、分支、返回见下。没有新图形名称。 |
| C13 | 残留 | ✅ | 自行扫描161word及99自动名声明，集合与原语相等；99DEFAULT、3ANALYSIS、59匿名身份分栏。even MOV-PC值和原namespace保持。 |

## 关键语义证据

- asm/18_pack_card_info.s:9708-9917、9974-9998：control X变化，Y固定152；DAB8C消费该插值，confidence high。
- asm/18_pack_card_info.s:10568-10785、asm/01_vija_scene_text.s:16030-16068：0248A4返回100*cleared/total整数百分比；DAFC4写16B摘要，组长5/5/5/5/3采用low12 minima，非max；无语义返回值，confidence high。
- asm/18_pack_card_info.s:10369-10557：pack45/46按normal/effect subtype，47按fusion category3，48/49按trap/spell race，50全选。七个card结构实例的race/subtype独立回读ROM，confidence high。
- asm/18_pack_card_info.s:11308-11442、11559-11712：第一轮按catalog CID缓存非零inventory nibble位图；第二轮按pack0..50构造32B条目。总卡数为UI+6f8；catalog last ID、单项quantity和总量不混用，confidence high。
- asm/18_pack_card_info.s:14082-14109、14481-14494、17121-17125：当前NULL才返回1，非NULL完成的同次调用仍返回0；位图使用完整CID>>4，page-return为UI+6，step为UI+4，confidence high。

P1→P2收紧DAE45两处通用preserve说明并补原始实现/证据位置；P2→P3的word、EQ、名称、目标、引用、PLATE、R7与动作向量逐字段全等，仅重绑实际观测。新增三目标已实际进入Main/Tiny seed；C1是C0既有undefined2的闭包尾字节。Properties原bytes、旧全集和typed边原序由独立scope-v2核准。

DA975/DAB8D/DB4E5为三个既有DEFAULT odd，只自动改名，旧ID/type/source/namespace保持。DAE45的before无symbol/incoming，DB478新增DATA后才产生新DEFAULT，不能制造旧ID或添加USER setter。已独立核安装Ghidra12.0.3的source/class包成员哈希与源码引文：SymbolManager动态symbol路径、SymbolUtilities指令offcut路径使用DAE44的存储Function现名加1。提出的动态ID属于当前地址空间的后态预测，必须由实际公共getter验证。

C2保持独立DAT_020363c2/ID4611686018461164482；C0的2B数据止于C1。Tiny中C2缺失datatype键保持缺失，不补None，不套用旧502的DWORD offcut。C1无symbol/incoming，不增身份。2278条typed边拓扑保持，19项source-primary更新、3项既有odd改名和1项新DEFAULT观测分栏。

39331static/45133dynamic/84464total与2701→2724 native Equate均为提案预期，并非实际后态。101新USER的实际ID须distinct且old-disjoint，不要求连续ID或固定分配上限。旧17四字段、既有完成段未批准字段及全部ABI/body/context保持。

## 状态: PASS

C1-C13全部通过，finding_count=0。本结论仅验收语义质量。SourcePlan仍需完整actual renderer、426既有pins与ANALYSIS等值投影独审；模型、实际演练、唯一保存、新进程检查、源码逆向及整ROM逐字节验证由后续门禁分别验收。本审查不授权Program、源码写入或保存。

## 修改清单

无。

## Reviewer Verdict: F18-Seg-6 = PASS
