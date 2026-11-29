# Refine Plates: F18-Seg-7

日期: 2026-11-28. 状态: 冻结提案,待独立语义复核;非实施/保存授权.

实际Before: output/refine-run-20261128-f18/f18-seg7-full-before-final-v1.json / 12bb99aea348abb97e4bcdbf9cf4fe722698fb5c726baba77d70312e4b2e9705.

Scope a8a4eb1e688396a282fea2697a05e89afacc2679a31534ff42587ebc9a39f9a3, Roles 575cd51764babb40bc6a992335df52b664a138ddac382436e56be90ba14aacb4, 只读独审 12d543bb6f1b8042f4519f04db0387ba8eee889e47d181678bd3f230e2ed77fd. 全部before由Root实际三树返回,不合成None/身份/Properties rows.

37owned+14必要external=51PLATE.签名全部DOC_ONLY,不设置Native signature/参数/returntype.after最长383ASCII,全部<=500.primitive保存各fullactualFn/完整beforePLATE.前17四PLATE按同一after投影protectedcomments,其余字段完整保持.

## 080d4d5c render_pack_card_frame_to_slot

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_card_frame_to_slot.

```text
void render_pack_card_frame_to_slot(u32 slot, u32 group, s32 card_id);
```

Before PLATE SHA256: 8e1e7941676e380c6131d99058aea60140268fd4a5c210cc136ef8cc7b38d2ca.完整before见primitive;body SHA256 de196f0b59be2416f377f2282694e498e7b48e29af19cafb61e9e09ea8e644a0.

After (277 ASCII):

```text
Draw or clear one medium card frame in the pack BG image area. Destination is06004040+0x600*(slot r0+5*group r1). A nonnegative card ID r2 delegates to copy_card_medium_frame_tiles with mode arguments0/0; a negative ID clears0x600 bytes. The destination is BG character memory.
```

Evidence: [{"actual_before_function_entry": "080d4d5c", "body_ranges": [["0x080d4d5c", "0x080d4d82"], ["0x080d4d88", "0x080d4d96"]], "body_ROM_sha256": "de196f0b59be2416f377f2282694e498e7b48e29af19cafb61e9e09ea8e644a0", "old_token_hits": ["copy_card_medium_frame_to_obj_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080d4e48 render_pack_owned_count_to_bg_tile_row

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_owned_count_to_bg_tile_row.

```text
void render_pack_owned_count_to_bg_tile_row(u32 pack_id, u32 buffer_selector);
```

Before PLATE SHA256: 523132bfdaeed24fb6dd89c2630c974244c03c9413cf884baf68444d819dad1a.完整before见primitive;body SHA256 d911483098f2cb017df122bdea926c6c3662ae320d609259dce20a39076df835.

After (342 ASCII):

```text
Render the owned-card percentage for pack index r0 into a BG text buffer. Select tile index97 or342 with r1, count owned cards, clear the buffer and render the formatted percentage through render_pack_owned_percentage_tiles. Populate a13x2 tile map at screenblock28+0x9e using palette15. All supplied character/map destinations are BG memory.
```

Evidence: [{"actual_before_function_entry": "080d4e48", "body_ranges": [["0x080d4e48", "0x080d4e86"]], "body_ROM_sha256": "d911483098f2cb017df122bdea926c6c3662ae320d609259dce20a39076df835", "old_token_hits": ["render_pack_card_count_to_sprite_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080d508c render_pack_card_frame_to_info_slot

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_card_frame_to_info_slot.

```text
void render_pack_card_frame_to_info_slot(u32 slot, s32 card_id);
```

Before PLATE SHA256: 189170ad70e0b5117541e55693ff5f7ee469ee40c42d66902beb2022b1711f6e.完整before见primitive;body SHA256 24ff7c8dca2e23a7d4fa0f79a7a2b54b45272e8796b562c4c54aa4f7d0e70f61.

After (260 ASCII):

```text
Render a nonnegative card_id through copy_card_medium_frame_tiles at06010000+32*(8*(slot&3)+192*(slot>>2)+256), using its strided copy mode. A negative ID clears six256-byte rows at1024-byte destination stride. No local slot or card-ID bounds check is applied.
```

Evidence: [{"actual_before_function_entry": "080d508c", "body_ranges": [["0x080d508c", "0x080d50be"], ["0x080d50c4", "0x080d50e2"]], "body_ROM_sha256": "24ff7c8dca2e23a7d4fa0f79a7a2b54b45272e8796b562c4c54aa4f7d0e70f61", "old_token_hits": ["copy_card_medium_frame_to_obj_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080d50e4 init_pack_card_aob_display_row

范围: NECESSARY_EXTERNAL_R5. before name: init_pack_card_aob_display_row.

```text
void init_pack_card_aob_display_row(void);
```

Before PLATE SHA256: de51659974b33f5e48a0b40c89d408d64bfd46da8d9416ea83188ae6b6ef65da.完整before见primitive;body SHA256 89ba8ee4727ef5ddb4810ca4a04e3f93c39f662383bcbc287ef255e2c03c75a8.

After (383 ASCII):

```text
Load the card AOB graphics at OBJ tile0x1c8 with palette14, then initialize the single context at pack_ui_state+0x70c from the associated pattern resource. The initializer receives first input456 and second input14; its final context tile base is456 and palette nibble8. The emitted loop executes once: the counter changes from0 to1 and the backward branch requires equality to zero.
```

Evidence: [{"actual_before_function_entry": "080d50e4", "body_ranges": [["0x080d50e4", "0x080d5112"]], "body_ROM_sha256": "89ba8ee4727ef5ddb4810ca4a04e3f93c39f662383bcbc287ef255e2c03c75a8", "old_token_hits": [], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080d715c render_pack_info_total_dp_bg_text

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_info_total_dp_bg_text.

```text
void render_pack_info_total_dp_bg_text(u32 buffer_selector);
```

Before PLATE SHA256: 345308b6be2ec24c90b13ed04c5cce41df439dccf06f4a4133657a6729334f0b.完整before见primitive;body SHA256 cd802d06379823c0a8b9a6ec8766106e5e5b160af11b6530b5ea9315ae00d1cc.

After (264 ASCII):

```text
Select BG text base06000000 when r0==0 or06000680 otherwise, then add0x240. Clear0x440 bytes and render the localized Total prefix, formatted u32 at pack_ui_state+0x18 and DP suffix through render_pack_total_dp_tiles. The input selects a text buffer, not a player.
```

Evidence: [{"actual_before_function_entry": "080d715c", "body_ranges": [["0x080d715c", "0x080d7180"]], "body_ROM_sha256": "cd802d06379823c0a8b9a6ec8766106e5e5b160af11b6530b5ea9315ae00d1cc", "old_token_hits": ["render_pack_card_stat_byte_to_sprite"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080db7c4 enforce_pack_purchase_limit

范围: OWNED. before name: enforce_pack_purchase_limit.

```text
u32 enforce_pack_purchase_limit(u32 entry_index, u32 quantity);
```

Before PLATE SHA256: 5ecdc74efc56715a2235c522744a800493cbfd38326465e7838ae32ca24622f6.完整before见primitive;body SHA256 b7ec327cdf96a416519e269ac3bc7d755da46521e11eebc6af83ade223775563.

After (309 ASCII):

```text
Return1 when UI+0x6f8 plus quantity r1 times(pack_info_table[pack_id].u16_at_2+1) is at most0x5fff; otherwise display localized logical string0x13f5 and return0. Read pack_id from u16(UI+0x50+32*r0). The overlay argument0x0010001e packs width30 and height16. No local entry-index or quantity clamp is applied.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 11622, "entry": "080db7c4", "body_ranges": [["0x080db7c4", "0x080db824"], ["0x080db848", "0x080db850"]], "body_ROM_sha256": "b7ec327cdf96a416519e269ac3bc7d755da46521e11eebc6af83ade223775563"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080db850 reset_pack_scene_and_bg_scroll

范围: OWNED. before name: reset_pack_scene_and_bg_scroll.

```text
void reset_pack_scene_and_bg_scroll(void);
```

Before PLATE SHA256: 4ff0f54ce046b6637601c5b30040b1386d04de6b04d0d4216c2b2e4c5197ce0b.完整before见primitive;body SHA256 f8826029fd25a6a7d7dac9d225ea2c124617285b4da0c7867806567e0ee8d9d8.

After (193 ASCII):

```text
Call reset_pack_scene_display and reset_all_bg_scroll_regs_and_shadows, clearing the pack display state and all BG scroll registers/shadows. No arguments are consumed and no status is returned.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 11700, "entry": "080db850", "body_ranges": [["0x080db850", "0x080db85e"]], "body_ROM_sha256": "f8826029fd25a6a7d7dac9d225ea2c124617285b4da0c7867806567e0ee8d9d8"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080db860 copy_pack_banner_tiles

范围: OWNED. before name: pack_banner_tile_copy.

```text
void copy_pack_banner_tiles(u32 pack_id, void *dst, u32 color_offset, u32 strided);
```

Before PLATE SHA256: 9bae3dc79c2a72f1cb9f19e92a75674549a7f6d8aace088915da1ab03119cb34.完整before见primitive;body SHA256 ae6c045274cd5bfeab7dc475452cf5f7581d739f7f4804eafeb97fb99dd0a6a6.

After (349 ASCII):

```text
Copy2048 bytes from pack_banner_ptr_table[r0] to destination r1. If r3 is zero, copy contiguously; otherwise copy eight256-byte rows at destination stride1024. When r2 is nonzero, add(r2&255)*0x101 to every nonzero destination halfword, storing the low16 bits. Zero halfwords stay zero. The destination is caller-selected BG or OBJ character memory.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 11709, "entry": "080db860", "body_ranges": [["0x080db860", "0x080db8b2"], ["0x080db8bc", "0x080db90e"]], "body_ROM_sha256": "ae6c045274cd5bfeab7dc475452cf5f7581d739f7f4804eafeb97fb99dd0a6a6"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080db910 copy_card_medium_frame_tiles

范围: OWNED. before name: copy_card_medium_frame_to_obj_vram.

```text
void copy_card_medium_frame_tiles(u32 card_id, void *dst, u32 color_offset, u32 strided);
```

Before PLATE SHA256: 2772853f9be5de898b7b7d044917d15800676072cec9ef780677bf125543bdec.完整before见primitive;body SHA256 f8499d5f5c62dba0d0996a483a98e0cd934c5abb5c61ff510f5dbc043842718b.

After (374 ASCII):

```text
Resolve card_image_index[2*r0+variant] and copy its1536-byte medium frame to destination r1. Variant is0 only for ROM region J with language bits2:0 zero, otherwise1. r3==0 copies contiguously; other values copy six256-byte rows at destination stride1024. If r2 is nonzero, add(r2&255)*0x101 to each nonzero halfword. Caller destinations include BG and OBJ character memory.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 11814, "entry": "080db910", "body_ranges": [["0x080db910", "0x080db98e"], ["0x080db9a8", "0x080db9fa"]], "body_ROM_sha256": "f8499d5f5c62dba0d0996a483a98e0cd934c5abb5c61ff510f5dbc043842718b"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080db9fc load_pack_detail_bg3_tileset

范围: OWNED. before name: load_pack_detail_bg3_tileset.

```text
void load_pack_detail_bg3_tileset(void);
```

Before PLATE SHA256: b8728b1098c01b92d596d3e226ac467bb3440c77382221589b7020aac9bd3584.完整before见primitive;body SHA256 3c89afe4cc2b3cf63f51d437a8d28798c249c271b38b73b12a82d9519684be25.

After (359 ASCII):

```text
Set BG3CNT to0x1f0f. Clear the32-byte blank tile at0600c000, then decompress the first tile/map resources to0600c020 and0600f800 with BIOS SWI0x12(LZ77-to-VRAM; historical bios_huff_uncomp symbol). Copy32 palette bytes to050001c0. Resource tables are pack_scene_bg_tile_ptrs, pack_scene_bg_map_ptrs and pack_scene_bg_palette_ptrs; the map uses palette bank14.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 11951, "entry": "080db9fc", "body_ranges": [["0x080db9fc", "0x080dba30"]], "body_ROM_sha256": "3c89afe4cc2b3cf63f51d437a8d28798c249c271b38b73b12a82d9519684be25"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dba64 render_pack_dp_balance_tiles

范围: OWNED. before name: render_pack_draw_counter_to_sprite_vram.

```text
void render_pack_dp_balance_tiles(void *dst);
```

Before PLATE SHA256: 6bb6f81eb68f0d189de82714216adee4eda7d52627cca6ea4ec51fafcf0c3557.完整before见primitive;body SHA256 dbb8b16eded281cd32cffc2160d2dc165146413372ec19e3e4b5259fa9f3f399.

After (290 ASCII):

```text
Render the current u32 DP balance from EWRAM+0x6c38, capped locally at99,999,999, to caller tile destination r0. Configure a9x2 line buffer, draw outline/foreground decimal digits and localized logical0x138f(DP), then commit with background0. This routine selects no fixed VRAM destination.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 11995, "entry": "080dba64", "body_ranges": [["0x080dba64", "0x080dbb52"]], "body_ROM_sha256": "dbb8b16eded281cd32cffc2160d2dc165146413372ec19e3e4b5259fa9f3f399"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbb80 write_pack_dp_bg_tile_map

范围: OWNED. before name: write_pack_name_oam_tile_sequence.

```text
void write_pack_dp_bg_tile_map(u16 *dst, u32 tile, u32 palette);
```

Before PLATE SHA256: 76f2e9922a5d87dc02725ddeecaf132e3d301b20f848875b3f0d72c525fcbddd.完整before见primitive;body SHA256 b6f3a74fede9a7a5c00610203e05e9f16f752bb49061d8628607468612da8a85.

After (259 ASCII):

```text
Write a2x9 BG tile-map sequence to caller destination r0. Starting with tile r1, store18 incrementing halfwords OR((r2&15)<<12). Row starts are64 bytes apart:18 bytes written plus46 skipped. The pack display callers use BG map destinations for the DP balance.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12133, "entry": "080dbb80", "body_ranges": [["0x080dbb80", "0x080dbbae"]], "body_ROM_sha256": "b6f3a74fede9a7a5c00610203e05e9f16f752bb49061d8628607468612da8a85"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbbb0 clear_pack_name_tile_buffer

范围: OWNED. before name: zero_fill_pack_obj_vram_region.

```text
void clear_pack_name_tile_buffer(void *dst);
```

Before PLATE SHA256: 60defbdb9f2fb6aebf89a7f435687cee84f90a65ef5eddc6bdb7523e0a4b3992.完整before见primitive;body SHA256 e11227a5ededa5e871ef43215b7a521980c6be560f3248501419c7e2c5884c25.

After (217 ASCII):

```text
Clear0xc00 bytes at caller destination r0 through zero_fill_halfword_wrapper. This is the48x2 pack-name character buffer size. The byte count is independent of destination memory type; no OBJ address is selected here.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12165, "entry": "080dbbb0", "body_ranges": [["0x080dbbb0", "0x080dbbbe"]], "body_ROM_sha256": "e11227a5ededa5e871ef43215b7a521980c6be560f3248501419c7e2c5884c25"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbbc0 render_pack_name_tiles

范围: OWNED. before name: pack_name_text_render.

```text
u32 render_pack_name_tiles(void *dst, u32 pack_id);
```

Before PLATE SHA256: 4096d280032d6ac1f1c02e986a444fb83f5d74400f3ef0587b89452cd6af1354.完整before见primitive;body SHA256 fd131997700feeb742a2ed068fe5680a26aa353116338e6e40fb7e758d579fc4.

After (281 ASCII):

```text
Read the pack-name logical string ID from pack_info_table[r1].u16_at_6 and resolve it using language bits2:0. Configure a48x2 line buffer, measure the name, draw color8 outline and color7 foreground at(1,2), then commit to destination r0 with background0. Return(pixel_width+8)>>3.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12175, "entry": "080dbbc0", "body_ranges": [["0x080dbbc0", "0x080dbc64"]], "body_ROM_sha256": "fd131997700feeb742a2ed068fe5680a26aa353116338e6e40fb7e758d579fc4"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbc88 write_pack_name_bg_tile_strip

范围: OWNED. before name: write_pack_obj_tile_strip.

```text
void write_pack_name_bg_tile_strip(u16 *dst, u32 tile_base, u32 palette, u32 column);
```

Before PLATE SHA256: 149c3216a9ba4e964cd778357720085d1966c4ed14ce775c9e2682619ff9c12a.完整before见primitive;body SHA256 ff75ab1bc3c11513f7364b5129c6136796cca188cfef75ed27de6e8d1be0e2bd.

After (307 ASCII):

```text
Write two contiguous32-entry BG map rows to r0 using tile base r1, palette(r2&15)<<12 and starting column r3. For each row, start at u16(48*row+r3); increment after each store and subtract48 on reaching that source row's end. Current callers provide a column in0..47. This routine writes tile-map halfwords.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12272, "entry": "080dbc88", "body_ranges": [["0x080dbc88", "0x080dbcec"]], "body_ROM_sha256": "ff75ab1bc3c11513f7364b5129c6136796cca188cfef75ed27de6e8d1be0e2bd"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbcec clear_pack_card_name_tile_buffer

范围: OWNED. before name: zero_fill_pack_obj_vram_region_alt.

```text
void clear_pack_card_name_tile_buffer(void *dst);
```

Before PLATE SHA256: d7824d5d08c96c9c4a63672c842a73c13da6131d263770482603deeac9c6fc12.完整before见primitive;body SHA256 ada24511ea2ebd5cecf7d1360ef80ffa37af07563f999ff794192be8f7cd9ca7.

After (213 ASCII):

```text
Clear0xc00 bytes at caller destination r0 through zero_fill_halfword_wrapper. This is the48x2 card-name character buffer size; the current caller supplies BG character memory. No fixed OBJ destination is selected.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12327, "entry": "080dbcec", "body_ranges": [["0x080dbcec", "0x080dbcfa"]], "body_ROM_sha256": "ada24511ea2ebd5cecf7d1360ef80ffa37af07563f999ff794192be8f7cd9ca7"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbcfc render_pack_card_name_tiles

范围: OWNED. before name: render_pack_card_name_to_sprite.

```text
u32 render_pack_card_name_tiles(void *dst, u32 card_id, u32 style);
```

Before PLATE SHA256: cee0d2bc4fcf67640a11f55bdfe6172db9cde3e37e5b52fc1f506f63c5093595.完整before见primitive;body SHA256 dad6719adc45e1f77923ca7e7fa6f86303aa4ad72fb76082a3d110fb4e1769f7.

After (366 ASCII):

```text
Render the localized card name selected by r1 to tile destination r0 and return(pixel_width+8)>>3. Use a48x2 line buffer. Nonzero style r2 draws color8 outline; foreground is7 normally,13 for style2,9 for3 and15 for unsigned style>3. After commit, style>3 ANDs the32-byte color mask into each written tile in both rows; remaining tiles keep their committed contents.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12343, "entry": "080dbcfc", "body_ranges": [["0x080dbcfc", "0x080dbd7c"], ["0x080dbd90", "0x080dbe0e"]], "body_ROM_sha256": "dad6719adc45e1f77923ca7e7fa6f86303aa4ad72fb76082a3d110fb4e1769f7"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbe14 fill_pack_bg_tile_row_with_palette

范围: OWNED. before name: fill_pack_bg_tile_row_with_palette.

```text
void fill_pack_bg_tile_row_with_palette(u16 *dst, u32 tile_base, u32 palette, u32 column);
```

Before PLATE SHA256: cc79b757ea12f25f1cf392c425f5b44a10c0f2780972b685e96dc096910fe1a7.完整before见primitive;body SHA256 85046d1598bd8ae0231143c0d7d7513282c32064d9fa803621b060b926744ca8.

After (307 ASCII):

```text
Write two contiguous32-entry BG map rows to r0 using tile base r1, palette(r2&15)<<12 and starting column r3. For each row, start at u16(48*row+r3); increment after each store and subtract48 on reaching that source row's end. Current callers provide a column in0..47. This routine writes tile-map halfwords.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12489, "entry": "080dbe14", "body_ranges": [["0x080dbe14", "0x080dbe78"]], "body_ROM_sha256": "85046d1598bd8ae0231143c0d7d7513282c32064d9fa803621b060b926744ca8"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbe78 generate_hsv_palette_strip

范围: OWNED. before name: generate_hsv_palette_strip.

```text
void generate_hsv_palette_strip(u16 *dst);
```

Before PLATE SHA256: ae5586d0903a9f92d398e41fe5fe9a1ee822ed18190f8858a0b1c1daad8e5f01.完整before见primitive;body SHA256 24c6e56c1bc4a4312bb847b3c395d9986a8f57ef586b7dd5a5936876b9f91dad.

After (242 ASCII):

```text
Copy32 bytes from name_o_palette_data to destination r0. Replace colors9..12 with RGB555 converted from HSV hues0,45,90,135 at saturation255/value255, then set color13 to0x7fff. The destination is caller-selected. No return value is produced.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12557, "entry": "080dbe78", "body_ranges": [["0x080dbe78", "0x080dbeb4"]], "body_ROM_sha256": "24c6e56c1bc4a4312bb847b3c395d9986a8f57ef586b7dd5a5936876b9f91dad"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbebc fill_pack_palette_hue_gradient

范围: OWNED. before name: fill_pack_palette_hue_gradient.

```text
void fill_pack_palette_hue_gradient(u16 *dst, s32 hue);
```

Before PLATE SHA256: 622129bb25236118689c5deacdaa7d7b53bd26588d4f153c41cfe5751de1ad30.完整before见primitive;body SHA256 4ba62dd17b5b33811e60fb23842455dc2e5cecc6a0accac95f18f2cbdf339d67.

After (303 ASCII):

```text
Update destination palette colors9..12 with saturated hues separated by45 degrees and offset by hue modulo360. Set color13 from white dimmed by a hue-dependent triangular factor. The historical scale_pixel_saturation_in_buffer helper actually attenuates HSV Value. Destination PALRAM is caller-selected.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12592, "entry": "080dbebc", "body_ranges": [["0x080dbebc", "0x080dbf06"], ["0x080dbf0c", "0x080dbf30"]], "body_ROM_sha256": "4ba62dd17b5b33811e60fb23842455dc2e5cecc6a0accac95f18f2cbdf339d67"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbf30 clear_pack_price_tile_buffer

范围: OWNED. before name: zero_fill_pack_obj_vram_row_a.

```text
void clear_pack_price_tile_buffer(void *dst);
```

Before PLATE SHA256: 7bcede5568bb69cfdd607bc682919fe5f4beec00ac95fa292d65dfa9cfb0765b.完整before见primitive;body SHA256 ef780d7ccb7b82abe67a6d0f0e373c0fbe19ece3f4ee37bb5db4f7f52c83fdc0.

After (213 ASCII):

```text
Clear0x340 bytes at caller destination r0 through zero_fill_halfword_wrapper. This is the13x2 price-text character buffer size. Current callers supply BG character memory; the leaf selects no OBJ-specific address.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12650, "entry": "080dbf30", "body_ranges": [["0x080dbf30", "0x080dbf3e"]], "body_ROM_sha256": "ef780d7ccb7b82abe67a6d0f0e373c0fbe19ece3f4ee37bb5db4f7f52c83fdc0"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dbf40 render_pack_price_tiles

范围: OWNED. before name: render_pack_label_name_to_sprite_vram.

```text
void render_pack_price_tiles(void *dst, u32 pack_id);
```

Before PLATE SHA256: cb68d6c9129aadbe425553e88b117fe63796c84849b5e475d732f3fa691667c4.完整before见primitive;body SHA256 c07f0d59215f2964f1acbf8060ae4b981662ee6d51344ef31b540714bc1b6216.

After (313 ASCII):

```text
Format pack_info_table[r1].u16_at_0 through localized logical0x13f9(%dDP/pack). Try the wider font, switching to its narrower variant if the centered X within102 pixels is negative. Configure a13x2 line buffer, draw color8 outline and color7 foreground, then commit to caller tile destination r0 with background0.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12660, "entry": "080dbf40", "body_ranges": [["0x080dbf40", "0x080dbf92"], ["0x080dbfb4", "0x080dc058"]], "body_ROM_sha256": "c07f0d59215f2964f1acbf8060ae4b981662ee6d51344ef31b540714bc1b6216"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc058 write_pack_price_bg_tile_map

范围: OWNED. before name: fill_pack_obj_tile_region_13col.

```text
void write_pack_price_bg_tile_map(u16 *dst, u32 tile, u32 palette);
```

Before PLATE SHA256: 1a8a3cc4acec49d9a4988f6eb7af3c3db580c8940b34b0a44822b932a1669265.完整before见primitive;body SHA256 46b7e6c90e1e9996490a75ea1d2ef325956d0e0d9b3642340ae9aa23d1a30483.

After (228 ASCII):

```text
Write a2x13 BG tile-map sequence to caller destination r0. Increment tile r1 after every halfword and OR((r2&15)<<12). Row starts are64 bytes apart:26 bytes written plus38 skipped. Current callers map the cached pack-price text.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12800, "entry": "080dc058", "body_ranges": [["0x080dc058", "0x080dc086"]], "body_ROM_sha256": "46b7e6c90e1e9996490a75ea1d2ef325956d0e0d9b3642340ae9aa23d1a30483"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc088 clear_pack_owned_percentage_tile_buffer

范围: OWNED. before name: zero_fill_pack_obj_vram_row_b.

```text
void clear_pack_owned_percentage_tile_buffer(void *dst);
```

Before PLATE SHA256: 64a878070e838784f1de92aadc6ef1d91767d9a4efd371bb27d7546f2ed2577d.完整before见primitive;body SHA256 0159cdc21643abceb064c45c76eebbe838c3fcc9960d907c09466e0e189f7693.

After (219 ASCII):

```text
Clear0x340 bytes at caller destination r0 through zero_fill_halfword_wrapper. This is the13x2 owned-percentage character buffer size. Current callers supply BG character memory; the leaf selects no OBJ-specific address.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12829, "entry": "080dc088", "body_ranges": [["0x080dc088", "0x080dc096"]], "body_ROM_sha256": "0159cdc21643abceb064c45c76eebbe838c3fcc9960d907c09466e0e189f7693"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc098 render_pack_owned_percentage_tiles

范围: OWNED. before name: render_pack_card_count_to_sprite_vram.

```text
void render_pack_owned_percentage_tiles(void *dst, u32 pack_id, u32 owned_count);
```

Before PLATE SHA256: 802b5502683cd6dc077bf5e3b509483aa55f3b1515f38ed1b0a56a9ef04aa28f.完整before见primitive;body SHA256 5faaf66bf8c853dfd14a2c1490ae5857dd3210f3aa578e95c55da495e3234e3a.

After (337 ASCII):

```text
Render owned-card percentage for pack r1 and owned count r2 to destination r0. Equal owned/total gives100; otherwise zero owned gives0, zero total gives100, and other percentages are clamped to1..99. Format localized logical0x13ee, center within102 pixels in a13x2 line buffer, draw outline/foreground layers and commit with background0.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12839, "entry": "080dc098", "body_ranges": [["0x080dc098", "0x080dc0e8"], ["0x080dc0fc", "0x080dc1b0"]], "body_ROM_sha256": "5faaf66bf8c853dfd14a2c1490ae5857dd3210f3aa578e95c55da495e3234e3a"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc1b8 write_pack_owned_percentage_bg_tile_map

范围: OWNED. before name: fill_pack_obj_tile_region_13col_b.

```text
void write_pack_owned_percentage_bg_tile_map(u16 *dst, u32 tile, u32 palette);
```

Before PLATE SHA256: f6c96dc2a57dd3ea69debd106b6903d1c6f5d013d4cdff1cf620dcf609235f77.完整before见primitive;body SHA256 46b7e6c90e1e9996490a75ea1d2ef325956d0e0d9b3642340ae9aa23d1a30483.

After (234 ASCII):

```text
Write a2x13 BG tile-map sequence to caller destination r0. Increment tile r1 after every halfword and OR((r2&15)<<12). Row starts are64 bytes apart:26 bytes written plus38 skipped. Current callers map the cached owned-percentage text.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 12981, "entry": "080dc1b8", "body_ranges": [["0x080dc1b8", "0x080dc1e6"]], "body_ROM_sha256": "46b7e6c90e1e9996490a75ea1d2ef325956d0e0d9b3642340ae9aa23d1a30483"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc1e8 clear_pack_total_dp_tile_buffer

范围: OWNED. before name: zero_fill_pack_info_obj_vram.

```text
void clear_pack_total_dp_tile_buffer(void *dst);
```

Before PLATE SHA256: 5fde17998609acb065799de731f4619388c034e6814907ffb4f004dad2060dfb.完整before见primitive;body SHA256 d4354eba11b2585ba18a310609c73d2c7ae6f5fc8b2e84f6bf14277733bae935.

After (210 ASCII):

```text
Clear0x440 bytes at caller destination r0 through zero_fill_halfword_wrapper. This is the17x2 total-DP character buffer size. Current callers supply BG text destinations; the wrapper selects no fixed VRAM area.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13010, "entry": "080dc1e8", "body_ranges": [["0x080dc1e8", "0x080dc1f6"]], "body_ROM_sha256": "d4354eba11b2585ba18a310609c73d2c7ae6f5fc8b2e84f6bf14277733bae935"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc1f8 render_pack_total_dp_tiles

范围: OWNED. before name: render_pack_card_stat_byte_to_sprite.

```text
void render_pack_total_dp_tiles(void *dst);
```

Before PLATE SHA256: 4c99ec8e81694b1d3114beb430b9ae06180493f4ec0172ae64c1089ee30cef8c.完整before见primitive;body SHA256 98fb62bad6e81a0bc3bc5458504903f79d86c7df5d94e5a3b15044e261ddf8ed.

After (313 ASCII):

```text
Render localized logical0x13ef(Total), the decimal u32 at pack_ui_state+0x18(03005868), and logical0x138f(DP). Configure a17x2 line buffer. Draw outline/foreground layers for the Total prefix at(2,3), then the amount plus DP at X130 minus its measured width. Commit to caller tile destination r0 with background0.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13020, "entry": "080dc1f8", "body_ranges": [["0x080dc1f8", "0x080dc300"]], "body_ROM_sha256": "98fb62bad6e81a0bc3bc5458504903f79d86c7df5d94e5a3b15044e261ddf8ed"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc32c write_pack_total_dp_bg_tile_map

范围: OWNED. before name: fill_pack_obj_tile_region_17col.

```text
void write_pack_total_dp_bg_tile_map(u16 *dst, u32 tile, u32 palette);
```

Before PLATE SHA256: f02902f38860cf882d8f81b0dbe92910b94ddc1e091086b844cb524c653c1a4f.完整before见primitive;body SHA256 69ad03daafe5f3ec032219eeac690dea5ad905e307d7b9c4798820553e79645b.

After (215 ASCII):

```text
Write a2x17 BG tile-map sequence to caller destination r0. Increment tile r1 after every halfword and OR((r2&15)<<12). Row starts are64 bytes apart:34 bytes written plus30 skipped. Current callers map total-DP text.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13166, "entry": "080dc32c", "body_ranges": [["0x080dc32c", "0x080dc35a"]], "body_ROM_sha256": "69ad03daafe5f3ec032219eeac690dea5ad905e307d7b9c4798820553e79645b"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc35c clear_pack_total_dp_bg_tile_map

范围: OWNED. before name: fill_pack_obj_tile_row_17col_leaf.

```text
void clear_pack_total_dp_bg_tile_map(u16 *dst, u32 palette);
```

Before PLATE SHA256: bffed227e30d166700dada83fc048bf1864688801791c71f1287368a308dc966.完整before见primitive;body SHA256 8ba16fae7d3537dc2b528f3a70d1ea3afbf70003ede3223e4eb9060244d65009.

After (196 ASCII):

```text
Fill a2x17 BG tile-map area at r0 with(r1&15)<<12. Row starts are64 bytes apart:34 bytes written plus30 skipped. No tile index is added and r2 is not consumed. Used by the total-DP map clear path.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13195, "entry": "080dc35c", "body_ranges": [["0x080dc35c", "0x080dc378"]], "body_ROM_sha256": "8ba16fae7d3537dc2b528f3a70d1ea3afbf70003ede3223e4eb9060244d65009"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc378 load_pack_new_badge_obj_tiles

范围: OWNED. before name: load_pack_card_tile_row_to_obj_vram.

```text
void load_pack_new_badge_obj_tiles(u32 tile_index, u32 palette_bank);
```

Before PLATE SHA256: 6dbbd3bd5f645d30f03261df451cf1378b107fd3960084abe0754e40423c7357.完整before见primitive;body SHA256 359ff756eed99a7be17b754450fa18f53f56c3c461c9ef31a812d8528b3500f1.

After (211 ASCII):

```text
Load the32x16 NEW badge from tile-resource field2 as4x2 tiles to OBJ_TILE_VRAM_BASE+32*r0. When unsigned r1<=15, copy its32-byte field2 palette to OBJ_PALRAM_BASE+32*r1; larger values skip only the palette copy.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13221, "entry": "080dc378", "body_ranges": [["0x080dc378", "0x080dc3a8"]], "body_ROM_sha256": "359ff756eed99a7be17b754450fa18f53f56c3c461c9ef31a812d8528b3500f1"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc3b8 load_pack_paging_arrow_obj_tiles

范围: OWNED. before name: load_pack_card_tile_row_to_obj_vram_b.

```text
void load_pack_paging_arrow_obj_tiles(u32 tile_index, u32 palette_bank);
```

Before PLATE SHA256: ea7c617ec1d1d14604bde90dbb870fac26afb68744a3ee077fc16eca55578342.完整before见primitive;body SHA256 0327c51a62ba8fc586b3f1dc5ef2a76d2e585df7328afb061c3be702a11897c0.

After (214 ASCII):

```text
Load the16x16 paging arrow from tile-resource field4 as2x2 tiles to OBJ_TILE_VRAM_BASE+32*r0. When unsigned r1<=15, copy its32-byte field4 palette to OBJ_PALRAM_BASE+32*r1; larger values skip only the palette copy.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13262, "entry": "080dc3b8", "body_ranges": [["0x080dc3b8", "0x080dc3e8"]], "body_ROM_sha256": "0327c51a62ba8fc586b3f1dc5ef2a76d2e585df7328afb061c3be702a11897c0"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc3f8 load_pack_ok_marker_obj_tiles

范围: OWNED. before name: load_pack_card_tile_row_to_obj_vram_c.

```text
void load_pack_ok_marker_obj_tiles(u32 tile_index, u32 palette_bank);
```

Before PLATE SHA256: 90ca00e37ef8495cb09fa1f0f0fbac77e125df8b443778923babb98a86f7f1e2.完整before见primitive;body SHA256 e2404f801127ab14456b2632c9f2c740c32dce6dc24f501bfda6ee98c1b94d2f.

After (211 ASCII):

```text
Load the32x32 OK marker from tile-resource field3 as4x4 tiles to OBJ_TILE_VRAM_BASE+32*r0. When unsigned r1<=15, copy its32-byte field3 palette to OBJ_PALRAM_BASE+32*r1; larger values skip only the palette copy.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13303, "entry": "080dc3f8", "body_ranges": [["0x080dc3f8", "0x080dc428"]], "body_ROM_sha256": "e2404f801127ab14456b2632c9f2c740c32dce6dc24f501bfda6ee98c1b94d2f"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc438 load_pack_r_button_hint_obj_tiles

范围: OWNED. before name: load_pack_multi_card_tiles_to_obj_vram.

```text
void load_pack_r_button_hint_obj_tiles(const u16 *tile_indices, u32 palette_bank);
```

Before PLATE SHA256: db78a7dc6fa43ff2de9bcbe58ad28ca42b6eb701eae3cffce72e67bd91717b50.完整before见primitive;body SHA256 5d969e5cd618fa1726b818e921dfdab762b15693e765f8056bfc02c2abc446ce.

After (290 ASCII):

```text
Load three16x16 R-button hint frames from tile-resource field5 into OBJ_TILE_VRAM_BASE+32*index for the three u16 indices at r0. Frames are2x2 tiles and128 bytes apart. When unsigned r1<=15, copy the32-byte field5 palette to OBJ_PALRAM_BASE+32*r1; larger values skip only that palette copy.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13345, "entry": "080dc438", "body_ranges": [["0x080dc438", "0x080dc47a"]], "body_ROM_sha256": "5d969e5cd618fa1726b818e921dfdab762b15693e765f8056bfc02c2abc446ce"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc48c dispatch_pack_card_aob_by_type

范围: OWNED. before name: dispatch_pack_card_aob_by_type.

```text
void dispatch_pack_card_aob_by_type(u32 type, void *ctx);
```

Before PLATE SHA256: bb68b410acb5c21b0ce9c90535d98a64fb66d91acb646a867bbb4ff06abe1115.完整before见primitive;body SHA256 cd85267d3729dd47fb553d1a7c2a97fd3ae47b180311fe0109a93b42612a778b.

After (235 ASCII):

```text
Choose animation variant0 for type r0==1,1 for type2, or2 for every other type. Call init_aob_ctx_with_anm_entry with context r1, that variant and flags0. No third input argument is consumed, and the context address is caller-supplied.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13396, "entry": "080dc48c", "body_ranges": [["0x080dc48c", "0x080dc4ae"]], "body_ROM_sha256": "cd85267d3729dd47fb553d1a7c2a97fd3ae47b180311fe0109a93b42612a778b"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc4b0 init_pack_card_slot_aob_from_ptn

范围: OWNED. before name: init_pack_card_slot_aob_from_ptn.

```text
void init_pack_card_slot_aob_from_ptn(u32 tile_input, u32 upper_input, void *ctx);
```

Before PLATE SHA256: 2f45d9a82e9a34867a179191c42c8679f09573563d2e2c9440c3735d25f4ca48.完整before见primitive;body SHA256 eb986529bcca5747b5fe6ae6a6783f2878afe1b0881e76d014650641d5a005e3.

After (340 ASCII):

```text
Initialize context r2 from pattern resource field7. Pass u16(r0)|(r1<<16) and flag1 to init_aob_ctx_from_ptnsect. That helper sets the context palette from r0&15 and initially takes its tile base from u16(r1); afterward this wrapper overwrites ctx+0x10 with u16(r0). Set ctx+0x13 bit0 and bits2:1 to1. No animation variant is selected here.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13424, "entry": "080dc4b0", "body_ranges": [["0x080dc4b0", "0x080dc4e6"]], "body_ROM_sha256": "eb986529bcca5747b5fe6ae6a6783f2878afe1b0881e76d014650641d5a005e3"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc4ec write_pack_card_tile_rows_to_obj_vram

范围: OWNED. before name: write_pack_card_tile_rows_to_obj_vram.

```text
void write_pack_card_tile_rows_to_obj_vram(u32 tile_index, u32 palette_bank);
```

Before PLATE SHA256: 48d55cd16afcc25efb475952f0d16cd9f9260c2ec28bb28e57c50b1b09aafec3.完整before见primitive;body SHA256 ecd107dad4a5e1dd6255b6c5aa450f2900b28c288544637f9f195e4e4a541830.

After (280 ASCII):

```text
Copy field7 tile data to OBJ_TILE_VRAM_BASE+32*r0 as eight tiles per row for six rows. write_tile_rows_to_vram_by_mode advances destination rows1024 bytes and source rows16 tiles(512 bytes). When unsigned r1<=15, copy32 bytes from palette resource field7 to OBJ_PALRAM_BASE+32*r1.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13464, "entry": "080dc4ec", "body_ranges": [["0x080dc4ec", "0x080dc524"]], "body_ROM_sha256": "ecd107dad4a5e1dd6255b6c5aa450f2900b28c288544637f9f195e4e4a541830"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc534 tick_pack_card_aob_frame

范围: OWNED. before name: tick_pack_card_aob_frame.

```text
void tick_pack_card_aob_frame(u32 packed_xy, u32 attr2_input, void *ctx);
```

Before PLATE SHA256: 6926602ce8da273926f24af2fcd31a612b64770cf57e5910fd585c0b393dc252.完整before见primitive;body SHA256 1de0ee1cb18aeecd8cc9bf530a55d8db18683a192247cd069625f5f0315caaf9.

After (355 ASCII):

```text
Advance AOB context r2 with tick_aob_frame_counter, then render its current pattern through render_aob_frame_to_oam. Forward r0 as packed X(low16)/Y(high16), pass0 for the callee's third argument and u8(r1) for its fourth argument, which is shifted10 into attr2. This wrapper does not take an OAM destination pointer or Y-only input and returns no status.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13502, "entry": "080dc534", "body_ranges": [["0x080dc534", "0x080dc558"]], "body_ROM_sha256": "1de0ee1cb18aeecd8cc9bf530a55d8db18683a192247cd069625f5f0315caaf9"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc558 render_pack_centered_label_tiles

范围: OWNED. before name: render_pack_label_to_bg_tile_vram.

```text
void render_pack_centered_label_tiles(void *dst, const char *text);
```

Before PLATE SHA256: 1810a8d8ca8147548ad1a857ee73284fa18f032f61ccdeb71bb06ace2b0c8d80.完整before见primitive;body SHA256 df902103ad5c1d5c6583a799560f67007204fb977590f76a855453a6fb244bba.

After (334 ASCII):

```text
Clear416 bytes at destination r0 and r0+1024. If string r1 is null, return after clearing. Otherwise configure a13x2 line buffer, center the string at X=(104-pixel_width)/2 and Y3 with glyph parameter0x0107, then write the tiles with background0. The destination is caller-selected; current label wrappers supply OBJ character memory.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13527, "entry": "080dc558", "body_ranges": [["0x080dc558", "0x080dc5de"]], "body_ROM_sha256": "df902103ad5c1d5c6583a799560f67007204fb977590f76a855453a6fb244bba"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc5ec copy_pack_card_palette_to_obj_pal

范围: OWNED. before name: copy_pack_card_palette_to_obj_pal.

```text
void copy_pack_card_palette_to_obj_pal(u32 palette_bank);
```

Before PLATE SHA256: d61d5a17338ff592f8f92a6b5725211a09926b967044dcf9d981154c0ffe4c10.完整before见primitive;body SHA256 cfbee9ab72cd243125d279811d0d19d64389bbf5db6c46e94b22c231ea794205.

After (187 ASCII):

```text
When unsigned r0<=15, copy the32-byte name_o_palette_data palette to OBJ_PALRAM_BASE+32*r0. Values above15 skip the copy. This function consumes a palette-bank index and returns no value.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13607, "entry": "080dc5ec", "body_ranges": [["0x080dc5ec", "0x080dc604"]], "body_ROM_sha256": "cfbee9ab72cd243125d279811d0d19d64389bbf5db6c46e94b22c231ea794205"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc60c render_pack_details_label_obj_tiles

范围: OWNED. before name: render_pack_label_text_a_to_bg_vram.

```text
void render_pack_details_label_obj_tiles(u32 tile_index);
```

Before PLATE SHA256: 3aaf1435b1dfda1e5325c1155a1a8b6a4995e9bc1fe5f2d00fc441243a7787e9.完整before见primitive;body SHA256 1bd3ae38ae7641e3fcc77b933f63d349c024900236465b5a84cb6df3e229046e.

After (223 ASCII):

```text
Resolve localized logical0x13f8(Pack details) using language bits2:0, then call render_pack_centered_label_tiles at OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index, with no local clamp or u8 truncation. Return no value.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13639, "entry": "080dc60c", "body_ranges": [["0x080dc60c", "0x080dc64c"]], "body_ROM_sha256": "1bd3ae38ae7641e3fcc77b933f63d349c024900236465b5a84cb6df3e229046e"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc664 render_pack_price_label_obj_tiles

范围: OWNED. before name: render_pack_label_text_b_to_bg_vram.

```text
void render_pack_price_label_obj_tiles(u32 tile_index);
```

Before PLATE SHA256: 1ce8c1b8b4ea3c147dc0ebbab07a7d3ead09023d726b0431224ccab40dd2e8c4.完整before见primitive;body SHA256 8a554503157f1f7af390dcc545fd1a9d0b1237afd0f999390a134abbece494f2.

After (323 ASCII):

```text
Resolve localized logical0x13f9(%dDP/pack) using language bits2:0, then call render_pack_centered_label_tiles at OBJ_TILE_VRAM_BASE+32*r0. This wrapper renders the unexpanded localized format template without supplying a numeric expansion argument. The tile-index input has no local clamp or u8 truncation. Return no value.
```

Evidence: [{"path": "asm/18_pack_card_info.s", "line": 13698, "entry": "080dc664", "body_ranges": [["0x080dc664", "0x080dc6a4"]], "body_ROM_sha256": "8a554503157f1f7af390dcc545fd1a9d0b1237afd0f999390a134abbece494f2"}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc8b8 render_pack_label_default_to_bg_vram

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_label_default_to_bg_vram.

```text
void render_pack_label_default_to_bg_vram(u32 tile_index);
```

Before PLATE SHA256: b07581c0364931a26fe8689e06068ce6eb79ffee9b721076da60b29fbd9c03db.完整before见primitive;body SHA256 aa367d80d122f221115da4a4e8d8e4118a1e2562e3224dda0c58677ff54caba0.

After (304 ASCII):

```text
Call render_pack_centered_label_tiles at OBJ_TILE_VRAM_BASE+32*r0 with a null string. The delegated routine only clears two416-byte spans with1024-byte row stride. The input is a tile index; no local range clamp or u8 truncation is applied. This wrapper selects OBJ character memory and returns no value.
```

Evidence: [{"actual_before_function_entry": "080dc8b8", "body_ranges": [["0x080dc8b8", "0x080dc8ca"]], "body_ROM_sha256": "aa367d80d122f221115da4a4e8d8e4118a1e2562e3224dda0c58677ff54caba0", "old_token_hits": ["render_pack_label_to_bg_tile_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc8d0 render_pack_label_str13f1_to_bg_vram

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_label_str13f1_to_bg_vram.

```text
void render_pack_label_str13f1_to_bg_vram(u32 tile_index);
```

Before PLATE SHA256: 0608545f5a056739786b909c4a82d9ce86b8cf737faf748bececd5837ba88777.完整before见primitive;body SHA256 4ca08bf9f3795a262824c7852c301ff5ba911f97932722209d6259a67bb5455b.

After (308 ASCII):

```text
Resolve localized logical string0x13f1 using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.
```

Evidence: [{"actual_before_function_entry": "080dc8d0", "body_ranges": [["0x080dc8d0", "0x080dc910"]], "body_ROM_sha256": "4ca08bf9f3795a262824c7852c301ff5ba911f97932722209d6259a67bb5455b", "old_token_hits": ["render_pack_label_to_bg_tile_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc928 render_pack_label_str1390_to_bg_vram

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_label_str1390_to_bg_vram.

```text
void render_pack_label_str1390_to_bg_vram(u32 tile_index);
```

Before PLATE SHA256: 275c5d457ebd9586a43e517e3af4be21404a818b58b84e46eca74b28fb260fc8.完整before见primitive;body SHA256 43fc41ed16f38edb90c8c89bd8bc4092299c2597de68712ab4673503e08fbe83.

After (308 ASCII):

```text
Resolve localized logical string0x1390 using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.
```

Evidence: [{"actual_before_function_entry": "080dc928", "body_ranges": [["0x080dc928", "0x080dc968"]], "body_ROM_sha256": "43fc41ed16f38edb90c8c89bd8bc4092299c2597de68712ab4673503e08fbe83", "old_token_hits": ["render_pack_label_to_bg_tile_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc980 render_pack_label_str13fa_to_bg_vram

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_label_str13fa_to_bg_vram.

```text
void render_pack_label_str13fa_to_bg_vram(u32 tile_index);
```

Before PLATE SHA256: 2a11a58040019d09a5aee57c88eb188affce1a82d64b4ad062ae2637c1ac2ac3.完整before见primitive;body SHA256 e68fcc159a4cf9a1152fec68e733c667c90df1bacadf756f6ac416cdc88213b3.

After (308 ASCII):

```text
Resolve localized logical string0x13fa using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.
```

Evidence: [{"actual_before_function_entry": "080dc980", "body_ranges": [["0x080dc980", "0x080dc9c0"]], "body_ROM_sha256": "e68fcc159a4cf9a1152fec68e733c667c90df1bacadf756f6ac416cdc88213b3", "old_token_hits": ["render_pack_label_to_bg_tile_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dc9d8 render_pack_label_str13fb_to_bg_vram

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_label_str13fb_to_bg_vram.

```text
void render_pack_label_str13fb_to_bg_vram(u32 tile_index);
```

Before PLATE SHA256: 9d4a5f695c71d8659f1ebd3a2293446226a23ebde52ff922ca9ac48267fdc642.完整before见primitive;body SHA256 94b36ed7c9c8ad793b18283d6a0ad769555444084fe79c5424b757e80d5d952c.

After (308 ASCII):

```text
Resolve localized logical string0x13fb using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.
```

Evidence: [{"actual_before_function_entry": "080dc9d8", "body_ranges": [["0x080dc9d8", "0x080dca18"]], "body_ROM_sha256": "94b36ed7c9c8ad793b18283d6a0ad769555444084fe79c5424b757e80d5d952c", "old_token_hits": ["render_pack_label_to_bg_tile_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dca30 render_pack_label_str7ee_to_bg_vram

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_label_str7ee_to_bg_vram.

```text
void render_pack_label_str7ee_to_bg_vram(u32 tile_index);
```

Before PLATE SHA256: 8508a6b939dbf84452e717adc39547c1d9126569d9f2b7f009667b3be41cd74f.完整before见primitive;body SHA256 c3ecf428dac68154f34f8e4ab9a823195677c908b8c2a1d638655ff395276149.

After (307 ASCII):

```text
Resolve localized logical string0x7ee using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.
```

Evidence: [{"actual_before_function_entry": "080dca30", "body_ranges": [["0x080dca30", "0x080dca70"]], "body_ROM_sha256": "c3ecf428dac68154f34f8e4ab9a823195677c908b8c2a1d638655ff395276149", "old_token_hits": ["render_pack_label_to_bg_tile_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080dca88 render_pack_label_str7ef_to_bg_vram

范围: NECESSARY_EXTERNAL_R5. before name: render_pack_label_str7ef_to_bg_vram.

```text
void render_pack_label_str7ef_to_bg_vram(u32 tile_index);
```

Before PLATE SHA256: 9472388b540a8e35120cdd722f2185f5ac3e6a33f3ec5ca22f55302c004fa670.完整before见primitive;body SHA256 11cb28aee7ad8b0b584e8b680bf2f0c23d00dc95cc9fbf6a15762acf8ee6ba01.

After (307 ASCII):

```text
Resolve localized logical string0x7ef using the language flag low3 bits. Call render_pack_centered_label_tiles with the string and destination OBJ_TILE_VRAM_BASE+32*r0. The input is a tile index; no local range clamp or u16 truncation is applied. This wrapper returns no value and does not choose BG memory.
```

Evidence: [{"actual_before_function_entry": "080dca88", "body_ranges": [["0x080dca88", "0x080dcac8"]], "body_ROM_sha256": "11cb28aee7ad8b0b584e8b680bf2f0c23d00dc95cc9fbf6a15762acf8ee6ba01", "old_token_hits": ["render_pack_label_to_bg_tile_vram"], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080f2c2c render_text_with_u16_width

范围: NECESSARY_EXTERNAL_R5. before name: render_text_with_u16_width.

```text
u32 render_text_with_u16_width(s32 x, s32 y, u32 glyph_param, const char *text);
```

Before PLATE SHA256: 0533c1b74ac5ca2879da529b67b12c723c7aa564b30b2823dea0ed4ab7bc2900.完整before见primitive;body SHA256 2527c664495c794a7e59601bec20c16989620d3cfa39125d1159bc838742d03d.

After (330 ASCII):

```text
Zero-extend r2 from its low16 bits, then delegate to text_render_wrapper with r0, r1 and r3 unchanged. r2 is the packed glyph-render parameter consumed by the delegated glyph loop, not a column width. Return the delegated r0 result, the consumed string byte count. The function name is a historical alias; native ABI is unchanged.
```

Evidence: [{"actual_before_function_entry": "080f2c2c", "body_ranges": [["0x080f2c2c", "0x080f2c3a"]], "body_ROM_sha256": "2527c664495c794a7e59601bec20c16989620d3cfa39125d1159bc838742d03d", "old_token_hits": [], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

## 080f7528 write_tile_rows_to_vram_by_mode

范围: NECESSARY_EXTERNAL_R5. before name: write_tile_rows_to_vram_by_mode.

```text
void write_tile_rows_to_vram_by_mode(void *dst, const void *src, u32 columns, u32 rows, u32 source_stride_tiles);
```

Before PLATE SHA256: 826e3b5c8d400b65b2d2d0a8f07f0998ff8bc693cdc69231e724ba75665a6038.完整before见primitive;body SHA256 7ffc54bb05134b9f84ef38939eab7a98708b27307d4b9f8559e0530c89fbae19.

After (347 ASCII):

```text
Copy u16(r3) tile rows from source r1 to destination r0. Each row copies u16(r2)*32 bytes; destination row stride is1024 bytes and source row stride is u16(the fifth argument)*32 bytes. With null source, zero the same row byte count instead. A zero row count performs no writes. The fifth argument is a source stride in tiles, not a column offset.
```

Evidence: [{"actual_before_function_entry": "080f7528", "body_ranges": [["0x080f7528", "0x080f758c"]], "body_ROM_sha256": "7ffc54bb05134b9f84ef38939eab7a98708b27307d4b9f8559e0530c89fbae19", "old_token_hits": [], "support": {"path": "output/refine-run-20261128-f18/f18-seg7-all25-source-rename-token-survey-partial-v1.json", "size": 77057, "sha256": "d67ce576680e55f75e474e91ceb87cd52f16490439f9e12dfdebbd5332fc839f"}}]. Confidence:high. Native ABI/body/types/context/unapprovedrefs KEEP.

