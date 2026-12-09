# Refine Review: F19-Seg-8

审查对象：Primitive v2 62c5d910、Firststage v2 360b475e、proposal 7fad6503。v1唯一 finding S8-C12-E70AC-STEP-SCALE-01 已由精确三文本修订闭合；旧包与NEEDS_FIX收据完整保留。

## 核验 (C1-C13)

| # | 结果 | 备注 |
|---|---|---|
| C1 | PASS | 地址序与路线图段8一致。 |
| C2 | PASS | 4040B源单元独立重构==ROM；raw0，结构化zero单列保持。 |
| C3 | PASS | 12片/24B逐byte全ROM raw与Thumb|1自扫0；不新增§5.1。 |
| C4 | PASS | 187值全ROM小端核对，73EQ/45对象闭合。 |
| C5 | PASS | 22文件7086定义独立AST全解析；38NEW/7REUSE完整同值列表与真实全EQ缺名证据核定。 |
| C6 | PASS | 212主标签+11函数新名合规、唯一，全84833现名无碰撞。 |
| C7 | PASS | 187source+25target DEFAULT转USER；95ADD空from、19PRESERVE既有DATA核心，8typed源边覆盖。 |
| C8 | PASS | 15PLATE引用现名；外4只PLATE，完整before/effective DTO与当前实际一致。 |
| C9 | PASS | 187EOL/15PLATE纯ASCII，PLATE最长461 bytes。 |
| C10 | PASS | 无carve；oddE6295实际值/同ID显示衍生明确，其余10odd缺失保持。 |
| C11 | PASS | 11现名与体内操作矛盾均列rename；BG/OBJ职责按真实消费者区分。 |
| C12 | PASS | E70AC已精确区分+26+=8*step、+25+=step及bit2 clear的+27+=8*step；全部消费者证据与高置信范围闭合。 |
| C13 | PASS | 187WORD与187自动源定义逐地址精确覆盖。 |

## 状态: PASS

## 修改清单

无未闭合项。E70AC的三个同步文本sink与proposal唯一同文案位置均改为442字节ASCII新描述：bit2 set时+26+=8*step、+25+=step并同步BG VOFS；bit2 clear时+27+=8*step。完整P逆变换只撤销三文本和correction record即与v1全字段相同；FS只更新明确版本/历史绑定，全部动作、名称、ABI/body、Before、roles、计数不变。

## R1-R9 独立复核证据

R1：全22个常量文件7086条表达式由独立只读AST解析，0 unresolved；45个EQ对象的全部同值定义核定，38NEW/7REUSE与完整Native global2868逐名交证。BG1HOFS的FFFC是Prng+1E2写入的-4，完整寄存器提交表映至04000014；不是同值clear-mask域。原segment249未拼造缺名键。

R2/R3：187源和25目标共212singleton DEFAULT主位、187槽值、73EQ/95ADD/19PRESERVE及8typed源边均以完整当前DTO核定；全84833名无碰撞。唯一oddE6295保同ID派生新名，其余10odd缺失保持。所有新名、187EOL和15PLATE符合命名与ASCII要求。

R4/R7：无新Function、类型、反汇编或carve动作。4040B逐source unit重构等于ROM；12片结构化zero共24B逐byte全ROM raw/Thumb|1独扫均0，保原态，不新增§5.1。

R5/R6：11个owned函数body与4个外部PLATE消费者完整阅读；15完整before/effective Function DTO、ABI/body/name边界核定。registry2224的完整AST计划为4REPLACE+11APPEND到2235；外4不改函数名/ABI/body。全25模块38048 annotated WORD逐字节核ROM；234值扫描57命中及45函数token物理行均全量闭合。SourceOnly F77AC确认为非空Scalar32，declared_value_class为null另行保留，最终Source表达式仍由后续原AST决定。

R8：九幅静态图/重包与完整消费者证据已独立复核。图形资源的BG/OBJ用途以机器写入路径为据；SB-OAM历史运行映射项仍OPEN，不从静态图推屏幕身份。

R9：本轮不执行Program、模型、Source、构建或Git。后续必须独立模型与实现准入、闭合备份、只读回滚试演、唯一保存及冷读/Java独立观察，Source原导出链和全33554432B逐字节/标准SHA1验证。没有提前声称实际执行通过。

## 权限边界

本收据仅为语义意图PASS：semantic_pass=True，model_generation_authorized=False，trial/persistent/source授权均False。Root可继续提交本次精确模型生成实现TEXT供单独实施审查；实际模型构造需另份generation admission。canonical review由Root同bytes安装，reviewer只写RUN TEXT。

## Reviewer Verdict: F19-Seg-8 = PASS

## 实际落地验收（2026-12-09）

上述语义审查记录保持原文。后续独立模型、唯一保存、冷读和Java八项观察已完成；本次从已保存的Ghidra状态继续，仅执行只读导出与源码同步，未重放apply。

- 源码实际终审PASS、0 finding：9产品全字节after/全逆、363保护成员、372/369副本与closed saved15一致。
- 原Word AST：531pins/245ANALYSIS/CAMP2/OPP1，779归一化行、435表达式断言；实际最终1592机器空格=1359继承+233当前，2join保持。两条Source注释规则四镜像和完整流逆变换通过；Native原EOL保持，EE010无编码桥。实际parent projection与继承接口已由独审绑定。
- 库存5417行，仅11个既有名称变化；registry2235、GNU63；无新Function/type/R4/carve。
- 49/49资源导出、18200文件完整保持，构建与33554432B ROM逐字节相等，`fc /b`退出0，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
- 模块171Function/171声明/1652word，余146auto（DAT119/PTR27）；Seg8 auto0/raw0。§5.1无新增，SB-OAM/backlog1/R5-DDDD4 OPEN保持。

实际保存门 `f19-seg8-saved-native-gate-v1.json`：`461087d71fbce733977247c86f6dd6905d94f653eb896cc09cacefc1ee8f41eb`；源码/ROM门 `f19-seg8-source-pipeline-v1-final.json`：`8718c48763d92ab70ddca072fd312bfd56505764d188c62c30c130dc515ce684`；实际终审 `f19-seg8-source-actual-final-review-v1.json`：`2a00914b543a35dbe009d631945715c49533765a556389c87dde68a576feaafc`。三者均位于 `output/refine-run-20261130-f19/`。

本次按用户指令完成Seg-8提交后停止，Seg-9未启动。
