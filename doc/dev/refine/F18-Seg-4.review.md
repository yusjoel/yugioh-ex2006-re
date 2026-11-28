# Refine Review: F18-Seg-4

日期：2026-11-29。范围 `[080d8a88,080d9a00)`。本审查只评正式语义方案，不授权模型、Program 写入、保存、源码落地、构建或 Git。

唯一当前 firststage3 SHA256 `50e755e65c452b310ccd291e933e29108e3bc477f0f771a5421efbf69ae9be3f`；primitive3 SHA256 `8c4fe07ff7807c4ae813a466bdd5a16c1e1bffe641679c3011d5c4a4235e0204`。前态保持 RootBefore `3454f2386b0456fc66338f120c2ca1322b5bbf50f4f67d0590d7c702a5572f5c` / actual queryScope2；metadataScope4仅增加必要DC1B8 PLATE。

本轮复用已完成的全量独立核验，仅复审NF1..NF6及新版绑定。原NEEDS_FIX review原文已归档至 `output/refine-run-20261128-f18/f18-seg4-mode-a-archive-v1/F18-Seg-4.review.md`，SHA256 `1b733fd1e90138ccbf0011c3d4bc0f68d061d29db0374d9463c993ee95aa7ee1`；旧正式receipt及supplemental receipt保持原样。

## 核验（C1–C13）

| # | 检查 | 结果 | 证据与结论 |
|---|---|---|---|
| C1 | 顺序与边界 | ✅ | 路线图 Seg-3 已验收，当前 [080d8a88,080d9a00)，3960B/31完整函数。必要外部 R5/R7 不实施未来 R2。 |
| C2 | 数据归宿 | ✅ | 本段 raw0；外部 R7 完整116B =88B回调表+6B tileID+2B对齐+20B timing，余 incbin 边界明确。 |
| C3 | 全ROM ref-scan | ✅ | 独立逐字节 raw/THUMB1 扫描三表基址、所有21callback及13rename入口。A8→DAE70、500→D95B0/D97F4、508→D95AC；无 §5.1。 |
| C4 | ROM/EQ值 | ✅ | 118当前+2外源共120 word 小端值与实际完整before逐字段相等；119真实literal LDR全部接通，45EQ/44ADD/29KEEP。 |
| C5 | 常量复用 | ✅ | 独立递归求值6763个 constants定义，0未解；20新numeric所有同值alias集合与实际源码相符，13既有numeric领域和值一致。06001180复用已有GNU上名、native中性下名，SourcePlan须实证alias-equivalent。 |
| C6 | 新名/namespace | ✅ | 144 primary动作新名唯一且合正则；39018静态名无碰撞。13Function传递namespace子符号为0；45444动态行仅按身份核，不声称含name。 |
| C7 | 接通/保护 | ✅ | 118source+13target USER；46新DATA含2外源，29池DATA保持。DAE70/DB488原DEFAULT ID/name/namespace保留。新ID需实际distinct/disjoint绑定。 |
| C8 | 现名闭包 | ✅ | 独立532Fn扫描14处旧名PLATE全部纳48目录；旧名EOL命中0。新168文本无旧FUN/DAT/DWORD及13旧名引用。 |
| C9 | ASCII | ✅ | 48PLATE+120data EOL全部ASCII，最大469字符。 |
| C10 | carve/Thumb | ✅ | 21条fn+1及NULL、3tileID、5timing逐项重编码与116B ROM全等。仅FC新增DWORD4；500/508既有dtype/21pointer/后51C边界保持。 |
| C11 | 误名 | ✅ | 13当前rename按完整体/调用链核；单32x64 vertical8bpp banner、OBJ数量digits、NEWbadge/arrow、X坐标及初始化角色明确。外部仅必要PLATE订正。 |
| C12 | 消费者/全路径事实 | ✅ | NF1..NF6完整建议逐字落实于当前PLATE/registry/docs；新增DC1B8完整before在原实际532Fn内，仅R5单位订正。 |
| C13 | 残留覆盖 | ✅ | 118自动池槽全部覆盖，普通LAB94/高寄存器70/零对齐36B保持。无R4/body/ABI/flow改动。 |

## R1–R9 与观察保护

R1/R2/R3：20新numeric、13复用、9地址equate及3结构ROM标签分栏。131新USER替换130DEFAULT并增加1EMPTY；144primary包括13个既有Function改名。所有新ID尚未分配，后续必须按实际distinct/disjoint映射核验。06001180 native `vram_bg_tile_base_01180` 与既有GNU `CAMPAIGN_VRAM_BG_TILE_BASE_F` 的两个准确槽采用显式alias-equivalent政策；实际exporter AST及源表达式留SourcePlan独立审，不以nativeExact或新pin代替。

R4为空，全部native signature/return/parameter storage/calling convention/stack/body/flow/TMode不改。R5/R6见已闭合六项。48PLATE=31owned+17必要外部；DC1B8在原实际532Fn中已完整观察，不需重采。metadataScope3→4只增加该必要PLATE和目录计数，原三query产品及全部角色数组保持。

R7：116B完整carve。21pointer及DEFAULT odd DATA保持，NULL仅09e494fc..ff新增DWORD4；500/dword4和508/undefined2及后51C指针保持。2273 typed edges拓扑不改、7source-primary更新和1odd元数据投影明确。D8D4D/D9695自动名更新保持旧ID，匿名cell不制造PTR。source01原USER19130/既有equate/PC26748及旧17四字段完整保护。

R8：两PNG已独立view，确认R肩键三帧、NEW32x16、分页箭头16x16。10资源SHA、LZ77独立解压832/1280B、六logical×六语言raw bytes/指针/映射已对ROM验证。本轮R8v2→3仅明确Exchange→350/Return→390文字顺序，图像、原始字节与其它证据逐字段不变。

R9：实际回滚、唯一保存、后验、资产及整ROM逐字节验证属于后续Root阶段，本语义PASS不宣称这些事实。

## 六项修订闭合

P1→P3及P2→P3独立逐字段检查：所有未授权顶层向量保持；已有PLATE除指定after及长度外完全相等，registry已有行除指定after[2]外完全相等。仅DC1B8新增完整before/PLATE/APPEND，其余words/targets/names/FUNC_RENAME/ref/type/body/ABI/counts无漂移。派生48PLATE、168comments、13replace+35sortedappend、1948→1983；DC1B8仅追加一次，slots原字节保持。

### NF1 — C12 / R5-R6 — 080d9500 — 已闭合

当前PLATE、registry after和canonical plates与正式建议逐字一致。

```text
Draw the R-button and localized Detail hint. Insert r0<<10 directly into each attr2; no priority clamp is performed here. Advance the scene timer through five(frame,boundary) records, select one of three16x16 R-button frames, and reset at90. Emit its OAM at(144,112),palette10, followed by three text segments at X160/192/224,Y112 using OBJ palette15. r0 is not a slot or direction index.
```

### NF2 — C12 / R5-R6 — 080da46c — 已闭合

当前PLATE、registry after和canonical plates与正式建议逐字一致。

```text
Animate selected-pack focus. Move nonselected entries240 pixels outward over five-frame interpolations. For positive scene countdown t, set the selected banner affine coefficient to128+trunc(128*t/10) and update BLDALPHA. Configure BG priorities/blending at setup and completion. On negative countdown, finish bookkeeping, clear flags, save absolute selection and set display step19. Draw action labels at priority2 and banners at priority3; return the completion flag.
```

### NF3 — C12 / R5-R6 — 080db448 — 已闭合

当前PLATE、registry after和canonical plates与正式建议逐字一致。

```text
Dispatch the pack-shop scene selected by pack_ui_state+0x0c: states0/1/2/3 choose their current handlers, with state2 using tick_pack_card_reveal_step. If the chosen handler returns nonzero, copy the requested next scene into the active scene field, set next-scene4 and reset its step to0. Return1 exactly when the resulting active scene is4, including input4 with no handler; return0 for every other resulting active scene.
```

### NF4 — C12 / R5-R6 — 080d9a00 — 已闭合

当前PLATE、registry after和canonical plates与正式建议逐字一致。

```text
Prepare the pack-list detail display and return1. Refresh normal slot positions and draw-counter tiles; clear and refill the name, cached price, cached owned percentage and Total DP BG rows for the selected slot. Set priorities BG3=0,BG0=1,BG1=2,BG2=2, blending and the20-frame scene timer. If scene flag bit0 is set, also draw visible banners at priority0. These text destinations are BG memory.
```

### NF5 — C12 / R5-R6 — 080d91e0 — 已闭合

当前PLATE、registry after和canonical plates与正式建议逐字一致。

```text
Render the localized Exchange action-label tiles at OBJ tile index0x350 and Return at0x390, using palette bank11. The arguments are tile indices multiplied by32 inside the respective text loaders, not byte addresses or BG map indices.
```

### NF6 — C12 / R5-R6 — 080dc1b8 — 已闭合

当前PLATE、registry after和canonical plates与正式建议逐字一致。

```text
Write two rows of13 tile-map halfwords to r0. Start at tile index r1, increment after each halfword, and OR(r2&15)<<12 into each value. Each destination row starts64 bytes after the previous row:26 bytes written plus38 skipped. Current render_pack_list_cached_owned_percentage_bg_row supplies BG map0x0600e09e, tile0x8c and palette15. This leaf does not choose an OBJ-specific destination.
```

NF6 的 DC1B8 完整46B与DC058逐字节相同；D90DA当前实参为BG map0600E09E、tile8C、bank15。仅订正PLATE，原生函数名、ABI、body与引用不变。

## 状态：PASS（0 项未闭合）

## Reviewer Verdict: F18-Seg-4 = PASS
