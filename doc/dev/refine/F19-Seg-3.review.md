# Refine Review: F19-Seg-3

日期：2026-11-30。范围 `[0x080e1310,0x080e2224)`，3860B。

## 状态：PASS

本审查只批准当前完整提案进入纯模型生成。未批准 Native 试验、持久化、源码执行、构建或提交。模型、真实回滚、一次保存、新进程、独立 Java 和 Source/ROM 门仍须分别完成。

## 核验 C1-C13

| # | 检查 | 结果 | 独立证据与结论 |
|---|---|---|---|
| C1 | 地址序 | PASS | 活动路线图已完成 Seg-2，本段边界与 11 个既有 Function 一致，未跳段或回改历史 backlog。 |
| C2 | 数据块归宿 | PASS | 段内 206 条 `.word`、15 片 `.zero`；无 ROM_INCBIN、`.incbin` 或 `.byte`。无 R4、新 carve 或新 §5.1 动作。 |
| C3 | 独立引用扫描 | PASS | 对 15 片已结构化 padding 的全部 30 个 byte 地址重新扫描完整 32MiB ROM：raw 与 THUMB_OR_1 均 0。25 模块实际注释机器字节与 ROM 一致；104813 个直接 branch/BL/ADR/LDR-literal 目标无 padding 入点。保留四片原 TMode1，不对 padding 改类型或上下文。 |
| C4 | ROM 值与前态 | PASS | 全部 206 个 ROM 小端 word、before/original_before/effective_before 与实际 Native 完整 DTO 相等；40 个目标使用当前完整 927-wrapper。53 EQ 的值均与 ROM 相等，且 53 槽原 equate 引用为空。 |
| C5 | 常量复用 | PASS | 自主求值全部 6913 GNU 定义并重建全部同值集合。21 数值名分列 11 new/10 reuse；同值异域有实际消费者依据。页面 mask 用 gPrng+0x200，旧 NAME_INPUT_PAGE_STATE_CLEAR 用 +0x204；列表 mask 用 gMenuState+0x2A，旧 NAME_INPUT_MODE_CLEAR 用另一结构字段；packed text attributes 不复用 draw-decimal 参数或字体状态偏移名。PACK_UNLOCK_COUNTER_EWRAM_OFF 复用相同 EWRAM+6E34 保存字段，不改旧定义。 |
| C6 | 名称与碰撞 | PASS | 155 源加 40 目标共 195 个 USER 名满足格式，完整 84620 named 目录无碰撞。167 个真实 DEFAULT 为原有 dynamic 身份；28 个目标有 primaryNone/symbols[]/count0 的真实 EMPTY 前态。8 个新 Function 名无碰撞。 |
| C7 | 按名接通 | PASS | 73 ADD 均以实际空出引用袋为前态，只追加批准的 USER DATA/op0；80 PRESERVE 保留原引用 core。40 目标新增 GNU 地址名和 USER primary，Native dtype 保持。源 primary 与引用追加分别建模，不把源符号变更误称整槽 KEEP。 |
| C8 | 现名与传播 | PASS | 全 25 模块重扫旧语义名及 FUN aliases，精确 31 行：8 definition、10 BL、13 comment；所有 caller/comment owner 完整观测。7 个外部 PLATE 是必要 R5 文本订正，不批准外部 Function 改名。producer 与 generated consumer 的两个映射各改两 token，保留 callback `+1`。 |
| C9 | ASCII | PASS | 18 PLATE 与 206 EOL 共 224 个拟写注释全 ASCII；PLATE 最长 437。旧文本的 CJK/编码损坏仅作前态，不回写。 |
| C10 | 指针与 case | PASS | 3 个 base literal 与 51 个 case 为 current Source-only54；case 源 3 ANALYSIS/48 anonymous，even MOV-PC 值、类型、引用袋保持。2 个既有 odd DEFAULT 随 Function 名被动显示更新且 ID 不变；其余 6 个缺失 odd 不创建。菜单两 word 仍为 080E1A51/080E1391。 |
| C11 | 函数误名 | PASS | 8 个改名分别依据 local index、逐帧 tick、indexed bitmap/palette、共享资源、OBJ 文本与 Survival Duel 实际行为；原 11 Function 的 body、ABI、参数、return、signature source、上下文不改。prototype 只投影批准的 name token。 |
| C12 | 消费者语义 | PASS | 独立核对 170 个直接消费者 file:line/PC；51 case 通过三张实际 MOV-PC 表与目的指令验证。函数部分复用独立逐 body 预审：signed strict thresholds、字节复制长度、packed tile width/height 与 text attributes 分栏。E1F00 不保证所有字符串 fit；E2224 明确五行结果与 unsigned clamp/两阶段格式化。四张 PNG 为静态资源视图，不声称运行时合成屏幕。 |
| C13 | 全量闭包 | PASS | 段内 155 个 DAT/DWORD/PTR/UNK 源定义全部被覆盖。全 84620 named 目录对 12 个目标旧名和 8 个 Function 旧名扫描，额外 PTR/内部身份依赖 0，仅批准两 odd 同 ID 显示变化。2603 typed 拓扑保持：16 源 primary 元信息投影、0 目标 primary 影响；新增 incoming 恰 73。 |

## R1-R9

R1 常量/复用、R2 名称、R3 DATA 接通、R4 无新增反汇编、R5 现名传播、R6 消费者、R7 既有类型/Source-only 边界、R8 静态目视、R9 备份和后续 byte-identical 门禁均通过本阶段审查。R9 不表示尚未执行的保存、源码或构建已经成功。

## 全量动作与保护

- `206 = 53 EQ + 73 REF_ADD + 80 REF_PRESERVE`；155 源 USER 与 40 目标 USER 共 195，分列 167 DEFAULT 替换和 28 EMPTY 填充。
- 8 Function rename，11 owned PLATE 加 7 必要 external R5 PLATE，共 18；206 EOL。新 Function、Native 类型、R4、新 DEFAULT、§5.1 均 0。
- 完整当前 Before：730 显式 Function，working F/FA 去重 735；4588 word、51946 slot、927 target、72488 Properties、75128 Tiny row。closure seed 为实际 51869，不得套用 seed=slot+1。
- 全局拟态为 84648 = 40163 static + 44485 dynamic，Function 5415。195 个新 USER ID 必须由实际 getter 晚绑定；与完整旧 84620 IDs 不交，禁止序列、连续或 after-max 假设。
- Previous17/18、E1、旧 148 manual word/62 halfword、489 pins、129 ANALYSIS、CAMP2/OPP1、621 normalization rows、283 finite gaps、2 blank joins 保持原完整权威。current Source-only54 不混入旧 129 项。

## Source 传播边界

自主重扫 37934 条 annotated WORD 并逐值核对 ROM；211 个影响值匹配 57 行，42 在段内、15 在段外。域外 15 行只有 Source 候选：10 个原完整观测加 5 个新增实际 source-only getter。五个新增源均 `/dword`4B、DEFAULT DWORD primary、出引用空；不因目标 USER 自动承诺源码改为按名表达式，必须等原 formatter AST 实证。

Registry 独立 AST 检查原 2134 行，精确 3 replace/15 append 后 2149；18 个 after tuple 的 PLATE 与正式提案逐字一致。

菜单 producer `export_main_menu.py` 与 ignored generated `data/main-menu.s` 各两个批准 token 做完整正逆。不可变 baseline353 保留；未来 phase357 为 353+canonical3+现有 generated consumer1。资产 18200 中仅 `data/main-menu.s` 允许完整已批准 after 的 size/hash 投影，其他 18199 项 wholeKEEP；禁止 force-add generated 文件。原 ROM callback 值和 `+1` 均保持。

## 已闭合预审项

`PRE-R6-E1F00-FONT-01` 已在当前 functions-v3 保留 narrower-font fallback 精度；`PRE-R5-E2224-01` 已改为五行 Survival Duel 结果、unsigned clamp99999999 与 u16(+24A) 两阶段格式化。正式 P1 的完整 Function/PLATE 数组与已复核 v3 逐字段相同。

## 绑定与独立产物

- Primitive `07c04858dc82468062634e311d07032ee39a3683d40734680000fe5f06b54fc8`。
- Firststage `cd5de3e6e073b34bc94cf275a11c29787fa2912a4228629aa1ace7066f6871d0`。
- Proposal `33b425e7d764b038e45116906654efdf6a4dbc15c0ef7c354cd8dc34e14054c7`。
- Before `b9696d881442a83dcfad59e5717c14db0eacab64341b65ca481086673596e2a0`；Scope review `800ab91d7be2975279fb787747ee76cb5ac25730d6250c5c1a47fb2aff0b2464`。
- reviewer 自有全量结果 `f19-seg3-semantic-independent-v6-result.json`，SHA256 `80a1998f90e4e85f4e4e42b322415e1e35dcf5e3b55105a1475a36be465daa87`。
- reviewer 自有 Source 闭包结果 `f19-seg3-semantic-source-closure-v3-result.json`，SHA256 `fbdb240fc27940e51664f0810414e681790cc3fbbb529d026431b9ee32776ca9`。

reviewer 未执行 Root helper/model/formatter/Program/JVM/build/Source/Git，仅运行自身只读比较与 refscan。此文本位于 RUN，canonical review 尚待 Root 按完整字节安装。

## 修改清单

无。

## Reviewer Verdict: F19-Seg-3 = PASS
