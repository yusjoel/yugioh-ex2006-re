# Refine Review: F17-Seg-4

审查范围：[080cedd0,080cff50)，依据firststage FINAL v1、primitive v1及本段完整Main/Props/Tiny BEFORE v1。Seg3已提交40f64e29，按地址顺序续接。本审查批准语义方案进入实现准备。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
| --- | --- | --- | --- |
| C1 | Rule1 / 顺序 | PASS | 活动路线紧接已提交Seg3（40f64e29），范围[080cedd0,080cff50)、4480B、12Fn；未跳段或改段界。 |
| C2 | Rule2 / raw归宿 | PASS | 独立重建4480B全部等于ROM，含180word及24处2B零对齐；ROM_INCBIN/.incbin/.byte均0。 |
| C3 | Rule3 / ref-scan | PASS | 独立重跑7个段外ROM目标raw与addr|1逐字节全ROM扫描，命中地址完全相等；12函数even/odd引用均0。R4/R7/§5.1为空。 |
| C4 | R1 / 字值 | PASS | 180word小端4B逐ROM核对；185条PC-relative LDR按实际Thumb opcode解算slot与rd，与计划精确一致，含103EQ。 |
| C5 | R1 / 复用 | PASS | 独立求值6612定义（6599.equ+13.set），19numeric复用及6新增的全部同值alias集合核齐；新address06012800无旧同对象定义。 |
| C6 | R2 / 名称 | PASS | 180槽、1新target、12函数共193个primary新名互异、符合snake_case，与37537当前静态symbol无碰撞。21既有target名保持。 |
| C7 | R3 / 接通 | PASS | 58空refs_from槽新增operand0 USER DATA；19现有pointer的DEFAULT DATA/operand0/primary精确保留。180槽USER及1新target USER计划完整。 |
| C8 | R5 / 现名 | PASS | 完整235Fn注释旧名命中仅本段5PLATE及C7B74/C7B9E两EOL，均被覆盖；CE218/CEA50仅批准的尺寸误称substring替换。 |
| C9 | ASCII | PASS | 14PLATE+180literal EOL+2caller EOL=196逐条ASCII且≤500字符，不含自动名或十二个旧函数名。 |
| C10 | R7 / THUMB | PASS | 无carve或新pointer单元。19既有typed source保留dtype与DATA属性；odd RAM文本地址仍是精确DATA地址，不按Thumb函数处理。 |
| C11 | 误名订正 | PASS | 独立逐体读完12函数，效果选项/数值选择/二十种族选择的输入、输出和图文消费者支持12项FUNC_RENAME；原ABI/body保持。 |
| C12 | R6 / 证据 | PASS | 180槽均有ROM、真实消费者及file:line/high证据；71条高寄存器独立解码精确。基址、row-first搜索及两种timer完成时点已逐项核对。 |
| C13 | 残留覆盖 | PASS | 独立180个自动数据槽与计划同集，无遗漏；110普通Global LAB保留，原始块0。 |

## 独立语义核对

- CEDD0处理四个effect options。normal模式在0..3中按descriptor bit6环绕；split模式上下不环绕，更新scroll index。A将ordinal直接写入gP1LifePoints+0x1d40，B请求feedback2；closing比较旧timer>31并在该调用返回1。
- CF25C无入参；buffer=font+201，+805/+809/+80D分别是font+A06 minimum、font+A0A format ID、font+A0E packed selection。输出minimum+offset，25x2缓冲居中于184像素并上传OBJ 06013800。CF330输入low16为format ID、bits23:16为min、bits31:24为max；仅master0写字段及mode10。
- CF3B0与CF9F4使用textbase=font+1。缓存nextY+3写font+A04；通过text+A02写font+A03，row公式分别ceil((nextY+32)/8)和ceil((nextY+72)/8)。06014000为OBJ prompt区，clear0x4000的单位为byte。
- CF52C Left/Right更新bits11:4的offset并重绘。A输出minimum+offset。phase1比较递增后timer的low8>31，只推进phase2且该帧仍返回0；下一调用phase>=2才返回1。与effect/race旧timer完成逻辑已明确区分。
- CF6D8/CF754在当前十项row内正反环绕，整row无enabled项才查另一row；两row皆空返回原anchor。当前enabled项可绕回，不是排除当前项，也不是全20项线性环绕。
- CF7D4将整个signed input做ASR1写eligibility；master0且零mask时初始化循环不终止。二十icons按十列两行加载；race name来自logical1F5+ordinal，16x2 title位于06012800。mode5在资源阶段末尾设置。
- CFAD0绘制全部二十icons，不按eligible bitmap过滤。未选用palette3；选中在phase1/2或timer bits2:1>1时用3，其余用4。CFBDC左右采用row-first helpers，上下先换row再向后fallback；A输出ordinal+1，phase3比较旧timer>31。
- setup_line_buf_with_font_and_align转发r0/r1给080f0bb4；r0<<6 bytes每行，循环r1行清缓冲，font pointer另由语言/context选择。asm/20_anim_jp_tileblit.s:14805/14943及两caller证明23x16等数是尺寸。CE218/CEA50两历史PLATE仅替换已冻结substring；Seg3文档、产物与提交保持原样。
- 1F5同值旧HANE_HANE_INTERNAL_ID是卡ID；A06旧别名是dice/attribute模式字段；FFFF旧别名涉及empty/missing/OAM/其他mask对象。当前三个新别名有独立消费者依据；805/809/80D相对font+201，不能套用font-base字段名。

## R8与完整原生边界

已独立view_image查看二十种族图，顺序与Dragon至Reptile逐项相符；从ROM重走logical remap、六语言row及相对字符串指针，确认1F5..208对应master388..407的全部EN文字。图块128B、palette32B步进及2D复制目的每行0x400与原码相等。既有CARD_FRAME_TILE_SRC_SPELL_B/CARD_FRAME_PAL_SRC_ICON_A只保留地址alias，当前EOL说明实际种族资源。

06012800不仅承载本段race title；独立读取asm/19_pack_eligibility_anim.s:207/213/303与13668..13688，确认pack-header和general text也使用该区域，新名shared_obj_text_tiles_12800符合共享消费者。

235个完整Function body ranges/size/SHA逐原ROM核对，40824模块字节相等。180槽、22target、14PLATE完整Fn及2caller EOL的BEFORE DTO精确等于当前Main。210显式PC逐项真实InstructionAt且与29475条Props文本一致。Saved3旧Main/Props/Tiny全部范围保留，typed edge重复multiplicity亦不减少。

Tiny19024rows/17001incoming/2102typed edges完整保护。独立重算19个typed源槽source_primary需投影，指向193个变化primary的typed edge为0，无DEFAULT派生改名；拓扑、dtype及namespace保持。37537static+46689dynamic共84226旧ID互异，使用Python保留完整整数。

计划103EQ/58REF_ADD/19REF_PRESERVE、181新USER、12rename和196ASCII注释；6numeric+1address共7GNU定义，registry14替换0追加，CSV每份仅12个name cell，由后续SourcePlan和实现审查落实。R4/R7无动作；R9要求已绑定新备份、完整回滚、唯一保存和整ROM逐字节验证，实际执行由Root负责。

## 状态: PASS

finding_count=0。最终语义包已纳入宽高参数和共享VRAM消费者证据，两条历史R5精确修正范围闭合。当前未执行Program事务/保存、源码重导或构建，不声明这些后验已完成。Root完成本段验收和单独提交后按用户指令继续Seg5，不push。

## 修改清单

无。

## Reviewer Verdict: F17-Seg-4 = PASS
