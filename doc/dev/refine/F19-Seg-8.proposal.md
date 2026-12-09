# Refine Proposal: F19-Seg-8 [080e61c0..080e7188)

当前语义提案，不授予模型、Native、Source或保存执行权限。

## 段测绘

11个既有Function、187WORD/187自动源名、raw0，逐byte Source重构4040B与ROM相同。当前Before为output/refine-run-20261130-f19/root-f19-seg8-full-before-manifest-v2.json，SHA256 1099eed32a8a8ec743f31331f1ed80dedc8211c8fb4cc887ecd3f1cc126746af。请求758Fn与working764分栏，全Program5417Fn保持。

## 数据块与结构化zero分类

12片结构化.zero共24B逐byte全ROM raw/Thumb|1命中0；当前Main/Tiny无入口/函数归属/出入边，原态保持，不新增§5.1。R4/type/newFn/carve均0，asm/rom.s整体KEEP。

## 符号化计划 R1/R2/R3

73EQ(45对象=38NEW+7REUSE)、95ADD/19PRESERVE；187source+25target共212个singleton DEFAULT转USER，无EMPTY。全部before/effective_before均为当前真B0。

| slot | value | action | symbol/label | ASCII EOL |
|---|---|---|---|---|
|080e6248|06015000|REF_ADD|06015000;notice_panel_obj_vram_source_6248|Notice-panel OBJ template destination06015000; retain the existing USER label.|
|080e624c|09cf447c|REF_ADD|09cf447c;menu_notice_panel_obj_tiles_source_624c|Notice-panel24x12 4bpp tile resource; tile_2d_row_copy uses24columns and12rows.|
|080e6250|02006ed0|REF_ADD|02006ed0;gfontjpctx_source_6250|Existing shared Japanese-font context; preserve its USER identity and data type.|
|080e6254|02000000|REF_ADD|02000000;ewram_base_source_6254|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e6258|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_6258|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e625c|09e5f854|REF_PRESERVE|09e5f854;font_jp_base_table_source_625c|Existing shared font-base pointer table; preserve its USER identity and reference/type core.|
|080e6260|06015020|REF_ADD|06015020;obj_tile_vram_281_source_6260|OBJ tile0281 at06015020; two-row text line-buffer commit destination.|
|080e6304|02029590|REF_PRESERVE|02029590;gmenustate_source_6304|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e6308|050003c0|REF_ADD|050003c0;obj_palette_bank_14_source_6308|OBJ palette bank14 at050003C0; palette-cycle copies and initialization use32bytes.|
|080e630c|09cf325c|REF_ADD|09cf325c;menu_obj_palette_cycle_frames_source_630c|OBJ palette-cycle resource; selected10frames have16colors and32-byte stride.|
|080e638c|03000040|REF_PRESERVE|03000040;gprng_source_638c|Existing shared engine base; the relevant offsets include BG scroll shadows, palette and OAM state.|
|080e6390|00000f21|EQ|MENU_SCENE_STATE_INIT_0F21;menu_scene_state_init_0f21_source_6390|Initialization value0F21 stored as a halfword at gPrng+174.|
|080e6394|02039eb0|REF_ADD|02039eb0;gsceneworkarea_source_6394|Existing scene work area supplied to reset_display_and_obj_vram.|
|080e6398|02029eb0|REF_ADD|02029eb0;gvijastate_source_6398|Existing shared context supplied to store_ewram_ctx_ptr_and_clear_mode_flags.|
|080e639c|04000008|REF_PRESERVE|04000008;bg0cnt_source_639c|BG0CNT hardware register; successive halfword stores configure all four BG layers.|
|080e63a0|00000185|EQ|MENU_BG1CNT_INIT;menu_bg1cnt_init_source_63a0|BG1CNT=0185: priority1,charbase1,8bpp,screenblock1.|
|080e63a4|00000307|EQ|DUEL_FIELD_BGCNT3_INIT;duel_field_bgcnt3_init_source_63a4|BG3CNT=0307: priority3,charbase1,4bpp,screenblock3; reuse the exact existing register value.|
|080e63a8|06004000|REF_ADD|06004000;bg_charblock1_base_source_63a8|BG character base1 at06004000; retain the existing legacy USER BG_CHAR_VRAM_CB2 identity.|
|080e63ac|06010000|REF_ADD|06010000;obj_tile_vram_base_source_63ac|OBJ tile VRAM base06010000; copy/clear lengths are bytes as proven by the shared callees.|
|080e63b0|02029590|REF_PRESERVE|02029590;gmenustate_source_63b0|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e63e8|09cf006c|REF_ADD|09cf006c;menu_base_bg_bundle_4bpp_source_63e8|4bpp BG bundle with palette/tile/map headers; resource bytes and Native data type are preserved.|
|080e63ec|05000040|REF_ADD|05000040;bg_palette_color_32_base_source_63ec|BG palette color32 base05000040; copy32bytes from the paired resource.|
|080e63f0|09cf203c|REF_ADD|09cf203c;menu_bg_palette_bank2_resource_source_63f0|16-color BG palette resource; copy32bytes to BG palette color32.|
|080e63f4|050003e0|REF_ADD|050003e0;obj_palette_bank_15_source_63f4|OBJ palette bank15 at050003E0; copy32bytes from the paired resource.|
|080e63f8|09cf8074|REF_ADD|09cf8074;menu_fixed_obj_palette_source_63f8|Fixed16-color OBJ palette resource; copy32bytes to bank15.|
|080e63fc|06010000|REF_ADD|06010000;obj_tile_vram_base_source_63fc|OBJ tile VRAM base06010000; copy/clear lengths are bytes as proven by the shared callees.|
|080e6400|09cf8094|REF_ADD|09cf8094;menu_fixed_obj_tiles_source_6400|Fixed OBJ tile resource; copy2048bytes to06010000.|
|080e652c|06010000|REF_ADD|06010000;obj_tile_vram_base_source_652c|OBJ tile VRAM base06010000; copy/clear lengths are bytes as proven by the shared callees.|
|080e6530|09cf0b44|REF_ADD|09cf0b44;menu_list_bg_bundle_4bpp_source_6530|4bpp list BG bundle with palette/tile/map headers; no carve or Native type action.|
|080e6534|09cf1c24|REF_ADD|09cf1c24;menu_list_aux_bg_bundle_4bpp_source_6534|4bpp auxiliary BG bundle; its static map contains the flat fill shown by actual R8.|
|080e6538|050003e0|REF_ADD|050003e0;obj_palette_bank_15_source_6538|OBJ palette bank15 at050003E0; copy32bytes from the paired resource.|
|080e653c|09cf8074|REF_ADD|09cf8074;menu_fixed_obj_palette_source_653c|Fixed16-color OBJ palette resource; copy32bytes to bank15.|
|080e6540|09cf8094|REF_ADD|09cf8094;menu_fixed_obj_tiles_source_6540|Fixed OBJ tile resource; copy2048bytes to06010000.|
|080e6544|050003c0|REF_ADD|050003c0;obj_palette_bank_14_source_6544|OBJ palette bank14 at050003C0; palette-cycle copies and initialization use32bytes.|
|080e6548|09cf325c|REF_ADD|09cf325c;menu_obj_palette_cycle_frames_source_6548|OBJ palette-cycle resource; selected10frames have16colors and32-byte stride.|
|080e654c|050003a0|REF_ADD|050003a0;obj_palette_bank_13_source_654c|OBJ palette bank13 at050003A0; the caller uploads the notice-panel palette.|
|080e6550|09cf445c|REF_ADD|09cf445c;menu_notice_obj_palette_source_6550|Notice-panel16-color OBJ palette; copy32bytes to bank13.|
|080e6554|06010800|REF_ADD|06010800;shared_obj_tile_vram_base_source_6554|Shared OBJ tile-bank upload base06010800; preserve the existing USER label and type.|
|080e6558|09cf345c|REF_ADD|09cf345c;menu_shared_obj_tile_resource_source_6558|Shared OBJ tile resource; copy4096bytes to06010800.|
|080e655c|03000040|REF_PRESERVE|03000040;gprng_source_655c|Existing shared engine base; the relevant offsets include BG scroll shadows, palette and OAM state.|
|080e6560|080e6295|REF_ADD|080e6295;menu_palette_cycle_callback_source_6560|Thumb callback advance_menu_obj_palette_cycle+1, installed at gPrng+1F4; keep odd value and existing DEFAULT target identity.|
|080e6564|02006ed0|REF_ADD|02006ed0;gfontjpctx_source_6564|Existing shared Japanese-font context; preserve its USER identity and data type.|
|080e6568|02000000|REF_ADD|02000000;ewram_base_source_6568|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e656c|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_656c|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e6570|09e5f854|REF_PRESERVE|09e5f854;font_jp_base_table_source_6570|Existing shared font-base pointer table; preserve its USER identity and reference/type core.|
|080e6574|00008001|EQ|TEXT_RENDER_COLOR_MODE_1;text_render_color_mode_1_source_6574|Text-render packed parameter8001; reuse TEXT_RENDER_COLOR_MODE_1.|
|080e6578|02029590|REF_PRESERVE|02029590;gmenustate_source_6578|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e657c|06011100|REF_ADD|06011100;obj_tile_vram_088_source_657c|OBJ tile0088 at06011100; menu title line-buffer output destination.|
|080e6580|0000fffc|EQ|MENU_BG1_HOFS_MINUS4;menu_bg1_hofs_minus4_source_6580|BG1 horizontal-scroll shadow initial value-4 at gPrng+1E2; this is a store value, not an AND mask or sentinel.|
|080e6584|09cf687c|REF_ADD|09cf687c;menu_preview_bg_bundle_8bpp_source_6584|8bpp BG preview bundle; static88x64 map shows the question-mark image, without a runtime-screen claim.|
|080e65bc|02029590|REF_PRESERVE|02029590;gmenustate_source_65bc|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e660c|06011a00|REF_ADD|06011a00;obj_tile_vram_0d0_source_660c|OBJ tile00D0 at06011A00; challenge-confirmation text panel destination.|
|080e6610|02000000|REF_ADD|02000000;ewram_base_source_6610|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e6614|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_6614|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e6618|09dc0048|REF_ADD|09dc0048;challenge_prompt_ja_source_6618|Japanese challenge prompt text; selected by gSettings low3bits.|
|080e661c|0003ab4a|EQ|CHALLENGE_PROMPT_ES_TEXT_DELTA;challenge_prompt_es_text_delta_source_661c|Spanish challenge-prompt offset3AB4A relative to Japanese prompt base09DC0048.|
|080e6624|09deefc0|REF_ADD|09deefc0;challenge_prompt_it_source_6624|Italian challenge prompt text; selected by gSettings low3bits.|
|080e662c|09de2b0e|REF_ADD|09de2b0e;challenge_prompt_fr_source_662c|French challenge prompt text; selected by gSettings low3bits.|
|080e6634|09dd6790|REF_ADD|09dd6790;challenge_prompt_de_source_6634|German challenge prompt text; selected by gSettings low3bits.|
|080e6670|09dcae26|REF_ADD|09dcae26;challenge_prompt_en_source_6670|English challenge prompt: Will you challenge? text; selected by gSettings low3bits.|
|080e6674|02000000|REF_ADD|02000000;ewram_base_source_6674|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e6678|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_6678|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e667c|09dc0048|REF_ADD|09dc0048;challenge_prompt_ja_source_667c|Japanese challenge prompt text; selected by gSettings low3bits.|
|080e6680|0003ab4a|EQ|CHALLENGE_PROMPT_ES_TEXT_DELTA;challenge_prompt_es_text_delta_source_6680|Spanish challenge-prompt offset3AB4A relative to Japanese prompt base09DC0048.|
|080e6688|09deefc0|REF_ADD|09deefc0;challenge_prompt_it_source_6688|Italian challenge prompt text; selected by gSettings low3bits.|
|080e6690|09de2b0e|REF_ADD|09de2b0e;challenge_prompt_fr_source_6690|French challenge prompt text; selected by gSettings low3bits.|
|080e6698|09dd6790|REF_ADD|09dd6790;challenge_prompt_de_source_6698|German challenge prompt text; selected by gSettings low3bits.|
|080e66d0|09dcae26|REF_ADD|09dcae26;challenge_prompt_en_source_66d0|English challenge prompt: Will you challenge? text; selected by gSettings low3bits.|
|080e66d4|00008001|EQ|TEXT_RENDER_COLOR_MODE_1;text_render_color_mode_1_source_66d4|Text-render packed parameter8001; reuse TEXT_RENDER_COLOR_MODE_1.|
|080e66d8|02000000|REF_ADD|02000000;ewram_base_source_66d8|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e66dc|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_66dc|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e66e0|09dc0048|REF_ADD|09dc0048;challenge_prompt_ja_source_66e0|Japanese challenge prompt text; selected by gSettings low3bits.|
|080e66e4|0003ab4a|EQ|CHALLENGE_PROMPT_ES_TEXT_DELTA;challenge_prompt_es_text_delta_source_66e4|Spanish challenge-prompt offset3AB4A relative to Japanese prompt base09DC0048.|
|080e66ec|09deefc0|REF_ADD|09deefc0;challenge_prompt_it_source_66ec|Italian challenge prompt text; selected by gSettings low3bits.|
|080e66f4|09de2b0e|REF_ADD|09de2b0e;challenge_prompt_fr_source_66f4|French challenge prompt text; selected by gSettings low3bits.|
|080e66fc|09dd6790|REF_ADD|09dd6790;challenge_prompt_de_source_66fc|German challenge prompt text; selected by gSettings low3bits.|
|080e6734|09dcae26|REF_ADD|09dcae26;challenge_prompt_en_source_6734|English challenge prompt: Will you challenge? text; selected by gSettings low3bits.|
|080e6738|02000000|REF_ADD|02000000;ewram_base_source_6738|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e673c|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_673c|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e6740|09dbfce6|REF_ADD|09dbfce6;game_str_ja_0817_source_6740|Japanese YES text; selected by gSettings low3bits.|
|080e6744|0003ab0e|EQ|YES_CHOICE_ES_TEXT_DELTA;yes_choice_es_text_delta_source_6744|Spanish YES text offset3AB0E relative to Japanese YES base09DBFCE6.|
|080e674c|09deec0a|REF_ADD|09deec0a;game_str_it_0817_source_674c|Italian YES text; selected by gSettings low3bits.|
|080e6754|09de276e|REF_ADD|09de276e;game_str_fr_0817_source_6754|French YES text; selected by gSettings low3bits.|
|080e675c|09dd63ee|REF_ADD|09dd63ee;game_str_de_0817_source_675c|German YES text; selected by gSettings low3bits.|
|080e6798|09dcab1e|REF_ADD|09dcab1e;game_str_en_0817_source_6798|English YES text; selected by gSettings low3bits.|
|080e679c|02000000|REF_ADD|02000000;ewram_base_source_679c|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e67a0|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_67a0|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e67a4|09dbfce6|REF_ADD|09dbfce6;game_str_ja_0817_source_67a4|Japanese YES text; selected by gSettings low3bits.|
|080e67a8|0003ab0e|EQ|YES_CHOICE_ES_TEXT_DELTA;yes_choice_es_text_delta_source_67a8|Spanish YES text offset3AB0E relative to Japanese YES base09DBFCE6.|
|080e67b0|09deec0a|REF_ADD|09deec0a;game_str_it_0817_source_67b0|Italian YES text; selected by gSettings low3bits.|
|080e67b8|09de276e|REF_ADD|09de276e;game_str_fr_0817_source_67b8|French YES text; selected by gSettings low3bits.|
|080e67c0|09dd63ee|REF_ADD|09dd63ee;game_str_de_0817_source_67c0|German YES text; selected by gSettings low3bits.|
|080e67f8|09dcab1e|REF_ADD|09dcab1e;game_str_en_0817_source_67f8|English YES text; selected by gSettings low3bits.|
|080e67fc|00008008|EQ|CARD_DESC_RENDER_PARAM;card_desc_render_param_source_67fc|Text-render packed parameter8008 for the YES/NO first pass; mode7 is the second pass.|
|080e6800|02000000|REF_ADD|02000000;ewram_base_source_6800|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e6804|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_6804|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e6808|09dbfce6|REF_ADD|09dbfce6;game_str_ja_0817_source_6808|Japanese YES text; selected by gSettings low3bits.|
|080e680c|0003ab0e|EQ|YES_CHOICE_ES_TEXT_DELTA;yes_choice_es_text_delta_source_680c|Spanish YES text offset3AB0E relative to Japanese YES base09DBFCE6.|
|080e6814|09deec0a|REF_ADD|09deec0a;game_str_it_0817_source_6814|Italian YES text; selected by gSettings low3bits.|
|080e681c|09de276e|REF_ADD|09de276e;game_str_fr_0817_source_681c|French YES text; selected by gSettings low3bits.|
|080e6824|09dd63ee|REF_ADD|09dd63ee;game_str_de_0817_source_6824|German YES text; selected by gSettings low3bits.|
|080e685c|09dcab1e|REF_ADD|09dcab1e;game_str_en_0817_source_685c|English YES text; selected by gSettings low3bits.|
|080e6860|02000000|REF_ADD|02000000;ewram_base_source_6860|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e6864|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_6864|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e6868|09dbfcec|REF_ADD|09dbfcec;game_str_ja_0818_source_6868|Japanese NO text; selected by gSettings low3bits.|
|080e686c|0003ab0c|EQ|NO_CHOICE_ES_TEXT_DELTA;no_choice_es_text_delta_source_686c|Spanish NO text offset3AB0C relative to Japanese NO base09DBFCEC.|
|080e6874|09deec0e|REF_ADD|09deec0e;game_str_it_0818_source_6874|Italian NO text; selected by gSettings low3bits.|
|080e687c|09de2772|REF_ADD|09de2772;game_str_fr_0818_source_687c|French NO text; selected by gSettings low3bits.|
|080e6884|09dd63f2|REF_ADD|09dd63f2;game_str_de_0818_source_6884|German NO text; selected by gSettings low3bits.|
|080e68c0|09dcab22|REF_ADD|09dcab22;game_str_en_0818_source_68c0|English NO text; selected by gSettings low3bits.|
|080e68c4|02000000|REF_ADD|02000000;ewram_base_source_68c4|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e68c8|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_68c8|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e68cc|09dbfcec|REF_ADD|09dbfcec;game_str_ja_0818_source_68cc|Japanese NO text; selected by gSettings low3bits.|
|080e68d0|0003ab0c|EQ|NO_CHOICE_ES_TEXT_DELTA;no_choice_es_text_delta_source_68d0|Spanish NO text offset3AB0C relative to Japanese NO base09DBFCEC.|
|080e68d8|09deec0e|REF_ADD|09deec0e;game_str_it_0818_source_68d8|Italian NO text; selected by gSettings low3bits.|
|080e68e0|09de2772|REF_ADD|09de2772;game_str_fr_0818_source_68e0|French NO text; selected by gSettings low3bits.|
|080e68e8|09dd63f2|REF_ADD|09dd63f2;game_str_de_0818_source_68e8|German NO text; selected by gSettings low3bits.|
|080e6920|09dcab22|REF_ADD|09dcab22;game_str_en_0818_source_6920|English NO text; selected by gSettings low3bits.|
|080e6924|00008008|EQ|CARD_DESC_RENDER_PARAM;card_desc_render_param_source_6924|Text-render packed parameter8008 for the YES/NO first pass; mode7 is the second pass.|
|080e6928|02000000|REF_ADD|02000000;ewram_base_source_6928|EWRAM base; combine with the separate GSETTINGS_OFFSET literal for language selection.|
|080e692c|00006c2c|EQ|GSETTINGS_OFFSET;gsettings_offset_source_692c|Offset6C2C added to the separately loaded EWRAM base to read gSettings language low3bits.|
|080e6930|09dbfcec|REF_ADD|09dbfcec;game_str_ja_0818_source_6930|Japanese NO text; selected by gSettings low3bits.|
|080e6934|0003ab0c|EQ|NO_CHOICE_ES_TEXT_DELTA;no_choice_es_text_delta_source_6934|Spanish NO text offset3AB0C relative to Japanese NO base09DBFCEC.|
|080e693c|09deec0e|REF_ADD|09deec0e;game_str_it_0818_source_693c|Italian NO text; selected by gSettings low3bits.|
|080e6944|09de2772|REF_ADD|09de2772;game_str_fr_0818_source_6944|French NO text; selected by gSettings low3bits.|
|080e694c|09dd63f2|REF_ADD|09dd63f2;game_str_de_0818_source_694c|German NO text; selected by gSettings low3bits.|
|080e696c|09dcab22|REF_ADD|09dcab22;game_str_en_0818_source_696c|English NO text; selected by gSettings low3bits.|
|080e6970|06011a00|REF_ADD|06011a00;obj_tile_vram_0d0_source_6970|OBJ tile00D0 at06011A00; challenge-confirmation text panel destination.|
|080e6af0|02029590|REF_PRESERVE|02029590;gmenustate_source_6af0|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e6af4|0000f80f|EQ|OAM_ATTR2_TILE00F_PRIO2_PAL15;oam_attr2_tile00f_prio2_pal15_source_6af4|Packed OAM attribute2 F80F: tile00F,priority2,palette15.|
|080e6af8|0000f810|EQ|OAM_ATTR2_TILE010_PRIO2_PAL15;oam_attr2_tile010_prio2_pal15_source_6af8|Packed OAM attribute2 F810: tile010,priority2,palette15.|
|080e6afc|0000f811|EQ|OAM_ATTR2_TILE011_PRIO2_PAL15;oam_attr2_tile011_prio2_pal15_source_6afc|Packed OAM attribute2 F811: tile011,priority2,palette15.|
|080e6b00|0000fc15|EQ|OAM_ATTR2_TILE015_PRIO3_PAL15;oam_attr2_tile015_prio3_pal15_source_6b00|Packed OAM attribute2 FC15: tile015,priority3,palette15.|
|080e6b04|0000fc16|EQ|OAM_ATTR2_TILE016_PRIO3_PAL15;oam_attr2_tile016_prio3_pal15_source_6b04|Packed OAM attribute2 FC16: tile016,priority3,palette15.|
|080e6b08|0000fc17|EQ|OAM_ATTR2_TILE017_PRIO3_PAL15;oam_attr2_tile017_prio3_pal15_source_6b08|Packed OAM attribute2 FC17: tile017,priority3,palette15.|
|080e6b0c|006c0060|EQ|OAM_PACKED_XY_X96_Y108;oam_packed_xy_x96_y108_source_6b0c|Packed OAM XY: X=96,Y=108; retain the original32bit value.|
|080e6b10|006c00a0|EQ|OAM_PACKED_XY_X160_Y108;oam_packed_xy_x160_y108_source_6b10|Packed OAM XY: X=160,Y=108; retain the original32bit value.|
|080e6b14|00000c28|EQ|OAM_TILE_STEP_ARG_PRIO3_BASE028;oam_tile_step_arg_prio3_base028_source_6b14|Packed attribute2 base0C28 passed to write_oam_entry_with_tile_inc; priority3,base tile028.|
|080e6b18|006c00e0|EQ|OAM_PACKED_XY_X224_Y108;oam_packed_xy_x224_y108_source_6b18|Packed OAM XY: X=224,Y=108; retain the original32bit value.|
|080e6b1c|00008080|EQ|OAM_PACKED_TALL_16X32_ATTR;oam_packed_tall_16x32_attr_source_6b1c|Packed OAM flags8080: vertical shape,size2(16x32),4bpp.|
|080e6b20|008c00e0|EQ|OAM_PACKED_XY_X224_Y140;oam_packed_xy_x224_y140_source_6b20|Packed OAM XY: X=224,Y=140; retain the original32bit value.|
|080e6ba0|02029590|REF_PRESERVE|02029590;gmenustate_source_6ba0|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e6ba4|03000040|REF_PRESERVE|03000040;gprng_source_6ba4|Existing shared engine base; the relevant offsets include BG scroll shadows, palette and OAM state.|
|080e6ba8|09e5ec44|REF_ADD|09e5ec44;menu_scroll_offset_table_source_6ba8|u16 menu scroll-offset lookup base; owned consumers apply24-byte row stride and2-byte phase stride.|
|080e6bd8|03000040|REF_PRESERVE|03000040;gprng_source_6bd8|Existing shared engine base; the relevant offsets include BG scroll shadows, palette and OAM state.|
|080e6c94|02029590|REF_PRESERVE|02029590;gmenustate_source_6c94|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e6c98|09e5ec44|REF_ADD|09e5ec44;menu_scroll_offset_table_source_6c98|u16 menu scroll-offset lookup base; owned consumers apply24-byte row stride and2-byte phase stride.|
|080e6c9c|0000f088|EQ|OAM_ATTR2_TILE088_PRIO0_PAL15;oam_attr2_tile088_prio0_pal15_source_6c9c|Packed OAM attribute2 F088: tile088,priority0,palette15.|
|080e6ca0|0300024c|REF_ADD|0300024c;tick_campaign_card_selector_oam_attr_buf_source_6ca0|Existing phase halfword; marker mode3 reads bits5:4, not a new OAM buffer allocation.|
|080e6cb8|0000f002|EQ|OAM_ATTR2_TILE002_PRIO0_PAL15;oam_attr2_tile002_prio0_pal15_source_6cb8|Packed OAM attribute2 F002: tile002,priority0,palette15.|
|080e6ccc|0000f004|EQ|OAM_ATTR2_TILE004_PRIO0_PAL15;oam_attr2_tile004_prio0_pal15_source_6ccc|Packed OAM attribute2 F004: tile004,priority0,palette15.|
|080e6cf8|f0060000|EQ|MENU_CURSOR_ATTR2_BASE_F006_HIGH16;menu_cursor_attr2_base_f006_high16_source_6cf8|Attribute2 baseF006 in the high halfword; phase bits5:4 select offsets0,2,4,6.|
|080e6d34|0000f002|EQ|OAM_ATTR2_TILE002_PRIO0_PAL15;oam_attr2_tile002_prio0_pal15_source_6d34|Packed OAM attribute2 F002: tile002,priority0,palette15.|
|080e6d54|0000f004|EQ|OAM_ATTR2_TILE004_PRIO0_PAL15;oam_attr2_tile004_prio0_pal15_source_6d54|Packed OAM attribute2 F004: tile004,priority0,palette15.|
|080e6ebc|03000040|REF_PRESERVE|03000040;gprng_source_6ebc|Existing shared engine base; the relevant offsets include BG scroll shadows, palette and OAM state.|
|080e6ec0|f0060000|EQ|MENU_CURSOR_ATTR2_BASE_F006_HIGH16;menu_cursor_attr2_base_f006_high16_source_6ec0|Attribute2 baseF006 in the high halfword; phase bits5:4 select offsets0,2,4,6.|
|080e6ec4|02029590|REF_PRESERVE|02029590;gmenustate_source_6ec4|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e6ec8|0000ec40|EQ|OAM_ATTR2_TILE040_PRIO3_PAL14;oam_attr2_tile040_prio3_pal14_source_6ec8|Packed OAM attribute2 EC40: tile040,priority3,palette14.|
|080e6ecc|ec440000|EQ|MENU_CURSOR_ATTR2_BASE_EC44_HIGH16;menu_cursor_attr2_base_ec44_high16_source_6ecc|Attribute2 baseEC44 in the high halfword; adding piece<<18 yields attribute2 EC44+4*piece.|
|080e6ed0|0000ec5c|EQ|OAM_ATTR2_TILE05C_PRIO3_PAL14;oam_attr2_tile05c_prio3_pal14_source_6ed0|Packed OAM attribute2 EC5C: tile05C,priority3,palette14.|
|080e6ed4|001400e8|EQ|OAM_PACKED_XY_X232_Y20;oam_packed_xy_x232_y20_source_6ed4|Packed OAM XY: X=232,Y=20; retain the original32bit value.|
|080e6ed8|0000fc1b|EQ|OAM_ATTR2_TILE01B_PRIO3_PAL15;oam_attr2_tile01b_prio3_pal15_source_6ed8|Packed OAM attribute2 FC1B: tile01B,priority3,palette15.|
|080e6edc|004400e8|EQ|OAM_PACKED_XY_X232_Y68;oam_packed_xy_x232_y68_source_6edc|Packed OAM XY: X=232,Y=68; retain the original32bit value.|
|080e6ee0|0000fc3b|EQ|OAM_ATTR2_TILE03B_PRIO3_PAL15;oam_attr2_tile03b_prio3_pal15_source_6ee0|Packed OAM attribute2 FC3B: tile03B,priority3,palette15.|
|080e6ee4|0000d280|EQ|OAM_ATTR2_TILE280_PRIO0_PAL13;oam_attr2_tile280_prio0_pal13_source_6ee4|Packed OAM attribute2 D280: tile280,priority0,palette13.|
|080e6ee8|0000d288|EQ|OAM_ATTR2_TILE288_PRIO0_PAL13;oam_attr2_tile288_prio0_pal13_source_6ee8|Packed OAM attribute2 D288: tile288,priority0,palette13.|
|080e6eec|0000d290|EQ|OAM_ATTR2_TILE290_PRIO0_PAL13;oam_attr2_tile290_prio0_pal13_source_6eec|Packed OAM attribute2 D290: tile290,priority0,palette13.|
|080e6ef0|000040c0|EQ|OAM_PACKED_WIDE_64X32_ATTR;oam_packed_wide_64x32_attr_source_6ef0|Packed OAM flags40C0: horizontal shape,size3(64x32),4bpp through the actual OAM emitter.|
|080e6ef4|0000d380|EQ|OAM_ATTR2_TILE380_PRIO0_PAL13;oam_attr2_tile380_prio0_pal13_source_6ef4|Packed OAM attribute2 D380: tile380,priority0,palette13.|
|080e6ef8|0000d388|EQ|OAM_ATTR2_TILE388_PRIO0_PAL13;oam_attr2_tile388_prio0_pal13_source_6ef8|Packed OAM attribute2 D388: tile388,priority0,palette13.|
|080e6efc|0000d390|EQ|OAM_ATTR2_TILE390_PRIO0_PAL13;oam_attr2_tile390_prio0_pal13_source_6efc|Packed OAM attribute2 D390: tile390,priority0,palette13.|
|080e7078|ffd00000|EQ|MENU_CURSOR_Y_BIAS_MINUS48_HIGH16;menu_cursor_y_bias_minus48_high16_source_7078|Signed Y-coordinate bias-48 in the upper halfword, added to8*notice phase.|
|080e707c|0000d280|EQ|OAM_ATTR2_TILE280_PRIO0_PAL13;oam_attr2_tile280_prio0_pal13_source_707c|Packed OAM attribute2 D280: tile280,priority0,palette13.|
|080e7080|0000d288|EQ|OAM_ATTR2_TILE288_PRIO0_PAL13;oam_attr2_tile288_prio0_pal13_source_7080|Packed OAM attribute2 D288: tile288,priority0,palette13.|
|080e7084|0000d290|EQ|OAM_ATTR2_TILE290_PRIO0_PAL13;oam_attr2_tile290_prio0_pal13_source_7084|Packed OAM attribute2 D290: tile290,priority0,palette13.|
|080e7088|000040c0|EQ|OAM_PACKED_WIDE_64X32_ATTR;oam_packed_wide_64x32_attr_source_7088|Packed OAM flags40C0: horizontal shape,size3(64x32),4bpp through the actual OAM emitter.|
|080e708c|0000d380|EQ|OAM_ATTR2_TILE380_PRIO0_PAL13;oam_attr2_tile380_prio0_pal13_source_708c|Packed OAM attribute2 D380: tile380,priority0,palette13.|
|080e7090|0000d388|EQ|OAM_ATTR2_TILE388_PRIO0_PAL13;oam_attr2_tile388_prio0_pal13_source_7090|Packed OAM attribute2 D388: tile388,priority0,palette13.|
|080e7094|0000d390|EQ|OAM_ATTR2_TILE390_PRIO0_PAL13;oam_attr2_tile390_prio0_pal13_source_7094|Packed OAM attribute2 D390: tile390,priority0,palette13.|
|080e7098|02029590|REF_PRESERVE|02029590;gmenustate_source_7098|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e709c|fffff140|EQ|MENU_CURSOR_ATTR2_DELTA_MINUS_0EC0;menu_cursor_attr2_delta_minus_0ec0_source_709c|Signed arithmetic offset-0EC0; low16 becomes attribute2 F140+128*row+4*piece.|
|080e70a0|09e5eca4|REF_ADD|09e5eca4;menu_confirmation_slide_y_table_source_70a0|u16 confirmation-slide Y lookup; consumer uses two24-byte rows selected by menu+2A bit5.|
|080e70a4|0000e080|EQ|OAM_ATTR2_TILE080_PRIO0_PAL14;oam_attr2_tile080_prio0_pal14_source_70a4|Packed OAM attribute2 E080: tile080,priority0,palette14.|
|080e70a8|0000e084|EQ|OAM_ATTR2_TILE084_PRIO0_PAL14;oam_attr2_tile084_prio0_pal14_source_70a8|Packed OAM attribute2 E084: tile084,priority0,palette14.|
|080e70e8|02029590|REF_PRESERVE|02029590;gmenustate_source_70e8|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e7178|02029590|REF_PRESERVE|02029590;gmenustate_source_7178|Existing menu state; consumers use the exact byte/halfword offsets in the function evidence.|
|080e717c|fffffc7f|EQ|MENU_SELECTION_BITS9_7_CLEAR_MASK;menu_selection_bits9_7_clear_mask_source_717c|Clear bits9:7 of u16(menu+28) before inserting the updated3bit visible-row index.|

## FUNC_RENAME / PLATE (R5/R6)

Preserve ABI/return/parameters/signature_source/body/context/flags/IDs. Project only approved Function-name tokens in prototypes and identity display fields.

- 080e61c0 render_card_name_and_rarity_to_bg -> render_two_text_rows_to_obj_panel; indeg=2; high.
- 080e6264 upload_pack_sprite_tiles_by_parity -> load_menu_preview_bg_bundle_by_parity; indeg=4; high.
- 080e6294 tick_pack_palette_cycle -> advance_menu_obj_palette_cycle; indeg=0; high.
- 080e6310 init_scene_pack_hardware_regs -> init_menu_bg_registers_and_vram; indeg=4; high.
- 080e63b4 load_pack_ui_tiles_and_palettes -> load_menu_bg_and_obj_base_resources; indeg=3; high.
- 080e6404 init_pack_card_list_vram_and_sprites -> init_menu_entry_list_graphics; indeg=1; high.
- 080e65c0 render_card_type_label_to_bg -> render_challenge_confirmation_to_obj_vram; indeg=1; high.
- 080e6974 write_pack_list_scrollbar_oam -> write_menu_list_frame_oam; indeg=7; high.
- 080e6b24 sync_scroll_highlight_to_gprng -> sync_menu_bg_vertical_scroll_shadows; indeg=3; high.
- 080e6bdc render_pack_scroll_cursor_oam -> write_menu_list_and_dialog_oam; indeg=3; high.
- 080e70ac tick_pack_scroll_position_fields -> advance_menu_scroll_position_fields; indeg=1; high.

### 080e61c0 render_two_text_rows_to_obj_panel

```text
Copy the24x12-tile template09CF447C to OBJ06015000. Select the shared font from gSettings language, then draw the two supplied strings: first at x=88-3*byte_length,y=6; second at x=0,y=24. Commit the line buffer at OBJ06015020. The caller supplies localized notices; these are not card-name/rarity fields. Existing ABI and body are preserved.
```

### 080e6264 load_menu_preview_bg_bundle_by_parity

```text
Load an8bpp BG bundle supplied in r1. With p=r0&1, call the legacy-named upload_sprite_tiles_to_obj_vram_with_pal using map-cell base0540+12*p, palette-color/index offset32+64*p, and32-byte tile-slot base0046+00DC*p. The callee writes BG character/map VRAM and BG palette RAM; this wrapper does not use slot/2 or write OAM.
```

### 080e6294 advance_menu_obj_palette_cycle

```text
Advance the byte at gMenuState+30: high nibble=(old_high+1)&3, preserving the low nibble until high wraps to0. On wrap, set low=((old_low+1)&15)%10 and copy32bytes from09CF325C+32*low to OBJ palette050003C0. Other ticks perform no palette copy. The high field is modulo4, not16, and the copy/stride is32bytes.
```

### 080e6310 init_menu_bg_registers_and_vram

```text
Set gPrng+174=0F21 and DISPCNT=0; reset the shared display/work contexts. Set BG0..3CNT to0004/0185/0206/0307, all using character base1; only BG1 selects8bpp. Reset scroll/palette state and clear byte ranges06004000..0600C000,06000000..06002000,06010000..06018000. Finally clear bit0 of gMenuState+2A. Calls retain their current external names and ABI.
```

### 080e63b4 load_menu_bg_and_obj_base_resources

```text
Load the4bpp BG bundle09CF006C with map-cell base0C00, palette-color offset16 and32-byte tile-slot base2. Copy32bytes09CF203C to BG palette05000040,32bytes09CF8074 to OBJ palette050003E0, and2048bytes09CF8094 to OBJ06010000. The legacy load_pack_tile_and_map_to_vram call takes the resource in r3.
```

### 080e6404 init_menu_entry_list_graphics

```text
Initialize menu-list graphics. Clear32768bytes at OBJ06010000; load BG bundles09CF0B44/09CF1C24, OBJ palettes13/14/15 and the shared OBJ tile banks. Install advance_menu_obj_palette_cycle+1 at gPrng+1F4 and select the shared font. Draw the title and five entry names, set BG1 HOFS shadow=-4 and BG2 VOFS shadow=u8(menu+26), load a parity-selected preview bundle, and draw the selected record panel. Existing callbacks and ABI are preserved.
```

### 080e65c0 render_challenge_confirmation_to_obj_vram

```text
Build the localized challenge-confirmation panel at OBJ06011A00. Clear512bytes at06011A00+i*1024 for i=0..3 and initialize the16x4 line buffer. Select prompt/YES/NO by gSettings low3bits. Draw each string twice: prompt x=64-3*len,y=1 with modes8001/7; YES x=32-3*len and NO x=96-3*len,y=19 with modes8008/7. Commit to06011A00. Lengths are byte counts; no incoming choice argument is read.
```

### 080e6974 write_menu_list_frame_oam

```text
Append menu-list frame OAM shadow entries using fixed cap/middle tiles and five-piece middle loops. The first Y is menu+0A+6; an optional second Y is16*(((menu+0B)>>4&7)+1)+6+((u16(menu+0F)>>2)&255), enabled by menu+0E bit0. Emit a second layer through write_obj_attr_packed. When menu+0E bit1 is set, append four additional tile-increment entries. Packed flags and attribute2 values remain distinct.
```

### 080e6b24 sync_menu_bg_vertical_scroll_shadows

```text
Synchronize BG vertical-scroll shadows at gPrng+1E8/+1EA/+1EC/+1EE. If (u8(menu+2A)&0x24)==0x24, let p=(u16(+2A)>>6)&15 and r=(u16(+28)>>7)&7. Set BG0/1/3 VOFS shadows to u16(table09E5EC44+0x48+2*p); set BG2 VOFS to u8(menu+26)+u16(table+24*r+2*p). Otherwise set BG0/1/3 shadows to0 and BG2 to u8(menu+26). Table type, shared-base identity and function ABI are preserved.
```

### 080e6bdc write_menu_list_and_dialog_oam

```text
Append OAM shadow entries for the menu list and its dialogs. Derive scroll offsets from menu+2A/+28 and table09E5EC44. Conditionally draw row markers using the menu+20 validation callback, the current highlight and up/down indicators. Draw the six-piece notice panel while menu+2E is1..17; draw preview markers and, when the phase field is nonzero, two rows of seven text pieces plus sliding confirmation controls. A null callback skips only its marker section.
```

### 080e70ac advance_menu_scroll_position_fields

```text
Advance menu scroll motion while menu+29 bits6:3 are nonzero. With signed step=menu+2C, bit2 set updates +26 by8*step and +25 bystep, then syncs BG VOFS shadows; bit2 clear updates +27 by8*step. Decrement the4bit countdown modulo16. On its final tick, update +28 low7bits modulo128; if bit2 is clear, also update +28 bits9:7 modulo8 and set +27=16*(row+1). Clear +2C. Return1 on all active ticks including the final tick, and0 only when idle.
```

### 080e7188 tick_pack_scroll_cursor_input

```text
Refresh the list cursor. When transition bits3:6 at menu+29 are clear, bound previous/next input by the selected7bit index and count, set signed step at+2c, and preload an adjacent entry name via render_menu_entry_name_and_bg_tilemap when the packed intra-window position requires it. Mark an active transition and call advance_menu_scroll_position_fields; preserve its returned value.
```

### 080e7370 init_pack_scene_display

```text
On the first call, set gMenuState+24 bit0, call init_menu_bg_registers_and_vram and init_menu_entry_list_graphics, then return0. Later calls OR0x1F00 into DISPCNT and return tick_blend_step_by_delta(4). Shared by tick_limited_duel_page, tick_duel_puzzle_page and tick_theme_duel_page.
```

### 080ee010 load_pack_tile_and_map_to_vram

```text
Load a4bpp BG bundle from r3. Use low16 r0=map-cell base,r1=palette-color offset,r2=32-byte tile-slot base. Upload count*32 tile bytes to06004000+32*r2 and palette colors to05000000+2*r1 via upload_tile_and_palette_from_struct; write the rebased BG map via write_tile_row_to_vram. Return the map count as u16. Existing Function name, ABI and body are preserved.
```

### 080ee15c upload_sprite_tiles_to_obj_vram_with_pal

```text
Upload an8bpp BG bundle at r3. Low16 r0 is the map-cell base,r1 the palette-color/index offset,r2 the32-byte tile-slot base. Write64bytes per tile to06004000+32*r2, add r1 to nonzero pixel indices, and copy colors to05000000+2*r1. Write map entries at06000000 using tile base r2>>1. These are BG VRAM/palette writes, not OBJ VRAM or OAM. Preserve the legacy Function name, ABI and body.
```

## 关键消费者证据 R6

- asm/19_pack_eligibility_anim.s:14424..14541：E61C0实际OBJ两行文本；E6264实际BG bundle调用，不沿legacy OBJ名。high.
- asm/19_pack_eligibility_anim.s:14556..14616：palette高计数模4，低frame模10，32B复制/stride。high.
- asm/21_font_title_scene.s:3723..3786：F5A10/F5A4C成对清BG寄存器与影子；Prng+1E2=BG1HOFS，+1E8/+1EA/+1EC/+1EE=四层VOFS。high.
- asm/19_pack_eligibility_anim.s:14868..14880：FFFC写BG1HOFS影子−4，不是ANDmask/sentinel。完整实际global_equates2868证明准确新名缺失；segment249不补None。high.
- asm/19_pack_eligibility_anim.s:14981..15488：prompt/YES/NO固定各两pass，无choice参数读取；8008复用同wrapper CARD_DESC_RENDER_PARAM。high.
- asm/19_pack_eligibility_anim.s:15503..15709：frame pieces与packed XY/flags/attribute2分列。high.
- asm/19_pack_eligibility_anim.s:15722..15815：按真实位域/24B行/2B相位同步BG VOFS影子。high.
- asm/19_pack_eligibility_anim.s:15843..16454：list marker/frame、notice panel、confirmation controls；null callback仅排除marker段。high.
- asm/19_pack_eligibility_anim.s:16478..16592：final active tick也返回1，idle才返回0。high.
- asm/20_anim_jp_tileblit.s:8500..8540,8643..8677,8821..：EE010/EE15C的真实BG加载事实，本段仅必要PLATE。high.

## Source闭包与保护

全25模块38048 annotatedWORD逐字节核ROM；234值命中57处=owned43+outside14。12既有GNU硬件表达式wholeKEEP；E744C当前完整观测，F77AC须独立SourceOnly1真实getter后由原AST裁定表达，Native actions不扩。89实际build include与683个tools脚本扫描仅registry三行命中。11Fn even/odd全ROM只有E6295一处物理命中，不假造外生成器动作。

Registry4REPLACE+11APPEND：2224→2235；CSV/TXT各11name-only同步必须来自真实冷读库存。GNU38numeric+25address分列，现有alias保持。E6295同ID仅派生新Fn+1，其余10odd缺失保持。

继承514pins/245ANA/CAMP2/OPP1=762norm、1359gap、2join、manual148W+76H=224cells/182物理行；不预填新pins/regen数。Source369+canon3未来372；全18200资产wholeKEEP、49export与完整33554432B ROM相等/标准SHA1属于后续门禁，此处没有执行结论。E1/finite740整体KEEP、函数头5417保持，finite740不是Source产品，historicalSourceOnly10不作当前DTO。

## R8

九幅静态PNG已Root实际view且独立审：CF006C橙黄斜线、CF0B44稀疏bar/边框、CF1C24平橙fill、CF687C蓝旋涡金问号；OBJ按真实格式/诊断布局描述，不称运行时屏幕。历史SB-OAM仍OPEN。

## 历史任务 / 求助

positive-reference backlog1与R5-F18-PASSWORD-ENTRY-DDDD4-01 OPEN保持。EE010/EE15C legacy-name跟进归file20，不回头改旧段或自动判整族错误。当前语义无新增求助。

## Root实际落地证据

由Root在真实保存/Source/ROM/review/commit收据闭合后追加；当前不声称已完成。
