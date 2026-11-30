# Refine Review: F19-Seg-4

日期：2026-12-01。范围 `[080e2224,080e3258)`，4148B。

## 状态: PASS

本次仅批准当前声明式语义及从真实 Before、独立几何、实际 detached Sleigh 与 SDK 证据生成并独立审查模型。未批准 R4 试演、Native 保存或源码执行。Root 安装本 review 后仍须通过后续阶段门。

正式绑定：

- Primitive：`ef7b0ae46f98f9d4864d39fd2f4bf5463272d7671b4b18c7727b809d3f2924f2`
- Firststage：`ff5e5aa8e6b2ed41c4c7b832d7cf083bdc79acb6c94bcd1fd14559611d6ad85a`
- Proposal：`a58cd819adb862dfe751e14b0e8553ce7ad90a5a9c622d637f8c321decb01686`
- Actual Before：`758a4f9086a81ee2c3e04580336a796e223b6297b1c6d44e2a1c6ed293213325`
- Scope：`cd11af48d29f41d0478827b57eed5f439a97010c2ff41993c50684437ebd451a`
- SDK/补充五源实际独审：`8a7b735516957fb03ef8d7791105dc4b1c8aac1ff1d835062948a28e28633db3`

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
|---|---|---|---|
| C1 | Address order | PASS | 路线图下一段及四个既有完整 Function 均符合 [080e2224,080e3258)，4148B；外2BD64只有必要PLATE订正。 |
| C2 | Every raw block classified | PASS | 五个原ROM_INCBIN共2518B逐一落在973头/2028B code、94 DWORD/376B pool、21 pointer/84B table和15段30B padding；无静默整块保留。 |
| C3 | Independent references | PASS | 复用自有全2518地址raw/THUMB_OR_1及25模块机器直入扫描；本轮又逐30 padding字节和16旧zero字节复扫。唯一30C6命中08F53BF1保留并由已独核6bpp消费者排除指针解释；R7两表28地址也完整复扫，正引用数据不进未引用登记。 |
| C4 | ROM values | PASS | 199 word均逐4B小端核ROM；93 EQ、21新even table pointer与既有9 pointer、菜单09E5ED00=080E2C35及R7十四u16全部相符。 |
| C5 | Constant reuse | PASS | 47个EQ_NEW槽/46个EQ_REUSE槽；19新数值名与既有同值对象按消费者域核，非同值盲复用。3048改用既有GPRNG_STEP_CTR_MASK，3050文案覆盖两控制word。 |
| C6 | Names and collision | PASS | 215 USER候选名称符合小写命名、互不重复且在完整84648 named catalog中不存在；四旧Function改名及新2828名称均有消费者证据。 |
| C7 | Named reference connection | PASS | 169源槽+46目标分栏；69 DATA新增、37核心保持。30 MOV-PC case entries只投影批准target metadata，source bags只有两个base例外；R7两label与引用按目标计划接通。 |
| C8 | Current names | PASS | 四个旧Function token在743工作Function的735个非空PLATE及EOL目录中无外部命中；六afterPLATE/199afterEOL引用现名，source producer/consumer菜单各一token单列闭合。 |
| C9 | ASCII comments | PASS | 六PLATE和199EOL均纯ASCII，PLATE最大460字符；历史CJK只出现在不可变before/registry preimage，不写入Ghidra。 |
| C10 | Pointer expression semantics | PASS | 真实Function callback保持+1；30个MOV-PC表项明确even branch address，不冒充Function pointer加1；76映射表达式均解析回原值，R7 u16不升级Native类型。 |
| C11 | Function naming | PASS | 四个owned误名全部订正；新2828由已存在24-way dispatcher case11真实BL根证明。new body882B与旧2C34扩展1192B均只含可达code，非pool/pad，外2BD64严格PLATE-only。 |
| C12 | Consumer evidence | PASS | 逐槽消费者、u32/u16字节视图、gPrng与gMenuState域、packedXY/attr2、8Y/6speed及opponent deck-record链有PC或file:line证据。两项预审错误已在正式P和proposal中修正。 |
| C13 | Residual and input closure | PASS | 76个现存数据auto定义全部命中215目标/源计划，199 word覆盖旧84+raw115。完整Before/七roles/实际SDK/SourceOnly10/Pseudo/Source继承/74平面FS记录精确绑定；未把稀疏缺键伪成None或B1。 |

## R1-R9

- R1：PASS。常量值与语义域、旧对象复用核实。
- R2：PASS。215可读label，类型/外段边界清楚。
- R3：PASS。逐槽DATA新增/保留与表达式接通计划明确。
- R4：PASS。两级根可达CFG、独立Pseudo973与SDK机制共同支持声明式动作。
- R5：PASS。六PLATE/199EOL与菜单生产者消费者、registry/CSV传播均有精确边界。
- R6：PASS。按消费者先识别字段/单位/状态语义；不按相同掩码混域。
- R7：PASS。14hword/28B source-only，Native type0；已有类型与别名保护。
- R8：PASS。独立ROM像素/重打包及实际view只支持静态25图标，不猜身份或运行画面。
- R9：PASS。357源码/闭合15原备份、全ROM SHA1与后续只读试演/唯一保存/源码/整ROM门分开。

## 两项预审 finding 已关闭

- `080E3048`：常量改为既有 `GPRNG_STEP_CTR_MASK=FFFFC03F`。槽注释覆盖 `gPrng+202/+204/+206` 三个halfword的bits13:6，来源为2F5E..2FA4的同一r3掩码；不套用gMenuState+242 icon-scroll域。
- `080E3050`：保留 `CHALLENGE_PAGE_STEP_CLEAR_MASK=FFC03FFF`，槽注释同时说明 `u32(gPrng+204)` reset 与 `u32(gPrng+200)` page transition。2F96先处理+204，2FBA回到+200；301E消费者亦为+200。

旧预审 `b73a148a` 保留 NEEDS_FIX 历史。正式P的原/新行及其余行不变证明已独核，不改写历史收据。

## 动作与观察边界

- Ordinary：215 USER（169源、46目标）、93 EQ新槽绑定（47使用新对象、46复用旧对象）、69 DATA新增、37 DATA核心保持、4个既有Function改名、6PLATE、199EOL。19是新数值名字数，不是新增槽数。
- R4声明：973新指令/2028B、94 DWORD与21 undefined-pointer4，保全旧9 pointer核心；只新建2828，code-only body为882B；2C34 body扩展为1192B。未创建case Function、未设置FlowOverride/noReturn。
- 191 DEFAULT与24 EMPTY仅是待B1完整模型验证的guard候选，并非已观察的after。P中的 `effective_before_spec` 是精确模型地址绑定规范；不是缺失的B1 DTO，也不是address-only setter guard。
- 实际SDK四个scratch均已False空回滚并release。只批准列出的地址独立默认字段；synthetic entry/name/ID1/body/refs/callers/comments不复制生产。newFunction与215 USER的实际身份必须晚绑定，不能要求连续、最大值或复用瞬态DEFAULT身份。
- `source=DEFAULT`、`primary=true`在Pseudo投影中仍是脚本常量。本段222个instruction-ref core由CodeManager规则与真实操作数独立推导，另有实际SDK机制校准；不是生产Listing-after记录。
- 9条既有pointer DATA ref的from/to/operand/type/source/primary保持；DAT到LAB是Instruction定义引起的同身份显示元数据变化，随后USER替换按批准字段投影。`08020301`只有新增DATA ref后才有DEFAULT offcut符号，名字依现有静态Function+1；DWORD本身不生成Pointer ref。
- R7外28B拆8个Y位置与6个速度值，只有Source结构，不执行14个Native类型setter。两个base的USER与incoming由明确target/word动作投影，不笼统整cell KEEP。
- Source继承498pins、183ANALYSIS、CAMP2/OPP1、148manual word/62halfword、457有限gap和2join。新旧两组SourceOnly5均为实际单独观测，不扩七角色、不预授formatter表达式。
- 菜单producer/consumer各一个Function token，真实ROM `09E5ED00=080E2C35` 保持+1；consumer已在357成员中。只允许该资产文本的精确后像，其余资产完整保持。registry实际2149，2替换+4追加到2153；TempCSV的body长度只随批准几何与实际导出更新，dup4保留。
- 30B raw padding和16B既有zero全保持。30C6的唯一物理命中仍记录为08F53BF1；已独核4800B 6bpp图块2242/offset49的解码消费者与精确重打包，不以压缩字样或通配规则抹掉引用。

## 后续必经门

1. Reviewer先从P+全B0+几何/实际Pseudo/SDK自建完整B1和最终五树并冻结，再读取Root生成的模型；不使用任何ordinary POST作expected。
2. 独立审模型的全字段、九个袋键及multiplicity、owner/body/typed-edge/global/previous17与18/E1保护。新静态身份和动态身份分栏，覆盖实际出现及被替换的完整生命周期。
3. 另审实现后才能只读ownedFalse试演。B0与managed释放后完整相等；只做批准R4，durable capture完整B1，实际身份晚绑定且全五树严格相等后，ordinary才从绑定B1模型取得完整before。
4. POST须完整durable后比较，回滚须恢复全B0、named ID/flags及E1 payload；源码/闭合DB守卫独立。该试演的ID不能充当未来保存ID。
5. 唯一保存及fresh observer/独立Java、Source原formatter AST、完整forward/inverse、49资产导出与33,554,432B整ROM逐字节均另行验收。本 review 不替代这些门。

## Reviewer Verdict: F19-Seg-4 = PASS

## v2：公共派生 header 窄订正

真实 Before 的 E1 顶层 `function_count=5415`。既有动作新增一个 Function 后，Native、Properties、Tiny、E1 的真实公共 header 均为5416，Global Function计数亦为5416。E1 的源字节、源数据类型、symbols、pointer edge及其全部payload保持；其余headers保持。该订正不新增E1 setter，不修改任何R4/ordinary动作、引用、身份规则或模型算法。

独核P2除E1_policy及一段来源说明外与P1逐字段相等。FS2遗留旧live proposal flat记录已在FS3改指不可变旧proposal副本，当前proposal绑定a58c；所有FS3平面记录实际size/SHA通过。原P1/FS1/Review1仅保留为历史叶，不递归把旧live路径当current权威。Root须先归档当前Review1再精确CAS为本v2，当前尚未安装本v2。
