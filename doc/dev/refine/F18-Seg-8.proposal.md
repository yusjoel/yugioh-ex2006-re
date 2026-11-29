# Refine Proposal: F18-Seg-8 [080dc6bc..080dd5e4)

日期: 2026-11-28

## 段测绘

3880B,24完整Function,110实际DEFAULT源槽,1593指令单元/116literal LDR/75BL/32对齐字节/72raw. 完整body/ABI/普通标签/高寄存器指令及未批准字段保持.

| 入口 | 当前名 | 提议名 |
|---|---|---|
| 080dc6bc | render_pack_selection_label_to_bg_vram | create_pack_selection_dialog |
| 080dc82c | create_pack_name_text_overlay | create_pack_name_text_overlay |
| 080dc884 | tick_pack_animation_step | tick_pack_shop_scene_step |
| 080dc8b8 | render_pack_label_default_to_bg_vram | clear_pack_action_label_obj_tiles |
| 080dc8d0 | render_pack_label_str13f1_to_bg_vram | render_pack_exchange_label_obj_tiles |
| 080dc928 | render_pack_label_str1390_to_bg_vram | render_pack_return_label_obj_tiles |
| 080dc980 | render_pack_label_str13fa_to_bg_vram | render_pack_open_label_obj_tiles |
| 080dc9d8 | render_pack_label_str13fb_to_bg_vram | render_pack_open_all_label_obj_tiles |
| 080dca30 | render_pack_label_str7ee_to_bg_vram | render_pack_detail_label_obj_tiles |
| 080dca88 | render_pack_label_str7ef_to_bg_vram | render_pack_exit_label_obj_tiles |
| 080dcae0 | set_pack_slot_flag_bit | set_card_owned_presence_bit |
| 080dcb44 | get_pack_info_attr2 | get_pack_cards_per_pack |
| 080dcb54 | load_overlay_bg_tiles_to_vram | load_overlay_bg_tiles_to_vram |
| 080dcd7c | load_overlay_bg_tiles_to_vram_alt | load_text_overlay_obj_frame_tiles |
| 080dced0 | render_overlay_text_to_bg_vram | render_text_overlay_glyph_tiles |
| 080dd070 | measure_overlay_text_dimensions | measure_overlay_text_dimensions |
| 080dd164 | render_overlay_oam_sprite_stretched | render_text_overlay_oam |
| 080dd2d0 | apply_overlay_bg_scroll_offset | apply_overlay_bg_scroll_offset |
| 080dd378 | copy_overlay_tile_row_to_palette | load_text_overlay_palette_variant |
| 080dd3a8 | init_overlay_struct_and_palette | init_overlay_struct_and_palette |
| 080dd430 | update_overlay_scroll_and_attr | set_text_overlay_bg_and_map_offset |
| 080dd464 | refresh_overlay_palette_row | refresh_overlay_palette_row |
| 080dd4ac | render_overlay_frame_with_palette_and_text | render_overlay_frame_with_palette_and_text |
| 080dd53c | text_overlay_create | text_overlay_create |

## 数据块分类

080dcafc..080dcb44共72B. 所有72byte地址全ROM raw/THUMB|1引用0, 独立25模块实际机器码解码入目标0; 全72Native状态未定义/无owner/无refs. 按§5.1登记, 不据bitmap代码形态建立入口, R4/Function/type动作0.

## 符号化计划

34EQ全部新slot binding:18槽使用16新global名,16槽复用6已有global名. 原global值/所有旧refs保留后追加34绑定. 段内34新增DATA/42保留DATA, 外部DD830/DD8B0/DDD90三槽仅DATA+ASCII EOL且保原DEFAULT名/ID/type, 不做未来R2. 110源USER+5目标USER均替换DEFAULT, EMPTY0. 16Fn改名/27PLATE(24owned+3external)/113EOL共140ASCII. Native dtype/derived/newDEFAULT/R4均0. GNU新增16numeric+3address, 另列2结构ROMlabel, 不改既有定义.

## 目标与复用

| 地址 | 名称 | 动作 |
|---|---|---|
| 02000000 | EWRAM_BASE | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 02006ed0 | gFontJpCtx | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 020363c0 | card_owned_presence_bitmap | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 03000040 | gPrng | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 03005850 | pack_ui_state | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 04000008 | BG0CNT | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 04000010 | BG0HOFS | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 04000012 | BG0VOFS | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 05000200 | OBJ_PALRAM_BASE | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 06010000 | OBJ_TILE_VRAM_BASE | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 06010040 | CARD_DESC_OBJ_TILE_BASE | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 06010420 | vram_obj_tile_base_10420 | CREATE_GLOBAL_USER_PRIMARY |
| 08000f40 | game_str_pointer_table | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 09ccd292 | name_o_palette_data+2 | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 09cede5c | text_overlay_frame_tile_resource_ptrs | CREATE_GLOBAL_USER_PRIMARY |
| 09cede60 | text_overlay_frame_palette_resource_ptrs | CREATE_GLOBAL_USER_PRIMARY |
| 09db9c10 | game_str_ja | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 09e4951c | pack_shop_scene_step_callbacks | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 09e49558 | obj_shape_size_flags_by_log2_tile_dims | CREATE_GLOBAL_USER_PRIMARY |
| 09e495a8 | pack_page_state_callbacks | CREATE_GLOBAL_USER_PRIMARY |
| 09e5e2e8 | pack_info_table | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |
| 09e5f854 | font_jp_base_table | PRESERVE_EXISTING_PRIMARY_OR_ABSENCE |

CEC8复用CARD_FRAME_OBJ_TILE_SLOT1既有EQ, 保06010020 DEFAULT身份及外部PARAM/source01表达式. 09CCD292保独立DEFAULT ID4611686018591806098/name_o_palette_data+2/ContainingDWORD290及原ref核心; Tiny仅DD378 owner名随改名, DE00C不变, DD3A4新增DATA单列.

## carve计划

矩阵9558..9578源码16u16=32B, index=(height_exp<<2)+width_exp,12合法OAM shape/size+4FFFF. 回调95A8..95B8源码3Fn+1/NULL=16B. Native9558/A8既有DWORD4及955AContaining9558保持, 9564/956C既有undefined2(2B)保持, 其余各cell实际DataAt/Containing逐项KEEP, 不建pointer/halfword/NULLDWORD/odd身份/cellDATA. 两base经批准target USER计划, incoming经literal-linkages/owner名投影; 其它cell无setter且所有既有outgoing ref核心保持. 完整64周界bytes及旧92word/16hword mask保持.

## R5/R6关键证据

C6BC selectedcount=UI+16,totalcost=UI+18; 标签使用OBJtile索引. CB44是cards-per-pack,51记录字段取3或5. CB54/CD7C资源variant取overlay+8,不取r1. DD164无affine/stretch, 矩阵为硬件shape/size. 字库10bit X-limit与BGtile索引分域. DD378复制palette并覆盖colors1..8; DD3A8加载variant0至PALRAM,非snapshot,地址用fullr3<<5而存row才截u16. DD5E4仅完整input==1置位,+20X/+22Y. 必要external PLATE仅DD5E4/F2A44/F2A60,不改其名/ABI/body. 完整逐槽/逐body file:line证据见本组slots/plates及primitive.

## R8与保护

PNG是ROM九个4bpp tiles/BGR555调色板及12合法矩阵的静态解码,不称运行截图. 六语言文本原字节保末尾空格. 图形header仅USER+GNU+DATA,不切既有blob/payload. 旧17四字段全量KEEP, 旧完成段/953A/8288/EntryPoint wire缺键与EXTERNAL原串保持. 38typedsource primary元数据投影,2326typed边拓扑/顺序/type/operand/source/primaryflags保持. 446旧pins前缀+66ANA+2CAMP分类承接,新增pins等实际renderer再算.

## 求助

无未决语义. 本方案待独立C1-C13, 不授权实施.

Primitive SHA256: d263c5965d01b20a66564bf981c59e832db4208d8a60b0d7eeb2a5881d49bbd6
