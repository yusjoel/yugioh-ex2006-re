# Refine Plates: F18-Seg-8

日期: 2026-11-28

27条after均ASCII且<=500字节. 签名解释仅doc-only, Native ABI/body/未批准字段保持.

## 080dc6bc create_pack_selection_dialog

范围: OWNED

当前名: render_pack_selection_label_to_bg_vram

    Recompute selection totals and create a localized dialog: no selection uses string0x13f4; balance below pack_ui_state+0x18 uses0x13f2; otherwise use0x13f3. Each path calls text_overlay_create with packed30x16 dimensions and variant0. The affordable path also renders YES/NO at OBJ_TILE_VRAM_BASE plus input tile indices r0/r1 shifted5 and returns1. Other paths return0. Tile indices are not locally clamped or truncated.

证据: asm/18_pack_card_info.s:13609. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dc82c create_pack_name_text_overlay

范围: OWNED

当前名: create_pack_name_text_overlay

    Create a localized pack-name text overlay for pack ID r0. Read the logical string ID from pack_info_table[r0*16+8], remap it and select the current language pointer. Call text_overlay_create with packed width30,height16, parameter r1=0 and the localized text in r2. No VRAM destination argument is supplied.

证据: asm/18_pack_card_info.s:13792. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dc884 tick_pack_shop_scene_step

范围: OWNED

当前名: tick_pack_animation_step

    Dispatch the current pack_shop_scene_step_callbacks entry using the u16 index at pack_ui_state+4. If the current pointer is NULL, return1. Otherwise invoke it, increment that index when the callback returns nonzero, and return0 for this call, including the call that advances onto NULL. No bounds check.

证据: asm/18_pack_card_info.s:13837. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dc8b8 clear_pack_action_label_obj_tiles

范围: OWNED

当前名: render_pack_label_default_to_bg_vram

    Call render_pack_centered_label_tiles at OBJ_TILE_VRAM_BASE+32*r0 with a null string. The delegated routine only clears two416-byte spans with1024-byte row stride. The input is a tile index; no local range clamp or u8 truncation is applied. This wrapper selects OBJ character memory and returns no value.

证据: asm/18_pack_card_info.s:13868. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dc8d0 render_pack_exchange_label_obj_tiles

范围: OWNED

当前名: render_pack_label_str13f1_to_bg_vram

    Resolve localized logical string0x13f1 using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.

证据: asm/18_pack_card_info.s:13882. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dc928 render_pack_return_label_obj_tiles

范围: OWNED

当前名: render_pack_label_str1390_to_bg_vram

    Resolve localized logical string0x1390 using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.

证据: asm/18_pack_card_info.s:13927. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dc980 render_pack_open_label_obj_tiles

范围: OWNED

当前名: render_pack_label_str13fa_to_bg_vram

    Resolve localized logical string0x13fa using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.

证据: asm/18_pack_card_info.s:13972. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dc9d8 render_pack_open_all_label_obj_tiles

范围: OWNED

当前名: render_pack_label_str13fb_to_bg_vram

    Resolve localized logical string0x13fb using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.

证据: asm/18_pack_card_info.s:14017. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dca30 render_pack_detail_label_obj_tiles

范围: OWNED

当前名: render_pack_label_str7ee_to_bg_vram

    Resolve localized logical string0x7ee using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.

证据: asm/18_pack_card_info.s:14062. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dca88 render_pack_exit_label_obj_tiles

范围: OWNED

当前名: render_pack_label_str7ef_to_bg_vram

    Resolve localized logical string0x7ef using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.

证据: asm/18_pack_card_info.s:14107. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dcae0 set_card_owned_presence_bit

范围: OWNED

当前名: set_pack_slot_flag_bit

    Set the presence bit for full card identifier r0 in the EWRAM card_owned_presence_bitmap. Use the u16 at base+2*(r0>>4) and mask1<<(r0&15), preserving every other bit. The index is not limited to the high nibble of an8-bit input. Return the updated bitmap halfword in r0; no bounds check.

证据: asm/18_pack_card_info.s:14152. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dcb44 get_pack_cards_per_pack

范围: OWNED

当前名: get_pack_info_attr2

    Return the u16 cards-per-pack count at pack_info_table[r0*16+2], without masking or clamping r0 or the field. The51 records contain counts3 or5. Sampling callers use this count as the number of card results and advance their output cursor by count*4 bytes. This field is not a packed attribute bitfield.

证据: asm/18_pack_card_info.s:14175. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dcb54 load_overlay_bg_tiles_to_vram

范围: OWNED

当前名: load_overlay_bg_tiles_to_vram

    Build the current text overlay BG frame for packed tile width/height r0. Return if the overlay at gPrng+0x1d0 is NULL. Select the tile resource by the cached variant at overlay+8; derive character and screen bases from the selected BGxCNT, and tile/map offsets from the overlay. Copy the center and border tiles, clear the blank tile, and write the frame tilemap with palette and flip attributes. The0x3ff mask selects the10-bit tile index.

证据: asm/18_pack_card_info.s:14192. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dcd7c load_text_overlay_obj_frame_tiles

范围: OWNED

当前名: load_overlay_bg_tiles_to_vram_alt

    Load the current text overlay OBJ frame tiles for packed tile width/height r0, selecting the resource by the cached variant at overlay+8. Return if the overlay at gPrng+0x1d0 is NULL. Copy the selected resource tiles into OBJ_TILE_VRAM_BASE plus the overlay tile-base offset, using fixed slot offsets0x20,0x40 and0x60 for frame pieces. This path writes OBJ character memory rather than BG character memory.

证据: asm/18_pack_card_info.s:14484. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dced0 render_text_overlay_glyph_tiles

范围: OWNED

当前名: render_overlay_text_to_bg_vram

    Render string r0 into the current text overlay glyph tiles. Return if the overlay or work buffer+0x18 is NULL. Configure the font from content dimensions and flags; measure for alignment, draw color8 outline and color7 foreground, and restore the10-bit font X limit. Flags bit0 selects BG character memory via blit_tile_nibble_row_msb; otherwise use OBJ VRAM0x06010420 plus tile offset via blit_tile_nibble_row_lsb. No return value.

证据: asm/18_pack_card_info.s:14663. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd070 measure_overlay_text_dimensions

范围: OWNED

当前名: measure_overlay_text_dimensions

    Measure string r0 for the current overlay using maximum tile width r1 and height r2, each reduced by2 for the content area. Return0 if the overlay is NULL. Configure the font and mode, reduce its10-bit X limit by1 for delegated nowrap measurement, then restore it. Convert each returned16-bit pixel extent p to ((p+8)>>3)+2; return tile width in low16 and height in high16. This configures the line-buffer context without writing VRAM.

证据: asm/18_pack_card_info.s:14885. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd164 render_text_overlay_oam

范围: OWNED

当前名: render_overlay_oam_sprite_stretched

    Render the current text overlay as ordinary OAM pieces centered at r0/r1 plus signed byte offsets from overlay+0x26. Require the overlay and global OAM buffer at gPrng+0x1bc. Split tile dimensions+0xe/+0x10 into legal power-of-two shapes using obj_shape_size_flags_by_log2_tile_dims;0xffff rejects unsupported shapes. Clip vertically to0..159 and call write_oam_entry_from_packed_args per piece. No affine transform or horizontal clipping.

证据: asm/18_pack_card_info.s:15017. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd2d0 apply_overlay_bg_scroll_offset

范围: OWNED

当前名: apply_overlay_bg_scroll_offset

    Apply scroll X r0 and Y r1 to the BG selected by the current overlay. Return if the overlay is NULL. Use its BG index for BGxHOFS/BGxVOFS and compute scroll from tile dimensions and signed offsets. Clear BGxCNT priority bits1:0 with0xfffc, OR the overlay control halfword, and enable that BG in DISPCNT. The mask preserves the character-base bits.

证据: asm/18_pack_card_info.s:15223. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd378 load_text_overlay_palette_variant

范围: OWNED

当前名: copy_overlay_tile_row_to_palette

    Load palette variant u16(r1) into destination r0. Read its pointer from text_overlay_frame_palette_resource_ptrs, copy32 bytes, then overwrite destination colors1..8 with16 bytes from name_o_palette_data+2. The caller supplies the destination and selects BG or OBJ PALRAM. This copies palette colors rather than tile rows; no destination memory class is imposed by this routine.

证据: asm/18_pack_card_info.s:15317. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd3a8 init_overlay_struct_and_palette

范围: OWNED

当前名: init_overlay_struct_and_palette

    Install overlay r0 at gPrng+0x1d0 and clear0x28 bytes. Store r2 low14 tile-attribute bits, u16(r3) palette row, work buffer r1 and the fifth flags argument. Load resource variant0 to BG PALRAM when flags bit0 is set, otherwise OBJ PALRAM. Destination arithmetic uses full r3 shifted5; only the stored row field truncates to16 bits. Configure the text context when r1 is non-NULL. No palette readback or return value.

证据: asm/18_pack_card_info.s:15342. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd430 set_text_overlay_bg_and_map_offset

范围: OWNED

当前名: update_overlay_scroll_and_attr

    Set the current text overlay BG index and tilemap offset. Return if the overlay at gPrng+0x1d0 is NULL. Store r0 bits1:0 in overlay byte+3 bits7:6 while preserving other bits, and store u16(r1) at+6. This updates the overlay configuration without writing BG scroll or control registers. No return value.

证据: asm/18_pack_card_info.s:15424. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd464 refresh_overlay_palette_row

范围: OWNED

当前名: refresh_overlay_palette_row

    Refresh palette variant0 for the current text overlay. Return if the overlay at gPrng+0x1d0 is NULL. Select BG PALRAM0x05000000 when flags bit0 is set, otherwise OBJ_PALRAM_BASE; add32 times palette-row field+4 and call load_text_overlay_palette_variant. This writes the selected row and does not snapshot palette memory. No return value.

证据: asm/18_pack_card_info.s:15464. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd4ac render_overlay_frame_with_palette_and_text

范围: OWNED

当前名: render_overlay_frame_with_palette_and_text

    Render an explicit-size text overlay: r0 packs tile width/height, r1 selects the palette variant, and r2 points to text. Return if the current overlay is NULL. Store dimensions; reload the palette only when its cached variant differs. Flags bit0 selects the BG frame path or load_text_overlay_obj_frame_tiles. Draw text with render_text_overlay_glyph_tiles, reset animation step+0x1c and call tick_overlay_animation_step. The epilogue does not preserve its return value.

证据: asm/18_pack_card_info.s:15516. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd53c text_overlay_create

范围: OWNED

当前名: text_overlay_create

    Create a fitted text overlay using maximum tile dimensions r0, palette variant r1 and text r2. Return if the current overlay is NULL. Store the limits, measure text and install the resulting frame dimensions. Reload the palette when its cached variant differs; flags bit0 selects BG or OBJ frame tiles. Render glyph tiles, reset animation step+0x1c and tick the animation. The epilogue does not preserve the tick result; r1 is not the overlay flags word.

证据: asm/18_pack_card_info.s:15589. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080dd5e4 tick_overlay_animation_step

范围: NECESSARY_EXTERNAL_R5

当前名: tick_overlay_animation_step

    Advance the current overlay animation; return1 if the overlay is NULL or step4 completes, otherwise0. Steps0..3 initialize, interpolate, wait for input/flags, then interpolate out. Maintain step+0x1c, countdown+0x1e, X+0x20, Y+0x22 and status+0x24. The common draw path sets status bit0 only when the full input r0 equals1. Flags bit0 selects apply_overlay_bg_scroll_offset or render_text_overlay_oam, passing signed X/Y from+0x20/+0x22.

证据: asm/18_pack_card_info.s:15692. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080f2a44 render_jp_string_nowrap

范围: NECESSARY_EXTERNAL_R5

当前名: render_jp_string_nowrap

    Render through render_jp_string_glyph_loop with wrapping disabled and extra offset0. Forward r0/r1/r3, zero-extend the packed glyph parameter from r2 low16, and pass two zero stack arguments. Return the delegated packed pixel extent. The shared glyph loop updates gFontJpCtx and its line buffer; this wrapper does not choose a VRAM destination.

证据: asm/20_anim_jp_tileblit.s:18561. 完整actualFunction与逐body行证据见primitive. 置信度high.

## 080f2a60 render_jp_string_nowrap_with_offset

范围: NECESSARY_EXTERNAL_R5

当前名: render_jp_string_nowrap_with_offset

    Render through render_jp_string_glyph_loop with wrapping disabled. Forward r0/r1/r3 and zero-extend the packed glyph parameter from r2 low16. Pass the caller fifth argument at originalSP as the delegated extra offset, with wrap flag0; the local frame reads it at sp+0x14. Return the delegated packed pixel extent. Used by render_text_overlay_glyph_tiles; destination selection occurs in that caller.

证据: asm/20_anim_jp_tileblit.s:18580. 完整actualFunction与逐body行证据见primitive. 置信度high.

