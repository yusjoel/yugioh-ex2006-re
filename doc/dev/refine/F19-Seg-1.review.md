# Refine Review: F19-Seg-1

日期：2026-11-30。范围：`[080df368,080e02c8)`。当前唯一P1与FS1、实际FullBefore及完整七角色均已绑定；这份审查只准语义与纯模型生成。

## 核验（C1–C13）

| # | 检查 | 结果 | 独立证据与结论 |
|---|---|---|---|
| C1 | 地址序 | PASS | 路线首段[080df368,080e02c8)，3936B，25既有Function；未跳段。 |
| C2 | 原始块归宿 | PASS | 段内ROM_INCBIN/.byte均0；外部正引用R7表区184B明确carve；22项既有zero共44B按原结构KEEP。 |
| C3 | 完整引用扫描 | PASS | 自主对R7全部184个byte地址和44个zero byte作全ROM raw与THUMB_OR_1扫描；R7有真实消费者，不进section5.1。zero无命中且实际汇编direct-flow无入口。 |
| C4 | EQ与ROM值 | PASS | 全部76word逐项读ROM小端；29EQ均为新slot绑定，25unique名字，旧global对象与references保留后追加29。 |
| C5 | 现有常量复用 | PASS | 独立解析现有ELF及22份inc的6873定义：复用8个同语义常量，新17个；1F02旧名属于另一个BG2消费者，不拿它命名本段BG0控制。 |
| C6 | 名称与碰撞 | PASS | 76source+11target+25Function共112新名均合法、唯一，当前global完整目录无碰撞。 |
| C7 | 按名接通 | PASS | 21owned DATA加E0FE0外部DATA各有完整before/target wrapper；11新target按USER计划接通，其他26owned引用保持。 |
| C8 | PLATE现名 | PASS | 41变更PLATE无25旧名残留；DFC18既有正确PLATE完整KEEP；17外部仅PLATE，不改外段名称/ABI/body。 |
| C9 | ASCII | PASS | 41PLATE+77EOL均ASCII；新PLATE最长435字符；中文仅在文档。 |
| C10 | THUMB指针 | PASS | 30callback逐项验证真实Function入口+1等ROM，尾NULL为0；30个hword共60B值全等。Native dtype不变。 |
| C11 | 误名订正 | PASS | 25owned名称按password/UI消费者订正；首函数06010000明确OBJ；历史外部别名仅以精准PLATE说明，不扩本段R2范围。 |
| C12 | R6证据 | PASS | 逐体读25owned和17外部：u16 UI+4为index、FE70为u32 X5/Y1、tile行stride1024、312byte清零、8digit及OAM/调色板单位均核合。E0F08明确只清3halfword及cursor index。 |
| C13 | 完整覆盖 | PASS | 76/76数据自动名全覆盖；25模块独扫25DEF/63BL/26COMMENT（含FUN_/pack_别名）；3855冻结文本路径自主哈希重扫，221命中原样复现，无额外exporter/producer功能依赖。 |

## R1–R9与关键边界

R1：29EQ=17新global名字+8既有名字，25unique；按实际slot添加29绑定，保全部旧refs。R2/R3：87个新USER标签替换86DEFAULT、填1个真实无primary位置；11个旧odd DEFAULT只随Function改名更新name/qualified_name，同ID、无label setter，其余14个owned odd保持缺失。

R4：0。R5：25Fn改名，24owned PLATE重写、DFC18 PLATE原样、17外部PLATE-only；registry实际AST2097，11replace+31append至2128。FUN_*的历史回放行为不能取代现有非空PLATE的精确setter。

R6：实际asm/19各body和低地址callee已读；F2C1C低16位r2转发及consumed-bytecount由asm/20的真实包装链确认。E0FB8使用u16 UI+4乘4查固定callback表；FE70是原始X5/Y1的u32比较，不是encoded selection。预审F19-S1-PRE-R6-01在P1与proposal已修：E0F08只清UI+44的+0/+2/+10和UI+30首halfword，不清整条运动记录。

R7：只carve `[09e495f4,09e496ac)` 184B；原incbin尾部1632B继续保持。三个u16数组当前实际10个undefined2头、1个DWORD4头、19个DataAt缺失，全部Native结构不变。969A是独立既有DEFAULT/undefined2；966C保持无DWORD。raw值09E49634在08D153D4的额外命中保留事实，不据此制造Native引用/DTO。

CEBF3C资源组沿既有USER+GNU+literal DATA规则，保graphics/font大blob；CEBF78→CEDC1C的完整实际typed边只按批准source primary投影，child DWORD4/身份/引用核心保持。E1 CEBF64→CED65C完整KEEP。当前typed目录逐条自主重算：source-primary涉及11边、target-primary涉及11边，2589边拓扑/顺序不变；新增22DATA只增加对应incoming。Previous17/18各四字段完整KEEP。

R8：独立查看v2三PNG：数字0..9、蓝/青边框和ERROR、L/R箭头及底板。Return/YES/NO/DETAIL角色另由真实文本和VRAM消费者证明；不声称运行时完整屏幕或动画颜色。v1图像不作验收依据。

R9：语义阶段只核备份/全量对照/源逆向与整ROM校验的必要边界，未运行模型、Program、源码流水线、构建或保存。后续实际实现、完整模型独审、只读演练及保存门独立准入；这里不宣称这些已完成。

## 当前绑定

- P1：`e3c895b9d21a7997eebe8df611e56e00f018852ae2c190f0ca7c0fe72d973918`。
- FS1：`1c694aec870aba7ae1d3781144f60fad18a17fb1c13048fe5da0b134f07fe063`。
- proposal：`cd49259472febaac4414fff872c5f6f20d1496093ae4ad0f254848dd971914ac`。
- FullBefore：`79110d7c78f4ae874d3857ab6bb7a2cc89e4b7c1b5ea22ebefb1955add656577`。
- Scope独审：`d7dabcd0f27dc669790b79ac90be182bc9109df0d1cac58f541de17bccdd303c`。
- 自主P检查/全span引用扫描：`f19-seg1-primitive-independent-static-checks-v3.json`；3855路径复核：`f19-seg1-R5-broad-independent-v1.json`。

## 状态：PASS

finding_count=0。semantic_pass=True；model_generation_authorized=True仅指当前P1/FS1/实际Before的纯模型生成。Root须先按本RUN文本的精确字节安装canonical review，再绑定实际record；不得用普通POST反向构造expected。

persistent_apply_authorized=False，source_execution_authorized=False，final_phase1_pass=False。当前无实现、源码、保存或提交准入。历史backlog1及R5-F18-PASSWORD-ENTRY-DDDD4-01保持OPEN，既有失败和预审NEEDS_FIX记录不改。

## Reviewer Verdict: F19-Seg-1 = PASS
