# Refine Proposal: F18-Seg-9 [080dd5e4..080de3e8)

日期: 2026-11-28

## 段测绘

3588 B. 原始37个完整原生Function、35个源码声明、77个word；源身份63 DEFAULT、2 ANALYSIS、12 primary=None. 12匿名源分9个switch cell与3个literal pool，保留真实身份分类。已准入R4新增1个4 B leaf，恢复45个指令头/98 B代码，并仅在DDE18建立DWORD4；两既有隐藏Function15841/15842原ID/body/ABI保持。结构阶段后新增DDE18第78个模块word。

| 入口 | 原始名 | 提议名 | 类别 |
|---|---|---|---|
| 080dd5e4 | tick_overlay_animation_step | tick_overlay_animation_step | PLATE_KEEP |
| 080dd748 | reset_pack_scene_display | reset_pack_scene_display | OWNED |
| 080dd770 | render_overlay_oam_sprite_tiled | render_overlay_oam_sprite_tiled | OWNED |
| 080dd8b4 | decode_overlay_color_channels | convert_gba_rgb555_to_hsv | OWNED |
| 080dd980 | convert_hsv_to_gba_rgb555 | convert_hsv_to_gba_rgb555 | OWNED |
| 080dda8c | rotate_pixel_hue_in_buffer | rotate_pixel_hue_in_buffer | OWNED |
| 080ddad8 | scale_pixel_brightness_in_buffer | attenuate_pixel_saturation_in_buffer | OWNED |
| 080ddb64 | scale_pixel_saturation_in_buffer | attenuate_pixel_value_in_buffer | OWNED |
| 080ddbf0 | return_void_pack_page_stub_a | return_void_pack_page_stub_a | OWNED |
| 080ddbf4 | return_void_pack_page_stub_b | return_void_pack_page_stub_b | OWNED |
| 080ddbf8 | tick_pack_page_step | tick_pack_page_step | OWNED |
| 080ddcc4 | init_pack_scene_full_state | init_pack_scene_full_state | OWNED |
| 080ddd1c | enter_pack_scene_from_list | enter_pack_scene_from_list | OWNED |
| 080ddd3c | enter_pack_scene_from_shop | enter_pack_scene_from_shop | OWNED |
| 080ddd5c | dispatch_pack_page_state | dispatch_pack_page_state | OWNED |
| 080dddb0 | original Function absent | return_pack_page_step_complete | R4_NEW_OWNED_FUNCTION |
| 080dddb4 | invoke_pack_page_step_from_rom_ptr | tick_pack_scene_entry_sequence | OWNED |
| 080dddc4 | enter_exchange_dp_page | tick_pack_list_entry_sequence | OWNED |
| 080dddd4 | enter_password_input_page | tick_pack_shop_entry_sequence | OWNED |
| 080dddf0 | init_pack_exchange_page_display | init_pack_exchange_page_display | OWNED |
| 080dde1c | render_pack_exchange_page_text | render_pack_exchange_page_text | OWNED |
| 080dded8 | tick_pack_exchange_fadein_step | tick_pack_exchange_fadein_step | OWNED |
| 080ddef8 | tick_pack_exchange_input_step | tick_pack_exchange_input_step | OWNED |
| 080ddf80 | tick_pack_exchange_fadeout_step | tick_pack_exchange_fadeout_step | OWNED |
| 080ddfa0 | finalize_pack_exchange_page_state | finalize_pack_exchange_page_state | OWNED |
| 080ddfd8 | dispatch_pack_exchange_substep | dispatch_pack_exchange_substep | OWNED |
| 080de00c | load_pack_palette_by_slot | load_pack_palette_by_slot | OWNED |
| 080de064 | encode_pack_slot_oam_attr | compute_pack_row_slot_xy | OWNED |
| 080de07c | compute_pack_grid_slot_oam_xy | compute_pack_grid_slot_oam_xy | OWNED |
| 080de0bc | encode_pack_confirm_oam_attr | compute_pack_choice_cursor_xy | OWNED |
| 080de0d4 | compute_pack_slot_oam_y_attr | compute_pack_preview_slot_xy | OWNED |
| 080de0f0 | compute_pack_slot_oam_tile_attr | encode_pack_selection_target | OWNED |
| 080de128 | compute_pack_oam_attr_by_type | compute_pack_selection_target_xy | OWNED |
| 080de164 | update_pack_slot_oam_attr_pair | init_pack_selection_cursor_motion | OWNED |
| 080de1c8 | tick_pack_slot_anim_frame | tick_pack_slot_anim_frame | OWNED |
| 080de22c | update_pack_slot_oam_attrs | init_pack_row_cursor_motion | OWNED |
| 080de27c | decompress_pack_scene_gfx | decompress_pack_scene_gfx | OWNED |
| 080de2bc | render_pack_info_to_vram | render_pack_dp_balance_bg | OWNED |

## 数据块分类 (Rule2/3)

| 区间 | 字节 | 分类 | ROM/引用证据 |
|---|---:|---|---|
| DDDAE..DDDB0 | 2 | Section5.1 |0000，逐byte raw/odd和25模块解码入目标均0。 |
| DDDB0..DDDB4 | 4 | R4新leaf |01207047，DDDB1在三入口表各1处odd引用；Native原始无Function，试验实测创建1个。 |
| DDDE4..DDDF0 | 12 | Section5.1 |014901388880704750580003，逐byte入引用0；不是全零块。 |
| DDDF0..DDE16 | 38 | R4既有Fn |ID15841完整原body保持，恢复17头。 |
| DDE16..DDE18 | 2 | Section5.1 |0000，对齐区无入引用，不反汇编。 |
| DDE18..DDE1C | 4 | R4 literal/R7 |03005850，DDDF2恢复LDR实际READ；结构阶段唯一新DWORD4。 |
| DDE1C..DDE54 | 56 | R4既有Fn前缀 |ID15842完整body延续至DDEB4，恢复26头，不截body。 |

## 符号化计划 (R1/R2/R3)

78个模块word分EQ14/新增DATA27/保留引用37；外部E5E618/E5E61C另新增DATA2，总29。14个EQ全部新槽绑定，4新global名/10复用名，完整global旧refs保后追加。普通阶段新USER标签82：75替换原始DEFAULT、4替换真实R4新DEFAULT、3填真实无primary表基址；四原始池源None不得冒记为原始DEFAULT。所有原始before保持，另存实际结构中间态effective-before。

| 目标 | 标签 | 原始动作 |
|---|---|---|
| 09e49578 | pack_scene_entry_page_callbacks | CREATE_USER_AT_ACTUALLY_OBSERVED_EMPTY_TABLE_BASE |
| 09e49588 | pack_list_entry_page_callbacks | CREATE_USER_AT_ACTUALLY_OBSERVED_EMPTY_TABLE_BASE |
| 09e49598 | pack_shop_entry_page_callbacks | CREATE_USER_AT_ACTUALLY_OBSERVED_EMPTY_TABLE_BASE |
| 09e495d8 | pack_exchange_page_callbacks | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09e495c0 | pack_exchange_get_pack_text | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09e495cc | pack_exchange_password_text | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09e5e618 | pack_exchange_get_pack_text_ptr | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09e5e61c | pack_exchange_password_text_ptr | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 05000202 | obj_palram_color1_base | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 06004020 | vram_bg_tile_base_04020 | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 0600f8e8 | vram_bg_map_base_0f8e8 | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09ceb930 | pack_scene_bg_tiles_resource_ptr | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09ceb934 | pack_scene_bg_palette_resource_ptr | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09ceb938 | pack_scene_bg_map_resource_ptr | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |
| 09cebf30 | pack_slot_obj_palette_resource_ptrs | REPLACE_ACTUALLY_OBSERVED_DEFAULT_TARGET_WITH_USER |

新增GNU数字4、地址7；8个结构ROM标签另列，不建同值重复定义。所有常量已对完整inc安全求值及完整Native global_equates核对。匿名switch保持原ANALYSIS/None、原dtype、even MOV-PC值和引用核心，不加THUMB+1。

## FUNC_RENAME / R5

| 地址 | 原名 | 新名 |
|---|---|---|
| 080dd8b4 | decode_overlay_color_channels | convert_gba_rgb555_to_hsv |
| 080ddad8 | scale_pixel_brightness_in_buffer | attenuate_pixel_saturation_in_buffer |
| 080ddb64 | scale_pixel_saturation_in_buffer | attenuate_pixel_value_in_buffer |
| 080dddb4 | invoke_pack_page_step_from_rom_ptr | tick_pack_scene_entry_sequence |
| 080dddc4 | enter_exchange_dp_page | tick_pack_list_entry_sequence |
| 080dddd4 | enter_password_input_page | tick_pack_shop_entry_sequence |
| 080de064 | encode_pack_slot_oam_attr | compute_pack_row_slot_xy |
| 080de0bc | encode_pack_confirm_oam_attr | compute_pack_choice_cursor_xy |
| 080de0d4 | compute_pack_slot_oam_y_attr | compute_pack_preview_slot_xy |
| 080de0f0 | compute_pack_slot_oam_tile_attr | encode_pack_selection_target |
| 080de128 | compute_pack_oam_attr_by_type | compute_pack_selection_target_xy |
| 080de164 | update_pack_slot_oam_attr_pair | init_pack_selection_cursor_motion |
| 080de22c | update_pack_slot_oam_attrs | init_pack_row_cursor_motion |
| 080de2bc | render_pack_info_to_vram | render_pack_dp_balance_bg |

既有37Fn中36条PLATE重写、D5E4正确注释KEEP；必要外部R5共14条，其中13条改名传播、F5A98一条实际输入/资源订正；新leaf PLATE1条，合计51 PLATE。78个word EOL加2外源EOL，共80 EOL/131 ASCII注释。注释<=500；签名仅doc-only，现有Function原body/ABI/namespace与未批准字段保持。全25模块14定义/44 BL/19注释精确token目录已绑定，不对外段函数做R2。

## carve计划 (R7)

外部源码结构化108 B：9578/9588/9598三个各16 B入口表，95C0/95CC两段9 B ASCII及各3 B对齐，95D8六Fn+1/NULL的28 B表，E5E618/E5E61C两个4 B文本指针。总21 word=15 Fn+1/4 NULL/2文本指针，ASCII18 B与pad6 B。所有指针及字符串原Native dtype保持；三未定义入口表不因.word源码而变pointer/DEFAULT odd。Base USER与incoming分别经批准动作投影，不声称全cell symbol/ref wholeKEEP。完整148字节周界和实际B1有效前态均绑定；95B8..95C0原8 B、95F4后表、E5E614/E624均保持。

## disasm计划 (R4)与真实后态准入

只DDDB0四字节TMode0->1；其余94 code字节及DDE18原TMode1保持。45实际新增头、4 BL、4 literal LDR、5362仍空nullable已真实捕获。新leaf Function采样ID仅证据，实际实施按独立Function token绑定，不固定ID或限制after最大ID。DDDF1/DDE1D既有同ID转Fn+1显示名，95D8既有同IDPTR显示名随之变化；四池产生真实新DEFAULT。普通阶段在这四真实DEFAULT上符号化，三原池dtype保pointer/undefined4/pointer，DDE18保结构DWORD4。DDDB1实际仍无符号和引用，不创建odd身份。

原试验terminal仍FAIL、controlled_trial_overall_pass=False；独立after-review仅准入已捕获有限结构效果与完整回滚，不改写失败记录。严格流程B0 -> admitted actual R4 -> ordinary语义，所有before仍B0，effective-before另列；回滚恢复B0。实测结构中间态563个观察Fn/global5415Fn、四新自动DEFAULT及三旧同ID名变化，与普通新标签和14改名分别登记。

## 消费者证据 (R6/R8)

D8B4输出HSV：Value=max(channel*8)，Sat=255*delta/max，Hue度；DAD8按最小S衰减饱和度，DB64按最小V衰减亮度。DBF8索引取gPrng+204的u16 bits13:6八位，无clamp。DEF8使用Down/Up选择，A确认/B取消。E064行为行坐标；E0F0编码selection target，E128映射其坐标，E164/E22C初始化两组cursor motion。E2BC忽略输入，当前DP余额截99,999,999后渲染10x2 tilemap，行跨度64 B。F5A98忽略r0、固定图形/调色板来源；owned gfx路径实际SWI12/LZ77至VRAM，保外部legacy helper名/ID/ABI/body，不扩本段外部R2。

Root已目视ROM静态BG PNG：256图左上240x160布局、5x2卡位与L/R区吻合；不是运行截图。Get Pack/Password为实际ASCII9 B（含NUL），已有string类型保留，经两FS pointer word连接。图形资源组仅base USER/GNU/DATA，不重复切既有大图形blob。9CCD292独立DEFAULT身份/name_o_palette_data+2/containingDWORD290及引用核心保，只按批准新DATA和精确owner名投影。

## 新增常量/全局与保护

4新数字名、7地址GNU、15目标USER及67源码USER逐项见primitive和slots。462旧pin完整tuple/order前缀、66 ANALYSIS与2 CAMP分类保持；旧96 manual word和32 halfword保持。prior17当前原生四字段全KEEP，源码17仅按完整token目录传播调用拼写。Entry Point EXTERNAL原串与缺键保持。全部2349 typed边原序/拓扑不变，13个source primary元数据按新label投影，target primary0；B4/BC已有边仅承接实际R4新增source_primary可选键，不造边。

## Section5.1登记

本段3片共16 B：DDDAE2/ DDDE4..DDDF0 12/ DDE16 2，逐byte raw与THUMB|1及25模块直接控制流/字面量入引用均0。保原bytes/context/匿名状态，无Native动作。

## 求助与准入边界

无未决语义；完整方案需独立semantic审查后才可模型与实施。当前不授权Program、保存、源码或Git。后续Root必须实测完整335 baseline/340 snapshot、49资产及33,554,432 B逐字节ROM一致，SHA1目标9689337d6aac1ce9699ab60aac73fc2cfdccad9b。

Primitive SHA256: 4384cf4230c4626bab0d4eac89ba748c83e22cb0ed3c3453673d1641e12313c0
