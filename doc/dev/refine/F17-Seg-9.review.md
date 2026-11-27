# Refine Review: F17-Seg-9

日期：2026-11-26。唯一活动评审：firststage-final-v4 / semantic-primitives-v4。

## 核验 (C1-C13)

| # | 结果 | 备注 |
|---|---|---|
| C1 | PASS | Seg8已提交bfc6604，Seg9范围080d3e50..080d4e8c，按活动路线紧接；R5仅批准名称引用闭包。 |
| C2 | PASS | 独立重建4156B完全等ROM；2raw共56B均明确§5.1，其余106word/1739instr/58zero无遗漏。 |
| C3 | PASS | 独立全ROM逐byte匹配28个raw半字入口raw/THUMB+1均0；全ROMBL及现有分支进入raw无命中，native56byte undefined/unowned/refs0/TMode0。 |
| C4 | PASS | 106word little-endian及114LDR opcode/目标/rd精确；367完整Fn body ROM SHA独立全等，67PLATE/10rename/26targets/131primary/3derived的完整before DTO逐字段等actual Main。 |
| C5 | PASS | 独立全量求值6685既有constants；12新numeric无同值别名，12复用value/alias集合准确。 |
| C6 | PASS | 106槽及10函数snake_case；131primary地址/名字唯一，对全部38484既有static符号零碰撞。地址06004000复用旧GNU别名BG_CHAR_VRAM_CB2但EOL准确写BG1基址，未扩大全局改名。 |
| C7 | PASS | 35新DATA/op0/USER_DEFINED计划和19既有DATA(4DEFAULT/15USER)精确保留；15新USER目标/11既有USER保护。独立重读2121typed边，4source-primary、1target-primary、2Function+1及1PTR源名自动投影；拓扑/来源/operand/primary/multiplicity不变。 |
| C8 | PASS | 完整367Fn旧名注释扫描48命中均被67PLATE+单D62CE EOL覆盖。独立RENAMES AST1831：7既有exact tuple替换、60新tuple按entry顺序追加→1891；所有非命中tuple和3个nonFUN key保护。 |
| C9 | PASS | 67PLATE+106wordEOL+1callerEOL共174全部ASCII且<=500，修订后最长446；正式3docs/current firststage3全部hash核对。 |
| C10 | PASS | 无新增carve、dtype、R4或body动作；既有R7七个Function+1及NULL保持，ABF0/ABF4两个odd名自动更新保ID。PTR_D70D0只随0600D000目标USER建立自动改名，原pointer/DEFAULT DATA/ID保持。 |
| C11 | PASS | 10当前误名订正有body/caller/VRAM对象证据；不扩大nativeABI、Function/body、R4或R7动作。 |
| C12 | PASS | 全部24当前与43必要R5主体/消费者独读；10项NF闭合。属性/种族键、首pivot选择/快速排序、outline priority与bank内14/15 pulse、80px资源与96px OAM、BG文本目的区均有实际PC证据。9条修正含4x8地图slot、limit失败step10旁路、fade<=0/<0分界、D9694无绘制、D9C10 layout1/Y152/4帧。R8逐ROM像素/LZ77/pointer证据已独立复现。 |
| C13 | PASS | 段内106auto定义与106槽计划全等，110普通LAB/157高寄存器操作/58zero保持；raw入口保留原状。 |

## 状态: PASS

## 已闭合修改

原 NEEDS_FIX10 的 NF1..NF9 仅修改九条 PLATE，NF10 纠正 registry7替换+60追加。v1→v3 的106槽、26目标、131primary、refs、ABI、body、所有计数及原生动作向量保持。NF1最终明确 ten 4x8 card tile-map slots。

D7CD8/D7DBC 的 limit失败分支绕过正常刷新并直接step10；D81B0/D8330不绘制名字缓冲；D9694仅定位所选记录/初始化overlay，无绘制与step写；D9C10明确layout1、目标Y152、4帧。所有修订逐完整函数体复核。

## 独立证据与闭包

独立完整ROM扫描28个raw半字的raw/THUMB+1命中均0；两块56B仅§5.1登记，所有byte继续undefined/unowned/refs0/TMode0。两个末端既有Function入口保持。独立重算367Fn body SHA，所有显式Properties请求包含于Main和Tiny，6461seed精确；2518实际PC与390NULL分离。

R8实际视读与像素核对：三outline资源13284放大像素、两LZ77资产163840放大像素一致；颜色14/15位于输入palette bank。0810E418实际SVC12 LZ77且保历史名称。D4D98的08AFEB26偶数命中位于tb1295原始6bpp像素，不构造函数指针。

既有6685常量全量求值、12新numeric无同值别名、12复用准确。131新名字对38484static符号无碰撞。新增121USER实际ID须distinct/old-disjoint；保全部旧ID及两个DEFAULT Function+1和PTR自动名ID，不假定连续或固定max。

## F68EC 参数窄修复核

此前PASS2的一句“separate affine scale components”失准，现由直接callee完整body纠正。F6AA8/F6AAA将原r3高16/低16分别送入F609C的r1/r2；F60BE/CC/D8以angle、angle+32、angle+64各&127查Q8三角表，F60E6/E8/EA统一乘同一个scale并ASR8。因此high16为Q8 scale、low16为angle modulo128。新primitive4仅F68EC PLATE426ASCII字符变化，所有其他原生计划、before/scope/计数保持；source registry和两ASM PLATE投影须同步新文本。

## 冻结历史与权限

旧review原文归档：`output/refine-run-20261120-f17/f17-seg9-semantic-review1-inactive-doc-v1.md`，SHA256 `012b111a22c88fff4f19793af4e9a396cc89e5b282cdd38ced447b37ff78106e`。旧review FINAL1/2、MD1/2和executor各版docs继续保留。MD2归档 `output/refine-run-20261120-f17/f17-seg9-semantic-review2-inactive-doc-v1.md`，SHA256 `24fedbddb9c299edc9e9d4c6153b6b17f224b23912b16b89d1832e7df4794a4f`。

本PASS仅为语义/计划评审。后续SourcePlan subset、模型/collector、整体静态和实际回滚证据须分别复核；persistent_apply_authorized=false，不构成保存或Program执行授权。所有Program/JVM/source/build/Git实际操作由Root独占。

## Reviewer Verdict: F17-Seg-9 = PASS
