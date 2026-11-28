# Refine Review: F18-Seg-3

日期：2026-11-29。范围 `[080d7c88,080d8a88)`。本审查只评正式语义方案，不授权模型、Program 写入、保存、源码落地、构建或 Git。

唯一当前包为 `f18-seg3-semantic-firststage-final-v3.json`，SHA256 `74e3538c27a43d8bf68e44ca673c27eb8d761d5fb7565a952b7936a80992e150`；唯一原语为 `f18-seg3-semantic-primitives-v3.json`，SHA256 `855e565b662d0dfd5c59754c43467d3d5069f5afe79dc1c646a8cf5959aeb859`。前态绑定 Before3 / Scope3 / 实际 Main2、Properties1、Tiny2，及已关闭 TS1 的只读 scope 审查。

本轮仅复审 NF1 和新版绑定。原 NEEDS_FIX 文档原 bytes 已核对并保存在 `output/refine-run-20261128-f18/f18-seg3-mode-a-original-docs-v2/F18-Seg-3.review.md`，SHA256 `aac716545e9142b9013290d9c5b8a9057b0d16cead77d6a4782d5df062a35d59`；旧 receipt `f18-seg3-semantic-review-final-v1.json` 保持原样。此前已经独立完成的其它检查沿用。

## 核验（C1–C13）

| # | 检查 | 结果 | 证据与结论 |
|---|---|---|---|
| C1 | 顺序与段边界 | ✅ | 活动路线图前两段已完成；当前 3584B、18 个完整函数、87 word。必要外部三条 PLATE 为现名传播与消费者订正，不处理未来段 R2。 |
| C2 | 数据块归宿 | ✅ | 当前段 raw0。外部 `[09e49480,09e494a8)` 40B 正引用表整表 R7；前一 NULL DWORD、后一指针及剩余 incbin 均保护。 |
| C3 | 全 ROM 引用 | ✅ | 独立对 18 个函数入口、表内 20 个半字地址逐字节扫描 raw/THUMB1。表 base raw 唯一命中 `080d8d78`，odd0；内部无额外指针命中。不新增 §5.1。 |
| C4 | EQ 与 ROM 值 | ✅ | 全部 87 word 重读 ROM 小端值，并与完整实际前态逐字段比对。30 EQ / 12 ADD / 45 PRESERVE 精确。 |
| C5 | 常量复用 | ✅ | 独立解析 `constants/*.inc` 的 6755 定义，0 未解；9 个复用项值与领域一致。6 个新 numeric 同值别名逐项核对，卡 ID、显示上限、窗口掩码等领域不混用。 |
| C6 | 新名与碰撞 | ✅ | 92 个 primary 动作地址/新名唯一，符合命名正则。90 个源/目标均替换实际 DEFAULT；全部新名与 38928 个静态名无碰撞。动态公开 rows 不含 name，未冒称已按其名字扫描，实际 API 检查留给实施前态。 |
| C7 | 原生接通 | ✅ | 87 源 USER 标签与三个目标 USER 策略明确；12 段内新 DATA 加外源一条，共 13。45 个既有池 DATA 引用完整保留。外源 `080d8d78` 的 DEFAULT 名/ID/namespace 不更名。 |
| C8 | 现名与闭包 | ✅ | 新 PLATE/EOL 不含旧 FUN/DAT 引用；526 个完整函数的旧名扫描命中 D8A88、DC6BC 均纳入 21 条 PLATE。两个改名函数的传递 namespace 子符号数均为 0。 |
| C9 | ASCII | ✅ | 21 PLATE、87 word EOL、8 instruction EOL、1 external EOL，共 117 条 after 文本均为 ASCII，PLATE 长度不超过 500。 |
| C10 | carve 与 Thumb | ✅ | 独立将计划九条 `.word fn+1` 和 NULL 重编码，与 ROM 40B 全等。原始 incbin 锚与 `0x28+0x864=0x88c` 边界精确。 |
| C11 | 误名订正 | ✅ | D8704 是写输出的有重试上限抽样，不是原地 shuffle；D8804 使用真实 Saving 警告文本。两个 rename 均有完整体/调用证据；唯一 D8805 自动派生名保持旧 ID。 |
| C12 | 消费者与语义 | ✅ | 全部 18 个当前函数及三个外部函数已读。NF1 已在 D88A8 PLATE、registry after tuple 和文档中统一修为 sampled-card output write cursor；475 字符原文与清单建议逐字一致。 |
| C13 | 残留覆盖 | ✅ | 段内 87 自动数据槽全覆盖；97 普通 LAB、58 高寄存器操作、16 处共 32B 零对齐保持。无额外 R4、body、ABI、flow 或 type 改动，唯一新增 DWORD 是 `09e494a4` 的四字节 NULL。 |

## R1–R9 与实际观察保护

- R1/R2/R3：6 新 numeric、9 复用、2 地址 equate、1 ROM 结构标签分栏；90 个实际 DEFAULT ID 与原生前态、全局身份表一致。新 USER ID 尚未分配，实施必须使用实际 distinct/disjoint 映射，不假定连续。
- R4：空。全部函数体、native 签名、调用约定、参数存储、返回类型、TMode、flow 保持；文档签名只用于说明消费者。
- R5/R6：NF1 已窄修闭合。D853C 只消费 r0/r1，r2/r3 不是输入；STRH@D85D2 保留旧 bit3，D8602 再赋该位。D8704 第 1000 次重复后接受，不保证无放回。D8868 写 DISPCNT bit12。DC6BC 的 `bcs` 为 balance>=cost，13F3 确认返回1；不足 13F2、未选 13F4 返回0。各路径创建 30x16 文本，仅确认路径绘 OBJ YES/NO。
- R7：实际全部九条表边加后一边界，共十条 source/odd-target rows 与 typed edges 已观察。21 个 typed source-primary 更新向量与实际 Tiny 边逐项全等；目标变更边 0。D8805 自动名更新保持 ID，匿名 cell 不制造 PTR。NULL DWORD 仅四字节，拓扑不改。
- R8：六个 logical ID 的六语言原始 bytes、pointer cell 与 remap row 独立对 ROM 核验，保留 EN 尾空格。51 个 pack 记录及 rarity 编码计数重算相符。当前无新图形目标名，继承已验资源与 palette/renderer 语义，不宣称新截图。
- R9：当前只读实际 source305/DB15 与副本已核。实施阶段仍必须实际完整 POST、同 Program 强制回滚、唯一保存、独立后验、资产与整 ROM 逐字节验证；本语义审查不代替这些事实。

## 状态：PASS（0 项未闭合）

### NF1 — C12 / R5-R6 — 已闭合：D88A8 的 UI+704 是采样结果输出写游标

已归档版本2的错误片段：

```text
Store stream base/end/read pointers at UI+0x6fc/+0x700/+0x704 and clear UI+0x6fa.
```

独立代码证据：

- `asm/18_pack_card_info.s:5707`–`5711`，`080d8a54..080d8a5c`：将 stream end 写入 `scene+0x6f8`，即 UI+0x704，初始化后续输出地址。
- 同文件 `5782`–`5799`，`080d8ad4..080d8af8`：读取 UI+0x704 作为 `sample_pack_card_select_slots` 的输出地址，完成一次输出后加4写回。
- 同文件 `5831`–`5840`，`080d8b34..080d8b48`：再次读取同字段作为输出地址，随后按采样个数乘4推进。

已执行并独立核对的清单：

1. `primitive.plates[entry=080d88a8].plate_after` 已改为 stream base/end 与 sampled-card output write cursor；说明 UI+0x704 初值等于 end。
2. `primitive.source_registry_plan.rows[entry=080d88a8].after[2]` 与 canonical `F18-Seg-3.plates.md` 已同步同一文本。其它正确 word/EOL 保持。
3. 当前三份 executor 文档与旧 review 的原 bytes 均已归档并重核 hash。primitive2→3 除 schema/版本元数据外，仅上述两条 after 文本变化；完整 before、词/目标/名称/引用/type/body/ABI/counts 向量逐字段相等。proposal 仅派生最大 PLATE 长度 473→475，slots 原 bytes 不变。新版 firststage3、partial plates3、registry2 及 archive/delta 全部绑定正确。

当前完整 ASCII PLATE（475 字符）：

```text
Build a rarity-request stream in gVijaState for selected bits0..9 of records with nonzero selected count. Construct a ten-tier profile, perform100 unequal-index random swaps, and emit4-byte-stride entries containing packID low7, cards_per low4 and tier high4. Call set_card_flag_bit with the packID. Store stream base/end at UI+0x6fc/+0x700, initialize sampled-card output write cursor UI+0x704 to the end, and clear UI+0x6fa. Tick the overlay, set display step3 and return1.
```

## Reviewer Verdict: F18-Seg-3 = PASS
