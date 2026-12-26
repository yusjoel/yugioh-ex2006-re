# 函数和数据细化计划 · `asm/18_pack_card_info.s`

> 建档, 2026-11-28. 范围 `[0x080d5e84,0x080df368)`, 共38116字节. 前置F17完成提交 `3ec8d71c4c008cff358b2053f4139f1c50fd0572`. Seg-1至Seg-10已验收, 当前10/10段. 主序已完成19/25模块, 历史正引用补漏仍1项; 历史R5-F18-PASSWORD-ENTRY-DDDD4-01仍OPEN, 独立于历史正引用backlog1, 本段不回改Seg-9历史函数名. 当前模块完成提交后续接19_pack_eligibility_anim, 不push.

## 一、规则

按 `doc/dev/methodology/refine-loop.md` 严格地址序逐段推进. 正引用原始块必须按消费者证据反汇编或carve; 全ROM raw与THUMB+1均为0并完成块内入口/直接入口/动态基址检查后才可登记§5.1. Ghidra新增PLATE/EOL一律ASCII, PLATE最多500字符. 每段独立复核、实际回滚、保存后核验、资产和整ROM逐字节验证后单独提交, 随后继续下一段, 不push.

## 二、验收流程

每段执行 executor -> reviewer -> fixer. Root独占Program/JVM/写入/保存/源码落地/构建/Git. 先备份源码和数据库, 再采集真实只读前态与完整影响闭包, 冻结唯一原语和SourcePlan. 通过独立模型、实际完整POST与同Program回滚后仅保存一次, 用新进程和独立Java采集器核保存后态. 全范围重导、mode注入、实际native渲染pins、模块拆分、精确源码差异、49项资产和整ROM byte-identical通过后更新活动文档与总进度, 每段提交一次.

## 三、当前进度

Seg-1至Seg-10均已完成独立语义/模型/SourcePlan复核、实际完整POST与同Program回滚、唯一保存及保存后独立核验, 已验收10/10段. Seg-10原2368B已分类为2070B代码/70个DWORD共280B池/九片18B零引用padding; 无新增Function或body/ABI改动. 模块实测221原生Function/221源码声明/1061word, sourceauto0(DAT0/DWORD0/PTR0/UNK0)/native0, 显式raw1块/72B. §5.1累计14片122B, 本模块原正引用raw未分类余量0. 主序19/25/backlog1; 历史R5-F18-PASSWORD-ENTRY-DDDD4-01仍OPEN, 独立于历史正引用backlog1, 本段不回改Seg-9历史函数名. 验收收据output/refine-run-20261128-f18/f18-seg10-source-pipeline-v1-final.json SHA256 361941c496b4b77649dc11e93cf22516a8e146c589df5a58a0dfb795e4e6cc6c.

本模块保存后DEFAULT自动名形态与源码定义计数分别来自实际module_symbols和生产ASM: native0, source0. Seg-10 R4实际新增140个dynamic DEFAULT(70DWORD/69LAB/1SUB), 旧7个同ID显示名按完整三树核验; 普通动作120USER(114有效DEFAULT+6EMPTY)、5Fnrename、8PLATE/105EOL、35EQ/60DATA新增/10既有引用保持. SUB_080df2b8仅既有Function内部Label, 无新Function; 不创建既有5Function的phantom odd. 九处padding完整Main/Tiny与所有原始字节保持, 独立E1在各要求阶段及保存后实际核验.

此前F17为跨模块改名完成过必要PLATE订正及完整Function保护, 这些保护不等于所属段已完成R2. 外部88B `pack_card_display_step_callbacks` 已在F17-Seg-10结构化; 后15项F18回调仍按本文件地址序进入各段, 不重复carve且不跳过所属段细化.

## 四、工作记录

### 4.00 建档与完整测绘(2026-11-28)

新RUN为 `output/refine-run-20261128-f18`. Root已建立source294与DB15当前备份, 独立保护原有LF3及duplicate4; 活动文档由Root建档后下一Seg前态将采用source295. 当前bootstrap只读, Program/JVM执行由Root完成.

Root fresh Main覆盖222个完整Function(本模块220加前后邻接2)、990word、3801state、171target和模块38116个逐字节状态. 全222个body ROM hash、220个CSV名称/长度、2574个raw逐字节状态、source294及DB15当前/备份一致通过独立核验. 原生门禁 `root-f18-bootstrap-native-final-v1.json` SHA256 `bdfc3efafaf51d205d79cdd55f7944e75d167529341ccf58f530a152b026b4c3`.

十段以等距字节目标附近的Function入口为边界, 排除raw内部切点, 再逐个核对全部220个Function的每个body range均完整落在所属段内; 不切任何Function、源码单元或raw块. 特别保护DDDF0的38B `[0x080dddf0,0x080dde16)` 和DDE1C的152B `[0x080dde1c,0x080ddeb4)`, 后者跨越raw112B尾DDE54但完整留在Seg-9.

原始块全1287个半字候选入口的raw/THUMB+1已做全ROM每字节偏移扫描. 此处只登记扫描事实, 不在bootstrap创建§5.1条目或给原始块预设datatype. 后续各所属段补齐R6消费者与完整实际状态后分类处理.

### 4.01 F18-Seg-1 验收(2026-11-28)

范围 `[0x080d5e84,0x080d6d30)`, 3756B、13Function和100word. 完成44EQ/7REF_ADD/49REF_PRESERVE, 100源槽和4RAM目标共104新USER, 104个DEFAULT替换; 3函数订正为show_pack_all_opened_dialog、tick_pack_card_alpha_crossfade、init_pack_card_overview_return_scroll. 13PLATE、100word EOL和6instruction EOL共119条ASCII注释完成. 全部body/ABI/datatype/flow、65普通LAB、100高寄存器指令和24B零对齐保持, 无R4/新type/carve.

两种6FC基址分别是pack_ui_state描述符指针和pack_scene_state揭示counter, 逐槽明确; D6CE2实际写BLDY, 不沿用旧BLDALPHA说明. NEW count0路径仅更新palette, 不称发badge OAM; D6774初始化targetXY=(20,80)/8frames, 不推进索引. 既有88B回调表仅E49400/E49410两项fn+1名字投影, 21pointer/DEFAULT odd DATA与NULLDWORD保持. 两个odd默认符号原ID保持, 不制造PTR源符号.

完整语义、SourcePlan和模型独立复核通过后, 实际完整POST、同Program强制回滚、唯一保存、新进程及独立Java三树后验通过: 522Fn/2580word/24781 Main slots/384target, Properties55157, Tiny41174行/2221typed边/21100incoming. 旧17现场segment/extra_units/module_symbols/module_comments四字段精确保持. 全局static38821、dynamic45640、总84461, 104个新USER ID以distinct/disjoint实际映射核验, 不假定连续分配. 保存后门禁SHA256 `f288a18a02c1b38ddd8d6e53ef9d4d9b98f6231a7c3b07233b2bd67603fab5c6`, 全局ID门禁SHA256 `b51e2e6767c3db9abfc1bc5b7ac7c6e51c3a9cd67e347e1ef57c370399ce2ab4`.

100管理表达式全部native exact, 新fallback0; 实际380pins按原tuple和顺序完整保持. 新GNU12个(card_info7/gba_mem5), gba_io与rom_data完整保留. Registry完整AST为10REPLACE+3地址序APPEND, 1914->1917; 两CSV各3name cell和TXT3行同步, 无body length变化. 精确9source路径、三ASM正逆、LF3及duplicate4保护通过.

49/49资产导出、构建及33554432B整ROM逐字节相等, SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`; 源码门禁SHA256 `599d1e490add06dd2ed41e1de6774d563b872313466bc9b0a75ae4b5b50a141f`. F18完成1/10, 220Fn/990word保持, 源码auto810/原生auto817, raw5/2574B仍未分类, §5.1新增0. 本段单独提交后继续F18-Seg-2 `[0x080d6d30,0x080d7c88)`, 不push.

### 4.02 F18-Seg-2 验收(2026-11-29)

范围 `[0x080d6d30,0x080d7c88)`, 3928B、20Function和102word. 完成31EQ/21REF_ADD/50REF_PRESERVE, 外部080d8530另增1条DATA引用. 102源槽、4VRAM目标和1外部ROM表共107新USER, 106个DEFAULT替换和1个EMPTY建标; 5函数订正为get_pack_info_control_outline_x、render_pack_info_total_dp_bg_text、fill_pack_info_total_dp_bg_map、render_pack_info_exchange_return_labels_oam、init_pack_card_info_overlay_and_selection_cache. 36PLATE、102word EOL、12instruction EOL和1external data EOL共151条ASCII注释完成. 全部body/ABI、37高寄存器指令、75普通LAB和36B零对齐保持, 无R4或body变化.

外部72B `pack_card_info_step_callbacks` 整表成为17项fn+1和NULL. 保留17个既有pointer/DEFAULT odd DATA与后续边界, 仅NULL@09e4947c新建4B DWORD; 源080d8530保留DEFAULT名与ID, 只连接DATA/EOL和表达式, 留后续所属段R2. 080d72f9唯一odd派生显示名保持原ID, 其余匿名cell不制造PTR符号. 表后11个回调仅保护, 不跳过其所属段. 控件水平坐标40/120、BG清零0x440字节、BG1CNT既有BANLIST_PASS_BG1CNT_VAL同域复用、LZ77 VRAM实际SWI0x12和选择bitmap读写均按消费者证据明确.

完整语义、SourcePlan和模型独立复核通过后, 实际完整POST、同Program强制回滚、唯一保存、新进程及独立Java三树后验通过: 522Fn/2598word/24877 Main slots/24939状态并集/401target, Properties55157, Tiny41267行/2239typed边/21155incoming. 旧17现场segment/extra_units/module_symbols/module_comments四字段与前段Seg-1的body/ABI/已有注释和ID均保护. 全局static38928、dynamic45534、总84462, 107新USER ID实际distinct/disjoint映射核验, 不假定连续分配. 保存后门禁SHA256 `54e29f91e4ec2117b8818280a4a2e339b8bc9130f6c15e81bfde490123d554ca`, 全局ID门禁SHA256 `57eb9af8e8a80de418bae63690bce7176ccf83a62321e6858c74f0a564ecbdc2`.

103管理表达式为83native exact和20numeric fallback; 实际旧380pins的tuple与顺序完整继承, 新20条native列为真实0x%08x数值, 合计400pins. GNU新增10equate(6numeric+4VRAM)与1结构化ROM label分列. Registry完整AST为15REPLACE+21地址序APPEND, 1917->1938; 两CSV各5name cell和TXT5行同步, 无body length变化. 精确9source路径、三ASM正逆、LF3及duplicate4保护通过, gba_io与rom_data原字节保持.

49/49资产导出、构建及33554432B整ROM逐字节相等, SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`; 源码门禁SHA256 `a01977fbb0aa28a020de8bb8a230c7f3d85259440f3ad15e9e60cbc161680292`. F18完成2/10, 220Fn/218源码声明/990word保持, 源码auto708/原生auto715, raw5/2574B仍未分类, §5.1新增0. 本段单独提交后继续F18-Seg-3 `[0x080d7c88,0x080d8a88)`, 3584B、18Function、87word和87源码自动名, raw0, 不push.

### 4.03 F18-Seg-3 验收(2026-11-29)

范围 `[0x080d7c88,0x080d8a88)`, 3584B、18Function和87word. 完成30EQ/12REF_ADD/45REF_PRESERVE, 外部080d8d78另增1条DATA引用. 87源槽、2全局目标和1外部ROM表共90新USER, 全90个DEFAULT替换; 2函数订正为sample_pack_card_select_slots和init_pack_saving_text_overlay. 21PLATE、87word EOL、8instruction EOL和1external data EOL共117条ASCII注释完成. 全部body/ABI、58高寄存器指令、97普通LAB和32B零对齐保持, 无R4、函数创建或body变化.

外部40B `pack_card_reveal_step_callbacks` 整表结构化为9项fn+1和NULL; 保留9个既有pointer/DEFAULT odd DATA, 仅NULL@09e494a4新建4B DWORD. 前一NULL DWORD、后一pointer和旧53个manual word保持. 源080d8d78只接通DATA/EOL/表达式, DEFAULT名和ID留所属段R2; 表后5个回调只保护. 080d8805唯一odd派生保持原ID, 不制造匿名PTR源符号. 库存基址02000006按每卡2B/低4bit数量解释, 095b7cca为既有卡图索引末半字上限2080, 保持原数据资源和所有共享消费者. 采样器以1000次重复上限控制重试, 保存文本使用30x16尺寸; UI+704是采样结果输出写游标, 初值为rarity stream end, 不写成输入读取指针.

完整语义、SourcePlan和模型独立复核通过后, 实际完整POST、同Program强制回滚、唯一保存、新进程及独立Java三树后验通过: 526Fn/2656word/25110 Main slots/25169状态并集/411target, Properties55285, Tiny41679行/2251typed边/21389incoming. 旧17现场四字段及已完成Seg-1和Seg-2的metadata/body/ABI保持. 全局static39018、dynamic45444、总84462, 90新USER实际distinct/disjoint映射核验, 不假定连续分配. 保存后门禁SHA256 `3a81ad9c1afd16adeaa49c30fc62f9e987acf077c624be17325775de37ce7108`, 全局ID门禁SHA256 `2620d12106cd8ac2d6aff5bf590afa0e6410360550d1cbe90dca0ec97c6f4d55`.

88管理表达式全部native exact, 新fallback0; 实际400pins的tuple和顺序完整保持. GNU新增8equate(6numeric+2address)与1结构化ROM label分列. Registry完整AST为11REPLACE+10地址序APPEND, 1938->1948; 两CSV各2name cell和TXT2行同步, 无body length变化. 精确9source路径和三ASM正逆通过, LF3及duplicate4保持. ST1双重行尾解析问题已由单次解析及逐行物理尾缀核对修复并独立闭合; 静态SourceSupport与保存后动态SOURCE_PREP分开, 不提前使用未来门禁.

49/49资产导出、构建及33554432B整ROM逐字节相等, SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`; 源码门禁SHA256 `96cd6e44f59ca5d47e93c1bf57168daf57b744c3e880975f9f2173616dbae2d1`. F18完成3/10, 220Fn/218源码声明/990word保持, 源码auto621(DAT483/DWORD4/PTR134)/原生auto628, raw5/2574B仍未分类, §5.1新增0. 本段单独提交后按地址序继续F18-Seg-4 `[0x080d8a88,0x080d9a00)`, 3960B、31Function、118word和118源码自动名, raw0, 不push.

### 4.04 F18-Seg-4 验收(2026-11-28)

范围 [0x080d8a88,0x080d9a00), 3960B、31Function、118word. 完成45EQ/44REF_ADD/29REF_PRESERVE, 外部080dae70和080db488各增1DATA, 共46新DATA. 新USER131(130DEFAULT替换+1EMPTY), 13函数误名订正、48PLATE与120word EOL共168条ASCII注释. 全532Function body/ABI、70高寄存器操作、94普通LAB和36B零对齐保持; 无R4、新函数、body变化或新增§5.1.

外部[09e494a8,09e4951c)完整116B结构化: 88B回调表为21个fn+1和NULL, 另有6B R按钮tile序列、2B零padding和20B五帧阈值记录. 保留21个既有pointer/DEFAULT odd DATA和周界原型, 仅NULL@09e494fc新增4B DWORD; 09e49500原DWORD4、09e49508原undefined2不改. 旧63个manual word/全部旧表保留. D8D4D和D9695两个DEFAULT odd符号原ID保持, 09e49502的既有DEFAULT data offcut同ID4611686018593363202由DWORD_09e49500+2自动显示为pack_list_r_button_obj_tiles+2. 自动显示投影共3(2Fnodd+1dataoffcut), 原DERIVED_NAME_CHECK动作仍2, 无新增setter或动作; 不制造匿名callback PTR源名; DB488仍保DEFAULT DAT/原ID, 仅补DATA/EOL/表达式.

epoch1实际完整POST捕获09e49502自动显示名漏投影并强制回滚, 保存次数0, 失败日志与DB15/315源码还原证据留档. 精确sidecar独立核验后切换epoch2, 重新完成完整prestate/dry/fullrollback演练, 随后唯一保存、新进程与独立Java后验通过. Main532Fn/2708word/25472slots/25526allstates/440target, Properties55477; Tiny补显式odd观察后为42120rows/2273edge/21659incoming/25473seed. 旧17四字段全保, 已完成Seg1..3除本段批准必要R5注释闭包外metadata和body/ABI保持. 全局static39149/dynamic45314/总84463, 131个新USER按实际非连续ID映射核验. 保存门禁SHA256 e726e7c36899fef033083eb52567b7a5e7bf60fea8aae3bd1f0034b34499fa8c, 全局ID门禁SHA256 ed6b9d49129ea8288b022efdc6bea0c3f912c4db066a4e9c804ab0fb0569b487.

源码120管理表达式分为93nativeExact、2处既有CAMPAIGN_VRAM_BG_TILE_BASE_F别名投影与25数值fallback. 400条旧pin tuple及顺序完整保留, 追加25条真实数值native表达式后共425, 两处别名不加入pin. GNU新增29equate(20numeric+9address)/三文件LF前缀, 另3结构ROM label, 不重复定义06001180既有GNU别名. Registry13REPLACE+35按地址APPEND, 1948->1983; 两CSV各13name cell与TXT13行同步, body length无变化. 11source路径与4ASM完整逆变换通过; source01既有USER/equate/完整表达式不变, LF3与duplicate4原字节保持.

BG缓存/标题、单32x64 8bpp banner、NEW脉冲和分页箭头均据真实消费者和R8资源校核. D9500直接插入priority位不作clamp; Exchange/Return分别使用tile350/390. 49/49资产导出及33554432B整ROM逐字节相等, SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b, 源码门禁SHA256 0f0986666d1cbe6c2599942e2d36f0ef3729606d135ba754310552e53fe10932. 当前F18完成4/10, sourceauto503(DAT371/DWORD4/PTR128)/native510, 220Fn/218声明/990word/raw5 2574B仍留所属段分类. 本段单独提交后继续F18-Seg-5 [0x080d9a00,0x080da924), 3876B/11Function/81word/81auto/raw0, 不push.

### 4.05 F18-Seg-5 验收(2026-11-28)

范围 [0x080d9a00,0x080da924), 3876B、11Function、81word. 完成41EQ/1REF_ADD/39REF_PRESERVE, 81个既有DEFAULT源标签改为USER, 8个既有USER目标保持. 9个Function改名、8个已存在Fnodd沿原ID自动更新名称, 14PLATE与81word EOL共95条ASCII注释. D9C11无观察DTO或动态身份, 不构造符号. 既有09e49502 offcut完整状态保持; 无R4、新函数、类型、carve、body、ABI或flow修改, §5.1新增0.

完整Main532Fn/2708word/25472slots/25526allstates/440target, Properties55477且3213nullable持续NULL; Tiny42120rows/2273typed-edge/21660incoming/25473seed, seed为Main slots加已有D8D4D. 23个typed source-primary元信息和8个旧odd目标名称按实际后态核验, 拓扑不变. 81个新USER按实际distinct/disjoint ID映射比较完整三树, 不要求ID连续, 全局static39230/dynamic45233/总84463. 旧17四字段和所有既有body/ABI保持. 唯一保存前完成prestate/dry/fullrollback全树演练及全部84463旧ID还原, 独立实际审查后仅Root授权保存一次; 新进程检查、Java5及全局ID核验通过. 保存门禁SHA256 e192207ffdf9e6bf15989ae0bef4b06e3c70962db962818e17c02bcb3af58196, 全局ID门禁SHA256 dfdca0d61c6e542937392c99bee360ee9f49fbb1b9d4bb1d2810515c10e49266.

原116B回调/相邻数据区与21pointer及既有NULL DWORD保持原型和引用, 仅8个已有fn+1源码表达式随批准改名传播, 不重新carve或定义类型. 新增全局PACK_LIST_OFFSCREEN_LEFT_X_U16=0xffe0表示u16 X=-32, 其余6个数值常量复用; 原segment_equates178键集保持, 未把原本缺键伪造成None.

81管理表达式为80native与D9AC8一处真实数值fallback; 425条旧pin tuple/顺序原样保留后追加1条, 共426. 两处既有CAMPAIGN_VRAM_BG_TILE_BASE_F别名机械恢复, 不新增pin/Program动作. GNU新增1项, registry11REPLACE+3按地址APPEND, 1983->1986; 两CSV各9name cell及TXT9行同步, body长度不改. 8source路径/3ASM完整正逆通过, LF3与duplicate4原字节保持. 静态源码支持SHA256 77b21ae13ed7d95eda696e2e98da2f2cdd117f6f3d99a83c8250642c8b18bc16.

49/49资产导出和33554432B整ROM逐字节一致, SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b, 源码门禁SHA256 50e17a192d749e00aad703366b2dda0014bcaf80e6468e2ab5dd86e8e3b501a0. 当前F18完成5/10, 源码auto503->422(DAT313/DWORD4/PTR105)/原生auto510->429; 220Fn/218声明/990word/raw5 2574B均保持, raw继续留所属段分类. 本段单独提交后按地址序继续F18-Seg-6 [0x080da924,0x080db7c4), 3744B/24Function/161word/99auto/raw0, 不push.

### 4.06 F18-Seg-6 验收(2026-11-28)

范围 [0x080da924,0x080db7c4), 3744B、24Function、161word. 完成38EQ/18REF_ADD/105REF_PRESERVE, 外源C8AC另增DATA+EOL1, 总新DATA19. 99个源标签和2个目标标签由既有DEFAULT转USER, 3个ANALYSIS及59个匿名None源身份保持; 4Function改名、3个既有Fnodd同ID自动更新名称. 27PLATE、161word EOL及外源EOL1共189条ASCII. 无R4、新函数、body、ABI、flow或指令EOL修改, §5.1新增0.

完整Main535Fn/2719word/25577slots/25626allstates/445target, Properties55528且3265nullable持续InstructionAt None; Tiny42227rows/2278typed-edge/21744incoming/25578seed, seeds仍是Main slots加已有D8D4D. 全局static39331/dynamic45133/总84464. 101个新USER按实际distinct/disjoint ID映射比较完整三树, 不要求ID连续; 新DATA DB478->DAE45自动产生唯一DEFAULT身份4611686018562502213, 没有USER setter. 020363C2保持原独立DAT及ID和Tiny缺失datatype键, AFC5没有观察DTO或身份不构造. 旧17四字段、旧09e49502和其它未批准元信息及所有body/ABI保持. 唯一保存前完成prestate/dry/fullrollback整树演练与全84463旧ID还原, 独立实际审查后仅Root授权保存一次; 新进程、Java5与全局ID后验核验通过. 保存门禁SHA256 4dc2e98aa920d5a3c683671d513b401ad388aa5aebcb2fa6b4b493719df8fcc5, 全局ID门禁SHA256 038d7e84a88523cb4e88905aba569ce4041e69241aab97882a458c021bb4d736.

新R7仅[09e4951c,09e49538)28B六回调+NULL; 6pointer原类型与DEFAULT引用核心保持, NULL534仅4B新DWORD. bitmap基址与R7表基址新USER先于Function改名, C2不按base+2改名. 全36B周界及既有85manual words保全, 其中2个旧callback源码表达式随批准改名传播. 38EQ包含6项复用和23项新数值常量; GNU另含1address, 合计24, structured ROM label另1. 原segment_equates178键集保持, 不能把原本缺键伪造成None.

162管理表达式分为92native、66既有ANALYSIS恢复、1条原位复用旧pin与3条新数值fallback; 426旧pin前缀顺序全保后为429. 两处既有CAMPAIGN_VRAM_BG_TILE_BASE_F别名单独恢复, 完整表达式断言164. registry9REPLACE+18按地址APPEND仅一次, 1986->2004; 两CSV各4name cell及TXT4同步, body长度不改. 10source路径/4ASM完整正逆与6support投影通过, 325copies及315protected live严格核验, 文档收口只允许本活动文档和总进度两份授权变化. LF3既有换行状态保留, gba_io.inc/rom_data.inc及duplicate4全字节保持, 总进度文档仅允许本次收口变化. 当前Native代码修订2/SV2/Source4/Snapshot2, static generation1与runtime evidence-v1不变. 静态源码支持SHA256 7f9e51b51281bc4d4674384f8568b7f578f562603fd63fab72357d6da4a02f56.

49/49资产导出与33554432B整ROM逐字节一致, SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b, 源码门禁SHA256 f1a28c833d0b3ccf9a88afc9cc512541cef3ff83c3bd64045eef527293a2ce90. 当前F18完成6/10, 源码auto422->323(DAT237/DWORD4/PTR82)/原生auto429->330; 220Fn/218声明/990word/raw5 2574B均保持, raw继续留所属段分类. 本段单独提交后按地址序继续F18-Seg-7 [0x080db7c4,0x080dc6bc), 3832B/37Function/119word/119auto/raw1共16B, 不push.

### 4.07 F18-Seg-7 验收(2026-11-28)

范围 `[0x080db7c4,0x080dc6bc)`, 3832B、37Function和119word. 完成35EQ/52REF_ADD/32REF_PRESERVE; 119源槽和5目标共124新USER, 123个DEFAULT替换与pattern base826C唯一EMPTY建标. 26Function误名订正, 51PLATE与119word EOL共170条ASCII注释; 全部body/ABI、72普通LAB、89高寄存器指令、37BX和44B零对齐保持. 无新Function、R4、Native type、derived或自动DEFAULT身份创建.

DC1F8与D715C按实际scene+0x18字段写总DP; 四个OBJ资源loader分别明确NEW、paging arrow、OK和R-button对象; C664写未展开的localized format template. 37个owned入口的raw/odd引用均为0, 不创建不存在的Fn+1或PTR来源身份. Source-only R7把09E49538..9558完整32B写成16u16; Native仅保留9538/953A两个既有undefined2与其余14个未定义头. 953A Main全KEEP, Tiny仅既有incoming owner的Function名称投影; 8288独立DAT及其READ引用完整保持. Pattern七NULL dtypeNone/outgoing保持, 仅base新增批准DATA incoming.

原17完整视图仍保留segment、40824个逐字节extra_units与2683个module_symbols; 1666条comments中仅D4D5C/D4E48/D508C/D50E4四条PLATE的text/characters/SHA投影, 其余1662条及行序/键集/owner完整保持. Entry Point EXTERNAL原串与缺owner的Tiny行完整保留, 不造Core行. 实际完整POST、同Program ownedFalse回滚、唯一保存、新进程与独立Java三树后验通过: 544Fn/2787word/26968 Main slots/26997allstates/477target, Properties56456条defined指令及3694个nullable lookup保持空, Tiny44026行/2320edges/22341incoming/26969seeds. 全局39455static+45010dynamic=84465; 124个新USER按实际distinct/disjoint身份核验, 不要求连续或限制after最大ID. 保存门禁SHA256 `60b8a34b9123bcd2b59082532ade4a3c848cb18595bca6b7a9ce30f369ca8631`, 全局ID门禁SHA256 `21d73d4e1cc7961a586e52dbab1f61dad97913066beb1394fa0fffd52a0d876c`.

GNU16(12numeric+4address)与结构mask label1分列; 446pins完整继承429原tuple/顺序并增加17个有限PALRAM/VRAM数值pin. 66既有ANALYSIS表达式和2处CAMP别名另作机械恢复; 187表达式=119当前+66ANALYSIS+2CAMP. 保留92个旧manual word, 新增16halfword, callback表达式变化0, 新Native渲染行0. Registry完整AST为24REPLACE+27按entry排序APPEND, 2004->2031; 两CSV各26name及TXT26同步, body size0. 精确12source/6ASM+6support全部正逆, source325/330snapshot与318protected live、LF3和duplicate4通过.

49/49资产与33554432B整ROM逐字节相等, SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`; 源码门禁SHA256 `a6f678bb2c14e01a25b78a5abc2222baf1ee7b4d2d761a0126e3557b9d624009`, 静态SourceSupport SHA256 `99be52ba5be4299eb4d71b0c06299207d13027a243fcf51bdd2de3e55acd1929`. F18完成7/10, 220Fn/218声明/990word保持, sourceauto204(DAT148/DWORD4/PTR52)/native211. 物理raw仍5块2574B; BA54..BA64的16B本段新增§5.1登记1块, 余4块2558B留后段分类. 主序18/25/backlog1; 本段单独提交后继续F18-Seg-8, 不push.

### 4.08 F18-Seg-8 验收(2026-11-28)

范围 `[0x080dc6bc,0x080dd5e4)`, 3880B、24Function/110word. 完成34EQ/34REF_ADD/42REF_PRESERVE, 外部3源另增DATA+EOL, 合计37新DATA. 110源槽和5目标共115新USER均替换DEFAULT, 16owned函数改名, 27PLATE(24+3external)+113EOL=140ASCII. Native type/derived/newDEFAULT均0, body/ABI保持. 34个EQ槽均新增绑定; 共16个全局新名称和6个既有名称, CEC8复用CARD_FRAME_OBJ_TILE_SLOT1并保留原1DAB4引用.

Source-only R7为9558..9578矩阵32B16u16和95A8..95B8回调16B(3Fn+1/NULL), 保留0x30间隙. Native既有DWORD4、9564/956A/956C undefined2、955A containing9558和其它逐DTO状态保持, 源码NULL仍为Native None, 无cell/type/odd setter. 两base仅经批准target USER计划, incoming仅批准DATA/owner投影. 旧92manual word/16mask halfword保持. 292独立DEFAULT身份/type/旧引用核心保持, 仅DD3A4新增DATA及批准owner名变化; 06010020、prior17全四字段、Entry Point原串和缺owner键保持. CAFC..CB44完整72B按§5.1保留原ROM_INCBIN.

完整POST、同Program ownedFalse回滚、唯一保存、新进程及Java5后验通过:550Fn/2821word/27486Main slots/27508allstates/484target, Properties56789条defined指令+3876nullable空lookup, Tiny44624行/2326edge/22481incoming/27487seed. 全局39570static+44895dynamic=84465; 115个新USER按实际distinct/disjoint ID映射核验, 不要求连续或限制after最大ID. 保存门禁SHA256 `e29c1d113cdfa6c315b249e7b0143234bf7cee42400c847623cbe2a8734fdd01`, 全局ID门禁SHA256 `0e62392601cb3d0647ab714fb131eee788fba8b448c90e423ff35e447d9935e2`.

GNU19(16numeric+3address)与结构ROM label2分列; 462pins继承446旧tuple前缀及顺序, 新增15有限硬件数值与DD3A4唯一既有DEFAULT数据offcut pin. 66ANALYSIS与2CAMP独立恢复, 表达式181=113当前+66+2. Registry13REPLACE+14按entry排序APPEND, 2031->2045; 两CSV各16name/TXT16, body size0. 11source/5ASM+6support全正逆, 335copies/324protected live通过. LF3既有换行状态保留, 两inc和duplicate4原字节保留, progress仅批准收口变化.

49/49资产与33554432B整ROM逐字节相等, SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`. 源码门禁SHA256 `42e1577cf59a3f8db68f3e97dcdf9d7f02fe8ed7ae14984111c950c4854fa755`, SourceSupport SHA256 `c2092dc3f95bb1ab2aaa7885606184d1f68356f027c48642a26a84390db05987`. F18完成8/10, 220Fn/218声明/990word不变, sourceauto94(DAT77/DWORD3/PTR14)/native101由实际文件重算. 物理raw5/2574B不变, 已登记2块88B, 余3块2486B留所属段分类; 主序18/25/backlog1, 单段提交后继续Seg-9, 不push.

### 4.09 F18-Seg-9 验收(2026-11-30)

范围[0x080dd5e4,0x080de3e8), 3588B, 原37Fn/77word经R4成为本段38Fn/78word. 唯一新增DDDB0四字节leaf; DDDF0/DDE1C复用原Function和完整body/ABI, 不重复创建. 原两raw共118B精确分为98B代码/45Instruction、DDE18 DWORD4和三片16B KEEP. 原受控trial终态FAIL及完整恢复实证保留, 其有限实际后态经独审后按B0->R4->普通动作纳入模型; 后续完整演练与唯一保存独立通过. 第一轮正式fullrollback-v1因raw_identity_bindings对合法EMPTY调用symbol_row(None)失败, 已完整回滚且保存0; generation2/runtimev2保留单次lookup/None修复, 第二轮fullrollback-v2在实际45头字符串与原5407整型nullable集合比较处失败, 同样已完全回滚/保存0。generation3/runtimev3规范接收边界后，第三轮fullrollback-v3在首个匿名KEEP槽080dd61c读取primary时触发symbol_row(None)，完整回滚且保存0；真实82USER与14改名已执行，失败证据保留。generation4/runtimev4仅增加符号DTO的None入口，并以完整78word实际AST回归、完整演练与唯一保存验收闭合；67USER/2ANALYSIS/9匿名、45defined/5362absent和全部83身份及完整DTO约束不放松；语义、模型与SourcePlan原样保留。

14EQ新槽绑定(4new name/10reuse)、27普通新DATA+2外部DATA共29、37既有引用保持. 82新USER标签=75原DEFAULT+4实测R4 DEFAULT+3有效EMPTY, 新Function1另计. 14旧Fn改名、51PLATE+80EOL共131ASCII, D5E4准确PLATE保持; 普通type/derived/newDEFAULT均0. R4自动DEFAULT4和旧同ID显示名3按实测投影, prior17四字段和全部旧Fn body/ABI保持.

R7三处rom.s sourcecarve共108B/21word: 四callback表19word(15Fn+1/4NULL)、两既有9B ASCII及6B pad、两外部pointerword. Native表/字符串type与既有引用核心逐DTO保持, 原96manual word/32halfword及NULL原词法保持. 470pins保462旧tuple和顺序, 新增8有限数值pin; 79ANALYSIS=旧66+本段13, even值/namespace/ID保持, 2CAMP单列. 总148表达式按146code+2rom完整闭合. DDDC4/DDDD4原无PLATE的两处Exporter前导blank经原AST两次fakeIO证明, Source阶段仅按固定word/ROM/afterPLATE/label/suffix归一化两行.

完整POST、同Program回滚、唯一保存、新进程及独立Java后验通过: 563Fn/2901word/29957Main slots/29968allstates/507target, Properties57770defined指令, Tiny47106行/2349edge/22750incoming/29958seed. 实际82新标签和1Function的ID按distinct/disjoint核验, 不要求连续或限制after最大ID; 原trial失败不改写为成功. saved gate 8d0e2d60f835e52f37b890caf4b0fc428be767dedaba8d64915fc7ac40111428, global ID gate 3c70c73bd5833c9d7504c9663f18a63295aa31f013dfb6fe87307a7578d251dc.

GNU11=4numeric+7address, 结构ROM label8另列; registry4REPLACE+47按entry排序APPEND至2092. 两CSV各14旧name+newleaf1行, TXT同样14+1, 旧body size不变. 12source/6ASM+6support全字节正逆, 原335copies、340snapshot与328protected live通过, LF3/duplicate4保持, progress工作LF/index-only CRLF. 49/49资产与33554432B整ROM逐字节相等, SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b; source gate f901740174363ff1e6efe9c2809fe4317e505222a62dd83944b99a81c10b9c01, SourceSupport 428e6f298f57dadf785f5867539ac816acaee1f2357119f4961cbd556757537b.

首次源码构建在链接阶段发现主菜单生成器保留两处旧回调名；原失败记录保留，Native保存次数保持1。补充R5闭包：export_main_menu.py仅两个地址映射更新为已批准现名，重生成data/main-menu.s的两个.word保留+1及ROM指针值；此producer与consumer在原335/340和12source计划之外，使用独立before副本、全字节正逆与补充门禁核验，额外提交1个tracked生成器。重新导出49项并重建，最终完整ROM逐字节验证通过。

F18完成9/10, 实测221原生Fn/221声明/991word, sourceauto31(DAT26/DWORD0/PTR5/UNK0)/native36. 显式raw源码4块/2468B, 新KEEP含两处2B零填充; §5.1累计5片104B, 仅Seg-10原2368B待所属段分类. 主序18/25/backlog1, 单段提交后继续Seg-10, 不push.

### 4.10 F18-Seg-10 验收(2026-11-30)

[0x080de3e8,0x080df368)3968B. 原5Function/35word; R4按真实观察新增995条指令/2070B代码与70DWORD/280B池, 九片padding18B逐字节KEEP. 5个原生Function数及body/ABI保持; SUB_080df2b8为既有Function内部Label.

普通原语: 105word=35EQ/60REF_ADD/10REF_PRESERVE, 120USER=100source+20target-only(114DEFAULT+6EMPTY); E954 source/target去重为同一setter. 5Fnrename/8PLATE+105EOL=113ASCII, 普通Native类型/派生名动作0, 5匿名switch源和even值保持. GNU23=10numeric+13address; 06012000当前alias-equivalent与历史2CAMP分别核验. Registry3REPLACE+5APPEND至2097, 两主CSV各5name-only与TXT5, 其余列与4duplicate保持. Source实际路径、pins/79ANALYSIS/历史2CAMP和117旧manualword32halfword均按真实SourcePlan与收据记录, 不使用预测计数.

实际完整回滚与独审: output/refine-run-20261128-f18/f18-seg10-fullrollback-actual-final-review-v1.json SHA256 6f55b7526987908fa651b2f9f9c3617b9f05bbdaa47a715681d0cfe9e8ae7c28. 唯一保存/新进程/独立Java三树及global IDs: output/refine-run-20261128-f18/root-f18-seg10-saved-native-gate-v2.json SHA256 1956caae39e6652e032222b8a402322915bfb4e533f81b4a53784037c3c4f0bf. E1单独采集: output/refine-run-20261128-f18/root-f18-seg10-explicit-pointer-edge-after-v2.json SHA256 6bda3fd58a15f0143bc9ccdc63eb90575dd17dc052551b3437cad1b16fd07b13; R4初次B1的E1只经非干涉桥解释, actual_R4_B1_E1_getter_performed=False的历史事实保持. 保存后实际全局39773static+44846dynamic=84619, Function5415.

Source正逆/受保护路径、49/49资产及完整33554432B ROM逐字节相等: output/refine-run-20261128-f18/f18-seg10-source-pipeline-v1-final.json SHA256 361941c496b4b77649dc11e93cf22516a8e146c589df5a58a0dfb795e4e6cc6c; ROM SHA1 9689337d6aac1ce9699ab60aac73fc2cfdccad9b. 源码落地后模块实测221原生Function/221源码声明/1061word, sourceauto0(DAT0/DWORD0/PTR0/UNK0)/native0, 显式raw1块/72B. 所有完成用语以前述实际收据为前置; 提交结果由实际postcommit RUN记录单独绑定, 不预填未来commit SHA.

模块18完成10/10, 主序19/25, 历史positive-reference backlog仍1. 历史R5-F18-PASSWORD-ENTRY-DDDD4-01仍OPEN, 独立于历史正引用backlog1, 本段不回改Seg-9历史函数名. 后续仅交接module19 [0x080df368,0x080e90a0), 不在本验收段提前拆段/分析.

### F18-Seg-9b · Password 入口历史复核（2026-12-26）

确认 Get Cards 的 Password 主入口与一次性过渡回调。同步 Ghidra、原址表项、菜单表生成器和两个命名库存条目。正式与隔离 ROM 逐字节一致。[本段评审与验收](F18-Seg-9b.review.md)

## 五、地址路线图

| 段 | 范围(末端不含) | 字节 | Function | word | 源码自动名 | raw块/字节 | 状态 |
|---|---|---:|---:|---:|---:|---:|---|
| F18-Seg-1 | `0x080d5e84..0x080d6d30` | 3756 | 13 | 100 | 100已清除 | 0/0 | ✅ 完成 |
| F18-Seg-2 | `0x080d6d30..0x080d7c88` | 3928 | 20 | 102 | 102已清除 | 0/0 | ✅ 完成 |
| F18-Seg-3 | `0x080d7c88..0x080d8a88` | 3584 | 18 | 87 | 87已清除 | 0/0 | ✅ 完成 |
| F18-Seg-4 | `0x080d8a88..0x080d9a00` | 3960 | 31 | 118 | 118已清除 | 0/0 | ✅ 完成 |
| F18-Seg-5 | `0x080d9a00..0x080da924` | 3876 | 11 | 81 | 81已清除 | 0/0 | ✅ 完成 |
| F18-Seg-6 | `0x080da924..0x080db7c4` | 3744 | 24 | 161 | 99已清除 | 0/0 | ✅ 完成 |
| F18-Seg-7 | `0x080db7c4..0x080dc6bc` | 3832 | 37 | 119 | 119已清除 | 1/16, 已登记§5.1 | ✅ 完成 |
| F18-Seg-8 | `0x080dc6bc..0x080dd5e4` | 3880 | 24 | 110 | 110已清除 | 1/72, 已登记§5.1 | ✅ 完成 |
| F18-Seg-9 | `0x080dd5e4..0x080de3e8` | 3588 | 37->38 | 77->78 | 63及4新pool已符号化 | 98code/4pool/16KEEP | ✅ 完成 |
| F18-Seg-10 | `0x080de3e8..0x080df368` | 3968 | 5, 无新Function | 35->105 | 31及70新pool按批准计划符号化; 实测余量0 | 2070code/280pool/18KEEP | ✅ 完成, 实际验收361941c496b4b77649dc11e93cf22516a8e146c589df5a58a0dfb795e4e6cc6c |

### 5.1 全ROM零引用登记

Seg-7/8两项88B和Seg-9三片16B登记及原始字节保持. Seg-10新增九片2B padding共18B; 累计14片122B. 各片全ROM逐byte入口raw/THUMB+1与外部直接控制流/字面量入口均0, 完整实际Main/Tiny及ROM字节保持, 无Native操作. 不把可解码形态当入口.

| 所属段 | 范围(末端不含) | 字节 | 全ROM raw/THUMB+1及直接入口 | 判定与保护 |
|---|---|---:|---|---|
| F18-Seg-7 | `0x080dba54..0x080dba64` | 16 | 全块候选入口raw/odd均0; 25模块已定义B/条件B/BL/LDR/ADR入块0; 实际Native全部未定义且无引用 | §5.1, 保留14B清零包装形态与2B padding的全部原字节, 无Native操作 |
| F18-Seg-8 | `0x080dcafc..0x080dcb44` | 72 | 全72个byte入口raw/odd与25模块已定义直接控制流入块均0; 实际Native未定义且无引用 | §5.1, bitmap形态不等于可达入口, 保留全部原字节/ROM_INCBIN, 无Native操作 |
| F18-Seg-9 | `0x080dddae..0x080dddb0` | 2 | 全ROM raw/odd及直接入口0, 实际前后逐字段保持 | §5.1, 原2B padding保持, 无Native动作 |
| F18-Seg-9 | `0x080ddde4..0x080dddf0` | 12 | 全ROM raw/odd及直接入口0, 实际前后逐字段保持 | §5.1, 014901388880704750580003全部原12B保持, 无Native动作 |
| F18-Seg-9 | `0x080dde16..0x080dde18` | 2 | 全ROM raw/odd及直接入口0, 实际前后逐字段保持 | §5.1, 原2B padding保持, 无Native动作 |
| F18-Seg-10 | `0x080dea5a..0x080dea5c` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080ded4a..0x080ded4c` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080dedfa..0x080dedfc` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080def8e..0x080def90` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080defca..0x080defcc` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080df06e..0x080df070` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080df1be..0x080df1c0` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080df20a..0x080df20c` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |
| F18-Seg-10 | `0x080df29e..0x080df2a0` | 2 | 全2个byte入口raw/THUMB+1均0; 外部decoded控制流/字面量入口0 | §5.1, 原0000 padding保持; Main/Tiny全字段KEEP, Native_actions=[]; 保存后证据90cc89f669ae5ad7f1b3101998bd6a855d90069050c91508f158a9584d151dcd |

前段独立扫描原记录保留: 独立扫描证据为 `f18-seg7-raw16-refscan-review-partial-v1.json` SHA256 `128c947b26d98ec5153fa552b630e56b00bd95324737b3472c4c080a19990f28`. 前段收口时其余4raw/2558B待所属段分类. Seg-8按当前原语和独立语义复核完成CAFC..CB44的72B零引用登记, 现余3raw/2486B仍待所属段补齐完整消费者与原生状态, 不在此预授§5.1或R4/R7动作. Seg-9本次已将两原正引用块按98code/4literal/三片16B KEEP分类, Seg-10本次已按2070code/280pool/九片18B KEEP完成所属段分类; 本模块原正引用块未分类余量0. 上文旧段收口余量仅为历史原记录。

### 5.2 原始五块的处理记录(全部已按所属段分类)

| 所属段 | 范围(末端不含) | 字节 | 源码形态 | 全ROM raw/odd命中 | 后续工作 |
|---|---|---:|---|---:|---|
| F18-Seg-7 | `0x080dba54..0x080dba64` | 16 | .byte | 0/0 | 完整分类已通过, 按§5.1保留全部原字节 |
| F18-Seg-8 | `0x080dcafc..0x080dcb44` | 72 | ROM_INCBIN | 0/0 | 完整72B零引用分类已通过, 按§5.1保留全部ROM_INCBIN原字节 |
| F18-Seg-9 | `0x080dddae..0x080dddb4` | 6 | 原.byte | 0/3 | 4B代码/唯一新leaf Function, 前2B按§5.1保持 |
| F18-Seg-9 | `0x080ddde4..0x080dde54` | 112 | 原ROM_INCBIN | 0/2 | 94B既有Fn代码前缀/4B池/14B KEEP已分类, 两旧Fn不重复创建 |
| F18-Seg-10 | `0x080de96c..0x080df2ac` | 2368 | 原ROM_INCBIN | 历史整块11/6; 实际全span证据见P1/R4独审 | 2070B代码/70DWORD共280B池/九片18B padding; 最后九片按§5.1保持; 无新Function |

原始五块均已在所属段按完整span扫描、消费者及真实Native前后态完成分类: Seg-7/8为两片88B KEEP, Seg-9为98B代码/4B池/三片16B KEEP, Seg-10为2070B代码/280B池/九片18B KEEP. 合计五原块2574B=2168code+284pool+122KEEP. 所有122B KEEP按§5.1登记, 不留正引用未分类块; 显式源码raw块数仍按生产ASM实际重数, 不把物理raw形态等同未分类余量.

## 六、下一步

F18-Seg-1至Seg-10已验收完成. 本段实际提交后按地址序交接 `asm/19_pack_eligibility_anim.s` [0x080df368,0x080e90a0), 40248B; 下一文件活动文档与分段尚未建立, 由Root在新基线后按refine-loop开始, 此处不预设Seg-1范围或语义. 主序19/25, 历史正引用backlog1保持, 历史R5-F18-PASSWORD-ENTRY-DDDD4-01仍OPEN, 独立于历史正引用backlog1, 本段不回改Seg-9历史函数名. 不push.

计数口径: auto 统计仅包含 DAT_/DWORD_/PTR_/UNK_; 保留的 LAB_/SUB_ 分支标签另列。显式 raw 统计仅包含 ROM_INCBIN 指令。
