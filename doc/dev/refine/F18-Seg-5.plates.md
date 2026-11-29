# Refine Plates: F18-Seg-5

日期: 2026-11-28. 14PLATE, 9个owned误名候选. 所有after ASCII且<=500字符. 签名仅DOC_ONLY, native return/参数/CC/stack/body全保持.

## 0x080d9a00 init_pack_list_detail_display

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: 1f7dfb2256f0243e1ce363018772749800a1554506fc3613d143e6fc47ae989c.

~~~c
u32 init_pack_list_detail_display(void);
~~~

~~~text
Prepare the pack-list detail display and return1. Refresh slot positions and current DP balance tiles, then clear/refill the selected name, cached price, owned-percentage and Total DP BG rows. Write the DP tile map, set BG priorities3=0/0=1/1=2/2=2, BLDCNT/BLDALPHA and the20-frame timer. If scene flag bit0 is set, also draw visible banners at priority0.
~~~

字符数: 355. evidence: asm/18_pack_card_info.s:7726.

## 0x080d9ae8 tick_pack_list_entry_fade_in

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: ac1de198bc4ce45bd085891fc382b344955b0987bb7bbeb44c96af4911fe77c8.

~~~c
u32 tick_pack_list_entry_fade_in(void);
~~~

~~~text
Tick pack-list entry fade-in. Decrement and clamp the signed counter to0..20; positive values update BLDALPHA, while zero installs final BG priorities/blend values and returns completion. Always set DISPCNT0x1d00, outline X from the selected slot and Y80, and draw outline/banners/action labels. Banner priority follows scene flag bit0; action-label priority is2 while the clamped fade counter is greater than1, otherwise1. No scene step is written.
~~~

字符数: 449. evidence: asm/18_pack_card_info.s:7834.

## 0x080d9c10 init_pack_list_control_row_focus

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: 39db9dfb5e3a3b3b5f9e6ca1c6e2e0baae426391bb7357bc962fc74d8b77c36f.

~~~c
void init_pack_list_control_row_focus(void);
~~~

~~~text
Begin control-row focus on the pack list. Set scene row and selected index to1, select outline layout1, and initialize its interpolation toward X120,Y152 over4 frames. The scene base is pack_ui_state+0x0c. This initializer does not advance the interpolation or change the display step.
~~~

字符数: 285. evidence: asm/18_pack_card_info.s:7985.

## 0x080d9c38 tick_pack_list_navigation

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: f9bd7e1f4ba3c1d2fda2b92c040a0e7761244c910a5fd30f2a8013bfb8cc050c.

~~~c
u32 tick_pack_list_navigation(void);
~~~

~~~text
Handle pack-list B/A/direction/R input with visible-pack and control-row navigation. Update selection, page-direction flags, outline interpolation and display-step requests; R on a pack opens its localized name overlay. When a pack row is active, update its current pack ID and tick name scrolling. Draw outline, quantity, NEW badges/arrows, action labels and banners. Return the accepted-transition flag; the outer dispatcher increments the current step for a nonzero result.
~~~

字符数: 476. evidence: asm/18_pack_card_info.s:8005.

## 0x080d9ffc tick_pack_list_page_slide_out

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: 318ee4f01e797959aab89402e25cbd1807b80f1c9114da508d0dd13a47b1a4f8.

~~~c
u32 tick_pack_list_page_slide_out(void);
~~~

~~~text
Slide the current pack page out. Initialize staggered8-frame slot motions once, targeting X=-32 or272 according to flag bit2, and clear name/price/percentage BG rows. Update signed positions and draw labels at priority1 and banners at priority3. When the signed scene timer becomes negative, change page base by the departing visible count or-5, regenerate quantity tiles, clear the initialization flag, set display step8 and return1; otherwise return0.
~~~

字符数: 453. evidence: asm/18_pack_card_info.s:8475.

## 0x080da198 init_next_pack_list_visible_entry

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: 5c608baa88ad0fe0ee7d3e3e262f6ffa459e6c5d01959ed858607cc1778f5088.

~~~c
u32 init_next_pack_list_visible_entry(void);
~~~

~~~text
Initialize one visible pack entry using the signed scene counter, then increment its u16 counter. Compare the updated signed-loaded index with visibleCount using the unsigned branch condition. Set display step9 and return1 when the comparison finishes the page; otherwise return0. Always draw action labels at priority1. This does not draw a slot highlight.
~~~

字符数: 357. evidence: asm/18_pack_card_info.s:8686.

## 0x080da1d8 tick_pack_list_page_slide_in

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: 9197e108f46e5687b34d624deec1395ad88854e29ec1ccbbfc0174c5f7fa3b82.

~~~c
u32 tick_pack_list_page_slide_in(void);
~~~

~~~text
Slide the incoming pack page in. Set normal targets, initialize offscreen start X=-32 or272 and staggered8-frame counters once, then interpolate positions. At each slot counter0, request synchronization feedback and clear the input latch. On negative scene timer, select the first or last visible slot, position the outline at its X,Y80, clear the initialization flag, set display step6 and return1. Draw labels at priority1 and banners at priority3 each call.
~~~

字符数: 460. evidence: asm/18_pack_card_info.s:8719.

## 0x080da388 tick_pack_list_scroll_interp

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: 419917b7d5cdac99cbd230633353d923ab11d6bf95a63b33e0409ed61d265e08.

~~~c
u32 tick_pack_list_scroll_interp(void);
~~~

~~~text
Tick pack-list outline interpolation. When complete, choose outline layout0 for a pack row or1 for a control row, clear the name/price/percentage BG rows with0xffff, and set display step6. Draw outline, pack icons only on the pack row, quantities, NEW badges/arrows, action labels and banners. Return the interpolation completion flag.
~~~

字符数: 335. evidence: asm/18_pack_card_info.s:8943.

## 0x080da410 refresh_pack_list_selection_display

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: eb07bee1a492a1dcb7571a41ba25cb03b1248f2f06a52e511407273ddda970ca.

~~~c
u32 refresh_pack_list_selection_display(void);
~~~

~~~text
Refresh selection-dependent pack-list display. On a pack row, refill selected name/price/owned-percentage BG rows and draw outline/icons. Always draw quantities, NEW badges/arrows, action labels at priority1 and banners at priority3. Set display step4 and return1. The outer dispatcher then increments that step.
~~~

字符数: 312. evidence: asm/18_pack_card_info.s:9007.

## 0x080da46c tick_pack_list_selected_pack_focus

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: ab36c7ea140827c0423b7eb861a91e5f54540656c34e10fa01fc4bbe6e8046a5.

~~~c
u32 tick_pack_list_selected_pack_focus(void);
~~~

~~~text
Focus the selected pack while moving other slots240 pixels outward over five-frame motions. Initialize BG blending and a10-frame timer. For positive countdown t, update BLDALPHA and selected affine coefficient128+trunc(128*t/10). At nonpositive t install final BG/display values. Only negative t completes: set scene mode1, save absolute selection, clear flags and set display step19. Draw labels at priority2 and banners at priority3; return completion.
~~~

字符数: 454. evidence: asm/18_pack_card_info.s:9048.

## 0x080da6b8 tick_pack_list_exit_collapse

范围: OWNED_CURRENT_SEGMENT. confidence=high. body SHA256: b27c38788fb4147de34f57e22bc05a057b1af5648955f5691783f790df2f2eb6.

~~~c
u32 tick_pack_list_exit_collapse(void);
~~~

~~~text
Collapse visible pack slots toward X120,Y80 with staggered8-frame position and affine-coefficient interpolation. Blend while the scene timer is positive and set DISPCNT0x0800 when nonpositive. Only a negative timer completes: set scene mode4, finalize BG priorities/blending, clear flag bits0/1 and set display step19. Draw action labels at priority1 and banners at priority3 each call. Return the completion flag.
~~~

字符数: 414. evidence: asm/18_pack_card_info.s:9351.

## 0x080dba64 render_pack_draw_counter_to_sprite_vram

范围: NECESSARY_EXTERNAL_R5_PARAMETERS_AND_UNITS_ONLY. confidence=high. body SHA256: dbb8b16eded281cd32cffc2160d2dc165146413372ec19e3e4b5259fa9f3f399.

~~~c
void render_pack_draw_counter_to_sprite_vram(void *tile_dst);
~~~

~~~text
Render the current DP balance from EWRAM0x02006c38, clamped to99,999,999, into the caller tile destination r0. Set up a9x2 line buffer, render digit layers and the localized DP label from logical string0x138f, then commit the line buffer with background parameter0. The destination is caller-supplied; the current pack-list caller uses BG tile VRAM0x06000000. This is not a lifetime draw counter.
~~~

字符数: 396. evidence: asm/18_pack_card_info.s:12101.

## 0x080dbb80 write_pack_name_oam_tile_sequence

范围: NECESSARY_EXTERNAL_R5_PARAMETERS_AND_UNITS_ONLY. confidence=high. body SHA256: b6f3a74fede9a7a5c00610203e05e9f16f752bb49061d8628607468612da8a85.

~~~c
void write_pack_name_oam_tile_sequence(void *map_dst, u32 first_tile, u32 palette);
~~~

~~~text
Write a2x9 tile-map sequence to caller destination r0. Starting at tile index r1, store18 halfwords of the incrementing index OR((r2&15)<<12). Advance destination64 bytes between row starts: nine halfword stores plus a46-byte gap. The current caller supplies BG map0x0600e426. These are tile-map halfwords, not OAM entries.
~~~

字符数: 323. evidence: asm/18_pack_card_info.s:12245.

## 0x080dc82c create_pack_name_text_overlay

范围: NECESSARY_EXTERNAL_R5_PARAMETERS_AND_UNITS_ONLY. confidence=high. body SHA256: 30636fe24c13d7c7f67329f4b89b09819642a81b40db228d3bc6cf32e1b59484.

~~~c
void create_pack_name_text_overlay(u32 pack_id);
~~~

~~~text
Create a localized pack-name text overlay for pack ID r0. Read the logical string ID from pack_info_table[r0*16+8], remap it and select the current language pointer. Call text_overlay_create with packed width30,height16, parameter r1=0 and the localized text in r2. No VRAM destination argument is supplied.
~~~

字符数: 307. evidence: asm/18_pack_card_info.s:14044.

## 自动显示名和旧表表达式

9个Function候选只对应8个已存在DEFAULT odd显示名. D9C11无符号且不创建. 8条既有callback .word同步新Fn名并保+1/原值. source primary=None保持. 普通LAB94/高寄存器74/44Bpadding不变.

532Function全部PLATE/EOL九旧名和FUN额外命中0. 必要external只DBA64/DBB80/DC82C的参数/单位说明, 不做未来段函数改名.
