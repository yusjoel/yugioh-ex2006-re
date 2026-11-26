# Refine Review: F17-Seg-5

审查范围：[080cff50,080d1088)，依据firststage FINAL v1、primitive v2及full-before FINAL v1绑定的实际Main/Props/Tiny raw v2。Seg4已提交3f5e0027，顺序正确。本结论仅批准语义方案进入实现准备。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
| --- | --- | --- | --- |
| C1 | Rule1 / 顺序 | PASS | Seg4提交3f5e0027后按地址续接[080cff50,080d1088)，4408B、13Fn；范围与活动路线一致。 |
| C2 | Rule2 / raw | PASS | 独立重建4408B全部等于ROM：178word、指令和16处2B零对齐；ROM_INCBIN/.incbin/.byte均0。 |
| C3 | Rule3 / ref-scan | PASS | 独立重跑25个ROM目标及13Fn入口的全ROM raw/addr|1扫描，地址集合精确相等；D0818有09d0991e一处未对齐even命中，13odd皆0。R4/R7/§5.1空。 |
| C4 | R1 / 字值 | PASS | 178word小端4B逐ROM核对；201条PC-relative LDR按实际opcode解算slot/rd，与完整消费者表一致，含88EQ。 |
| C5 | R1 / 复用 | PASS | 独立求值6606.equ+13.set共6619定义，17复用/9新numeric的同值alias集合及26native EQ before精确；23new address与13现有ASM label来源核齐。 |
| C6 | R2 / 名称 | PASS | 178槽和11函数新名均snake_case；222个计划primary名字互异且与37718当前静态symbol无碰撞。新hardware global沿用既有大写命名。 |
| C7 | R3 / 接通 | PASS | 79空refs槽新增operand0 USER DATA；11现有DATA保留8DEFAULT+3USER/source/operand/primary。178槽+33目标共211新USER，21既有target保持。 |
| C8 | R5 / 现名 | PASS | 完整244Fn注释扫描命中7段外PLATE及C7B8C EOL，全部纳入；20PLATE包含13当前Fn与7闭包修订，after不含11旧函数名或自动名。 |
| C9 | ASCII | PASS | 20PLATE+178literal EOL+1caller EOL=199，逐条ASCII且≤500字符；7条段外长PLATE已据body压缩。 |
| C10 | R7 / THUMB | PASS | 无carve或新pointer类型；11既有引用、09dbfcec的/dword及所有target null/data_containing精确保留，odd RAM文本地址作为DATA。 |
| C11 | 误名订正 | PASS | 独立读完13体及关键callee/调用者，mode7详情、YES/NO、隐藏谓词、aux查询、列表panel和scrollbar支持11项订名；2个原名保留。 |
| C12 | R6 / 证据 | PASS | 178槽有file:line/ROM/真实消费者/high证据；独立解码121高寄存器opcode，包含方案全部82raw MOV。base/bit/行数/返回时点和7外部R5描述均核实。 |
| C13 | 残留覆盖 | PASS | 独立178自动数据槽与处理集精确同集；82普通Global LAB保留；无遗漏raw或自动数据名。 |

## 独立语义核对

- CFF50将input低15写font+A0C，input bit16写A0D bit7；master0门控字段更新，mode7始终写入。ensure_card_id_cache_entry以reference_index读取P1+10E0+4*index，不能称palette/internal-card ID。7FFF复用纯low15 payload掩码，旧定义的player bit语义不迁入当前image flag。
- CFFD4无独立入参；23x16是line-buffer尺寸。prompt nextY+3只缓存A04，r7另加24h和10h，因此A03为ceil((nextY+52)/8)。两次small-image调用的r3分别318h/398h，第二次的image flag来自A0D bit7；随后强制刷新selected-card BG。
- D029C左右切ordinal，A写ordinal到LP+1D40并phase1/feedback24h；B仅feedback2。D0640上下切，A写1-ordinal；B写0、ordinal1、phase1、feedback1并当帧返回1。二者closing均比较旧timer>31，与先前number dialog的次帧完成逻辑不同。
- D03B0按六语言复制YES/NO到font+201/+401，mode1始终设置。D04DC共三次render：prompt和两options；缓存A04/A06，r7=font+A04，r7-1实际A03，r7+13h/+14h实际A17/A18。rows为ceil((final nextY+14)/8)。D05DC已完整注记derived-base用途。
- D0784仅在effectctx+4==4、record.player!=currentplayer及attr(player,F,index)==0时返回1；index保持在r2传递。独立读取asm/03_equip_chain_hand.s:12082的caseF以及调用者，确认返回1用于隐藏。D07CC读取2E40处u8 count，线性比较2E00处u16项与完整32位input；D16E8传record index并绘辅助marker。
- D08A4无入参，复制31 BG tiles和32B BG11 palette；27x2 prompt、28x2空列表caption与两类VRAM角色明确。列表最多加载五个small images。D0C7C的q取controlled count（2F58 halfword bits12:5）或entry count；q>5时thumb宽约floor(840/q)，随window start移动，末窗右端固定224，partial tile和白条资源一致。
- 七条段外R5已对调用路径/关键body复核。D1B2C按bit4门控并在有效count>5调用scrollbar；D2C60为card-info detour；D3B6C hidden-first返回1、hidden-second返回-1，其余读语言key相减。三stat comparator分别取record+14h/+18h/+10h，hidden替-4，类型16h/17h替对应负值，返回second-first，写入仅栈局部。

## R8与引用复核

已独立view_image读取正式PNG v3并核对11组ROM资源和32B palette SHA。BBD0的两16x2源panel按消费者拼成32x2；partial白条支持scrollbar命名。BG frame使用988B158→BG11；OBJ组用HUD copy的bank2=98515DC。YES/NO cursor的attr2=60经080f616c原样写出，bank0=985159C；旧R8 palette误称已由v2闭合。

从ROM重走六语言row指针，18条YES/NO/空列表文字全部精确；YES/NO为master817/818，3E9→master500，ES两个delta精确。13个现有data label用原始字节/Latin1按ASCII label核验，不新造equate或carve。

25个ROM目标的raw/odd命中逐地址等于独立扫描。函数D0818的even命中09d0991e为段外未按4B对齐字节，已精确留痕；不把空raw段虚构成carve或5.1条目。

## 完整原生保护与后续边界

244完整Function body ranges/size/SHA逐ROM相等；40824模块字节精确。178槽、54target、20完整Fn PLATE与唯一caller BEFORE DTO完全等于当前Main2。489显式PC全部真实InstructionAt且与32714 Props一致，包含被前次scope遗漏后补入的10个PC。Saved4旧Main/Props/Tiny全部子集及typed edge重复multiplicity保留。

Tiny19373rows/2114edges/17346incoming完整保护。typed source_primary仅8，另3个USER DATA的/dword源不属于typed-edge集合；changed-target typed edges为0，无DEFAULT派生。全部namespace/type/body/ABI/override与null形状保持。33新target含12DEFAULT及21无primary；211新USER的实际ID只允许运行时绑定。

BEFORE全局37718static+46508dynamic=84226。本段预期211新static、190个dynamic替换，POST总量增加21到84247；这些是待实际观测验证的预测，rollback仍须84226完整旧ID集合。Root计划保存后额外两个只读global-ID getter，与独立Java三树一并核实；不得把BEFORE库存断言套到POST。

SourcePlan后续落实32GNU（9numeric+23address）、20registry替换0追加、两CSV各11name cell及TXT11行，并精确继承Seg4实际312pins。当前没有Program事务/保存、源码重导、构建或ROM后验。R9要求Root完整回滚演练、唯一保存、新进程/Java后验、49资产导出及33554432B整ROM逐字节相等后，单段提交并继续Seg6，不push。

## 状态: PASS

finding_count=0。预审的palette、两处OBJ模板误称、shared prompt/reference cache和derived-base精度项均已在最终包闭合。旧Seg1..4冻结文档和产物保持。

## 修改清单

无。

## Reviewer Verdict: F17-Seg-5 = PASS
