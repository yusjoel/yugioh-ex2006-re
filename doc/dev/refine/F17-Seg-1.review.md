# Refine Review: F17-Seg-1

## 输入与范围

审查范围为 `[0x080cbf0c,0x080cceb8)`，4012B、17个既有Function、164个word。正式输入是 `f17-seg1-semantic-firststage-final-v1.json` 所绑定的 primitive、proposal、slots、plates；primitive SHA256 为 `47f5b08053d94067301f0d506306b1a0f3a07b95dda9e99d470939e0200b26bb`。源码证据绑定不可变 `output/refine-run-20261120-f17/seg1-source244/`，不以之后合法落地的工作区文件作为前态证据。

独立复核读取 Root 已冻结的 initial、R7、owner、完整 Main/Props/Tiny 与 DEFAULT 依赖门禁。逐项核对完整前态，未运行 Ghidra、Java/Jython、构建或 Git，未修改 proposal、脚本或活动进度。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
|---|---|---|---|
| C1 | Rule1 地址顺序 | ✅ | 与归档活动文档§五的 F17-Seg-1 完全一致；17个native完整body均在本段，尾池完整归属，后界为Seg-2入口。 |
| C2 | Rule2 原始块归宿 | ✅ | 段内raw为0。外部 `[09e5abc8,09e5abdc)` 20B明确R7；原52B incbin余下32B边界保持，未扩大carve。 |
| C3 | Rule3 零引用登记 | ✅ | §5.1为0。独立全ROM raw/odd重扫回调表五个候选；基址raw仅命中080cc5b0，odd为0，内部项由indexed LDR和null终止定义，不作孤儿登记。 |
| C4 | R1 常量值 | ✅ | 164槽逐字节读取ROM并核native完整state；61 EQ值全部相等。完整采集中1403个word亦独立核ROM值。 |
| C5 | R1 现有常量复用 | ✅ | 独立解析全部6525个GNU equate，0未解表达式、0重复名。19新numeric及10复用值正确；0x246现有tile-index别名与logical string ID含义不同，提案已给出依据。 |
| C6 | R2 命名及碰撞 | ✅ | 159个literal槽加内部表基址的160个槽名均lowercase、唯一；182处primary计划无地址重复，与全局static名称无异址碰撞。四个内部匿名word保持匿名；六个scoped ANALYSIS符号保留。 |
| C7 | R3 按名接通 | ✅ | 77 REF_ADD、26 REF_PRESERVE逐槽与真实refs相等；47个target plan均绑定完整state，20个新增Global USER primary。R7首dword保持、后四word新增dword，四个nonzero项增加operand-0 USER DATA到原始odd地址，null无ref。 |
| C8 | R5 现名与来源同步 | ✅ | 18条after plate与185条after EOL无旧自动名引用；三函数改名和必要context plate齐备。registry为15替换+3追加；11条Annotate EOL tuple精确CAS同步，防止旧说明重放。 |
| C9 | ASCII/长度 | ✅ | 全203条拟写文本=18 PLATE+185 EOL，全部纯ASCII且各自≤500字符；source registry after文本与相应动作一致。 |
| C10 | 指针格式与THUMB | ✅ | 外表四条`.word fn+1`逐条等于ROM odd值，尾项为0；比较器literal080cc68c保留080cc5f5。内部五项由`mov pc,r0`消费，原even地址保持。 |
| C11 | 函数误名修正 | ✅ | 排序函数写RAM OAM缓冲、历史结果函数合并result1/2/3、输入函数驱动state0..4，均支持三项FUNC_RENAME；native入边数分别3/3/1。签名只作文档，不改ABI/body。 |
| C12 | R6 消费者及语义证据 | ✅ | 164槽均有file:line和high置信度；159literal的172条LDR由ROM独立解码，与native READ及提案逐项一致。66条高寄存器组指令独立解码一致。五个文本ID已从ROM remap及EN字符串直接验证；R8图已独立目视。 |
| C13 | 自动数据槽完整覆盖 | ✅ | 段内159个自动literal标签全部覆盖，164word无增漏；112个普通LAB分列。外表首DWORD标签由新Global USER表名接通，四个匿名内部项的元数据保持。 |

## 独立ref-scan与外表边界

| 候选地址 | raw命中源 | odd命中源 |
|---|---|---|
| 09e5abc8 | 080cc5b0 | 无 |
| 09e5abcc | 无 | 无 |
| 09e5abd0 | 无 | 无 |
| 09e5abd4 | 无 | 无 |
| 09e5abd8 | 无 | 无 |

逐候选使用 `ROM.count(pack('<I', address))` 与 `address|1`，并重新枚举命中位置，结果一致。消费者 `asm/17_duelfield_pack_frame.s:851` 取表基址，`:856`构造索引，`:858`加载callback，`:860`检测null，`:861`调用。表的ROM四项为080cc209/080cc229/080cc341/080cc355，尾项0；对应四个even Function DTO和prospective DEFAULT public ID均与冻结原生采集一致。

`asm/rom.s:2104` 原incbin为offset0x1e5abc8、size0x34。R7只替换前0x14，余项从0x1e5abdc继续0x20。独立扫描后继基址09e5abdc命中080d40e4/080d41e4，属于后续地址消费者；前驱16B已结构化。完整 `[09e5abb8,09e5ac00)` 72个逐字节native state均已绑定，carve外类型、符号、refs、注释、bytes和TMode必须保持。

## 关键语义与完整前态

- `asm/21_font_title_scene.s:1934` 的清零函数以byte_count工作，先除2再处理末字节；builder的0x2f5c为字节数。
- `asm/17_duelfield_pack_frame.s:991`、`:995`、`:999` 读取OAM缓冲指针，再按8B目的步长拷贝6B属性，支持 `sort_oam_entries_by_priority`。
- `asm/16_duelfield_zone.s:19092` 读取同一result-history数组和packed count；当前函数的三个banner caller传1/2/3，支持 `resolve_duel_result_from_history`。
- ROM remap表把logical ID0x246/247/24e/24f/251映射到master row447/448/455/456/458；EN原串分别与五个新常量含义一致。
- R8图两张25×14紫色横条面板同有右上手形箭头，large图底部滚动条可见。OBJ配色并列仅供核对，aux标签保留2×1/3×1结构含义。

独立比对164个word、47个target、182个primary计划、18个完整Function DTO和16个instruction EOL前态，均与完整Core精确相等。完整Core218个body的size/hash、1403word与ROM相等；Props27040条指令字节核对相等。完整2059条typed-pointer边与182处primary变化交叉后，仅有五个内部even跳表项；不存在既有DEFAULT typed primary的命名依赖。62个真实DEFAULT控制流种子保持Global普通LAB；四个未来odd DEFAULT另按已采public ID合同核对，不与既有派生名称混合。

## 状态: PASS

发现数为0，无修改清单。此结论批准冻结提案的语义与动作范围。Mode B的DRY、完整同Program回滚、唯一保存、保存后独立重采、精确source scope及byte-identical仍由Root执行验收，本review不将这些后续动作记为已完成。

## Reviewer Verdict: F17-Seg-1 = PASS
