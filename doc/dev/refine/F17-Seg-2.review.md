# Refine Review: F17-Seg-2

审查范围：[080cceb8,080cdf6c)，仅语义方案；依据 firststage FINAL v2 和完整 BEFORE2。Seg1已完成并提交，本段按地址顺序衔接。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
| --- | --- | --- | --- |
| C1 | Rule1 / 地址顺序 | PASS | 活动路线下一段为[080cceb8,080cdf6c)，4276B，紧接已完成Seg1；14个入口及完整body均落本段。 |
| C2 | Rule2 / raw归宿 | PASS | 独立按源地址枚举ROM_INCBIN/.incbin/.byte均0；173个word、对齐零字节和全部4276B逐单元重建等于原ROM。 |
| C3 | Rule3 / 全ROM引用 | PASS | R4/R7/§5.1集合为空。另独立对19个段外ROM目标执行全ROM little-endian raw及addr|1扫描，与冻结结果逐项相等；结构化文本及段外图形host归属明确。 |
| C4 | R1 / 字值 | PASS | 173word全部与原ROM4B小端值相等，含97EQ；181条PC-relative LDR独立按编码计算目的槽及rd，覆盖173槽。 |
| C5 | R1 / 常量复用 | PASS | 独立解析immutable constants全部6569个.equ/.set并求值；11复用名称值精确，17新numeric的同值alias集合核齐。TAILS ES delta同值旧alias基址不同，不能复用其对象名；17新address无既有同值定义。 |
| C6 | R2 / 名称 | PASS | 173槽及14函数新名满足小写snake_case；214个primary变化名称互异，与全局37185个静态symbol现名无碰撞。27target沿项目地址/对象命名惯例。 |
| C7 | R3 / 接通 | PASS | 173池槽均计划Global USER primary；62新增operand0 USER DATA对应before refs_from为空，14既有DATA引用只保留不重建。27target创建、8既有USER保留；11结构化源label复用、不重复equate。 |
| C8 | R5 / 现名传播 | PASS | 独立扫229个完整Function的PLATE/EOL及module_comments，段外仅5处命中：D03B0 PLATE与C7B68/C7B80/C7B92/C7B98 EOL；计划全部覆盖，after192注释无14旧名及FUN_/DAT_/DWORD_残留。 |
| C9 | ASCII | PASS | 15PLATE+173literalEOL+4instructionEOL=192，逐条isascii且长度≤500；中文说明仅在doc和原语证据字段。 |
| C10 | carve / THUMB | PASS | R7=0，无新pointer表或fn+1改写；所有既有类型和原值保留。RAM odd text-buffer地址是精确DATA目标，不作THUMB函数解释。 |
| C11 | R4 / 误名订正 | PASS | 逐体读完14函数，Heads/Tails字符串、六骰面/六phase资产、输入与OAM消费者支持coin/dice/message/phase职责；14项FUNC_RENAME覆盖全部误名，无body/ABI改动。 |
| C12 | R6 / 证据 | PASS | 全部173槽有ROM bytes、source file:line、181消费者PC和high证据。独立解码113条高寄存器/BX；核callee byte_count、tile2D几何、文本nextY与base+1偏移，关键行为见下文。 |
| C13 | 残留覆盖 | PASS | 本段159个DAT_/DWORD_类槽与14个PTR_*派生槽共173全部覆盖；84普通Global LAB逐项作为控制流种子保留，未混入数据槽改名。 |

## 独立语义核对

- Coin：CCEBA/CCEC0的r1为0x4000；zero_fill_by_halfword在F4E82..F4E88按2字节写入并递减，因此单位为byte。CCF0C/CCF82及语言分支对应Heads/Tails，EN原ROM字符串和ES两组base+delta相等。CD18A..CD194切换ordinal，CD1BA..CD1C2写1-ordinal，CD232比较旧timer。
- Dice：CD252..CD256拆r0低16 required count/高16 face bits；CD2C6..CD2EC数bits1..6。CD3AE/CD41A共用A03的两个基址语义均保留。CD71A精确比较saved_face与ordinal+1；CD78A..CD79A原样写两次shift的OR，0 sentinel也参与，未改述为去重结果集合。CD53A..CD56C的marker条件与PLATE一致。
- Message：CD8C4以font+1为text base；CD8D8/8DC每次写text+A03=font+A04的endY-1缓存。CD8E8..CD91A仅rowcount受master0门控。CD972..CD988按A/B确认并请求既有反馈callee。
- Phase：CD9B2/CD9B4为18x3 tiles，CD9BA..CD9C0为OBJ6的32B palette；启用bits0..5对应DP/SP/M1/BP/M2/EP。CDBBA..CDBEA核200像素间隔公式，CDCC2..CDD20核四块OAM图标。CDE9A..CDEA4写选择phase，CDEDA..CDEF8仅在当前phase启用时写当前phase并即时返回1。
- 所有输入timer均比较旧值>31后返回1。text base与font base相差1，FONT_TEXT_*新偏移不混用同值但不同字段的FONT_STATE_*。FONT_TEXT_OPTION_Y_ARRAY_OFF在完整globalEQ2569与63名视图中为不存在/null，明确需要新增。

## R8与段外数据

已独立view_image查看冻结contact sheet：上排六phase，骰面1..6，32x32 marker和三个索引灰阶cursor形状与消费者一致。tile_2d_row_copy在F74E0将width乘32，并在F74F8按0x400增dest，ROM资产尺寸与上传参数相等。三个cursor未声明唯一runtime palette。0988AAF8现有/string length10精确保留，图形解释不引入clear/createData/disasm。六份不可变data源副本hash复核通过，11个现有label均在副本中；8图形地址属于段外host，不混入本段函数间raw。

## 原生前态与R9边界

229个完整Function body_size/body_sha256均独立核原ROM；173word、35target、15PLATE和4caller EOL的before DTO与完整Main2精确相等。214个primary变化地址的353个入边holder形成327个源PC；与84Global LAB去重为383个显式PC，全部在29055条真实instruction Props中。Tiny18373行/16206 incoming/2083 typed edges完整保留，指向本段变化primary的typed edge为0，无新增DEFAULT派生。37185static+47041dynamic共84226旧ID互异、正int64，maxstatic40123。

计划仅新增200个USER（173literal+27target）、14函数改名、97EQ绑定和62DATA引用，保留14既有引用。34GNU定义为17numeric+17address；registry15替换0追加，两个CSV各14个name cell由后续SourcePlan落实。Function签名说明为DOC_ONLY，原ABI/body/flow/TMode、所有既有type/namespace/static-symbol metadata和未批准注释均保护。R4/R7/§5.1均0。

## 状态: PASS

finding_count=0。此结论仅批准冻结语义方案，不批准实际保存，不声明生产Script、回滚、源码落地、build或ROM验证完成。后续仍须Root完成实施闭链和实际验收。用户最新范围为本段验收提交后结束，不启动Seg3。

## 修改清单

无。

## Reviewer Verdict: F17-Seg-2 = PASS
