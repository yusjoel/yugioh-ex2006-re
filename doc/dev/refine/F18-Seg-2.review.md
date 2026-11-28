# Refine Review: F18-Seg-2

日期：2026-11-28。唯一活动方案为 semantic-firststage-final-v1 / semantic-primitives-v1，绑定 Root FULL BEFORE2、Scope5、Main2 / Properties1 / Tiny1。本次仅评审语义计划，不授予 Program、源码落地或保存权限。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
|---|---|---|---|
| C1 | Rule1 / 地址序 | PASS | 活动路线图为080d6d30..080d7c88，3928B/20Fn/102word；Seg-1已验收，无跨段实施或越界函数修改。 |
| C2 | Rule2 / 原始块归宿 | PASS | 本段raw0。必要外部表09e49438..09e49480共72B明确R7；其余未来段raw仅观察保护，不在本段分类。 |
| C3 | Rule3 / 独立ref-scan | PASS | 重扫全ROM每字节偏移，对表内36个半字候选分别查raw/THUMB+1；仅表首raw命中080d8530。五个改名入口亦独立扫描，仅080d72f8+1命中09e49438。§5.1新增0。 |
| C4 | R1 / ROM值 | PASS | 独立读取102槽的小端四字节；31EQ逐值一致。103条literal LDR、137条BL及3928B完整重构继承已冻结独立P0；正式before再次逐字段比对Main2。 |
| C5 | R1 / 常量复用 | PASS | 独立安全AST求值全部6745个equ/set，未解0。19复用、6新numeric；1d0d已复用BANLIST_PASS_BG1CNT_VAL，同寄存器BG1CNT位域。404的既有别名属于结构偏移/卡图接口，与本段BG map偏移分域。 |
| C6 | R2 / 命名与碰撞 | PASS | 112个primary地址=107新USER+5Function改名；118个计划名称含6numeric全部唯一，和实际38821个static名称无碰撞。新语义名均为合法snake_case，五Function保持Global namespace0与原ID。 |
| C7 | R3 / 引用接通 | PASS | 21池槽新DATA加外源080d8530一条，共22；50池槽已有DATA保持。4VRAM目标有地址equate，R7表首有结构化ROM标签；25现有USER目标保持。26source/1target typed元数据更新所用before均为实际Tiny完整边，2239边拓扑保持。 |
| C8 | R5 / 现名闭包 | PASS | 独立扫描522完整Function的PLATE及全部EOL；5处旧名PLATE命中均在36条批准修改中，旧名EOL命中0。1917个真实RENAMES AST核15替换、21新增；非命中顺序和值保持。 |
| C9 | ASCII | PASS | 36PLATE+102word EOL+12instruction EOL+1外源EOL=151条，全部ASCII，PLATE最长439字符。正式三文档、原语、before与支持记录尺寸/SHA256均核实。 |
| C10 | carve / Thumb | PASS | 逐ROM复核17项fn+1及NULL。17个既有pointer类型及DEFAULT odd DATA保持；只在09e4947c新DWORD。原incbin2260B拆72B表与2188B后缀，边界和原始源码上下文精确。 |
| C11 | 误名修正 | PASS | D70E0返回控制行X40/120；D715C为Total/数值/DP的BG文字；D71BC为其BG map；D7244为Exchange/Return条带OAM；D72F8缓存record+14选择bitmap。五项均由完整函数与实际caller闭合。 |
| C12 | R6/R8 / 消费者 | PASS | 独立读全部20本段及16必要段外函数；核signed counter、字节清零、BG/OBJ、palette、参数和返回边界。R8已实际view；独立LZ77解码/ROM哈希、5个资源指针和24条六语言原文与remap索引/指针闭合。 |
| C13 | 自动名全覆盖 | PASS | 本段102个源码自动数据槽定义与原语102地址集合相同；75普通LAB、37个高寄存器编码、36B padding保持。外源D8530保留DEFAULT名/ID，仅DATA/EOL；无body、ABI、指令、context或未批准type变化。 |

## 状态: PASS

## 独立复核事实

正式102word、30target、36完整Function、112primary及全部EOL前态逐字段等于实际Main2。Main的24939个allstates与24877个slots分栏，不互相替代。Properties55157、Tiny41267/2239edges/21133incoming属于同一原生前态；旧17模块四字段与已验收Seg-1视图完全相等，POST亦必须全保留。四个必要callee地址为080dc1e8/080dc1f8/080dc32c/080dc35c，全部在模块18，无模块17注释例外。

D70E0的10个caller把返回值置于r0，并以r1=152调用init_pack_scroll_animation；D4988的参数为targetX/targetY。D715C选择06000000或06000680后加240；DC1E8清440字节，DC1F8绘Total、scene+C数值和DP。D7244两条带为13x2 tiles，X68/-12、Y144、bank11。D7288按低10位选择bitmap绘4x4 OK标记，bank12，X24+40*(i%5)、Y16+64*(i/5)。D7458仅陈述实际矩阵系数256-floor(128*delta/10)，不从系数推断视觉方向；D7552是OR DISPCNT bit10。

R8两LZ77资源头为10，实际BIOS入口0810e418为SWI12；保留历史bios_huff_uncomp名称，仅订正业务说明。独立解码得到13个4bpp BG tiles和32x20 map；当前BG1CNT为1d0d，palette bank13。四个logical ID的24条原始文本逐NUL字节核对，英文Total保留两个尾空格。

R7首cell既是表首，也是已有DEFAULT PTR符号所在地址；以批准USER替换该实际符号。其余17个cell的Main源primary为空，保持原symbols，不臆造PTR。080d72f9保留DEFAULT ID4611686018562487033/type/source/namespace，仅随Function自动派生名称；没有另一个显式setter。NULL为DWORD，不改造成pointer。全部76项表字节及边界before状态与实际Main2相等。

## 实施接口边界

instruction_eol.source_owner_name为后态名称。前态校验必须由source_owner_entry查询BEFORE_FUNCTIONS中的旧名称，再核actual function_containing；不能用后态名称拒绝真实前态。五Function native ABI、prototype、return/parameter storage与全部body范围保持。

107个实际新USER必须采用distinct、old-disjoint的真实ID映射验收，禁止连续ID或固定max假设。106个DEFAULT替换及1个EMPTY新增推导static38928/dynamic45534/total84462。SourcePlan另审，必须继承实际380pin原序前缀，并按完整emit_defined_data上下文验证native表达式；该语义PASS不预测实际exporter空白格式。

## R1-R9

| 项 | 结果 | 边界 |
|---|---|---|
| R1 | PASS | 31EQ、19复用/6numeric，4VRAM地址equate另计，共10GNU；结构化ROM标签不重复equate。 |
| R2 | PASS | 102source+5target USER、5Function改名；25既有USER目标保持。 |
| R3 | PASS | 新22DATA、50DATA保留及typed元数据闭合。 |
| R4 | PASS | 无新反汇编、Function、body或code修改。 |
| R5 | PASS | 36PLATE、12指令EOL、1外源EOL与完整旧名闭包一致。 |
| R6 | PASS | 完整消费者、实际参数域、单位和返回边界已独立读取。 |
| R7 | PASS | 72B新结构、17旧pointer保留、NULL新DWORD，源码正逆将由SourcePlan另审。 |
| R8 | PASS | 实际view及独立ROM解码、palette和六语言raw字节核对完成。 |
| R9 | PASS_PLAN_ONLY | Root source300/DB15和唯一完整BEFORE已绑定；实际回滚、唯一保存、源码/资产/build/全ROM逐字节验收仍属后续独立关口。 |

本审查未运行JVM/Ghidra/Program，未修改生产源码、proposal或Git；不授权实施或保存。

## Reviewer Verdict: F18-Seg-2 = PASS
