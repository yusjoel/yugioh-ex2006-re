# 函数和数据细化计划 · `asm/19_pack_eligibility_anim.s`

> 建档: 2026-11-30。范围 `[0x080df368,0x080e90a0)`，40248字节。前置F18完成提交 `2b96ad0093be34f33710a05b7ad93d706bdebf47`。主序 20/25。本模块已完成 10/10 段。

## 一、范围与实际基线

- 169个既有原生Function与169个源码声明逐址同名，其中119个push入口、50个非push入口。
- 1538项word；1263个数据自动名(DAT982/DWORD141/PTR140)，另有1035个LAB分支标签单列。
- 6块ROM_INCBIN共2546字节，全部尚未分类；无`.byte`；198项`.zero`共396字节只作原始清单登记，不据此自动认定零引用。
- 完整40248字节源码重构与ROM逐字节相等；324项符号word、37个不同名字及1214项数值word均已独立复核。
- 实际只读读取171个完整Function(本模块169、邻居2)，共485个body range；全部body拼接ROM哈希和字节数一致。十段包含全部所属body范围，无跨段函数。
- 全局5415个Function、39773个static身份及44846个dynamic身份，总84619，与F18最后保存后完整向量一致。
- Bootstrap源文件346份与闭合数据库15文件均有完整备份；Seg-1基线另在本活动文档建成后冻结。

实际只读证据: `output/refine-run-20261130-f19/root-f19-bootstrap-native-v1.json`，SHA256 `2fd46fec233a2dd3996e6b3858b31d2db361929d8b0ad396329b598ff9b3d95b`。
独立准入: `output/refine-run-20261130-f19/f19-bootstrap-partition-admission-review-v1.json`，SHA256 `be8b7007e0c32a99695c8ace687101db6175e5cf0a9a124fe3a40e137eaef2a2`。
冻结路线: `output/refine-run-20261130-f19/root-f19-frozen-route-v1.json`，SHA256 `b9c8faca72dbd74bacdd28238b57b07cd6b1522cf9aec11e26e3c38f364806cd`。

## 二、执行约束

严格按下列地址顺序推进。每段依次完成executor提案、独立review、落地、保存后核验、资源导出、构建、整ROM逐字节相等及一次提交；完成后继续下一段，不push。任何新Ghidra PLATE/EOL仅ASCII。
原始块须由所属段完整ROM引用扫描和真实消费者确定R4/R7或§5.1分类；Bootstrap没有给任何块预授分类。
.zero也保留入口/引用和原生状态观测，不能只凭全零形态关闭工作。

2026-12-09 本次执行范围为 F19-Seg-10，提交后停止。

## 三、进度

10/10 段已验收。模块包含 171 个函数和 1,652 个 word，数据自动名已清零。最后一个 28 B 原始块经核对为零引用，已登记 §5.1。

## 四、完成记录

### F19-Seg-10 · 已验收（2026-12-09）

`[0x080e7e0c,0x080e90a0)`，4,756 B。完成 63 个字面量槽的符号化、32 处常量绑定和 3 条新 DATA 引用。将 `0x080e86e8` 订正为 BIOS CpuSet 的 32 位控制字并移除错误的 MMIO 引用。保留 21 个偶地址分发表项和 Thumb 回调的入口加 1。备用主菜单页表沿现有结构化数据增加标签。

按主菜单、定点矩阵和动画帧语义更名 12 个既有函数，同步调用处、注释和命名库存。28 B 原始块通过全 ROM raw/Thumb 位扫描、已识别指令的入目标检查和 Ghidra 原生回读，登记 §5.1。31 处既有对齐共 62 B 按原结构保留。

资源导出 44/44 完成，18,199 个资产文件 SHA256 一致，`data/main-menu.s` 增加一个标签。构建产物 33,554,432 B，经 `fc /b` 和独立字节比较与原 ROM 一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。 [提案](F19-Seg-10.proposal.md) · [评审与落地验收](F19-Seg-10.review.md)

### F19-Seg-9 · 已验收（2026-12-09）

`[0x080e7188,0x080e7e0c)`，3,204 B。对 83 个字面量槽完成符号化，落地 26 处常量绑定、25 条新 DATA 引用、95 个 USER 标签、83 条行末注释和 8 条函数注释。保存后独立打开 Ghidra 回读通过。18 个内部 MOV PC 分发表项保持偶地址，两枚 Thumb 回调保留入口加 1。15 处结构化对齐共 30 B 全 ROM 扫描零引用，§5.1 无新增。

将页级和子行滚动共用的八项 u32 列偏移从 `[0x09e5ee14,0x09e5ee34)` 切出写入 `asm/rom.s`。两处汇编字面量均指向 `menu_row_window_column_offsets`。重导完整代码区，运行模式注入与模块拆分，按地址同步本段导出差异。现行 ROM 标签常量与只读候选逐字节一致。

现行导出流程 44/44 完成，18,200 个资源文件 SHA256 全部一致。构建产物 33,554,432 B，经 `fc /b` 和独立字节比较均与原 ROM 一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。 [提案](F19-Seg-9.proposal.md) · [评审与落地验收](F19-Seg-9.review.md)

### F19-Seg-8 · 已验收（2026-12-09）

`[0x080e61c0,0x080e7188)`4040B：187WORD完成73EQ绑定（45对象：38NEW/7REUSE）、95新增DATA引用与19既有引用核心保持；212个singleton DEFAULT主标签改USER（187source+25target）、11个既有Function更名、15PLATE（11owned+4external）与187EOL全ASCII。无R4、Native type、新Function或R7 carve，旧ABI/body/context/flags保持；E6295既有odd同ID被动更名，其余10个缺失odd保持缺失。

已保存Native六wire、唯一apply1、coldcheck及独立Java8核验均通过。本次从已保存状态继续，只读导出库存及完整汇编，没有重放Ghidra apply。全局84833=41140static+43693dynamic、Function5417。12片结构化zero共24B保持，不新增§5.1；历史SB-OAM runtime bit13未证约束保持。

Source372成员实际9个产品（ASM19/20/all三项、词法六项），363保护成员完整保持；所有产物全字节正向及逆向核验通过。原Word AST实际531pins（514继承+17新增）、245ANALYSIS/CAMP2/OPP1，共779归一化行与435表达式断言。继承1359项有限机器空格及2join，最终实际projection为1592项（当前233项水平空格），不从模板填造。148manual WORD和76HALFWORD共224cells/182physical保持；外部AST2变化0、GNU表达式12项完整保持，SourceOnly F77AC仅formatter facade、无Native动作。

E1498/E1B58两条Source-only注释名称规则以整物理WORD行CAS应用，ASM19/all四镜像完整保持表达式、ROM字节与换行；完整流逆变换通过。两条规则与实际应用证据独立保存在projection，不并入779归一化行或1592机器空格。原Native EOL literal保持。EE010的Native和Source原文本UTF8相等，没有编码桥。后继继承接口仅绑定本段实际parent final/projection与独立终审，不启动Seg-9。

registry4REPLACE+11APPEND，2224→2235；GNU38numeric+25address共63项（card_info56/gba_mem7）。两CSV与TXT各11个既有name-only同步，5417行完整after等于保存后原导出器真实只读库存，所有其它列/长度/namespace和物理字节保持；新Function行0。rom.s和menu producer/consumer完整保持。

49/49资源导出，18200文件逐路径/大小/SHA256完整保持；构建及33554432B整ROM逐字节相等，`fc /b`退出0，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg8-saved-native-gate-v1.json`，SHA256 `461087d71fbce733977247c86f6dd6905d94f653eb896cc09cacefc1ee8f41eb`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg8-source-pipeline-v1-final.json`，SHA256 `8718c48763d92ab70ddca072fd312bfd56505764d188c62c30c130dc515ce684`。实际源码终审：`output/refine-run-20261130-f19/f19-seg8-source-actual-final-review-v1.json`，SHA256 `2a00914b543a35dbe009d631945715c49533765a556389c87dde68a576feaafc`。

模块实际171Function/171源码声明/1652word，余146数据auto（DAT119/DWORD0/PTR27/UNK0）；Seg8的11Function/187word、auto0/raw0，剩1raw28B留Seg-10。本段提交后停止，不推进Seg-9；positive-reference backlog1与R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

### F19-Seg-7 · 已验收

`[0x080e51d8,0x080e61c0)`4072B：162ordinary=72EQ/57新增DATA引用/33既有引用核心保持。182USER(162source+20target，178DEFAULT+4EMPTY)、25既有Function改名、39PLATE(38既有+新leaf1)与162EOL全ASCII；5个banlist-mode Function名保持。新Native Equate对象13与既有11名复用，GNU新增13numeric+20address共33；registry2224。

R4仅为原已存在且未归属的`080e5618..080e5648`48B/24Thumb建立`tick_menu_row_palette_cycle`，16B池`5648..5658`排除；没有反汇编、清数据、TMode/flow/noReturn/type或旧body/ABI写入。新Function默认ABI来源独立隔离SDK实际证据，仅重建Current地址/ROM/引用字段；独立B1/B2六wire先冻结再试验，不用trial POST回填expected。旧odd5619保持同ID/DEFAULT/namespace/flags，仅显示名被动跟随新Function+1。Function1和普通Label182共183个公开实际ID晚绑定，两阶段共享同一Function ID。

26片结构化.zero/52B、148manualW/76H=224cells/182physical及2join保持；不新增§5.1、不carve rom.s。finite740/string完整748观测行作为第六独立wire保护，不能伪作Tiny已有；旧两个失败epoch只保留失败与闭合证据，成功trial3、唯一apply1、coldcheck和独立Java8均按实际门核验。全局84833=40928static+43905dynamic，Function5417。

Source369成员中实际8个产品(2再生成ASM+6词法)，361保护成员逐文件保持；原Word AST实测514pins(502前缀+12新增)、245ANA/CAMP2/OPP1/762norm/410表达式断言，继承1029项有限机器空格和2join，最终1359项只读取实际Source projection。25name-only与新增leaf的CSV/TXT完整after等于保存后原导出器冷读；新leaf行不手造ABI/ID/长度。rom.s/menu producer/consumer、18200资产逐路径/大小/SHA完整保持。

R8六页144×56/8bpp索引tile诊断与两模板192×16/4bpp分栏；SB-OAM的runtime bit13未证约束保留，不把静态PNG诊断宣称为实际OAM合成。49/49资源导出、构建与33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg7-saved-native-gate-v1.json`，SHA256 `f8657af63393024061df12b7e52dfe9c35b747ad25a3be36d2f21dd10a98790e`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg7-source-pipeline-v1-final.json`，SHA256 `6e167bc0c3b6afedcc35636241f19c20012996dd2fd47ea658682a09e8497be4`。实际源码终审：`output/refine-run-20261130-f19/f19-seg7-source-actual-final-review-v1.json`，SHA256 `db66bb496dff0641675f5983042a0d4fb9dbbbe3755a7492bb61c1ce36b62645`。

模块实际171Function/171声明/1652word，余333数据auto(DAT298/DWORD0/PTR35/UNK0)；Seg7数据auto0，剩1raw28B留Seg-10。按真实文件集合提交后继续Seg-8，不push；positive-reference backlog1与R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

### F19-Seg-6 · 已验收

`[0x080e3ee8,0x080e51d8)`4848B：原219个Source WORD中，218个普通数据槽完成197EQ(79名：57当前既有Native对象复用、22新数值对象)、21个既有DEFAULT DATA引用核心保持，新增普通DATA引用0。218个source DEFAULT按批准目录改USER，target USER0；25个既有Function改名、25owned+18必要外部共43PLATE与218EOL全ASCII。Native ABI/return/parameters/signature source/body/context保持，prototype仅批准名字token同步。

R4仅把`080e4184..080e4188`原DWORD4还原为`cmp r5,r1`和`blt LAB_080e418c`两条Thumb指令，原代码字节8D4201DB不变。原Function已包含这4B，不新增Function、body范围或类型；独立SDK/Pseudo/Current-ID-factory规则先建完整B1/B2五树，trial POST不作oracle。只新增一条DEFAULT primary COND_JUMP/op0及正常global LAB_080e418c；该LAB保持自动身份，不另建USER。既有4188的UNCONDITIONAL_CALL/NONE/fallthrough418C、418C的CALL_TERMINATOR/CALL_RETURN/fallthroughNone完整core保持。

27片结构化.zero共54B逐byte全ROM raw/OR1物理命中0、25模块直接flow入目标0，完整原态KEEP，不新增§5.1。922值传播扫描保留唯一0861970C物理命中：值080E420A来自tb0226实际packed6bpp像素组，完整资产/消费者与原生入引用0闭合，不把physical1擦成0。E549E按真实fixed-pointer重复self-pair订正，未称无序pair枚举。

完整独立模型、回滚验证、唯一保存、冷读和独立Java核验通过；全局84828=40745static+44083dynamic，Function5416，均读取实际保存收据。Source从366成员推导实际7个产品(2再生成ASM+5词法)，359个保护成员完整保持；两镜像各43PLATE/25DEF/344CODE/218LABEL/218WORD，加1处原WORD→两I与1处正常LAB声明，完整字节正逆。82条只是Function改名的旧CODE子集，不代替344条全部CODE拼写。

原Word AST实测502pin(502继承前缀、当前新增0)、245ANALYSIS(245继承、当前新增0)、CAMP2/OPP1，750条归一化与466表达式断言；继承722机器空格项和2join，最终1029项机器空格目录只取实际Source projection。registry43全部APPEND，2163→2206；GNU新增22numeric/0address，两CSV与TXT各25name-only，其它参数/长度/namespace/列及物理字节保持，after全字节等Root实际保存后只读原导出器库存。rom.s、148manualW/76H=224cells182physical原词法保持；menu producer/consumer无改动，无R7 carve。

49/49资产导出，全部18200资产逐路径/大小/SHA完整保持；构建及33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg6-saved-native-gate-v1.json`，SHA256 `a67a928bce252b3740ed4549a6456b7e126aa5a932db9fad0353023078831252`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg6-source-pipeline-v1-final.json`，SHA256 `219ab964855777509045c287c0692d792006811690c5b0690ea1df43229c5640`。实际源码终审：`output/refine-run-20261130-f19/f19-seg6-source-actual-final-review-v1.json`，SHA256 `bf900a0c251cc651120203f1a90f463a684e62ed5673d08cbc411562bb29324e`。

模块实际170Function/170声明/1652word、余495数据auto(DAT433/DWORD0/PTR62/UNK0)；Seg6数据auto0，剩1raw28B仍属Seg-10。Root按实际文件集合提交后继续F19-Seg-7，不push。历史positive-reference backlog1与R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

### F19-Seg-5 · 已验收

`[0x080e3258,0x080e3ee8)`3216B：197word完成100EQ(71名，5个新Native数值对象、66个既有对象复用)、23新增DATA引用(REF_ADD)与74既有引用状态保持；137source+11target共148USER按143DEFAULT替换和5EMPTY填入分列。8个既有Function改名、9owned+10必要外部共19PLATE及197EOL全ASCII。无R4、新Function、Native类型或ABI/body变更；prototype仅传播批准名字token。

60个even case保持2ANALYSIS与58无primary袋，两个表base source改USER但目标ANALYSIS/偶数值/原空出边完整保持；唯一E386D既有oddDEFAULT只同ID显示名传播，另7个改名Function的缺失odd不创建。PC0801FC74保持真实Function_at/containing均None、instruction与bytes不变，仅批准callee引用显示名随E3E30改名传播；不把源码历史声明1F444当Native owner。17片结构化.zero/34B保完整原生状态，无新增§5.1。E1 CEBF64→CED65C整边保持。

完整Before、独立五树模型、同Program全回滚、唯一保存、新进程coldcheck和独立Java7完整比较通过。743显式Function/749去重F-FA、4924word/60438slots/1025target、75244指令属性、nullable4511defined/20277absent和Tiny83158rows/2700edges/29677incoming/60201seeds完整保护。全局84827=40527static+44300dynamic、Function5416；148个实际保存USER身份distinct且与旧84822全身份分离，不推连续或max。

原WordAST实际得到502pins(500前缀+2)、245ANALYSIS(183继承+62实际当前投影)、CAMP2/OPP1分列，共750归一目录和383表达式断言。62现有label源码表达意图不产生Native label/equate/ref动作。registry9替换+10追加至2163，GNU4numeric+11address共15项，两CSV/TXT各8name-only同步。148manual word、76halfword共224cells/182physical原词法保持；halfword旧62cells/32physical与继承14cells/2physical保持分栏。

R7仅将既有legacy USER label puzzle_challenge_record_array 的源码extent从49项修为50项Theme Duel records(600B)；两相邻incbin总776B原值保持，Native label/type/refs无动作。5个再生成ASM(01/02/19/21/all)与8词法产品全字节正逆，Source363中350保护成员保持；继承544gap和2join，最终有限空格目录为722项，只取实际Source projection。菜单producer/consumer各1个批准Function token、09E5ECF8=080E3905/Thumb+1原值保持；消费者after8472B/SHA256 7ee9eebf15ae8553bb01328516a7d639c76f6e4f109db95fc656549ca5f5b169，不force-add ignored文件。

49/49资产导出、18200文件仅菜单文本精确after投影，其余18199完整路径/大小/哈希保持；构建与33554432B整ROM逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg5-saved-native-gate-v1.json`，SHA256 `c1abc92c8e5d6f45a147a2010ee5b98a4c69a1b7f30d8b0519d630d75af9e47b`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg5-source-pipeline-v1-final.json`，SHA256 `67dad1ace8206612c72755f3de23b94271b2613f377b007dacaf9ec8754c91fe`。实际源码终审：`output/refine-run-20261130-f19/f19-seg5-source-actual-final-review-v1.json`，SHA256 `44e009414fd5af87b8186fb8c59f4211c1655c1a5c2f2404d29a6a22761ce9eb`。

唯一14文件提交后按地址序继续F19-Seg-6，不push。Seg5数据auto0，模块余713(DAT622/DWORD8/PTR83)、170Function/170声明/1653word，剩1raw28B留Seg-10；历史positive-reference backlog1与独立R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

### F19-Seg-4 · 已验收

`[0x080e2224,0x080e3258)`4148B：原4个Function/84word扩展为5个Function/199word；完整段按3306B code、796B word与46B padding分栏。R4新增973条指令/2028B code、94个DWORD与21个bounded pointer4，原9个pointer4的类型/值/引用核心保持；新增Function `tick_survival_opponent_selection`的code-only body为11 ranges/882B，既有E2C34 body按23 ranges扩展至1192B。独立B1/B2模型先于trial构造；R4实际capture按晚绑定身份与完整B1模型比较通过后再执行ordinary动作，不从trial POST反推expected。

93EQ均新增槽绑定，47NEW槽与46REUSE槽按19个新数值名字及既有对象分栏；69新增DATA引用(REF_ADD)、37项既有引用状态保持。169source+46target共215USER按有效B1的191DEFAULT和24EMPTY严格分类；4个既有Function改名、新Function1、6PLATE及199EOL均ASCII。30格even switch pointer保bit0clear，22个case目标和2个表base按批准USER目录投影完整引用中的身份/显示名字段，不创建case Function或增加Thumb+1。E1 payload整边保持，仅Function总数头按5415→5416更新。

R7仅在asm/rom.s结构化`[09e5e9b0,09e5e9cc)`28B，两个label分别对应8项与6项u16表；Native类型动作0。原148manual word/62halfword完整原词法保持，新14halfword单列。原8片结构化.zero/16B完整保持，不重复登记；本段新15片padding/30B逐项登记§5.1。14片完整raw/Thumb|1物理命中0；E30C6保留唯一物理raw命中08F53BF1，该字节组由实际6bpp卡图producer/decoder消费，独立证明不是pointer字段，不把物理1改写成0。

Source原498pin前缀保持，原AST实际输出仅新增E2818硬件数值pin与E2F40既有Function Thumb默认目标pin共2项至500；183ANA、CAMP2/OPP1分列，686归一化目录和385表达式断言受保护。额外SourceOnly10只供formatter facade，未扩Native七角色；新增5候选实际表达式变化0。3个再生成ASM(01/19/all)及8个词法产品完整正逆，Source360中实际保护成员349项，产品数11由真实最终plan/receipt核定。继承457gap和2join按原序传递，最终有限机器空格目录为544项，只取真实runner projection。

registry2替换+4追加至2153，GNU19数值+20字符串地址共39项只追加card_info.inc，gba_mem整体保持；两CSV同步4个既有name并新增真实导出Function行，temp库存另核E2C34 body长度46→1192，TXT同步实际导出行。菜单producer与consumer各1批准Function token，09E5ED00的080E2C35/Thumb+1原值保持，无兼容alias。49/49资产导出，18200资产仅main-menu文本按批准完整after投影，其余18199路径/大小/哈希保持。33554432B整ROM逐字节相等，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg4-saved-native-gate-v1.json`，SHA256 `9a605e7b97d0b11f1228fecff20d0f315602ab0eddabe47050f714b63bc036d2`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg4-source-pipeline-v2-final.json`，SHA256 `46dbf3e074350750b9bf5dd8d7b72454816c11dc1425affff8a5d36d4d6e8c3c`。实际源码终审：`output/refine-run-20261130-f19/f19-seg4-source-actual-final-review-v1.json`，SHA256 `1304ccfd1a2b439b14b0af525778621a34d1f2b7a78cc36bd19d99ded48ac506`。这些验收措辞仅在Root绑定并验证真实PASS/整ROM证据后写入；本计划不生成未来收据或提交记录。

模块剩余850个数据自动名，170个Function/170个源码声明、1653word；原5raw2518B已完整分类，当前仅Seg-10的1raw/28B未分类。文档闭合后由Root执行本段唯一提交，再按地址序继续F19-Seg-5，不push。历史positive-reference backlog1与独立R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

### F19-Seg-3 · 已验收

`[0x080e1310,0x080e2224)`3860B：53EQ全部新增槽绑定(11新数值对象、10既有名字精确复用)、73新增DATA引用(REF_ADD)与80既有引用状态保持。155source+40target共195USER分列167DEFAULT替换与28真实EMPTY填入；8个既有Function改名、18PLATE和206EOL均ASCII。无新Function、Native类型、R4或carve；ABI、return/parameters/signature source、body/context完整保持，prototype仅同步批准Function名字token。

51个even case保持3ANALYSIS与48无primary符号袋；三base source按批准目录改USER，目标ANALYSIS/偶数值/原空出边及dtype保持。54项current existing-ANALYSIS与129继承项分列；2个既有odd DEFAULT只同ID显示名传播，其余6个缺失odd不创建。15片结构化.zero共30B保完整原生状态及原TMode，无新增§5.1，原6raw2546B仍由所属段分类。E1 CEBF64→CED65C整边保持。

完整Before与独立五树模型、同Program全回滚、唯一保存、新进程核对及独立Java7均通过。730显式Function/735去重F-FA、4588word/51946slots/927target和72488指令属性、完整nullable与Tiny受门禁保护；全局84648=40163static+44485dynamic，Function5415不变。195实际USER ID distinct且与旧身份分离，不推断序列或最大值。额外5个Source-only实际dword只供formatter观察，不扩七角色或Native动作，实际before/after仍是数值表达。

源码原489pin前缀完整保留，新增4处既有Function的Thumb默认目标和5处硬件数值共9pin至498；129旧+54当前ANA=183，CAMP2/OPP1独立，338表达式与684归一化目录通过。18PLATE的before/after原AST、174PC的两fixer原AST均通过，4个含CR的Native旧PLATE跨8镜像按单次physical parser闭合。registry3替换+15追加至2149，GNU11数值+40地址共51项，两CSV/TXT各8name-only同步。旧148manual word/62halfword原词法完整保持，rom.s wholeKEEP。

4再生成ASM(01/19/21/all)与8词法产品全字节正逆，Source357的345保护成员不变；继承283gap与2join保持，最终有限空格目录按实际产物为457项。export_main_menu.py和生成data/main-menu.s各2批准Function token精确同步，两个THUMB+1 ROM值保持，不加兼容alias；消费者after8474B/SHA256 a209b169dbd095c4248f5a0df9d0f5f87efd4a60cb1cda0898e86e3c5714f801，不force-add ignored data。49/49资产导出，18200资产仅该文本投影，其余18199路径/大小/哈希完整不变。33554432B整ROM逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg3-saved-native-gate-v1.json`，SHA256 `35b37c1a5578ce60aba8ca30988d78b7dbb68265f25e54095936b768107c7eb3`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg3-source-pipeline-v1-final.json`，SHA256 `580d319c2bb9fad256fe5880c3fef6db27db854a728a7b6fd66d486d1d7c34ff`。实际源码终审：`output/refine-run-20261130-f19/f19-seg3-source-actual-final-review-v1.json`，SHA256 `a840e773b72a1185e0fc37e569802cccaeb24ade06975785148d6e8769f5cb72`。

唯一13文件提交后按地址序继续F19-Seg-4，不push。历史positive-reference backlog1与独立R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

### F19-Seg-2 · 已验收

`[0x080e02c8,0x080e1310)`4168B：32EQ、20新增DATA和102项既有引用状态保持。106source+2target共108USER均替换有效DEFAULT；20个既有Function改名、23PLATE与154EOL均为ASCII。无新Function、Native类型、R4或carve。ABI、return/parameters/signature source、body/context保持，prototype仅同步批准的Function名字token。

48个even case槽保持2个ANALYSIS和46个无primary符号袋；两base source按批准目录改USER，目标ANALYSIS身份、偶数值、原空出边和原dtype保持。50项当前existing-ANALYSIS源码投影与继承79项严格分列；19个既有odd DEFAULT仅同ID显示名传播，缺失odd不创建。25片.zero共50B保持全部原生状态；压缩原始区中的字节偶合逐项记录，无新增§5.1。原6raw2546B继续由所属段分类。

真实完整Before、独立五树模型、同Program完整回滚、唯一保存、新进程核对和独立Java7均通过。725Fn/4511word/49772slots/907target、71825条指令属性与完整nullable观测受完整门禁保护；全局84620身份=39968static+44652dynamic，Function总数5415不变。新108USER ID由实际保存结果绑定，不推断顺序。E1 CEBF64→CED65C整边保持。

源码489pins原序完整保持，79旧+50当前ANALYSIS=129，CAMP2/OPP1分列，新增numeric pin与generic alias均0；236条表达式、23PLATE的46次原AST调用及110PC的before/after两fixer原AST均通过。registry17替换+6追加至2134，两CSV与TXT各20个name字段同步；GNU15数值+2地址共17项。旧148manual word/62halfword保持结构和值，仅20个批准Function token精确传播，无recarve。

2个再生成ASM与7个词法产品完整正向/逆向验证；Source353中344项保护成员不变，asm20不改。继承177处有限机器空格差和2处blank join按完整记录保持；两份既有常量LF及四份untracked duplicate原字节保持。49/49资产导出、五资产树全哈希不变，33554432B整ROM逐字节一致，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg2-saved-native-gate-v1.json`，SHA256 `92899e0ec91515a7d75e32e87f821a2cc0b6b11342ea6e5f77f356505fc08e75`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg2-source-pipeline-v1-final.json`，SHA256 `5d102d113f7e7808ce247215e00ddb14e107dd76d9c7d58093fe73532224b0ac`。实际源码终审：`output/refine-run-20261130-f19/f19-seg2-source-actual-final-review-v1.json`，SHA256 `4945edef2ea0061b1766d52e3da17c11be4e3496bce9e0b0a1308a0cc5bc9131`。

唯一提交后按地址序继续F19-Seg-3，不push。历史positive-reference backlog1与独立R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。

### F19-Seg-1 · 已验收

`[0x080df368,0x080e02c8)`3936B：29EQ、22新增DATA、26既有引用保持；76source+11target共87个USER，86DEFAULT替换与1个真实空位分列。25个既有Function改名、41PLATE和77EOL均为ASCII；无新Function、Native类型、ABI或R4变更。11个既有odd DEFAULT保持ID/source/flags，只投影派生名字；其余缺失odd不创建符号。

R7只在源码结构化`[09e495f4,09e496ac)`184B：30个Function+1和1个NULL共31word，三个10项u16表共30halfword，5个global标签；Native类型全保持。22片零对齐44B完整保留，无新增§5.1项。CEBF3C资源组沿既有graphics/font大区保持，E1 CEBF64→CED65C完整不变。

实际完整Before、独立五树模型、同Program回滚、唯一提交、Headless保存、新进程check和独立Java7均通过。完整观测723Fn/4510word/49650slot/906target、71779条指令属性，nullable1046已定义/13169缺失；Tiny72596行/2589边/26970incoming。全局84620身份=39860static+44760dynamic，Function总数5415不变，实际87新ID distinct且与旧身份分离。

源码489pins继承483前缀，79ANALYSIS、2CAMP、1OPP分列保持；159表达式断言、142唯一PC原导出器AST与41条PLATE的before/after原AST均通过。registry11替换+31追加至2128，两CSV与TXT各25个name字段同步；GNU17数值与6地址常量分列。3个再生成ASM和7个词法文件均完整正向/逆向验证，保护340文件不变；继承47处有限机器空格差和2处blank join严格核验。

49/49资源导出、五资产树完整哈希不变、构建及33554432B整ROM逐字节相等；SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。

保存门：`output/refine-run-20261130-f19/f19-seg1-saved-native-gate-v1.json`，SHA256 `5f1e0649ab39b2354a52c4c3626d6ba9ed6e7d2eacd7a09302708e5e13867cd1`。源码/ROM门：`output/refine-run-20261130-f19/f19-seg1-source-pipeline-v1-final.json`，SHA256 `7bff588c09b4388ee0bf32daff5f3b19998ff43fe3486acc876f291e8f1fde75`。

唯一提交后按地址序继续Seg-2，不push。历史positive-reference backlog1和独立R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN均保持。

## 五、地址序路线图

| 段 | 范围(右端不含) | 字节 | 原生Fn | word | 数据auto | raw块/字节 | 状态 |
|---|---|---:|---:|---:|---:|---|---|
| F19-Seg-1 | `0x080df368..0x080e02c8` | 3936 | 25 | 76 | 76 | 0/0 | ✅ 完整验收 |
| F19-Seg-2 | `0x080e02c8..0x080e1310` | 4168 | 23 | 154 | 106 | 0/0 | ✅ 完整验收 |
| F19-Seg-3 | `0x080e1310..0x080e2224` | 3860 | 11 | 206 | 155 | 0/0 | ✅ 完整验收 |
| F19-Seg-4 | `0x080e2224..0x080e3258` | 4148 | 5 | 199 | 0 | 0/0 | ✅ 完整验收；原5raw已分类 |
| F19-Seg-5 | `0x080e3258..0x080e3ee8` | 3216 | 9 | 197 | 137 | 0/0 | ✅ 完整验收 |
| F19-Seg-6 | `0x080e3ee8..0x080e51d8` | 4848 | 25 | 219 | 218 | 0/0 | ✅ 完整验收 |
| F19-Seg-7 | `0x080e51d8..0x080e61c0` | 4072 | 31 | 162 | 0 | 0/0 | ✅ 完整验收；既有code新建leaf1 |
| F19-Seg-8 | `0x080e61c0..0x080e7188` | 4040 | 11 | 187 | 0 | 0/0 | ✅ 完整验收；提交后停止 |
| F19-Seg-9 | `0x080e7188..0x080e7e0c` | 3204 | 13 | 101 | 0 | 0/0 | ✅ 已验收；段外菜单滚动表 32 B 已结构化 |
| F19-Seg-10 | `0x080e7e0c..0x080e90a0` | 4756 | 18 | 152 | 0 | 1/28 | ✅ 已验收；唯一 28 B 原始块登记 §5.1 |

### 5.1 未引用数据登记

本模块累计登记 16 处、58 B。F19-Seg-4 登记 15 处共 30 B，其中 14 处的每个字节地址及 Thumb 位形式均无全 ROM 命中。E30C6 的一次 raw 命中已由 6bpp 像素解码证实为数值偶合。F19-Seg-10 登记一个 28 B 零引用原始块。既有结构化对齐不重复登记。

F19-Seg-6的27片结构化.zero/54B整态保持，不新增§5.1；本表累计仍15片/30B。

F19-Seg-7的26片结构化.zero/52B保持，不新增§5.1；累计仍15片/30B。

证据：原语P2 `output/refine-run-20261130-f19/f19-seg4-semantic-primitives-v2.json`，SHA256 `ef7b0ae46f98f9d4864d39fd2f4bf5463272d7671b4b18c7727b809d3f2924f2`；完整padding逐byte目录及偶合证明 `output/refine-run-20261130-f19/f19-seg4-padding-6bpp-coincidence-proof-partial-v1.json`，SHA256 `c38407b14ba537a30f4f8b807a4f09119ea0d1bce163ab0c7ffc90dc0f7dcaba`，随正式语义review2准入。

| 段 | 范围 | 大小 | 完整引用/消费者证据 | 处理 |
|---|---|---:|---|---|
| F19-Seg-4 | `0x080e284e..0x080e2850` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2ade..0x080e2ae0` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2b8a..0x080e2b8c` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2baa..0x080e2bac` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2bfa..0x080e2bfc` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2cf6..0x080e2cf8` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2d42..0x080e2d44` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2db2..0x080e2db4` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2e1e..0x080e2e20` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e2e62..0x080e2e64` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e30c6..0x080e30c8` | 2 | physical raw=1 @08F53BF1，Thumb|1=0；tb2242.bin起08F53BC0+49，6bpp像素组4CC6300E0836，非pointer，非LZ流 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e3126..0x080e3128` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e31ca..0x080e31cc` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e3202..0x080e3204` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-4 | `0x080e3242..0x080e3244` | 2 | 逐byte全ROM physical raw=0 / Thumb|1=0；Rooted CFG排除代码/池/表入口 | KEEP；登记§5.1 |
| F19-Seg-10 | `0x080e84e4..0x080e8500` | 28 | 逐字节扫描全 ROM raw/Thumb 位均零命中；已识别 ARM/Thumb 指令无入目标，Ghidra 无引用、符号或归属函数 | 保留原始块 |

### 5.2 原始区分类与待处理清单

原6块2546B中，Seg-4的5块2518B按2028B rooted code、376B DWORD池、84B bounded pointer表及30B padding分类；原9格pointer4位于这些raw之外，不重复计入。Seg-10 的 28 B 原始块已分类并登记 §5.1。它是模块内唯一保留的显式 ROM_INCBIN。Seg-9 由本段两个消费者证实的段外表 `[0x09e5ee14,0x09e5ee34)` 共 32 B，已在 `asm/rom.s` 切出。

另记F19-Seg-6已定义数据误标订正：`[080e4184,080e4188)`原DWORD4→两条Thumb/4B，非ROM_INCBIN，不计入原6块raw库存。正常LAB418C保持自动身份，旧4188/418C与Function body/override/noReturn保持；27zero54B不新增§5.1。

| 所属段 | 范围(右端不含) | 字节 | 当前状态 |
|---|---|---:|---|
| F19-Seg-4 | `0x080e2828..0x080e2858` | 48 | R4 code38B + DWORD8B + pointer0B；KEEP padding2B，padding见§5.1 |
| F19-Seg-4 | `0x080e2870..0x080e2c34` | 964 | R4 code844B + DWORD112B + pointer0B；KEEP padding8B，padding见§5.1 |
| F19-Seg-4 | `0x080e2c60..0x080e2cb4` | 84 | R4 code0B + DWORD0B + pointer84B；KEEP padding0B，padding见§5.1 |
| F19-Seg-4 | `0x080e2cc0..0x080e3238` | 1400 | R4 code1146B + DWORD236B + pointer0B；KEEP padding18B，padding见§5.1 |
| F19-Seg-4 | `0x080e3242..0x080e3258` | 22 | R4 code0B + DWORD20B + pointer0B；KEEP padding2B，padding见§5.1 |
| F19-Seg-10 | `0x080e84e4..0x080e8500` | 28 | 全 ROM 零引用，见 §5.1 |

## 六、继承保护与历史任务

- Previous17与Previous18的segment/extra_units/module_symbols/module_comments四字段完整继承；当前Bootstrap不是Seg-1最终七角色Scope。
- 前序源码保护记录见 §四 F19-Seg-8：531pins、245ANALYSIS/CAMP2/OPP1、779归一化行与435表达式断言、1592机器空格项及2join。148manualW/76H共224cells/182physical保持；halfword旧62cells/32physical与14cells/2physical仍分栏。下一段从现存结果重新扫描，不引用已清理的旧runner快照。
- E1: `09cebf64`既有pointer类型、原值至`09ced65c`、完整source/target symbol与reference字段独立保护，不把缺失Tiny边称作已观测。
- 闭合数据库全15文件逐路径/大小/哈希完全保持；打开时两个明确role的presave文件须完整观测，不忽略任意`.ps`。物理文件清单按路径字符串统一排序，语义DTO数组保留原严格顺序。
- 历史positive-reference backlog仍1。`R5-F18-PASSWORD-ENTRY-DDDD4-01`保持OPEN，独立于该计数，本段不回改旧段；全主序后另行复核。
- Seg-1已据真实OBJ消费者订正首函数旧PLATE的`06010000 BG VRAM`措辞；DFC18 PLATE完整保持，E0604按当前消费者精确订正。

## 七、下一步

F19 主序已完成。本次在 F19-Seg-10 提交后停止。下次恢复主序时，按总进度从 F20 的分段路线图开始。

历史正引用补漏、SB-OAM 和 R5 跟进见 [独立待办表](backlog.md)。
