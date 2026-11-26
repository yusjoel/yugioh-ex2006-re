# Refine Review: F17-Seg-3

审查范围：[080cdf6c,080cedd0)，仅冻结语义方案。依据firststage FINAL v3、primitive v2及当前Main v2 / Props v1 / Tiny v1。Seg2已提交ed504183，按地址顺序续接。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
| --- | --- | --- | --- |
| C1 | Rule1 / 顺序 | PASS | 活动路线下一段为[080cdf6c,080cedd0)，3684B、9Fn，紧接已提交Seg2；完整body均未跨段。 |
| C2 | Rule2 / raw归宿 | PASS | 独立重建全部3684B：149word、指令及9处2B零对齐等于原ROM；本段ROM_INCBIN/.incbin/.byte均0。 |
| C3 | Rule3 / ref-scan | PASS | R4/R7/§5.1为空；独立对8个段外ROM目标执行raw与addr|1全ROM扫描，全部命中地址与冻结结果逐项相等。 |
| C4 | R1 / 字值 | PASS | 149word全部重读ROM小端4B相等，含77EQ；166条PC-relative LDR按实际Thumb编码计算slot和rd，与消费者表精确相等。 |
| C5 | R1 / 复用 | PASS | 独立解析6603定义（6590.equ+13.set）全部求值，16numeric复用及6新numeric同值alias集合核齐。CE2F0精确复用FONT_TEXT_ROW_COUNT_OFF；3新address无既有同对象定义。 |
| C6 | R2 / 名称 | PASS | 149槽和9函数新名符合小写snake_case；161个primary新名互异，与37385个当前静态symbol无碰撞。3target按现有全局命名惯例。 |
| C7 | R3 / 接通 | PASS | 60空refs_from池槽新增operand0 USER DATA；12既有pointer DATA只保留；149源槽USER primary、3新target USER及21既有USER保持，3既有ASM标签复用。 |
| C8 | R5 / 现名 | PASS | 独立完整注释扫描仅发现本段旧plate、段外CF3B0 PLATE及C7B6E/C7B7A EOL；计划完整覆盖，after注释不含九个旧函数名或自动名。 |
| C9 | ASCII | PASS | 10PLATE+149literal EOL+2caller EOL=161逐条ASCII且≤500字符；中文语义证据留在doc/原语字段。 |
| C10 | R7 / THUMB | PASS | 无carve或新pointer单元；既有12pointer类型与DATA source/operand/primary保持。odd RAM字符串地址作为精确DATA地址处理。 |
| C11 | R4 / 误名订正 | PASS | 逐体读完九函数，属性六图/六localized名称、选择输入与四effect-option缓存支持九项FUNC_RENAME。无body/ABI/type/flow改动。 |
| C12 | R6 / 证据 | PASS | 149槽皆有file:line/ROM/真实消费者和high证据；80条高寄存器独立解码。v2已纠正textbase+A02、CECD8双基址与nonempty/bit6计数区别。 |
| C13 | 残留覆盖 | PASS | 独立149自动数据名与149处理槽精确同集，76普通Global LAB保留；無遗漏raw或自动数据槽。 |

## 独立语义核对

- CDF6C/CDFF4分别前进、后退扫描同一eligible bitmap与已选ID数组。sentinel比较位于eligible测试和数组扫描之后，零bitmap不终止，不能声称无条件找到结果。
- CE078输入低16截为required-count byte，高16右移1写eligibility。原ROM remap将0x213..0x218映射到master rows415..420，EN依次LIGHT/DARK/WATER/FIRE/EARTH/WIND；六属性图及0x20调色板步进吻合。clear0x4000和copy0x20的单位均为byte，0601xxxx为OBJ区。
- CE218不消费调用者参数。r5为gFontState+1，缓存nextY+3写font+A04；ceil((nextY+56)/8)通过text+A02写font+A03。CE2F0已经复用FONT_TEXT_ROW_COUNT_OFF，未把所需选择数font+A02与行数混用。
- CE428先增加selected-count，再写font+A04+2*count，因此首ID在+A06。完成时逐ID OR位，再左移1写gP1LifePoints+0x1d40；B键只回退计数。closing timer比较旧值>31后返回1。
- CE7F0检查四个descriptor的low13 string ID，非空即复制到font+0x201+0x200*i并递增nonempty-count；空串清高字节bit6。后续测量和绘制另按bit6门控，二者不混同。总测量超过16 rows选择split布局，ordinal4作为未选择哨兵。
- CEA50的CECD8单槽A17同时供text+A17=font+A18高bit和font+A17低7bit使用，EOL已明确双基址；CECE0 A03亦保留双基址用途。normal缓存逐项Y，split单独渲染选中缓存并保存ceil(nextY/8)到font+A16。
- CF3B0仅进行旧名到现名的精确substring传播，保留其既有其余metadata；本段不把旧stat描述作为新的函数体语义证据。

## R8与完整原生边界

已独立view_image查看冻结PNG，确认六属性图标、右三角与向上三角；两个cursor按索引灰阶核形状，未声明运行时palette。独立读取tile_2d_row_copy，width*32、source连续和dest每行0x400步进与资源重建一致。8个ROM目标全扫描结果逐项等于独立准备记录，三个既有structured源标签只复用，不重复定义。

232个完整Function的body ranges/size/SHA256已独立对原ROM验证；149word、24target、10PLATE和2caller EOL的BEFORE DTO精确等于当前完整Main。271个引用源PC均在29215条真实Instruction Props中，getInstructionAt与owner精确。Tiny18719行/16795 incoming/2092 typed edges完整保护；12个typed源槽source_primary需要同步，指向161个变化primary的typed edge为0，无DEFAULT派生重命名。37385static+46841dynamic共84226旧symbol ID互异，均用Python保留完整整数。

计划77EQ/60REF_ADD/12REF_PRESERVE、152新USER、9函数rename及161ASCII注释；6numeric+3address共9GNU定义，registry10替换0追加、CSV每份9个name cell由SourcePlan落实。当前审查未执行Program事务或保存、源码重导、构建及ROM后验；这些是Root实施阶段的必需门槛。

## 状态: PASS

finding_count=0。三项预审精度问题已由primitive v2闭合，proposal复用表已由firststage v3闭合。本结论批准冻结语义方案进入实现准备；不声明实际保存、源码落地或ROM验证完成。按用户最新指令，Root完成本段验收和单独提交后继续Seg4，不push。

## 修改清单

无。

## Reviewer Verdict: F17-Seg-3 = PASS
