# Refine Review: F18-Seg-5

日期：2026-11-29。独立 reviewer：/root/f17_seg3_reviewer。

## 状态: PASS

仅通过唯一第一阶段语义方案；finding_count=0。不授予模型执行、Program事务、保存、源码落地、构建或Git权限。

## 当前权威

- Firststage：`f18-seg5-semantic-firststage-final-v1.json`，6653B，SHA256 `08f7ba30c5432b7fbde30bbc80cec26ad1520a6e469edfbbc6ceb47c03c201c7`。
- Primitive：`f18-seg5-semantic-primitives-v1.json`，5205112B，SHA256 `5ec26a8935d1835fb660444f8cc406c87ab7f8c443663c12ac53061f54b5b692`。
- 唯一Before：`f18-seg5-full-before-final-v1.json`，SHA256 `2af297d5ff88ce64158c7143a97d78e2f255f9bc73bba2642aace67cc38ed16e`；Scope `3f7bfad6…`、Role `546a2195…`。采用已接受S4 saved Java5-v2，物理source315/DB15与新备份严格一致，不合成DTO。
- 正式proposal/slots/plates分别为FS.records[1..3]，已逐size/SHA核当前文件；原parts1与独立预审8487558b…保留。

## 核验 (C1-C13)

| # | 检查 | 结果 | 备注 |
|---|---|---|---|
| C1 | Rule1 地址序 | ✅ PASS | 活动进度已完成F18-Seg-4；本段[080d9a00,080da924)连续3876B、11完整Function。 |
| C2 | Rule2 数据块归宿 | ✅ PASS | 本段raw0；高寄存器.hword为既有真实指令编码，74项和44B对齐原字节保留。 |
| C3 | Rule3 独立ref-scan | ✅ PASS | 独立重扫全32MiB ROM：11入口偶值均0；10个Thumb值各唯一命中既有21回调表，D9C11两值均0。新增§5.1为0。 |
| C4 | R1 ROM值 | ✅ PASS | 全部81word逐一核小端值及完整typed before；41EQ/1REF_ADD/39REF_PRESERVE与已审word1精确一致。 |
| C5 | R1 常量复用 | ✅ PASS | 6个既有常量定义值及实际Equate/ref前态准确；FFE0专用于u16 X=-32，完整global及inc无拟用新名。新建数值常量仅1。 |
| C6 | R2 名称与身份 | ✅ PASS | 81源名和9新Fn名均小写语义名，90名字唯一且不与39149既有static名字碰撞；8目标USER身份保持。 |
| C7 | R3 按名引用 | ✅ PASS | D9AC8唯一新增DATA到既有pack_dp_balance_bg_map；39既有DATA引用完整保持，不增目标label或dtype。 |
| C8 | R5 现名闭包 | ✅ PASS | 9个owned误名修正、2个owned保名；14个PLATE及registry/doc使用批准现名；DC82C旧pack_080d9c38引用已消除。 |
| C9 | ASCII | ✅ PASS | 14PLATE+81EOL=95条ASCII，PLATE最大476字符；NF1修订条449字符。 |
| C10 | Thumb表表达式 | ✅ PASS | 既有116B全保；8个改名回调仅传播fn+1表达式及自动显示名，21pointer/NULL/相邻数据的ROM值、dtype、refs保持。 |
| C11 | 函数名与全体一致 | ✅ PASS | 11owned完整体与27direct及3context消费者已独读；9项改名准确区分初始化、fade、页滑动、选择刷新/聚焦和退出收拢。3外部仅必要R5订正。 |
| C12 | R6/R8 语义证据 | ✅ PASS | 已逐体/槽核消费者与file:line。NF1计时器条件449ASCII精确闭合；DP余额/2x9 map/30x16 overlay和两FFE0坐标方向均成立。 |
| C13 | 残留全覆盖 | ✅ PASS | 81个DEFAULT池槽全部覆盖；81新USER替换81旧DEFAULT。94普通LAB、74高寄存器单元、44B padding与无关段raw保持。 |

## NF1 已闭合

`D9AE8` 原PLATE把action-label priority的条件写成剩余entry数。实际 `asm/18_pack_card_info.s:7968` 的D9BF4载入偏移6，D9BF6对scene+6作`ldrsh`，D9BFA与1比较，D9BFC走有符号`ble`；D9C02调用标签renderer。该值是钳制后的fade counter。

正式PLATE使用下列449 ASCII全文，并与registry和文档同步：

```text
Tick pack-list entry fade-in. Decrement and clamp the signed counter to0..20; positive values update BLDALPHA, while zero installs final BG priorities/blend values and returns completion. Always set DISPCNT0x1d00, outline X from the selected slot and Y80, and draw outline/banners/action labels. Banner priority follows scene flag bit0; action-label priority is2 while the clamped fade counter is greater than1, otherwise1. No scene step is written.
```

Plate1→Plate2逐字段只有rows[1].plate_after及其长度变化；Function rename向量不变。Formal primitive的81word/完整before/消费者/EOL/目标与word1逐字段相同；9 Function rename、8既有odd ID和所有无动作向量与已审guards保持一致。

## 独立证据与保护

- 已独读11owned及3必要外部完整body，83 literal LDR均在实际Properties与显式角色内；关键条件、返回值、scene步写入与dispatcher后续自增区分。DOC_ONLY签名，不改原生ABI/参数/返回/调用约定/body/flow。
- 当前余额读取EWRAM02006c38，DBA64以D9A10传入的06000000写BG tile目的地；DBB80为2行×9个map halfword，行起点stride64；DC82C将0010001E解释为width30/height16。六语言logical138F原始字节均`445000`。10项继承图形资产ROM hash重核，沿用已接受R8图像，不新增图形名或截图声明。
- FFE0在DA078经DA040/DA060写出场targetX，在DA248经DA220/DA24C写入场startX。后续读signed坐标作插值；不作为mask命名。6个复用常量保持原有refs并只增加本段批准槽。
- 全ROM raw/Thumb扫描由reviewer自行运行；10个odd各唯一命中09E494B4/B8/BC/C8/CC/D0/C0/C4/D4/D8。D9C11无原始引用、无Main/Tiny观测和全局动态身份，不创建odd/PTR。8项批准自动名保持原DEFAULT ID/type/namespace/refs，无setter。当前81池槽在actualTiny中未发现额外data-offcut primary行。
- 全2273 typed边拓扑/type/operand/source/primary flags保持，观察投影仅23个源primary和8个odd目标名；source_primary=None的回调源不造PTR。新增D9AC8 DATA会增加既有目标incoming，不制造pointer datatype。
- 81新源USER的实际ID尚未分配；全局计数预期39230static/45233dynamic/84463total仅数量约束，不钉连续ID或max-ID。9个改名Function保旧USER ID，静态/动态namespace descendants均0。
- 七个LF角色保持532Fn/2708word/25472Main slots/178EQ/20789property slots/3213nullable/25473Tiny seeds。唯一Tiny额外seed为D8D4D；原Properties SEG4 wire与legacy F16 SEG6 Tiny wire保持。完整global_equates证明新常量缺名，不在旧segment_equates拼造None键。
- prior17四字段和已完成Seg1..4未批准元数据完整保护。R7既有116B无新carve/type；8个callback+1源表达式需后续SourcePlan逐字/逆向验证。旧425 pins和两CAMP历史alias另作源投影保护，本语义方案不把其当新增pin或新alias。
- 独立读取实际registry RENAMES AST：1983行且key唯一；11个REPLACE的before_index/旧tuple精确，3个APPEND按entry排序且key原本缺失，after共1986；3个nonFUN key和未批准行序保持。源布局、完整exporter AST、实际pin、正逆与资产/ROM验证属于后续SourcePlan及Root阶段，尚未执行。

## 修改清单

无未闭合项。NF1已在正式首次发布前修正；旧预审记录保持原finding，不覆写为PASS。

## Reviewer Verdict: F18-Seg-5 = PASS
