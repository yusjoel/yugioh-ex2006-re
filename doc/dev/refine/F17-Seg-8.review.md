# Refine Review: F17-Seg-8

2026-11-26。范围 `[080d2ef4,080d3e50)`，3932B/10Fn。正式 firststage **v2**、primitive **v2** 的独立语义审查 **PASS**。本结论仅评语义与计划完整性；完整模型、SourcePlan、实现及实际回滚/保存/ROM验收另审。

## 输入与独立复核

唯一firststage：`f17-seg8-semantic-firststage-final-v2.json`，5474B，SHA256 `da4c8743a8a4a058fc18ccdfba82b508daa34a577f3d10b592aa7e3747a856a2`。唯一原语：`f17-seg8-semantic-primitives-v2.json`，2960698B，SHA256 `9d161d977608b0aad19f4405475dc51b36d7d71cab12de5dfc911ba3bc7c409f`。正式proposal/slots/plates、Root full-before FINAL2/Main2、Properties1/Tiny1、scope3、R5 supplement1及R8 FINAL3全部逐文件大小/SHA256验证。

独立P0：`f17-seg8-reviewer-p0-independent-partial-v1.json`（40236B，SHA256 `30807d7a536c2b097bfb54700938855e12395b4fca95b257b9ce00accebc28ea`）。独立R8/字形角色证据：`f17-seg8-reviewer-r8-and-glyph-param-independent-v1.json`（4751B，SHA256 `e76532f98c81c5a7508cbb49e0c2ef4475ba68624c49687cb75a4cce39db7cc0`）。自行重建源码字节、全ROM raw/odd扫描、Thumb LDR/BL/high-register解码、全部271Fn ROM body hash、常量求值和图像像素核对。未调用Program/JVM/Ghidra，未构建，未修改生产源码、进度或Git。

## 核验（C1–C13）

| # | 检查 | 结果 | 独立证据 |
| --- | --- | --- | --- |
| C1 | Rule1 / 顺序 | ✅ | Seg7已独立提交142ef906；活动路线§五的Seg8为[080d2ef4,080d3e50)3932B/10Fn，紧接已验收Seg7。仅授权外部R7表与直接callee F37D4 PLATE补正，不提前细化Seg9。 |
| C2 | Rule2 / raw | ✅ | 独立从源重建3932B并逐ROM相等：1600指令单元、141池字564B、17处零对齐34B；段内INCBIN/.byte为0。外部独立32B比较回调表全部carve，前后边界保持。 |
| C3 | Rule3 / ref-scan | ✅ | 自行重扫全ROM所有字节偏移且保留重叠/非对齐命中：10入口raw全0，前5入口odd全0，后5比较器odd各1，恰为ABDC..ABEC五cell。表base仅D40E4/D41E4两raw命中、odd0；有引用表未进入§5.1，登记0。 |
| C4 | R1 / 字值 | ✅ | 141池字、2外部链接字、8表cell均独立little-endian重读ROM并与fresh before逐字典相等；87EQ数值全等。142条PC-relative LDR与67BL目标已由opcode独立解码，78高寄存器指令保护。 |
| C5 | R1 / 常量复用 | ✅ | 独立求值source279中6665.equ+13.set=6678唯一常量，0未解；12复用的完整同值alias集合与原语逐项一致。4新numeric值均无既有别名；8008复用字形参数域CARD_DESC_RENDER_PARAM。 |
| C6 | R2 / 名称 | ✅ | 148primary地址和名字均唯一、snake_case且对38339既有static符号无碰撞。145新USER为143 singleton DEFAULT替换和2 EMPTY创建；3Function改名另计，18既有USER目标保持。 |
| C7 | R3 / 接通 | ✅ | 47段内加2外部DATA引用均有明确USER_DEFINED/op0/primary计划；7段内既有DATA及7表DEFAULT odd DATA完整保持。2121typed边逐fresh核对，2source_primary更新、0新target-primary边、1自动Function+1名称投影，无新增typed拓扑。 |
| C8 | R5 / 现名 | ✅ | 全271Fn完整注释扫描的两条旧名命中均纳入11PLATE；0旧名EOL残留。独立解析RENAMES得1831唯一key，11个before三元组逐字相等，replace11/append0；after PLATE不引用自动FUN/DAT/DWORD/LAB名。 |
| C9 | ASCII | ✅ | 141池字EOL+2外部data EOL+11PLATE共154条，逐条ASCII且不超过500字符，最长478；正式slots/plates文档与原语after文本逐字对应。 |
| C10 | R7 / 指针值 | ✅ | 表32B的前7值逐ROM证明为现有Function+1，第8值为0。前7既有/undefined *、DEFAULT DATA/op0/primary及各cell符号完整保持；仅NULL单元新DWORD且无符号/引用，33个byte和边界before已逐项核对。 |
| C11 | 误名订正 | ✅ | 完整10Fn路径及消费者支持3改名：父栈过滤出口、单entry名称/图标渲染、类别比较。其余比较器保留名并精确写名称键/ATK/DEF/level及相减方向；全部271Fn ABI/body/no-return保持，R5仅F37D4 PLATE。 |
| C12 | R6 / 语义证据 | ✅ | 141槽含file:line与high证据；独读共享父栈出口、bits12:5八位字段、combined window/selection mask、原/过滤entry ring索引和各比较键。35图标7769非零像素与124304放大像素逐ROM一致；300字形mask证明8C08轮廓8/C07普通前景7，8008双pass同步修正。F37D4普通/alternate路径和r1=0行为分别核实，r2入口不消费。 |
| C13 | 自动名覆盖 | ✅ | 段内141原auto定义与原语141地址集合完全相等，包含PTR_card_stats_table_080d3e08；全部已列USER计划，121普通LAB保持。2外部链接源DEFAULT名字/ID保护，D3DC5只自动派生名变化而不创建USER。 |

## 关键保护与已闭合问题

- R7表前七Pointer的类型、数据范围及DEFAULT引用不重建；NULL是唯一新DWORD。D3E50/D3F4C两个既有Function完整DTO保持，仅用于回调表达式闭合。D40E4/D41E4只加DATA/EOL，保留两处DEFAULT名字、ID与类型。
- D3DC5的旧ID `4611686018562473413` 保持；`compare_zone_list_card_categories+1` 由已批准Function更名自动投影，不执行显式符号setter，不计新USER。
- 2144个required Properties PC均是实际Instruction并与Main文本相等；334个nullable PC均无Instruction。2478个显式PC全部属于Main，Tiny的5903个seed与Main slot集合完全相等。271Fn/1530word/37121属性/20150闭包行/2121typed边为完整当前观测范围。
- 轮廓/前景角色问题已在primitive2、Main2缺失EQ请求、scope3、R8 FINAL3和正式文档全部修复：8C08为OUTLINE，C07为FOREGROUND；8008/7两pass同角色。旧partial/primitive1保留历史，不作为本结论依据。Main1到Main2除缺失EQ键SHADOW→OUTLINE外全字段相等。
- `counts.max_static_after_expected=41422` 仅表示按顺序分配时的预测，不构成事实或实施守卫。后续模型与实际验收必须使用145个实际新USER的唯一、互异、与全部旧ID不交的映射，保留旧ID并接受非连续新ID；不得要求固定max或连续分配。其他after counts也是模型预期，实际证据在后续阶段核验。

## R1–R9归并

R1数值与复用由C4/C5独立证明；R2名称及覆盖由C6/C13证明；R3连接由C7与R7精确类型/引用计划证明；R4本段没有新增指令、TMode或body变化；R5由C8和11条完整before/after核验；R6由C11/C12完整消费者与ROM字形/图像证据支撑；R7由C3/C10的有引用表分类、THUMB值及精确边界证明；R8图形实读与逐像素核验已留证；R9正式三文档无禁止标记，Ghidra文本全ASCII。

## 版本绑定补充

firststage2只把proposal日期27改为26；三份旧文档逐hash归档，slots/plates与primitive2完全不变，日期以外proposal逐字节相等。最初语义review1与旧review文档保留为inactive历史；当前review2仅批准firststage2绑定，无语义动作变化。

## 状态: PASS

修改清单：无未闭合项。后续SourcePlan subset、完整POST模型、实现与实际Phase1必须各自审查；本语义结论不授权持久apply或保存。

## Reviewer Verdict: F17-Seg-8 = PASS
