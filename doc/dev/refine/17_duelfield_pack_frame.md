# 函数和数据细化计划 · `asm/17_duelfield_pack_frame.s`

> 范围 `[0x080cbf0c,0x080d5e84)`，共40824字节。主序已完成18/25模块，历史正引用补漏1项。按2026-11-20用户指令继续F17及后续模块，严格按段号推进，每段验收后单独提交。

## 一、规则

按 `doc/dev/methodology/refine-loop.md` 严格地址序执行。正引用原始块必须反汇编或carve；全ROM raw与THUMB+1均为0且完成块内入口核验后才可登记§5.1。Ghidra新增PLATE/EOL一律ASCII，PLATE最多500字符。先读消费者、既有常量及原始Thumb编码，再冻结方案和独立复核。

## 二、验收流程

每段执行 executor→reviewer→fixer。保存前备份源码与数据库，核真实只读前态、dry、完整实际后态及同Program强制回滚；独立验收后只保存一次，再用新进程及独立采集器验保存后态。随后全范围重导、mode注入、模块拆分、精确源码差异核验、资产导出和构建，整ROM逐字节相等后更新文档并单段提交。不push。

## 三、当前进度

Seg-1至Seg-10已完成独立复核、完整回滚演练、唯一保存、保存后核验及整ROM逐字节验证，已验收10/10段。模块133个Function保持，word1398→1517，自动数据标签1364→0，原始块9/3044B→2/56B。剩余两块均已登记§5.1。普通控制流LAB单独统计，不作为数据槽残留。主序完成18/25模块，历史正引用补漏1项。本段单独提交后按地址顺序继续文件18建档拆段及后续模块，不push。

Seg-6与Seg-7正引用原始块已完整处理。Seg-7五块2662B分解为2174B指令、460B池字与28B对齐。Seg-9两块56B已完成全部28个半字入口的raw/THUMB+1全ROM扫描、直接分支/ADR入口检查及56个逐字节原生状态核验，按§5.1保留原始字节。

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

### 4.06 F17-Seg-6 验收（2026-11-26）

范围 `[0x080d1088,0x080d1bb4)`，2860B、3个Function、78个既有池字及4个R4新池字。完成51个EQ绑定、11个新DATA引用、20个既有引用保持；82个源槽、14个独立目标及4个join共100个新USER，2个共享表base只创建一次。79个DEFAULT替换、21个空primary新增。3个函数改名、6条PLATE和82条池字EOL共88条ASCII注释；15条typed pointer边的source/target primary同步，类型、operand、primary及原值保持。两个MOV pc,r0内部跳表保留even值，无THUMB+1改写。

两块正引用原始数据28B和298B已完整处理：142条Thumb指令304B、4个dword16B及3处零对齐6B。只对6个代码span设TMode1及反汇编；池字和对齐排除。父Function `080d136c` body由1466B/9ranges扩展至1770B/13ranges，精确增加304B代码，body SHA256 `ce3a036d1b60f6037e54f4f5e6739d5798c1dec4fb94f93eec784b38e49d1603`；不新增Function，ABI保持。25条自动DEFAULT流引用精确核验。箭头语义明确为一像素X移动；LSL19/LSR24提取u16 bits12:5，阶段就绪检查逐区间写明，外部卡列表tick保留u32返回。

语义、SourcePlan、完整模型和整体实现独立复核通过。实际前态、dry、完整POST及同Program强制回滚通过，84247个旧符号ID恢复；实际Phase1独立审查后只保存一次。新进程check和独立Java三树后验一致，覆盖247完整Function、1407word、5214state、33169指令属性、19497闭包行和2114条typed边。额外两份全局ID getter证明37929个旧static ID保留（仅3个Function改名），100个新USER与79个DEFAULT替换精确；保存后static38029、dynamic46239、总84268。保存后门禁SHA256 `baeec75beb03c90c6ba4bcc3a22be8e73b3917945f3c0cb2748006940b4e01d3`；全局ID门禁SHA256 `65b2520c1830d5ac1c87bcacc31ca4ce2e67f2b67f9b1ba9121ef34e38d345c5`。

继承332条实际pins，新增fallback为0，82表达式全部native exact。14个GNU定义（duel_field12、rom_data2）、registry6替换0追加（完整1831条及3个历史非FUN键保持）、两CSV各3个name cell及命名txt3行完成；仅temp函数清单的父body length从1466改为1770，其余字段保持。源码仅9条批准路径，其中2个拆分ASM及中间all.s；R4区块和新增标签均完成精确逆向验证。实际执行前修正了辅助工具的registry索引格式及274快照计数；首轮只读前态另拦截nullable178行误入结果，数据库和源码保持，修正采集器后，完整POST演练又拦截四池字新增8个奇数字节闭包行未建模；独立ownedFalse诊断导出完整三树并精确恢复基线，修正模型后重做新版本审查及全部实际验收；外围控制器另以独立sidecar修正旧轮次验证文件名，补丁与独立审查记录并入最终实际阶段验证，旧版与失败证据冻结保留。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `168b86337c7986a7614565a62914bc161f050c7625915a8c96f0f261f435488c`。本段单独提交后按地址顺序继续Seg-7及后续段。下一任务F17-Seg-7 `[0x080d1bb4,0x080d2ef4)`，不push。

### 4.07 F17-Seg-7 验收（2026-11-26）

范围 `[0x080d1bb4,0x080d2ef4)`，4928B、7个Function、120个既有池字与115个R4新池字。完成127个EQ绑定、82个新DATA引用、26个既有引用保持；310个新USER由125个DEFAULT替换和185个空primary新增组成。6个函数改名、10条PLATE及235条池字EOL共245条ASCII注释完成。24条typed pointer边的source/target primary同步，全部2114条边的拓扑、类型、operand、primary及原始even值保持。既有67个普通LAB保持，D29F4按批准语义改名。

五块正引用原始数据2662B已成为1057条Thumb指令2174B、115个dword460B及14处零对齐28B。只对26个代码span设置TMode并反汇编；三个父body分别为D1BB4的1674B/14ranges、D2690的662B/12ranges及D2A08的426B/10ranges，不新增Function且ABI保持。229条自动DEFAULT流引用逐项核验。共享card_subtype_category_table与zone_card_list_step依据全部消费者命名；EE3A8 tile-row helper明确目标行距0x40字节及u16截断，R8两张卡片窗口图形与ROM像素核对通过。

语义、SourcePlan、完整模型和整体实现独立复核通过。实际前态、dry、完整POST及同Program强制回滚通过，84268个旧符号ID恢复；实际Phase1独立审查后只保存一次。新进程check与独立Java三树后验一致，覆盖264个完整Function、1522word、5650state、36549指令属性、19909闭包行和2114条typed边。全局ID后验static38339、dynamic46114、总84453。保存后门禁SHA256 `9b5e24ac68bf3611b9ff6a2bb4fd8ba56650f0171cd50c6ec2bbe19184a5b286`；全局ID门禁SHA256 `39ee4b6d56d44d832d9765a61b7ea9057005f28840ebc54fedc8cf53c6901182`。

继承332条实际pins并新增9条，共341；235表达式为226个native exact和9个fallback。13个GNU定义、registry10替换0追加（完整1831条及历史非FUN键保持）、两份CSV各6个name cell及命名txt6行完成；temp函数清单同步三个父body length。源码仅12条批准路径，其中3个拆分ASM及中间all.s，五块R4完成精确逆向验证。既有LF与四份重复清单保持。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `c660caf9d632360463ca20da10914486e6873949deabd7b56c8ed1a9efd655ac`。本段单独提交后按地址顺序继续Seg-8及后续段。下一任务F17-Seg-8 `[0x080d2ef4,0x080d3e50)`，不push。

### 4.08 F17-Seg-8 验收（2026-11-26）

范围 `[0x080d2ef4,0x080d3e50)`，3932B、10个Function和141个池字。完成87个EQ绑定、47个段内新DATA引用、7个池引用保持；两个外部回调表源槽另增DATA与EOL并保留原DEFAULT名字，留Seg-9按序命名。145个新USER为143个DEFAULT替换与2个空primary新增。三个函数订正为filter父frame出口、单条目名称或图标渲染、卡片category比较；11条PLATE、141池字EOL与2条外部DATA EOL共154条ASCII注释完成。函数body、ABI、121个普通LAB、78处高寄存器指令及17处零对齐34B保持，无R4。

外部 `[0x09e5abdc,0x09e5abfc)` 32B比较回调表已在rom.s结构化为7个fn+1和NULL。七个既有pointer类型与odd DEFAULT DATA引用保持，仅NULL新建dword；末端pack_00_card_list边界保持。两个消费者以八位list style减1索引，后段两个回调函数只保护既有状态。D3DC5的DEFAULT派生名随函数改名自动更新，原ID、namespace和source保持，不做额外setter。直接callee F37D4的文字绘制注释明确普通nibble背景与font bit7的双byte覆盖路径，F370C仅作保护。35个图标与ROM像素核对完成；glyph轮廓8与前景7依据两mode共300glyph的mask包含性订正。

完整前态、语义、SourcePlan、独立完整模型与实现复核通过；实际POST与同Program强制回滚精确恢复84453个旧符号ID，随后只保存一次。新进程check与独立Java三树后验一致：271个完整Function、1530word、5903state、37121指令属性、20150闭包行和2121条typed边。全局ID后验static38484、dynamic45971、总84455，145个实际新ID按distinct/disjoint映射核验，不要求连续或固定max。保存后门禁SHA256 `38422410ed9db214208b3c91e13289310de04d13ec3e712ac6d8670baec34951`；全局ID门禁SHA256 `f6a65c4ba66e104902f96aad3f70c573416848f476e726d887b2aa8f8d705a4f`。

143个管理表达式为135个native exact与8个硬件地址fallback；继承341条实际pins并新增8条，共349。7个GNU定义、registry11替换0追加（完整1831条保持）、两份CSV各3个name cell及命名txt3行完成，无body length变化。源码精确11条批准路径；3份ASM保持CRLF、rom.s保持LF，R7 32B及所有命名和注释投影正逆相等。card_stats_table两个历史同名USER保持，GNU值按既有结构化数据label确定。日期与glyph命名修正的旧版本均归档，最终链只引用当前版本。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `ffa7dee1503e5009461b1ddf94776bc1d1092e95b9fd9d461b2fb44cfb367ad4`。本段单独提交后按地址顺序继续Seg-9及后续段。下一任务F17-Seg-9 `[0x080d3e50,0x080d4e8c)`，不push。

### 4.09 F17-Seg-9 验收（2026-11-27）

范围 `[0x080d3e50,0x080d4e8c)`，4156B、24个Function和106个池字。完成52个EQ绑定、35个新DATA引用及19个既有池引用保持；106个源槽和15个目标共121个新USER标签，替换119个DEFAULT并在两个空primary处新增。十个函数订正涵盖属性/种族比较、选择排序、卡包轮廓加载/绘制/位置/布局及三种BG行文字渲染。67条PLATE、106条池字EOL与D62CE调用点EOL共174条ASCII注释完成，包含43个必要外部R5订正；F68EC参数准确区分Q8统一缩放与模128角度。全部函数body、ABI、110个普通LAB、157处高寄存器指令及29处零对齐58B保持，无R4、新datatype或新carve。

两处零引用原始块36B与20B登记§5.1，保留全部56个字节的未定义、无owner、无入引用状态和两个末端边界。既有32B比较回调表只同步ABF0/ABF4两项函数名，七项fn+1、NULL、类型和DEFAULT引用保持。两处odd符号和D70D0的PTR派生名自动更新，三个旧ID、source和namespace保持，无额外setter。卡包轮廓与背景资源已独立解码并逐像素核对。

完整语义、SourcePlan、独立后态模型及实现复核通过；真实完整POST与同Program强制回滚恢复84455个旧符号ID后只保存一次。新进程check与独立Java三树后验一致：367个完整Function、1595word、6461state、46583指令属性、20921闭包行和2121条typed边。全局ID后验static38605、dynamic45852、总84457，121个新ID按distinct/disjoint映射核验；三个DEFAULT派生ID完整保持。保存后门禁SHA256 `9d34330cd8c473672abc52ae97f0a24b57390b68480a0ba2a9e67204a38dea88`，全局ID门禁SHA256 `99994a5adbe4822cd629206dfb9adfabc29154e044f2964ee4d7e744f1e6d413`。

106个管理表达式为93个native exact与13个fallback，349条实际既有pins完整继承至362；13个新fallback的原始表达式按实际导出的0x%08x数值格式固定。新增26个GNU定义（12数值、14地址），复用既有BG_CHAR_VRAM_CB2；registry按完整AST做7替换、60条地址序追加，1831→1891，其余旧tuple顺序和三个non-FUN key保持。两份CSV各10个name cell及命名txt10行同步，无body length变化。11条批准源码路径、五份ASM正逆和换行、四份既有重复清单保护均通过。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `8f64bcf88855d0b291a659b97d816a14e757955c57240c12fe8b6df1cd6fbe99`。本段单独提交后按地址顺序继续Seg-10及后续模块。下一任务F17-Seg-10 `[0x080d4e8c,0x080d5e84)`，不push。

### 4.10 F17-Seg-10 验收（2026-11-28）

范围 `[0x080d4e8c,0x080d5e84)`，4088B、24个Function和109个池字。完成47个EQ绑定、15个新DATA引用及47个既有引用保持；108个源槽与4个目标共112个新USER标签，替换108个DEFAULT。六个函数订正覆盖BG价格行、名称滚动、NEW徽章脉冲、操作标签、卡片滚动输入与Y插值。29条PLATE、109条池字EOL、D62C8调用点EOL及D7054外部数据EOL共140条ASCII注释完成。switchD_080d5132命名空间及D513C既有ANALYSIS符号、全部函数body/ABI和普通控制流保持。

R7完整carve `[0x09e493e0,0x09e49438)` 88B，包含21项fn+1和NULL；21个既有pointer类型与DEFAULT odd DATA引用保持，仅NULL新增DWORD。外部D7054只接通DATA引用、EOL和导出表达式，保留既有DEFAULT名与ID。两处odd默认符号名随改名自动投影并保持原ID，不新增PTR源符号。段内raw0，无R4或body变化；Seg-9两块56B继续按既有§5.1登记保护。

完整语义、SourcePlan、独立模型、实际完整POST及同Program强制回滚复核通过后仅保存一次；新进程check及独立Java三树后验通过：393个完整Function、1618word、6857state、47825指令属性、21318闭包行和2142条typed边。全局ID为static38717、dynamic45744、总84461，112个新USER ID及两个既有DEFAULT派生ID完整核验。保存后门禁SHA256 `13768015397c526ae77752b30819e47489c61ae315c5d83516085f5ac01fb467`，全局ID门禁SHA256 `f9cee686f8d33c15f481793b4ead59595fedcdc36a2387c5e3d880a208afd5f4`。

110个管理表达式为92个native exact和18个数值fallback，362条实际既有pins按原顺序完整继承至380；native列使用完整emit_defined_data渲染结果。新增22个GNU定义，registry按实际AST做6替换与23条地址序追加，1891→1914；两份CSV各6个name cell和命名txt6行同步，无body length变化。精确11条source路径、五份ASM正逆、工作区LF及四份重复清单保护通过。

49/49资产导出、构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`；源码门禁SHA256 `e593d1d05724cee280d38db9af14031af6fdc7bd103fbeb123f7ebc2b609fba5`。F17全10/10完成，133个Function、1517word、自动名0；仅既有§5.1两块56B保留。主序完成18/25模块，历史正引用补漏1项。本段单独提交后按地址顺序继续文件18建档拆段及后续模块，不push。下一文件 `18_pack_card_info.s` `[0x080d5e84,0x080df368)` 尚未分段，下一任务为建立活动文档并按函数边界拆段。

## 五、地址路线图

| 段 | 范围（末端不含） | 字节 | Function | word | 数据自动名 | raw块/字节 | 状态 |
|---|---|---:|---:|---:|---:|---:|---|
| F17-Seg-1 | `0x080cbf0c..0x080cceb8` | 4012 | 17 | 164 | 159 | 0/0 | ✅ 完成 |
| F17-Seg-2 | `0x080cceb8..0x080cdf6c` | 4276 | 14 | 173 | 173 | 0/0 | ✅ 完成 |
| F17-Seg-3 | `0x080cdf6c..0x080cedd0` | 3684 | 9 | 149 | 149 | 0/0 | ✅ 完成 |
| F17-Seg-4 | `0x080cedd0..0x080cff50` | 4480 | 12 | 180 | 180 | 0/0 | ✅ 完成 |
| F17-Seg-5 | `0x080cff50..0x080d1088` | 4408 | 13 | 178 | 178 | 0/0 | ✅ 完成 |
| F17-Seg-6 | `0x080d1088..0x080d1bb4` | 2860 | 3 | 82（含R4新增4） | 69已清除 | 0/0 | ✅ 完成 |
| F17-Seg-7 | `0x080d1bb4..0x080d2ef4` | 4928 | 7 | 235（含R4新增115） | 105已清除 | 0/0 | ✅ 完成 |
| F17-Seg-8 | `0x080d2ef4..0x080d3e50` | 3932 | 10 | 141 | 141已清除 | 0/0 | ✅ 完成 |
| F17-Seg-9 | `0x080d3e50..0x080d4e8c` | 4156 | 24 | 106 | 106已清除 | 2/56（§5.1） | ✅ 完成 |
| F17-Seg-10 | `0x080d4e8c..0x080d5e84` | 4088 | 24 | 109 | 104已清除 | 0/0 | ✅ 完成 |

### 5.1 全ROM零引用登记

| Seg | 范围（末端不含） | 字节 | 观察与处置 |
|---|---|---:|---|
| F17-Seg-9 | `0x080d4124..0x080d4148` | 36 | Thumb形态30B、零对齐2B、字面量4B，仅作形态登记。全部18个半字入口raw/odd全ROM零命中，直接入口及入引用为0，保持原incbin。 |
| F17-Seg-9 | `0x080d4964..0x080d4978` | 20 | Thumb形态10B、零对齐2B、字面量8B，仅作形态登记。全部10个半字入口raw/odd全ROM零命中，直接入口及入引用为0，保持原incbin。 |

两块全部56个字节的InstructionAt、DataAt、DataContaining和owner均为空，TMode=0，末端邻接状态保持。依据primitive4与独立语义review4完成登记，未创建Function或datatype。
