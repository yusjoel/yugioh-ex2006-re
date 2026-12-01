# Refine Review: F19-Seg-6

> 日期：2026-12-01。状态：PASS；finding_count=0。范围：[080e3ee8,080e51d8)，4848B。
> 本收据只批准当前 P/FS 的独立纯 B1/B2 五树模型生成。R4、trial、持久保存、Source 执行均未授权。

## 输入与独立性

- Primitive：output/refine-run-20261130-f19/f19-seg6-semantic-primitives-v1.json，SHA256 78f443b7a672bae98ca3d81f17719d9e7e1399ba028761fb9a194dc51295d271。
- Firststage：output/refine-run-20261130-f19/f19-seg6-semantic-firststage-final-v1.json，SHA256 9977aca0170cc6e74456ea3d0567907dbb0beb206b1b4e30e1a6bcf0c52613e0。
- Proposal：doc/dev/refine/F19-Seg-6.proposal.md，SHA256 5f9a5b62f911ca9dfb66edabdfed5f12da214633bc86f1fd0636b9614cc67ef5。
- Current Before：33fb02eb；完整Scope：1e9f52b9。失败epoch1不作为当前完整Before。
- 独立机械核验：output/refine-run-20261130-f19/f19-seg6-formal-semantic-mechanical-checks-v1.json，SHA256 9ad60c3e9d7c2e5391a903a06e008e751016779b1d6f518c30cc5627e52f7036。
- 精确数据证据：Pseudo28c24d32、factory3d8ed0db、isolated SDK87d6af81、R4spec268dee52及有限预审7c4ebbd1。
- reviewer未执行项目helper/model/formatter/JVM/Program/Source/build/Git，未读取当前Root expected或模型实现。

## P0

正式单proposal、P与FS均存在且非空；输入210条物理record全size/SHA核实。新PLATE/EOL全ASCII，文档UTF8解码完整。

## 核验（C1–C13）

| 编号 | 检查 | 结果 | 独立证据 |
|---|---|---|---|
| C1 | 地址序/路线 | ✅ PASS | 活动路线与实际25既有Function对应[080e3ee8,080e51d8)，4848B；Seg5完成后进入Seg6。 |
| C2 | 全部数据归宿 | ✅ PASS | 源219WORD=218普通数据+4184误标DWORD；raw/incbin/byte均0。27既有zero共54B保持，无新carve。 |
| C3 | 独立引用扫描 | ✅ PASS | 逐54字节重扫完整ROM raw与THUMB_OR_1均0；实际Main/Tiny逐字段保护，无新§5.1。922传播值全字节扫描唯一6bpp像素偶合明确保留。 |
| C4 | ROM值与真实Before | ✅ PASS | 218槽小端值、完整Current Main/Tiny及原始ref袋全等；197EQ79名与21引用保持分栏。4184的db01428d单列代码。 |
| C5 | 常量复用 | ✅ PASS | 独立解析7069 GNU定义并核每个EQ同值全集；2833 Native EQ全字典下57复用/22缺失。ATK1499复用，DEF1499独立语义；1152 count offset不复用卡ID。 |
| C6 | 名字/碰撞 | ✅ PASS | 218源USER名与25Function名共243个均符合形式且唯一，完整84827命名目录无碰撞。218原symbol均singleton dynamic DEFAULT，无目标USER。 |
| C7 | 按名接通/引用 | ✅ PASS | 197新slot-EQ绑定，21原DATA袋逐字段KEEP，新增DATA0；218源标签替换不改变类型。R4唯一自动COND_JUMP/LAB与普通USER动作独立。 |
| C8 | 现名与R5 | ✅ PASS | 43PLATE均完整当前Function Before；25改名仅name-token prototype，18外函数不改名/ABI/body。201源码token与43全APPEND registry闭合。 |
| C9 | ASCII | ✅ PASS | 43PLATE和218EOL全ASCII且长度合规；单proposal逐项等于P，UTF8无替换字符，P0禁用措辞为0。 |
| C10 | 指针与缺失身份 | ✅ PASS | 21REF_PRESERVE值仍为两既有数据目标；无新callback carve/GNU地址。25缺失odd逐真实稀疏状态保持，不创建symbol/ID；唯一物理像素命中不改。 |
| C11 | 函数语义 | ✅ PASS | ATK/DEF/level/race/attribute/subtype偏移、Toon/Spirit、LV22/Hero19及Flip20005真实串独核。中性A/B与两Bcount读A路径不对称化；E549E固定inner指针已修。 |
| C12 | 消费者证据 | ✅ PASS | 262条file:line/PC/opcode与源码、ROM和实际Properties交证；两BST全8192输入及46规则串/remap独核。SDK/工厂/Pseudo只支持明确机制，不作为Current POST。 |
| C13 | 完整残留与闭包 | ✅ PASS | 本段218数据auto全部覆盖，全部219源WORD交证；完整global/25odd/typed21source0target与38049源WORD扫描无遗漏，Scope和历史边界保持。 |

## R1–R9 细化核验

本节采用refine-loop方法论的常量/标签/引用/误标代码/注释/消费者/carve/图形/验证九项清单。Ghidra PLATE/EOL遵守项目明确的ASCII约束，中文解释保留于本文。

- **R1 PASS**：197EQ/79名=57当前Native复用+22新对象；GNU22数值/0地址、所有当前槽为新引用绑定。同值异域候选按消费者区分。
- **R2 PASS**：218源DEFAULT→USER，无EMPTY或既有USER替换；25既有Function改名符合动词/对象语义，不造新函数。所有未知USER ID只准实际晚绑定。
- **R3 PASS**：21原DATA引用逐字段/重数保持，无ADD/目标USER；typed21源primary仅显示投影，拓扑不变。B1自动LAB为DEFAULT，禁止ordinary target USER。
- **R4 PASS**：只允许clear现有4184..4187 DWORD并保context，在精确4B mask解码4184/4186；没有createFunction/body/flow/noreturn/context setter。4188.NONE和418C.CALL_RETURN/nullFT完整保留。
- **R5 PASS**：25owned+18必要external PLATE按current names订正，43registry全APPEND2163→2206；外部name/ABI/body保持。E549E的unordered-pair错误已改为固定指针self-pair重复。
- **R6 PASS**：逻辑card-stats halfword3ATK/4DEF/5level/6race/7attribute/8subtype与源机器码、表样本一致。LV22、Hero19和Flipkey20005及legacy classifier实际返回条件逐路径核实。
- **R7 PASS**：无新carve/type/ref动作；27既有zero和148WORD/76HWORD=224cells/182physical、750norm/722实际gaps/2join完整继承，历史SourceOnly10不是Current DTO。
- **R8 PASS**：无新图形命名/资源动作。922值唯一physical命中位于tb0226 packed6bpp像素，两组6B/8索引反解重打包与整4800B ROM一致；保留实际命中，不当pointer传播。
- **R9 PASS**：完整Before/Scope/Source363/闭合15备份及实际只读证据已绑定；本门仅批准独立纯模型生成。实施、完整回滚、唯一保存、coldcheck/Java、Source和整ROM仍逐门审查，不宣称已执行。

## 已闭合修订

- Flip规则：实际20005 remap到1457行，英文为 Flip Effects forbidden；E4930要求legacy classifier返回0，两个非零分支均失败。
- E549E：原无序卡对描述错误；16个当前Properties完整DTO及ROM核验确认r6固定ListB+2*i，inner仅递增计数。active R5/registry/rebinding v3只改此PLATE与精确record/schema，闭合收据ad599913。
- 实际工厂返回long4611686018562539916仅为418C候选，原目标无Symbol/incoming，完整84827命名目录和6ST/owner前后不变。heap cache初始化与DB/Symbol分配分栏。
- 隔离SDK四阶段只证明其现有USER owner场景的自动引用与动态标签机制；不把scratch地址、ID或整DTO搬入Current B1。

## 后续模型与执行边界

1. reviewer先从Current B0、P、实际Pseudo和SDK机制独立构造完整B1/B2五树，并冻结承诺；之后才读取Root模型并逐节点typed/九bag完整比较。
2. B1由这次4B转换与一个普通DEFAULT LAB出生推导；候选ID证据、名字/type/source/dynamic/namespace规则各自绑定。没有新Fn、body扩张、类型创建或已有override变更。
3. B2仅投影218USER、25Function名字、43PLATE、218EOL、197EQ绑定；未知218ID必须实际signed64正数、唯一且与完整B1身份不交，不按连续性/最大值预测。
4. 所有effective-before只准来自已独审B1与前序批准动作；trial POST不是expected或before oracle。原opaque Entry Point/Stack等地址及缺键/None区别必须完整保持。
5. 实际R4五树须先durable采集并全等于独审B1才准普通动作。B0/B1/B2、nullable侧车和完整global/typed-edge/恢复/closed15/Source363需在实施门另审。
6. 既有4188完整NONE指令、418C完整CALL_RETURN指令/null fallthrough及其既有CALL引用保持；ordinary仅传播批准Function名字。不得把新head的Pseudo NONE属性套到邻居。
7. R5-DDDD4和positive-reference backlog1保持OPEN；不新增§5.1，不推进下一段，不在此门作生产写入。

## 修改清单

当前无未解决修改项。

## 状态：PASS

## Reviewer Verdict: F19-Seg-6 = PASS
