# 函数和数据细化计划 · `asm/19_pack_eligibility_anim.s`

> 建档: 2026-11-30。范围 `[0x080df368,0x080e90a0)`，40248字节。前置F18完成提交 `2b96ad0093be34f33710a05b7ad93d706bdebf47`。主序19/25模块已完成，本模块1/10段；F19-Seg-1已完成保存、ROM逐字节验证与验收，下一段F19-Seg-2。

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

## 三、进度

当前1/10。F19-Seg-1 `[0x080df368,0x080e02c8)` 已完成；76个源数据自动名清零。模块剩余1187个(DAT914/DWORD141/PTR132)、169个Function/1538word、6raw2546B。下一任务F19-Seg-2 `[0x080e02c8,0x080e1310)`，4168B、23个既有Function、154word/106数据auto、raw0。

## 四、完成记录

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
| F19-Seg-2 | `0x080e02c8..0x080e1310` | 4168 | 23 | 154 | 106 | 0/0 | 未开始 |
| F19-Seg-3 | `0x080e1310..0x080e2224` | 3860 | 11 | 206 | 155 | 0/0 | 未开始 |
| F19-Seg-4 | `0x080e2224..0x080e3258` | 4148 | 4 | 84 | 76 | 5/2518 | 未开始 |
| F19-Seg-5 | `0x080e3258..0x080e3ee8` | 3216 | 9 | 197 | 137 | 0/0 | 未开始 |
| F19-Seg-6 | `0x080e3ee8..0x080e51d8` | 4848 | 25 | 219 | 218 | 0/0 | 未开始 |
| F19-Seg-7 | `0x080e51d8..0x080e61c0` | 4072 | 30 | 162 | 162 | 0/0 | 未开始 |
| F19-Seg-8 | `0x080e61c0..0x080e7188` | 4040 | 11 | 187 | 187 | 0/0 | 未开始 |
| F19-Seg-9 | `0x080e7188..0x080e7e0c` | 3204 | 13 | 101 | 83 | 0/0 | 未开始 |
| F19-Seg-10 | `0x080e7e0c..0x080e90a0` | 4756 | 18 | 152 | 63 | 1/28 | 未开始 |

### 5.1 未引用数据登记

本模块新增0项。六块原始区尚未分类，不能在此提前登记。

| 段 | 范围 | 大小 | 完整引用/消费者证据 | 处理 |
|---|---|---:|---|---|

### 5.2 原始区清单(尚未分类)

| 所属段 | 范围(右端不含) | 字节 | 当前状态 |
|---|---|---:|---|
| F19-Seg-4 | `0x080e2828..0x080e2858` | 48 | 未分类，所属段处理 |
| F19-Seg-4 | `0x080e2870..0x080e2c34` | 964 | 未分类，所属段处理 |
| F19-Seg-4 | `0x080e2c60..0x080e2cb4` | 84 | 未分类，所属段处理 |
| F19-Seg-4 | `0x080e2cc0..0x080e3238` | 1400 | 未分类，所属段处理 |
| F19-Seg-4 | `0x080e3242..0x080e3258` | 22 | 未分类，所属段处理 |
| F19-Seg-10 | `0x080e84e4..0x080e8500` | 28 | 未分类，所属段处理 |

## 六、继承保护与历史任务

- Previous17与Previous18的segment/extra_units/module_symbols/module_comments四字段完整继承；当前Bootstrap不是Seg-1最终七角色Scope。
- 源码投影483个numeric pin、79个ANALYSIS、历史CAMP2与新增继承OPP1分别登记；117个manual word和32个halfword完整保护。
- E1: `09cebf64`既有pointer类型、原值至`09ced65c`、完整source/target symbol与reference字段独立保护，不把缺失Tiny边称作已观测。
- 闭合数据库全15文件逐路径/大小/哈希完全保持；打开时两个明确role的presave文件须完整观测，不忽略任意`.ps`。物理文件清单按路径字符串统一排序，语义DTO数组保留原严格顺序。
- 历史positive-reference backlog仍1。`R5-F18-PASSWORD-ENTRY-DDDD4-01`保持OPEN，独立于该计数，本段不回改旧段；全主序后另行复核。
- Seg-1已据真实OBJ消费者订正首函数旧PLATE的`06010000 BG VRAM`措辞；DFC18 PLATE完整保持，E0604按当前消费者精确订正。

## 七、下一步

提交F19-Seg-1后继续F19-Seg-2，先冻结新的源码/闭合15文件备份，再按executor→reviewer→fixer及完整保存/源码/ROM门推进。R7新增31word/30halfword作为继承保护；未来所属Function改名须批准有限token投影，不能提前改后续段名字。
