# 函数和数据细化计划 · `asm/17_duelfield_pack_frame.s`

> 范围 `[0x080cbf0c,0x080d5e84)`，共40824字节。主序已完成17/25模块，历史正引用补漏1项。按2026-11-20用户指令继续F17及后续模块，严格按段号推进，每段验收后单独提交。

## 一、规则

按 `doc/dev/methodology/refine-loop.md` 严格地址序执行。正引用原始块必须反汇编或carve；全ROM raw与THUMB+1均为0且完成块内入口核验后才可登记§5.1。Ghidra新增PLATE/EOL一律ASCII，PLATE最多500字符。先读消费者、既有常量及原始Thumb编码，再冻结方案和独立复核。

## 二、验收流程

每段执行 executor→reviewer→fixer。保存前备份源码与数据库，核真实只读前态、dry、完整实际后态及同Program强制回滚；独立验收后只保存一次，再用新进程及独立采集器验保存后态。随后全范围重导、mode注入、模块拆分、精确源码差异核验、资产导出和构建，整ROM逐字节相等后更新文档并单段提交。不push。

## 三、当前进度

Seg-1至Seg-5已完成独立复核、完整回滚演练、唯一保存、保存后核验及整ROM逐字节验证，已验收5/10段。模块133个Function和1398个word保持，自动数据标签1364→525，原始块9/3044B保持。普通控制流LAB单独统计，不作为数据槽残留。本段单独提交后按地址顺序继续Seg-6及后续段。

9个原始块共3044字节：Seg-6两块326B、Seg-7五块2662B、Seg-9两块56B。全部仍未按所属段分类；入口零引用不能代替块内入口、PC相对消费者和全ROM扫描。

## 四、工作记录

### 4.00 建档与独立测绘（2026-11-20）

从F16最终提交 `8720d1e036cf944633320fcc4321856c060d5927` 续接。独立RUN为 `output/refine-run-20261120-f17`，旧RUN冻结产物保持。源码242与数据库15文件已备份，3处既有LF差异和4份未跟踪重复清单另行保护。

原生核135个完整Function（模块133加前后邻接2）、1398个word和模块40824个逐字节状态。全部body ranges/size/hash、精确入口、段界及源码单元与ROM一致；5个无push短入口纳入完整核验，原始块和尾池无跨段切分。

Root建档门禁 `root-bootstrap-final-v1.json` SHA256 `0c89c0be882a4cba289869766a76afbaf24ef4a09c16abecd2efab479eb02624`；独立审查 `f17-bootstrap-review-v1.json` SHA256 `afd869eb97901cffa4bdf731955f80d3d32c985bb0f841f5071181e9f7089dc6`。

### 4.01 F17-Seg-1 验收（2026-11-20）

范围 `[0x080cbf0c,0x080cceb8)`，4012B、17个Function、164个word。完成61个EQ绑定、77个新池引用并保留26个既有引用；159个源槽与20个目标共179个USER标签，六个旧ANALYSIS符号的ID、namespace和source保持。三个函数订正为 `sort_oam_entries_by_priority`、`resolve_duel_result_from_history` 和 `tick_duel_field_input_state`。18条PLATE、185条EOL共203条ASCII注释完成。

R7仅carve外部 `[0x09e5abc8,0x09e5abdc)` 20B步进表，四项函数+1和NULL；首dword保持、四项新增dword和odd DATA引用，后32B原始表保持。总新DATA引用81；五个内部even跳表项由MOV pc,r0消费，保留pointer类型和原值，四个匿名项保持。无R4、Function/body/ABI/override改动。

实际前态、dry、完整POST及同Program强制回滚通过，84213个旧符号ID恢复；独立最终Phase1审查0项问题后仅保存一次，Ghidra确认Save succeeded。新进程check及独立Java三树后验全部通过，覆盖218完整Function、1403word、3733state、27040指令属性、17900闭包行和2059条typed边。保存后门禁SHA256 `78e0cf8f988840d008f11675393da67b9ecbfe2bb581bfae880038e5275e87c1`。

全范围重导、267pins、31个GNU定义、registry15替换+3追加、11项旧EOL登记、两份清单各3个name cell和精确17个source路径通过。49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `805e69aac67331a363783224e1d293936f914dffb3d9e6fd6f3e2690172fa4c3`。工作区既有LF差异及四份重复清单保持。生产前态v1的整数键诊断失败已归档，未修改数据库或源码；修正后static3/runtime2完整验收通过。

下一任务F17-Seg-2 `[0x080cceb8,0x080cdf6c)`，按顺序继续。

### 4.02 F17-Seg-2 验收（2026-11-20）

范围 `[0x080cceb8,0x080cdf6c)`，4276B、14个Function、173个word。完成97个EQ绑定、62个新DATA引用并保留14个既有引用；173个源槽及27个目标共200个新USER标签，8个既有目标USER保持。14个函数改名；15条PLATE、173条池字EOL和4条外部调用者EOL共192条ASCII注释完成。图形确认六阶段DP/SP/M1/BP/M2/EP、六个骰面和选边游标；多语言FontBase/TextBase+1偏移分别命名，保留0988AAF8的/string10类型。无R4/R7/type/body/ABI/override修改。

语义及源码计划独立审查通过，完整后态模型由Root独立重建后逐字段一致。实际前态、dry、完整POST及同Program回滚通过，84226个旧符号ID恢复；独立Phase1最终审查通过后只保存一次，Ghidra确认Save succeeded。新进程check及三份独立Java后验一致，覆盖229完整Function、1403word、4127state、29055指令属性、18373闭包行和2083条typed边。14个指针源的主符号DTO更新，类型与边拓扑保持；保存后门禁SHA256 `0610944915fbe792670f4eddf7d788eee5656c15ec071f017ce607343aaa2f49`。

继承267条实际已验收pins并新增15条，共282；173表达式为158native exact与15fallback。34个GNU定义、registry15替换0追加、两份CSV各14个name cell和命名txt14行通过；源码仅11条批准路径，其中2个ASM。四条caller EOL由本段脚本准确更新；rom.s、旧Refine脚本、Annotate既有登记及四份未跟踪重复清单保持。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `66821eb8833fbe142f91861eb3fec587eae5d8cf9319441779e6e73a643bcd74`。本段单独提交后按用户要求结束，不启动Seg-3，不push。下一任务F17-Seg-3 `[0x080cdf6c,0x080cedd0)`。

### 4.03 F17-Seg-3 验收（2026-11-26）

范围 `[0x080cdf6c,0x080cedd0)`，3684B、9个Function、149个word。完成77个EQ绑定、60个新DATA引用并保留12个既有引用；149个源槽及3个目标共152个新USER标签，21个既有目标USER保持。9个函数订正为属性多选对话与效果选项列表职责；10条PLATE、149条池字EOL及2条外部调用者EOL共161条ASCII注释完成。六属性图标、右向箭头及向上箭头均有资源与消费者证据。76个普通LAB及18B零对齐保持，无R4/R7/type/body/ABI/override修改。

独立语义与源码计划审查、Root完整三树后态重建和整体实现审查通过。fontText+A02=font+A03、A17双基址及effect+A0E非空计数与bit6绘制条件已分别说明，复用FONT_TEXT_ROW_COUNT_OFF。实际前态、dry、完整POST及同Program回滚通过，84226个旧符号ID恢复；实际Phase1独立审查后只保存一次，Ghidra确认Save succeeded。新进程check及独立Java三树后验一致，覆盖232完整Function、1403word、4445state、29215指令属性、18719闭包行和2092条typed边。12个指针源主符号更新，类型与边拓扑保持；保存后门禁SHA256 `fdca98421db55e442e04a2e72388deecb7c7b71a2069f71cb5f5648392245816`。

继承282条实际已验收pins并新增15条，共297；149表达式为134native exact与15fallback。9个GNU定义、registry10替换0追加、两份CSV各9个name cell及命名txt9行通过。源码仅10条批准路径，其中2个ASM；外部两条caller EOL准确更新，CF3B0 PLATE仅替换旧函数名。rom.s、旧Refine脚本、Annotate既有登记和四份未跟踪重复清单保持。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `31dc969d01d9e1199f8ef750d378b8902e9f4e305fe41215db6d630d56edb4b2`。本段单独提交后按地址顺序继续Seg-4及后续段。下一任务F17-Seg-4 `[0x080cedd0,0x080cff50)`，不push。

### 4.04 F17-Seg-4 验收（2026-11-26）

范围 `[0x080cedd0,0x080cff50)`，4480B、12个Function、180个word。完成103个EQ绑定、58个新DATA引用并保留19个既有DEFAULT来源且primary为True的引用；180个源槽及1个共享VRAM目标共181个新USER标签，21个既有目标USER保持。12个函数订正为效果选项更新、数值范围选择和20种怪兽种族选择职责；14条PLATE、180条池字EOL及2条外部调用者EOL共196条ASCII注释完成。20种族图标及1F5..208名称逐项核验；共享06012800按pack/general/race消费者命名。110个普通LAB及48B零对齐保持，无R4/R7/type/body/ABI/override修改。

共享callee完整数据流证明r0/r1为行缓冲宽高；本段23x16/25x2/16x2配置准确描述。CE218与CEA50两处旧PLATE仅把font0x17窄换为localized 23x16 line buffer，并同步既有registry tuple。此修正以本段R5登记，Seg-3所有冻结文档及证据保留。完整模型独立重建、实际前态、dry、完整POST及同Program回滚均通过，84226个旧符号ID恢复；实际Phase1独立审查后只保存一次，Ghidra确认Save succeeded。新进程check及独立Java三树后验一致，覆盖235完整Function、1403word、4743state、29475指令属性、19024闭包行和2102条typed边。19个指针源主符号同步，类型与边拓扑保持；保存后门禁SHA256 `3e62579bae64bdb64919593fbefbe78054accd924502f7ec6a71c4d063b2db56`。

继承297条实际已验收pins并新增15条，共312；180表达式为165native exact与15fallback。7个GNU定义、registry14替换0追加、两份CSV各12个name cell和命名txt12行通过；源码仅9条批准路径，其中2个ASM。rom.s、旧Refine脚本、Annotate既有登记、rom_data.inc及四份未跟踪重复清单保持。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `1505fcd39a5715922f24c417c3feef5668fd6b261e12dc1ebeea2053ccd1ea51`。本段单独提交后按地址顺序继续Seg-5及后续段。下一任务F17-Seg-5 `[0x080cff50,0x080d1088)`，不push。

### 4.05 F17-Seg-5 验收（2026-11-26）

范围 `[0x080cff50,0x080d1088)`，4408B、13个Function、178个word。完成88个EQ绑定、79个新DATA引用并保留11个既有引用（8个DEFAULT及3个USER_DEFINED，类型、operand和primary保持）；178个源槽及33个目标共211个新USER标签，21个既有目标USER保持。33个新目标含12个旧DEFAULT与21个无primary地址。11个函数订正为对话、YES/NO输入和区域卡列表职责；20条PLATE（13当前及7个段外R5）、178条池字EOL和1条外部调用者EOL共199条ASCII注释完成。11组图形、18条本地化文本、光标bank0及滚动条几何经独立核验；82个普通LAB及32B零对齐保持，无R4/R7/type/body/ABI/override修改。

语义、SourcePlan、完整模型和整体实现独立复核通过。实际前态、dry、完整POST及同Program回滚通过，84226个旧符号ID恢复；实际Phase1独立审查后只保存一次，Ghidra确认Save succeeded。新进程check及Java三树后验一致，覆盖244完整Function、1403word、5082state、32714指令属性、19373闭包行和2114条typed边。8个typed pointer源主符号同步，11条旧DATA引用和类型、边拓扑保持。额外两份独立全局ID getter证明37718个旧static ID保留（仅批准11个函数名订正），211个新USER与190个旧DEFAULT替换精确；保存后static37929、dynamic46318、总84247。保存后门禁SHA256 `1a715901b673b05a88c450cf71f1fa45947ae0e46f7e54f12de6996cb92d8dfa`，全局ID门禁SHA256 `4a8f4b041acfbcea9ea8a36111519e214cbfdbb5e3e848a320693f59bb685f7a`。

继承312条实际已验收pins并新增20条，共332；178表达式为158native exact与20fallback。32个GNU定义、registry20替换0追加、两份CSV各11个name cell及命名txt11行通过；源码仅10条批准路径，其中2个ASM。rom_data.inc的11个定义保持原有LF；rom.s、旧Refine脚本、Annotate既有登记及四份未跟踪重复清单保持。实际执行使用读取版本与快照已收敛的active2脚本；被静态门禁拦截的旧准备及采集证据保留，未执行旧脚本。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `6d95e845ec5984787c0200f5f7e3b39050cb8b8b7ba9fc5c064414e2396314dc`。本段单独提交后按地址顺序继续Seg-6及后续段。下一任务F17-Seg-6 `[0x080d1088,0x080d1bb4)`，不push。

## 五、地址路线图

| 段 | 范围（末端不含） | 字节 | Function | word | 数据自动名 | raw块/字节 | 状态 |
|---|---|---:|---:|---:|---:|---:|---|
| F17-Seg-1 | `0x080cbf0c..0x080cceb8` | 4012 | 17 | 164 | 159 | 0/0 | ✅ 完成 |
| F17-Seg-2 | `0x080cceb8..0x080cdf6c` | 4276 | 14 | 173 | 173 | 0/0 | ✅ 完成 |
| F17-Seg-3 | `0x080cdf6c..0x080cedd0` | 3684 | 9 | 149 | 149 | 0/0 | ✅ 完成 |
| F17-Seg-4 | `0x080cedd0..0x080cff50` | 4480 | 12 | 180 | 180 | 0/0 | ✅ 完成 |
| F17-Seg-5 | `0x080cff50..0x080d1088` | 4408 | 13 | 178 | 178 | 0/0 | ✅ 完成 |
| F17-Seg-6 | `0x080d1088..0x080d1bb4` | 2860 | 3 | 78 | 69 | 2/326 | 下一任务（未启动） |
| F17-Seg-7 | `0x080d1bb4..0x080d2ef4` | 4928 | 7 | 120 | 105 | 5/2662 | 待前段完成 |
| F17-Seg-8 | `0x080d2ef4..0x080d3e50` | 3932 | 10 | 141 | 141 | 0/0 | 待前段完成 |
| F17-Seg-9 | `0x080d3e50..0x080d4e8c` | 4156 | 24 | 106 | 106 | 2/56 | 待前段完成 |
| F17-Seg-10 | `0x080d4e8c..0x080d5e84` | 4088 | 24 | 109 | 104 | 0/0 | 待前段完成 |

### 5.1 全ROM零引用登记

尚无登记。9个原始块保留未分类状态，按其所属段逐块核验后处理。
