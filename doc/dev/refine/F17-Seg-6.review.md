# Refine Review: F17-Seg-6

2026-11-27。范围 `[080d1088,080d1bb4)`。正式 firststage **v2** 与 primitive **v3** 独立审查 PASS；此为语义方案审查，实际模型、脚本、回滚、保存及 ROM 验收另行执行。

## 输入与独立执行

唯一 manifest：`output/refine-run-20261120-f17/f17-seg6-semantic-firststage-final-v2.json`（5200B，SHA256 `ea557b9d902b3661484683e24c81eb4e0490de2054c44c4e406e838864769b8b`）。唯一原语：`f17-seg6-semantic-primitives-v3.json`（1186460B，SHA256 `0829dbf028abe1667fec43a0b0312ad71a80ac37838de819bd81ef2df5266473`）。旧原语1/2及firststage1为inactive历史，未覆盖旧产物。

自行从当前源码重建2860B并逐ROM比较；每个raw半字候选执行全ROM raw/odd扫描；原始Thumb opcode独立推导CFG与引用；247个完整Function body逐ROM SHA复核。未调用Program/JVM/Ghidra，未运行构建、Git或修改生产源码。

## 核验（C1–C13）

| # | 检查 | 结果 | 独立证据 |
| --- | --- | --- | --- |
| C1 | Rule1 / 顺序 | ✅ | Seg5独立提交e59b3d97后续接[080d1088,080d1bb4)，2860B/3Fn，与活动路线§五一致。 |
| C2 | Rule2 / raw | ✅ | 独立重建全段2860B等于ROM，2raw=326B精确分为142指令304B、4pool16B、3zero6B；全部R4，无保留正引用raw。 |
| C3 | Rule3 / ref-scan | ✅ | 自行重跑所有163raw半字候选及ROM/table/case/函数目标的全ROM每字节raw/THUMB|1扫描；两个case表提供5+8真实even引用，资产内偶合命中完整保留，不进入§5.1。 |
| C4 | R1 / 字值 | ✅ | 82word全部重读ROM little-endian；51EQ、83旧literal LDR和4新READ的slot/rd由opcode独立核；R4四pool原值25A4/05A6/25A8/05AA保持。 |
| C5 | R1 / 复用 | ✅ | 独立求值6638.equ+13.set=6651定义，0未解；5复用和12新numeric的全部同值alias集合精确。141旧别名属BG框边/op31，当前OBJ箭头域独立；2ROM address equate新建有证据。 |
| C6 | R2 / 名称 | ✅ | 82slot/12case/4join/2ROM共100新USER唯一，3Fn更名合计103primary无重复；新增名均snake_case，与37929当前static symbols无碰撞。2tablebase与首word共享primary且一次创建。 |
| C7 | R3 / 接通 | ✅ | 11空refs槽加operand0 USER DATA；20既有DATA保持5USER+15DEFAULT的原type/source/operand/primary。16target内2tablebase共享slot；14独立target+4join明确标签计划。 |
| C8 | R5 / 现名 | ✅ | 全247Fn注释独立检索命中5PLATE/0EOL，6PLATE全覆盖；3段外仅94398/25E0/2EF4。after均无当前旧名和FUN/DAT/DWORD自动引用。 |
| C9 | ASCII | ✅ | 6PLATE+82wordEOL=88条，全部ASCII且≤500字符；before旧中文注释仅作完整保护证据。 |
| C10 | R7 / THUMB | ✅ | 无R7 carve或新pointer类型。现有2base+13case表项均由mov pc,r0消费，保留even原值及/undefined *和DEFAULT DATA，不统一加1。 |
| C11 | 误名订正 | ✅ | 完整当前3体/两raw/关键消费者支持cursor、entries、总OAM renderer三名。6PLATE覆盖共享消费者；D25E0真实阈值订正，D2EF4文档返回u32，nativeABI保持。 |
| C12 | R6 / 证据 | ✅ | 82槽有file:line/ROM/high及完整消费者。R8逐32tile区域/32Bpalette和2u16 bank表独立ROM核、实际view；LSL19/LSR24为bits12:5八位，箭头X±1、FFFFA400与u16A400区别准确。 |
| C13 | 残留覆盖 | ✅ | 独立69原auto定义均在primary计划，含两raw入口；78旧word+4新pool全覆盖。59原普通Global LAB及D1AF6保留，不创建新DEFAULT派生。 |

## R1–R9 与结构保护

R1：51EQ、12新numeric/5复用、2ROM address equate，所有值与消费者域闭合。R2/R3：100新USER为82source+14独立target+4join，1738/19AC既是tablebase也是首word，只创建一次。79DEFAULT替换与21EMPTY新增，3个Function只更名。20旧DATA核心完整保持。

R4：独立GNU解码、原ROM opcode及只读Pseudo均为142heads/304B。12个distinct case roots精确可达全部heads，普通自动引用为4READ(op1)+10CALL(op0)+11JUMP(op0)，全部DEFAULT/primaryTrue；没有流边进入pool/padding。163raw半字严格分为142heads、10BL tails、8literal halves、3padding。6个exact代码span仅代码设TMode1；4pool建/dword，3pad保持未定义与TMode0。无computed-switch flow、FlowOverride、Function create/delete/merge。实际DisassembleCommand须受精确codeSet限制并关闭自动分析。

父D136C body以旧1466B/9ranges与304B代码作规范化并集，结果1770B/13ranges；SHA256 `ce3a036d1b60f6037e54f4f5e6739d5798c1dec4fb94f93eec784b38e49d1603`。旧body每字节保留，pool/padding不合入。所有其他Function属性、ABI、参数、返回、storage、namespace、flags保持。

R5/R6：3rename、6PLATE和82EOL。D1088控制为有效count上限5，style字段bits12:5；styles1/2使对应左右箭头X坐标一像素往复，四writer调用继续执行。D25E0为phase0与>71返回1、1..5返回0、6..38比较aux_count与clamped_count、39..71检查aux_count非零。D2EF4调用者CC342/CC346实际消费r0，DOC_ONLY签名为u32，nativeABI不写。R7为空；computed-goto even表不加THUMB位。

R8：实际view图2，32个资源tile区与32B palette逐ROM hash核对，两header u16表值分别为2,0,2,0,2,0,0,1和0,0,2,0,1,1,2。四R4 style为剑、盾、星爆、四色方块，bank2/0/2/0与priority1；record marker用bank10=085104A0，side arrows用bank0。F684C将额外1000并入attr1水平翻转，不作为palette。

## 完整 before 与实施边界

真实fresh Main247Fn/1407word/5214state/223targets/40824module bytes，Properties33027行、755显式PC：577现有Instruction、163raw空半字、15DATA源。所有755PC属于Main和Tiny，不能以owner替代InstructionAt。142未来heads由真实只读Pseudo证实，live Contextwrites0/事务0。R4后原178nullable中142成为Instruction，余36仍null。

Tiny19489rows/2114typed edges/17561incoming：15source_primary与15target_primary元数据更新，所有pointer类型、even值与DATA核心及边拓扑/重复次数保持。59普通LAB保持。三树POST模型须推导新增指令、4pool、函数body、TMode与所有持有者，不能沿用前段target0或source/target完全互斥断言。

BEFORE全局37929static+46318dynamic=84247；计划新增100static并替换79DEFAULT，POST预期38029static/46239dynamic/84268total。此处为模型期望，保存后额外全局census以实际结果验收；回滚须恢复原84247及完整before，不能将BEFORE总数用于POST。

R9：物理source269/DB15、fresh三树/Pseudo均已绑定。后续仍须SourcePlan实算1398旧词/1402后词与实际332pins、完整模型及实现审查、同Program ownedFalse POST/恢复、唯一保存、新进程check/独立后验、49资产与33554432B整ROM逐字节验证。本审查不授权持久保存。

## 状态: PASS

必须修复项：0。前置发现的arrow-motion与D2EF4 DOC_ONLY返回值已在primitive3/firststage2闭合，旧冻结产物保持。

## Reviewer Verdict: F17-Seg-6 = PASS
