@ ==== 21_font_title_scene.s ====
@ 日文字库颜色/状态 + AOB OAM + title_ex 场景状态机
.thumb
@ indeg=0 (no static callsite, no fn-ptr reference). Sub-type A.
@ Located immediately before FUN_080f4174; directly interacts with the EWRAM
@ glyph render context at 0x02006ed0.
@ 
@ Initializes the font_jp color fields and status flag in the render context.
@ 
@ r0 = palette data pointer (written to [0x02006ed0+0x18])
@ r1 = color_attr halfword (palette/color index, written to [0x02006ed0+0x2a])
@ r2 = color_index [0..15] (AND 0x0f -> nibble; expanded into [+0x28])
@ Returns: void (pop{r4,r5}; pop{r0}; bx r0)
@ 
@ Extracts r2 AND 0x0f nibble, then builds a 3-byte pattern
@ (nibble | nibble<<4 | nibble<<8) into [0x02006ed0+0x28] as color_lo halfword.
@ Writes r1 to [+0x2a] as color_hi, r0 to [+0x18] as palette ptr.
@ Clears [+0x2c..+0x32] (4 halfwords := 0x0000).
@ Finally OR-sets bit2 of [+0x15] to mark color as initialized.
@ 
@ Constants:
@   EWRAM_CTX = 0x02006ed0     (font_jp render context base)
@   COLOR_NIBBLE_MASK = 0x0f   (r2 low 4 bits = color nibble)
@   STATUS_FLAG_BIT2 = 0x04    (OR-set [+0x15] = color initialized flag)
@ 
@ Side effects:
@   [0x02006ed0+0x28] halfword := nibble-replicated color pattern
@   [0x02006ed0+0x2a] halfword := r1 (color_attr)
@   [0x02006ed0+0x18] word    := r0 (palette ptr)
@   [0x02006ed0+0x2c..+0x32] 4 halfwords := 0x0000
@   [0x02006ed0+0x15] byte bit2 := 1 (OR-set)
init_font_jp_color_and_state:
    push {r4,r5,lr}                          @ 080f413c 30b5
    lsls r2,r2,#0x10    @ 080f413e 1204
    lsrs r2,r2,#0x10    @ 080f4140 120c
    ldr r4, DWORD_080f4170                   @ 080f4142 0b4c
    movs r5,#0x0    @ 080f4144 0025
    movs r3,#0xf    @ 080f4146 0f23
    ands r2,r3    @ 080f4148 1a40
    lsls r3,r2,#0x4    @ 080f414a 1301
    orrs r3,r2    @ 080f414c 1343
    lsls r2,r3,#0x8    @ 080f414e 1a02
    orrs r3,r2    @ 080f4150 1343
    strh r3,[r4,#0x28]                       @ 080f4152 2385
    strh r1,[r4,#0x2a]                       @ 080f4154 6185
    str r0,[r4,#0x18]                        @ 080f4156 a061
    strh r5,[r4,#0x2c]                       @ 080f4158 a585
    strh r5,[r4,#0x2e]                       @ 080f415a e585
    strh r5,[r4,#0x30]                       @ 080f415c 2586
    strh r5,[r4,#0x32]                       @ 080f415e 6586
    movs r0,#0x4    @ 080f4160 0420
    ldrb r1,[r4,#0x15]                       @ 080f4162 617d
    orrs r0,r1    @ 080f4164 0843
    strb r0,[r4,#0x15]                       @ 080f4166 6075
    pop {r4,r5}                              @ 080f4168 30bc
    pop {r0}                                 @ 080f416a 01bc
    bx r0                                    @ 080f416c 0047
    .zero  0x2
DWORD_080f4170:
    .word  0x02006ed0                     @ 080f4170 d06e0002

@ indeg=0 (no static callsite, no fn-ptr reference). Sub-type A.
@ Located in the same region as init_font_jp_render_context; deeply interacts
@ with EWRAM glyph context at 0x02006ed0.
@ 
@ Renders one line of font_jp glyph data to the destination tile buffer.
@ 
@ Entry checks [0x02006ed0+0x14] bit7 (busy/active flag): if set, returns 0 immediately.
@ Otherwise loads the destination write pointer from [+0x18] and executes a
@ per-tile per-character BIC+OR color nibble write loop:
@   - reads 4-byte blocks from line_buffer [base+0x20]
@   - extracts color nibble from each byte
@   - applies masks 0xfff0/0xff0f/0xf0ff/0x0fff to BIC-clear then OR-write each nibble field
@   - advances source pointer +4 / dest pointer +2 per character
@   - outer loop steps dest row by [+0x2a]*0x20 (tile_width * 32)
@ Returns: r0 = 0 (row render complete) / 1 (rows remaining) / 0 (busy early exit)
@ 
@ r0/r1: internal loads at entry (not independent APCS parameters)
@ 
@ Constants:
@   EWRAM_CTX = 0x02006ed0
@   BUSY_FLAG = 0x80           (bit7 of [+0x14])
@   NIBBLE_MASKS = 0xfff0/0xff0f/0xf0ff/0x0fff (4 nibble field BIC masks)
@   MAX_CHARS_PER_LINE = 0x0f  (inner loop upper bound: cmp r0,#0x0f)
@   TILE_ROW_STRIDE = 0x20     (4bpp tile row = 32 bytes)
@ 
@ Side effects:
@   [dest tile write ptr (0x02006ed0+0x1c)] halfwords: BIC+OR per-char color nibble writes
@   [0x02006ed0+0x30] halfword += 1 (char column count)
@   [0x02006ed0+0x32] halfword += 1 (tile column index)
@   [0x02006ed0+0x2e] halfword += 1 (row index)
@   [0x02006ed0+0x18] word += [+0x2a]*0x20 (dest ptr advances to next row)
@   [0x02006ed0+0x2c] halfword += 1 (row complete count)
@   [0x02006ed0+0x15] byte bits[2:0] &= ~0x05 (clear dirty/init flags)
render_font_jp_line_to_dest:
    push {r4,r5,r6,r7,lr}                    @ 080f4174 f0b5
    .hword 0x464f    @ 080f4176 4f46
    .hword 0x4646    @ 080f4178 4646
    push {r6,r7}                             @ 080f417a c0b4
    .hword 0x4680    @ 080f417c 8046
    ldr r1, DWORD_080f4194                   @ 080f417e 0549
    movs r0,#0x80    @ 080f4180 8020
    ldrb r2,[r1,#0x14]                       @ 080f4182 0a7d
    ands r0,r2    @ 080f4184 1040
    lsls r0,r0,#0x18    @ 080f4186 0006
    lsrs r2,r0,#0x18    @ 080f4188 020e
    adds r6,r1,#0x0    @ 080f418a 0e1c
    cmp r2,#0x0                              @ 080f418c 002a
    beq LAB_080f4198                         @ 080f418e 03d0
    movs r0,#0x0    @ 080f4190 0020
    b LAB_080f4292                           @ 080f4192 7ee0
DWORD_080f4194:
    .word  0x02006ed0                     @ 080f4194 d06e0002
LAB_080f4198:
    ldr r0,[r6,#0x18]                        @ 080f4198 b069
    str r0,[r6,#0x1c]                        @ 080f419a f061
    strh r2,[r6,#0x2e]                       @ 080f419c f285
    ldrh r7,[r6,#0x8]                        @ 080f419e 3789
    lsls r0,r7,#0x16    @ 080f41a0 b805
    lsrs r0,r0,#0x18    @ 080f41a2 000e
    cmp r2,r0                                @ 080f41a4 8242
    bcs LAB_080f4254                         @ 080f41a6 55d2
    adds r4,r6,#0x0    @ 080f41a8 341c
    ldr r0, DWORD_080f4280                   @ 080f41aa 3548
    .hword 0x4684    @ 080f41ac 8446
    ldr r1, DWORD_080f4284                   @ 080f41ae 3549
    .hword 0x4689    @ 080f41b0 8946
LAB_080f41b2:
    ldrh r2,[r4,#0x32]                       @ 080f41b2 628e
    lsls r0,r2,#0x6    @ 080f41b4 9001
    add r0,r8                                @ 080f41b6 4044
    str r0,[r4,#0x20]                        @ 080f41b8 2062
    movs r0,#0x0    @ 080f41ba 0020
    strh r0,[r4,#0x30]                       @ 080f41bc 2086
LAB_080f41be:
    ldrh r1,[r4,#0x28]                       @ 080f41be 218d
    cmp r1,#0x0                              @ 080f41c0 0029
    beq LAB_080f41c8                         @ 080f41c2 01d0
    ldr r0,[r6,#0x1c]                        @ 080f41c4 f069
    strh r1,[r0,#0x0]                        @ 080f41c6 0180
LAB_080f41c8:
    ldr r5,[r4,#0x20]                        @ 080f41c8 256a
    ldrb r0,[r5,#0x0]                        @ 080f41ca 2878
    ldr r2,[r4,#0x1c]                        @ 080f41cc e269
    adds r3,r5,#0x0    @ 080f41ce 2b1c
    cmp r0,#0x0                              @ 080f41d0 0028
    beq LAB_080f41e2                         @ 080f41d2 06d0
    .hword 0x4660    @ 080f41d4 6046
    ldrh r7,[r2,#0x0]                        @ 080f41d6 1788
    ands r0,r7    @ 080f41d8 3840
    strh r0,[r2,#0x0]                        @ 080f41da 1080
    ldrb r1,[r3,#0x0]                        @ 080f41dc 1978
    orrs r0,r1    @ 080f41de 0843
    strh r0,[r2,#0x0]                        @ 080f41e0 1080
LAB_080f41e2:
    ldrb r0,[r3,#0x1]                        @ 080f41e2 5878
    cmp r0,#0x0                              @ 080f41e4 0028
    beq LAB_080f41f8                         @ 080f41e6 07d0
    .hword 0x4648    @ 080f41e8 4846
    ldrh r7,[r2,#0x0]                        @ 080f41ea 1788
    ands r0,r7    @ 080f41ec 3840
    strh r0,[r2,#0x0]                        @ 080f41ee 1080
    ldrb r7,[r3,#0x1]                        @ 080f41f0 5f78
    lsls r1,r7,#0x4    @ 080f41f2 3901
    orrs r0,r1    @ 080f41f4 0843
    strh r0,[r2,#0x0]                        @ 080f41f6 1080
LAB_080f41f8:
    ldrb r0,[r3,#0x2]                        @ 080f41f8 9878
    cmp r0,#0x0                              @ 080f41fa 0028
    beq LAB_080f420e                         @ 080f41fc 07d0
    ldr r0, DWORD_080f4288                   @ 080f41fe 2248
    ldrh r1,[r2,#0x0]                        @ 080f4200 1188
    ands r0,r1    @ 080f4202 0840
    strh r0,[r2,#0x0]                        @ 080f4204 1080
    ldrb r7,[r3,#0x2]                        @ 080f4206 9f78
    lsls r1,r7,#0x8    @ 080f4208 3902
    orrs r0,r1    @ 080f420a 0843
    strh r0,[r2,#0x0]                        @ 080f420c 1080
LAB_080f420e:
    ldrb r0,[r3,#0x3]                        @ 080f420e d878
    cmp r0,#0x0                              @ 080f4210 0028
    beq LAB_080f4224                         @ 080f4212 07d0
    ldr r0, DWORD_080f428c                   @ 080f4214 1d48
    ldrh r1,[r2,#0x0]                        @ 080f4216 1188
    ands r0,r1    @ 080f4218 0840
    strh r0,[r2,#0x0]                        @ 080f421a 1080
    ldrb r3,[r3,#0x3]                        @ 080f421c db78
    lsls r1,r3,#0xc    @ 080f421e 1903
    orrs r0,r1    @ 080f4220 0843
    strh r0,[r2,#0x0]                        @ 080f4222 1080
LAB_080f4224:
    adds r0,r5,#0x4    @ 080f4224 281d
    str r0,[r4,#0x20]                        @ 080f4226 2062
    adds r0,r2,#0x2    @ 080f4228 901c
    str r0,[r4,#0x1c]                        @ 080f422a e061
    ldrh r0,[r4,#0x30]                       @ 080f422c 208e
    adds r0,#0x1    @ 080f422e 0130
    strh r0,[r4,#0x30]                       @ 080f4230 2086
    lsls r0,r0,#0x10    @ 080f4232 0004
    lsrs r0,r0,#0x10    @ 080f4234 000c
    cmp r0,#0xf                              @ 080f4236 0f28
    bls LAB_080f41be                         @ 080f4238 c1d9
    ldrh r0,[r4,#0x32]                       @ 080f423a 608e
    adds r0,#0x1    @ 080f423c 0130
    strh r0,[r4,#0x32]                       @ 080f423e 6086
    ldrh r0,[r4,#0x2e]                       @ 080f4240 e08d
    adds r0,#0x1    @ 080f4242 0130
    strh r0,[r4,#0x2e]                       @ 080f4244 e085
    ldrh r2,[r4,#0x8]                        @ 080f4246 2289
    lsls r1,r2,#0x16    @ 080f4248 9105
    lsls r0,r0,#0x10    @ 080f424a 0004
    lsrs r0,r0,#0x10    @ 080f424c 000c
    lsrs r1,r1,#0x18    @ 080f424e 090e
    cmp r0,r1                                @ 080f4250 8842
    bcc LAB_080f41b2                         @ 080f4252 aed3
LAB_080f4254:
    ldrh r7,[r6,#0x2a]                       @ 080f4254 778d
    lsls r1,r7,#0x5    @ 080f4256 7901
    ldr r0,[r6,#0x18]                        @ 080f4258 b069
    adds r0,r0,r1    @ 080f425a 4018
    str r0,[r6,#0x18]                        @ 080f425c b061
    ldrh r1,[r6,#0x2c]                       @ 080f425e b18d
    adds r1,#0x1    @ 080f4260 0131
    strh r1,[r6,#0x2c]                       @ 080f4262 b185
    ldr r0,[r6,#0x8]                         @ 080f4264 b068
    lsls r0,r0,#0xe    @ 080f4266 8003
    lsls r1,r1,#0x10    @ 080f4268 0904
    lsrs r1,r1,#0x10    @ 080f426a 090c
    lsrs r0,r0,#0x18    @ 080f426c 000e
    cmp r1,r0                                @ 080f426e 8142
    bcc LAB_080f4290                         @ 080f4270 0ed3
    movs r0,#0x5    @ 080f4272 0520
    rsbs r0,r0,#0    @ 080f4274 4042
    ldrb r1,[r6,#0x15]                       @ 080f4276 717d
    ands r0,r1    @ 080f4278 0840
    strb r0,[r6,#0x15]                       @ 080f427a 7075
    movs r0,#0x0    @ 080f427c 0020
    b LAB_080f4292                           @ 080f427e 08e0
DWORD_080f4280:
    .word  0x0000fff0                     @ 080f4280 f0ff0000
DWORD_080f4284:
    .word  0x0000ff0f                     @ 080f4284 0fff0000
DWORD_080f4288:
    .word  0x0000f0ff                     @ 080f4288 fff00000
DWORD_080f428c:
    .word  0x00000fff                     @ 080f428c ff0f0000
LAB_080f4290:
    movs r0,#0x1    @ 080f4290 0120
LAB_080f4292:
    pop {r3,r4}                              @ 080f4292 18bc
    .hword 0x4698    @ 080f4294 9846
    .hword 0x46a1    @ 080f4296 a146
    pop {r4,r5,r6,r7}                        @ 080f4298 f0bc
    pop {r1}                                 @ 080f429a 02bc
    bx r1                                    @ 080f429c 0847
    .zero  0x2

@ 将 r0 (指针值) 存入 EWRAM 固定槽 0x02006ed0, 随后读取该结构体偏移 0x15 的标志字节, 清除 bit0 和 bit4 后写回. indeg=24, 由 card_info_page_init_bg0 及多个 bg/vram/display/palette 组合的页面初始化函数调用, 作用是在页面切换时登记当前显示上下文指针并将模式/dirty 标志复位为初始状态, 为后续 BG 渲染做前置清理.
store_ewram_ctx_ptr_and_clear_mode_flags:
    ldr r1, DAT_080f42b0                     @ 080f42a0 0349
    str r0,[r1,#0x0]                         @ 080f42a2 0860
    movs r0,#0x11    @ 080f42a4 1120
    rsbs r0,r0,#0    @ 080f42a6 4042
    ldrb r2,[r1,#0x15]                       @ 080f42a8 4a7d
    ands r0,r2    @ 080f42aa 1040
    strb r0,[r1,#0x15]                       @ 080f42ac 4875
    bx lr                                    @ 080f42ae 7047
DAT_080f42b0:
    .word  0x02006ed0                     @ 080f42b0 d06e0002

@ 由多个 text-box setup 函数（FUN_08017798 / FUN_08019820 等）在页面初始化阶段调用，负责将全局 font_jp 渲染上下文 (EWRAM 0x02006ed0, 104 字节) 清零后写入三项核心参数：VRAM 目标基址、水平方向 tile 数（width_tiles）、垂直方向 tile 数（height_tiles）。同时查询 EWRAM[0x02006c2c] 低 3 位确定 bpp/语言模式标志，从 font_jp_base_table 选出对应的渲染函数指针写入 context[+0x04]，最后在 context[+0x15] 置位 bit4（0x10）标记初始化完成。调用方随即修改 context[+0x08] 低位和 context[+0x15] 其它位完成各自的显示模式配置。
init_font_jp_render_context:
    push {r4,r5,r6,lr}                       @ 080f42b4 70b5
    .hword 0x4646    @ 080f42b6 4646
    push {r6}                                @ 080f42b8 40b4
    sub sp,#0x4                              @ 080f42ba 81b0
    .hword 0x4680    @ 080f42bc 8046
    adds r6,r1,#0x0    @ 080f42be 0e1c
    adds r4,r2,#0x0    @ 080f42c0 141c
    .hword 0x4669    @ 080f42c2 6946
    movs r0,#0x0    @ 080f42c4 0020
    strh r0,[r1,#0x0]                        @ 080f42c6 0880
    ldr r5, DAT_080f43a0                     @ 080f42c8 354d
    ldr r2, DAT_080f43a4                     @ 080f42ca 364a
    .hword 0x4668    @ 080f42cc 6846
    adds r1,r5,#0x0    @ 080f42ce 291c
    bl bios_cpu_set                          @ 080f42d0 1af092f8
    .hword 0x4640    @ 080f42d4 4046
    str r0,[r5,#0x0]                         @ 080f42d6 2860
    movs r0,#0xff    @ 080f42d8 ff20
    ands r6,r0    @ 080f42da 0640
    lsls r6,r6,#0x2    @ 080f42dc b600
    ldr r0, DAT_080f43a8                     @ 080f42de 3248
    ldrh r1,[r5,#0x8]                        @ 080f42e0 2989
    ands r0,r1    @ 080f42e2 0840
    orrs r0,r6    @ 080f42e4 3043
    strh r0,[r5,#0x8]                        @ 080f42e6 2881
    lsls r4,r4,#0x10    @ 080f42e8 2404
    lsrs r4,r4,#0x10    @ 080f42ea 240c
    movs r0,#0xff    @ 080f42ec ff20
    ands r4,r0    @ 080f42ee 0440
    lsls r4,r4,#0xa    @ 080f42f0 a402
    ldr r0,[r5,#0x8]                         @ 080f42f2 a868
    ldr r1, DAT_080f43ac                     @ 080f42f4 2d49
    ands r0,r1    @ 080f42f6 0840
    orrs r0,r4    @ 080f42f8 2043
    str r0,[r5,#0x8]                         @ 080f42fa a860
    movs r3,#0x2    @ 080f42fc 0223
    rsbs r3,r3,#0    @ 080f42fe 5b42
    adds r4,r3,#0x0    @ 080f4300 1c1c
    ldrb r2,[r5,#0x15]                       @ 080f4302 6a7d
    ands r4,r2    @ 080f4304 1440
    movs r0,#0x7d    @ 080f4306 7d20
    rsbs r0,r0,#0    @ 080f4308 4042
    ldrb r6,[r5,#0x14]                       @ 080f430a 2e7d
    ands r0,r6    @ 080f430c 3040
    movs r1,#0x7f    @ 080f430e 7f21
    ands r0,r1    @ 080f4310 0840
    strb r0,[r5,#0x14]                       @ 080f4312 2875
    movs r0,#0x3    @ 080f4314 0320
    rsbs r0,r0,#0    @ 080f4316 4042
    ands r4,r0    @ 080f4318 0440
    strb r4,[r5,#0x15]                       @ 080f431a 6c75
    ldrh r0,[r5,#0x8]                        @ 080f431c 2889
    lsls r1,r0,#0x16    @ 080f431e 8105
    lsrs r1,r1,#0x18    @ 080f4320 090e
    lsls r1,r1,#0x3    @ 080f4322 c900
    ldr r2, DAT_080f43b0                     @ 080f4324 224a
    adds r0,r2,#0x0    @ 080f4326 101c
    ands r1,r0    @ 080f4328 0140
    lsls r1,r1,#0x2    @ 080f432a 8900
    ldr r0, DAT_080f43b4                     @ 080f432c 2148
    ldrh r6,[r5,#0xa]                        @ 080f432e 6e89
    ands r0,r6    @ 080f4330 3040
    orrs r0,r1    @ 080f4332 0843
    strh r0,[r5,#0xa]                        @ 080f4334 6881
    ldr r1,[r5,#0x8]                         @ 080f4336 a968
    lsls r1,r1,#0xe    @ 080f4338 8903
    lsrs r1,r1,#0x18    @ 080f433a 090e
    lsls r1,r1,#0x13    @ 080f433c c904
    lsrs r2,r1,#0x10    @ 080f433e 0a0c
    movs r0,#0xf    @ 080f4340 0f20
    ands r2,r0    @ 080f4342 0240
    lsls r2,r2,#0x4    @ 080f4344 1201
    ldrb r6,[r5,#0xb]                        @ 080f4346 ee7a
    ands r0,r6    @ 080f4348 3040
    orrs r0,r2    @ 080f434a 1043
    strb r0,[r5,#0xb]                        @ 080f434c e872
    lsrs r1,r1,#0x14    @ 080f434e 090d
    movs r0,#0x3f    @ 080f4350 3f20
    ands r1,r0    @ 080f4352 0140
    subs r0,#0x7f    @ 080f4354 7f38
    ldrb r2,[r5,#0xc]                        @ 080f4356 2a7b
    ands r0,r2    @ 080f4358 1040
    orrs r0,r1    @ 080f435a 0843
    strb r0,[r5,#0xc]                        @ 080f435c 2873
    ldr r1, DAT_080f43b8                     @ 080f435e 1649
    ldr r6, DAT_080f43bc                     @ 080f4360 164e
    adds r1,r1,r6    @ 080f4362 8919
    movs r0,#0x7    @ 080f4364 0720
    ldrb r1,[r1,#0x0]                        @ 080f4366 0978
    ands r0,r1    @ 080f4368 0840
    rsbs r0,r0,#0    @ 080f436a 4042
    lsrs r0,r0,#0x1f    @ 080f436c c00f
    ldrb r1,[r5,#0x8]                        @ 080f436e 297a
    ands r3,r1    @ 080f4370 0b40
    orrs r3,r0    @ 080f4372 0343
    strb r3,[r5,#0x8]                        @ 080f4374 2b72
    ldr r1, PTR_font_jp_base_table_080f43c0  @ 080f4376 1249
    lsls r0,r3,#0x1e    @ 080f4378 9807
    lsrs r0,r0,#0x1f    @ 080f437a c00f
    lsls r0,r0,#0x2    @ 080f437c 8000
    lsls r3,r3,#0x1f    @ 080f437e db07
    lsrs r3,r3,#0x1f    @ 080f4380 db0f
    lsls r3,r3,#0x3    @ 080f4382 db00
    adds r0,r0,r3    @ 080f4384 c018
    adds r0,r0,r1    @ 080f4386 4018
    ldr r0,[r0,#0x0]                         @ 080f4388 0068
    str r0,[r5,#0x4]                         @ 080f438a 6860
    movs r0,#0x10    @ 080f438c 1020
    orrs r4,r0    @ 080f438e 0443
    strb r4,[r5,#0x15]                       @ 080f4390 6c75
    add sp,#0x4                              @ 080f4392 01b0
    pop {r3}                                 @ 080f4394 08bc
    .hword 0x4698    @ 080f4396 9846
    pop {r4,r5,r6}                           @ 080f4398 70bc
    pop {r0}                                 @ 080f439a 01bc
    bx r0                                    @ 080f439c 0047
    .zero  0x2
DAT_080f43a0:
    .word  0x02006ed0                     @ 080f43a0 d06e0002
DAT_080f43a4:
    .word  0x0100001a                     @ 080f43a4 1a000001
DAT_080f43a8:
    .word  0xfffffc03                     @ 080f43a8 03fcffff
DAT_080f43ac:
    .word  0xfffc03ff                     @ 080f43ac ff03fcff
DAT_080f43b0:
    .word  0x000003ff                     @ 080f43b0 ff030000
DAT_080f43b4:
    .word  0xfffff003                     @ 080f43b4 03f0ffff
DAT_080f43b8:
    .word  0x02000000                     @ 080f43b8 00000002
DAT_080f43bc:
    .word  0x00006c2c                     @ 080f43bc 2c6c0000
PTR_font_jp_base_table_080f43c0:
    .word  font_jp_base_table             @ 080f43c0 54f8e509

@ Returns BGR555 highlight color for a given card type index and brightness flag. type_code is decremented by 1 internally (switch accepts 0..7, 8 cases): case 1=Monster (warm orange R=0x1f G=0x17 B=0x0), case 2/3=Spell (cyan R=0x0 G=0x1f B=0x1f), case 4/5=Trap (red-purple R=0x1f G=0x1 B=0x0), case 6/8=Green (R=0x0 G=0x1f B=0x0), case 7=Magenta (R=0x1f G=0x0 B=0x1f). When use_highlight != 0, scales each R/G/B component by 3/4 (muls*3 then asrs #2). Out-of-range type_code defaults to white (0x7fff). indeg=0 (no static bl callers; dead-code or runtime-ptr).
@ 
@ Params: r0=u16 type_code [1..8], r1=u8 use_highlight [0=direct combine, 1=scale by 3/4]. Returns r0=u16 BGR555 color.
@ 
@ Side effects: none (pure computation).
@ 
@ Constants:
@ TYPE_MONSTER = 1 (R=0x1f G=0x17 B=0x0, orange)
@ TYPE_SPELL = 2/3 (R=0x0 G=0x1f B=0x1f, cyan)
@ TYPE_TRAP = 4/5 (R=0x1f G=0x1 B=0x0, red-purple)
@ TYPE_GREEN = 6/8 (R=0x0 G=0x1f B=0x0)
@ TYPE_YELLOW = 7 (R=0x1f G=0x0 B=0x1f)
@ BGR555_G_SHIFT = 5
@ BGR555_B_SHIFT = 10
compute_card_type_highlight_color:
    push {r4,lr}                             @ 080f43c4 10b5
    adds r3,r1,#0x0    @ 080f43c6 0b1c
    lsls r0,r0,#0x10    @ 080f43c8 0004
    lsrs r0,r0,#0x10    @ 080f43ca 000c
    movs r4,#0x1f    @ 080f43cc 1f24
    movs r1,#0x1f    @ 080f43ce 1f21
    movs r2,#0x1f    @ 080f43d0 1f22
    subs r0,#0x1    @ 080f43d2 0138
    cmp r0,#0x7                              @ 080f43d4 0728
    bhi switchD_080f43e0__default            @ 080f43d6 2bd8
    lsls r0,r0,#0x2    @ 080f43d8 8000
    ldr r1, DAT_080f43e4                     @ 080f43da 0249
    adds r0,r0,r1    @ 080f43dc 4018
    ldr r0,[r0,#0x0]                         @ 080f43de 0068
switchD_080f43e0__switchD:
    .hword 0x4687    @ 080f43e0 8746
    .zero  0x2
DAT_080f43e4:
    .word  0x080f43e8                     @ 080f43e4 e8430f08
switchD_080f43e0__switchdataD_080f43e8:
    .word  0x080f4408                     @ 080f43e8 08440f08
    .word  0x080f4410                     @ 080f43ec 10440f08
    .word  0x080f4416                     @ 080f43f0 16440f08
    .word  0x080f441c                     @ 080f43f4 1c440f08
    .word  0x080f441c                     @ 080f43f8 1c440f08
    .word  0x080f4424                     @ 080f43fc 24440f08
    .word  0x080f442a                     @ 080f4400 2a440f08
    .word  0x080f4424                     @ 080f4404 24440f08
switchD_080f43e0__caseD_1:
    movs r4,#0x1f    @ 080f4408 1f24
    movs r1,#0x17    @ 080f440a 1721
    movs r2,#0x0    @ 080f440c 0022
    b switchD_080f43e0__default              @ 080f440e 0fe0
switchD_080f43e0__caseD_2:
    movs r4,#0x0    @ 080f4410 0024
    movs r1,#0x1f    @ 080f4412 1f21
    b LAB_080f442e                           @ 080f4414 0be0
switchD_080f43e0__caseD_3:
    movs r4,#0x0    @ 080f4416 0024
    movs r1,#0x1f    @ 080f4418 1f21
    b LAB_080f442e                           @ 080f441a 08e0
switchD_080f43e0__caseD_4:
    movs r4,#0x1f    @ 080f441c 1f24
    movs r1,#0x1    @ 080f441e 0121
    movs r2,#0x0    @ 080f4420 0022
    b switchD_080f43e0__default              @ 080f4422 05e0
switchD_080f43e0__caseD_6:
    movs r4,#0x0    @ 080f4424 0024
    movs r1,#0x1f    @ 080f4426 1f21
    b LAB_080f442e                           @ 080f4428 01e0
switchD_080f43e0__caseD_7:
    movs r4,#0x1f    @ 080f442a 1f24
    movs r1,#0x0    @ 080f442c 0021
LAB_080f442e:
    movs r2,#0x1f    @ 080f442e 1f22
switchD_080f43e0__default:
    cmp r3,#0x0                              @ 080f4430 002b
    beq LAB_080f445a                         @ 080f4432 12d0
    lsls r0,r2,#0x1    @ 080f4434 5000
    adds r0,r0,r2    @ 080f4436 8018
    asrs r0,r0,#0x2    @ 080f4438 8010
    movs r2,#0x1f    @ 080f443a 1f22
    ands r0,r2    @ 080f443c 1040
    lsls r3,r0,#0xa    @ 080f443e 8302
    lsls r0,r1,#0x1    @ 080f4440 4800
    adds r0,r0,r1    @ 080f4442 4018
    asrs r0,r0,#0x2    @ 080f4444 8010
    ands r0,r2    @ 080f4446 1040
    lsls r1,r0,#0x5    @ 080f4448 4101
    orrs r1,r3    @ 080f444a 1943
    lsls r0,r4,#0x1    @ 080f444c 6000
    adds r0,r0,r4    @ 080f444e 0019
    asrs r0,r0,#0x2    @ 080f4450 8010
    ands r0,r2    @ 080f4452 1040
    orrs r1,r0    @ 080f4454 0143
    adds r0,r1,#0x0    @ 080f4456 081c
    b LAB_080f4462                           @ 080f4458 03e0
LAB_080f445a:
    lsls r0,r2,#0xa    @ 080f445a 9002
    lsls r1,r1,#0x5    @ 080f445c 4901
    orrs r0,r1    @ 080f445e 0843
    orrs r0,r4    @ 080f4460 2043
LAB_080f4462:
    pop {r4}                                 @ 080f4462 10bc
    pop {r1}                                 @ 080f4464 02bc
    bx r1                                    @ 080f4466 0847

@ Called by FUN_080f46dc (duel puzzle scene init sequence) to initialize all display state data needed for the starter deck selection UI.
@ First applies byte mask 0x3f|0x30 (sets display flag bits) to all deck file entries (up to max_card_count) in EWRAM flag table [0x02000006+i*2].
@ Calls write_banlist_limits_to_ewram(9) to write banlist rule set 9 into EWRAM.
@ Zeroes two 0x118-byte regions of EWRAM [0x02001138], then copies game_str[0x5e6] (starter deck name string) into that buffer (up to 0x16 bytes, null-padded).
@ Loops over starter_deck_file 40 cards (indices 0..0x27): converts icid->cid then calls apply_delta_to_hand_oam_entry(cid,1) and writes cid into [0x02001138+0x1c+slot*2].
@ Finally sets card count byte and flag bits, sets [0x02000000+0x53f0] bit0 to mark init done.
@ 
@ Constants:
@   EWRAM_FLAG_BASE = 0x02000006 (card flag table base addr)
@   DISPLAY_FLAG_MASK = 0x0f (ands r1,r7 -> keep bits[3:0])
@   DISPLAY_FLAG_SET = 0x30 (orrs r1,r4 -> set bits[5:4])
@   BANLIST_MODE = 9 (write_banlist_limits_to_ewram argument)
@   DECK_BUF_BASE = 0x02001138 (DAT_080f4544; starter deck display buffer base addr)
@   DECK_BUF_SIZE = 0x118 (0x8c*2; bytes zeroed per region)
@   STR_ID_DECK_NAME = 0x5e6 (game_str index 0x5e6 = starter deck name)
@   STR_MAX_LEN = 0x16 (22; strncpy copy limit)
@   STARTER_DECK_OFFSET = 0x59dc (DAT_080f4548; EWRAM deck metadata offset)
@   CARD_COUNT = 40 (0..0x27; starter deck fixed 40 cards)
@   DONE_FLAG_OFF = 0x53f0 (DAT_080f4560; done flag offset)
init_starter_deck_display_state:
    push {r4,r5,r6,r7,lr}                    @ 080f4468 f0b5
    sub sp,#0x4                              @ 080f446a 81b0
    movs r2,#0x1    @ 080f446c 0122
    ldr r3, DAT_080f453c                     @ 080f446e 334b
    ldrh r0,[r3,#0x0]                        @ 080f4470 1888
    cmp r2,r0                                @ 080f4472 8242
    bhi LAB_080f4496                         @ 080f4474 0fd8
    ldr r5, DAT_080f4540                     @ 080f4476 324d
    movs r6,#0xf    @ 080f4478 0f26
    movs r4,#0x30    @ 080f447a 3024
LAB_080f447c:
    lsls r0,r2,#0x1    @ 080f447c 5000
    adds r0,r0,r5    @ 080f447e 4019
    adds r1,r6,#0x0    @ 080f4480 311c
    ldrb r7,[r0,#0x0]                        @ 080f4482 0778
    ands r1,r7    @ 080f4484 3940
    orrs r1,r4    @ 080f4486 2143
    strb r1,[r0,#0x0]                        @ 080f4488 0170
    adds r0,r2,#0x1    @ 080f448a 501c
    lsls r0,r0,#0x10    @ 080f448c 0004
    lsrs r2,r0,#0x10    @ 080f448e 020c
    ldrh r0,[r3,#0x0]                        @ 080f4490 1888
    cmp r2,r0                                @ 080f4492 8242
    bls LAB_080f447c                         @ 080f4494 f2d9
LAB_080f4496:
    movs r0,#0x9    @ 080f4496 0920
    bl write_banlist_limits_to_ewram         @ 080f4498 faf758fe
    ldr r5, DAT_080f4544                     @ 080f449c 294d
    movs r4,#0x8c    @ 080f449e 8c24
    lsls r4,r4,#0x1    @ 080f44a0 6400
    adds r0,r5,#0x0    @ 080f44a2 281c
    adds r1,r4,#0x0    @ 080f44a4 211c
    bl zero_fill_by_halfword                 @ 080f44a6 00f0e5fc
    adds r5,r5,r4    @ 080f44aa 2d19
    adds r0,r5,#0x0    @ 080f44ac 281c
    adds r1,r4,#0x0    @ 080f44ae 211c
    bl zero_fill_by_halfword                 @ 080f44b0 00f0e0fc
    ldr r1, DAT_080f4548                     @ 080f44b4 2449
    adds r4,r5,r1    @ 080f44b6 6c18
    ldrb r7,[r4,#0x0]                        @ 080f44b8 2778
    lsls r0,r7,#0x1d    @ 080f44ba 7807
    lsrs r0,r0,#0x1d    @ 080f44bc 400f
    movs r6,#0x0    @ 080f44be 0026
    strb r0,[r5,#0x17]                       @ 080f44c0 e875
    ldr r0, DAT_080f454c                     @ 080f44c2 2248
    bl game_str_id_to_row                    @ 080f44c4 00f0a8fc
    ldr r2, PTR_game_str_pointer_table_080f4550 @ 080f44c8 214a
    lsls r0,r0,#0x10    @ 080f44ca 0004
    lsrs r0,r0,#0x10    @ 080f44cc 000c
    lsls r1,r0,#0x1    @ 080f44ce 4100
    adds r1,r1,r0    @ 080f44d0 0918
    lsls r1,r1,#0x1    @ 080f44d2 4900
    ldrb r4,[r4,#0x0]                        @ 080f44d4 2478
    lsls r0,r4,#0x1d    @ 080f44d6 6007
    lsrs r0,r0,#0x1d    @ 080f44d8 400f
    adds r1,r1,r0    @ 080f44da 0918
    lsls r1,r1,#0x2    @ 080f44dc 8900
    adds r1,r1,r2    @ 080f44de 8918
    ldr r1,[r1,#0x0]                         @ 080f44e0 0968
    ldr r0, PTR_game_str_ja_080f4554         @ 080f44e2 1c48
    adds r1,r1,r0    @ 080f44e4 0918
    adds r0,r5,#0x0    @ 080f44e6 281c
    movs r2,#0x16    @ 080f44e8 1622
    bl strncpy                               @ 080f44ea 1af05dfe
    strb r6,[r5,#0x16]                       @ 080f44ee ae75
    ldr r7, PTR_file_starter_deck_start_080f4558 @ 080f44f0 194f
LAB_080f44f2:
    lsls r0,r6,#0x1    @ 080f44f2 7000
    str r0,[sp,#0x0]                         @ 080f44f4 0090
    ldrh r0,[r7,#0x0]                        @ 080f44f6 3888
    bl internal_card_id_to_card_id           @ 080f44f8 faf738f9
    adds r4,r0,#0x0    @ 080f44fc 041c
    lsls r4,r4,#0x10    @ 080f44fe 2404
    lsrs r4,r4,#0x10    @ 080f4500 240c
    adds r0,r4,#0x0    @ 080f4502 201c
    movs r1,#0x1    @ 080f4504 0121
    bl apply_delta_to_hand_oam_entry         @ 080f4506 04f0a5fd
    adds r0,r5,#0x0    @ 080f450a 281c
    adds r0,#0x1c    @ 080f450c 1c30
    ldr r1,[sp,#0x0]                         @ 080f450e 0099
    adds r0,r0,r1    @ 080f4510 4018
    strh r4,[r0,#0x0]                        @ 080f4512 0480
    adds r7,#0x2    @ 080f4514 0237
    adds r6,#0x1    @ 080f4516 0136
    cmp r6,#0x27                             @ 080f4518 272e
    bls LAB_080f44f2                         @ 080f451a ead9
    movs r0,#0x0    @ 080f451c 0020
    strb r6,[r5,#0x18]                       @ 080f451e 2e76
    strb r0,[r5,#0x19]                       @ 080f4520 6876
    strb r0,[r5,#0x1a]                       @ 080f4522 a876
    ldr r1, DAT_080f455c                     @ 080f4524 0d49
    ldr r7, DAT_080f4560                     @ 080f4526 0e4f
    adds r1,r1,r7    @ 080f4528 c919
    ldr r0,[r1,#0x0]                         @ 080f452a 0868
    movs r2,#0x1    @ 080f452c 0122
    orrs r0,r2    @ 080f452e 1043
    str r0,[r1,#0x0]                         @ 080f4530 0860
    add sp,#0x4                              @ 080f4532 01b0
    pop {r4,r5,r6,r7}                        @ 080f4534 f0bc
    pop {r0}                                 @ 080f4536 01bc
    bx r0                                    @ 080f4538 0047
    .zero  0x2
DAT_080f453c:
    .word  0x095b7cca                     @ 080f453c ca7c5b09
DAT_080f4540:
    .word  0x02000006                     @ 080f4540 06000002
DAT_080f4544:
    .word  0x02001138                     @ 080f4544 38110002
DAT_080f4548:
    .word  0x000059dc                     @ 080f4548 dc590000
DAT_080f454c:
    .word  0x000005e6                     @ 080f454c e6050000
PTR_game_str_pointer_table_080f4550:
    .word  game_str_pointer_table         @ 080f4550 400f0008
PTR_game_str_ja_080f4554:
    .word  game_str_ja                    @ 080f4554 109cdb09
PTR_file_starter_deck_start_080f4558:
    .word  file_starter_deck_start        @ 080f4558 84f8e509
DAT_080f455c:
    .word  0x02000000                     @ 080f455c 00000002
DAT_080f4560:
    .word  0x000053f0                     @ 080f4560 f0530000

@ Clear504 bytes from gDuelPuzzleProgress and rebuild Expert, Limited and Theme groups using their count functions and rule checks. Passing records receive low2 status3 and the prescribed packed seed. Theme rules read row+0; row+8 is subtype: new subtype4 records become3, while the subtype7 branch constructs0x0034BB13. The current50 Theme records contain no subtype7. Preserve the existing Function name and ABI.
rebuild_all_challenge_unlock_flags:
    push {r4,r5,r6,r7,lr}                    @ 080f4564 f0b5
    ldr r0, PTR_gDuelPuzzleProgress_080f4578 @ 080f4566 0448
    movs r1,#0xfc    @ 080f4568 fc21
    lsls r1,r1,#0x1    @ 080f456a 4900
    bl zero_fill_by_halfword                 @ 080f456c 00f082fc
    movs r5,#0x0    @ 080f4570 0025
    movs r6,#0x3    @ 080f4572 0326
    ldr r4, DAT_080f457c                     @ 080f4574 014c
    b LAB_080f45b8                           @ 080f4576 1fe0
PTR_gDuelPuzzleProgress_080f4578:
    .word  gDuelPuzzleProgress            @ 080f4578 3c6c0002
DAT_080f457c:
    .word  0x09e5e80c                     @ 080f457c 0ce8e509
LAB_080f4580:
    ldrh r0,[r4,#0x0]                        @ 080f4580 2088
    bl check_expert_challenge_unlock_condition @ 080f4582 edf71bf9
    cmp r0,#0x0                              @ 080f4586 0028
    beq LAB_080f45b4                         @ 080f4588 14d0
    ldr r0, DAT_080f45d0                     @ 080f458a 1148
    lsls r3,r5,#0x2    @ 080f458c ab00
    adds r3,r3,r0    @ 080f458e 1b18
    ldr r0, DAT_080f45d4                     @ 080f4590 1048
    adds r3,r3,r0    @ 080f4592 1b18
    movs r0,#0x3    @ 080f4594 0320
    ldrb r1,[r3,#0x0]                        @ 080f4596 1978
    orrs r0,r1    @ 080f4598 0843
    strb r0,[r3,#0x0]                        @ 080f459a 1870
    ldr r2,[r3,#0x0]                         @ 080f459c 1a68
    ands r2,r6    @ 080f459e 3240
    ldr r0, DAT_080f45d8                     @ 080f45a0 0d48
    orrs r2,r0    @ 080f45a2 0243
    lsrs r0,r2,#0x2    @ 080f45a4 9008
    lsls r1,r0,#0x4    @ 080f45a6 0101
    subs r1,r1,r0    @ 080f45a8 091a
    lsls r1,r1,#0x4    @ 080f45aa 0901
    adds r0,r6,#0x0    @ 080f45ac 301c
    ands r0,r2    @ 080f45ae 1040
    orrs r0,r1    @ 080f45b0 0843
    str r0,[r3,#0x0]                         @ 080f45b2 1860
LAB_080f45b4:
    adds r4,#0xc    @ 080f45b4 0c34
    adds r5,#0x1    @ 080f45b6 0135
LAB_080f45b8:
    bl get_expert_challenge_count            @ 080f45b8 edf7e6f8
    cmp r5,r0                                @ 080f45bc 8542
    blt LAB_080f4580                         @ 080f45be dfdb
    movs r5,#0x0    @ 080f45c0 0025
    movs r7,#0x3    @ 080f45c2 0327
    ldr r6, DAT_080f45dc                     @ 080f45c4 054e
    ldr r0, DAT_080f45d0                     @ 080f45c6 0248
    ldr r1, DAT_080f45e0                     @ 080f45c8 0549
    adds r4,r0,r1    @ 080f45ca 4418
    b LAB_080f4614                           @ 080f45cc 22e0
    .zero  0x2
DAT_080f45d0:
    .word  0x02000000                     @ 080f45d0 00000002
DAT_080f45d4:
    .word  0x00006c3c                     @ 080f45d4 3c6c0000
DAT_080f45d8:
    .word  0x0000e0fc                     @ 080f45d8 fce00000
DAT_080f45dc:
    .word  0x09e5e620                     @ 080f45dc 20e6e509
DAT_080f45e0:
    .word  0x00006cc8                     @ 080f45e0 c86c0000
LAB_080f45e4:
    ldrh r0,[r6,#0x0]                        @ 080f45e4 3088
    bl check_standard_challenge_unlock_condition @ 080f45e6 ecf71bfd
    cmp r0,#0x0                              @ 080f45ea 0028
    beq LAB_080f460e                         @ 080f45ec 0fd0
    movs r0,#0x3    @ 080f45ee 0320
    ldrb r1,[r4,#0x0]                        @ 080f45f0 2178
    orrs r0,r1    @ 080f45f2 0843
    strb r0,[r4,#0x0]                        @ 080f45f4 2070
    ldr r2,[r4,#0x0]                         @ 080f45f6 2268
    ands r2,r7    @ 080f45f8 3a40
    ldr r0, DAT_080f4624                     @ 080f45fa 0a48
    orrs r2,r0    @ 080f45fc 0243
    lsrs r0,r2,#0x2    @ 080f45fe 9008
    lsls r1,r0,#0x4    @ 080f4600 0101
    subs r1,r1,r0    @ 080f4602 091a
    lsls r1,r1,#0x4    @ 080f4604 0901
    adds r0,r7,#0x0    @ 080f4606 381c
    ands r0,r2    @ 080f4608 1040
    orrs r0,r1    @ 080f460a 0843
    str r0,[r4,#0x0]                         @ 080f460c 2060
LAB_080f460e:
    adds r6,#0xc    @ 080f460e 0c36
    adds r4,#0x4    @ 080f4610 0434
    adds r5,#0x1    @ 080f4612 0135
LAB_080f4614:
    bl get_standard_challenge_count          @ 080f4614 ecf7eafc
    cmp r5,r0                                @ 080f4618 8542
    blt LAB_080f45e4                         @ 080f461a e3db
    movs r5,#0x0    @ 080f461c 0025
    movs r6,#0x3    @ 080f461e 0326
    ldr r4, DAT_080f4628                     @ 080f4620 014c
    b LAB_080f468c                           @ 080f4622 33e0
DAT_080f4624:
    .word  0x0000e0fc                     @ 080f4624 fce00000
DAT_080f4628:
    .word  0x09e5e9cc                     @ 080f4628 cce9e509
LAB_080f462c:
    ldrh r0,[r4,#0x0]                        @ 080f462c 2088
    bl check_theme_duel_rule_unlock_condition @ 080f462e eef72dfe
    cmp r0,#0x0                              @ 080f4632 0028
    beq LAB_080f4688                         @ 080f4634 28d0
    ldr r0, DAT_080f4658                     @ 080f4636 0848
    adds r1,r5,#0x0    @ 080f4638 291c
    adds r1,#0x4c    @ 080f463a 4c31
    lsls r1,r1,#0x2    @ 080f463c 8900
    adds r1,r1,r0    @ 080f463e 0918
    ldr r0, DAT_080f465c                     @ 080f4640 0648
    adds r3,r1,r0    @ 080f4642 0b18
    movs r0,#0x3    @ 080f4644 0320
    ldrb r1,[r3,#0x0]                        @ 080f4646 1978
    orrs r0,r1    @ 080f4648 0843
    strb r0,[r3,#0x0]                        @ 080f464a 1870
    ldrh r0,[r4,#0x8]                        @ 080f464c 2089
    cmp r0,#0x4                              @ 080f464e 0428
    beq LAB_080f4660                         @ 080f4650 06d0
    cmp r0,#0x7                              @ 080f4652 0728
    beq LAB_080f4668                         @ 080f4654 08d0
    b LAB_080f4694                           @ 080f4656 1de0
DAT_080f4658:
    .word  0x02000000                     @ 080f4658 00000002
DAT_080f465c:
    .word  0x00006c3c                     @ 080f465c 3c6c0000
LAB_080f4660:
    ldr r0,[r3,#0x0]                         @ 080f4660 1868
    ands r0,r6    @ 080f4662 3040
    str r0,[r3,#0x0]                         @ 080f4664 1860
    b LAB_080f4694                           @ 080f4666 15e0
LAB_080f4668:
    ldr r2,[r3,#0x0]                         @ 080f4668 1a68
    ands r2,r6    @ 080f466a 3240
    ldr r0, DAT_080f4684                     @ 080f466c 0548
    orrs r2,r0    @ 080f466e 0243
    lsrs r0,r2,#0x2    @ 080f4670 9008
    lsls r1,r0,#0x4    @ 080f4672 0101
    subs r1,r1,r0    @ 080f4674 091a
    lsls r1,r1,#0x4    @ 080f4676 0901
    adds r0,r6,#0x0    @ 080f4678 301c
    ands r0,r2    @ 080f467a 1040
    orrs r0,r1    @ 080f467c 0843
    str r0,[r3,#0x0]                         @ 080f467e 1860
    b LAB_080f4694                           @ 080f4680 08e0
    .zero  0x2
DAT_080f4684:
    .word  0x0000e0fc                     @ 080f4684 fce00000
LAB_080f4688:
    adds r4,#0xc    @ 080f4688 0c34
    adds r5,#0x1    @ 080f468a 0135
LAB_080f468c:
    bl get_theme_duel_count                 @ 080f468c eef7e4fd
    cmp r5,r0                                @ 080f4690 8542
    blt LAB_080f462c                         @ 080f4692 cbdb
LAB_080f4694:
    pop {r4,r5,r6,r7}                        @ 080f4694 f0bc
    pop {r0}                                 @ 080f4696 01bc
    bx r0                                    @ 080f4698 0047
    .zero  0x2

@ Called by FUN_080f46dc (puzzle scene init sequence) during puzzle scene startup.
@ Dedicated function to zero-clear and initialize the puzzle cursor state.
@ 
@ No input parameters.
@ Returns: void (pop{r4}; pop{r0}; bx r0)
@ 
@ Loads EWRAM base 0x02006c30. Calls zero_fill_by_halfword([0x02006c30], 8 halfwords = 16 bytes)
@ to clear the cursor state region. Then applies three rounds of rsbs mask operations on
@ [0x02006c30+0x00] byte: AND ~2 AND ~3 (clear bit1/bit0), OR 4 (set bit2),
@ AND ~9 AND ~0xf0 (clear bit3/bits4-7), leaving initial mode bits = 0x04.
@ Finally writes 0x03 to [0x02006c30+0x03..+0x07] (5 bytes = initial cursor/option values).
@ 
@ Constants:
@   CURSOR_STATE_BASE = 0x02006c30  (EWRAM cursor state region)
@   ZERO_FILL_COUNT = 0x08          (8 halfwords = 16 bytes)
@   INIT_FLAG = 0x04                (bit2, initialization complete flag)
@   CURSOR_INIT_VALUE = 0x03        (initial value for 5 cursor/direction bytes)
@ 
@ Side effects:
@   [0x02006c30..+0x0f] 8 halfwords := 0x0000 (zero_fill_by_halfword)
@   [0x02006c30+0x00] byte := 0x04 (initial mode/flag byte)
@   [0x02006c30+0x03..+0x07] 5 bytes := 0x03 (initial cursor values)
init_puzzle_cursor_state:
    push {r4,lr}                             @ 080f469c 10b5
    ldr r4, DWORD_080f46d8                   @ 080f469e 0e4c
    adds r0,r4,#0x0    @ 080f46a0 201c
    movs r1,#0x8    @ 080f46a2 0821
    bl zero_fill_by_halfword                 @ 080f46a4 00f0e6fb
    movs r0,#0x2    @ 080f46a8 0220
    rsbs r0,r0,#0    @ 080f46aa 4042
    ldrb r1,[r4,#0x0]                        @ 080f46ac 2178
    ands r0,r1    @ 080f46ae 0840
    movs r1,#0x3    @ 080f46b0 0321
    rsbs r1,r1,#0    @ 080f46b2 4942
    ands r0,r1    @ 080f46b4 0840
    movs r1,#0x4    @ 080f46b6 0421
    orrs r0,r1    @ 080f46b8 0843
    movs r1,#0x9    @ 080f46ba 0921
    rsbs r1,r1,#0    @ 080f46bc 4942
    ands r0,r1    @ 080f46be 0840
    subs r1,#0x8    @ 080f46c0 0839
    ands r0,r1    @ 080f46c2 0840
    strb r0,[r4,#0x0]                        @ 080f46c4 2070
    movs r1,#0x3    @ 080f46c6 0321
    adds r0,r4,#0x3    @ 080f46c8 e01c
LAB_080f46ca:
    strb r1,[r0,#0x4]                        @ 080f46ca 0171
    subs r0,#0x1    @ 080f46cc 0138
    cmp r0,r4                                @ 080f46ce a042
    bge LAB_080f46ca                         @ 080f46d0 fbda
    pop {r4}                                 @ 080f46d2 10bc
    pop {r0}                                 @ 080f46d4 01bc
    bx r0                                    @ 080f46d6 0047
DWORD_080f46d8:
    .word  0x02006c30                     @ 080f46d8 306c0002

@ Puzzle scene state initialization entry function. Called by FUN_080f473c (tags: [puzzle,scene_init]). Calls zero_fill_by_halfword(0x02000000, 0x6ed0) to zero EWRAM low 0x6ed0 bytes. Checks ROM 0x080000ae language byte high byte; if 0x4a ('J') calls write_puzzle_charset_flag(0), else flag(1). Sequentially calls init_starter_deck_display_state/rebuild_all_challenge_unlock_flags/init_puzzle_cursor_state to init three sub-systems. Side-effects: EWRAM 0x02006c38 := 0xbb8, 0x02006e5c := 7. Returns void (Pattern B: pop{r0};bx r0).
init_puzzle_scene_state:
    push {lr}                                @ 080f46dc 00b5
    ldr r0, DWORD_080f46f8                   @ 080f46de 0648
    ldr r1, DWORD_080f46fc                   @ 080f46e0 0649
    bl zero_fill_by_halfword                 @ 080f46e2 00f0c7fb
    ldr r0, DWORD_080f4700                   @ 080f46e6 0648
    ldrh r0,[r0,#0x0]                        @ 080f46e8 0088
    lsrs r0,r0,#0x8    @ 080f46ea 000a
    cmp r0,#0x4a                             @ 080f46ec 4a28
    bne LAB_080f4704                         @ 080f46ee 09d1
    movs r0,#0x0    @ 080f46f0 0020
    bl write_puzzle_charset_flag             @ 080f46f2 05f077fa
    b LAB_080f470a                           @ 080f46f6 08e0
DWORD_080f46f8:
    .word  0x02000000                     @ 080f46f8 00000002
DWORD_080f46fc:
    .word  0x00006ed0                     @ 080f46fc d06e0000
DWORD_080f4700:
    .word  0x080000ae                     @ 080f4700 ae000008
LAB_080f4704:
    movs r0,#0x1    @ 080f4704 0120
    bl write_puzzle_charset_flag             @ 080f4706 05f06dfa
LAB_080f470a:
    bl init_starter_deck_display_state       @ 080f470a fff7adfe
    bl rebuild_all_challenge_unlock_flags    @ 080f470e fff729ff
    bl init_puzzle_cursor_state              @ 080f4712 fff7c3ff
    ldr r1, DWORD_080f472c                   @ 080f4716 0549
    ldr r0, DWORD_080f4730                   @ 080f4718 0548
    adds r2,r1,r0    @ 080f471a 0a18
    ldr r0, DWORD_080f4734                   @ 080f471c 0548
    str r0,[r2,#0x0]                         @ 080f471e 1060
    ldr r0, DWORD_080f4738                   @ 080f4720 0548
    adds r1,r1,r0    @ 080f4722 0918
    movs r0,#0x7    @ 080f4724 0720
    str r0,[r1,#0x0]                         @ 080f4726 0860
    pop {r0}                                 @ 080f4728 01bc
    bx r0                                    @ 080f472a 0047
DWORD_080f472c:
    .word  0x02000000                     @ 080f472c 00000002
DWORD_080f4730:
    .word  0x00006c38                     @ 080f4730 386c0000
DWORD_080f4734:
    .word  0x00000bb8                     @ 080f4734 b80b0000
DWORD_080f4738:
    .word  0x00006e5c                     @ 080f4738 5c6e0000

@ Full puzzle scene init entry with charset flag configuration. Reads EWRAM [0x02000000+0x6c2c] byte, extracts bits[2:0] (lsls#0x1d/lsrs#0x1d) into r4. Sequentially calls init_puzzle_scene_state (full puzzle scene state init including EWRAM zero-fill + three subsystem inits) and write_puzzle_charset_flag(r4) (writes language flag into charset control word). Called for puzzle scene re-entry where charset parameter is needed beyond the base init.
init_puzzle_scene_with_charset:
    push {r4,lr}                             @ 080f473c 10b5
    ldr r0, DWORD_080f475c                   @ 080f473e 0748
    ldr r1, DWORD_080f4760                   @ 080f4740 0749
    adds r0,r0,r1    @ 080f4742 4018
    ldrb r0,[r0,#0x0]                        @ 080f4744 0078
    lsls r4,r0,#0x1d    @ 080f4746 4407
    lsrs r4,r4,#0x1d    @ 080f4748 640f
    bl init_puzzle_scene_state               @ 080f474a fff7c7ff
    adds r0,r4,#0x0    @ 080f474e 201c
    bl write_puzzle_charset_flag             @ 080f4750 05f048fa
    pop {r4}                                 @ 080f4754 10bc
    pop {r0}                                 @ 080f4756 01bc
    bx r0                                    @ 080f4758 0047
    .zero  0x2
DWORD_080f475c:
    .word  0x02000000                     @ 080f475c 00000002
DWORD_080f4760:
    .word  0x00006c2c                     @ 080f4760 2c6c0000

@ Per-frame key input state update. Reads KEYINPUT (0x04000130), inverts (active-low to active-high) to get cur_keys. XORs with gPrng+0x146 (prev_keys) to get changed bits; AND cur_keys -> new_pressed stored at gPrng+0x148; AND prev_keys -> released stored at gPrng+0x14a. Updates prev_keys at gPrng+0x146 with cur_keys. Maintains 5-bit repeat counter at gPrng+0x152 (+1 with AND 0x1f wrap); when count exceeds threshold (gPrng+0x153), writes new_pressed to gPrng+0x14c to trigger key repeat. Called by scene_duel_puzzle frame driver (0x080f4b78) every frame.
@ 
@ Params: r0=void. Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [gPrng+0x146] := cur_keys (prev_keys updated to current)
@ [gPrng+0x148] := new_pressed
@ [gPrng+0x14a] := released
@ [gPrng+0x14c]: repeat input counter field (5-bit +1 wrap)
@ [gPrng+0x14e]: cleared to 0 when prev != cur
@ [gPrng+0x150]: := new_pressed (when count exceeds threshold)
@ 
@ Constants:
@ KEYINPUT = 0x04000130 (GBA key register, active-low)
@ REPEAT_COUNTER_MASK = 0x1f (5-bit counter)
@ REPEAT_THRESH_OFFSET = 0x153 (gPrng+0x153 byte)
update_key_input_state:
    push {r4,r5,r6,r7,lr}                    @ 080f4764 f0b5
    .hword 0x4657    @ 080f4766 5746
    .hword 0x464e    @ 080f4768 4e46
    .hword 0x4645    @ 080f476a 4546
    push {r5,r6,r7}                          @ 080f476c e0b4
    ldr r0, PTR_KEYINPUT_080f47cc            @ 080f476e 1748
    ldrh r0,[r0,#0x0]                        @ 080f4770 0088
    mvns r0,r0    @ 080f4772 c043
    lsls r0,r0,#0x10    @ 080f4774 0004
    lsrs r4,r0,#0x10    @ 080f4776 040c
    ldr r2, PTR_gPrng_080f47d0               @ 080f4778 154a
    movs r0,#0xa3    @ 080f477a a320
    lsls r0,r0,#0x1    @ 080f477c 4000
    adds r3,r2,r0    @ 080f477e 1318
    ldrh r1,[r3,#0x0]                        @ 080f4780 1988
    adds r0,r4,#0x0    @ 080f4782 201c
    eors r0,r1    @ 080f4784 4840
    adds r6,r4,#0x0    @ 080f4786 261c
    ands r6,r0    @ 080f4788 0640
    movs r5,#0xa4    @ 080f478a a425
    lsls r5,r5,#0x1    @ 080f478c 6d00
    adds r5,r5,r2    @ 080f478e ad18
    .hword 0x46a9    @ 080f4790 a946
    strh r6,[r5,#0x0]                        @ 080f4792 2e80
    ands r0,r1    @ 080f4794 0840
    movs r7,#0xa5    @ 080f4796 a527
    lsls r7,r7,#0x1    @ 080f4798 7f00
    adds r1,r2,r7    @ 080f479a d119
    strh r0,[r1,#0x0]                        @ 080f479c 0880
    strh r4,[r3,#0x0]                        @ 080f479e 1c80
    movs r0,#0xa6    @ 080f47a0 a620
    lsls r0,r0,#0x1    @ 080f47a2 4000
    adds r5,r2,r0    @ 080f47a4 1518
    adds r3,r2,#0x0    @ 080f47a6 131c
    ldrh r1,[r5,#0x0]                        @ 080f47a8 2988
    cmp r4,r1                                @ 080f47aa 8c42
    beq LAB_080f47d4                         @ 080f47ac 12d0
    movs r2,#0xa9    @ 080f47ae a922
    lsls r2,r2,#0x1    @ 080f47b0 5200
    adds r1,r3,r2    @ 080f47b2 9918
    movs r0,#0x20    @ 080f47b4 2020
    rsbs r0,r0,#0    @ 080f47b6 4042
    ldrb r7,[r1,#0x0]                        @ 080f47b8 0f78
    ands r0,r7    @ 080f47ba 3840
    strb r0,[r1,#0x0]                        @ 080f47bc 0870
    strh r4,[r5,#0x0]                        @ 080f47be 2c80
    movs r0,#0xa7    @ 080f47c0 a720
    lsls r0,r0,#0x1    @ 080f47c2 4000
    adds r1,r3,r0    @ 080f47c4 1918
    movs r0,#0x0    @ 080f47c6 0020
    strh r0,[r1,#0x0]                        @ 080f47c8 0880
    b LAB_080f4834                           @ 080f47ca 33e0
PTR_KEYINPUT_080f47cc:
    .word  KEYINPUT                       @ 080f47cc 30010004
PTR_gPrng_080f47d0:
    .word  gPrng                          @ 080f47d0 40000003
LAB_080f47d4:
    movs r1,#0xa9    @ 080f47d4 a921
    lsls r1,r1,#0x1    @ 080f47d6 4900
    adds r1,r1,r3    @ 080f47d8 c918
    .hword 0x468c    @ 080f47da 8c46
    ldrb r1,[r1,#0x0]                        @ 080f47dc 0978
    lsls r0,r1,#0x1b    @ 080f47de c806
    lsrs r0,r0,#0x1b    @ 080f47e0 c00e
    adds r0,#0x1    @ 080f47e2 0130
    movs r2,#0x1f    @ 080f47e4 1f22
    .hword 0x4690    @ 080f47e6 9046
    .hword 0x4645    @ 080f47e8 4546
    ands r0,r5    @ 080f47ea 2840
    movs r7,#0x20    @ 080f47ec 2027
    rsbs r7,r7,#0    @ 080f47ee 7f42
    .hword 0x46ba    @ 080f47f0 ba46
    .hword 0x4652    @ 080f47f2 5246
    ands r2,r1    @ 080f47f4 0a40
    orrs r2,r0    @ 080f47f6 0243
    .hword 0x4660    @ 080f47f8 6046
    strb r2,[r0,#0x0]                        @ 080f47fa 0270
    lsls r5,r2,#0x1b    @ 080f47fc d506
    ldrh r1,[r0,#0x0]                        @ 080f47fe 0188
    lsls r0,r1,#0x16    @ 080f4800 8805
    lsrs r1,r5,#0x1b    @ 080f4802 e90e
    lsrs r0,r0,#0x1b    @ 080f4804 c00e
    cmp r1,r0                                @ 080f4806 8142
    bls LAB_080f4834                         @ 080f4808 14d9
    adds r0,r1,#0x0    @ 080f480a 081c
    subs r0,#0x1    @ 080f480c 0138
    .hword 0x4645    @ 080f480e 4546
    ands r0,r5    @ 080f4810 2840
    ands r2,r7    @ 080f4812 3a40
    orrs r2,r0    @ 080f4814 0243
    .hword 0x4660    @ 080f4816 6046
    strb r2,[r0,#0x0]                        @ 080f4818 0270
    movs r2,#0xa8    @ 080f481a a822
    lsls r2,r2,#0x1    @ 080f481c 5200
    adds r1,r3,r2    @ 080f481e 9918
    adds r0,r4,#0x0    @ 080f4820 201c
    ldrh r1,[r1,#0x0]                        @ 080f4822 0988
    ands r0,r1    @ 080f4824 0840
    orrs r0,r6    @ 080f4826 3043
    .hword 0x464d    @ 080f4828 4d46
    strh r0,[r5,#0x0]                        @ 080f482a 2880
    movs r7,#0xa7    @ 080f482c a727
    lsls r7,r7,#0x1    @ 080f482e 7f00
    adds r0,r3,r7    @ 080f4830 d819
    strh r4,[r0,#0x0]                        @ 080f4832 0480
LAB_080f4834:
    movs r1,#0xa4    @ 080f4834 a421
    lsls r1,r1,#0x1    @ 080f4836 4900
    adds r0,r3,r1    @ 080f4838 5818
    ldrh r2,[r0,#0x0]                        @ 080f483a 0288
    cmp r2,#0x0                              @ 080f483c 002a
    beq LAB_080f4872                         @ 080f483e 18d0
    ldr r5, DAT_080f4880                     @ 080f4840 0f4d
    adds r4,r3,r5    @ 080f4842 5c19
    ldrb r7,[r4,#0x0]                        @ 080f4844 2778
    lsrs r0,r7,#0x2    @ 080f4846 b808
    lsls r0,r0,#0x1    @ 080f4848 4000
    adds r5,#0x1    @ 080f484a 0135
    adds r1,r3,r5    @ 080f484c 5919
    adds r0,r0,r1    @ 080f484e 4018
    strh r2,[r0,#0x0]                        @ 080f4850 0280
    ldrb r2,[r4,#0x0]                        @ 080f4852 2278
    lsrs r1,r2,#0x2    @ 080f4854 9108
    adds r1,#0x1    @ 080f4856 0131
    lsls r1,r1,#0x2    @ 080f4858 8900
    movs r3,#0x3    @ 080f485a 0323
    adds r0,r3,#0x0    @ 080f485c 181c
    ands r0,r2    @ 080f485e 1040
    orrs r0,r1    @ 080f4860 0843
    lsls r2,r0,#0x18    @ 080f4862 0206
    lsrs r2,r2,#0x1a    @ 080f4864 920e
    movs r1,#0xf    @ 080f4866 0f21
    ands r1,r2    @ 080f4868 1140
    lsls r1,r1,#0x2    @ 080f486a 8900
    ands r0,r3    @ 080f486c 1840
    orrs r0,r1    @ 080f486e 0843
    strb r0,[r4,#0x0]                        @ 080f4870 2070
LAB_080f4872:
    pop {r3,r4,r5}                           @ 080f4872 38bc
    .hword 0x4698    @ 080f4874 9846
    .hword 0x46a1    @ 080f4876 a146
    .hword 0x46aa    @ 080f4878 aa46
    pop {r4,r5,r6,r7}                        @ 080f487a f0bc
    pop {r0}                                 @ 080f487c 01bc
    bx r0                                    @ 080f487e 0047
DAT_080f4880:
    .word  0x00000153                     @ 080f4880 53010000

@ Compares halfword array at r0 (length r1) against circular buffer at IWRAM 0x03000193. Returns 0 immediately if r1 > 0xf (sequence too long); returns 1 if r1 == 0 (empty sequence matches). Reads buffer head byte high-6-bits as current write index, then walks backward by i steps (index = (head - i) & 0xf) comparing src[i] vs buf[idx] halfword. Returns 1 if all match, 0 on any mismatch. Called by FUN_080f48c8 with ROM table at 0x09e5f8d4 and fixed count 0xa to detect a 10-key sequence.
@ 
@ Params: r0=const u16* src match sequence base, r1=u8 count sequence length [0..0xf] (>0xf returns 0). Returns r0=u8 1=all match, 0=mismatch or too long.
@ 
@ Side effects: none (read-only access to 0x03000193 circular buffer).
@ 
@ Constants:
@ CIRCULAR_BUF_ADDR = 0x03000193 (IWRAM input circular buffer)
@ MAX_SEQ_LEN = 0xf (maximum supported sequence length [0..15])
match_key_seq_in_circular_buf:
    push {r4,r5,r6,lr}                       @ 080f4884 70b5
    adds r2,r0,#0x0    @ 080f4886 021c
    cmp r1,#0xf                              @ 080f4888 0f29
    ble LAB_080f4890                         @ 080f488a 01dd
LAB_080f488c:
    movs r0,#0x0    @ 080f488c 0020
    b LAB_080f48bc                           @ 080f488e 15e0
LAB_080f4890:
    cmp r1,#0x0                              @ 080f4890 0029
    beq LAB_080f48ba                         @ 080f4892 12d0
    ldr r0, DAT_080f48c4                     @ 080f4894 0b48
    ldrb r4,[r0,#0x0]                        @ 080f4896 0478
    lsls r3,r4,#0x18    @ 080f4898 2306
    adds r5,r0,#0x1    @ 080f489a 451c
    movs r4,#0xf    @ 080f489c 0f24
LAB_080f489e:
    lsrs r0,r3,#0x1a    @ 080f489e 980e
    subs r0,r0,r1    @ 080f48a0 401a
    adds r0,#0x10    @ 080f48a2 1030
    ands r0,r4    @ 080f48a4 2040
    lsls r0,r0,#0x1    @ 080f48a6 4000
    adds r0,r0,r5    @ 080f48a8 4019
    ldrh r0,[r0,#0x0]                        @ 080f48aa 0088
    ldrh r6,[r2,#0x0]                        @ 080f48ac 1688
    cmp r0,r6                                @ 080f48ae b042
    bne LAB_080f488c                         @ 080f48b0 ecd1
    adds r2,#0x2    @ 080f48b2 0232
    subs r1,#0x1    @ 080f48b4 0139
    cmp r1,#0x0                              @ 080f48b6 0029
    bne LAB_080f489e                         @ 080f48b8 f1d1
LAB_080f48ba:
    movs r0,#0x1    @ 080f48ba 0120
LAB_080f48bc:
    pop {r4,r5,r6}                           @ 080f48bc 70bc
    pop {r1}                                 @ 080f48be 02bc
    bx r1                                    @ 080f48c0 0847
    .zero  0x2
DAT_080f48c4:
    .word  0x03000193                     @ 080f48c4 93010003

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Minimal wrapper: push{lr}; ldr r0, DAT_080f48d8 (= 0x09e5f8d4, ROM key sequence table);
@ movs r1, #0xa (sequence length 10); bl match_key_seq_in_circular_buf; pop{r1}; bx r1.
@ 
@ Passes hardcoded ROM address 0x09e5f8d4 and length 10 to match_key_seq_in_circular_buf,
@ checking whether the current input history matches this specific 10-key sequence.
@ Dedicated detection entry for a particular key sequence (specific sequence content
@ requires reading ROM data at 0x09e5f8d4 to confirm).
@ 
@ No input parameters.
@ Returns: r0 = match_key_seq_in_circular_buf return value (0=no match / 1=match;
@   exit via pop{r1};bx r1)
@ 
@ Constants:
@   KEY_SEQ_TABLE = 0x09e5f8d4  (ROM key sequence data, 10 entries)
@   SEQ_LEN = 0x0a              (sequence length 10)
@ 
@ Side effects: none directly (forwarded from match_key_seq_in_circular_buf)
check_key_seq_match:
    push {lr}                                @ 080f48c8 00b5
    ldr r0, DAT_080f48d8                     @ 080f48ca 0348
    movs r1,#0xa    @ 080f48cc 0a21
    bl match_key_seq_in_circular_buf         @ 080f48ce fff7d9ff
    pop {r1}                                 @ 080f48d2 02bc
    bx r1                                    @ 080f48d4 0847
    .zero  0x2
DAT_080f48d8:
    .word  0x09e5f8d4                     @ 080f48d8 d4f8e509

@ Clears 16 consecutive halfwords (32 bytes) at gPrng+0x172 downward to gPrng+0x160 (IWRAM addresses 0x030004b2 down to 0x03000494). This region is the key-history circular buffer maintained by update_key_input_state (0x080f4764). Loop: r1 = 0xf (15 down to 0 = 16 iterations), each iteration writes 0x0000 halfword at r0 then decrements r0 by 2. Called by sys/display initializer (0x080f4c14) during system init or scene reset to clear key input history. Leaf function (no push/pop), r0 clobbered by ldr at entry -> void return.
@ 
@ Params: r0=void. Returns void (bx lr).
@ 
@ Side effects:
@ [gPrng+0x172..gPrng+0x160]: 16 halfwords set to 0x0000
@ 
@ Constants:
@ CLEAR_COUNT = 0xf (loop 15..0 = 16 iterations)
@ BUF_START_OFFSET = 0x172 (0xb9 * 2, top of circular buffer)
clear_input_circular_buf:
    ldr r0, PTR_gPrng_080f48f4               @ 080f48dc 0548
    movs r2,#0x0    @ 080f48de 0022
    movs r1,#0xf    @ 080f48e0 0f21
    movs r3,#0xb9    @ 080f48e2 b923
    lsls r3,r3,#0x1    @ 080f48e4 5b00
    adds r0,r0,r3    @ 080f48e6 c018
LAB_080f48e8:
    strh r2,[r0,#0x0]                        @ 080f48e8 0280
    subs r0,#0x2    @ 080f48ea 0238
    subs r1,#0x1    @ 080f48ec 0139
    cmp r1,#0x0                              @ 080f48ee 0029
    bge LAB_080f48e8                         @ 080f48f0 fada
    bx lr                                    @ 080f48f2 7047
PTR_gPrng_080f48f4:
    .word  gPrng                          @ 080f48f4 40000003

@ Install the Thumb page handler from r0 in gPrng+0x1F0 for main_dispatch_loop, clear the frame callback state and reset the display controls. The default handler is tick_main_menu_scene+1.
set_active_page_handler:
    push {r4,r5,r6,r7,lr}                    @ 080f48f8 f0b5
    ldr r1, PTR_gPrng_080f4990               @ 080f48fa 2549
    .hword 0x468c    @ 080f48fc 8c46
    movs r1,#0xfa    @ 080f48fe fa21
    lsls r1,r1,#0x1    @ 080f4900 4900
    add r1,r12                               @ 080f4902 6144
    movs r2,#0x0    @ 080f4904 0022
    str r2,[r1,#0x0]                         @ 080f4906 0a60
    movs r1,#0xfc    @ 080f4908 fc21
    lsls r1,r1,#0x1    @ 080f490a 4900
    add r1,r12                               @ 080f490c 6144
    str r2,[r1,#0x0]                         @ 080f490e 0a60
    movs r2,#0x80    @ 080f4910 8022
    lsls r2,r2,#0x2    @ 080f4912 9200
    add r2,r12                               @ 080f4914 6244
    ldr r3, DAT_080f4994                     @ 080f4916 1f4b
    adds r1,r3,#0x0    @ 080f4918 191c
    ldrh r4,[r2,#0x0]                        @ 080f491a 1488
    ands r1,r4    @ 080f491c 2140
    strh r1,[r2,#0x0]                        @ 080f491e 1180
    ldr r1,[r2,#0x0]                         @ 080f4920 1168
    ldr r6, DAT_080f4998                     @ 080f4922 1d4e
    ands r1,r6    @ 080f4924 3140
    str r1,[r2,#0x0]                         @ 080f4926 1160
    ldr r2, DAT_080f499c                     @ 080f4928 1c4a
    add r2,r12                               @ 080f492a 6244
    adds r1,r3,#0x0    @ 080f492c 191c
    ldrh r7,[r2,#0x0]                        @ 080f492e 1788
    ands r1,r7    @ 080f4930 3940
    strh r1,[r2,#0x0]                        @ 080f4932 1180
    ldr r2, DAT_080f49a0                     @ 080f4934 1a4a
    add r2,r12                               @ 080f4936 6244
    movs r5,#0x3f    @ 080f4938 3f25
    adds r1,r5,#0x0    @ 080f493a 291c
    ldrb r4,[r2,#0x0]                        @ 080f493c 1478
    ands r1,r4    @ 080f493e 2140
    strb r1,[r2,#0x0]                        @ 080f4940 1170
    movs r2,#0x81    @ 080f4942 8122
    lsls r2,r2,#0x2    @ 080f4944 9200
    add r2,r12                               @ 080f4946 6244
    movs r4,#0x40    @ 080f4948 4024
    rsbs r4,r4,#0    @ 080f494a 6442
    adds r1,r4,#0x0    @ 080f494c 211c
    ldrb r7,[r2,#0x0]                        @ 080f494e 1778
    ands r1,r7    @ 080f4950 3940
    strb r1,[r2,#0x0]                        @ 080f4952 1170
    adds r1,r3,#0x0    @ 080f4954 191c
    ldrh r7,[r2,#0x0]                        @ 080f4956 1788
    ands r1,r7    @ 080f4958 3940
    strh r1,[r2,#0x0]                        @ 080f495a 1180
    ldr r1,[r2,#0x0]                         @ 080f495c 1168
    ands r1,r6    @ 080f495e 3140
    str r1,[r2,#0x0]                         @ 080f4960 1160
    ldr r1, DAT_080f49a4                     @ 080f4962 1049
    add r1,r12                               @ 080f4964 6144
    ldrh r2,[r1,#0x0]                        @ 080f4966 0a88
    ands r3,r2    @ 080f4968 1340
    strh r3,[r1,#0x0]                        @ 080f496a 0b80
    ldr r1, DAT_080f49a8                     @ 080f496c 0e49
    add r1,r12                               @ 080f496e 6144
    ldrb r7,[r1,#0x0]                        @ 080f4970 0f78
    ands r5,r7    @ 080f4972 3d40
    strb r5,[r1,#0x0]                        @ 080f4974 0d70
    movs r1,#0x82    @ 080f4976 8221
    lsls r1,r1,#0x2    @ 080f4978 8900
    add r1,r12                               @ 080f497a 6144
    ldrb r2,[r1,#0x0]                        @ 080f497c 0a78
    ands r4,r2    @ 080f497e 1440
    strb r4,[r1,#0x0]                        @ 080f4980 0c70
    movs r1,#0xf8    @ 080f4982 f821
    lsls r1,r1,#0x1    @ 080f4984 4900
    add r1,r12                               @ 080f4986 6144
    str r0,[r1,#0x0]                         @ 080f4988 0860
    pop {r4,r5,r6,r7}                        @ 080f498a f0bc
    pop {r0}                                 @ 080f498c 01bc
    bx r0                                    @ 080f498e 0047
PTR_gPrng_080f4990:
    .word  gPrng                          @ 080f4990 40000003
DAT_080f4994:
    .word  0xffffc03f                     @ 080f4994 3fc0ffff
DAT_080f4998:
    .word  0xffc03fff                     @ 080f4998 ff3fc0ff
DAT_080f499c:
    .word  0x00000202                     @ 080f499c 02020000
DAT_080f49a0:
    .word  0x00000203                     @ 080f49a0 03020000
DAT_080f49a4:
    .word  0x00000206                     @ 080f49a4 06020000
DAT_080f49a8:
    .word  0x00000207                     @ 080f49a8 07020000
    ROM_INCBIN 0xf49ac, 0x6c

@ General scene per-frame driver. Sets FLAGS bit0=1, increments frame counter(gPrng+0x20e). Checks DMA ch0/ch1 active flags(gPrng+0x213/0x217 bit7); if active increments corresponding ring slot counter +1 mod 0x7fffffff. If FLAGS bit1 not set: sets bit1; if fn_ptr(gPrng+0x1f4) non-zero calls invoke_r0; calls tick_sound_engine_dma_volume; finally clears bit1. Called each frame by puzzle scene main loop via system-init-written IWRAM fn-ptr slot.
tick_scene_frame_driver:
    push {r4,r5,r6,lr}                       @ 080f4a18 70b5
    ldr r5, PTR_gPrng_080f4ac0               @ 080f4a1a 294d
    movs r0,#0xa2    @ 080f4a1c a220
    lsls r0,r0,#0x1    @ 080f4a1e 4000
    adds r4,r5,r0    @ 080f4a20 2c18
    ldrh r1,[r4,#0x0]                        @ 080f4a22 2188
    movs r0,#0x1    @ 080f4a24 0120
    ldrh r2,[r4,#0x0]                        @ 080f4a26 2288
    movs r6,#0x0    @ 080f4a28 0026
    orrs r0,r1    @ 080f4a2a 0843
    strh r0,[r4,#0x0]                        @ 080f4a2c 2080
    ldr r0, DAT_080f4ac4                     @ 080f4a2e 2548
    adds r1,r5,r0    @ 080f4a30 2918
    ldrh r0,[r1,#0x0]                        @ 080f4a32 0888
    adds r0,#0x1    @ 080f4a34 0130
    strh r0,[r1,#0x0]                        @ 080f4a36 0880
    ldr r1, DAT_080f4ac8                     @ 080f4a38 2349
    adds r0,r5,r1    @ 080f4a3a 6818
    ldrb r0,[r0,#0x0]                        @ 080f4a3c 0078
    lsrs r0,r0,#0x7    @ 080f4a3e c009
    cmp r0,#0x0                              @ 080f4a40 0028
    beq LAB_080f4a5e                         @ 080f4a42 0cd0
    movs r0,#0x84    @ 080f4a44 8420
    lsls r0,r0,#0x2    @ 080f4a46 8000
    adds r3,r5,r0    @ 080f4a48 2b18
    ldr r2,[r3,#0x0]                         @ 080f4a4a 1a68
    lsls r1,r2,#0x1    @ 080f4a4c 5100
    lsrs r1,r1,#0x1    @ 080f4a4e 4908
    adds r1,#0x1    @ 080f4a50 0131
    ldr r0, DAT_080f4acc                     @ 080f4a52 1e48
    ands r1,r0    @ 080f4a54 0140
    adds r0,#0x1    @ 080f4a56 0130
    ands r0,r2    @ 080f4a58 1040
    orrs r0,r1    @ 080f4a5a 0843
    str r0,[r3,#0x0]                         @ 080f4a5c 1860
LAB_080f4a5e:
    ldr r1, DAT_080f4ad0                     @ 080f4a5e 1c49
    adds r0,r5,r1    @ 080f4a60 6818
    ldrb r0,[r0,#0x0]                        @ 080f4a62 0078
    lsrs r0,r0,#0x7    @ 080f4a64 c009
    cmp r0,#0x0                              @ 080f4a66 0028
    beq LAB_080f4a84                         @ 080f4a68 0cd0
    movs r0,#0x85    @ 080f4a6a 8520
    lsls r0,r0,#0x2    @ 080f4a6c 8000
    adds r3,r5,r0    @ 080f4a6e 2b18
    ldr r2,[r3,#0x0]                         @ 080f4a70 1a68
    lsls r1,r2,#0x1    @ 080f4a72 5100
    lsrs r1,r1,#0x1    @ 080f4a74 4908
    adds r1,#0x1    @ 080f4a76 0131
    ldr r0, DAT_080f4acc                     @ 080f4a78 1448
    ands r1,r0    @ 080f4a7a 0140
    adds r0,#0x1    @ 080f4a7c 0130
    ands r0,r2    @ 080f4a7e 1040
    orrs r0,r1    @ 080f4a80 0843
    str r0,[r3,#0x0]                         @ 080f4a82 1860
LAB_080f4a84:
    ldrh r1,[r4,#0x0]                        @ 080f4a84 2188
    movs r0,#0x2    @ 080f4a86 0220
    ands r0,r1    @ 080f4a88 0840
    cmp r0,#0x0                              @ 080f4a8a 0028
    bne LAB_080f4ab8                         @ 080f4a8c 14d1
    ldrh r0,[r4,#0x0]                        @ 080f4a8e 2088
    movs r1,#0x2    @ 080f4a90 0221
    orrs r0,r1    @ 080f4a92 0843
    ldrh r1,[r4,#0x0]                        @ 080f4a94 2188
    orrs r0,r6    @ 080f4a96 3043
    strh r0,[r4,#0x0]                        @ 080f4a98 2080
    movs r1,#0xfa    @ 080f4a9a fa21
    lsls r1,r1,#0x1    @ 080f4a9c 4900
    adds r0,r5,r1    @ 080f4a9e 6818
    ldr r0,[r0,#0x0]                         @ 080f4aa0 0068
    cmp r0,#0x0                              @ 080f4aa2 0028
    beq LAB_080f4aaa                         @ 080f4aa4 01d0
    bl invoke_r0                             @ 080f4aa6 19f08ffd
LAB_080f4aaa:
    bl tick_sound_engine_dma_volume          @ 080f4aaa 17f0c5ff
    ldrh r0,[r4,#0x0]                        @ 080f4aae 2088
    ldr r1, DAT_080f4ad4                     @ 080f4ab0 0849
    ands r1,r0    @ 080f4ab2 0140
    ldrh r0,[r4,#0x0]                        @ 080f4ab4 2088
    strh r1,[r4,#0x0]                        @ 080f4ab6 2180
LAB_080f4ab8:
    pop {r4,r5,r6}                           @ 080f4ab8 70bc
    pop {r0}                                 @ 080f4aba 01bc
    bx r0                                    @ 080f4abc 0047
    .zero  0x2
PTR_gPrng_080f4ac0:
    .word  gPrng                          @ 080f4ac0 40000003
DAT_080f4ac4:
    .word  0x0000020e                     @ 080f4ac4 0e020000
DAT_080f4ac8:
    .word  0x00000213                     @ 080f4ac8 13020000
DAT_080f4acc:
    .word  0x7fffffff                     @ 080f4acc ffffff7f
DAT_080f4ad0:
    .word  0x00000217                     @ 080f4ad0 17020000
DAT_080f4ad4:
    .word  0x0000fffd                     @ 080f4ad4 fdff0000
    .byte  0xfe, 0xe7, 0x00, 0x00

@ Called each frame by puzzle scene frame driver FUN_080f4b78.
@ Commits the OBJ shadow list to OAM via DMA and resets list state.
@ 
@ No input parameters.
@ Returns: void (pop{r4,r5}; pop{r0}; bx r0)
@ 
@ Checks gPrng+0x174 (IWRAM flag halfword) bit0: if 0, skips entirely.
@ When bit0=1:
@   - If bit15 set: call sort_obj_shadow_list_by_priority first
@   - Load source address from [gPrng+0x1bc]
@   - Call copy_memory_dma3_chunked (0x400 halfwords = 128 OBJ * 4 halfwords)
@     to DMA-copy shadow list to OAM
@   - Call clear_obj_list_entries_range(0, 128) to clear OBJ list slots 0..127
@   - Write 0x00 to [gPrng+0x1bc]+0x401 and +0x400 (reset list head/tail pointers)
@ 
@ Constants:
@   IWRAM_FLAG_OFFSET = 0x174       (gPrng+0x174 flag halfword; bit0=enable, bit15=sort_needed)
@   SHADOW_LIST_OFFSET = 0x1bc      (gPrng+0x1bc OBJ shadow list base pointer)
@   DMA_COPY_SIZE = 0x400           (halfwords = 128 OBJ * 8 bytes = 0x400 bytes)
@   OAM_ENTRY_COUNT = 0x80          (128 OBJ entries)
@   LIST_FLAG_OFFSET1 = 0x401       (shadow list head flag, DAT_080f4b38)
@   LIST_FLAG_OFFSET2 = 0x400       (shadow list tail flag; 0x80<<3=0x400)
@ 
@ Side effects:
@   OAM (0x07000000) <= copy_memory_dma3_chunked (conditional: bit0=1)
@   [gPrng+0x1bc+0x401] := 0x00 (list head reset)
@   [gPrng+0x1bc+0x400] := 0x00 (list tail reset)
@   clear_obj_list_entries_range: OBJ list slots 0..127 cleared
commit_obj_shadow_list_to_oam:
    push {r4,r5,lr}                          @ 080f4adc 30b5
    ldr r4, PTR_gPrng_080f4b34               @ 080f4ade 154c
    movs r1,#0xba    @ 080f4ae0 ba21
    lsls r1,r1,#0x1    @ 080f4ae2 4900
    adds r0,r4,r1    @ 080f4ae4 6018
    ldrh r1,[r0,#0x0]                        @ 080f4ae6 0188
    movs r0,#0x1    @ 080f4ae8 0120
    ands r0,r1    @ 080f4aea 0840
    cmp r0,#0x0                              @ 080f4aec 0028
    beq LAB_080f4b2c                         @ 080f4aee 1dd0
    movs r0,#0x80    @ 080f4af0 8020
    lsls r0,r0,#0x7    @ 080f4af2 c001
    ands r0,r1    @ 080f4af4 0840
    cmp r0,#0x0                              @ 080f4af6 0028
    beq LAB_080f4afe                         @ 080f4af8 01d0
    bl sort_obj_shadow_list_by_priority      @ 080f4afa 01f015fa
LAB_080f4afe:
    movs r0,#0xe0    @ 080f4afe e020
    lsls r0,r0,#0x13    @ 080f4b00 c004
    movs r1,#0xde    @ 080f4b02 de21
    lsls r1,r1,#0x1    @ 080f4b04 4900
    adds r4,r4,r1    @ 080f4b06 6418
    ldr r1,[r4,#0x0]                         @ 080f4b08 2168
    movs r5,#0x80    @ 080f4b0a 8025
    lsls r5,r5,#0x3    @ 080f4b0c ed00
    adds r2,r5,#0x0    @ 080f4b0e 2a1c
    bl copy_memory_dma3_chunked              @ 080f4b10 00f05efa
    movs r0,#0x0    @ 080f4b14 0020
    movs r1,#0x80    @ 080f4b16 8021
    bl clear_obj_list_entries_range          @ 080f4b18 01f0bef9
    ldr r0,[r4,#0x0]                         @ 080f4b1c 2068
    ldr r1, DAT_080f4b38                     @ 080f4b1e 0649
    adds r0,r0,r1    @ 080f4b20 4018
    movs r1,#0x0    @ 080f4b22 0021
    strb r1,[r0,#0x0]                        @ 080f4b24 0170
    ldr r0,[r4,#0x0]                         @ 080f4b26 2068
    adds r0,r0,r5    @ 080f4b28 4019
    strb r1,[r0,#0x0]                        @ 080f4b2a 0170
LAB_080f4b2c:
    pop {r4,r5}                              @ 080f4b2c 30bc
    pop {r0}                                 @ 080f4b2e 01bc
    bx r0                                    @ 080f4b30 0047
    .zero  0x2
PTR_gPrng_080f4b34:
    .word  gPrng                          @ 080f4b34 40000003
DAT_080f4b38:
    .word  0x00000401                     @ 080f4b38 01040000

@ Iterates over ROM rule table (0x09e4f444, 8 entries x 8 bytes each). For each entry: reads gPrng+0x174 flag halfword AND ROM[entry+4] mask halfword; if nonzero (flags and mask intersect), writes gPrng+0x1e0[i] data halfword to ROM[entry+0] target address. Implements bitmask-activated rule dispatch: only when IWRAM flags share a set bit with the entry mask does data get copied to the target slot. ROM table static decode: entry+0 = dest ptr (BG scroll IO regs 0x04000010..0x0400001e, BG0/BG1/BG2/BG3 X/Y scroll), entry+4 = single-bit flag masks 0x0010/0x0020/0x0040/0x0080/0x0100/0x0200/0x0400/0x0800. Called by scene_duel_puzzle frame driver (0x080f4b78).
@ 
@ Params: r0=void (all bases loaded from literal pool). Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [*ROM_TABLE[i]+0x0] := gPrng+0x1e0[i] halfword (conditional write, i in [0..7])
@ 
@ Constants:
@ RULE_TABLE = 0x09e4f444 (8-entry ROM rule table, 8 bytes per entry)
@ FLAG_BASE = gPrng+0x174 (IWRAM activation flag area)
@ DATA_BASE = gPrng+0x1e0 (IWRAM data source area)
apply_rule_table_to_flagged_slots:
    push {r4,r5,lr}                          @ 080f4b3c 30b5
    ldr r0, PTR_gPrng_080f4b70               @ 080f4b3e 0c48
    movs r1,#0xba    @ 080f4b40 ba21
    lsls r1,r1,#0x1    @ 080f4b42 4900
    adds r5,r0,r1    @ 080f4b44 4518
    adds r1,#0x6c    @ 080f4b46 6c31
    adds r4,r0,r1    @ 080f4b48 4418
    ldr r2, DAT_080f4b74                     @ 080f4b4a 0a4a
    movs r3,#0x7    @ 080f4b4c 0723
LAB_080f4b4e:
    ldrh r0,[r5,#0x0]                        @ 080f4b4e 2888
    ldrh r1,[r2,#0x4]                        @ 080f4b50 9188
    ands r0,r1    @ 080f4b52 0840
    cmp r0,#0x0                              @ 080f4b54 0028
    beq LAB_080f4b5e                         @ 080f4b56 02d0
    ldr r1,[r2,#0x0]                         @ 080f4b58 1168
    ldrh r0,[r4,#0x0]                        @ 080f4b5a 2088
    strh r0,[r1,#0x0]                        @ 080f4b5c 0880
LAB_080f4b5e:
    adds r4,#0x2    @ 080f4b5e 0234
    adds r2,#0x8    @ 080f4b60 0832
    subs r3,#0x1    @ 080f4b62 013b
    cmp r3,#0x0                              @ 080f4b64 002b
    bge LAB_080f4b4e                         @ 080f4b66 f2da
    pop {r4,r5}                              @ 080f4b68 30bc
    pop {r0}                                 @ 080f4b6a 01bc
    bx r0                                    @ 080f4b6c 0047
    .zero  0x2
PTR_gPrng_080f4b70:
    .word  gPrng                          @ 080f4b70 40000003
DAT_080f4b74:
    .word  0x09e4f444                     @ 080f4b74 44f4e409

@ Called every frame by main_dispatch_loop (0x080f4b94) as the duel puzzle scene per-frame driver.
@ Serially calls five system sub-functions in fixed order: update_key_input_state (key state update), commit_obj_shadow_list_to_oam (OAM sprite write), apply_rule_table_to_flagged_slots (rule slot apply), start_sound_channel_playback (audio playback), tick_prng_lcg_rand15 (PRNG advance).
@ Function body unconditionally executes all five steps with no branches and no direct external writes.
@ 
@ No constants needed.
tick_duel_puzzle_scene_frame:
    push {lr}                                @ 080f4b78 00b5
    bl update_key_input_state                @ 080f4b7a fff7f3fd
    bl commit_obj_shadow_list_to_oam         @ 080f4b7e fff7adff
    bl apply_rule_table_to_flagged_slots     @ 080f4b82 fff7dbff
    bl start_sound_channel_playback          @ 080f4b86 18f00bf9
    bl tick_prng_lcg_rand15                  @ 080f4b8a 04f0b3f9
    pop {r0}                                 @ 080f4b8e 01bc
    bx r0                                    @ 080f4b90 0047
    .zero  0x2

@ Run the main page dispatch loop. Default an empty handler slot to tick_main_menu_scene+1, call the active handler through invoke_r0, and reinstall the default through set_active_page_handler when the handler returns nonzero.
main_dispatch_loop:
    push {r4,r5,r6,lr}                       @ 080f4b94 70b5
    ldr r5, DAT_080f4c04                     @ 080f4b96 1b4d
    ldr r0, DAT_080f4c08                     @ 080f4b98 1b48
    adds r6,r5,r0    @ 080f4b9a 2e18
LAB_080f4b9c:
    ldrh r1,[r5,#0x0]                        @ 080f4b9c 2988
    ldr r2, DAT_080f4c0c                     @ 080f4b9e 1b4a
    adds r0,r2,#0x0    @ 080f4ba0 101c
    ands r1,r0    @ 080f4ba2 0140
    ldrh r0,[r5,#0x0]                        @ 080f4ba4 2888
    strh r1,[r5,#0x0]                        @ 080f4ba6 2980
    ldrh r1,[r5,#0x0]                        @ 080f4ba8 2988
    movs r0,#0x1    @ 080f4baa 0120
    ands r0,r1    @ 080f4bac 0840
    cmp r0,#0x0                              @ 080f4bae 0028
    bne LAB_080f4bc0                         @ 080f4bb0 06d1
    ldr r2, DAT_080f4c04                     @ 080f4bb2 144a
    movs r3,#0x1    @ 080f4bb4 0123
LAB_080f4bb6:
    ldrh r1,[r2,#0x0]                        @ 080f4bb6 1188
    adds r0,r3,#0x0    @ 080f4bb8 181c
    ands r0,r1    @ 080f4bba 0840
    cmp r0,#0x0                              @ 080f4bbc 0028
    beq LAB_080f4bb6                         @ 080f4bbe fad0
LAB_080f4bc0:
    adds r4,r6,#0x0    @ 080f4bc0 341c
    movs r1,#0x83    @ 080f4bc2 8321
    lsls r1,r1,#0x2    @ 080f4bc4 8900
    adds r0,r4,r1    @ 080f4bc6 6018
    ldrh r1,[r0,#0x0]                        @ 080f4bc8 0188
    adds r1,#0x1    @ 080f4bca 0131
    strh r1,[r0,#0x0]                        @ 080f4bcc 0180
    bl tick_duel_puzzle_scene_frame          @ 080f4bce fff7d3ff
    movs r2,#0xfc    @ 080f4bd2 fc22
    lsls r2,r2,#0x1    @ 080f4bd4 5200
    adds r0,r4,r2    @ 080f4bd6 a018
    ldr r0,[r0,#0x0]                         @ 080f4bd8 0068
    cmp r0,#0x0                              @ 080f4bda 0028
    beq LAB_080f4be2                         @ 080f4bdc 01d0
    bl invoke_r0                             @ 080f4bde 19f0f3fc
LAB_080f4be2:
    movs r0,#0xf8    @ 080f4be2 f820
    lsls r0,r0,#0x1    @ 080f4be4 4000
    adds r1,r6,r0    @ 080f4be6 3118
    ldr r0,[r1,#0x0]                         @ 080f4be8 0868
    cmp r0,#0x0                              @ 080f4bea 0028
    bne LAB_080f4bf2                         @ 080f4bec 01d1
    ldr r0, DAT_080f4c10                     @ 080f4bee 0848
    str r0,[r1,#0x0]                         @ 080f4bf0 0860
LAB_080f4bf2:
    ldr r0,[r1,#0x0]                         @ 080f4bf2 0868
    bl invoke_r0                             @ 080f4bf4 19f0e8fc
    cmp r0,#0x0                              @ 080f4bf8 0028
    beq LAB_080f4b9c                         @ 080f4bfa cfd0
    ldr r0, DAT_080f4c10                     @ 080f4bfc 0448
    bl set_active_page_handler               @ 080f4bfe fff77bfe
    b LAB_080f4b9c                           @ 080f4c02 cbe7
DAT_080f4c04:
    .word  0x03000184                     @ 080f4c04 84010003
DAT_080f4c08:
    .word  0xfffffebc                     @ 080f4c08 bcfeffff
DAT_080f4c0c:
    .word  0x0000fffe                     @ 080f4c0c feff0000
DAT_080f4c10:
    .word  tick_main_menu_scene+1         @ 080f4c10 0d7e0e08

@ One-time system hardware and driver initialization. Three DMA3 transfers: first two copy from r0/r1, third copies from ROM(0x080000fc) to gPrng+4. Zero-fills gPrng region; initializes SRAM stub; writes IWRAM fn-ptr slots(0x03000000+0..0x3c, including frame driver and audio entry points). Configures interrupts: IE=0x2601(VBlank+Timer2+Serial), DISPSTAT=0x18, WAITCNT=0x4014; writes IRQ handler ptr. Clears input ring buffer; checks BIOS checksum writes parity bit; initializes audio engine. Sets init_complete flag. Uniquely called by crt0(0x080000c0) at game startup.
init_system_hardware_and_drivers:
    push {r4,r5,r6,lr}                       @ 080f4c14 70b5
    sub sp,#0x4                              @ 080f4c16 81b0
    movs r4,#0x0    @ 080f4c18 0024
    str r4,[sp,#0x0]                         @ 080f4c1a 0094
    ldr r5, PTR_DMA3SAD_080f4d34             @ 080f4c1c 454d
    .hword 0x4668    @ 080f4c1e 6846
    str r0,[r5,#0x0]                         @ 080f4c20 2860
    movs r0,#0x80    @ 080f4c22 8020
    lsls r0,r0,#0x12    @ 080f4c24 8004
    str r0,[r5,#0x4]                         @ 080f4c26 6860
    ldr r0, DAT_080f4d38                     @ 080f4c28 4348
    str r0,[r5,#0x8]                         @ 080f4c2a a860
    ldr r0,[r5,#0x8]                         @ 080f4c2c a868
    str r4,[sp,#0x0]                         @ 080f4c2e 0094
    .hword 0x4669    @ 080f4c30 6946
    str r1,[r5,#0x0]                         @ 080f4c32 2960
    movs r0,#0xc0    @ 080f4c34 c020
    lsls r0,r0,#0x12    @ 080f4c36 8004
    str r0,[r5,#0x4]                         @ 080f4c38 6860
    ldr r0, DAT_080f4d3c                     @ 080f4c3a 4048
    str r0,[r5,#0x8]                         @ 080f4c3c a860
    ldr r0,[r5,#0x8]                         @ 080f4c3e a868
    ldr r6, PTR_gPrng_080f4d40               @ 080f4c40 3f4e
    movs r1,#0xd8    @ 080f4c42 d821
    lsls r1,r1,#0x2    @ 080f4c44 8900
    adds r0,r6,#0x0    @ 080f4c46 301c
    bl zero_fill_by_halfword                 @ 080f4c48 00f014f9
    bl init_sram_stubs_in_iwram              @ 080f4c4c 19f04efc
    bl return_void_stub_a                    @ 080f4c50 05f036fc
    ldr r0, DAT_080f4d44                     @ 080f4c54 3b48
    bl suppress_display_output               @ 080f4c56 05f039fc
    bl return_void_noop                      @ 080f4c5a 05f03dfc
    ldr r0, DAT_080f4d48                     @ 080f4c5e 3a48
    str r4,[r0,#0x0]                         @ 080f4c60 0460
    str r4,[r0,#0x4]                         @ 080f4c62 4460
    ldr r1, DAT_080f4d4c                     @ 080f4c64 3949
    str r1,[r0,#0x8]                         @ 080f4c66 8160
    str r4,[r0,#0xc]                         @ 080f4c68 c460
    str r4,[r0,#0x10]                        @ 080f4c6a 0461
    str r4,[r0,#0x14]                        @ 080f4c6c 4461
    str r4,[r0,#0x18]                        @ 080f4c6e 8461
    str r4,[r0,#0x1c]                        @ 080f4c70 c461
    str r4,[r0,#0x20]                        @ 080f4c72 0462
    str r4,[r0,#0x24]                        @ 080f4c74 4462
    str r4,[r0,#0x28]                        @ 080f4c76 8462
    str r4,[r0,#0x2c]                        @ 080f4c78 c462
    ldr r1, DAT_080f4d50                     @ 080f4c7a 3549
    str r1,[r0,#0x30]                        @ 080f4c7c 0163
    str r4,[r0,#0x34]                        @ 080f4c7e 4463
    str r4,[r0,#0x38]                        @ 080f4c80 8463
    ldr r1, DAT_080f4d54                     @ 080f4c82 3449
    str r1,[r5,#0x0]                         @ 080f4c84 2960
    adds r6,#0x4    @ 080f4c86 0436
    str r6,[r5,#0x4]                         @ 080f4c88 6e60
    ldr r0, DAT_080f4d58                     @ 080f4c8a 3348
    subs r0,r0,r1    @ 080f4c8c 401a
    adds r0,#0x10    @ 080f4c8e 1030
    lsrs r1,r0,#0x1f    @ 080f4c90 c10f
    adds r0,r0,r1    @ 080f4c92 4018
    asrs r0,r0,#0x1    @ 080f4c94 4010
    movs r1,#0x80    @ 080f4c96 8021
    lsls r1,r1,#0x18    @ 080f4c98 0906
    orrs r0,r1    @ 080f4c9a 0843
    str r0,[r5,#0x8]                         @ 080f4c9c a860
    ldr r0,[r5,#0x8]                         @ 080f4c9e a868
LAB_080f4ca0:
    ldr r0,[r5,#0x8]                         @ 080f4ca0 a868
    ands r0,r1    @ 080f4ca2 0840
    cmp r0,#0x0                              @ 080f4ca4 0028
    bne LAB_080f4ca0                         @ 080f4ca6 fbd1
    ldr r0, DAT_080f4d5c                     @ 080f4ca8 2c48
    ldr r4, DAT_080f4d60                     @ 080f4caa 2d4c
    str r4,[r0,#0x0]                         @ 080f4cac 0460
    ldr r2, PTR_IME_080f4d64                 @ 080f4cae 2d4a
    movs r0,#0x0    @ 080f4cb0 0020
    strh r0,[r2,#0x0]                        @ 080f4cb2 1080
    ldr r1, PTR_IE_080f4d68                  @ 080f4cb4 2c49
    ldr r3, DAT_080f4d6c                     @ 080f4cb6 2d4b
    adds r0,r3,#0x0    @ 080f4cb8 181c
    strh r0,[r1,#0x0]                        @ 080f4cba 0880
    ldr r1, PTR_DISPSTAT_080f4d70            @ 080f4cbc 2c49
    movs r0,#0x18    @ 080f4cbe 1820
    strh r0,[r1,#0x0]                        @ 080f4cc0 0880
    movs r0,#0x1    @ 080f4cc2 0120
    strh r0,[r2,#0x0]                        @ 080f4cc4 1080
    ldr r1, PTR_WAITCNT_080f4d74             @ 080f4cc6 2b49
    ldr r2, DAT_080f4d78                     @ 080f4cc8 2b4a
    adds r0,r2,#0x0    @ 080f4cca 101c
    strh r0,[r1,#0x0]                        @ 080f4ccc 0880
    movs r3,#0xf6    @ 080f4cce f623
    lsls r3,r3,#0x1    @ 080f4cd0 5b00
    adds r1,r4,r3    @ 080f4cd2 e118
    ldr r0, DAT_080f4d7c                     @ 080f4cd4 2948
    str r0,[r1,#0x0]                         @ 080f4cd6 0860
    bl clear_input_circular_buf              @ 080f4cd8 fff700fe
    movs r0,#0xa6    @ 080f4cdc a620
    lsls r0,r0,#0x1    @ 080f4cde 4000
    adds r1,r4,r0    @ 080f4ce0 2118
    movs r0,#0xf0    @ 080f4ce2 f020
    strh r0,[r1,#0x0]                        @ 080f4ce4 0880
    movs r1,#0xa7    @ 080f4ce6 a721
    lsls r1,r1,#0x1    @ 080f4ce8 4900
    adds r2,r4,r1    @ 080f4cea 6218
    ldr r0, DAT_080f4d80                     @ 080f4cec 2448
    ldrh r3,[r2,#0x0]                        @ 080f4cee 1388
    ands r0,r3    @ 080f4cf0 1840
    movs r3,#0xa0    @ 080f4cf2 a023
    lsls r3,r3,#0x2    @ 080f4cf4 9b00
    adds r1,r3,#0x0    @ 080f4cf6 191c
    orrs r0,r1    @ 080f4cf8 0843
    strh r0,[r2,#0x0]                        @ 080f4cfa 1080
    bl check_bios_checksum_parity            @ 080f4cfc 19f084fb
    ldr r1, DAT_080f4d84                     @ 080f4d00 2049
    adds r2,r4,r1    @ 080f4d02 6218
    movs r1,#0x1    @ 080f4d04 0121
    ands r1,r0    @ 080f4d06 0140
    lsls r1,r1,#0x3    @ 080f4d08 c900
    movs r0,#0x9    @ 080f4d0a 0920
    rsbs r0,r0,#0    @ 080f4d0c 4042
    ldrb r3,[r2,#0x0]                        @ 080f4d0e 1378
    ands r0,r3    @ 080f4d10 1840
    orrs r0,r1    @ 080f4d12 0843
    strb r0,[r2,#0x0]                        @ 080f4d14 1070
    ldr r0, DAT_080f4d88                     @ 080f4d16 1c48
    adds r1,r0,#0x4    @ 080f4d18 011d
    ldr r2, DAT_080f4d8c                     @ 080f4d1a 1c4a
    bl init_sound_engine_with_large_buf      @ 080f4d1c 16f060fb
    movs r0,#0xb8    @ 080f4d20 b820
    lsls r0,r0,#0x1    @ 080f4d22 4000
    adds r1,r4,r0    @ 080f4d24 2118
    movs r0,#0x1    @ 080f4d26 0120
    strh r0,[r1,#0x0]                        @ 080f4d28 0880
    add sp,#0x4                              @ 080f4d2a 01b0
    pop {r4,r5,r6}                           @ 080f4d2c 70bc
    pop {r0}                                 @ 080f4d2e 01bc
    bx r0                                    @ 080f4d30 0047
    .zero  0x2
PTR_DMA3SAD_080f4d34:
    .word  DMA3SAD                        @ 080f4d34 d4000004
DAT_080f4d38:
    .word  0x85010000                     @ 080f4d38 00000185
DAT_080f4d3c:
    .word  0x85001d80                     @ 080f4d3c 801d0085
PTR_gPrng_080f4d40:
    .word  gPrng                          @ 080f4d40 40000003
DAT_080f4d44:
    .word  0x09e4f484                     @ 080f4d44 84f4e409
DAT_080f4d48:
    .word  0x03000000                     @ 080f4d48 00000003
DAT_080f4d4c:
    .word  0x080f4a19                     @ 080f4d4c 194a0f08
DAT_080f4d50:
    .word  0x080f4ad9                     @ 080f4d50 d94a0f08
DAT_080f4d54:
    .word  0x080000fc                     @ 080f4d54 fc000008
DAT_080f4d58:
    .word  0x08000228                     @ 080f4d58 28020008
DAT_080f4d5c:
    .word  0x03007ffc                     @ 080f4d5c fc7f0003
DAT_080f4d60:
    .word  0x03000044                     @ 080f4d60 44000003
PTR_IME_080f4d64:
    .word  IME                            @ 080f4d64 08020004
PTR_IE_080f4d68:
    .word  IE                             @ 080f4d68 00020004
DAT_080f4d6c:
    .word  0x00002601                     @ 080f4d6c 01260000
PTR_DISPSTAT_080f4d70:
    .word  DISPSTAT                       @ 080f4d70 04000004
PTR_WAITCNT_080f4d74:
    .word  WAITCNT                        @ 080f4d74 04020004
DAT_080f4d78:
    .word  0x00004014                     @ 080f4d78 14400000
DAT_080f4d7c:
    .word  0x080fbad1                     @ 080f4d7c d1ba0f08
DAT_080f4d80:
    .word  0xfffffc1f                     @ 080f4d80 1ffcffff
DAT_080f4d84:
    .word  0x00000236                     @ 080f4d84 36020000
DAT_080f4d88:
    .word  0x03000020                     @ 080f4d88 20000003
DAT_080f4d8c:
    .word  0x02006f10                     @ 080f4d8c 106f0002

@ 游戏主入口 (AgbMain), 由 crt0 @ 0x080000c0 调用. init_system_hardware_and_drivers 初始化驱动; strh 0xffff 到 0x0200af10 (场景 ID := -1); invoke_r3([gState+0x6ed0]) 初始化 puzzle charset; verify_puzzle_checksum: 失败则清零 puzzle 数据区 8 字节, 读 ROM[0x080000ae] bits[15:8] 判断 'J'(0x4a) 决定 write_puzzle_charset_flag(0/1); set_active_page_handler(0x080fbad1) 安装主页面; bl main_dispatch_loop 进入主循环 (不返回).
run_game_main:
    push {r4,lr}                             @ 080f4d90 10b5
    bl init_system_hardware_and_drivers      @ 080f4d92 fff73fff
    ldr r1, DAT_080f4ddc                     @ 080f4d96 1149
    ldr r2, DAT_080f4de0                     @ 080f4d98 114a
    adds r0,r2,#0x0    @ 080f4d9a 101c
    strh r0,[r1,#0x0]                        @ 080f4d9c 0880
    ldr r1, DAT_080f4de4                     @ 080f4d9e 1149
    movs r0,#0xe0    @ 080f4da0 e020
    lsls r0,r0,#0x14    @ 080f4da2 0005
    ldr r4, DAT_080f4de8                     @ 080f4da4 104c
    ldr r2, DAT_080f4dec                     @ 080f4da6 114a
    ldr r3,[r1,#0x0]                         @ 080f4da8 0b68
    adds r1,r4,#0x0    @ 080f4daa 211c
    bl invoke_r3                             @ 080f4dac 19f012fc
    bl verify_puzzle_checksum                @ 080f4db0 04f046ff
    cmp r0,#0x0                              @ 080f4db4 0028
    bne LAB_080f4dfa                         @ 080f4db6 20d1
    adds r1,r4,#0x0    @ 080f4db8 211c
    movs r2,#0x0    @ 080f4dba 0022
    movs r0,#0x7    @ 080f4dbc 0720
LAB_080f4dbe:
    strb r2,[r1,#0x0]                        @ 080f4dbe 0a70
    adds r1,#0x1    @ 080f4dc0 0131
    subs r0,#0x1    @ 080f4dc2 0138
    cmp r0,#0x0                              @ 080f4dc4 0028
    bge LAB_080f4dbe                         @ 080f4dc6 fada
    ldr r0, DAT_080f4df0                     @ 080f4dc8 0948
    ldrh r0,[r0,#0x0]                        @ 080f4dca 0088
    lsrs r0,r0,#0x8    @ 080f4dcc 000a
    cmp r0,#0x4a                             @ 080f4dce 4a28
    bne LAB_080f4df4                         @ 080f4dd0 10d1
    movs r0,#0x0    @ 080f4dd2 0020
    bl write_puzzle_charset_flag             @ 080f4dd4 04f006ff
    b LAB_080f4dfa                           @ 080f4dd8 0fe0
    .zero  0x2
DAT_080f4ddc:
    .word  0x0200af10                     @ 080f4ddc 10af0002
DAT_080f4de0:
    .word  0x0000ffff                     @ 080f4de0 ffff0000
DAT_080f4de4:
    .word  0x02029ea0                     @ 080f4de4 a09e0202
DAT_080f4de8:
    .word  0x02000000                     @ 080f4de8 00000002
DAT_080f4dec:
    .word  0x00006ed0                     @ 080f4dec d06e0000
DAT_080f4df0:
    .word  0x080000ae                     @ 080f4df0 ae000008
LAB_080f4df4:
    movs r0,#0x1    @ 080f4df4 0120
    bl write_puzzle_charset_flag             @ 080f4df6 04f0f5fe
LAB_080f4dfa:
    ldr r0, DAT_080f4e0c                     @ 080f4dfa 0448
    bl set_active_page_handler               @ 080f4dfc fff77cfd
    bl main_dispatch_loop                    @ 080f4e00 fff7c8fe
    pop {r4}                                 @ 080f4e04 10bc
    pop {r0}                                 @ 080f4e06 01bc
    bx r0                                    @ 080f4e08 0047
    .zero  0x2
DAT_080f4e0c:
    .word  0x080fbad1                     @ 080f4e0c d1ba0f08
    .byte  0x70, 0x47, 0x00, 0x00, 0x70, 0x47, 0x00, 0x00

@ game_str logical_id -> master_row 二分查找. arg=u16 logical_id (e.g. 0x1004); 查 game_str_id_remap_table @ 0x08000250 (1651 * u16 sorted, count @ 0x08000240); 返回 master_row [0..1650], 找不到返回 0. caller 用结果索引 game_str_pointer_table @ 0x08000F40 取 (lang offset, base) 拿到字符串地址.
game_str_id_to_row:
    push {r4,r5,r6,lr}                       @ 080f4e18 70b5
    adds r5,r0,#0x0    @ 080f4e1a 051c
    movs r4,#0x0    @ 080f4e1c 0024
    ldr r0, DAT_080f4e40                     @ 080f4e1e 0848
    ldrh r3,[r0,#0x0]                        @ 080f4e20 0388
    subs r3,#0x1    @ 080f4e22 013b
    ldr r6, DAT_080f4e44                     @ 080f4e24 074e
LAB_080f4e26:
    adds r0,r4,r3    @ 080f4e26 e018
    lsrs r1,r0,#0x1f    @ 080f4e28 c10f
    adds r0,r0,r1    @ 080f4e2a 4018
    asrs r2,r0,#0x1    @ 080f4e2c 4210
    lsls r0,r2,#0x1    @ 080f4e2e 5000
    adds r0,r0,r6    @ 080f4e30 8019
    ldrh r0,[r0,#0x0]                        @ 080f4e32 0088
    cmp r5,r0                                @ 080f4e34 8542
    bne LAB_080f4e48                         @ 080f4e36 07d1
    lsls r0,r2,#0x10    @ 080f4e38 1004
    lsrs r0,r0,#0x10    @ 080f4e3a 000c
    b LAB_080f4e6c                           @ 080f4e3c 16e0
    .zero  0x2
DAT_080f4e40:
    .word  game_str_id_remap_count        @ 080f4e40 40020008
DAT_080f4e44:
    .word  game_str_id_remap_table        @ 080f4e44 50020008
LAB_080f4e48:
    cmp r4,r3                                @ 080f4e48 9c42
    bne LAB_080f4e50                         @ 080f4e4a 01d1
    movs r0,#0x0    @ 080f4e4c 0020
    b LAB_080f4e6c                           @ 080f4e4e 0de0
LAB_080f4e50:
    cmp r5,r0                                @ 080f4e50 8542
    ble LAB_080f4e56                         @ 080f4e52 00dd
    adds r4,r2,#0x0    @ 080f4e54 141c
LAB_080f4e56:
    cmp r5,r0                                @ 080f4e56 8542
    bge LAB_080f4e5c                         @ 080f4e58 00da
    adds r3,r2,#0x0    @ 080f4e5a 131c
LAB_080f4e5c:
    adds r0,r4,r3    @ 080f4e5c e018
    lsrs r1,r0,#0x1f    @ 080f4e5e c10f
    adds r0,r0,r1    @ 080f4e60 4018
    asrs r0,r0,#0x1    @ 080f4e62 4010
    cmp r0,r2                                @ 080f4e64 9042
    bne LAB_080f4e26                         @ 080f4e66 ded1
    adds r4,r3,#0x0    @ 080f4e68 1c1c
    b LAB_080f4e26                           @ 080f4e6a dce7
LAB_080f4e6c:
    pop {r4,r5,r6}                           @ 080f4e6c 70bc
    pop {r1}                                 @ 080f4e6e 02bc
    bx r1                                    @ 080f4e70 0847
    .zero  0x2

@ 将 dst 起始的 byte_count 字节全部清零, 内循环以 strh 双字节步进写 0, 最后若字节数为奇数则补 strb 写末尾 1 字节. indeg=130, 是全 ROM 最高频使用的零填充 utility; 由 card_info_page_enter_with_card_id、card_info_page_init_bg0、draw_decimal_with_offset 等覆盖 card_info/font_jp/vram 全模块的函数在 VRAM、PALRAM、EWRAM 缓冲区清零场景下广泛调用.
zero_fill_by_halfword:
    adds r2,r0,#0x0    @ 080f4e74 021c
    lsrs r0,r1,#0x1f    @ 080f4e76 c80f
    adds r0,r1,r0    @ 080f4e78 0818
    asrs r0,r0,#0x1    @ 080f4e7a 4010
    cmp r0,#0x0                              @ 080f4e7c 0028
    beq LAB_080f4e8e                         @ 080f4e7e 06d0
    movs r3,#0x0    @ 080f4e80 0023
LAB_080f4e82:
    strh r3,[r2,#0x0]                        @ 080f4e82 1380
    adds r2,#0x2    @ 080f4e84 0232
    subs r0,#0x1    @ 080f4e86 0138
    subs r1,#0x2    @ 080f4e88 0239
    cmp r0,#0x0                              @ 080f4e8a 0028
    bne LAB_080f4e82                         @ 080f4e8c f9d1
LAB_080f4e8e:
    cmp r1,#0x0                              @ 080f4e8e 0029
    beq LAB_080f4e96                         @ 080f4e90 01d0
    movs r0,#0x0    @ 080f4e92 0020
    strb r0,[r2,#0x0]                        @ 080f4e94 1070
LAB_080f4e96:
    bx lr                                    @ 080f4e96 7047

@ 对 zero_fill_by_halfword (FUN_080f4e74) 的单层包装: 以标准 push/bl/pop 调用约定封装, 参数直传 (r0=dst, r1=byte_count), 无额外逻辑. indeg=29, 是 scene_pack/card_image 等模块优先使用的清零入口; 其直接 callee FUN_080f4e74 indeg=130, 两者共同服务于全 ROM 的 VRAM/EWRAM 缓冲区清零需求.
zero_fill_halfword_wrapper:
    push {lr}                                @ 080f4e98 00b5
    bl zero_fill_by_halfword                 @ 080f4e9a fff7ebff
    pop {r0}                                 @ 080f4e9e 01bc
    bx r0                                    @ 080f4ea0 0047
    .zero  0x2

@ 通用内存复制工具函数, 以 16 位 (halfword) 步长为主循环单元, 处理末尾奇数字节. 由 card_info_page_init_bg0 (0x0801d45c), card_image_decode_wrapper (0x0801d998), card_info_page_finalize (0x0801e100) 等 150 个调用方在 VRAM/PALRAM/EWRAM 数据搬运场景下调用. 参数 r0=dst, r1=src, r2=byte_count; 先以 ldrh/strh 对拷 byte_count/2 次, 若 byte_count 为奇数则额外拷贝末 1 字节. 无返回值.
copy_bytes_by_halfword:
    push {r4,lr}                             @ 080f4ea4 10b5
    adds r4,r2,#0x0    @ 080f4ea6 141c
    adds r2,r0,#0x0    @ 080f4ea8 021c
    lsrs r3,r4,#0x1    @ 080f4eaa 6308
    cmp r3,#0x0                              @ 080f4eac 002b
    beq LAB_080f4ec0                         @ 080f4eae 07d0
LAB_080f4eb0:
    ldrh r0,[r1,#0x0]                        @ 080f4eb0 0888
    strh r0,[r2,#0x0]                        @ 080f4eb2 1080
    adds r1,#0x2    @ 080f4eb4 0231
    adds r2,#0x2    @ 080f4eb6 0232
    subs r3,#0x1    @ 080f4eb8 013b
    subs r4,#0x2    @ 080f4eba 023c
    cmp r3,#0x0                              @ 080f4ebc 002b
    bne LAB_080f4eb0                         @ 080f4ebe f7d1
LAB_080f4ec0:
    cmp r4,#0x0                              @ 080f4ec0 002c
    beq LAB_080f4ec8                         @ 080f4ec2 01d0
    ldrb r0,[r1,#0x0]                        @ 080f4ec4 0878
    strb r0,[r2,#0x0]                        @ 080f4ec6 1070
LAB_080f4ec8:
    pop {r4}                                 @ 080f4ec8 10bc
    pop {r0}                                 @ 080f4eca 01bc
    bx r0                                    @ 080f4ecc 0047
    .zero  0x2

@ 将 r1 指向的源缓冲区以 word (32 bit) 为单位复制 ceil(r2/4) 个 word 到 r0 (r3) 指向的目标. r2 传入字节数, 函数对其执行 (r2+3)>>2 向上取整得 word 计数, 然后以 ldmia/stmia 对循环复制. r2==0 时直接返回. 纯工具函数, 被 commit_line_buffer_to_sprite_vram / pack_detail_bg_tile_load 等多个 VRAM 写入路径调用, 负责将内存块对齐复制到目标区域.
copy_words_aligned:
    adds r3,r0,#0x0    @ 080f4ed0 031c
    adds r0,r2,#0x3    @ 080f4ed2 d01c
    lsrs r2,r0,#0x2    @ 080f4ed4 8208
    cmp r2,#0x0                              @ 080f4ed6 002a
    beq LAB_080f4ee4                         @ 080f4ed8 04d0
LAB_080f4eda:
    ldmia r1!,{r0}                           @ 080f4eda 01c9
    stmia r3!,{r0}                           @ 080f4edc 01c3
    subs r2,#0x1    @ 080f4ede 013a
    cmp r2,#0x0                              @ 080f4ee0 002a
    bne LAB_080f4eda                         @ 080f4ee2 fad1
LAB_080f4ee4:
    bx lr                                    @ 080f4ee4 7047
    .zero  0x2

@ Copies byte_count bytes from src (r1) to dst (r0) using ldmia/stmia 8-byte blocks. Block count = ceil(r2/8) = (r2+7)>>3. Each iteration transfers 2 words (8 bytes) with ldmia/stmia. Sister to copy_bytes_by_halfword (0x080f4ea4) and copy_memory_dma3_with_cpu_fallback (0x080f4f08); dedicated to 8-byte-aligned bulk CPU copy. indeg=0 (no static bl callers; dead-code or runtime-ptr).
@ 
@ Params: r0=void* dst, r1=const void* src, r2=u32 byte_count (rounded up to 8). Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [r0..r0+ceil(r2/8)*8]: overwritten with src content (8-byte blocks)
@ 
@ Constants:
@ BLOCK_SIZE = 8 (ldmia/stmia transfers 2 words = 8 bytes per iteration)
@ ALIGN_BIAS = 7 ((r2+7)>>3 ceiling divide)
copy_memory_by_word_blocks:
    push {r4,lr}                             @ 080f4ee8 10b5
    adds r4,r1,#0x0    @ 080f4eea 0c1c
    adds r3,r0,#0x0    @ 080f4eec 031c
    adds r0,r2,#0x7    @ 080f4eee d01d
    lsrs r2,r0,#0x3    @ 080f4ef0 c208
    cmp r2,#0x0                              @ 080f4ef2 002a
    beq LAB_080f4f00                         @ 080f4ef4 04d0
LAB_080f4ef6:
    ldmia r4!,{r0,r1}                        @ 080f4ef6 03cc
    stmia r3!,{r0,r1}                        @ 080f4ef8 03c3
    subs r2,#0x1    @ 080f4efa 013a
    cmp r2,#0x0                              @ 080f4efc 002a
    bne LAB_080f4ef6                         @ 080f4efe fad1
LAB_080f4f00:
    pop {r4}                                 @ 080f4f00 10bc
    pop {r0}                                 @ 080f4f02 01bc
    bx r0                                    @ 080f4f04 0047
    .zero  0x2

@ 向目标地址复制 byte_count 字节，根据 gPrng+0x174 的模式控制位选择传输后端: bit12 置位时退化为 CPU halfword 循环 (copy_bytes_by_halfword), bit13 置位时调用 BIOS CpuSet 字对齐拷贝, 否则使用 DMA3 以 1024 字节 (0x200 halfword) 为块分多次触发, 等待 DMA_ENABLE 位清零后继续下一块, 尾余 (<= 0x3ff 字节) 由最后一次 DMA3 搬完. 由 decode_card_image_6bpp (addr 0x0801d290) 及多个 scene_pack/card_image 场景调用, 是游戏 VRAM/EWRAM 大块数据搬运的统一入口.
copy_memory_dma3_with_cpu_fallback:
    push {r4,r5,r6,r7,lr}                    @ 080f4f08 f0b5
    adds r5,r0,#0x0    @ 080f4f0a 051c
    adds r4,r2,#0x0    @ 080f4f0c 141c
    ldr r0, PTR_gPrng_080f4f2c               @ 080f4f0e 0748
    movs r2,#0xba    @ 080f4f10 ba22
    lsls r2,r2,#0x1    @ 080f4f12 5200
    adds r0,r0,r2    @ 080f4f14 8018
    ldrh r2,[r0,#0x0]                        @ 080f4f16 0288
    movs r0,#0x80    @ 080f4f18 8020
    lsls r0,r0,#0x5    @ 080f4f1a 4001
    ands r0,r2    @ 080f4f1c 1040
    cmp r0,#0x0                              @ 080f4f1e 0028
    beq LAB_080f4f30                         @ 080f4f20 06d0
    adds r0,r5,#0x0    @ 080f4f22 281c
    adds r2,r4,#0x0    @ 080f4f24 221c
    bl copy_bytes_by_halfword                @ 080f4f26 fff7bdff
    b LAB_080f4fba                           @ 080f4f2a 46e0
PTR_gPrng_080f4f2c:
    .word  gPrng                          @ 080f4f2c 40000003
LAB_080f4f30:
    movs r0,#0x80    @ 080f4f30 8020
    lsls r0,r0,#0x6    @ 080f4f32 8001
    ands r0,r2    @ 080f4f34 1040
    cmp r0,#0x0                              @ 080f4f36 0028
    beq LAB_080f4f4c                         @ 080f4f38 08d0
    lsrs r2,r4,#0x1f    @ 080f4f3a e20f
    adds r2,r4,r2    @ 080f4f3c a218
    lsls r2,r2,#0xa    @ 080f4f3e 9202
    lsrs r2,r2,#0xb    @ 080f4f40 d20a
    adds r0,r1,#0x0    @ 080f4f42 081c
    adds r1,r5,#0x0    @ 080f4f44 291c
    bl bios_cpu_set                          @ 080f4f46 19f057fa
    b LAB_080f4fba                           @ 080f4f4a 36e0
LAB_080f4f4c:
    ldr r0, DAT_080f4fc0                     @ 080f4f4c 1c48
    cmp r4,r0                                @ 080f4f4e 8442
    ble LAB_080f4f8c                         @ 080f4f50 1cdd
    ldr r3, PTR_DMA3SAD_080f4fc4             @ 080f4f52 1c4b
    movs r6,#0x80    @ 080f4f54 8026
    lsls r6,r6,#0x3    @ 080f4f56 f600
    ldr r0, DAT_080f4fc8                     @ 080f4f58 1b48
    .hword 0x4684    @ 080f4f5a 8446
    movs r7,#0x80    @ 080f4f5c 8027
    lsls r7,r7,#0x18    @ 080f4f5e 3f06
LAB_080f4f60:
    str r1,[r3,#0x0]                         @ 080f4f60 1960
    str r5,[r3,#0x4]                         @ 080f4f62 5d60
    .hword 0x4662    @ 080f4f64 6246
    str r2,[r3,#0x8]                         @ 080f4f66 9a60
    ldr r0,[r3,#0x8]                         @ 080f4f68 9868
    ldr r0,[r3,#0x8]                         @ 080f4f6a 9868
    ands r0,r7    @ 080f4f6c 3840
    cmp r0,#0x0                              @ 080f4f6e 0028
    beq LAB_080f4f7e                         @ 080f4f70 05d0
    movs r2,#0x80    @ 080f4f72 8022
    lsls r2,r2,#0x18    @ 080f4f74 1206
LAB_080f4f76:
    ldr r0,[r3,#0x8]                         @ 080f4f76 9868
    ands r0,r2    @ 080f4f78 1040
    cmp r0,#0x0                              @ 080f4f7a 0028
    bne LAB_080f4f76                         @ 080f4f7c fbd1
LAB_080f4f7e:
    ldr r0, DAT_080f4fcc                     @ 080f4f7e 1348
    adds r4,r4,r0    @ 080f4f80 2418
    adds r5,r5,r6    @ 080f4f82 ad19
    adds r1,r1,r6    @ 080f4f84 8919
    ldr r0, DAT_080f4fc0                     @ 080f4f86 0e48
    cmp r4,r0                                @ 080f4f88 8442
    bgt LAB_080f4f60                         @ 080f4f8a e9dc
LAB_080f4f8c:
    cmp r4,#0x0                              @ 080f4f8c 002c
    ble LAB_080f4fa6                         @ 080f4f8e 0add
    ldr r2, PTR_DMA3SAD_080f4fc4             @ 080f4f90 0c4a
    str r1,[r2,#0x0]                         @ 080f4f92 1160
    str r5,[r2,#0x4]                         @ 080f4f94 5560
    lsrs r0,r4,#0x1f    @ 080f4f96 e00f
    adds r0,r4,r0    @ 080f4f98 2018
    asrs r0,r0,#0x1    @ 080f4f9a 4010
    movs r1,#0x80    @ 080f4f9c 8021
    lsls r1,r1,#0x18    @ 080f4f9e 0906
    orrs r0,r1    @ 080f4fa0 0843
    str r0,[r2,#0x8]                         @ 080f4fa2 9060
    ldr r0,[r2,#0x8]                         @ 080f4fa4 9068
LAB_080f4fa6:
    ldr r2, PTR_DMA3SAD_080f4fc4             @ 080f4fa6 074a
    ldr r0,[r2,#0x8]                         @ 080f4fa8 9068
    movs r1,#0x80    @ 080f4faa 8021
    lsls r1,r1,#0x18    @ 080f4fac 0906
    cmp r0,#0x0                              @ 080f4fae 0028
    bge LAB_080f4fba                         @ 080f4fb0 03da
LAB_080f4fb2:
    ldr r0,[r2,#0x8]                         @ 080f4fb2 9068
    ands r0,r1    @ 080f4fb4 0840
    cmp r0,#0x0                              @ 080f4fb6 0028
    bne LAB_080f4fb2                         @ 080f4fb8 fbd1
LAB_080f4fba:
    pop {r4,r5,r6,r7}                        @ 080f4fba f0bc
    pop {r0}                                 @ 080f4fbc 01bc
    bx r0                                    @ 080f4fbe 0047
DAT_080f4fc0:
    .word  0x000003ff                     @ 080f4fc0 ff030000
PTR_DMA3SAD_080f4fc4:
    .word  DMA3SAD                        @ 080f4fc4 d4000004
DAT_080f4fc8:
    .word  0x80000200                     @ 080f4fc8 00020080
DAT_080f4fcc:
    .word  0xfffffc00                     @ 080f4fcc 00fcffff

@ Copies byte_count (r2) bytes from src (r1) to dst (r0) using DMA3 in chunks. If r2 > 0xff, loops: each iteration writes DMA3SAD/DMA3DAD, fires DMA3CNT=0x80000080 (enable, 128 halfwords = 256 bytes), waits for bit31 to clear, then advances src/dst by 0x100 and subtracts 256 from remaining count; repeats while remaining > 0xff. Tail: converts remaining bytes to halfword count (ceil(remain/2)) and fires one final DMA3 transfer. Sister to copy_memory_dma3_with_cpu_fallback (0x080f4f08): this function is pure DMA3 chunked, no CPU byte loop fallback. Called by sprite/scene_duel_puzzle module (0x080f4adc) for bulk sprite data transfer.
@ 
@ Params: r0=void* dst, r1=const void* src, r2=u32 byte_count [0..inf]. Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [0x040000D4..+0xc]: DMA3 registers (SAD/DAD/CNT) written and waited
@ [dst..dst+byte_count]: overwritten with src content
@ 
@ Constants:
@ DMA3SAD = 0x040000D4
@ DMA3CNT = 0x040000DC
@ DMA3_CTRL_128HW = 0x80000080 (enable + count=0x80 halfwords = 256 bytes)
@ CHUNK_SIZE = 0x100 (256 bytes per DMA iteration)
@ THRESHOLD = 0xff (chunks only when remaining > 255)
copy_memory_dma3_chunked:
    push {r4,r5,r6,r7,lr}                    @ 080f4fd0 f0b5
    adds r5,r0,#0x0    @ 080f4fd2 051c
    adds r4,r1,#0x0    @ 080f4fd4 0c1c
    adds r3,r2,#0x0    @ 080f4fd6 131c
    cmp r3,#0xff                             @ 080f4fd8 ff2b
    ble LAB_080f5014                         @ 080f4fda 1bdd
    ldr r1, PTR_DMA3SAD_080f5048             @ 080f4fdc 1a49
    movs r6,#0x80    @ 080f4fde 8026
    lsls r6,r6,#0x1    @ 080f4fe0 7600
    ldr r0, DAT_080f504c                     @ 080f4fe2 1a48
    .hword 0x4684    @ 080f4fe4 8446
    movs r7,#0x80    @ 080f4fe6 8027
    lsls r7,r7,#0x18    @ 080f4fe8 3f06
LAB_080f4fea:
    str r4,[r1,#0x0]                         @ 080f4fea 0c60
    str r5,[r1,#0x4]                         @ 080f4fec 4d60
    .hword 0x4660    @ 080f4fee 6046
    str r0,[r1,#0x8]                         @ 080f4ff0 8860
    ldr r0,[r1,#0x8]                         @ 080f4ff2 8868
    ldr r0,[r1,#0x8]                         @ 080f4ff4 8868
    ands r0,r7    @ 080f4ff6 3840
    cmp r0,#0x0                              @ 080f4ff8 0028
    beq LAB_080f5008                         @ 080f4ffa 05d0
    movs r2,#0x80    @ 080f4ffc 8022
    lsls r2,r2,#0x18    @ 080f4ffe 1206
LAB_080f5000:
    ldr r0,[r1,#0x8]                         @ 080f5000 8868
    ands r0,r2    @ 080f5002 1040
    cmp r0,#0x0                              @ 080f5004 0028
    bne LAB_080f5000                         @ 080f5006 fbd1
LAB_080f5008:
    ldr r0, DAT_080f5050                     @ 080f5008 1148
    adds r3,r3,r0    @ 080f500a 1b18
    adds r5,r5,r6    @ 080f500c ad19
    adds r4,r4,r6    @ 080f500e a419
    cmp r3,#0xff                             @ 080f5010 ff2b
    bgt LAB_080f4fea                         @ 080f5012 eadc
LAB_080f5014:
    cmp r3,#0x0                              @ 080f5014 002b
    ble LAB_080f502e                         @ 080f5016 0add
    ldr r2, PTR_DMA3SAD_080f5048             @ 080f5018 0b4a
    str r4,[r2,#0x0]                         @ 080f501a 1460
    str r5,[r2,#0x4]                         @ 080f501c 5560
    lsrs r0,r3,#0x1f    @ 080f501e d80f
    adds r0,r3,r0    @ 080f5020 1818
    asrs r0,r0,#0x1    @ 080f5022 4010
    movs r1,#0x80    @ 080f5024 8021
    lsls r1,r1,#0x18    @ 080f5026 0906
    orrs r0,r1    @ 080f5028 0843
    str r0,[r2,#0x8]                         @ 080f502a 9060
    ldr r0,[r2,#0x8]                         @ 080f502c 9068
LAB_080f502e:
    ldr r2, PTR_DMA3SAD_080f5048             @ 080f502e 064a
    ldr r0,[r2,#0x8]                         @ 080f5030 9068
    movs r1,#0x80    @ 080f5032 8021
    lsls r1,r1,#0x18    @ 080f5034 0906
    cmp r0,#0x0                              @ 080f5036 0028
    bge LAB_080f5042                         @ 080f5038 03da
LAB_080f503a:
    ldr r0,[r2,#0x8]                         @ 080f503a 9068
    ands r0,r1    @ 080f503c 0840
    cmp r0,#0x0                              @ 080f503e 0028
    bne LAB_080f503a                         @ 080f5040 fbd1
LAB_080f5042:
    pop {r4,r5,r6,r7}                        @ 080f5042 f0bc
    pop {r0}                                 @ 080f5044 01bc
    bx r0                                    @ 080f5046 0047
PTR_DMA3SAD_080f5048:
    .word  DMA3SAD                        @ 080f5048 d4000004
DAT_080f504c:
    .word  0x80000080                     @ 080f504c 80000080
DAT_080f5050:
    .word  0xffffff00                     @ 080f5050 00ffffff

@ Copy a null-terminated C string (ASCII/JP) from src to dst buffer. r0: dst_ptr; r1: src_ptr. Copies bytes until null terminator (inclusive). Returns dst_ptr (r0 unchanged). Leaf function. No side effects beyond dst_ptr region. Constants: none.
copy_cstr_to_buf:
    adds r2,r0,#0x0    @ 080f5054 021c
    b LAB_080f505e                           @ 080f5056 02e0
LAB_080f5058:
    strb r0,[r2,#0x0]                        @ 080f5058 1070
    adds r1,#0x1    @ 080f505a 0131
    adds r2,#0x1    @ 080f505c 0132
LAB_080f505e:
    ldrb r0,[r1,#0x0]                        @ 080f505e 0878
    cmp r0,#0x0                              @ 080f5060 0028
    bne LAB_080f5058                         @ 080f5062 f9d1
    movs r0,#0x0    @ 080f5064 0020
    strb r0,[r2,#0x0]                        @ 080f5066 1070
    bx lr                                    @ 080f5068 7047
    .zero  0x2

@ String append utility (indeg=10), called by scene_pack/duel_field/result_screen. r0=dst_str (null-terminated), r1=src_str. Scans r0 to find trailing null, then copies r1 byte-by-byte to that position, appending a null terminator. Equivalent to strcat(r0,r1) with no bounds check.
append_text_to_buf_end:
    adds r2,r0,#0x0    @ 080f506c 021c
    b LAB_080f5072                           @ 080f506e 00e0
LAB_080f5070:
    adds r2,#0x1    @ 080f5070 0132
LAB_080f5072:
    ldrb r0,[r2,#0x0]                        @ 080f5072 1078
    cmp r0,#0x0                              @ 080f5074 0028
    bne LAB_080f5070                         @ 080f5076 fbd1
    b LAB_080f5080                           @ 080f5078 02e0
LAB_080f507a:
    strb r0,[r2,#0x0]                        @ 080f507a 1070
    adds r1,#0x1    @ 080f507c 0131
    adds r2,#0x1    @ 080f507e 0132
LAB_080f5080:
    ldrb r0,[r1,#0x0]                        @ 080f5080 0878
    cmp r0,#0x0                              @ 080f5082 0028
    bne LAB_080f507a                         @ 080f5084 f9d1
    movs r0,#0x0    @ 080f5086 0020
    strb r0,[r2,#0x0]                        @ 080f5088 1070
    bx lr                                    @ 080f508a 7047

@ format_decimal_halfword_to_buf: r1 (decimal int) -> up to 10 halfword-encoded digits (magic base 0x4f82, each digit: (digit+0x4f)<<8 | 0x82) in stack frame, then append_text_to_buf_end to r0 dst_buf. Called by expand_format_decimal_to_buf (0x080f5228/0x080f528c) when gSettings bits[2:0]==0 (non-JP mode). Clears gSettings+0x16 halfword as side effect.
format_decimal_halfword_to_buf:
    push {r4,r5,r6,r7,lr}                    @ 080f508c f0b5
    sub sp,#0x18                             @ 080f508e 86b0
    adds r4,r1,#0x0    @ 080f5090 0c1c
    adds r7,r0,#0x0    @ 080f5092 071c
    ldr r1, DAT_080f50ac                     @ 080f5094 0549
    add r0,sp,#0x14                          @ 080f5096 05a8
LAB_080f5098:
    strh r1,[r0,#0x0]                        @ 080f5098 0180
    subs r0,#0x2    @ 080f509a 0238
    cmp r0,sp                                @ 080f509c 6845
    bge LAB_080f5098                         @ 080f509e fbda
    .hword 0x4669    @ 080f50a0 6946
    movs r0,#0x0    @ 080f50a2 0020
    strh r0,[r1,#0x16]                       @ 080f50a4 c882
    movs r6,#0xa    @ 080f50a6 0a26
    add r5,sp,#0x14                          @ 080f50a8 05ad
    b LAB_080f50b4                           @ 080f50aa 03e0
DAT_080f50ac:
    .word  0x00004f82                     @ 080f50ac 824f0000
LAB_080f50b0:
    cmp r6,#0x0                              @ 080f50b0 002e
    ble LAB_080f50da                         @ 080f50b2 12dd
LAB_080f50b4:
    adds r0,r4,#0x0    @ 080f50b4 201c
    movs r1,#0xa    @ 080f50b6 0a21
    bl __modsi3                              @ 080f50b8 19f0f0fa
    adds r0,#0x4f    @ 080f50bc 4f30
    lsls r0,r0,#0x18    @ 080f50be 0006
    lsrs r0,r0,#0x10    @ 080f50c0 000c
    movs r1,#0x82    @ 080f50c2 8221
    orrs r0,r1    @ 080f50c4 0843
    strh r0,[r5,#0x0]                        @ 080f50c6 2880
    adds r0,r4,#0x0    @ 080f50c8 201c
    movs r1,#0xa    @ 080f50ca 0a21
    bl __divsi3                              @ 080f50cc 19f09afa
    adds r4,r0,#0x0    @ 080f50d0 041c
    subs r5,#0x2    @ 080f50d2 023d
    subs r6,#0x1    @ 080f50d4 013e
    cmp r4,#0x0                              @ 080f50d6 002c
    bgt LAB_080f50b0                         @ 080f50d8 eadc
LAB_080f50da:
    lsls r0,r6,#0x1    @ 080f50da 7000
    adds r0,#0x2    @ 080f50dc 0230
    .hword 0x466a    @ 080f50de 6a46
    adds r1,r2,r0    @ 080f50e0 1118
    adds r0,r7,#0x0    @ 080f50e2 381c
    bl append_text_to_buf_end                @ 080f50e4 fff7c2ff
    add sp,#0x18                             @ 080f50e8 06b0
    pop {r4,r5,r6,r7}                        @ 080f50ea f0bc
    pop {r0}                                 @ 080f50ec 01bc
    bx r0                                    @ 080f50ee 0047

@ format_decimal_byte_to_buf: r1 (decimal int) -> up to 10 ASCII digit bytes ('0'+digit, 0x30 initial fill) in stack frame, then append_text_to_buf_end to r0 dst_buf. Sister of format_decimal_halfword_to_buf (0x080f508c): this outputs ASCII byte digits (JP/wide-char mode), that outputs halfword-encoded digits (non-JP mode). Called by expand_format_decimal_to_buf when gSettings bits[2:0]!=0.
format_decimal_byte_to_buf:
    push {r4,r5,r6,r7,lr}                    @ 080f50f0 f0b5
    sub sp,#0xc                              @ 080f50f2 83b0
    adds r5,r1,#0x0    @ 080f50f4 0d1c
    adds r7,r0,#0x0    @ 080f50f6 071c
    movs r1,#0x30    @ 080f50f8 3021
    .hword 0x4668    @ 080f50fa 6846
    adds r0,#0xa    @ 080f50fc 0a30
LAB_080f50fe:
    strb r1,[r0,#0x0]                        @ 080f50fe 0170
    subs r0,#0x1    @ 080f5100 0138
    cmp r0,sp                                @ 080f5102 6845
    bge LAB_080f50fe                         @ 080f5104 fbda
    .hword 0x4669    @ 080f5106 6946
    movs r0,#0x0    @ 080f5108 0020
    strb r0,[r1,#0xb]                        @ 080f510a c872
    movs r6,#0xa    @ 080f510c 0a26
LAB_080f510e:
    .hword 0x4668    @ 080f510e 6846
    adds r4,r0,r6    @ 080f5110 8419
    adds r0,r5,#0x0    @ 080f5112 281c
    movs r1,#0xa    @ 080f5114 0a21
    bl __modsi3                              @ 080f5116 19f0c1fa
    adds r0,#0x30    @ 080f511a 3030
    strb r0,[r4,#0x0]                        @ 080f511c 2070
    adds r0,r5,#0x0    @ 080f511e 281c
    movs r1,#0xa    @ 080f5120 0a21
    bl __divsi3                              @ 080f5122 19f06ffa
    adds r5,r0,#0x0    @ 080f5126 051c
    subs r6,#0x1    @ 080f5128 013e
    cmp r5,#0x0                              @ 080f512a 002d
    ble LAB_080f5132                         @ 080f512c 01dd
    cmp r6,#0x0                              @ 080f512e 002e
    bgt LAB_080f510e                         @ 080f5130 eddc
LAB_080f5132:
    adds r0,r6,#0x1    @ 080f5132 701c
    .hword 0x466a    @ 080f5134 6a46
    adds r1,r2,r0    @ 080f5136 1118
    adds r0,r7,#0x0    @ 080f5138 381c
    bl append_text_to_buf_end                @ 080f513a fff797ff
    add sp,#0xc                              @ 080f513e 03b0
    pop {r4,r5,r6,r7}                        @ 080f5140 f0bc
    pop {r0}                                 @ 080f5142 01bc
    bx r0                                    @ 080f5144 0047
    .zero  0x2

@ expand_format_text_to_buf: scans r1 fmt_str byte-by-byte into r0 dst_buf; on '%%s' (0x25 0x73): writes NUL, calls append_text_to_buf_end twice (current content, then r2 arg_str). Non-'%%s' bytes copied directly. Minimal single-%%s printf-like expander used by scene_pack/card_name/font_jp modules to embed card names into display templates.
expand_format_text_to_buf:
    push {r4,r5,lr}                          @ 080f5148 30b5
    adds r5,r0,#0x0    @ 080f514a 051c
    adds r4,r1,#0x0    @ 080f514c 0c1c
    adds r1,r2,#0x0    @ 080f514e 111c
    b LAB_080f517a                           @ 080f5150 13e0
LAB_080f5152:
    cmp r0,#0x25                             @ 080f5152 2528
    bne LAB_080f5172                         @ 080f5154 0dd1
    ldrb r0,[r4,#0x1]                        @ 080f5156 6078
    cmp r0,#0x73                             @ 080f5158 7328
    bne LAB_080f5172                         @ 080f515a 0ad1
    movs r0,#0x0    @ 080f515c 0020
    strb r0,[r5,#0x0]                        @ 080f515e 2870
    adds r4,#0x2    @ 080f5160 0234
    adds r0,r5,#0x0    @ 080f5162 281c
    bl append_text_to_buf_end                @ 080f5164 fff782ff
    adds r0,r5,#0x0    @ 080f5168 281c
    adds r1,r4,#0x0    @ 080f516a 211c
    bl append_text_to_buf_end                @ 080f516c fff77eff
    b LAB_080f5184                           @ 080f5170 08e0
LAB_080f5172:
    ldrb r0,[r4,#0x0]                        @ 080f5172 2078
    strb r0,[r5,#0x0]                        @ 080f5174 2870
    adds r4,#0x1    @ 080f5176 0134
    adds r5,#0x1    @ 080f5178 0135
LAB_080f517a:
    ldrb r0,[r4,#0x0]                        @ 080f517a 2078
    cmp r0,#0x0                              @ 080f517c 0028
    bne LAB_080f5152                         @ 080f517e e8d1
    movs r0,#0x0    @ 080f5180 0020
    strb r0,[r5,#0x0]                        @ 080f5182 2870
LAB_080f5184:
    pop {r4,r5}                              @ 080f5184 30bc
    pop {r0}                                 @ 080f5186 01bc
    bx r0                                    @ 080f5188 0047
    ROM_INCBIN 0xf518a, 0x22

@ Scan format string for percent-c escape sequence (0x25 0x63), read 3 decimal digit characters, call internal_card_id_to_card_id + get_localized_card_name + append_text_to_buf_end to append the card name. r0=ptr fmt_str, r1=ptr out_buf. Returns void. Caller: expand_format_text_to_buf (format engine). Constants: ESCAPE_PERCENT=0x25, ESCAPE_C=0x63, digit_count=3.
expand_card_name_escape_to_buf:
    push {r4,r5,r6,lr}                       @ 080f51ac 70b5
    adds r5,r0,#0x0    @ 080f51ae 051c
    adds r4,r1,#0x0    @ 080f51b0 0c1c
    movs r2,#0x0    @ 080f51b2 0022
    ldrb r0,[r4,#0x0]                        @ 080f51b4 2078
    cmp r0,#0x0                              @ 080f51b6 0028
    beq LAB_080f521e                         @ 080f51b8 31d0
    ldr r6, PTR_gSettings_080f520c           @ 080f51ba 144e
LAB_080f51bc:
    cmp r0,#0x25                             @ 080f51bc 2528
    bne LAB_080f5210                         @ 080f51be 27d1
    ldrb r0,[r4,#0x1]                        @ 080f51c0 6078
    cmp r0,#0x63                             @ 080f51c2 6328
    bne LAB_080f5210                         @ 080f51c4 24d1
    adds r4,#0x2    @ 080f51c6 0234
    movs r1,#0x3    @ 080f51c8 0321
LAB_080f51ca:
    lsls r0,r2,#0x2    @ 080f51ca 9000
    adds r0,r0,r2    @ 080f51cc 8018
    lsls r2,r0,#0x1    @ 080f51ce 4200
    adds r0,r2,#0x0    @ 080f51d0 101c
    subs r0,#0x30    @ 080f51d2 3038
    ldrb r3,[r4,#0x0]                        @ 080f51d4 2378
    adds r2,r3,r0    @ 080f51d6 1a18
    adds r4,#0x1    @ 080f51d8 0134
    subs r1,#0x1    @ 080f51da 0139
    cmp r1,#0x0                              @ 080f51dc 0029
    bge LAB_080f51ca                         @ 080f51de f4da
    movs r0,#0x0    @ 080f51e0 0020
    strb r0,[r5,#0x0]                        @ 080f51e2 2870
    lsls r0,r2,#0x10    @ 080f51e4 1004
    lsrs r0,r0,#0x10    @ 080f51e6 000c
    bl internal_card_id_to_card_id           @ 080f51e8 f9f7c0fa
    lsls r0,r0,#0x10    @ 080f51ec 0004
    lsrs r0,r0,#0x10    @ 080f51ee 000c
    ldrb r6,[r6,#0x0]                        @ 080f51f0 3678
    lsls r1,r6,#0x1d    @ 080f51f2 7107
    lsrs r1,r1,#0x1d    @ 080f51f4 490f
    bl get_localized_card_name               @ 080f51f6 f9f7d9fa
    adds r1,r0,#0x0    @ 080f51fa 011c
    adds r0,r5,#0x0    @ 080f51fc 281c
    bl append_text_to_buf_end                @ 080f51fe fff735ff
    adds r0,r5,#0x0    @ 080f5202 281c
    adds r1,r4,#0x0    @ 080f5204 211c
    bl append_text_to_buf_end                @ 080f5206 fff731ff
    b LAB_080f5222                           @ 080f520a 0ae0
PTR_gSettings_080f520c:
    .word  gSettings                      @ 080f520c 2c6c0002
LAB_080f5210:
    ldrb r0,[r4,#0x0]                        @ 080f5210 2078
    strb r0,[r5,#0x0]                        @ 080f5212 2870
    adds r4,#0x1    @ 080f5214 0134
    adds r5,#0x1    @ 080f5216 0135
    ldrb r0,[r4,#0x0]                        @ 080f5218 2078
    cmp r0,#0x0                              @ 080f521a 0028
    bne LAB_080f51bc                         @ 080f521c ced1
LAB_080f521e:
    movs r0,#0x0    @ 080f521e 0020
    strb r0,[r5,#0x0]                        @ 080f5220 2870
LAB_080f5222:
    pop {r4,r5,r6}                           @ 080f5222 70bc
    pop {r0}                                 @ 080f5224 01bc
    bx r0                                    @ 080f5226 0047

@ expand_format_decimal_to_buf: scans r1 fmt_str; on '%%d' (0x25 0x64): reads gSettings byte bits[2:0] to select encoding path -- 0: format_decimal_halfword_to_buf (0x080f508c); non-0: format_decimal_byte_to_buf (0x080f50f0). Appends remaining fmt via append_text_to_buf_end. Non-'%%d' bytes copied directly. Implements locale-aware '%%d' expansion; called by result_screen/duel_field/vram modules.
expand_format_decimal_to_buf:
    push {r4,r5,lr}                          @ 080f5228 30b5
    adds r5,r0,#0x0    @ 080f522a 051c
    adds r4,r1,#0x0    @ 080f522c 0c1c
    ldrb r0,[r4,#0x0]                        @ 080f522e 2078
    cmp r0,#0x0                              @ 080f5230 0028
    beq LAB_080f5280                         @ 080f5232 25d0
    ldr r1, PTR_gSettings_080f525c           @ 080f5234 0949
LAB_080f5236:
    cmp r0,#0x25                             @ 080f5236 2528
    bne LAB_080f5272                         @ 080f5238 1bd1
    ldrb r0,[r4,#0x1]                        @ 080f523a 6078
    cmp r0,#0x64                             @ 080f523c 6428
    bne LAB_080f5272                         @ 080f523e 18d1
    movs r0,#0x0    @ 080f5240 0020
    strb r0,[r5,#0x0]                        @ 080f5242 2870
    adds r4,#0x2    @ 080f5244 0234
    movs r0,#0x7    @ 080f5246 0720
    ldrb r1,[r1,#0x0]                        @ 080f5248 0978
    ands r0,r1    @ 080f524a 0840
    cmp r0,#0x0                              @ 080f524c 0028
    bne LAB_080f5260                         @ 080f524e 07d1
    adds r0,r5,#0x0    @ 080f5250 281c
    adds r1,r2,#0x0    @ 080f5252 111c
    bl format_decimal_halfword_to_buf        @ 080f5254 fff71aff
    b LAB_080f5268                           @ 080f5258 06e0
    .zero  0x2
PTR_gSettings_080f525c:
    .word  gSettings                      @ 080f525c 2c6c0002
LAB_080f5260:
    adds r0,r5,#0x0    @ 080f5260 281c
    adds r1,r2,#0x0    @ 080f5262 111c
    bl format_decimal_byte_to_buf            @ 080f5264 fff744ff
LAB_080f5268:
    adds r0,r5,#0x0    @ 080f5268 281c
    adds r1,r4,#0x0    @ 080f526a 211c
    bl append_text_to_buf_end                @ 080f526c fff7fefe
    b LAB_080f5284                           @ 080f5270 08e0
LAB_080f5272:
    ldrb r0,[r4,#0x0]                        @ 080f5272 2078
    strb r0,[r5,#0x0]                        @ 080f5274 2870
    adds r4,#0x1    @ 080f5276 0134
    adds r5,#0x1    @ 080f5278 0135
    ldrb r0,[r4,#0x0]                        @ 080f527a 2078
    cmp r0,#0x0                              @ 080f527c 0028
    bne LAB_080f5236                         @ 080f527e dad1
LAB_080f5280:
    movs r0,#0x0    @ 080f5280 0020
    strb r0,[r5,#0x0]                        @ 080f5282 2870
LAB_080f5284:
    pop {r4,r5}                              @ 080f5284 30bc
    pop {r0}                                 @ 080f5286 01bc
    bx r0                                    @ 080f5288 0047
    .zero  0x2

@ Format string expander with width-modifier support. Extended version of expand_format_decimal_to_buf (0x080f5228). Scans format string r1 (src) byte-by-byte and writes to output buffer r0 (dst). Recognizes three format specifiers: (1) %d -> decimal expand using format_decimal_halfword_to_buf or format_decimal_byte_to_buf selected by gPrng+0x6c2c bits[2:0] locale flag; (2) %Nd (N = digit '0'..'9') -> width-N decimal expand, space-padded on left; (3) other bytes copied verbatim. Stack arg at sp[0x1c] (5th param) influences expansion path selection. Called by font_jp/game_str/pack/settings render paths for HUD numeric formatting.
@ 
@ Params: r0=char* dst output buffer, r1=const char* fmt format string (supports %d / %Nd), r2=u16 value decimal value to expand, r3=u8 use_decimal nonzero uses decimal expansion, [sp+0x1c]=u8 stack_flag 5th argument. Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [r0..r0+N]: expanded text written (NUL terminated, N depends on format and value)
@ 
@ Constants:
@ FMT_PERCENT = 0x25 ('%')
@ FMT_D = 0x64 ('d')
@ PAD_CHAR = 0x20 (' ' space pad)
@ LOCALE_FLAG_ADDR = 0x02006c2c (gPrng+0x6c2c)
@ LOCALE_MASK = 0x7 (bits[2:0] controls halfword/byte output)
expand_format_decimal_width_to_buf:
    push {r4,r5,r6,r7,lr}                    @ 080f528c f0b5
    .hword 0x4647    @ 080f528e 4746
    push {r7}                                @ 080f5290 80b4
    sub sp,#0x4                              @ 080f5292 81b0
    .hword 0x4698    @ 080f5294 9846
    ldr r3,[sp,#0x1c]                        @ 080f5296 079b
    adds r6,r0,#0x0    @ 080f5298 061c
    adds r4,r1,#0x0    @ 080f529a 0c1c
    b LAB_080f5378                           @ 080f529c 6ce0
LAB_080f529e:
    cmp r0,#0x40                             @ 080f529e 4028
    bne LAB_080f52ac                         @ 080f52a0 04d1
    .hword 0x4640    @ 080f52a2 4046
    cmp r0,#0x0                              @ 080f52a4 0028
    bne LAB_080f52ac                         @ 080f52a6 01d1
    adds r4,#0x2    @ 080f52a8 0234
    b LAB_080f5378                           @ 080f52aa 65e0
LAB_080f52ac:
    ldrb r0,[r4,#0x0]                        @ 080f52ac 2078
    cmp r0,#0x25                             @ 080f52ae 2528
    bne LAB_080f5370                         @ 080f52b0 5ed1
    ldrb r0,[r4,#0x1]                        @ 080f52b2 6078
    cmp r0,#0x64                             @ 080f52b4 6428
    bne LAB_080f530a                         @ 080f52b6 28d1
    movs r0,#0x0    @ 080f52b8 0020
    strb r0,[r6,#0x0]                        @ 080f52ba 3070
    adds r4,#0x2    @ 080f52bc 0234
    cmp r2,#0x9                              @ 080f52be 092a
    ble LAB_080f52d0                         @ 080f52c0 06dd
    cmp r3,#0x0                              @ 080f52c2 002b
    beq LAB_080f52d0                         @ 080f52c4 04d0
    adds r0,r6,#0x0    @ 080f52c6 301c
    adds r1,r2,#0x0    @ 080f52c8 111c
    bl format_decimal_byte_to_buf            @ 080f52ca fff711ff
    b LAB_080f52fc                           @ 080f52ce 15e0
LAB_080f52d0:
    ldr r1, DAT_080f52ec                     @ 080f52d0 0649
    ldr r0, DAT_080f52f0                     @ 080f52d2 0748
    adds r1,r1,r0    @ 080f52d4 0918
    movs r0,#0x7    @ 080f52d6 0720
    ldrb r1,[r1,#0x0]                        @ 080f52d8 0978
    ands r0,r1    @ 080f52da 0840
    cmp r0,#0x0                              @ 080f52dc 0028
    bne LAB_080f52f4                         @ 080f52de 09d1
    adds r0,r6,#0x0    @ 080f52e0 301c
    adds r1,r2,#0x0    @ 080f52e2 111c
    bl format_decimal_halfword_to_buf        @ 080f52e4 fff7d2fe
    b LAB_080f52fc                           @ 080f52e8 08e0
    .zero  0x2
DAT_080f52ec:
    .word  0x02000000                     @ 080f52ec 00000002
DAT_080f52f0:
    .word  0x00006c2c                     @ 080f52f0 2c6c0000
LAB_080f52f4:
    adds r0,r6,#0x0    @ 080f52f4 301c
    adds r1,r2,#0x0    @ 080f52f6 111c
    bl format_decimal_byte_to_buf            @ 080f52f8 fff7fafe
LAB_080f52fc:
    ldrb r0,[r4,#0x0]                        @ 080f52fc 2078
    cmp r0,#0x40                             @ 080f52fe 4028
    bne LAB_080f5366                         @ 080f5300 31d1
    .hword 0x4640    @ 080f5302 4046
    cmp r0,#0x0                              @ 080f5304 0028
    bne LAB_080f5366                         @ 080f5306 2ed1
    b LAB_080f5364                           @ 080f5308 2ce0
LAB_080f530a:
    subs r0,#0x30    @ 080f530a 3038
    lsls r0,r0,#0x18    @ 080f530c 0006
    lsrs r0,r0,#0x18    @ 080f530e 000e
    cmp r0,#0x9                              @ 080f5310 0928
    bhi LAB_080f5370                         @ 080f5312 2dd8
    ldrb r0,[r4,#0x2]                        @ 080f5314 a078
    cmp r0,#0x64                             @ 080f5316 6428
    bne LAB_080f5370                         @ 080f5318 2ad1
    adds r0,r2,#0x0    @ 080f531a 101c
    movs r5,#0x0    @ 080f531c 0025
    ldrb r7,[r4,#0x1]                        @ 080f531e 6778
    adds r4,#0x3    @ 080f5320 0334
    cmp r2,#0x0                              @ 080f5322 002a
    ble LAB_080f5336                         @ 080f5324 07dd
LAB_080f5326:
    movs r1,#0xa    @ 080f5326 0a21
    str r2,[sp,#0x0]                         @ 080f5328 0092
    bl __divsi3                              @ 080f532a 19f06bf9
    adds r5,#0x1    @ 080f532e 0135
    ldr r2,[sp,#0x0]                         @ 080f5330 009a
    cmp r0,#0x0                              @ 080f5332 0028
    bgt LAB_080f5326                         @ 080f5334 f7dc
LAB_080f5336:
    adds r0,r7,#0x0    @ 080f5336 381c
    subs r0,#0x30    @ 080f5338 3038
    cmp r5,r0                                @ 080f533a 8542
    bge LAB_080f534c                         @ 080f533c 06da
    movs r1,#0x20    @ 080f533e 2021
    subs r5,r0,r5    @ 080f5340 451b
LAB_080f5342:
    strb r1,[r6,#0x0]                        @ 080f5342 3170
    adds r6,#0x1    @ 080f5344 0136
    subs r5,#0x1    @ 080f5346 013d
    cmp r5,#0x0                              @ 080f5348 002d
    bne LAB_080f5342                         @ 080f534a fad1
LAB_080f534c:
    movs r0,#0x0    @ 080f534c 0020
    strb r0,[r6,#0x0]                        @ 080f534e 3070
    adds r0,r6,#0x0    @ 080f5350 301c
    adds r1,r2,#0x0    @ 080f5352 111c
    bl format_decimal_byte_to_buf            @ 080f5354 fff7ccfe
    .hword 0x4640    @ 080f5358 4046
    cmp r0,#0x0                              @ 080f535a 0028
    bne LAB_080f5366                         @ 080f535c 03d1
    ldrb r0,[r4,#0x0]                        @ 080f535e 2078
    cmp r0,#0x40                             @ 080f5360 4028
    bne LAB_080f5366                         @ 080f5362 00d1
LAB_080f5364:
    adds r4,#0x2    @ 080f5364 0234
LAB_080f5366:
    adds r0,r6,#0x0    @ 080f5366 301c
    adds r1,r4,#0x0    @ 080f5368 211c
    bl append_text_to_buf_end                @ 080f536a fff77ffe
    b LAB_080f5382                           @ 080f536e 08e0
LAB_080f5370:
    ldrb r0,[r4,#0x0]                        @ 080f5370 2078
    strb r0,[r6,#0x0]                        @ 080f5372 3070
    adds r4,#0x1    @ 080f5374 0134
    adds r6,#0x1    @ 080f5376 0136
LAB_080f5378:
    ldrb r0,[r4,#0x0]                        @ 080f5378 2078
    cmp r0,#0x0                              @ 080f537a 0028
    bne LAB_080f529e                         @ 080f537c 8fd1
    movs r0,#0x0    @ 080f537e 0020
    strb r0,[r6,#0x0]                        @ 080f5380 3070
LAB_080f5382:
    add sp,#0x4                              @ 080f5382 01b0
    pop {r3}                                 @ 080f5384 08bc
    .hword 0x4698    @ 080f5386 9846
    pop {r4,r5,r6,r7}                        @ 080f5388 f0bc
    pop {r0}                                 @ 080f538a 01bc
    bx r0                                    @ 080f538c 0047
    .zero  0x2

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Game custom vsprintf %s expansion path.
@ 
@ Scans format string r1 in a single pass and outputs to destination buffer r0.
@ When control sequence "@%s" (bytes 0x40 0x25 0x73, advance 6) or "%s" (0x25 0x73,
@ advance 2) is encountered, calls append_text_to_buf_end to append the substring
@ to the buffer end then appends the remaining format string.
@ All other bytes are copied one-by-one via strb.
@ Terminates at null byte at end of r0.
@ 
@ r0 = ptr destination output buffer (output bytes written via r5++)
@ r1 = ptr format string (scan source via r4++)
@ r2 = ptr substring pointer (passed to append_text_to_buf_end)
@ Returns: void (pop{r4,r5}; pop{r0}; bx r0)
@ 
@ Constants:
@   CTRL_PREFIX = 0x40   (game string control escape prefix)
@   FORMAT_SPEC = 0x25   (= '%')
@   TYPE_STR = 0x73      (= 's')
@ 
@ Side effects:
@   [r0..r0+N] bytes := expanded string (written byte by byte)
expand_format_text_with_substr:
    push {r4,r5,lr}                          @ 080f5390 30b5
    adds r5,r0,#0x0    @ 080f5392 051c
    adds r4,r1,#0x0    @ 080f5394 0c1c
    adds r1,r2,#0x0    @ 080f5396 111c
    b LAB_080f53da                           @ 080f5398 1fe0
LAB_080f539a:
    cmp r0,#0x40                             @ 080f539a 4028
    bne LAB_080f53b2                         @ 080f539c 09d1
    ldrb r0,[r4,#0x2]                        @ 080f539e a078
    cmp r0,#0x25                             @ 080f53a0 2528
    bne LAB_080f53b2                         @ 080f53a2 06d1
    ldrb r2,[r4,#0x3]                        @ 080f53a4 e278
    cmp r2,#0x73                             @ 080f53a6 732a
    bne LAB_080f53b2                         @ 080f53a8 03d1
    movs r0,#0x0    @ 080f53aa 0020
    strb r0,[r5,#0x0]                        @ 080f53ac 2870
    adds r4,#0x6    @ 080f53ae 0634
    b LAB_080f53c4                           @ 080f53b0 08e0
LAB_080f53b2:
    ldrb r0,[r4,#0x0]                        @ 080f53b2 2078
    cmp r0,#0x25                             @ 080f53b4 2528
    bne LAB_080f53d4                         @ 080f53b6 0dd1
    ldrb r2,[r4,#0x1]                        @ 080f53b8 6278
    cmp r2,#0x73                             @ 080f53ba 732a
    bne LAB_080f53d4                         @ 080f53bc 0ad1
    movs r0,#0x0    @ 080f53be 0020
    strb r0,[r5,#0x0]                        @ 080f53c0 2870
    adds r4,#0x2    @ 080f53c2 0234
LAB_080f53c4:
    adds r0,r5,#0x0    @ 080f53c4 281c
    bl append_text_to_buf_end                @ 080f53c6 fff751fe
    adds r0,r5,#0x0    @ 080f53ca 281c
    adds r1,r4,#0x0    @ 080f53cc 211c
    bl append_text_to_buf_end                @ 080f53ce fff74dfe
    b LAB_080f53e4                           @ 080f53d2 07e0
LAB_080f53d4:
    strb r0,[r5,#0x0]                        @ 080f53d4 2870
    adds r4,#0x1    @ 080f53d6 0134
    adds r5,#0x1    @ 080f53d8 0135
LAB_080f53da:
    ldrb r0,[r4,#0x0]                        @ 080f53da 2078
    cmp r0,#0x0                              @ 080f53dc 0028
    bne LAB_080f539a                         @ 080f53de dcd1
    movs r0,#0x0    @ 080f53e0 0020
    strb r0,[r5,#0x0]                        @ 080f53e2 2870
LAB_080f53e4:
    pop {r4,r5}                              @ 080f53e4 30bc
    pop {r0}                                 @ 080f53e6 01bc
    bx r0                                    @ 080f53e8 0047
    .zero  0x2

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Game custom formatter variant with decimal field support.
@ 
@ Scans format string r1, recognizing "@%Nd" and "%Nd" numeric format placeholders
@ (N = '0'..'9' precision digit), and "@%d" / "%d" zero-width placeholders.
@ When a numeric placeholder is found: computes leading spaces needed for width N,
@ outputs space padding to r0, then calls format_decimal_byte_to_buf to write digit.
@ When "%d" (N=0): writes null byte r3 placeholder directly.
@ All other bytes are copied byte by byte.
@ 
@ r0 = ptr destination output buffer
@ r1 = ptr format string (contains %Nd placeholders)
@ r2 = s32 integer value (used for digit width calculation and write)
@ r3 = u8 null/separator byte (written in "%d" zero-width path)
@ Returns: void (pop{r4,r5,r6,r7}; pop{r0}; bx r0)
@ 
@ Constants:
@   CTRL_PREFIX = 0x40      (control escape prefix)
@   FORMAT_SPEC = 0x25      (= '%')
@   TYPE_DECIMAL = 0x64     (= 'd')
@   DIGIT_BASE = 0x30       (= '0', ASCII base for width digit)
@   MAX_WIDTH_DIGIT = 0x09  (width digit upper bound)
@   PAD_CHAR = 0x20         (= ' ', leading space padding)
@ 
@ Side effects:
@   [r0..r0+N] bytes := formatted string
format_text_with_decimal_field:
    push {r4,r5,r6,r7,lr}                    @ 080f53ec f0b5
    sub sp,#0x8                              @ 080f53ee 82b0
    adds r5,r0,#0x0    @ 080f53f0 051c
    adds r4,r1,#0x0    @ 080f53f2 0c1c
    ldrb r0,[r4,#0x0]                        @ 080f53f4 2078
    cmp r0,#0x0                              @ 080f53f6 0028
    beq LAB_080f54d4                         @ 080f53f8 6cd0
    movs r3,#0x0    @ 080f53fa 0023
LAB_080f53fc:
    cmp r0,#0x40                             @ 080f53fc 4028
    bne LAB_080f545a                         @ 080f53fe 2cd1
    ldrb r0,[r4,#0x2]                        @ 080f5400 a078
    cmp r0,#0x25                             @ 080f5402 2528
    bne LAB_080f545a                         @ 080f5404 29d1
    ldrb r0,[r4,#0x3]                        @ 080f5406 e078
    cmp r0,#0x64                             @ 080f5408 6428
    bne LAB_080f5412                         @ 080f540a 02d1
    strb r3,[r5,#0x0]                        @ 080f540c 2b70
    adds r4,#0x6    @ 080f540e 0634
    b LAB_080f54b6                           @ 080f5410 51e0
LAB_080f5412:
    subs r0,#0x30    @ 080f5412 3038
    lsls r0,r0,#0x18    @ 080f5414 0006
    lsrs r0,r0,#0x18    @ 080f5416 000e
    cmp r0,#0x9                              @ 080f5418 0928
    bhi LAB_080f545a                         @ 080f541a 1ed8
    ldrb r0,[r4,#0x4]                        @ 080f541c 2079
    cmp r0,#0x64                             @ 080f541e 6428
    bne LAB_080f545a                         @ 080f5420 1bd1
    adds r0,r2,#0x0    @ 080f5422 101c
    movs r6,#0x0    @ 080f5424 0026
    ldrb r7,[r4,#0x3]                        @ 080f5426 e778
    adds r4,#0x7    @ 080f5428 0734
    cmp r2,#0x0                              @ 080f542a 002a
    ble LAB_080f5442                         @ 080f542c 09dd
LAB_080f542e:
    movs r1,#0xa    @ 080f542e 0a21
    str r2,[sp,#0x0]                         @ 080f5430 0092
    str r3,[sp,#0x4]                         @ 080f5432 0193
    bl __divsi3                              @ 080f5434 19f0e6f8
    adds r6,#0x1    @ 080f5438 0136
    ldr r2,[sp,#0x0]                         @ 080f543a 009a
    ldr r3,[sp,#0x4]                         @ 080f543c 019b
    cmp r0,#0x0                              @ 080f543e 0028
    bgt LAB_080f542e                         @ 080f5440 f5dc
LAB_080f5442:
    adds r0,r7,#0x0    @ 080f5442 381c
    subs r0,#0x30    @ 080f5444 3038
    cmp r6,r0                                @ 080f5446 8642
    bge LAB_080f54b4                         @ 080f5448 34da
    movs r1,#0x20    @ 080f544a 2021
    subs r6,r0,r6    @ 080f544c 861b
LAB_080f544e:
    strb r1,[r5,#0x0]                        @ 080f544e 2970
    adds r5,#0x1    @ 080f5450 0135
    subs r6,#0x1    @ 080f5452 013e
    cmp r6,#0x0                              @ 080f5454 002e
    bne LAB_080f544e                         @ 080f5456 fad1
    b LAB_080f54b4                           @ 080f5458 2ce0
LAB_080f545a:
    ldrb r0,[r4,#0x0]                        @ 080f545a 2078
    adds r1,r0,#0x0    @ 080f545c 011c
    cmp r1,#0x25                             @ 080f545e 2529
    bne LAB_080f54c8                         @ 080f5460 32d1
    ldrb r0,[r4,#0x1]                        @ 080f5462 6078
    cmp r0,#0x64                             @ 080f5464 6428
    bne LAB_080f546e                         @ 080f5466 02d1
    strb r3,[r5,#0x0]                        @ 080f5468 2b70
    adds r4,#0x2    @ 080f546a 0234
    b LAB_080f54b6                           @ 080f546c 23e0
LAB_080f546e:
    subs r0,#0x30    @ 080f546e 3038
    lsls r0,r0,#0x18    @ 080f5470 0006
    lsrs r0,r0,#0x18    @ 080f5472 000e
    cmp r0,#0x9                              @ 080f5474 0928
    bhi LAB_080f54c8                         @ 080f5476 27d8
    ldrb r0,[r4,#0x2]                        @ 080f5478 a078
    cmp r0,#0x64                             @ 080f547a 6428
    bne LAB_080f54c8                         @ 080f547c 24d1
    adds r0,r2,#0x0    @ 080f547e 101c
    movs r6,#0x0    @ 080f5480 0026
    ldrb r7,[r4,#0x1]                        @ 080f5482 6778
    adds r4,#0x3    @ 080f5484 0334
    cmp r2,#0x0                              @ 080f5486 002a
    ble LAB_080f549e                         @ 080f5488 09dd
LAB_080f548a:
    movs r1,#0xa    @ 080f548a 0a21
    str r2,[sp,#0x0]                         @ 080f548c 0092
    str r3,[sp,#0x4]                         @ 080f548e 0193
    bl __divsi3                              @ 080f5490 19f0b8f8
    adds r6,#0x1    @ 080f5494 0136
    ldr r2,[sp,#0x0]                         @ 080f5496 009a
    ldr r3,[sp,#0x4]                         @ 080f5498 019b
    cmp r0,#0x0                              @ 080f549a 0028
    bgt LAB_080f548a                         @ 080f549c f5dc
LAB_080f549e:
    adds r0,r7,#0x0    @ 080f549e 381c
    subs r0,#0x30    @ 080f54a0 3038
    cmp r6,r0                                @ 080f54a2 8642
    bge LAB_080f54b4                         @ 080f54a4 06da
    movs r1,#0x20    @ 080f54a6 2021
    subs r6,r0,r6    @ 080f54a8 861b
LAB_080f54aa:
    strb r1,[r5,#0x0]                        @ 080f54aa 2970
    adds r5,#0x1    @ 080f54ac 0135
    subs r6,#0x1    @ 080f54ae 013e
    cmp r6,#0x0                              @ 080f54b0 002e
    bne LAB_080f54aa                         @ 080f54b2 fad1
LAB_080f54b4:
    strb r3,[r5,#0x0]                        @ 080f54b4 2b70
LAB_080f54b6:
    adds r0,r5,#0x0    @ 080f54b6 281c
    adds r1,r2,#0x0    @ 080f54b8 111c
    bl format_decimal_byte_to_buf            @ 080f54ba fff719fe
    adds r0,r5,#0x0    @ 080f54be 281c
    adds r1,r4,#0x0    @ 080f54c0 211c
    bl append_text_to_buf_end                @ 080f54c2 fff7d3fd
    b LAB_080f54d8                           @ 080f54c6 07e0
LAB_080f54c8:
    strb r1,[r5,#0x0]                        @ 080f54c8 2970
    adds r4,#0x1    @ 080f54ca 0134
    adds r5,#0x1    @ 080f54cc 0135
    ldrb r0,[r4,#0x0]                        @ 080f54ce 2078
    cmp r0,#0x0                              @ 080f54d0 0028
    bne LAB_080f53fc                         @ 080f54d2 93d1
LAB_080f54d4:
    movs r0,#0x0    @ 080f54d4 0020
    strb r0,[r5,#0x0]                        @ 080f54d6 2870
LAB_080f54d8:
    add sp,#0x8                              @ 080f54d8 02b0
    pop {r4,r5,r6,r7}                        @ 080f54da f0bc
    pop {r0}                                 @ 080f54dc 01bc
    bx r0                                    @ 080f54de 0047

@ 从 r0 指向的字节序列起始处向后扫描, 统计非零字节个数 (即 C strlen 语义), 结果以 r0 返回. 常量 r2 从 0 自增, r1 指针逐字节步进, 遇到 0x00 停止. indeg=22 (高 indeg util), 被 draw_decimal_with_offset 等字符串处理函数调用, 用于在渲染前获取字符串/字素序列的字节长度.
count_bytes_until_null:
    adds r1,r0,#0x0    @ 080f54e0 011c
    movs r2,#0x0    @ 080f54e2 0022
    b LAB_080f54ea                           @ 080f54e4 01e0
LAB_080f54e6:
    adds r2,#0x1    @ 080f54e6 0132
    adds r1,#0x1    @ 080f54e8 0131
LAB_080f54ea:
    ldrb r0,[r1,#0x0]                        @ 080f54ea 0878
    cmp r0,#0x0                              @ 080f54ec 0028
    bne LAB_080f54e6                         @ 080f54ee fad1
    adds r0,r2,#0x0    @ 080f54f0 101c
    bx lr                                    @ 080f54f2 7047

@ Traverses a game string (r0) counting renderable glyph units (r2 counter). For each byte:
@ if control prefix 0x40, checks next byte: if in 0x30..0x39 (ASCII digits), pointer advances
@ 2 bytes but r2 increments by 1; if 0x40, skips 1 byte; otherwise skips 1 byte. Non-0x40
@ bytes: skip 1 byte, r2++. Terminates on 0x00. Returns r0=r2 (glyph unit count).
@ Called by draw_card_name_label_to_sprite_vram to compute centering position
@ (0x78 - count*3 = x_offset).
@ 
@ Constants:
@ - 0x40 = game string control prefix byte (escape prefix)
@ - 0x30..0x39 = ASCII '0'..'9' digit range (2-byte skip when digit follows control byte)
count_rendered_glyph_units:
    adds r1,r0,#0x0    @ 080f54f4 011c
    movs r2,#0x0    @ 080f54f6 0022
    b LAB_080f551a                           @ 080f54f8 0fe0
LAB_080f54fa:
    ldrb r0,[r1,#0x0]                        @ 080f54fa 0878
    cmp r0,#0x40                             @ 080f54fc 4028
    bne LAB_080f5516                         @ 080f54fe 0ad1
    ldrb r0,[r1,#0x1]                        @ 080f5500 4878
    cmp r0,#0x30                             @ 080f5502 3028
    blt LAB_080f5516                         @ 080f5504 07db
    cmp r0,#0x39                             @ 080f5506 3928
    ble LAB_080f5510                         @ 080f5508 02dd
    cmp r0,#0x40                             @ 080f550a 4028
    beq LAB_080f5514                         @ 080f550c 02d0
    b LAB_080f5516                           @ 080f550e 02e0
LAB_080f5510:
    adds r1,#0x2    @ 080f5510 0231
    b LAB_080f5516                           @ 080f5512 00e0
LAB_080f5514:
    adds r1,#0x1    @ 080f5514 0131
LAB_080f5516:
    adds r2,#0x1    @ 080f5516 0132
    adds r1,#0x1    @ 080f5518 0131
LAB_080f551a:
    ldrb r0,[r1,#0x0]                        @ 080f551a 0878
    cmp r0,#0x0                              @ 080f551c 0028
    bne LAB_080f54fa                         @ 080f551e ecd1
    adds r0,r2,#0x0    @ 080f5520 101c
    bx lr                                    @ 080f5522 7047
    ROM_INCBIN 0xf5524, 0x34

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Located after count_rendered_glyph_units (0x080f5522).
@ Forms a numeric quantization utility sibling cluster with compute_half_ceil (0x080f5570)
@ and compute_half_floor (0x080f5588).
@ 
@ Rounds r0 up to the nearest multiple of 10.
@ Formula: (r0 + 5) / 10 * 10
@ The +5 bias maps:  x in [0..4] -> 0,  x in [5..14] -> 10, etc.
@ Typical use: quantizing pixel coordinates or character widths to 10-pixel tile units.
@ 
@ r0 = s32 input_value (pixel coordinate or character width)
@ Returns: r0 = round_nearest_10(input_value) (exit via pop{r1};bx r1)
@ 
@ Constants:
@   DECADE_BIAS = 0x05       (bias for round-to-nearest-10)
@   DIVISOR = 0x0a           (divide by 10)
@   MULTIPLIER_SHIFT: q*5 = q<<2+q, then lsls #1 -> q*10
@ 
@ Side effects: none
round_up_to_decade:
    push {lr}                                @ 080f5558 00b5
    adds r0,#0x5    @ 080f555a 0530
    movs r1,#0xa    @ 080f555c 0a21
    bl __divsi3                              @ 080f555e 19f051f8
    adds r1,r0,#0x0    @ 080f5562 011c
    lsls r0,r1,#0x2    @ 080f5564 8800
    adds r0,r0,r1    @ 080f5566 4018
    lsls r0,r0,#0x1    @ 080f5568 4000
    pop {r1}                                 @ 080f556a 02bc
    bx r1                                    @ 080f556c 0847
    .zero  0x2

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Forms a numeric quantization utility sibling cluster with round_up_to_decade (0x080f5558)
@ and compute_half_floor (0x080f5588).
@ 
@ Computes ceil(r0 / 2): ceiling division by 2.
@ Formula: (r0*5 + 5) / 10 = ceil(r0/2)
@ Examples: ceil(1/2)=1, ceil(2/2)=1, ceil(3/2)=2, ceil(4/2)=2
@ Typical use: computing the upper half tile count in dual-layer rendering.
@ 
@ r0 = s32 input_value (character width or pixel value)
@ Returns: r0 = ceil(input_value / 2) (exit via pop{r1};bx r1)
@ 
@ Constants:
@   DIVISOR = 0x0a     (divide by 10, equivalent to /2 via *5/10)
@   HALF_BIAS = 0x05   (bias for ceiling rounding)
@ 
@ Side effects: none
compute_half_ceil:
    push {lr}                                @ 080f5570 00b5
    adds r1,r0,#0x0    @ 080f5572 011c
    lsls r0,r1,#0x2    @ 080f5574 8800
    adds r0,r0,r1    @ 080f5576 4018
    adds r1,r0,#0x5    @ 080f5578 411d
    adds r0,r1,#0x0    @ 080f557a 081c
    movs r1,#0xa    @ 080f557c 0a21
    bl __divsi3                              @ 080f557e 19f041f8
    pop {r1}                                 @ 080f5582 02bc
    bx r1                                    @ 080f5584 0847
    .zero  0x2

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Forms a numeric quantization utility sibling cluster with round_up_to_decade (0x080f5558)
@ and compute_half_ceil (0x080f5570).
@ 
@ Computes floor(r0 / 2): floor division by 2.
@ Formula: (r0*5 + 4) / 10 = floor(r0/2)
@ Examples: floor(1/2)=0, floor(2/2)=1, floor(3/2)=1, floor(4/2)=2
@ Differs from compute_half_ceil only in bias (4 vs 5).
@ Typical use: computing the lower half tile count in dual-layer rendering,
@ paired with compute_half_ceil for high/low tile split.
@ 
@ r0 = s32 input_value (character width or pixel value)
@ Returns: r0 = floor(input_value / 2) (exit via pop{r1};bx r1)
@ 
@ Constants:
@   DIVISOR = 0x0a      (divide by 10, equivalent to /2 via *5/10)
@   FLOOR_BIAS = 0x04   (bias for floor rounding; vs ceil bias = 5)
@ 
@ Side effects: none
compute_half_floor:
    push {lr}                                @ 080f5588 00b5
    adds r1,r0,#0x0    @ 080f558a 011c
    lsls r0,r1,#0x2    @ 080f558c 8800
    adds r0,r0,r1    @ 080f558e 4018
    adds r1,r0,#0x4    @ 080f5590 011d
    adds r0,r1,#0x0    @ 080f5592 081c
    movs r1,#0xa    @ 080f5594 0a21
    bl __divsi3                              @ 080f5596 19f035f8
    pop {r1}                                 @ 080f559a 02bc
    bx r1                                    @ 080f559c 0847
    ROM_INCBIN 0xf559e, 0x36

@ Disables the active blend step. AND0xc0 clears gFrameCounter byte bits0..5 while preserving bits6/7, writes zero to BLDCNT and BLDY, and returns void. Called by play_vija_scene_with_sprite_intro, play_three_sprite_banner_blend, and other blend state machines during teardown.
disable_blend_and_clear_step:
    ldr r1, PTR_gPrng_080f55f4               @ 080f55d4 0749
    movs r0,#0x80    @ 080f55d6 8020
    lsls r0,r0,#0x2    @ 080f55d8 8000
    adds r1,r1,r0    @ 080f55da 0918
    movs r0,#0x40    @ 080f55dc 4020
    rsbs r0,r0,#0    @ 080f55de 4042
    ldrb r2,[r1,#0x0]                        @ 080f55e0 0a78
    ands r0,r2    @ 080f55e2 1040
    strb r0,[r1,#0x0]                        @ 080f55e4 0870
    ldr r0, PTR_BLDCNT_080f55f8              @ 080f55e6 0448
    movs r1,#0x0    @ 080f55e8 0021
    strh r1,[r0,#0x0]                        @ 080f55ea 0180
    adds r0,#0x4    @ 080f55ec 0430
    strh r1,[r0,#0x0]                        @ 080f55ee 0180
    bx lr                                    @ 080f55f0 7047
    .zero  0x2
PTR_gPrng_080f55f4:
    .word  gPrng                          @ 080f55f4 40000003
PTR_BLDCNT_080f55f8:
    .word  BLDCNT                         @ 080f55f8 50000004

@ Decrease the low-six-bit blend step at gPrng+0x200 by r0, flooring at0 and preserving bits6/7. If the result is0, call disable_blend_and_clear_step and return1. Otherwise write the step to BLDY, write u16(r1) to BLDCNT, and return0. The negative0x40 immediate is a mask; it is not installed as a new step.
clamp_blend_counter_to_target:
    push {r4,r5,r6,r7,lr}                    @ 080f55fc f0b5
    adds r5,r0,#0x0    @ 080f55fe 051c
    lsls r1,r1,#0x10    @ 080f5600 0904
    lsrs r7,r1,#0x10    @ 080f5602 0f0c
    ldr r1, PTR_gPrng_080f562c               @ 080f5604 0949
    movs r0,#0x80    @ 080f5606 8020
    lsls r0,r0,#0x2    @ 080f5608 8000
    adds r4,r1,r0    @ 080f560a 0c18
    ldrb r2,[r4,#0x0]                        @ 080f560c 2278
    lsls r3,r2,#0x1a    @ 080f560e 9306
    lsrs r0,r3,#0x1a    @ 080f5610 980e
    adds r6,r1,#0x0    @ 080f5612 0e1c
    cmp r0,r5                                @ 080f5614 a842
    ble LAB_080f5630                         @ 080f5616 0bdd
    subs r0,r0,r5    @ 080f5618 401b
    movs r1,#0x3f    @ 080f561a 3f21
    ands r0,r1    @ 080f561c 0840
    movs r1,#0x40    @ 080f561e 4021
    rsbs r1,r1,#0    @ 080f5620 4942
    ands r1,r2    @ 080f5622 1140
    orrs r1,r0    @ 080f5624 0143
    strb r1,[r4,#0x0]                        @ 080f5626 2170
    b LAB_080f5638                           @ 080f5628 06e0
    .zero  0x2
PTR_gPrng_080f562c:
    .word  gPrng                          @ 080f562c 40000003
LAB_080f5630:
    movs r0,#0x40    @ 080f5630 4020
    rsbs r0,r0,#0    @ 080f5632 4042
    ands r0,r2    @ 080f5634 1040
    strb r0,[r4,#0x0]                        @ 080f5636 2070
LAB_080f5638:
    movs r1,#0x80    @ 080f5638 8021
    lsls r1,r1,#0x2    @ 080f563a 8900
    adds r0,r6,r1    @ 080f563c 7018
    ldrb r1,[r0,#0x0]                        @ 080f563e 0178
    movs r0,#0x3f    @ 080f5640 3f20
    ands r0,r1    @ 080f5642 0840
    cmp r0,#0x0                              @ 080f5644 0028
    bne LAB_080f5650                         @ 080f5646 03d1
    bl disable_blend_and_clear_step          @ 080f5648 fff7c4ff
    movs r0,#0x1    @ 080f564c 0120
    b LAB_080f565e                           @ 080f564e 06e0
LAB_080f5650:
    ldr r0, PTR_BLDY_080f5664                @ 080f5650 0448
    lsls r1,r1,#0x1a    @ 080f5652 8906
    lsrs r1,r1,#0x1a    @ 080f5654 890e
    strh r1,[r0,#0x0]                        @ 080f5656 0180
    subs r0,#0x4    @ 080f5658 0438
    strh r7,[r0,#0x0]                        @ 080f565a 0780
    movs r0,#0x0    @ 080f565c 0020
LAB_080f565e:
    pop {r4,r5,r6,r7}                        @ 080f565e f0bc
    pop {r1}                                 @ 080f5660 02bc
    bx r1                                    @ 080f5662 0847
PTR_BLDY_080f5664:
    .word  BLDY                           @ 080f5664 54000004

@ Write u16(r1) to BLDCNT. If the low-six-bit step at gPrng+0x200 is<=0x1e, replace it with(step+r0)&0x3f, then clamp that result to0x1f while preserving bits6/7. Write the resulting low-six-bit value to BLDY. Return1 when it exceeds0x1e, else0. Used by the two card-display reveal effects.
tick_blend_step_with_bldcnt:
    push {r4,r5,r6,lr}                       @ 080f5668 70b5
    adds r5,r0,#0x0    @ 080f566a 051c
    lsls r1,r1,#0x10    @ 080f566c 0904
    lsrs r1,r1,#0x10    @ 080f566e 090c
    ldr r0, PTR_BLDCNT_080f56c8              @ 080f5670 1548
    strh r1,[r0,#0x0]                        @ 080f5672 0180
    ldr r1, PTR_gPrng_080f56cc               @ 080f5674 1549
    movs r0,#0x80    @ 080f5676 8020
    lsls r0,r0,#0x2    @ 080f5678 8000
    adds r4,r1,r0    @ 080f567a 0c18
    ldrb r3,[r4,#0x0]                        @ 080f567c 2378
    lsls r2,r3,#0x1a    @ 080f567e 9a06
    lsrs r0,r2,#0x1a    @ 080f5680 900e
    adds r6,r1,#0x0    @ 080f5682 0e1c
    cmp r0,#0x1e                             @ 080f5684 1e28
    bhi LAB_080f56ac                         @ 080f5686 11d8
    adds r1,r0,#0x0    @ 080f5688 011c
    adds r1,r1,r5    @ 080f568a 4919
    movs r0,#0x3f    @ 080f568c 3f20
    ands r1,r0    @ 080f568e 0140
    movs r5,#0x40    @ 080f5690 4025
    rsbs r5,r5,#0    @ 080f5692 6d42
    adds r2,r5,#0x0    @ 080f5694 2a1c
    ands r2,r3    @ 080f5696 1a40
    orrs r2,r1    @ 080f5698 0a43
    strb r2,[r4,#0x0]                        @ 080f569a 2270
    lsls r0,r2,#0x1a    @ 080f569c 9006
    lsrs r0,r0,#0x1a    @ 080f569e 800e
    cmp r0,#0x1f                             @ 080f56a0 1f28
    bls LAB_080f56ac                         @ 080f56a2 03d9
    ands r2,r5    @ 080f56a4 2a40
    movs r0,#0x1f    @ 080f56a6 1f20
    orrs r2,r0    @ 080f56a8 0243
    strb r2,[r4,#0x0]                        @ 080f56aa 2270
LAB_080f56ac:
    ldr r2, PTR_BLDY_080f56d0                @ 080f56ac 084a
    movs r1,#0x80    @ 080f56ae 8021
    lsls r1,r1,#0x2    @ 080f56b0 8900
    adds r0,r6,r1    @ 080f56b2 7018
    ldrb r0,[r0,#0x0]                        @ 080f56b4 0078
    lsls r0,r0,#0x1a    @ 080f56b6 8006
    lsrs r1,r0,#0x1a    @ 080f56b8 810e
    strh r1,[r2,#0x0]                        @ 080f56ba 1180
    adds r0,r1,#0x0    @ 080f56bc 081c
    cmp r0,#0x1e                             @ 080f56be 1e28
    bls LAB_080f56d4                         @ 080f56c0 08d9
    movs r0,#0x1    @ 080f56c2 0120
    b LAB_080f56d6                           @ 080f56c4 07e0
    .zero  0x2
PTR_BLDCNT_080f56c8:
    .word  BLDCNT                         @ 080f56c8 50000004
PTR_gPrng_080f56cc:
    .word  gPrng                          @ 080f56cc 40000003
PTR_BLDY_080f56d0:
    .word  BLDY                           @ 080f56d0 54000004
LAB_080f56d4:
    movs r0,#0x0    @ 080f56d4 0020
LAB_080f56d6:
    pop {r4,r5,r6}                           @ 080f56d6 70bc
    pop {r1}                                 @ 080f56d8 02bc
    bx r1                                    @ 080f56da 0847

@ Sister to clamp_blend_counter_to_target (0x080f55fc); writes BLDALPHA instead of BLDY. Compares current 6-bit blend step (gPrng+0x200 bits[5:0]) with target (r0): if step > target, subtracts target from step, masks with 0x3f, writes back, then writes BLDALPHA (EVA = 0x1f - step, EVB = step combined as halfword) and BLDCNT (r1); returns 0. If step <= target, clears bit6 (blend_active flag), calls disable_blend_and_clear_step (0x080f55d4), returns 1. indeg=0 (no static bl callers; dead-code or runtime-ptr).
@ 
@ Params: r0=u8 target target step value [0..0x3f], r1=u16 bldcnt BLDCNT control word to write. Returns r0=u8 1=blend reached/disabled, 0=still advancing (pop{r1};bx r1 Sub-case E).
@ 
@ Side effects:
@ [gPrng+0x200] byte: bits[5:0] (step) and bit6 (active flag) updated
@ [BLDALPHA] (0x04000052): (EVA<<8|EVB) halfword written (conditional)
@ [BLDCNT] (0x04000050): r1 control word written (conditional)
@ 
@ Constants:
@ BLEND_STEP_FIELD = gPrng+0x200 (bits[5:0]=step, bit6=active)
@ STEP_MASK = 0x3f (6-bit step mask)
@ ACTIVE_FLAG = 0x40 (bit6 = blend_active)
@ BLDALPHA = 0x04000052
@ BLDCNT = 0x04000050
clamp_blend_counter_with_bldalpha:
    push {r4,r5,r6,r7,lr}                    @ 080f56dc f0b5
    adds r5,r0,#0x0    @ 080f56de 051c
    lsls r1,r1,#0x10    @ 080f56e0 0904
    lsrs r7,r1,#0x10    @ 080f56e2 0f0c
    ldr r1, PTR_gPrng_080f570c               @ 080f56e4 0949
    movs r0,#0x80    @ 080f56e6 8020
    lsls r0,r0,#0x2    @ 080f56e8 8000
    adds r4,r1,r0    @ 080f56ea 0c18
    ldrb r2,[r4,#0x0]                        @ 080f56ec 2278
    lsls r3,r2,#0x1a    @ 080f56ee 9306
    lsrs r0,r3,#0x1a    @ 080f56f0 980e
    adds r6,r1,#0x0    @ 080f56f2 0e1c
    cmp r0,r5                                @ 080f56f4 a842
    ble LAB_080f5710                         @ 080f56f6 0bdd
    subs r0,r0,r5    @ 080f56f8 401b
    movs r1,#0x3f    @ 080f56fa 3f21
    ands r0,r1    @ 080f56fc 0840
    movs r1,#0x40    @ 080f56fe 4021
    rsbs r1,r1,#0    @ 080f5700 4942
    ands r1,r2    @ 080f5702 1140
    orrs r1,r0    @ 080f5704 0143
    strb r1,[r4,#0x0]                        @ 080f5706 2170
    b LAB_080f5718                           @ 080f5708 06e0
    .zero  0x2
PTR_gPrng_080f570c:
    .word  gPrng                          @ 080f570c 40000003
LAB_080f5710:
    movs r0,#0x40    @ 080f5710 4020
    rsbs r0,r0,#0    @ 080f5712 4042
    ands r0,r2    @ 080f5714 1040
    strb r0,[r4,#0x0]                        @ 080f5716 2070
LAB_080f5718:
    movs r1,#0x80    @ 080f5718 8021
    lsls r1,r1,#0x2    @ 080f571a 8900
    adds r0,r6,r1    @ 080f571c 7018
    ldrb r1,[r0,#0x0]                        @ 080f571e 0178
    movs r0,#0x3f    @ 080f5720 3f20
    ands r0,r1    @ 080f5722 0840
    cmp r0,#0x0                              @ 080f5724 0028
    bne LAB_080f5730                         @ 080f5726 03d1
    bl disable_blend_and_clear_step          @ 080f5728 fff754ff
    movs r0,#0x1    @ 080f572c 0120
    b LAB_080f5748                           @ 080f572e 0be0
LAB_080f5730:
    ldr r3, PTR_BLDALPHA_080f5750            @ 080f5730 074b
    lsls r1,r1,#0x1a    @ 080f5732 8906
    lsrs r2,r1,#0x1a    @ 080f5734 8a0e
    adds r1,r2,#0x0    @ 080f5736 111c
    movs r0,#0x1f    @ 080f5738 1f20
    subs r0,r0,r1    @ 080f573a 401a
    lsls r0,r0,#0x8    @ 080f573c 0002
    adds r2,r2,r0    @ 080f573e 1218
    strh r2,[r3,#0x0]                        @ 080f5740 1a80
    ldr r0, PTR_BLDCNT_080f5754              @ 080f5742 0448
    strh r7,[r0,#0x0]                        @ 080f5744 0780
    movs r0,#0x0    @ 080f5746 0020
LAB_080f5748:
    pop {r4,r5,r6,r7}                        @ 080f5748 f0bc
    pop {r1}                                 @ 080f574a 02bc
    bx r1                                    @ 080f574c 0847
    .zero  0x2
PTR_BLDALPHA_080f5750:
    .word  BLDALPHA                       @ 080f5750 52000004
PTR_BLDCNT_080f5754:
    .word  BLDCNT                         @ 080f5754 50000004

@ Sister to tick_blend_step_with_bldcnt (0x080f5668); writes BLDALPHA instead of BLDY. First writes BLDCNT (r1) immediately. Then adds delta (r0) to gPrng+0x200 bits[5:0] step, masks with 0x3f; if step > 0x1f clamps to 0x1f; writes back. Writes BLDALPHA: EVA = (0x1f - step), EVB = step (packed as halfword: EVA bits[5:0] OR EVB bits[12:8]). Returns 1 if step reached 0x1f (complete), 0 otherwise. indeg=0 (no static bl callers; dead-code or runtime-ptr).
@ 
@ Params: r0=u8 delta per-frame step increment [1..0x1e], r1=u16 bldcnt BLDCNT control word to write. Returns r0=u8 1=step reached 0x1f (done), 0=still advancing (pop{r1};bx r1 Sub-case E).
@ 
@ Side effects:
@ [BLDCNT] (0x04000050): r1 control word written
@ [gPrng+0x200] byte: step incremented and clamped
@ [BLDALPHA] (0x04000052): EVA/EVB halfword written
@ 
@ Constants:
@ BLEND_STEP_FIELD = gPrng+0x200 (bits[5:0]=step, bit6=active)
@ STEP_MASK = 0x3f (6-bit step mask)
@ MAX_STEP = 0x1e (threshold for returning complete)
@ CAP_STEP = 0x1f (clamp upper bound)
@ BLDALPHA = 0x04000052
@ BLDCNT = 0x04000050
tick_blend_step_with_bldalpha:
    push {r4,r5,r6,lr}                       @ 080f5758 70b5
    adds r5,r0,#0x0    @ 080f575a 051c
    lsls r1,r1,#0x10    @ 080f575c 0904
    lsrs r1,r1,#0x10    @ 080f575e 090c
    ldr r0, PTR_BLDCNT_080f57bc              @ 080f5760 1648
    strh r1,[r0,#0x0]                        @ 080f5762 0180
    ldr r1, PTR_gPrng_080f57c0               @ 080f5764 1649
    movs r0,#0x80    @ 080f5766 8020
    lsls r0,r0,#0x2    @ 080f5768 8000
    adds r4,r1,r0    @ 080f576a 0c18
    ldrb r3,[r4,#0x0]                        @ 080f576c 2378
    lsls r2,r3,#0x1a    @ 080f576e 9a06
    lsrs r0,r2,#0x1a    @ 080f5770 900e
    adds r6,r1,#0x0    @ 080f5772 0e1c
    cmp r0,#0x1e                             @ 080f5774 1e28
    bhi LAB_080f579c                         @ 080f5776 11d8
    adds r1,r0,#0x0    @ 080f5778 011c
    adds r1,r1,r5    @ 080f577a 4919
    movs r0,#0x3f    @ 080f577c 3f20
    ands r1,r0    @ 080f577e 0140
    movs r5,#0x40    @ 080f5780 4025
    rsbs r5,r5,#0    @ 080f5782 6d42
    adds r2,r5,#0x0    @ 080f5784 2a1c
    ands r2,r3    @ 080f5786 1a40
    orrs r2,r1    @ 080f5788 0a43
    strb r2,[r4,#0x0]                        @ 080f578a 2270
    lsls r0,r2,#0x1a    @ 080f578c 9006
    lsrs r0,r0,#0x1a    @ 080f578e 800e
    cmp r0,#0x1f                             @ 080f5790 1f28
    bls LAB_080f579c                         @ 080f5792 03d9
    ands r2,r5    @ 080f5794 2a40
    movs r0,#0x1f    @ 080f5796 1f20
    orrs r2,r0    @ 080f5798 0243
    strb r2,[r4,#0x0]                        @ 080f579a 2270
LAB_080f579c:
    ldr r3, PTR_BLDALPHA_080f57c4            @ 080f579c 094b
    movs r1,#0x80    @ 080f579e 8021
    lsls r1,r1,#0x2    @ 080f57a0 8900
    adds r0,r6,r1    @ 080f57a2 7018
    ldrb r0,[r0,#0x0]                        @ 080f57a4 0078
    lsls r2,r0,#0x1a    @ 080f57a6 8206
    lsrs r0,r2,#0x12    @ 080f57a8 900c
    adds r0,#0x1f    @ 080f57aa 1f30
    lsrs r1,r2,#0x1a    @ 080f57ac 910e
    subs r0,r0,r1    @ 080f57ae 401a
    strh r0,[r3,#0x0]                        @ 080f57b0 1880
    adds r2,r1,#0x0    @ 080f57b2 0a1c
    cmp r2,#0x1e                             @ 080f57b4 1e2a
    bls LAB_080f57c8                         @ 080f57b6 07d9
    movs r0,#0x1    @ 080f57b8 0120
    b LAB_080f57ca                           @ 080f57ba 06e0
PTR_BLDCNT_080f57bc:
    .word  BLDCNT                         @ 080f57bc 50000004
PTR_gPrng_080f57c0:
    .word  gPrng                          @ 080f57c0 40000003
PTR_BLDALPHA_080f57c4:
    .word  BLDALPHA                       @ 080f57c4 52000004
LAB_080f57c8:
    movs r0,#0x0    @ 080f57c8 0020
LAB_080f57ca:
    pop {r4,r5,r6}                           @ 080f57ca 70bc
    pop {r1}                                 @ 080f57cc 02bc
    bx r1                                    @ 080f57ce 0847

@ apply_blend_fadeout_flat: no args. Reads gPrng+0x200 (0x03000240, gFrameCounter byte), clears bit6 (blend_active), sets bits[4:0]=0x1f (BLDY_MAX), writes back. Then sets BLDCNT (0x04000050)=0x3fff (all BG layers as blend source), BLDY (0x04000054)=0x1f (max fade-out). Immediately forces screen to maximum dark blend with no transition. Called by 10+ duel_field/pack/display/palette scene init or clear-screen callers.
apply_blend_fadeout_flat:
    ldr r2, PTR_gPrng_080f57f8               @ 080f57d0 094a
    movs r0,#0x80    @ 080f57d2 8020
    lsls r0,r0,#0x2    @ 080f57d4 8000
    adds r2,r2,r0    @ 080f57d6 1218
    movs r0,#0x40    @ 080f57d8 4020
    rsbs r0,r0,#0    @ 080f57da 4042
    ldrb r1,[r2,#0x0]                        @ 080f57dc 1178
    ands r0,r1    @ 080f57de 0840
    movs r1,#0x1f    @ 080f57e0 1f21
    orrs r0,r1    @ 080f57e2 0843
    strb r0,[r2,#0x0]                        @ 080f57e4 1070
    ldr r2, PTR_BLDCNT_080f57fc              @ 080f57e6 054a
    ldr r3, DAT_080f5800                     @ 080f57e8 054b
    adds r1,r3,#0x0    @ 080f57ea 191c
    strh r1,[r2,#0x0]                        @ 080f57ec 1180
    ldr r1, PTR_BLDY_080f5804                @ 080f57ee 0549
    lsls r0,r0,#0x1a    @ 080f57f0 8006
    lsrs r0,r0,#0x1a    @ 080f57f2 800e
    strh r0,[r1,#0x0]                        @ 080f57f4 0880
    bx lr                                    @ 080f57f6 7047
PTR_gPrng_080f57f8:
    .word  gPrng                          @ 080f57f8 40000003
PTR_BLDCNT_080f57fc:
    .word  BLDCNT                         @ 080f57fc 50000004
DAT_080f5800:
    .word  0x00003fff                     @ 080f5800 ff3f0000
PTR_BLDY_080f5804:
    .word  BLDY                           @ 080f5804 54000004

@ Called by FUN_080fb6c0 (pack/duel scene init sequence) after
@ store_ewram_ctx_ptr_and_clear_mode_flags, to initialize blend rendering state
@ at the fade-in start point.
@ 
@ No input parameters.
@ Returns: void (bx lr)
@ 
@ Clears gPrng+0x200 (gFrameCounter byte) bit6 (blend_active flag) and sets
@ bits[4:0] to 0x1f (BLDY_MAX, maximum opacity masking).
@ Writes BLDCNT=0x3fbf (all BG layers and Backdrop participate in blend,
@ bit6=OBJ excluded) and BLDY=bits[4:0] (read back gFrameCounter bits[5:0]).
@ Sibling of apply_blend_fadeout_flat (0x080f57d0): that function uses
@ BLDCNT=0x3fff+BLDY=0x1f for forced full masking; this function sets
@ BLDCNT=0x3fbf+BLDY=max to initialize the fade-in start point.
@ 
@ Constants:
@   EWRAM_BLEND_CTX = gPrng + 0x200 = 0x03000240  (gFrameCounter byte)
@   BLEND_ACTIVE_BIT = 0x40    (bit6, AND ~0x40 to clear)
@   BLDY_INIT = 0x1f           (bits[4:0] OR-set, initial max masking)
@   BLDCNT_VAL = 0x3fbf        (all BG/BD in blend, OBJ bit6 excluded)
@   BLDY_REG = 0x04000054      (GBA BLDY register)
@   BLDCNT = 0x04000050        (GBA BLDCNT register)
@ 
@ Side effects:
@   [gPrng+0x200] byte := (&~0x40) | 0x1f (clear bit6, set bits[4:0]=0x1f)
@   [BLDCNT (0x04000050)] halfword := 0x3fbf
@   [BLDY (0x04000054)] halfword := gPrng+0x200 bits[5:0] (= 0x1f)
init_blend_fadein_state:
    ldr r2, DWORD_080f5830                   @ 080f5808 094a
    movs r0,#0x80    @ 080f580a 8020
    lsls r0,r0,#0x2    @ 080f580c 8000
    adds r2,r2,r0    @ 080f580e 1218
    movs r0,#0x40    @ 080f5810 4020
    rsbs r0,r0,#0    @ 080f5812 4042
    ldrb r1,[r2,#0x0]                        @ 080f5814 1178
    ands r0,r1    @ 080f5816 0840
    movs r1,#0x1f    @ 080f5818 1f21
    orrs r0,r1    @ 080f581a 0843
    strb r0,[r2,#0x0]                        @ 080f581c 1070
    ldr r2, DWORD_080f5834                   @ 080f581e 054a
    ldr r3, DWORD_080f5838                   @ 080f5820 054b
    adds r1,r3,#0x0    @ 080f5822 191c
    strh r1,[r2,#0x0]                        @ 080f5824 1180
    ldr r1, DWORD_080f583c                   @ 080f5826 0549
    lsls r0,r0,#0x1a    @ 080f5828 8006
    lsrs r0,r0,#0x1a    @ 080f582a 800e
    strh r0,[r1,#0x0]                        @ 080f582c 0880
    bx lr                                    @ 080f582e 7047
DWORD_080f5830:
    .word  gPrng                          @ 080f5830 40000003
DWORD_080f5834:
    .word  BLDCNT                         @ 080f5834 50000004
DWORD_080f5838:
    .word  0x00003fbf                     @ 080f5838 bf3f0000
DWORD_080f583c:
    .word  BLDY                           @ 080f583c 54000004

@ blend+frame_counter 工具族的启动/递增变体 (indeg=21). 先写 BLDCNT (0x04000050) = 0x3fff (bits[13:0] 全置 1: 所有 BG 层作为 blend source 1+2), 然后从 gFrameCounter bits[5:0] 读取当前 blend_step, 将 r0 (target_step) 加上 blend_step, & 0x3f 夹紧, 若结果 <= BLDY_NEAR_MAX=0x1e 则写回; 若 > BLDY_NEAR_MAX 则夹紧到 BLDY_MAX=0x1f. 若新 blend_step 超过 BLDY_NEAR_MAX 返回 1 (达到目标), 否则返回 0 (仍在过渡). 与 tick_blend_step_by_delta 互为反向.
start_blend_fadein_with_target:
    push {r4,r5,r6,lr}                       @ 080f5840 70b5
    adds r5,r0,#0x0    @ 080f5842 051c
    ldr r1, PTR_BLDCNT_080f58a0              @ 080f5844 1649
    ldr r2, DAT_080f58a4                     @ 080f5846 174a
    adds r0,r2,#0x0    @ 080f5848 101c
    strh r0,[r1,#0x0]                        @ 080f584a 0880
    ldr r1, PTR_gPrng_080f58a8               @ 080f584c 1649
    movs r0,#0x80    @ 080f584e 8020
    lsls r0,r0,#0x2    @ 080f5850 8000
    adds r4,r1,r0    @ 080f5852 0c18
    ldrb r3,[r4,#0x0]                        @ 080f5854 2378
    lsls r2,r3,#0x1a    @ 080f5856 9a06
    lsrs r0,r2,#0x1a    @ 080f5858 900e
    adds r6,r1,#0x0    @ 080f585a 0e1c
    cmp r0,#0x1e                             @ 080f585c 1e28
    bhi LAB_080f5884                         @ 080f585e 11d8
    adds r1,r0,#0x0    @ 080f5860 011c
    adds r1,r1,r5    @ 080f5862 4919
    movs r0,#0x3f    @ 080f5864 3f20
    ands r1,r0    @ 080f5866 0140
    movs r5,#0x40    @ 080f5868 4025
    rsbs r5,r5,#0    @ 080f586a 6d42
    adds r2,r5,#0x0    @ 080f586c 2a1c
    ands r2,r3    @ 080f586e 1a40
    orrs r2,r1    @ 080f5870 0a43
    strb r2,[r4,#0x0]                        @ 080f5872 2270
    lsls r0,r2,#0x1a    @ 080f5874 9006
    lsrs r0,r0,#0x1a    @ 080f5876 800e
    cmp r0,#0x1f                             @ 080f5878 1f28
    bls LAB_080f5884                         @ 080f587a 03d9
    ands r2,r5    @ 080f587c 2a40
    movs r0,#0x1f    @ 080f587e 1f20
    orrs r2,r0    @ 080f5880 0243
    strb r2,[r4,#0x0]                        @ 080f5882 2270
LAB_080f5884:
    ldr r2, PTR_BLDY_080f58ac                @ 080f5884 094a
    movs r1,#0x80    @ 080f5886 8021
    lsls r1,r1,#0x2    @ 080f5888 8900
    adds r0,r6,r1    @ 080f588a 7018
    ldrb r0,[r0,#0x0]                        @ 080f588c 0078
    lsls r0,r0,#0x1a    @ 080f588e 8006
    lsrs r1,r0,#0x1a    @ 080f5890 810e
    strh r1,[r2,#0x0]                        @ 080f5892 1180
    adds r0,r1,#0x0    @ 080f5894 081c
    cmp r0,#0x1e                             @ 080f5896 1e28
    bls LAB_080f58b0                         @ 080f5898 0ad9
    movs r0,#0x1    @ 080f589a 0120
    b LAB_080f58b2                           @ 080f589c 09e0
    .zero  0x2
PTR_BLDCNT_080f58a0:
    .word  BLDCNT                         @ 080f58a0 50000004
DAT_080f58a4:
    .word  0x00003fff                     @ 080f58a4 ff3f0000
PTR_gPrng_080f58a8:
    .word  gPrng                          @ 080f58a8 40000003
PTR_BLDY_080f58ac:
    .word  BLDY                           @ 080f58ac 54000004
LAB_080f58b0:
    movs r0,#0x0    @ 080f58b0 0020
LAB_080f58b2:
    pop {r4,r5,r6}                           @ 080f58b2 70bc
    pop {r1}                                 @ 080f58b4 02bc
    bx r1                                    @ 080f58b6 0847

@ blend+frame_counter 工具族的递减变体 (indeg=17). 从 gFrameCounter byte (gPrng+0x200 = 0x03000240) 提取 bits[5:0] (当前 blend_step, 0..63), 减去入参 r0 (delta). 若结果 > 0 则将新 blend_step 写回 gFrameCounter 并将 BLDY (0x04000054) 设为新值; 若 blend_step 递减至 <= 0 则调用 disable_blend_and_clear_step 彻底关闭混合, 返回 1. 返回 0 表示混合仍在进行.
tick_blend_step_by_delta:
    push {r4,r5,r6,lr}                       @ 080f58b8 70b5
    adds r4,r0,#0x0    @ 080f58ba 041c
    ldr r1, PTR_gPrng_080f58e4               @ 080f58bc 0949
    movs r0,#0x80    @ 080f58be 8020
    lsls r0,r0,#0x2    @ 080f58c0 8000
    adds r5,r1,r0    @ 080f58c2 0d18
    ldrb r2,[r5,#0x0]                        @ 080f58c4 2a78
    lsls r3,r2,#0x1a    @ 080f58c6 9306
    lsrs r0,r3,#0x1a    @ 080f58c8 980e
    adds r6,r1,#0x0    @ 080f58ca 0e1c
    cmp r0,r4                                @ 080f58cc a042
    ble LAB_080f58e8                         @ 080f58ce 0bdd
    subs r0,r0,r4    @ 080f58d0 001b
    movs r1,#0x3f    @ 080f58d2 3f21
    ands r0,r1    @ 080f58d4 0840
    movs r1,#0x40    @ 080f58d6 4021
    rsbs r1,r1,#0    @ 080f58d8 4942
    ands r1,r2    @ 080f58da 1140
    orrs r1,r0    @ 080f58dc 0143
    strb r1,[r5,#0x0]                        @ 080f58de 2970
    b LAB_080f58f0                           @ 080f58e0 06e0
    .zero  0x2
PTR_gPrng_080f58e4:
    .word  gPrng                          @ 080f58e4 40000003
LAB_080f58e8:
    movs r0,#0x40    @ 080f58e8 4020
    rsbs r0,r0,#0    @ 080f58ea 4042
    ands r0,r2    @ 080f58ec 1040
    strb r0,[r5,#0x0]                        @ 080f58ee 2870
LAB_080f58f0:
    movs r1,#0x80    @ 080f58f0 8021
    lsls r1,r1,#0x2    @ 080f58f2 8900
    adds r0,r6,r1    @ 080f58f4 7018
    ldrb r2,[r0,#0x0]                        @ 080f58f6 0278
    movs r0,#0x3f    @ 080f58f8 3f20
    ands r0,r2    @ 080f58fa 1040
    cmp r0,#0x0                              @ 080f58fc 0028
    bne LAB_080f5908                         @ 080f58fe 03d1
    bl disable_blend_and_clear_step          @ 080f5900 fff768fe
    movs r0,#0x1    @ 080f5904 0120
    b LAB_080f591a                           @ 080f5906 08e0
LAB_080f5908:
    ldr r1, PTR_BLDY_080f5920                @ 080f5908 0549
    lsls r0,r2,#0x1a    @ 080f590a 9006
    lsrs r0,r0,#0x1a    @ 080f590c 800e
    strh r0,[r1,#0x0]                        @ 080f590e 0880
    subs r1,#0x4    @ 080f5910 0439
    ldr r2, DAT_080f5924                     @ 080f5912 044a
    adds r0,r2,#0x0    @ 080f5914 101c
    strh r0,[r1,#0x0]                        @ 080f5916 0880
    movs r0,#0x0    @ 080f5918 0020
LAB_080f591a:
    pop {r4,r5,r6}                           @ 080f591a 70bc
    pop {r1}                                 @ 080f591c 02bc
    bx r1                                    @ 080f591e 0847
PTR_BLDY_080f5920:
    .word  BLDY                           @ 080f5920 54000004
DAT_080f5924:
    .word  0x00003fff                     @ 080f5924 ff3f0000

@ 启动 alpha 混合淡入/淡出序列并推进一步. r0 = delta (带符号偏移量, 每帧步进值). 函数入口: 写入 BLDCNT = 0x3fbf (所有层参与 B 混合模式), 设置混合效果启动条件. 读取 gPrng+0x200 处的 blend_step 字节 (6-bit 字段 [5:0]), 将 (step + r0) & 0x3f 写回该字节. 若新 step 超过 0x1e (30), 则截断到 0x1f (31, 最大值). 同时将 gPrng+0x200 处的 6-bit step 值写入 BLDY (0x04000054) 作为 EVY 系数. 返回 1 = 序列已完成 (step >= 0x1f), 0 = 序列进行中. 与 advance_blend_evy_step (0x080f59a0) 为同 caller 兄弟对: 前者负责设置 BLDCNT 并启动, 后者负责单独推进 step 不写 BLDCNT. Constants: BLDCNT (0x04000050): blend control register; DAT_080f598c = 0x3fbf: BLDCNT 初始化值 (所有 BG + OBJ 均参与 B-blend); BLDY (0x04000054): blend Y coefficient (EVY); gPrng+0x200: blend_step 字节 (6-bit [5:0] = EVY 值); 0x1e (30): 完成阈值; 0x1f (31): 截断上界; 0x3f: 6-bit 掩码.
start_blend_fade_with_evy:
    push {r4,r5,r6,lr}                       @ 080f5928 70b5
    adds r5,r0,#0x0    @ 080f592a 051c
    ldr r1, PTR_BLDCNT_080f5988              @ 080f592c 1649
    ldr r2, DAT_080f598c                     @ 080f592e 174a
    adds r0,r2,#0x0    @ 080f5930 101c
    strh r0,[r1,#0x0]                        @ 080f5932 0880
    ldr r1, PTR_gPrng_080f5990               @ 080f5934 1649
    movs r0,#0x80    @ 080f5936 8020
    lsls r0,r0,#0x2    @ 080f5938 8000
    adds r4,r1,r0    @ 080f593a 0c18
    ldrb r3,[r4,#0x0]                        @ 080f593c 2378
    lsls r2,r3,#0x1a    @ 080f593e 9a06
    lsrs r0,r2,#0x1a    @ 080f5940 900e
    adds r6,r1,#0x0    @ 080f5942 0e1c
    cmp r0,#0x1e                             @ 080f5944 1e28
    bhi LAB_080f596c                         @ 080f5946 11d8
    adds r1,r0,#0x0    @ 080f5948 011c
    adds r1,r1,r5    @ 080f594a 4919
    movs r0,#0x3f    @ 080f594c 3f20
    ands r1,r0    @ 080f594e 0140
    movs r5,#0x40    @ 080f5950 4025
    rsbs r5,r5,#0    @ 080f5952 6d42
    adds r2,r5,#0x0    @ 080f5954 2a1c
    ands r2,r3    @ 080f5956 1a40
    orrs r2,r1    @ 080f5958 0a43
    strb r2,[r4,#0x0]                        @ 080f595a 2270
    lsls r0,r2,#0x1a    @ 080f595c 9006
    lsrs r0,r0,#0x1a    @ 080f595e 800e
    cmp r0,#0x1f                             @ 080f5960 1f28
    bls LAB_080f596c                         @ 080f5962 03d9
    ands r2,r5    @ 080f5964 2a40
    movs r0,#0x1f    @ 080f5966 1f20
    orrs r2,r0    @ 080f5968 0243
    strb r2,[r4,#0x0]                        @ 080f596a 2270
LAB_080f596c:
    ldr r2, PTR_BLDY_080f5994                @ 080f596c 094a
    movs r1,#0x80    @ 080f596e 8021
    lsls r1,r1,#0x2    @ 080f5970 8900
    adds r0,r6,r1    @ 080f5972 7018
    ldrb r0,[r0,#0x0]                        @ 080f5974 0078
    lsls r0,r0,#0x1a    @ 080f5976 8006
    lsrs r1,r0,#0x1a    @ 080f5978 810e
    strh r1,[r2,#0x0]                        @ 080f597a 1180
    adds r0,r1,#0x0    @ 080f597c 081c
    cmp r0,#0x1e                             @ 080f597e 1e28
    bls LAB_080f5998                         @ 080f5980 0ad9
    movs r0,#0x1    @ 080f5982 0120
    b LAB_080f599a                           @ 080f5984 09e0
    .zero  0x2
PTR_BLDCNT_080f5988:
    .word  BLDCNT                         @ 080f5988 50000004
DAT_080f598c:
    .word  0x00003fbf                     @ 080f598c bf3f0000
PTR_gPrng_080f5990:
    .word  gPrng                          @ 080f5990 40000003
PTR_BLDY_080f5994:
    .word  BLDY                           @ 080f5994 54000004
LAB_080f5998:
    movs r0,#0x0    @ 080f5998 0020
LAB_080f599a:
    pop {r4,r5,r6}                           @ 080f599a 70bc
    pop {r1}                                 @ 080f599c 02bc
    bx r1                                    @ 080f599e 0847

@ 推进 alpha 混合淡变步骤, 不重设 BLDCNT. r0 = delta (目标 EVY 值方向的偏移量). 读取 gPrng+0x200 处的 blend_step 字节 (6-bit 字段 [5:0]), 若当前 step > delta:   将 step 减少到 (step - delta) & 0x3f, 写回字节; 写入 BLDY = step. 否则 (step <= delta): 将 step 清零 ([5:0]=0), 调用 disable_blend_and_clear_step 关闭混合并重置,   返回 1 = 序列结束. 与 start_blend_fade_with_evy (0x080f5928) 为兄弟对: 前者设 BLDCNT 并首次推进, 本函数仅推进 step 不写 BLDCNT (适用于已启动后的逐帧 tick). 两个函数共享相同 caller 对 (0x0802d4bc, FUN_080bd0a8). Constants: gPrng+0x200: blend_step 字节 (6-bit [5:0]); BLDY (0x04000054): EVY 混合系数寄存器; 0x3f: 6-bit 掩码; 0x40: 掩码基数 (~0x40 清第 6 位); disable_blend_and_clear_step: 混合关闭函数.
advance_blend_evy_step:
    push {r4,r5,r6,lr}                       @ 080f59a0 70b5
    adds r4,r0,#0x0    @ 080f59a2 041c
    ldr r1, PTR_gPrng_080f59cc               @ 080f59a4 0949
    movs r0,#0x80    @ 080f59a6 8020
    lsls r0,r0,#0x2    @ 080f59a8 8000
    adds r5,r1,r0    @ 080f59aa 0d18
    ldrb r2,[r5,#0x0]                        @ 080f59ac 2a78
    lsls r3,r2,#0x1a    @ 080f59ae 9306
    lsrs r0,r3,#0x1a    @ 080f59b0 980e
    adds r6,r1,#0x0    @ 080f59b2 0e1c
    cmp r0,r4                                @ 080f59b4 a042
    ble LAB_080f59d0                         @ 080f59b6 0bdd
    subs r0,r0,r4    @ 080f59b8 001b
    movs r1,#0x3f    @ 080f59ba 3f21
    ands r0,r1    @ 080f59bc 0840
    movs r1,#0x40    @ 080f59be 4021
    rsbs r1,r1,#0    @ 080f59c0 4942
    ands r1,r2    @ 080f59c2 1140
    orrs r1,r0    @ 080f59c4 0143
    strb r1,[r5,#0x0]                        @ 080f59c6 2970
    b LAB_080f59d8                           @ 080f59c8 06e0
    .zero  0x2
PTR_gPrng_080f59cc:
    .word  gPrng                          @ 080f59cc 40000003
LAB_080f59d0:
    movs r0,#0x40    @ 080f59d0 4020
    rsbs r0,r0,#0    @ 080f59d2 4042
    ands r0,r2    @ 080f59d4 1040
    strb r0,[r5,#0x0]                        @ 080f59d6 2870
LAB_080f59d8:
    movs r1,#0x80    @ 080f59d8 8021
    lsls r1,r1,#0x2    @ 080f59da 8900
    adds r0,r6,r1    @ 080f59dc 7018
    ldrb r2,[r0,#0x0]                        @ 080f59de 0278
    movs r0,#0x3f    @ 080f59e0 3f20
    ands r0,r2    @ 080f59e2 1040
    cmp r0,#0x0                              @ 080f59e4 0028
    bne LAB_080f59f0                         @ 080f59e6 03d1
    bl disable_blend_and_clear_step          @ 080f59e8 fff7f4fd
    movs r0,#0x1    @ 080f59ec 0120
    b LAB_080f5a02                           @ 080f59ee 08e0
LAB_080f59f0:
    ldr r1, PTR_BLDY_080f5a08                @ 080f59f0 0549
    lsls r0,r2,#0x1a    @ 080f59f2 9006
    lsrs r0,r0,#0x1a    @ 080f59f4 800e
    strh r0,[r1,#0x0]                        @ 080f59f6 0880
    subs r1,#0x4    @ 080f59f8 0439
    ldr r2, DAT_080f5a0c                     @ 080f59fa 044a
    adds r0,r2,#0x0    @ 080f59fc 101c
    strh r0,[r1,#0x0]                        @ 080f59fe 0880
    movs r0,#0x0    @ 080f5a00 0020
LAB_080f5a02:
    pop {r4,r5,r6}                           @ 080f5a02 70bc
    pop {r1}                                 @ 080f5a04 02bc
    bx r1                                    @ 080f5a06 0847
PTR_BLDY_080f5a08:
    .word  BLDY                           @ 080f5a08 54000004
DAT_080f5a0c:
    .word  0x00003fbf                     @ 080f5a0c bf3f0000

@ 将全部 4 个 BG 层的水平滚动硬件寄存器 (BG0HOFS~BG3HOFS, 步长 +4) 清零, 同时将 IWRAM 影子寄存器 gPrng+0x1e0、+0x1e2、+0x1e4、+0x1e6 (对应 BG0..BG3 HOFS 软件副本) 一并清零. 仅被 reset_all_bg_scroll_regs_and_shadows (FUN_080f5a88) 调用 (作为 HOFS 分支), 由后者在页面初始化时与 VOFS 分支 (FUN_080f5a4c) 配对调用, 完成全 BG 滚动归零.
reset_bg_hscroll_regs_and_shadows:
    ldr r0, PTR_BG0HOFS_080f5a44             @ 080f5a10 0c48
    movs r1,#0x0    @ 080f5a12 0021
    strh r1,[r0,#0x0]                        @ 080f5a14 0180
    adds r0,#0x4    @ 080f5a16 0430
    strh r1,[r0,#0x0]                        @ 080f5a18 0180
    adds r0,#0x4    @ 080f5a1a 0430
    strh r1,[r0,#0x0]                        @ 080f5a1c 0180
    adds r0,#0x4    @ 080f5a1e 0430
    strh r1,[r0,#0x0]                        @ 080f5a20 0180
    ldr r2, PTR_gPrng_080f5a48               @ 080f5a22 094a
    movs r1,#0xf0    @ 080f5a24 f021
    lsls r1,r1,#0x1    @ 080f5a26 4900
    adds r0,r2,r1    @ 080f5a28 5018
    movs r1,#0x0    @ 080f5a2a 0021
    strh r1,[r0,#0x0]                        @ 080f5a2c 0180
    movs r3,#0xf1    @ 080f5a2e f123
    lsls r3,r3,#0x1    @ 080f5a30 5b00
    adds r0,r2,r3    @ 080f5a32 d018
    strh r1,[r0,#0x0]                        @ 080f5a34 0180
    adds r3,#0x2    @ 080f5a36 0233
    adds r0,r2,r3    @ 080f5a38 d018
    strh r1,[r0,#0x0]                        @ 080f5a3a 0180
    adds r3,#0x2    @ 080f5a3c 0233
    adds r0,r2,r3    @ 080f5a3e d018
    strh r1,[r0,#0x0]                        @ 080f5a40 0180
    bx lr                                    @ 080f5a42 7047
PTR_BG0HOFS_080f5a44:
    .word  BG0HOFS                        @ 080f5a44 10000004
PTR_gPrng_080f5a48:
    .word  gPrng                          @ 080f5a48 40000003

@ 将全部 4 个 BG 层的垂直滚动硬件寄存器 (BG0VOFS~BG3VOFS, 步长 +4) 清零, 同时将 IWRAM 影子寄存器 gPrng+0x1e8、+0x1ea、+0x1ec、+0x1ee (对应 BG0..BG3 VOFS 软件副本) 一并清零. 与 sibling reset_bg_hscroll_regs_and_shadows (FUN_080f5a10) 结构完全对称, 仅被 reset_all_bg_scroll_regs_and_shadows (FUN_080f5a88) 调用作为 VOFS 分支, 在页面初始化时完成垂直滚动归零.
reset_bg_vscroll_regs_and_shadows:
    ldr r0, PTR_BG0VOFS_080f5a80             @ 080f5a4c 0c48
    movs r1,#0x0    @ 080f5a4e 0021
    strh r1,[r0,#0x0]                        @ 080f5a50 0180
    adds r0,#0x4    @ 080f5a52 0430
    strh r1,[r0,#0x0]                        @ 080f5a54 0180
    adds r0,#0x4    @ 080f5a56 0430
    strh r1,[r0,#0x0]                        @ 080f5a58 0180
    adds r0,#0x4    @ 080f5a5a 0430
    strh r1,[r0,#0x0]                        @ 080f5a5c 0180
    ldr r2, PTR_gPrng_080f5a84               @ 080f5a5e 094a
    movs r1,#0xf4    @ 080f5a60 f421
    lsls r1,r1,#0x1    @ 080f5a62 4900
    adds r0,r2,r1    @ 080f5a64 5018
    movs r1,#0x0    @ 080f5a66 0021
    strh r1,[r0,#0x0]                        @ 080f5a68 0180
    movs r3,#0xf5    @ 080f5a6a f523
    lsls r3,r3,#0x1    @ 080f5a6c 5b00
    adds r0,r2,r3    @ 080f5a6e d018
    strh r1,[r0,#0x0]                        @ 080f5a70 0180
    adds r3,#0x2    @ 080f5a72 0233
    adds r0,r2,r3    @ 080f5a74 d018
    strh r1,[r0,#0x0]                        @ 080f5a76 0180
    adds r3,#0x2    @ 080f5a78 0233
    adds r0,r2,r3    @ 080f5a7a d018
    strh r1,[r0,#0x0]                        @ 080f5a7c 0180
    bx lr                                    @ 080f5a7e 7047
PTR_BG0VOFS_080f5a80:
    .word  BG0VOFS                        @ 080f5a80 12000004
PTR_gPrng_080f5a84:
    .word  gPrng                          @ 080f5a84 40000003

@ 依次调用 reset_bg_hscroll_regs_and_shadows (FUN_080f5a10) 和 reset_bg_vscroll_regs_and_shadows (FUN_080f5a4c), 将全部 8 个 BG 滚动硬件寄存器 (BG0HOFS~BG3VOFS) 及 8 个 IWRAM 影子值 (gPrng+0x1e0~+0x1ee) 全部归零. indeg=24, 是页面初始化链的标准清理步骤, 由 card_info_page_init_bg0 及多个 bg/display/palette 组合的场景初始化函数在进入新页面时调用, 确保上一页面的滚动偏移不影响新 BG 布局.
reset_all_bg_scroll_regs_and_shadows:
    push {lr}                                @ 080f5a88 00b5
    bl reset_bg_hscroll_regs_and_shadows     @ 080f5a8a fff7c1ff
    bl reset_bg_vscroll_regs_and_shadows     @ 080f5a8e fff7ddff
    pop {r0}                                 @ 080f5a92 01bc
    bx r0                                    @ 080f5a94 0047
    .zero  0x2

@ Load fixed font-style palette/tiles, ignoring caller inputs. Copy32 bytes from09CCD290 to BG and OBJ PALRAM bases05000000/05000200. Copy128 bytes from09CCD2B0 to BG06004000 and OBJ06010000. Clear color0 of both palettes. This helper does not consume a caller ROM source pointer.
upload_pack_vram_and_palette:
    push {r4,r5,r6,lr}                       @ 080f5a98 70b5
    .hword 0x4646    @ 080f5a9a 4646
    push {r6}                                @ 080f5a9c 40b4
    movs r4,#0xa0    @ 080f5a9e a024
    lsls r4,r4,#0x13    @ 080f5aa0 e404
    ldr r0, DAT_080f5ae4                     @ 080f5aa2 1048
    .hword 0x4680    @ 080f5aa4 8046
    adds r0,r4,#0x0    @ 080f5aa6 201c
    .hword 0x4641    @ 080f5aa8 4146
    movs r2,#0x20    @ 080f5aaa 2022
    bl copy_bytes_by_halfword                @ 080f5aac fff7faf9
    ldr r0, DAT_080f5ae8                     @ 080f5ab0 0d48
    ldr r6, DAT_080f5aec                     @ 080f5ab2 0e4e
    adds r1,r6,#0x0    @ 080f5ab4 311c
    movs r2,#0x80    @ 080f5ab6 8022
    bl copy_bytes_by_halfword                @ 080f5ab8 fff7f4f9
    movs r5,#0x0    @ 080f5abc 0025
    strh r5,[r4,#0x0]                        @ 080f5abe 2580
    ldr r4, DAT_080f5af0                     @ 080f5ac0 0b4c
    adds r0,r4,#0x0    @ 080f5ac2 201c
    .hword 0x4641    @ 080f5ac4 4146
    movs r2,#0x20    @ 080f5ac6 2022
    bl copy_bytes_by_halfword                @ 080f5ac8 fff7ecf9
    ldr r0, DAT_080f5af4                     @ 080f5acc 0948
    adds r1,r6,#0x0    @ 080f5ace 311c
    movs r2,#0x80    @ 080f5ad0 8022
    bl copy_bytes_by_halfword                @ 080f5ad2 fff7e7f9
    strh r5,[r4,#0x0]                        @ 080f5ad6 2580
    pop {r3}                                 @ 080f5ad8 08bc
    .hword 0x4698    @ 080f5ada 9846
    pop {r4,r5,r6}                           @ 080f5adc 70bc
    pop {r0}                                 @ 080f5ade 01bc
    bx r0                                    @ 080f5ae0 0047
    .zero  0x2
DAT_080f5ae4:
    .word  0x09ccd290                     @ 080f5ae4 90d2cc09
DAT_080f5ae8:
    .word  0x06004000                     @ 080f5ae8 00400006
DAT_080f5aec:
    .word  0x09ccd2b0                     @ 080f5aec b0d2cc09
DAT_080f5af0:
    .word  0x05000200                     @ 080f5af0 00020005
DAT_080f5af4:
    .word  0x06010000                     @ 080f5af4 00000106

@ Alpha-blends palette entry array. Reads 6-bit blend factor from gPrng+0x20e (AND 0x3f). For each of count (r2) BGR555 entries in src (r1): extracts R/G/B channels (5-bit each), multiplies each by factor then right-shifts 5 (Q5 fixed-point multiply), if result is negative adds 0xff correction, clamps to [0..0x1f]; packs result as BGR555 into dst (r0). r3 provides Q16 fixed-point blend base: bits[31:16] extracted via lsrs r0,r3,#0x10 then subs r3,r3,r0 for path B (factor > 0x1f); bits[15:0] retained via lsls r3,r3,#0x10 for path A. indeg=0 (no static bl callers; dead-code or runtime-ptr); r3 construction semantics must be verified at callsite if found.
@ 
@ Params: r0=u16* dst output palette array, r1=const u16* src source palette array, r2=u8 count entry count [1..255], r3=u32 blend_base_q16 Q16 fixed-point base (bits[31:16]=positive addend base for path B factor>0x1f). Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [r0..r0+count*2]: blended BGR555 halfwords written
@ 
@ Constants:
@ BLEND_FACTOR_ADDR = gPrng+0x20e (blend factor halfword, AND 0x3f used)
@ CHANNEL_MASK = 0x1f (5-bit channel mask)
@ FIXED_SHIFT = 5 (Q5 fixed-point scale: value*factor >> 5)
@ FIX_NEG = 0xff (negative correction: adds #0xff before asrs)
blend_palette_entries_with_factor:
    push {r4,r5,r6,r7,lr}                    @ 080f5af8 f0b5
    .hword 0x4647    @ 080f5afa 4746
    push {r7}                                @ 080f5afc 80b4
    .hword 0x4684    @ 080f5afe 8446
    adds r7,r1,#0x0    @ 080f5b00 0f1c
    lsls r2,r2,#0x18    @ 080f5b02 1206
    lsrs r2,r2,#0x18    @ 080f5b04 120e
    ldr r0, PTR_gPrng_080f5b38               @ 080f5b06 0c48
    ldr r1, DAT_080f5b3c                     @ 080f5b08 0c49
    adds r0,r0,r1    @ 080f5b0a 4018
    movs r4,#0x3f    @ 080f5b0c 3f24
    ldrh r0,[r0,#0x0]                        @ 080f5b0e 0088
    ands r4,r0    @ 080f5b10 0440
    lsrs r0,r3,#0x10    @ 080f5b12 180c
    subs r3,r3,r0    @ 080f5b14 1b1a
    lsls r3,r3,#0x10    @ 080f5b16 1b04
    lsls r0,r0,#0x11    @ 080f5b18 4004
    lsrs r1,r0,#0x10    @ 080f5b1a 010c
    adds r5,r1,#0x0    @ 080f5b1c 0d1c
    lsrs r0,r3,#0x10    @ 080f5b1e 180c
    cmp r3,#0x0                              @ 080f5b20 002b
    bge LAB_080f5b26                         @ 080f5b22 00da
    movs r0,#0x0    @ 080f5b24 0020
LAB_080f5b26:
    cmp r4,#0x1f                             @ 080f5b26 1f2c
    bgt LAB_080f5b40                         @ 080f5b28 0adc
    lsls r0,r0,#0x10    @ 080f5b2a 0004
    asrs r3,r0,#0x10    @ 080f5b2c 0314
    adds r0,r4,#0x0    @ 080f5b2e 201c
    muls r0,r1    @ 080f5b30 4843
    asrs r0,r0,#0x5    @ 080f5b32 4011
    adds r4,r3,r0    @ 080f5b34 1c18
    b LAB_080f5b56                           @ 080f5b36 0ee0
PTR_gPrng_080f5b38:
    .word  gPrng                          @ 080f5b38 40000003
DAT_080f5b3c:
    .word  0x0000020e                     @ 080f5b3c 0e020000
LAB_080f5b40:
    lsls r0,r0,#0x10    @ 080f5b40 0004
    asrs r0,r0,#0x10    @ 080f5b42 0014
    adds r3,r0,r5    @ 080f5b44 4319
    adds r0,r4,#0x0    @ 080f5b46 201c
    subs r0,#0x20    @ 080f5b48 2038
    muls r0,r5    @ 080f5b4a 6843
    cmp r0,#0x0                              @ 080f5b4c 0028
    bge LAB_080f5b52                         @ 080f5b4e 00da
    adds r0,#0x1f    @ 080f5b50 1f30
LAB_080f5b52:
    asrs r0,r0,#0x5    @ 080f5b52 4011
    subs r4,r3,r0    @ 080f5b54 1c1a
LAB_080f5b56:
    cmp r2,#0x0                              @ 080f5b56 002a
    beq LAB_080f5bca                         @ 080f5b58 37d0
    movs r0,#0x1f    @ 080f5b5a 1f20
    .hword 0x4680    @ 080f5b5c 8046
    movs r6,#0x1f    @ 080f5b5e 1f26
    adds r5,r2,#0x0    @ 080f5b60 151c
LAB_080f5b62:
    ldrh r1,[r7,#0x0]                        @ 080f5b62 3988
    adds r0,r6,#0x0    @ 080f5b64 301c
    ands r0,r1    @ 080f5b66 0840
    muls r0,r4    @ 080f5b68 6043
    cmp r0,#0x0                              @ 080f5b6a 0028
    bge LAB_080f5b70                         @ 080f5b6c 00da
    adds r0,#0xff    @ 080f5b6e ff30
LAB_080f5b70:
    lsls r0,r0,#0x8    @ 080f5b70 0002
    lsrs r3,r0,#0x10    @ 080f5b72 030c
    lsls r1,r1,#0x10    @ 080f5b74 0904
    lsrs r0,r1,#0x15    @ 080f5b76 480d
    .hword 0x4642    @ 080f5b78 4246
    ands r0,r2    @ 080f5b7a 1040
    muls r0,r4    @ 080f5b7c 6043
    cmp r0,#0x0                              @ 080f5b7e 0028
    bge LAB_080f5b84                         @ 080f5b80 00da
    adds r0,#0xff    @ 080f5b82 ff30
LAB_080f5b84:
    lsls r0,r0,#0x8    @ 080f5b84 0002
    lsrs r2,r0,#0x10    @ 080f5b86 020c
    lsrs r0,r1,#0x1a    @ 080f5b88 880e
    .hword 0x4641    @ 080f5b8a 4146
    ands r0,r1    @ 080f5b8c 0840
    muls r0,r4    @ 080f5b8e 6043
    cmp r0,#0x0                              @ 080f5b90 0028
    bge LAB_080f5b96                         @ 080f5b92 00da
    adds r0,#0xff    @ 080f5b94 ff30
LAB_080f5b96:
    lsls r0,r0,#0x8    @ 080f5b96 0002
    lsrs r0,r0,#0x10    @ 080f5b98 000c
    cmp r3,#0x1f                             @ 080f5b9a 1f2b
    bls LAB_080f5ba0                         @ 080f5b9c 00d9
    movs r3,#0x1f    @ 080f5b9e 1f23
LAB_080f5ba0:
    cmp r2,#0x1f                             @ 080f5ba0 1f2a
    bls LAB_080f5ba6                         @ 080f5ba2 00d9
    movs r2,#0x1f    @ 080f5ba4 1f22
LAB_080f5ba6:
    cmp r0,#0x1f                             @ 080f5ba6 1f28
    bls LAB_080f5bac                         @ 080f5ba8 00d9
    movs r0,#0x1f    @ 080f5baa 1f20
LAB_080f5bac:
    ands r0,r6    @ 080f5bac 3040
    lsls r1,r0,#0xa    @ 080f5bae 8102
    ands r2,r6    @ 080f5bb0 3240
    lsls r0,r2,#0x5    @ 080f5bb2 5001
    orrs r1,r0    @ 080f5bb4 0143
    ands r3,r6    @ 080f5bb6 3340
    orrs r1,r3    @ 080f5bb8 1943
    .hword 0x4662    @ 080f5bba 6246
    strh r1,[r2,#0x0]                        @ 080f5bbc 1180
    movs r0,#0x2    @ 080f5bbe 0220
    add r12,r0                               @ 080f5bc0 8444
    adds r7,#0x2    @ 080f5bc2 0237
    subs r5,#0x1    @ 080f5bc4 013d
    cmp r5,#0x0                              @ 080f5bc6 002d
    bne LAB_080f5b62                         @ 080f5bc8 cbd1
LAB_080f5bca:
    pop {r3}                                 @ 080f5bca 08bc
    .hword 0x4698    @ 080f5bcc 9846
    pop {r4,r5,r6,r7}                        @ 080f5bce f0bc
    pop {r0}                                 @ 080f5bd0 01bc
    bx r0                                    @ 080f5bd2 0047

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Forms a symmetric sibling pair with sort_array_by_callback_b (0x080f5c78).
@ Both share nearly identical bodies (each containing invoke_r3 + copy_bytes_by_halfword x3).
@ 
@ In-place array sort using a callback comparator (bubble sort variant).
@ Outer loop traverses unsorted portion; inner loop calls invoke_r3(elem_a, elem_b):
@ if return value < 0, swaps the two elements using three copy_bytes_by_halfword calls
@ and sets swap_flag. Repeats until no swap occurs.
@ 
@ r0 = ptr array base address
@ r1 = u16 last_index (element count - 1) [0..N-1]
@      (u16-truncated at entry; stored in high register r10)
@ r2 = u16 element_stride element byte width [1..N]
@      (u16-truncated at entry; stored r6)
@ r3 = ptr compare_callback fn-ptr (stored at [r7,#4]; called indirectly via invoke_r3)
@ Returns: void (pop{r3,r4,r5}; pop{r4,r5,r6,r7}; pop{r0}; bx r0)
@ 
@ Constants:
@   WORD_ALIGN_ROUND = 0x3  (r2+3 >> 2 = ceil(stride/4), copy in words)
@ 
@ Side effects:
@   array [r0..r0+r1*r2] elements reordered in place (based on compare_callback)
sort_array_by_callback_a:
    push {r4,r5,r6,r7,lr}                    @ 080f5bd4 f0b5
    .hword 0x4657    @ 080f5bd6 5746
    .hword 0x464e    @ 080f5bd8 4e46
    .hword 0x4645    @ 080f5bda 4546
    push {r5,r6,r7}                          @ 080f5bdc e0b4
    sub sp,#0x18                             @ 080f5bde 86b0
    .hword 0x466f    @ 080f5be0 6f46
    str r0,[r7,#0x0]                         @ 080f5be2 3860
    str r3,[r7,#0x4]                         @ 080f5be4 7b60
    lsls r1,r1,#0x10    @ 080f5be6 0904
    lsrs r1,r1,#0x10    @ 080f5be8 090c
    lsls r2,r2,#0x10    @ 080f5bea 1204
    lsrs r6,r2,#0x10    @ 080f5bec 160c
    .hword 0x466a    @ 080f5bee 6a46
    adds r0,r2,#0x0    @ 080f5bf0 101c
    str r0,[r7,#0xc]                         @ 080f5bf2 f860
    subs r1,#0x1    @ 080f5bf4 0139
    .hword 0x468a    @ 080f5bf6 8a46
    adds r0,r6,#0x3    @ 080f5bf8 f01c
    lsrs r0,r0,#0x2    @ 080f5bfa 8008
    str r0,[r7,#0x8]                         @ 080f5bfc b860
LAB_080f5bfe:
    movs r2,#0x0    @ 080f5bfe 0022
    movs r1,#0x0    @ 080f5c00 0021
    cmp r2,r10                               @ 080f5c02 5245
    bge LAB_080f5c60                         @ 080f5c04 2cda
    ldr r3,[r7,#0x8]                         @ 080f5c06 bb68
    lsls r3,r3,#0x2    @ 080f5c08 9b00
    .hword 0x4699    @ 080f5c0a 9946
LAB_080f5c0c:
    adds r0,r6,#0x0    @ 080f5c0c 301c
    muls r0,r1    @ 080f5c0e 4843
    ldr r3,[r7,#0x0]                         @ 080f5c10 3b68
    adds r4,r3,r0    @ 080f5c12 1c18
    adds r1,#0x1    @ 080f5c14 0131
    str r1,[r7,#0x10]                        @ 080f5c16 3961
    adds r0,r6,#0x0    @ 080f5c18 301c
    muls r0,r1    @ 080f5c1a 4843
    adds r5,r3,r0    @ 080f5c1c 1d18
    adds r0,r4,#0x0    @ 080f5c1e 201c
    adds r1,r5,#0x0    @ 080f5c20 291c
    str r2,[r7,#0x14]                        @ 080f5c22 7a61
    ldr r3,[r7,#0x4]                         @ 080f5c24 7b68
    bl invoke_r3                             @ 080f5c26 18f0d5fc
    ldr r2,[r7,#0x14]                        @ 080f5c2a 7a69
    cmp r0,#0x0                              @ 080f5c2c 0028
    bge LAB_080f5c5a                         @ 080f5c2e 14da
    .hword 0x46e8    @ 080f5c30 e846
    .hword 0x4668    @ 080f5c32 6846
    .hword 0x4649    @ 080f5c34 4946
    subs r0,r0,r1    @ 080f5c36 401a
    .hword 0x4685    @ 080f5c38 8546
    adds r1,r4,#0x0    @ 080f5c3a 211c
    adds r2,r6,#0x0    @ 080f5c3c 321c
    bl copy_bytes_by_halfword                @ 080f5c3e fff731f9
    adds r0,r4,#0x0    @ 080f5c42 201c
    adds r1,r5,#0x0    @ 080f5c44 291c
    adds r2,r6,#0x0    @ 080f5c46 321c
    bl copy_bytes_by_halfword                @ 080f5c48 fff72cf9
    adds r0,r5,#0x0    @ 080f5c4c 281c
    .hword 0x4669    @ 080f5c4e 6946
    adds r2,r6,#0x0    @ 080f5c50 321c
    bl copy_bytes_by_halfword                @ 080f5c52 fff727f9
    movs r2,#0x1    @ 080f5c56 0122
    .hword 0x46c5    @ 080f5c58 c546
LAB_080f5c5a:
    ldr r1,[r7,#0x10]                        @ 080f5c5a 3969
    cmp r1,r10                               @ 080f5c5c 5145
    blt LAB_080f5c0c                         @ 080f5c5e d5db
LAB_080f5c60:
    cmp r2,#0x0                              @ 080f5c60 002a
    bne LAB_080f5bfe                         @ 080f5c62 ccd1
    ldr r2,[r7,#0xc]                         @ 080f5c64 fa68
    .hword 0x4695    @ 080f5c66 9546
    add sp,#0x18                             @ 080f5c68 06b0
    pop {r3,r4,r5}                           @ 080f5c6a 38bc
    .hword 0x4698    @ 080f5c6c 9846
    .hword 0x46a1    @ 080f5c6e a146
    .hword 0x46aa    @ 080f5c70 aa46
    pop {r4,r5,r6,r7}                        @ 080f5c72 f0bc
    pop {r0}                                 @ 080f5c74 01bc
    bx r0                                    @ 080f5c76 0047

@ indeg=0 (Sub-type A: no static callsite, no fn-ptr reference).
@ Forms a symmetric sibling pair with sort_array_by_callback_a (0x080f5bd4).
@ Logic is identical to sort_array_by_callback_a: outer swap_flag loop + inner invoke_r3
@ comparison + three copy_bytes_by_halfword element swaps.
@ The only observable difference from sort_array_by_callback_a is in the internal
@ high-register save/restore ordering (.hword 0x466a vs 0x466f), possibly corresponding
@ to ascending vs descending comparison direction or a different internal temp buffer layout.
@ 
@ r0 = ptr array base address [0..N-1]*stride
@ r1 = u16 last_index [0..N-1]
@ r2 = u16 element_stride element byte width
@ r3 = ptr compare_callback fn-ptr
@ Returns: void (pop{r3,r4,r5}; pop{r4,r5,r6,r7}; pop{r0}; bx r0)
@ 
@ Constants:
@   WORD_ALIGN_ROUND = 0x3  (same as sort_array_by_callback_a)
@ 
@ Side effects:
@   array [r0..r0+r1*r2] elements reordered in place
sort_array_by_callback_b:
    push {r4,r5,r6,r7,lr}                    @ 080f5c78 f0b5
    .hword 0x4657    @ 080f5c7a 5746
    .hword 0x464e    @ 080f5c7c 4e46
    .hword 0x4645    @ 080f5c7e 4546
    push {r5,r6,r7}                          @ 080f5c80 e0b4
    sub sp,#0x18                             @ 080f5c82 86b0
    .hword 0x466f    @ 080f5c84 6f46
    str r0,[r7,#0x0]                         @ 080f5c86 3860
    str r3,[r7,#0x4]                         @ 080f5c88 7b60
    lsls r1,r1,#0x10    @ 080f5c8a 0904
    lsrs r1,r1,#0x10    @ 080f5c8c 090c
    lsls r2,r2,#0x10    @ 080f5c8e 1204
    lsrs r6,r2,#0x10    @ 080f5c90 160c
    .hword 0x466a    @ 080f5c92 6a46
    adds r0,r2,#0x0    @ 080f5c94 101c
    str r0,[r7,#0xc]                         @ 080f5c96 f860
    subs r1,#0x1    @ 080f5c98 0139
    .hword 0x468a    @ 080f5c9a 8a46
    adds r0,r6,#0x3    @ 080f5c9c f01c
    lsrs r0,r0,#0x2    @ 080f5c9e 8008
    str r0,[r7,#0x8]                         @ 080f5ca0 b860
LAB_080f5ca2:
    movs r2,#0x0    @ 080f5ca2 0022
    movs r1,#0x0    @ 080f5ca4 0021
    cmp r2,r10                               @ 080f5ca6 5245
    bge LAB_080f5d04                         @ 080f5ca8 2cda
    ldr r3,[r7,#0x8]                         @ 080f5caa bb68
    lsls r3,r3,#0x2    @ 080f5cac 9b00
    .hword 0x4699    @ 080f5cae 9946
LAB_080f5cb0:
    adds r0,r6,#0x0    @ 080f5cb0 301c
    muls r0,r1    @ 080f5cb2 4843
    ldr r3,[r7,#0x0]                         @ 080f5cb4 3b68
    adds r4,r3,r0    @ 080f5cb6 1c18
    adds r1,#0x1    @ 080f5cb8 0131
    str r1,[r7,#0x10]                        @ 080f5cba 3961
    adds r0,r6,#0x0    @ 080f5cbc 301c
    muls r0,r1    @ 080f5cbe 4843
    adds r5,r3,r0    @ 080f5cc0 1d18
    adds r0,r4,#0x0    @ 080f5cc2 201c
    adds r1,r5,#0x0    @ 080f5cc4 291c
    str r2,[r7,#0x14]                        @ 080f5cc6 7a61
    ldr r3,[r7,#0x4]                         @ 080f5cc8 7b68
    bl invoke_r3                             @ 080f5cca 18f083fc
    ldr r2,[r7,#0x14]                        @ 080f5cce 7a69
    cmp r0,#0x0                              @ 080f5cd0 0028
    bge LAB_080f5cfe                         @ 080f5cd2 14da
    .hword 0x46e8    @ 080f5cd4 e846
    .hword 0x4668    @ 080f5cd6 6846
    .hword 0x4649    @ 080f5cd8 4946
    subs r0,r0,r1    @ 080f5cda 401a
    .hword 0x4685    @ 080f5cdc 8546
    adds r1,r4,#0x0    @ 080f5cde 211c
    adds r2,r6,#0x0    @ 080f5ce0 321c
    bl copy_bytes_by_halfword                @ 080f5ce2 fff7dff8
    adds r0,r4,#0x0    @ 080f5ce6 201c
    adds r1,r5,#0x0    @ 080f5ce8 291c
    adds r2,r6,#0x0    @ 080f5cea 321c
    bl copy_bytes_by_halfword                @ 080f5cec fff7daf8
    adds r0,r5,#0x0    @ 080f5cf0 281c
    .hword 0x4669    @ 080f5cf2 6946
    adds r2,r6,#0x0    @ 080f5cf4 321c
    bl copy_bytes_by_halfword                @ 080f5cf6 fff7d5f8
    movs r2,#0x1    @ 080f5cfa 0122
    .hword 0x46c5    @ 080f5cfc c546
LAB_080f5cfe:
    ldr r1,[r7,#0x10]                        @ 080f5cfe 3969
    cmp r1,r10                               @ 080f5d00 5145
    blt LAB_080f5cb0                         @ 080f5d02 d5db
LAB_080f5d04:
    cmp r2,#0x0                              @ 080f5d04 002a
    bne LAB_080f5ca2                         @ 080f5d06 ccd1
    ldr r2,[r7,#0xc]                         @ 080f5d08 fa68
    .hword 0x4695    @ 080f5d0a 9546
    add sp,#0x18                             @ 080f5d0c 06b0
    pop {r3,r4,r5}                           @ 080f5d0e 38bc
    .hword 0x4698    @ 080f5d10 9846
    .hword 0x46a1    @ 080f5d12 a146
    .hword 0x46aa    @ 080f5d14 aa46
    pop {r4,r5,r6,r7}                        @ 080f5d16 f0bc
    pop {r0}                                 @ 080f5d18 01bc
    bx r0                                    @ 080f5d1a 0047

@ bsearch_index_by_callback: binary search on sorted array of r2 elements, stride r3. r0=base_ptr (->r8), r1=key (->r9), [sp+0x28]=compare callback (->r10, called via bx r10). Callback returns 0=hit, neg=go-low, pos=go-high. On hit: writes found_index+1 to IWRAM 0x030001b6 halfword, returns index+1. On miss: writes r4 to gPrng+0x17a, returns original count. Used by card_stats callers to locate entries in sorted tables.
bsearch_index_by_callback:
    push {r4,r5,r6,r7,lr}                    @ 080f5d1c f0b5
    .hword 0x4657    @ 080f5d1e 5746
    .hword 0x464e    @ 080f5d20 4e46
    .hword 0x4645    @ 080f5d22 4546
    push {r5,r6,r7}                          @ 080f5d24 e0b4
    sub sp,#0x8                              @ 080f5d26 82b0
    .hword 0x4681    @ 080f5d28 8146
    .hword 0x4688    @ 080f5d2a 8846
    ldr r0,[sp,#0x28]                        @ 080f5d2c 0a98
    .hword 0x4682    @ 080f5d2e 8246
    lsls r2,r2,#0x10    @ 080f5d30 1204
    lsrs r2,r2,#0x10    @ 080f5d32 120c
    str r2,[sp,#0x0]                         @ 080f5d34 0092
    lsls r3,r3,#0x10    @ 080f5d36 1b04
    lsrs r7,r3,#0x10    @ 080f5d38 1f0c
    movs r2,#0x0    @ 080f5d3a 0022
    ldr r5,[sp,#0x0]                         @ 080f5d3c 009d
    subs r5,#0x1    @ 080f5d3e 013d
LAB_080f5d40:
    adds r0,r5,r2    @ 080f5d40 a818
    lsrs r1,r0,#0x1f    @ 080f5d42 c10f
    adds r0,r0,r1    @ 080f5d44 4018
    asrs r4,r0,#0x1    @ 080f5d46 4410
    adds r0,r7,#0x0    @ 080f5d48 381c
    muls r0,r4    @ 080f5d4a 6043
    .hword 0x4641    @ 080f5d4c 4146
    adds r6,r1,r0    @ 080f5d4e 0e18
    .hword 0x4648    @ 080f5d50 4846
    adds r1,r6,#0x0    @ 080f5d52 311c
    str r2,[sp,#0x4]                         @ 080f5d54 0192
    bl invoke_r10                            @ 080f5d56 18f04bfc
    ldr r2,[sp,#0x4]                         @ 080f5d5a 019a
    cmp r0,#0x0                              @ 080f5d5c 0028
    bne LAB_080f5d90                         @ 080f5d5e 17d1
    subs r5,r4,#0x1    @ 080f5d60 651e
    adds r0,r5,#0x0    @ 080f5d62 281c
    muls r0,r7    @ 080f5d64 7843
    .hword 0x4641    @ 080f5d66 4146
    adds r4,r0,r1    @ 080f5d68 4418
    b LAB_080f5d72                           @ 080f5d6a 02e0
LAB_080f5d6c:
    adds r6,r4,#0x0    @ 080f5d6c 261c
    subs r4,r4,r7    @ 080f5d6e e41b
    subs r5,#0x1    @ 080f5d70 013d
LAB_080f5d72:
    cmp r6,r8                                @ 080f5d72 4645
    bls LAB_080f5d82                         @ 080f5d74 05d9
    .hword 0x4648    @ 080f5d76 4846
    adds r1,r4,#0x0    @ 080f5d78 211c
    bl invoke_r10                            @ 080f5d7a 18f039fc
    cmp r0,#0x0                              @ 080f5d7e 0028
    beq LAB_080f5d6c                         @ 080f5d80 f4d0
LAB_080f5d82:
    adds r0,r5,#0x1    @ 080f5d82 681c
    ldr r1, DAT_080f5d8c                     @ 080f5d84 0149
    strh r0,[r1,#0x0]                        @ 080f5d86 0880
    b LAB_080f5daa                           @ 080f5d88 0fe0
    .zero  0x2
DAT_080f5d8c:
    .word  0x030001b6                     @ 080f5d8c b6010003
LAB_080f5d90:
    cmp r0,#0x0                              @ 080f5d90 0028
    bge LAB_080f5d98                         @ 080f5d92 01da
    subs r5,r4,#0x1    @ 080f5d94 651e
    b LAB_080f5d9a                           @ 080f5d96 00e0
LAB_080f5d98:
    adds r2,r4,#0x1    @ 080f5d98 621c
LAB_080f5d9a:
    cmp r5,r2                                @ 080f5d9a 9542
    bge LAB_080f5d40                         @ 080f5d9c d0da
    ldr r0, PTR_gPrng_080f5dbc               @ 080f5d9e 0748
    movs r1,#0xbb    @ 080f5da0 bb21
    lsls r1,r1,#0x1    @ 080f5da2 4900
    adds r0,r0,r1    @ 080f5da4 4018
    strh r4,[r0,#0x0]                        @ 080f5da6 0480
    ldr r0,[sp,#0x0]                         @ 080f5da8 0098
LAB_080f5daa:
    add sp,#0x8                              @ 080f5daa 02b0
    pop {r3,r4,r5}                           @ 080f5dac 38bc
    .hword 0x4698    @ 080f5dae 9846
    .hword 0x46a1    @ 080f5db0 a146
    .hword 0x46aa    @ 080f5db2 aa46
    pop {r4,r5,r6,r7}                        @ 080f5db4 f0bc
    pop {r1}                                 @ 080f5db6 02bc
    bx r1                                    @ 080f5db8 0847
    .zero  0x2
PTR_gPrng_080f5dbc:
    .word  gPrng                          @ 080f5dbc 40000003

@ Copies byte_count bytes from src (r1) to dst (r0) rounding up to even byte count. Internally computes halfword_count = ceil((r2+1)/2) via asrs arithmetic, then calls copy_bytes_by_halfword (0x080f4ea4) with byte_count = halfword_count*2. Returns halfword_count in r0. Identical byte-for-byte to FUN_080f5de0 (GCC duplicate instance). indeg=0 (no static bl callers; dead-code or runtime-ptr path).
@ 
@ Params: r0=void* dst, r1=const void* src, r2=u32 byte_count (rounded up to even). Returns r0=u32 actual halfword count copied (pop{r1};bx r1 Sub-case E).
@ 
@ Side effects:
@ [r0..r0+ceil((r2+1)/2)*2]: overwritten with src data (via copy_bytes_by_halfword)
@ 
@ Constants:
@ ALIGN_BIAS = 1 ((r2+1)>>1 ceiling-divide to halfword count)
copy_halfwords_rounded_up:
    push {r4,lr}                             @ 080f5dc0 10b5
    adds r3,r0,#0x0    @ 080f5dc2 031c
    adds r0,r1,#0x0    @ 080f5dc4 081c
    adds r4,r2,#0x1    @ 080f5dc6 541c
    lsrs r1,r4,#0x1f    @ 080f5dc8 e10f
    adds r4,r4,r1    @ 080f5dca 6418
    asrs r4,r4,#0x1    @ 080f5dcc 6410
    lsls r2,r4,#0x1    @ 080f5dce 6200
    adds r1,r3,#0x0    @ 080f5dd0 191c
    bl copy_bytes_by_halfword                @ 080f5dd2 fff767f8
    adds r0,r4,#0x0    @ 080f5dd6 201c
    pop {r4}                                 @ 080f5dd8 10bc
    pop {r1}                                 @ 080f5dda 02bc
    bx r1                                    @ 080f5ddc 0847
    .zero  0x2

@ GCC-generated byte-identical copy of copy_halfwords_rounded_up (0x080f5dc0). Rounds byte_count r2 up to even bytes, then calls copy_bytes_by_halfword (0x080f4ea4) to perform halfword copy. Formula: halfword_count = ceil((r2+1)/2) via asrs arithmetic shift; actual bytes copied = halfword_count*2. indeg=0, no static callers; dead-code or runtime fn-ptr path.
@ 
@ Constants:
@ - ALIGN_BIAS = 1 ((r2+1)>>1 rounds up to halfword count)
@ - callee: copy_bytes_by_halfword (0x080f4ea4)
@ 
@ Inputs: r0=dst ptr, r1=src ptr, r2=byte_count [0..0xffffffff]
@ Returns: r0=halfword_count (pop{r1};bx r1 Sub-case E, passes through internal r4)
@ 
@ Side effects:
@ - [r0..r0+ceil((r2+1)/2)*2]: data written from src (via copy_bytes_by_halfword)
copy_halfwords_rounded_up_b:
    push {r4,lr}                             @ 080f5de0 10b5
    adds r3,r0,#0x0    @ 080f5de2 031c
    adds r0,r1,#0x0    @ 080f5de4 081c
    adds r4,r2,#0x1    @ 080f5de6 541c
    lsrs r1,r4,#0x1f    @ 080f5de8 e10f
    adds r4,r4,r1    @ 080f5dea 6418
    asrs r4,r4,#0x1    @ 080f5dec 6410
    lsls r2,r4,#0x1    @ 080f5dee 6200
    adds r1,r3,#0x0    @ 080f5df0 191c
    bl copy_bytes_by_halfword                @ 080f5df2 fff757f8
    adds r0,r4,#0x0    @ 080f5df6 201c
    pop {r4}                                 @ 080f5df8 10bc
    pop {r1}                                 @ 080f5dfa 02bc
    bx r1                                    @ 080f5dfc 0847
    .zero  0x2

@ Performs one MSVC/ANSI C rand() linear-congruential generator (LCG) step: next = prev * 214013 + 2531011. Returns (next >> 16) | (addend_lo16 << 16): high 16 bits of new state ORed with low 16 bits of addend shifted up. Leaf function (9 instructions). Called by FUN_080ef35c (0x080ef35c, prng wrapper).
@ 
@ Params: r0=u32 prev_state previous LCG state. Returns r0=u32 next LCG state (high 16 OR addend_lo16 packed).
@ 
@ Side effects: none (pure arithmetic).
@ 
@ Constants:
@ LCG_MULTIPLIER = 0x343fd (214013, MSVC rand() multiplier)
@ LCG_ADDEND = 0x269ec3 (2531011, MSVC rand() addend)
advance_lcg_rand_state:
    adds r1,r0,#0x0    @ 080f5e00 011c
    ldr r0, DAT_080f5e14                     @ 080f5e02 0448
    muls r0,r1    @ 080f5e04 4843
    ldr r1, DAT_080f5e18                     @ 080f5e06 0449
    adds r0,r0,r1    @ 080f5e08 4018
    lsls r1,r1,#0x10    @ 080f5e0a 0904
    lsrs r0,r0,#0x10    @ 080f5e0c 000c
    orrs r0,r1    @ 080f5e0e 0843
    bx lr                                    @ 080f5e10 7047
    .zero  0x2
DAT_080f5e14:
    .word  0x000343fd                     @ 080f5e14 fd430300
DAT_080f5e18:
    .word  0x00269ec3                     @ 080f5e18 c39e2600

@ Iterates over 128-entry OBJ shadow list (8-byte stride, base from [0x030001fc]) in parallel with OAM (base 0x07000000). For each entry pair: reads shadow[+4] halfword AND 0x3ff to get palette index pal_idx; if pal_idx is in [r0..r1], clears shadow[+0] and shadow[+2] to 0x0000 and writes 0x0c00 to shadow[+4] (OBJ disabled). Applies same clear to the corresponding OAM entry. Loop is unrolled to two checks per iteration (shadow list and OAM). indeg=0 (no static bl callers; dead-code or runtime-ptr).
@ 
@ Params: r0=u16 pal_idx_lo palette index lower bound [0..0x3ff], r1=u16 pal_idx_hi palette index upper bound [0..0x3ff]. Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [OBJ_shadow_list + matched*8 + 0]: written 0x0000
@ [OBJ_shadow_list + matched*8 + 2]: written 0x0000
@ [OBJ_shadow_list + matched*8 + 4]: written 0x0c00 (OBJ disabled)
@ [OAM + matched*8 + 0/2/4]: same pattern written
@ 
@ Constants:
@ OBJ_LIST_PTR = 0x030001fc (IWRAM OBJ shadow list base pointer slot)
@ OAM_BASE = 0x07000000
@ PAL_IDX_MASK = 0x3ff (10-bit palette index mask)
@ OBJ_DISABLED = 0x0c00 (OAM attr0 bits[11:10] = 11, disabled)
@ LIST_ENTRY_SIZE = 8 (bytes per entry)
clear_obj_shadow_by_palette_range:
    push {r4,r5,r6,r7,lr}                    @ 080f5e1c f0b5
    .hword 0x464f    @ 080f5e1e 4f46
    .hword 0x4646    @ 080f5e20 4646
    push {r6,r7}                             @ 080f5e22 c0b4
    lsls r0,r0,#0x10    @ 080f5e24 0004
    lsrs r5,r0,#0x10    @ 080f5e26 050c
    lsls r1,r1,#0x10    @ 080f5e28 0904
    lsrs r4,r1,#0x10    @ 080f5e2a 0c0c
    ldr r0, DAT_080f5e90                     @ 080f5e2c 1848
    ldr r0,[r0,#0x0]                         @ 080f5e2e 0068
    .hword 0x4680    @ 080f5e30 8046
    ldr r0, DAT_080f5e94                     @ 080f5e32 1848
    .hword 0x4684    @ 080f5e34 8446
    movs r0,#0x0    @ 080f5e36 0020
    movs r1,#0x0    @ 080f5e38 0021
    movs r2,#0xc0    @ 080f5e3a c022
    lsls r2,r2,#0x4    @ 080f5e3c 1201
    .hword 0x4691    @ 080f5e3e 9146
    movs r6,#0x7f    @ 080f5e40 7f26
LAB_080f5e42:
    .hword 0x4647    @ 080f5e42 4746
    adds r3,r7,r1    @ 080f5e44 7b18
    .hword 0x4662    @ 080f5e46 6246
    ldrh r7,[r3,#0x4]                        @ 080f5e48 9f88
    ands r2,r7    @ 080f5e4a 3a40
    cmp r5,r2                                @ 080f5e4c 9542
    bhi LAB_080f5e5e                         @ 080f5e4e 06d8
    cmp r2,r4                                @ 080f5e50 a242
    bhi LAB_080f5e5e                         @ 080f5e52 04d8
    strh r0,[r3,#0x0]                        @ 080f5e54 1880
    adds r3,#0x2    @ 080f5e56 0233
    strh r0,[r3,#0x0]                        @ 080f5e58 1880
    .hword 0x464a    @ 080f5e5a 4a46
    strh r2,[r3,#0x2]                        @ 080f5e5c 5a80
LAB_080f5e5e:
    movs r7,#0xe0    @ 080f5e5e e027
    lsls r7,r7,#0x13    @ 080f5e60 ff04
    adds r3,r1,r7    @ 080f5e62 cb19
    .hword 0x4662    @ 080f5e64 6246
    ldrh r7,[r3,#0x4]                        @ 080f5e66 9f88
    ands r2,r7    @ 080f5e68 3a40
    cmp r5,r2                                @ 080f5e6a 9542
    bhi LAB_080f5e7c                         @ 080f5e6c 06d8
    cmp r2,r4                                @ 080f5e6e a242
    bhi LAB_080f5e7c                         @ 080f5e70 04d8
    strh r0,[r3,#0x0]                        @ 080f5e72 1880
    adds r3,#0x2    @ 080f5e74 0233
    strh r0,[r3,#0x0]                        @ 080f5e76 1880
    .hword 0x464a    @ 080f5e78 4a46
    strh r2,[r3,#0x2]                        @ 080f5e7a 5a80
LAB_080f5e7c:
    adds r1,#0x8    @ 080f5e7c 0831
    subs r6,#0x1    @ 080f5e7e 013e
    cmp r6,#0x0                              @ 080f5e80 002e
    bge LAB_080f5e42                         @ 080f5e82 deda
    pop {r3,r4}                              @ 080f5e84 18bc
    .hword 0x4698    @ 080f5e86 9846
    .hword 0x46a1    @ 080f5e88 a146
    pop {r4,r5,r6,r7}                        @ 080f5e8a f0bc
    pop {r0}                                 @ 080f5e8c 01bc
    bx r0                                    @ 080f5e8e 0047
DAT_080f5e90:
    .word  0x030001fc                     @ 080f5e90 fc010003
DAT_080f5e94:
    .word  0x000003ff                     @ 080f5e94 ff030000

@ 遍历 OBJ 列表 [start_idx, end_idx), 将每个 8 字节条目的前 8 字节清零 (stmia + str), 再对条目内偏移 +5 和 +1 的字节做位域清除操作. 列表基址从 IWRAM 固定地址 0x030001fc (= gPrng+0x1bc) 加载, 每条目步长 = idx*8. 由 init_scene_obj_list (FUN_080f5ef4, 初始化全部 128 条目) 及 FUN_080f4adc (scene_duel_puzzle;sprite 场景复位) 调用, 用途是在场景切换或 OBJ 列表重建前批量重置条目状态. [SB-080f5e98-1] 条目 +5/+1 bit mask 操作语义待 runtime 验证.
clear_obj_list_entries_range:
    push {r4,r5,r6,r7,lr}                    @ 080f5e98 f0b5
    .hword 0x464f    @ 080f5e9a 4f46
    .hword 0x4646    @ 080f5e9c 4646
    push {r6,r7}                             @ 080f5e9e c0b4
    adds r4,r1,#0x0    @ 080f5ea0 0c1c
    adds r3,r0,#0x0    @ 080f5ea2 031c
    cmp r3,r4                                @ 080f5ea4 a342
    bge LAB_080f5ee4                         @ 080f5ea6 1dda
    ldr r6, DAT_080f5ef0                     @ 080f5ea8 114e
    movs r5,#0x0    @ 080f5eaa 0025
    movs r0,#0x4    @ 080f5eac 0420
    rsbs r0,r0,#0    @ 080f5eae 4042
    .hword 0x4680    @ 080f5eb0 8046
    movs r2,#0xc    @ 080f5eb2 0c22
    .hword 0x4694    @ 080f5eb4 9446
    movs r7,#0x2    @ 080f5eb6 0227
    .hword 0x46b9    @ 080f5eb8 b946
LAB_080f5eba:
    lsls r2,r3,#0x3    @ 080f5eba da00
    ldr r1,[r6,#0x0]                         @ 080f5ebc 3168
    adds r0,r1,r2    @ 080f5ebe 8818
    stmia r0!,{r5}                           @ 080f5ec0 20c0
    str r5,[r0,#0x0]                         @ 080f5ec2 0560
    adds r1,r1,r2    @ 080f5ec4 8918
    .hword 0x4660    @ 080f5ec6 6046
    ldrb r7,[r1,#0x5]                        @ 080f5ec8 4f79
    orrs r0,r7    @ 080f5eca 3843
    strb r0,[r1,#0x5]                        @ 080f5ecc 4871
    ldr r1,[r6,#0x0]                         @ 080f5ece 3168
    adds r1,r1,r2    @ 080f5ed0 8918
    .hword 0x4640    @ 080f5ed2 4046
    ldrb r2,[r1,#0x1]                        @ 080f5ed4 4a78
    ands r0,r2    @ 080f5ed6 1040
    .hword 0x464f    @ 080f5ed8 4f46
    orrs r0,r7    @ 080f5eda 3843
    strb r0,[r1,#0x1]                        @ 080f5edc 4870
    adds r3,#0x1    @ 080f5ede 0133
    cmp r3,r4                                @ 080f5ee0 a342
    blt LAB_080f5eba                         @ 080f5ee2 eadb
LAB_080f5ee4:
    pop {r3,r4}                              @ 080f5ee4 18bc
    .hword 0x4698    @ 080f5ee6 9846
    .hword 0x46a1    @ 080f5ee8 a146
    pop {r4,r5,r6,r7}                        @ 080f5eea f0bc
    pop {r0}                                 @ 080f5eec 01bc
    bx r0                                    @ 080f5eee 0047
DAT_080f5ef0:
    .word  0x030001fc                     @ 080f5ef0 fc010003

@ 初始化场景 OBJ 列表: 调用 clear_obj_list_entries_range(0, 0x80) 清零全部 128 条目, 然后在列表末尾写入容量标记 [base+0x400]=0x80 (capacity=128) 和计数标记 [base+0x401]=0 (count=0), 完成 OBJ 列表的空初始化. 由 reset_display_and_obj_vram (FUN_080f7674) 以及两个 scene_card_list palette/display 初始化函数调用, 是进入卡牌列表或调色板初始化场景前的必备前置步骤.
init_scene_obj_list:
    push {lr}                                @ 080f5ef4 00b5
    movs r0,#0x0    @ 080f5ef6 0020
    movs r1,#0x80    @ 080f5ef8 8021
    bl clear_obj_list_entries_range          @ 080f5efa fff7cdff
    ldr r2, PTR_gPrng_080f5f20               @ 080f5efe 084a
    movs r0,#0xde    @ 080f5f00 de20
    lsls r0,r0,#0x1    @ 080f5f02 4000
    adds r2,r2,r0    @ 080f5f04 1218
    ldr r0,[r2,#0x0]                         @ 080f5f06 1068
    movs r1,#0x80    @ 080f5f08 8021
    lsls r1,r1,#0x3    @ 080f5f0a c900
    adds r0,r0,r1    @ 080f5f0c 4018
    movs r3,#0x0    @ 080f5f0e 0023
    movs r1,#0x80    @ 080f5f10 8021
    strb r1,[r0,#0x0]                        @ 080f5f12 0170
    ldr r0,[r2,#0x0]                         @ 080f5f14 1068
    ldr r1, DAT_080f5f24                     @ 080f5f16 0349
    adds r0,r0,r1    @ 080f5f18 4018
    strb r3,[r0,#0x0]                        @ 080f5f1a 0370
    pop {r0}                                 @ 080f5f1c 01bc
    bx r0                                    @ 080f5f1e 0047
PTR_gPrng_080f5f20:
    .word  gPrng                          @ 080f5f20 40000003
DAT_080f5f24:
    .word  0x00000401                     @ 080f5f24 01040000

@ Sorts OBJ shadow list entries by priority. Reads OBJ shadow list base from [gPrng+0x1bc]; reads active entry count from [base+0x400] byte. Allocates 0x404 bytes on stack as temp buffer. Calls copy_bytes_by_halfword to copy count entries (8 bytes each) to stack buffer. Calls qsort with compare function pointer 0x080f5f91 (THUMB) to sort the buffer in-place. Writes sorted entries back to shadow list one by one. Frees stack allocation (+0x404). Called by sprite/scene_duel_puzzle frame driver (0x080f4adc) before OBJ list submission to ensure high-priority OBJ entries precede lower-priority ones.
@ 
@ Params: r0=void (all bases from literal pool). Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [gPrng+0x1bc -> shadow_list]: entries reordered by priority
@ stack: temporary 0x404-byte allocation for sort buffer
@ 
@ Constants:
@ OBJ_SHADOW_LIST_PTR = gPrng+0x1bc (IWRAM pointer slot)
@ ENTRY_COUNT_OFFSET = 0x400 (count stored at shadow_list+0x400)
@ ENTRY_SIZE = 8 (bytes per entry)
@ STACK_BUF_SIZE = 0x404 (bytes allocated on stack)
@ COMPARE_FN = 0x080f5f91 (THUMB compare function pointer)
sort_obj_shadow_list_by_priority:
    push {r4,r5,r6,r7,lr}                    @ 080f5f28 f0b5
    ldr r4, DAT_080f5f80                     @ 080f5f2a 154c
    add sp,r4                                @ 080f5f2c a544
    ldr r0, PTR_gPrng_080f5f84               @ 080f5f2e 1548
    movs r1,#0xde    @ 080f5f30 de21
    lsls r1,r1,#0x1    @ 080f5f32 4900
    adds r4,r0,r1    @ 080f5f34 4418
    ldr r1,[r4,#0x0]                         @ 080f5f36 2168
    movs r2,#0x80    @ 080f5f38 8022
    lsls r2,r2,#0x3    @ 080f5f3a d200
    adds r0,r1,r2    @ 080f5f3c 8818
    ldrb r6,[r0,#0x0]                        @ 080f5f3e 0678
    adds r2,#0x4    @ 080f5f40 0432
    .hword 0x4668    @ 080f5f42 6846
    bl copy_bytes_by_halfword                @ 080f5f44 fef7aeff
    ldr r3, DAT_080f5f88                     @ 080f5f48 0f4b
    .hword 0x4668    @ 080f5f4a 6846
    adds r1,r6,#0x0    @ 080f5f4c 311c
    movs r2,#0x8    @ 080f5f4e 0822
    bl qsort                                 @ 080f5f50 18f05efd
    movs r5,#0x0    @ 080f5f54 0025
    cmp r5,r6                                @ 080f5f56 b542
    bge LAB_080f5f74                         @ 080f5f58 0cda
    adds r7,r4,#0x0    @ 080f5f5a 271c
    .hword 0x466c    @ 080f5f5c 6c46
LAB_080f5f5e:
    lsls r1,r5,#0x3    @ 080f5f5e e900
    ldr r0,[r7,#0x0]                         @ 080f5f60 3868
    adds r0,r0,r1    @ 080f5f62 4018
    adds r1,r4,#0x0    @ 080f5f64 211c
    movs r2,#0x6    @ 080f5f66 0622
    bl copy_bytes_by_halfword                @ 080f5f68 fef79cff
    adds r4,#0x8    @ 080f5f6c 0834
    adds r5,#0x1    @ 080f5f6e 0135
    cmp r5,r6                                @ 080f5f70 b542
    blt LAB_080f5f5e                         @ 080f5f72 f4db
LAB_080f5f74:
    ldr r3, DAT_080f5f8c                     @ 080f5f74 054b
    add sp,r3                                @ 080f5f76 9d44
    pop {r4,r5,r6,r7}                        @ 080f5f78 f0bc
    pop {r0}                                 @ 080f5f7a 01bc
    bx r0                                    @ 080f5f7c 0047
    .zero  0x2
DAT_080f5f80:
    .word  0xfffffbfc                     @ 080f5f80 fcfbffff
PTR_gPrng_080f5f84:
    .word  gPrng                          @ 080f5f84 40000003
DAT_080f5f88:
    .word  0x080f5f91                     @ 080f5f88 915f0f08
DAT_080f5f8c:
    .word  0x00000404                     @ 080f5f8c 04040000
    ldrb r0,[r0,#0x5]                        @ 080f5f90 4079
    lsls r0,r0,#0x1c    @ 080f5f92 0007
    lsrs r0,r0,#0x1e    @ 080f5f94 800f
    ldrb r1,[r1,#0x5]                        @ 080f5f96 4979
    lsls r1,r1,#0x1c    @ 080f5f98 0907
    lsrs r1,r1,#0x1e    @ 080f5f9a 890f
    subs r0,r0,r1    @ 080f5f9c 401a
    bx lr                                    @ 080f5f9e 7047

@ Computes OAM affine matrix PA/PB/PC/PD from sin/cos lookup and scale, then writes into OBJ shadow list at affine slot r0. Loads sin values from rom_sin_table_q8 (0x09e5f8f0, 128 Q8 fixed-point entries) with 7-bit angle wrap: PB = sin[angle], PA = sin[(angle+0x20) & 0x7f] (cos = sin+90 deg), PC = sin[(angle+0x40) & 0x7f]. Affine matrix byte offset = affine_idx * 32 (4 OBJ * 8 bytes). Scale from r1 bits[15:12]: if scale_idx <= 7 divides by (scale+1) using __divsi3; if > 7 multiplies by (scale-8). Writes PA/PB/PC/PD halfwords to shadow list +6/+14/+22/+30 respectively (stride 8 per OBJ). indeg=0 (no static bl callers; dead-code or runtime-ptr).
@ 
@ Params: r0=u16 affine_matrix_idx OAM affine matrix index [0..31], r1=u16 angle_scale packed: bits[15:12]=scale_idx [0..15], bits[6:0]=angle [0..127]. Returns void (pop{r0};bx r0).
@ 
@ Side effects:
@ [OBJ_shadow_list + r0*32 + 6]:  PA halfword (cos(angle)/scale)
@ [OBJ_shadow_list + r0*32 + 14]: PB halfword (sin(angle)/scale)
@ [OBJ_shadow_list + r0*32 + 22]: PC halfword (sin(angle+180deg)/scale)
@ [OBJ_shadow_list + r0*32 + 30]: PD halfword (= PA)
@ 
@ Constants:
@ SIN_TABLE = 0x09e5f8f0 (rom_sin_table_q8, 128 Q8 fixed-point entries)
@ SIN_LUT_MASK = 0x7f (7-bit angle wrap)
@ AFFINE_STRIDE = 32 (4 OBJ * 8 bytes per affine matrix slot)
@ COS_PHASE = 0x20 (+32 entries = +90 degrees in 128-entry table)
@ PC_PHASE = 0x40 (+64 entries = +180 degrees)
@ PA_OFFSET = 6; PB_OFFSET = 14; PC_OFFSET = 22; PD_OFFSET = 30
write_obj_affine_from_sin_table:
    push {r4,r5,r6,r7,lr}                    @ 080f5fa0 f0b5
    .hword 0x4647    @ 080f5fa2 4746
    push {r7}                                @ 080f5fa4 80b4
    lsls r0,r0,#0x10    @ 080f5fa6 0004
    lsls r1,r1,#0x10    @ 080f5fa8 0904
    lsrs r1,r1,#0x10    @ 080f5faa 090c
    ldr r2, PTR_gPrng_080f6014               @ 080f5fac 194a
    movs r3,#0xde    @ 080f5fae de23
    lsls r3,r3,#0x1    @ 080f5fb0 5b00
    adds r2,r2,r3    @ 080f5fb2 d218
    ldr r2,[r2,#0x0]                         @ 080f5fb4 1268
    .hword 0x4690    @ 080f5fb6 9046
    ldr r4, DAT_080f6018                     @ 080f5fb8 174c
    movs r3,#0x7f    @ 080f5fba 7f23
    adds r2,r1,#0x0    @ 080f5fbc 0a1c
    ands r2,r3    @ 080f5fbe 1a40
    lsls r2,r2,#0x1    @ 080f5fc0 5200
    adds r2,r2,r4    @ 080f5fc2 1219
    ldrh r7,[r2,#0x0]                        @ 080f5fc4 1788
    adds r2,r1,#0x0    @ 080f5fc6 0a1c
    adds r2,#0x20    @ 080f5fc8 2032
    ands r2,r3    @ 080f5fca 1a40
    lsls r2,r2,#0x1    @ 080f5fcc 5200
    adds r2,r2,r4    @ 080f5fce 1219
    ldrh r5,[r2,#0x0]                        @ 080f5fd0 1588
    adds r2,r1,#0x0    @ 080f5fd2 0a1c
    adds r2,#0x40    @ 080f5fd4 4032
    ands r2,r3    @ 080f5fd6 1a40
    lsls r2,r2,#0x1    @ 080f5fd8 5200
    adds r2,r2,r4    @ 080f5fda 1219
    ldrh r6,[r2,#0x0]                        @ 080f5fdc 1688
    lsrs r0,r0,#0xb    @ 080f5fde c00a
    add r8,r0                                @ 080f5fe0 8044
    lsrs r1,r1,#0xc    @ 080f5fe2 090b
    cmp r1,#0x7                              @ 080f5fe4 0729
    bgt LAB_080f601c                         @ 080f5fe6 19dc
    lsls r0,r7,#0x10    @ 080f5fe8 3804
    asrs r0,r0,#0x10    @ 080f5fea 0014
    adds r4,r1,#0x1    @ 080f5fec 4c1c
    adds r1,r4,#0x0    @ 080f5fee 211c
    bl __divsi3                              @ 080f5ff0 18f008fb
    lsls r0,r0,#0x10    @ 080f5ff4 0004
    lsrs r7,r0,#0x10    @ 080f5ff6 070c
    lsls r0,r5,#0x10    @ 080f5ff8 2804
    asrs r0,r0,#0x10    @ 080f5ffa 0014
    adds r1,r4,#0x0    @ 080f5ffc 211c
    bl __divsi3                              @ 080f5ffe 18f001fb
    lsls r0,r0,#0x10    @ 080f6002 0004
    lsrs r5,r0,#0x10    @ 080f6004 050c
    lsls r0,r6,#0x10    @ 080f6006 3004
    asrs r0,r0,#0x10    @ 080f6008 0014
    adds r1,r4,#0x0    @ 080f600a 211c
    bl __divsi3                              @ 080f600c 18f0fafa
    b LAB_080f6038                           @ 080f6010 12e0
    .zero  0x2
PTR_gPrng_080f6014:
    .word  gPrng                          @ 080f6014 40000003
DAT_080f6018:
    .word  rom_sin_table_q8               @ 080f6018 f0f8e509
LAB_080f601c:
    lsls r0,r7,#0x10    @ 080f601c 3804
    asrs r0,r0,#0x10    @ 080f601e 0014
    subs r1,#0x8    @ 080f6020 0839
    muls r0,r1    @ 080f6022 4843
    lsls r0,r0,#0x10    @ 080f6024 0004
    lsrs r7,r0,#0x10    @ 080f6026 070c
    lsls r0,r5,#0x10    @ 080f6028 2804
    asrs r0,r0,#0x10    @ 080f602a 0014
    muls r0,r1    @ 080f602c 4843
    lsls r0,r0,#0x10    @ 080f602e 0004
    lsrs r5,r0,#0x10    @ 080f6030 050c
    lsls r0,r6,#0x10    @ 080f6032 3004
    asrs r0,r0,#0x10    @ 080f6034 0014
    muls r0,r1    @ 080f6036 4843
LAB_080f6038:
    lsls r0,r0,#0x10    @ 080f6038 0004
    lsrs r6,r0,#0x10    @ 080f603a 060c
    .hword 0x4640    @ 080f603c 4046
    strh r5,[r0,#0x6]                        @ 080f603e c580
    strh r7,[r0,#0xe]                        @ 080f6040 c781
    strh r6,[r0,#0x16]                       @ 080f6042 c682
    strh r5,[r0,#0x1e]                       @ 080f6044 c583
    pop {r3}                                 @ 080f6046 08bc
    .hword 0x4698    @ 080f6048 9846
    pop {r4,r5,r6,r7}                        @ 080f604a f0bc
    pop {r0}                                 @ 080f604c 01bc
    bx r0                                    @ 080f604e 0047
    ROM_INCBIN 0xf6050, 0x24

@ 将 OBJ affine 矩阵写入 OAM 影子缓冲区 (仅对角缩放, 无旋转). r0 低 21 位经 lsls/lsrs 提取后 >>11 = OBJ slot 索引; r1 = PA (X 轴缩放 Q8); r2 = PD (Y 轴缩放 Q8). 通过 gPrng+0x1bc 取得 OBJ 影子缓冲区基址, 加 slot_idx*8 字节得到目标 affine entry. 写入: [entry+0x6]=r1 (PA), [entry+0xe]=0 (PB=0), [entry+0x16]=0 (PC=0), [entry+0x1e]=r2 (PD). PB=PC=0 意味着无旋转, 仅 X/Y 独立缩放. 对应 GBA OAM affine 格式: 每 8 字节一个 halfword 参数, 跨 4 个 OAM 连续 entry. 2 个 caller: FUN_080f6adc (indeg=1, scene_duel_puzzle 解谜界面 OBJ scale 设置), FUN_080f6ec8 (scene_pack, pack 卡牌 OBJ scale 设置). Constants: gPrng+0x1bc: OBJ 影子缓冲区链表头指针 (0xde<<1=0x1bc); PA (offset+0x6), PB (offset+0xe), PC (offset+0x16), PD (offset+0x1e): GBA OAM affine 参数.
write_obj_affine_scale_diagonal:
    push {r4,lr}                             @ 080f6074 10b5
    lsls r0,r0,#0x10    @ 080f6076 0004
    ldr r3, PTR_gPrng_080f6098               @ 080f6078 074b
    movs r4,#0xde    @ 080f607a de24
    lsls r4,r4,#0x1    @ 080f607c 6400
    adds r3,r3,r4    @ 080f607e 1b19
    ldr r3,[r3,#0x0]                         @ 080f6080 1b68
    lsrs r0,r0,#0xb    @ 080f6082 c00a
    adds r3,r3,r0    @ 080f6084 1b18
    strh r1,[r3,#0x6]                        @ 080f6086 d980
    movs r0,#0x0    @ 080f6088 0020
    strh r0,[r3,#0xe]                        @ 080f608a d881
    strh r0,[r3,#0x16]                       @ 080f608c d882
    strh r2,[r3,#0x1e]                       @ 080f608e da83
    pop {r4}                                 @ 080f6090 10bc
    pop {r0}                                 @ 080f6092 01bc
    bx r0                                    @ 080f6094 0047
    .zero  0x2
PTR_gPrng_080f6098:
    .word  gPrng                          @ 080f6098 40000003

@ 计算旋转+缩放 OBJ affine 矩阵并写入 OAM 影子缓冲区. r0: u8 slot_index [0..N-1], ldrb 传入; 入口 lsls #0x10 + lsrs #0xb = slot*32 (entry 步长 0x20). r1 = scale 系数 Q8; r2 = 旋转角度索引 [0..127] (128 步正弦表). 函数从 rom_sin_table_q8 (128-entry Q8 正弦表) 查 3 个相位: sin(r2 & 0x7f) -> PA 基值; sin((r2+0x20) & 0x7f) -> PB 基值; sin((r2+0x40) & 0x7f) -> PD 基值. 各乘以 r1 (scale) 后算术右移 8 位得到 Q8 affine 系数. strh 写入 entry 偏移 0x6/0xe/0x16/0x1e. PC 取与 PB 对称位置. 与 write_obj_affine_scale_diagonal (0x080f6074) 为兄弟对: 本函数带旋转, 后者无旋转. 5 个 caller 均属 scene_pack 包裹/卡牌 zoom 动画流. Constants: gPrng+0x1bc (0xde<<1): OBJ 影子缓冲区基址指针; rom_sin_table_q8 (0x09e5f8f0): 128-entry Q8 正弦表 (已命名); 0x7f: 角度 mod 128 掩码; 0x20: 四分之一周期偏移 (128/4=32=0x20); PA/PB/PC/PD 偏移: 0x6/0xe/0x16/0x1e (GBA OAM affine 格式).
write_obj_affine_rot_scale:
    push {r4,r5,r6,r7,lr}                    @ 080f609c f0b5
    .hword 0x4647    @ 080f609e 4746
    push {r7}                                @ 080f60a0 80b4
    lsls r0,r0,#0x10    @ 080f60a2 0004
    lsls r1,r1,#0x10    @ 080f60a4 0904
    lsrs r1,r1,#0x10    @ 080f60a6 090c
    lsls r2,r2,#0x10    @ 080f60a8 1204
    lsrs r2,r2,#0x10    @ 080f60aa 120c
    ldr r3, PTR_gPrng_080f6108               @ 080f60ac 164b
    movs r4,#0xde    @ 080f60ae de24
    lsls r4,r4,#0x1    @ 080f60b0 6400
    adds r3,r3,r4    @ 080f60b2 1b19
    ldr r3,[r3,#0x0]                         @ 080f60b4 1b68
    .hword 0x4698    @ 080f60b6 9846
    ldr r6, DAT_080f610c                     @ 080f60b8 144e
    movs r4,#0x7f    @ 080f60ba 7f24
    adds r3,r2,#0x0    @ 080f60bc 131c
    ands r3,r4    @ 080f60be 2340
    lsls r3,r3,#0x1    @ 080f60c0 5b00
    adds r3,r3,r6    @ 080f60c2 9b19
    movs r7,#0x0    @ 080f60c4 0027
    ldrsh r5,[r3,r7]                         @ 080f60c6 dd5f
    adds r3,r2,#0x0    @ 080f60c8 131c
    adds r3,#0x20    @ 080f60ca 2033
    ands r3,r4    @ 080f60cc 2340
    lsls r3,r3,#0x1    @ 080f60ce 5b00
    adds r3,r3,r6    @ 080f60d0 9b19
    movs r7,#0x0    @ 080f60d2 0027
    ldrsh r3,[r3,r7]                         @ 080f60d4 db5f
    adds r2,#0x40    @ 080f60d6 4032
    ands r2,r4    @ 080f60d8 2240
    lsls r2,r2,#0x1    @ 080f60da 5200
    adds r2,r2,r6    @ 080f60dc 9219
    movs r4,#0x0    @ 080f60de 0024
    ldrsh r2,[r2,r4]                         @ 080f60e0 125f
    lsrs r0,r0,#0xb    @ 080f60e2 c00a
    add r8,r0                                @ 080f60e4 8044
    muls r5,r1    @ 080f60e6 4d43
    muls r3,r1    @ 080f60e8 4b43
    muls r2,r1    @ 080f60ea 4a43
    asrs r5,r5,#0x8    @ 080f60ec 2d12
    asrs r3,r3,#0x8    @ 080f60ee 1b12
    asrs r2,r2,#0x8    @ 080f60f0 1212
    .hword 0x4647    @ 080f60f2 4746
    strh r3,[r7,#0x6]                        @ 080f60f4 fb80
    strh r5,[r7,#0xe]                        @ 080f60f6 fd81
    strh r2,[r7,#0x16]                       @ 080f60f8 fa82
    strh r3,[r7,#0x1e]                       @ 080f60fa fb83
    pop {r3}                                 @ 080f60fc 08bc
    .hword 0x4698    @ 080f60fe 9846
    pop {r4,r5,r6,r7}                        @ 080f6100 f0bc
    pop {r0}                                 @ 080f6102 01bc
    bx r0                                    @ 080f6104 0047
    .zero  0x2
PTR_gPrng_080f6108:
    .word  gPrng                          @ 080f6108 40000003
DAT_080f610c:
    .word  rom_sin_table_q8               @ 080f610c f0f8e509

@ Writes sprite attribute pairs to gPrng OAM shadow buffer, with second pair scale field set to the signed negation of r2. Structurally symmetric with write_oam_entry_attr_pairs (0x080f6144); difference is r2 is sign-extended via lsls/asrs then negated with rsbs r2,r2,#0 before writing to [entry+0x16]. Used for affine transform scaling in horizontal/vertical flip scenarios. indeg=0, no static callers.
@ 
@ Constants:
@ - gPrng = 0x03000040 (OAM shadow buffer base register)
@ - SPRITE_TABLE_OFFSET = 0xde*2 = 0x1bc (sprite table byte offset in gPrng struct)
@ - ENTRY_SHIFT = 0xb (r0>>0xb = entry_index)
@ - OAM_ATTR1_X_OFF = 6, OAM_ATTR1_Y_OFF = 0xe
@ - OAM_ATTR2_HI_OFF = 0x16 (negated scale written here), OAM_ATTR2_LO_OFF = 0x1e
@ 
@ Inputs: r0=packed_key (upper 16 bits discarded; >>0xb gives sprite_entry_index [0..0x36]), r1=packed_attr1 lo16->[entry+0x6](attr1_x) hi16->[entry+0xe](attr1_y), r2=scale_value [0..0x7fff] (negated before store to [entry+0x16])
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [gPrng_sprite_table_ptr + entry_index + 0x6]: := r1[15:0] (attr1_x)
@ - [gPrng_sprite_table_ptr + entry_index + 0xe]: := r2[15:0] (attr1_y/attr2_lo original)
@ - [gPrng_sprite_table_ptr + entry_index + 0x16]: := -r2 (negated scale field)
@ - [gPrng_sprite_table_ptr + entry_index + 0x1e]: := r1[15:0] (attr1_x written again)
write_oam_entry_attr_pairs_neg_scale:
    push {r4,lr}                             @ 080f6110 10b5
    lsls r0,r0,#0x10    @ 080f6112 0004
    lsls r1,r1,#0x10    @ 080f6114 0904
    lsrs r1,r1,#0x10    @ 080f6116 090c
    lsls r2,r2,#0x10    @ 080f6118 1204
    lsrs r2,r2,#0x10    @ 080f611a 120c
    ldr r3, DWORD_080f6140                   @ 080f611c 084b
    movs r4,#0xde    @ 080f611e de24
    lsls r4,r4,#0x1    @ 080f6120 6400
    adds r3,r3,r4    @ 080f6122 1b19
    ldr r3,[r3,#0x0]                         @ 080f6124 1b68
    lsrs r0,r0,#0xb    @ 080f6126 c00a
    adds r3,r3,r0    @ 080f6128 1b18
    strh r1,[r3,#0x6]                        @ 080f612a d980
    strh r2,[r3,#0xe]                        @ 080f612c da81
    lsls r2,r2,#0x10    @ 080f612e 1204
    asrs r2,r2,#0x10    @ 080f6130 1214
    rsbs r2,r2,#0    @ 080f6132 5242
    strh r2,[r3,#0x16]                       @ 080f6134 da82
    strh r1,[r3,#0x1e]                       @ 080f6136 d983
    pop {r4}                                 @ 080f6138 10bc
    pop {r0}                                 @ 080f613a 01bc
    bx r0                                    @ 080f613c 0047
    .zero  0x2
DWORD_080f6140:
    .word  gPrng                          @ 080f6140 40000003

@ Write two attr halfword pairs into a gPrng sprite table entry. r0=packed_xy_low (>>0xb -> entry_index), r1=packed_attr_hi (hi16=attr1_x, lo16=attr1_y), r2=packed_attr2 (hi16=attr2_hi, lo16=attr2_lo). Writes: [entry+6]=r1>>16, [entry+0xe]=r1&0xFFFF, [entry+0x16]=r2>>16, [entry+0x1e]=r2&0xFFFF. Pure leaf, no bl calls. Constants: gPrng=0x03000040, sprite_table_offset=0xde*2=0x1bc, entry_shift=0xb, attr1_x_off=6, attr1_y_off=0xe, attr2_hi_off=0x16, attr2_lo_off=0x1e.
write_oam_entry_attr_pairs:
    push {r4,lr}                             @ 080f6144 10b5
    lsls r0,r0,#0x10    @ 080f6146 0004
    ldr r3, PTR_gPrng_080f6168               @ 080f6148 074b
    movs r4,#0xde    @ 080f614a de24
    lsls r4,r4,#0x1    @ 080f614c 6400
    adds r3,r3,r4    @ 080f614e 1b19
    ldr r3,[r3,#0x0]                         @ 080f6150 1b68
    lsrs r0,r0,#0xb    @ 080f6152 c00a
    adds r3,r3,r0    @ 080f6154 1b18
    lsrs r0,r1,#0x10    @ 080f6156 080c
    strh r0,[r3,#0x6]                        @ 080f6158 d880
    strh r1,[r3,#0xe]                        @ 080f615a d981
    lsrs r0,r2,#0x10    @ 080f615c 100c
    strh r0,[r3,#0x16]                       @ 080f615e d882
    strh r2,[r3,#0x1e]                       @ 080f6160 da83
    pop {r4}                                 @ 080f6162 10bc
    pop {r0}                                 @ 080f6164 01bc
    bx r0                                    @ 080f6166 0047
PTR_gPrng_080f6168:
    .word  gPrng                          @ 080f6168 40000003

@ Append one OAM entry to the buffer addressed by gPrng+0x1bc. r0 packs x in low16 and y in high16; r1 packs attr0 upper bits in its high byte and attr1 upper bits in its low byte; r2 supplies attr2. Merge y low8 and x low9, store the three halfwords at stride8, then increment the byte count at buffer+0x400. r1 encodes OBJ shape/size and other upper attribute bits, rather than a tile index.
write_oam_entry_from_packed_args:
    push {r4,r5,r6,lr}                       @ 080f616c 70b5
    .hword 0x4656    @ 080f616e 5646
    .hword 0x464d    @ 080f6170 4d46
    .hword 0x4644    @ 080f6172 4446
    push {r4,r5,r6}                          @ 080f6174 70b4
    lsls r1,r1,#0x10    @ 080f6176 0904
    lsrs r1,r1,#0x10    @ 080f6178 090c
    lsrs r3,r0,#0x10    @ 080f617a 030c
    .hword 0x4699    @ 080f617c 9946
    movs r6,#0xff    @ 080f617e ff26
    lsls r6,r6,#0x8    @ 080f6180 3602
    ands r6,r1    @ 080f6182 0e40
    lsls r1,r1,#0x8    @ 080f6184 0902
    ldr r4, DAT_080f61dc                     @ 080f6186 154c
    adds r3,r4,#0x0    @ 080f6188 231c
    ands r1,r3    @ 080f618a 1940
    lsls r1,r1,#0x10    @ 080f618c 0904
    lsrs r1,r1,#0x10    @ 080f618e 090c
    ldr r5, PTR_gPrng_080f61e0               @ 080f6190 134d
    .hword 0x46a8    @ 080f6192 a846
    movs r3,#0xde    @ 080f6194 de23
    lsls r3,r3,#0x1    @ 080f6196 5b00
    add r8,r3                                @ 080f6198 9844
    .hword 0x4644    @ 080f619a 4446
    ldr r5,[r4,#0x0]                         @ 080f619c 2568
    movs r3,#0x80    @ 080f619e 8023
    lsls r3,r3,#0x3    @ 080f61a0 db00
    .hword 0x469a    @ 080f61a2 9a46
    adds r3,r5,r3    @ 080f61a4 eb18
    ldrb r3,[r3,#0x0]                        @ 080f61a6 1b78
    lsls r4,r3,#0x3    @ 080f61a8 dc00
    adds r4,r4,r5    @ 080f61aa 6419
    movs r3,#0xff    @ 080f61ac ff23
    .hword 0x464d    @ 080f61ae 4d46
    ands r5,r3    @ 080f61b0 1d40
    orrs r6,r5    @ 080f61b2 2e43
    strh r6,[r4,#0x0]                        @ 080f61b4 2680
    lsls r0,r0,#0x17    @ 080f61b6 c005
    lsrs r0,r0,#0x17    @ 080f61b8 c00d
    orrs r1,r0    @ 080f61ba 0143
    strh r1,[r4,#0x2]                        @ 080f61bc 6180
    strh r2,[r4,#0x4]                        @ 080f61be a280
    .hword 0x4641    @ 080f61c0 4146
    ldr r0,[r1,#0x0]                         @ 080f61c2 0868
    add r0,r10                               @ 080f61c4 5044
    ldrb r1,[r0,#0x0]                        @ 080f61c6 0178
    adds r1,#0x1    @ 080f61c8 0131
    strb r1,[r0,#0x0]                        @ 080f61ca 0170
    pop {r3,r4,r5}                           @ 080f61cc 38bc
    .hword 0x4698    @ 080f61ce 9846
    .hword 0x46a1    @ 080f61d0 a146
    .hword 0x46aa    @ 080f61d2 aa46
    pop {r4,r5,r6}                           @ 080f61d4 70bc
    pop {r0}                                 @ 080f61d6 01bc
    bx r0                                    @ 080f61d8 0047
    .zero  0x2
DAT_080f61dc:
    .word  0xfffffe00                     @ 080f61dc 00feffff
PTR_gPrng_080f61e0:
    .word  gPrng                          @ 080f61e0 40000003

@ write_obj_attr_packed: writes one sprite entry (attr0/attr1/attr2) to OBJ attribute shadow buffer at gPrng+0x1bc (0x030001fc). r0 low16=attr0 (Y/shape/mode), r0 high16=attr_extra (X/size), r1=attr1_x, r2=attr2_tile. Applies 0xfffffe00 mask to attr0, writes 3 halfwords to 8-byte aligned slot, increments use-count byte at [entry+0x400]. Skips if count==0x80 (slot full). Called by batch/grid/conditional OBJ write paths; sibling of write_obj_attr_with_priority.
write_obj_attr_packed:
    push {r4,r5,r6,r7,lr}                    @ 080f61e4 f0b5
    .hword 0x4647    @ 080f61e6 4746
    push {r7}                                @ 080f61e8 80b4
    lsls r1,r1,#0x10    @ 080f61ea 0904
    lsrs r1,r1,#0x10    @ 080f61ec 090c
    lsls r2,r2,#0x10    @ 080f61ee 1204
    lsrs r2,r2,#0x10    @ 080f61f0 120c
    .hword 0x4690    @ 080f61f2 9046
    lsls r2,r0,#0x10    @ 080f61f4 0204
    lsrs r2,r2,#0x10    @ 080f61f6 120c
    .hword 0x4694    @ 080f61f8 9446
    lsrs r2,r0,#0x10    @ 080f61fa 020c
    movs r3,#0xff    @ 080f61fc ff23
    lsls r3,r3,#0x8    @ 080f61fe 1b02
    ands r3,r1    @ 080f6200 0b40
    lsls r1,r1,#0x8    @ 080f6202 0902
    ldr r4, DAT_080f6254                     @ 080f6204 134c
    adds r0,r4,#0x0    @ 080f6206 201c
    ands r1,r0    @ 080f6208 0140
    lsls r1,r1,#0x10    @ 080f620a 0904
    lsrs r6,r1,#0x10    @ 080f620c 0e0c
    ldr r0, PTR_gPrng_080f6258               @ 080f620e 1248
    movs r1,#0xde    @ 080f6210 de21
    lsls r1,r1,#0x1    @ 080f6212 4900
    adds r7,r0,r1    @ 080f6214 4718
    ldr r4,[r7,#0x0]                         @ 080f6216 3c68
    movs r5,#0x80    @ 080f6218 8025
    lsls r5,r5,#0x3    @ 080f621a ed00
    adds r0,r4,r5    @ 080f621c 6019
    ldrb r1,[r0,#0x0]                        @ 080f621e 0178
    cmp r1,#0x80                             @ 080f6220 8029
    beq LAB_080f624a                         @ 080f6222 12d0
    lsls r1,r1,#0x3    @ 080f6224 c900
    adds r1,r1,r4    @ 080f6226 0919
    movs r0,#0xff    @ 080f6228 ff20
    ands r2,r0    @ 080f622a 0240
    orrs r3,r2    @ 080f622c 1343
    orrs r3,r5    @ 080f622e 2b43
    strh r3,[r1,#0x0]                        @ 080f6230 0b80
    ldr r0, DAT_080f625c                     @ 080f6232 0a48
    .hword 0x4662    @ 080f6234 6246
    ands r0,r2    @ 080f6236 1040
    orrs r0,r6    @ 080f6238 3043
    strh r0,[r1,#0x2]                        @ 080f623a 4880
    .hword 0x4644    @ 080f623c 4446
    strh r4,[r1,#0x4]                        @ 080f623e 8c80
    ldr r0,[r7,#0x0]                         @ 080f6240 3868
    adds r0,r0,r5    @ 080f6242 4019
    ldrb r1,[r0,#0x0]                        @ 080f6244 0178
    adds r1,#0x1    @ 080f6246 0131
    strb r1,[r0,#0x0]                        @ 080f6248 0170
LAB_080f624a:
    pop {r3}                                 @ 080f624a 08bc
    .hword 0x4698    @ 080f624c 9846
    pop {r4,r5,r6,r7}                        @ 080f624e f0bc
    pop {r0}                                 @ 080f6250 01bc
    bx r0                                    @ 080f6252 0047
DAT_080f6254:
    .word  0xfffffe00                     @ 080f6254 00feffff
PTR_gPrng_080f6258:
    .word  gPrng                          @ 080f6258 40000003
DAT_080f625c:
    .word  0x000001ff                     @ 080f625c ff010000

@ Pack scene card sprite OAM writer (square+affine_double+mosaic). Dispatches x/y offsets for 15 direction codes, writes attr0/1/2 to gPrng sprite slot, increments two count bytes, calls write_obj_affine_rot_scale for affine matrix. attr0 = 0x0700 (shape=square, mode=affine_double, mosaic=on). One of four siblings: write_pack_obj_attr_by_dir_sq_mosaic / write_pack_obj_attr_by_dir_tall_mosaic / write_pack_obj_attr_by_dir_tall_diag / write_pack_obj_attr_by_dir_sq_pairs.
@ 
@ Constants:
@ - ATTR0_SQ_AFF_MOSAIC = 0x0700 (shape=0b00=square, mode=0b11=affine_double, mosaic=1)
@ - MAX_SPRITE_SENTINEL = 0x80 (slot ptr == 0x80 -> skip)
@ - SUB_TYPE_SKIP = 0x20 (sub_type == 0x20 -> skip)
@ - SLOT_OFFSET = 0x1bc (gPrng sprite slot ptr offset, 0xde*2)
@ - STRIDE_OFFSET = 0x401 (count byte offset, DAT_080f644c)
@ - X_MASK = 0x1ff (attr1 x coord mask, DAT_080f6448)
write_pack_obj_attr_by_dir_sq_mosaic:
    push {r4,r5,r6,r7,lr}                    @ 080f6260 f0b5
    .hword 0x4657    @ 080f6262 5746
    .hword 0x464e    @ 080f6264 4e46
    .hword 0x4645    @ 080f6266 4546
    push {r5,r6,r7}                          @ 080f6268 e0b4
    sub sp,#0x4                              @ 080f626a 81b0
    lsls r1,r1,#0x10    @ 080f626c 0904
    lsrs r4,r1,#0x10    @ 080f626e 0c0c
    .hword 0x46a0    @ 080f6270 a046
    lsls r2,r2,#0x10    @ 080f6272 1204
    lsrs r2,r2,#0x10    @ 080f6274 120c
    str r2,[sp,#0x0]                         @ 080f6276 0092
    lsls r1,r0,#0x10    @ 080f6278 0104
    lsrs r7,r1,#0x10    @ 080f627a 0f0c
    lsrs r6,r0,#0x10    @ 080f627c 060c
    movs r0,#0xff    @ 080f627e ff20
    lsls r0,r0,#0x8    @ 080f6280 0002
    .hword 0x4684    @ 080f6282 8446
    .hword 0x4661    @ 080f6284 6146
    ands r1,r4    @ 080f6286 2140
    .hword 0x468c    @ 080f6288 8c46
    lsls r0,r4,#0x8    @ 080f628a 2002
    ldr r2, DAT_080f62e0                     @ 080f628c 144a
    adds r1,r2,#0x0    @ 080f628e 111c
    ands r0,r1    @ 080f6290 0840
    lsls r0,r0,#0x10    @ 080f6292 0004
    lsrs r0,r0,#0x10    @ 080f6294 000c
    .hword 0x4681    @ 080f6296 8146
    lsrs r5,r3,#0x10    @ 080f6298 1d0c
    .hword 0x46aa    @ 080f629a aa46
    lsls r3,r3,#0x10    @ 080f629c 1b04
    lsrs r3,r3,#0x10    @ 080f629e 1b0c
    ldr r1, PTR_gPrng_080f62e4               @ 080f62a0 1049
    movs r2,#0xde    @ 080f62a2 de22
    lsls r2,r2,#0x1    @ 080f62a4 5200
    adds r0,r1,r2    @ 080f62a6 8818
    ldr r2,[r0,#0x0]                         @ 080f62a8 0268
    movs r5,#0x80    @ 080f62aa 8025
    lsls r5,r5,#0x3    @ 080f62ac ed00
    adds r0,r2,r5    @ 080f62ae 5019
    ldrb r0,[r0,#0x0]                        @ 080f62b0 0078
    cmp r0,#0x80                             @ 080f62b2 8028
    bne LAB_080f62b8                         @ 080f62b4 00d1
    b LAB_080f6438                           @ 080f62b6 bfe0
LAB_080f62b8:
    adds r5,#0x1    @ 080f62b8 0135
    adds r0,r2,r5    @ 080f62ba 5019
    ldrb r0,[r0,#0x0]                        @ 080f62bc 0078
    cmp r0,#0x20                             @ 080f62be 2028
    bne LAB_080f62c4                         @ 080f62c0 00d1
    b LAB_080f6438                           @ 080f62c2 b9e0
LAB_080f62c4:
    ldr r0, DAT_080f62e8                     @ 080f62c4 0848
    cmp r4,r0                                @ 080f62c6 8442
    beq LAB_080f6382                         @ 080f62c8 5bd0
    cmp r4,r0                                @ 080f62ca 8442
    bgt LAB_080f62fa                         @ 080f62cc 15dc
    cmp r4,#0x80                             @ 080f62ce 802c
    beq LAB_080f639c                         @ 080f62d0 64d0
    cmp r4,#0x80                             @ 080f62d2 802c
    bgt LAB_080f62ec                         @ 080f62d4 0adc
    cmp r4,#0x0                              @ 080f62d6 002c
    beq LAB_080f6338                         @ 080f62d8 2ed0
    cmp r4,#0x40                             @ 080f62da 402c
    beq LAB_080f6366                         @ 080f62dc 43d0
    b LAB_080f63ce                           @ 080f62de 76e0
DAT_080f62e0:
    .word  0xfffffe00                     @ 080f62e0 00feffff
PTR_gPrng_080f62e4:
    .word  gPrng                          @ 080f62e4 40000003
DAT_080f62e8:
    .word  0x00004040                     @ 080f62e8 40400000
LAB_080f62ec:
    cmp r4,#0xc0                             @ 080f62ec c02c
    beq LAB_080f63be                         @ 080f62ee 66d0
    movs r0,#0x80    @ 080f62f0 8020
    lsls r0,r0,#0x7    @ 080f62f2 c001
    cmp r4,r0                                @ 080f62f4 8442
    beq LAB_080f635a                         @ 080f62f6 30d0
    b LAB_080f63ce                           @ 080f62f8 69e0
LAB_080f62fa:
    movs r0,#0x80    @ 080f62fa 8020
    lsls r0,r0,#0x8    @ 080f62fc 0002
    cmp r4,r0                                @ 080f62fe 8442
    beq LAB_080f6342                         @ 080f6300 1fd0
    cmp r4,r0                                @ 080f6302 8442
    bgt LAB_080f6316                         @ 080f6304 07dc
    movs r0,#0x81    @ 080f6306 8120
    lsls r0,r0,#0x7    @ 080f6308 c001
    cmp r4,r0                                @ 080f630a 8442
    beq LAB_080f638e                         @ 080f630c 3fd0
    adds r0,#0x40    @ 080f630e 4030
    cmp r4,r0                                @ 080f6310 8442
    beq LAB_080f63b0                         @ 080f6312 4dd0
    b LAB_080f63ce                           @ 080f6314 5be0
LAB_080f6316:
    ldr r0, DAT_080f6328                     @ 080f6316 0448
    cmp r4,r0                                @ 080f6318 8442
    beq LAB_080f6374                         @ 080f631a 2bd0
    cmp r4,r0                                @ 080f631c 8442
    bgt LAB_080f632c                         @ 080f631e 05dc
    subs r0,#0x40    @ 080f6320 4038
    cmp r4,r0                                @ 080f6322 8442
    beq LAB_080f634e                         @ 080f6324 13d0
    b LAB_080f63ce                           @ 080f6326 52e0
DAT_080f6328:
    .word  0x00008080                     @ 080f6328 80800000
LAB_080f632c:
    ldr r0, DAT_080f6334                     @ 080f632c 0148
    cmp r8,r0                                @ 080f632e 8045
    beq LAB_080f63aa                         @ 080f6330 3bd0
    b LAB_080f63ce                           @ 080f6332 4ce0
DAT_080f6334:
    .word  0x000080c0                     @ 080f6334 c0800000
LAB_080f6338:
    subs r0,r7,#0x4    @ 080f6338 381f
    lsls r0,r0,#0x10    @ 080f633a 0004
    lsrs r7,r0,#0x10    @ 080f633c 070c
    subs r0,r6,#0x4    @ 080f633e 301f
    b LAB_080f63ca                           @ 080f6340 43e0
LAB_080f6342:
    subs r0,r7,#0x4    @ 080f6342 381f
    lsls r0,r0,#0x10    @ 080f6344 0004
    lsrs r7,r0,#0x10    @ 080f6346 070c
    adds r0,r6,#0x0    @ 080f6348 301c
    subs r0,#0x8    @ 080f634a 0838
    b LAB_080f63ca                           @ 080f634c 3de0
LAB_080f634e:
    subs r0,r7,#0x4    @ 080f634e 381f
    lsls r0,r0,#0x10    @ 080f6350 0004
    lsrs r7,r0,#0x10    @ 080f6352 070c
    adds r0,r6,#0x0    @ 080f6354 301c
    subs r0,#0x10    @ 080f6356 1038
    b LAB_080f63ca                           @ 080f6358 37e0
LAB_080f635a:
    adds r0,r7,#0x0    @ 080f635a 381c
    subs r0,#0x8    @ 080f635c 0838
    lsls r0,r0,#0x10    @ 080f635e 0004
    lsrs r7,r0,#0x10    @ 080f6360 070c
    subs r0,r6,#0x4    @ 080f6362 301f
    b LAB_080f63ca                           @ 080f6364 31e0
LAB_080f6366:
    adds r0,r7,#0x0    @ 080f6366 381c
    subs r0,#0x8    @ 080f6368 0838
    lsls r0,r0,#0x10    @ 080f636a 0004
    lsrs r7,r0,#0x10    @ 080f636c 070c
    adds r0,r6,#0x0    @ 080f636e 301c
    subs r0,#0x8    @ 080f6370 0838
    b LAB_080f63ca                           @ 080f6372 2ae0
LAB_080f6374:
    adds r0,r7,#0x0    @ 080f6374 381c
    subs r0,#0x8    @ 080f6376 0838
    lsls r0,r0,#0x10    @ 080f6378 0004
    lsrs r7,r0,#0x10    @ 080f637a 070c
    adds r0,r6,#0x0    @ 080f637c 301c
    subs r0,#0x10    @ 080f637e 1038
    b LAB_080f63ca                           @ 080f6380 23e0
LAB_080f6382:
    adds r0,r7,#0x0    @ 080f6382 381c
    subs r0,#0x10    @ 080f6384 1038
    lsls r0,r0,#0x10    @ 080f6386 0004
    lsrs r7,r0,#0x10    @ 080f6388 070c
    subs r0,r6,#0x4    @ 080f638a 301f
    b LAB_080f63ca                           @ 080f638c 1de0
LAB_080f638e:
    adds r0,r7,#0x0    @ 080f638e 381c
    subs r0,#0x10    @ 080f6390 1038
    lsls r0,r0,#0x10    @ 080f6392 0004
    lsrs r7,r0,#0x10    @ 080f6394 070c
    adds r0,r6,#0x0    @ 080f6396 301c
    subs r0,#0x8    @ 080f6398 0838
    b LAB_080f63ca                           @ 080f639a 16e0
LAB_080f639c:
    adds r0,r7,#0x0    @ 080f639c 381c
    subs r0,#0x10    @ 080f639e 1038
    lsls r0,r0,#0x10    @ 080f63a0 0004
    lsrs r7,r0,#0x10    @ 080f63a2 070c
    adds r0,r6,#0x0    @ 080f63a4 301c
    subs r0,#0x10    @ 080f63a6 1038
    b LAB_080f63ca                           @ 080f63a8 0fe0
LAB_080f63aa:
    adds r0,r7,#0x0    @ 080f63aa 381c
    subs r0,#0x10    @ 080f63ac 1038
    b LAB_080f63c2                           @ 080f63ae 08e0
LAB_080f63b0:
    adds r0,r7,#0x0    @ 080f63b0 381c
    subs r0,#0x20    @ 080f63b2 2038
    lsls r0,r0,#0x10    @ 080f63b4 0004
    lsrs r7,r0,#0x10    @ 080f63b6 070c
    adds r0,r6,#0x0    @ 080f63b8 301c
    subs r0,#0x10    @ 080f63ba 1038
    b LAB_080f63ca                           @ 080f63bc 05e0
LAB_080f63be:
    adds r0,r7,#0x0    @ 080f63be 381c
    subs r0,#0x20    @ 080f63c0 2038
LAB_080f63c2:
    lsls r0,r0,#0x10    @ 080f63c2 0004
    lsrs r7,r0,#0x10    @ 080f63c4 070c
    adds r0,r6,#0x0    @ 080f63c6 301c
    subs r0,#0x20    @ 080f63c8 2038
LAB_080f63ca:
    lsls r0,r0,#0x10    @ 080f63ca 0004
    lsrs r6,r0,#0x10    @ 080f63cc 060c
LAB_080f63ce:
    movs r0,#0xde    @ 080f63ce de20
    lsls r0,r0,#0x1    @ 080f63d0 4000
    adds r5,r1,r0    @ 080f63d2 0d18
    ldr r1,[r5,#0x0]                         @ 080f63d4 2968
    movs r2,#0x80    @ 080f63d6 8022
    lsls r2,r2,#0x3    @ 080f63d8 d200
    .hword 0x4690    @ 080f63da 9046
    adds r0,r1,r2    @ 080f63dc 8818
    ldrb r0,[r0,#0x0]                        @ 080f63de 0078
    lsls r2,r0,#0x3    @ 080f63e0 c200
    adds r2,r2,r1    @ 080f63e2 5218
    movs r0,#0xff    @ 080f63e4 ff20
    ands r6,r0    @ 080f63e6 0640
    .hword 0x4660    @ 080f63e8 6046
    orrs r0,r6    @ 080f63ea 3043
    .hword 0x4684    @ 080f63ec 8446
    movs r1,#0xe0    @ 080f63ee e021
    lsls r1,r1,#0x3    @ 080f63f0 c900
    adds r0,r1,#0x0    @ 080f63f2 081c
    .hword 0x4661    @ 080f63f4 6146
    orrs r1,r0    @ 080f63f6 0143
    strh r1,[r2,#0x0]                        @ 080f63f8 1180
    ldr r0, DAT_080f6448                     @ 080f63fa 1348
    ands r7,r0    @ 080f63fc 0740
    .hword 0x4648    @ 080f63fe 4846
    orrs r7,r0    @ 080f6400 0743
    ldr r0,[r5,#0x0]                         @ 080f6402 2868
    ldr r4, DAT_080f644c                     @ 080f6404 114c
    adds r0,r0,r4    @ 080f6406 0019
    ldrb r0,[r0,#0x0]                        @ 080f6408 0078
    lsls r0,r0,#0x9    @ 080f640a 4002
    orrs r7,r0    @ 080f640c 0743
    strh r7,[r2,#0x2]                        @ 080f640e 5780
    .hword 0x4669    @ 080f6410 6946
    ldrh r1,[r1,#0x0]                        @ 080f6412 0988
    strh r1,[r2,#0x4]                        @ 080f6414 9180
    ldr r0,[r5,#0x0]                         @ 080f6416 2868
    adds r0,r0,r4    @ 080f6418 0019
    ldrb r0,[r0,#0x0]                        @ 080f641a 0078
    .hword 0x4651    @ 080f641c 5146
    adds r2,r3,#0x0    @ 080f641e 1a1c
    bl write_obj_affine_rot_scale            @ 080f6420 fff73cfe
    ldr r0,[r5,#0x0]                         @ 080f6424 2868
    add r0,r8                                @ 080f6426 4044
    ldrb r1,[r0,#0x0]                        @ 080f6428 0178
    adds r1,#0x1    @ 080f642a 0131
    strb r1,[r0,#0x0]                        @ 080f642c 0170
    ldr r0,[r5,#0x0]                         @ 080f642e 2868
    adds r0,r0,r4    @ 080f6430 0019
    ldrb r1,[r0,#0x0]                        @ 080f6432 0178
    adds r1,#0x1    @ 080f6434 0131
    strb r1,[r0,#0x0]                        @ 080f6436 0170
LAB_080f6438:
    add sp,#0x4                              @ 080f6438 01b0
    pop {r3,r4,r5}                           @ 080f643a 38bc
    .hword 0x4698    @ 080f643c 9846
    .hword 0x46a1    @ 080f643e a146
    .hword 0x46aa    @ 080f6440 aa46
    pop {r4,r5,r6,r7}                        @ 080f6442 f0bc
    pop {r0}                                 @ 080f6444 01bc
    bx r0                                    @ 080f6446 0047
DAT_080f6448:
    .word  0x000001ff                     @ 080f6448 ff010000
DAT_080f644c:
    .word  0x00000401                     @ 080f644c 01040000

@ Append one8bpp OAM entry unless the shadow count is0x80. r0 supplies X in low16 and Y in high16, masked to9/8 bits. u16(r1) high byte supplies attr0 flags and bits7:1 supply attr1 bits15:9 (bit0 ignored); attr0 bit13 is always set. u16(r2) bits11:10 supply priority and low9 tile bits are shifted left1 into attr2. Read the shadow pointer through gPrng+0x1bc and increment its count at+0x400. No r3 argument is consumed.
write_oam_entry_with_tile_inc:
    push {r4,r5,r6,r7,lr}                    @ 080f6450 f0b5
    lsls r1,r1,#0x10    @ 080f6452 0904
    lsrs r1,r1,#0x10    @ 080f6454 090c
    lsls r2,r2,#0x10    @ 080f6456 1204
    lsrs r6,r2,#0x10    @ 080f6458 160c
    lsls r2,r0,#0x10    @ 080f645a 0204
    lsrs r7,r2,#0x10    @ 080f645c 170c
    lsrs r4,r0,#0x10    @ 080f645e 040c
    movs r3,#0xff    @ 080f6460 ff23
    lsls r3,r3,#0x8    @ 080f6462 1b02
    ands r3,r1    @ 080f6464 0b40
    lsls r1,r1,#0x8    @ 080f6466 0902
    ldr r2, DAT_080f64d0                     @ 080f6468 194a
    adds r0,r2,#0x0    @ 080f646a 101c
    ands r1,r0    @ 080f646c 0140
    lsls r1,r1,#0x10    @ 080f646e 0904
    lsrs r5,r1,#0x10    @ 080f6470 0d0c
    ldr r0, PTR_gPrng_080f64d4               @ 080f6472 1848
    movs r1,#0xde    @ 080f6474 de21
    lsls r1,r1,#0x1    @ 080f6476 4900
    adds r1,r1,r0    @ 080f6478 0918
    .hword 0x468c    @ 080f647a 8c46
    ldr r1,[r1,#0x0]                         @ 080f647c 0968
    movs r2,#0x80    @ 080f647e 8022
    lsls r2,r2,#0x3    @ 080f6480 d200
    adds r0,r1,r2    @ 080f6482 8818
    ldrb r2,[r0,#0x0]                        @ 080f6484 0278
    cmp r2,#0x80                             @ 080f6486 802a
    beq LAB_080f64c8                         @ 080f6488 1ed0
    lsls r2,r2,#0x3    @ 080f648a d200
    adds r2,r2,r1    @ 080f648c 5218
    movs r0,#0xff    @ 080f648e ff20
    ands r4,r0    @ 080f6490 0440
    orrs r3,r4    @ 080f6492 2343
    movs r1,#0x80    @ 080f6494 8021
    lsls r1,r1,#0x6    @ 080f6496 8901
    adds r0,r1,#0x0    @ 080f6498 081c
    orrs r3,r0    @ 080f649a 0343
    strh r3,[r2,#0x0]                        @ 080f649c 1380
    ldr r3, DAT_080f64d8                     @ 080f649e 0e4b
    adds r0,r7,#0x0    @ 080f64a0 381c
    ands r0,r3    @ 080f64a2 1840
    orrs r0,r5    @ 080f64a4 2843
    strh r0,[r2,#0x2]                        @ 080f64a6 5080
    movs r1,#0xc0    @ 080f64a8 c021
    lsls r1,r1,#0x4    @ 080f64aa 0901
    ands r1,r6    @ 080f64ac 3140
    adds r0,r6,#0x0    @ 080f64ae 301c
    ands r0,r3    @ 080f64b0 1840
    lsls r0,r0,#0x1    @ 080f64b2 4000
    orrs r1,r0    @ 080f64b4 0143
    strh r1,[r2,#0x4]                        @ 080f64b6 9180
    .hword 0x4662    @ 080f64b8 6246
    ldr r0,[r2,#0x0]                         @ 080f64ba 1068
    movs r1,#0x80    @ 080f64bc 8021
    lsls r1,r1,#0x3    @ 080f64be c900
    adds r0,r0,r1    @ 080f64c0 4018
    ldrb r1,[r0,#0x0]                        @ 080f64c2 0178
    adds r1,#0x1    @ 080f64c4 0131
    strb r1,[r0,#0x0]                        @ 080f64c6 0170
LAB_080f64c8:
    pop {r4,r5,r6,r7}                        @ 080f64c8 f0bc
    pop {r0}                                 @ 080f64ca 01bc
    bx r0                                    @ 080f64cc 0047
    .zero  0x2
DAT_080f64d0:
    .word  0xfffffe00                     @ 080f64d0 00feffff
PTR_gPrng_080f64d4:
    .word  gPrng                          @ 080f64d4 40000003
DAT_080f64d8:
    .word  0x000001ff                     @ 080f64d8 ff010000

@ Emit256-color OBJ attributes for play_player_zone_card_refresh_effect. r0 packs x/y; r1 supplies shape/size flags, r2 tile/priority and r3 attr1 flags. Get OAM base through gPrng+0x1bc; exit when its slot byte at+0x400 is0x80. attr0=(y&0xff)|(r1&0xff00)|0x2000; attr1=(x&0x1ff)|((r1<<8)&0xfe00)|u16(r3); attr2=(r2&0xc00)|((r2&0x1ff)<<1). Write the selected8-byte entry and increment the slot byte.
write_obj_attr_256color_affine:
    push {r4,r5,r6,r7,lr}                    @ 080f64dc f0b5
    .hword 0x4647    @ 080f64de 4746
    push {r7}                                @ 080f64e0 80b4
    lsls r1,r1,#0x10    @ 080f64e2 0904
    lsrs r1,r1,#0x10    @ 080f64e4 090c
    lsls r2,r2,#0x10    @ 080f64e6 1204
    lsrs r6,r2,#0x10    @ 080f64e8 160c
    lsls r3,r3,#0x10    @ 080f64ea 1b04
    lsrs r3,r3,#0x10    @ 080f64ec 1b0c
    .hword 0x469c    @ 080f64ee 9c46
    lsls r2,r0,#0x10    @ 080f64f0 0204
    lsrs r7,r2,#0x10    @ 080f64f2 170c
    lsrs r4,r0,#0x10    @ 080f64f4 040c
    movs r3,#0xff    @ 080f64f6 ff23
    lsls r3,r3,#0x8    @ 080f64f8 1b02
    ands r3,r1    @ 080f64fa 0b40
    lsls r1,r1,#0x8    @ 080f64fc 0902
    ldr r2, DAT_080f656c                     @ 080f64fe 1b4a
    adds r0,r2,#0x0    @ 080f6500 101c
    ands r1,r0    @ 080f6502 0140
    lsls r1,r1,#0x10    @ 080f6504 0904
    lsrs r5,r1,#0x10    @ 080f6506 0d0c
    ldr r0, PTR_gPrng_080f6570               @ 080f6508 1948
    movs r1,#0xde    @ 080f650a de21
    lsls r1,r1,#0x1    @ 080f650c 4900
    adds r1,r1,r0    @ 080f650e 0918
    .hword 0x4688    @ 080f6510 8846
    ldr r1,[r1,#0x0]                         @ 080f6512 0968
    movs r2,#0x80    @ 080f6514 8022
    lsls r2,r2,#0x3    @ 080f6516 d200
    adds r0,r1,r2    @ 080f6518 8818
    ldrb r2,[r0,#0x0]                        @ 080f651a 0278
    cmp r2,#0x80                             @ 080f651c 802a
    beq LAB_080f6562                         @ 080f651e 20d0
    lsls r2,r2,#0x3    @ 080f6520 d200
    adds r2,r2,r1    @ 080f6522 5218
    movs r0,#0xff    @ 080f6524 ff20
    ands r4,r0    @ 080f6526 0440
    orrs r3,r4    @ 080f6528 2343
    movs r1,#0x80    @ 080f652a 8021
    lsls r1,r1,#0x6    @ 080f652c 8901
    adds r0,r1,#0x0    @ 080f652e 081c
    orrs r3,r0    @ 080f6530 0343
    strh r3,[r2,#0x0]                        @ 080f6532 1380
    ldr r3, DAT_080f6574                     @ 080f6534 0f4b
    adds r0,r7,#0x0    @ 080f6536 381c
    ands r0,r3    @ 080f6538 1840
    orrs r0,r5    @ 080f653a 2843
    .hword 0x4661    @ 080f653c 6146
    orrs r0,r1    @ 080f653e 0843
    strh r0,[r2,#0x2]                        @ 080f6540 5080
    movs r1,#0xc0    @ 080f6542 c021
    lsls r1,r1,#0x4    @ 080f6544 0901
    ands r1,r6    @ 080f6546 3140
    adds r0,r6,#0x0    @ 080f6548 301c
    ands r0,r3    @ 080f654a 1840
    lsls r0,r0,#0x1    @ 080f654c 4000
    orrs r1,r0    @ 080f654e 0143
    strh r1,[r2,#0x4]                        @ 080f6550 9180
    .hword 0x4642    @ 080f6552 4246
    ldr r0,[r2,#0x0]                         @ 080f6554 1068
    movs r1,#0x80    @ 080f6556 8021
    lsls r1,r1,#0x3    @ 080f6558 c900
    adds r0,r0,r1    @ 080f655a 4018
    ldrb r1,[r0,#0x0]                        @ 080f655c 0178
    adds r1,#0x1    @ 080f655e 0131
    strb r1,[r0,#0x0]                        @ 080f6560 0170
LAB_080f6562:
    pop {r3}                                 @ 080f6562 08bc
    .hword 0x4698    @ 080f6564 9846
    pop {r4,r5,r6,r7}                        @ 080f6566 f0bc
    pop {r0}                                 @ 080f6568 01bc
    bx r0                                    @ 080f656a 0047
DAT_080f656c:
    .word  0xfffffe00                     @ 080f656c 00feffff
PTR_gPrng_080f6570:
    .word  gPrng                          @ 080f6570 40000003
DAT_080f6574:
    .word  0x000001ff                     @ 080f6574 ff010000

@ write_obj_attr_with_priority: priority/affine variant of write_obj_attr_packed (0x080f61e4). Same OBJ shadow buffer at gPrng+0x1bc; same 3-halfword write structure. Key difference: attr0 synthesis ORs 0x2400 (bit10=double-size/R/S, bit13=affine flag). r0 low16=attr0, r0 high16=attr_extra, r1=attr1_x, r2=attr2_tile. Increments use-count byte at [entry+0x400]. Unique caller: FUN_08107b90 (OBJ mode dispatch, priority/affine path).
write_obj_attr_with_priority:
    push {r4,r5,r6,r7,lr}                    @ 080f6578 f0b5
    lsls r1,r1,#0x10    @ 080f657a 0904
    lsrs r1,r1,#0x10    @ 080f657c 090c
    lsls r2,r2,#0x10    @ 080f657e 1204
    lsrs r6,r2,#0x10    @ 080f6580 160c
    lsls r2,r0,#0x10    @ 080f6582 0204
    lsrs r7,r2,#0x10    @ 080f6584 170c
    lsrs r4,r0,#0x10    @ 080f6586 040c
    movs r3,#0xff    @ 080f6588 ff23
    lsls r3,r3,#0x8    @ 080f658a 1b02
    ands r3,r1    @ 080f658c 0b40
    lsls r1,r1,#0x8    @ 080f658e 0902
    ldr r2, DAT_080f65f8                     @ 080f6590 194a
    adds r0,r2,#0x0    @ 080f6592 101c
    ands r1,r0    @ 080f6594 0140
    lsls r1,r1,#0x10    @ 080f6596 0904
    lsrs r5,r1,#0x10    @ 080f6598 0d0c
    ldr r0, PTR_gPrng_080f65fc               @ 080f659a 1848
    movs r1,#0xde    @ 080f659c de21
    lsls r1,r1,#0x1    @ 080f659e 4900
    adds r1,r1,r0    @ 080f65a0 0918
    .hword 0x468c    @ 080f65a2 8c46
    ldr r1,[r1,#0x0]                         @ 080f65a4 0968
    movs r2,#0x80    @ 080f65a6 8022
    lsls r2,r2,#0x3    @ 080f65a8 d200
    adds r0,r1,r2    @ 080f65aa 8818
    ldrb r2,[r0,#0x0]                        @ 080f65ac 0278
    cmp r2,#0x80                             @ 080f65ae 802a
    beq LAB_080f65f0                         @ 080f65b0 1ed0
    lsls r2,r2,#0x3    @ 080f65b2 d200
    adds r2,r2,r1    @ 080f65b4 5218
    movs r0,#0xff    @ 080f65b6 ff20
    ands r4,r0    @ 080f65b8 0440
    orrs r3,r4    @ 080f65ba 2343
    movs r1,#0x90    @ 080f65bc 9021
    lsls r1,r1,#0x6    @ 080f65be 8901
    adds r0,r1,#0x0    @ 080f65c0 081c
    orrs r3,r0    @ 080f65c2 0343
    strh r3,[r2,#0x0]                        @ 080f65c4 1380
    ldr r3, DAT_080f6600                     @ 080f65c6 0e4b
    adds r0,r7,#0x0    @ 080f65c8 381c
    ands r0,r3    @ 080f65ca 1840
    orrs r0,r5    @ 080f65cc 2843
    strh r0,[r2,#0x2]                        @ 080f65ce 5080
    movs r1,#0xc0    @ 080f65d0 c021
    lsls r1,r1,#0x4    @ 080f65d2 0901
    ands r1,r6    @ 080f65d4 3140
    adds r0,r6,#0x0    @ 080f65d6 301c
    ands r0,r3    @ 080f65d8 1840
    lsls r0,r0,#0x1    @ 080f65da 4000
    orrs r1,r0    @ 080f65dc 0143
    strh r1,[r2,#0x4]                        @ 080f65de 9180
    .hword 0x4662    @ 080f65e0 6246
    ldr r0,[r2,#0x0]                         @ 080f65e2 1068
    movs r1,#0x80    @ 080f65e4 8021
    lsls r1,r1,#0x3    @ 080f65e6 c900
    adds r0,r0,r1    @ 080f65e8 4018
    ldrb r1,[r0,#0x0]                        @ 080f65ea 0178
    adds r1,#0x1    @ 080f65ec 0131
    strb r1,[r0,#0x0]                        @ 080f65ee 0170
LAB_080f65f0:
    pop {r4,r5,r6,r7}                        @ 080f65f0 f0bc
    pop {r0}                                 @ 080f65f2 01bc
    bx r0                                    @ 080f65f4 0047
    .zero  0x2
DAT_080f65f8:
    .word  0xfffffe00                     @ 080f65f8 00feffff
PTR_gPrng_080f65fc:
    .word  gPrng                          @ 080f65fc 40000003
DAT_080f6600:
    .word  0x000001ff                     @ 080f6600 ff010000

@ Pack scene card sprite OAM writer (tall+affine_double+mosaic). Symmetric with write_pack_obj_attr_by_dir_sq_mosaic (0x080f6260); sole difference is attr0 constant: 0x2700 (shape=tall, mode=affine_double, mosaic=on). Dispatches 15 direction codes, writes attr0/1/2 to gPrng slot, calls write_obj_affine_rot_scale, increments two count bytes. For tall-shape card sprites.
@ 
@ Constants:
@ - ATTR0_TALL_AFF_MOSAIC = 0x2700 (shape=0b10=tall, mode=0b11=affine_double, mosaic=1)
@ - MAX_SPRITE_SENTINEL = 0x80
@ - SLOT_OFFSET = 0x1bc (0xde*2)
@ - STRIDE_OFFSET = 0x401 (DAT_080f67f0)
@ - X_MASK = 0x1ff (DAT_080f67ec)
write_pack_obj_attr_by_dir_tall_mosaic:
    push {r4,r5,r6,r7,lr}                    @ 080f6604 f0b5
    .hword 0x4657    @ 080f6606 5746
    .hword 0x464e    @ 080f6608 4e46
    .hword 0x4645    @ 080f660a 4546
    push {r5,r6,r7}                          @ 080f660c e0b4
    sub sp,#0x4                              @ 080f660e 81b0
    lsls r1,r1,#0x10    @ 080f6610 0904
    lsrs r4,r1,#0x10    @ 080f6612 0c0c
    .hword 0x46a0    @ 080f6614 a046
    lsls r2,r2,#0x10    @ 080f6616 1204
    lsrs r2,r2,#0x10    @ 080f6618 120c
    str r2,[sp,#0x0]                         @ 080f661a 0092
    lsls r1,r0,#0x10    @ 080f661c 0104
    lsrs r7,r1,#0x10    @ 080f661e 0f0c
    lsrs r6,r0,#0x10    @ 080f6620 060c
    movs r0,#0xff    @ 080f6622 ff20
    lsls r0,r0,#0x8    @ 080f6624 0002
    .hword 0x4684    @ 080f6626 8446
    .hword 0x4661    @ 080f6628 6146
    ands r1,r4    @ 080f662a 2140
    .hword 0x468c    @ 080f662c 8c46
    lsls r0,r4,#0x8    @ 080f662e 2002
    ldr r2, DAT_080f6684                     @ 080f6630 144a
    adds r1,r2,#0x0    @ 080f6632 111c
    ands r0,r1    @ 080f6634 0840
    lsls r0,r0,#0x10    @ 080f6636 0004
    lsrs r0,r0,#0x10    @ 080f6638 000c
    .hword 0x4681    @ 080f663a 8146
    lsrs r5,r3,#0x10    @ 080f663c 1d0c
    .hword 0x46aa    @ 080f663e aa46
    lsls r3,r3,#0x10    @ 080f6640 1b04
    lsrs r3,r3,#0x10    @ 080f6642 1b0c
    ldr r1, PTR_gPrng_080f6688               @ 080f6644 1049
    movs r2,#0xde    @ 080f6646 de22
    lsls r2,r2,#0x1    @ 080f6648 5200
    adds r0,r1,r2    @ 080f664a 8818
    ldr r2,[r0,#0x0]                         @ 080f664c 0268
    movs r5,#0x80    @ 080f664e 8025
    lsls r5,r5,#0x3    @ 080f6650 ed00
    adds r0,r2,r5    @ 080f6652 5019
    ldrb r0,[r0,#0x0]                        @ 080f6654 0078
    cmp r0,#0x80                             @ 080f6656 8028
    bne LAB_080f665c                         @ 080f6658 00d1
    b LAB_080f67dc                           @ 080f665a bfe0
LAB_080f665c:
    adds r5,#0x1    @ 080f665c 0135
    adds r0,r2,r5    @ 080f665e 5019
    ldrb r0,[r0,#0x0]                        @ 080f6660 0078
    cmp r0,#0x20                             @ 080f6662 2028
    bne LAB_080f6668                         @ 080f6664 00d1
    b LAB_080f67dc                           @ 080f6666 b9e0
LAB_080f6668:
    ldr r0, DAT_080f668c                     @ 080f6668 0848
    cmp r4,r0                                @ 080f666a 8442
    beq LAB_080f6726                         @ 080f666c 5bd0
    cmp r4,r0                                @ 080f666e 8442
    bgt LAB_080f669e                         @ 080f6670 15dc
    cmp r4,#0x80                             @ 080f6672 802c
    beq LAB_080f6740                         @ 080f6674 64d0
    cmp r4,#0x80                             @ 080f6676 802c
    bgt LAB_080f6690                         @ 080f6678 0adc
    cmp r4,#0x0                              @ 080f667a 002c
    beq LAB_080f66dc                         @ 080f667c 2ed0
    cmp r4,#0x40                             @ 080f667e 402c
    beq LAB_080f670a                         @ 080f6680 43d0
    b LAB_080f6772                           @ 080f6682 76e0
DAT_080f6684:
    .word  0xfffffe00                     @ 080f6684 00feffff
PTR_gPrng_080f6688:
    .word  gPrng                          @ 080f6688 40000003
DAT_080f668c:
    .word  0x00004040                     @ 080f668c 40400000
LAB_080f6690:
    cmp r4,#0xc0                             @ 080f6690 c02c
    beq LAB_080f6762                         @ 080f6692 66d0
    movs r0,#0x80    @ 080f6694 8020
    lsls r0,r0,#0x7    @ 080f6696 c001
    cmp r4,r0                                @ 080f6698 8442
    beq LAB_080f66fe                         @ 080f669a 30d0
    b LAB_080f6772                           @ 080f669c 69e0
LAB_080f669e:
    movs r0,#0x80    @ 080f669e 8020
    lsls r0,r0,#0x8    @ 080f66a0 0002
    cmp r4,r0                                @ 080f66a2 8442
    beq LAB_080f66e6                         @ 080f66a4 1fd0
    cmp r4,r0                                @ 080f66a6 8442
    bgt LAB_080f66ba                         @ 080f66a8 07dc
    movs r0,#0x81    @ 080f66aa 8120
    lsls r0,r0,#0x7    @ 080f66ac c001
    cmp r4,r0                                @ 080f66ae 8442
    beq LAB_080f6732                         @ 080f66b0 3fd0
    adds r0,#0x40    @ 080f66b2 4030
    cmp r4,r0                                @ 080f66b4 8442
    beq LAB_080f6754                         @ 080f66b6 4dd0
    b LAB_080f6772                           @ 080f66b8 5be0
LAB_080f66ba:
    ldr r0, DAT_080f66cc                     @ 080f66ba 0448
    cmp r4,r0                                @ 080f66bc 8442
    beq LAB_080f6718                         @ 080f66be 2bd0
    cmp r4,r0                                @ 080f66c0 8442
    bgt LAB_080f66d0                         @ 080f66c2 05dc
    subs r0,#0x40    @ 080f66c4 4038
    cmp r4,r0                                @ 080f66c6 8442
    beq LAB_080f66f2                         @ 080f66c8 13d0
    b LAB_080f6772                           @ 080f66ca 52e0
DAT_080f66cc:
    .word  0x00008080                     @ 080f66cc 80800000
LAB_080f66d0:
    ldr r0, DAT_080f66d8                     @ 080f66d0 0148
    cmp r8,r0                                @ 080f66d2 8045
    beq LAB_080f674e                         @ 080f66d4 3bd0
    b LAB_080f6772                           @ 080f66d6 4ce0
DAT_080f66d8:
    .word  0x000080c0                     @ 080f66d8 c0800000
LAB_080f66dc:
    subs r0,r7,#0x4    @ 080f66dc 381f
    lsls r0,r0,#0x10    @ 080f66de 0004
    lsrs r7,r0,#0x10    @ 080f66e0 070c
    subs r0,r6,#0x4    @ 080f66e2 301f
    b LAB_080f676e                           @ 080f66e4 43e0
LAB_080f66e6:
    subs r0,r7,#0x4    @ 080f66e6 381f
    lsls r0,r0,#0x10    @ 080f66e8 0004
    lsrs r7,r0,#0x10    @ 080f66ea 070c
    adds r0,r6,#0x0    @ 080f66ec 301c
    subs r0,#0x8    @ 080f66ee 0838
    b LAB_080f676e                           @ 080f66f0 3de0
LAB_080f66f2:
    subs r0,r7,#0x4    @ 080f66f2 381f
    lsls r0,r0,#0x10    @ 080f66f4 0004
    lsrs r7,r0,#0x10    @ 080f66f6 070c
    adds r0,r6,#0x0    @ 080f66f8 301c
    subs r0,#0x10    @ 080f66fa 1038
    b LAB_080f676e                           @ 080f66fc 37e0
LAB_080f66fe:
    adds r0,r7,#0x0    @ 080f66fe 381c
    subs r0,#0x8    @ 080f6700 0838
    lsls r0,r0,#0x10    @ 080f6702 0004
    lsrs r7,r0,#0x10    @ 080f6704 070c
    subs r0,r6,#0x4    @ 080f6706 301f
    b LAB_080f676e                           @ 080f6708 31e0
LAB_080f670a:
    adds r0,r7,#0x0    @ 080f670a 381c
    subs r0,#0x8    @ 080f670c 0838
    lsls r0,r0,#0x10    @ 080f670e 0004
    lsrs r7,r0,#0x10    @ 080f6710 070c
    adds r0,r6,#0x0    @ 080f6712 301c
    subs r0,#0x8    @ 080f6714 0838
    b LAB_080f676e                           @ 080f6716 2ae0
LAB_080f6718:
    adds r0,r7,#0x0    @ 080f6718 381c
    subs r0,#0x8    @ 080f671a 0838
    lsls r0,r0,#0x10    @ 080f671c 0004
    lsrs r7,r0,#0x10    @ 080f671e 070c
    adds r0,r6,#0x0    @ 080f6720 301c
    subs r0,#0x10    @ 080f6722 1038
    b LAB_080f676e                           @ 080f6724 23e0
LAB_080f6726:
    adds r0,r7,#0x0    @ 080f6726 381c
    subs r0,#0x10    @ 080f6728 1038
    lsls r0,r0,#0x10    @ 080f672a 0004
    lsrs r7,r0,#0x10    @ 080f672c 070c
    subs r0,r6,#0x4    @ 080f672e 301f
    b LAB_080f676e                           @ 080f6730 1de0
LAB_080f6732:
    adds r0,r7,#0x0    @ 080f6732 381c
    subs r0,#0x10    @ 080f6734 1038
    lsls r0,r0,#0x10    @ 080f6736 0004
    lsrs r7,r0,#0x10    @ 080f6738 070c
    adds r0,r6,#0x0    @ 080f673a 301c
    subs r0,#0x8    @ 080f673c 0838
    b LAB_080f676e                           @ 080f673e 16e0
LAB_080f6740:
    adds r0,r7,#0x0    @ 080f6740 381c
    subs r0,#0x10    @ 080f6742 1038
    lsls r0,r0,#0x10    @ 080f6744 0004
    lsrs r7,r0,#0x10    @ 080f6746 070c
    adds r0,r6,#0x0    @ 080f6748 301c
    subs r0,#0x10    @ 080f674a 1038
    b LAB_080f676e                           @ 080f674c 0fe0
LAB_080f674e:
    adds r0,r7,#0x0    @ 080f674e 381c
    subs r0,#0x10    @ 080f6750 1038
    b LAB_080f6766                           @ 080f6752 08e0
LAB_080f6754:
    adds r0,r7,#0x0    @ 080f6754 381c
    subs r0,#0x20    @ 080f6756 2038
    lsls r0,r0,#0x10    @ 080f6758 0004
    lsrs r7,r0,#0x10    @ 080f675a 070c
    adds r0,r6,#0x0    @ 080f675c 301c
    subs r0,#0x10    @ 080f675e 1038
    b LAB_080f676e                           @ 080f6760 05e0
LAB_080f6762:
    adds r0,r7,#0x0    @ 080f6762 381c
    subs r0,#0x20    @ 080f6764 2038
LAB_080f6766:
    lsls r0,r0,#0x10    @ 080f6766 0004
    lsrs r7,r0,#0x10    @ 080f6768 070c
    adds r0,r6,#0x0    @ 080f676a 301c
    subs r0,#0x20    @ 080f676c 2038
LAB_080f676e:
    lsls r0,r0,#0x10    @ 080f676e 0004
    lsrs r6,r0,#0x10    @ 080f6770 060c
LAB_080f6772:
    movs r0,#0xde    @ 080f6772 de20
    lsls r0,r0,#0x1    @ 080f6774 4000
    adds r5,r1,r0    @ 080f6776 0d18
    ldr r1,[r5,#0x0]                         @ 080f6778 2968
    movs r2,#0x80    @ 080f677a 8022
    lsls r2,r2,#0x3    @ 080f677c d200
    .hword 0x4690    @ 080f677e 9046
    adds r0,r1,r2    @ 080f6780 8818
    ldrb r0,[r0,#0x0]                        @ 080f6782 0078
    lsls r2,r0,#0x3    @ 080f6784 c200
    adds r2,r2,r1    @ 080f6786 5218
    movs r0,#0xff    @ 080f6788 ff20
    ands r6,r0    @ 080f678a 0640
    .hword 0x4660    @ 080f678c 6046
    orrs r0,r6    @ 080f678e 3043
    .hword 0x4684    @ 080f6790 8446
    movs r1,#0x9c    @ 080f6792 9c21
    lsls r1,r1,#0x6    @ 080f6794 8901
    adds r0,r1,#0x0    @ 080f6796 081c
    .hword 0x4661    @ 080f6798 6146
    orrs r1,r0    @ 080f679a 0143
    strh r1,[r2,#0x0]                        @ 080f679c 1180
    ldr r0, DAT_080f67ec                     @ 080f679e 1348
    ands r7,r0    @ 080f67a0 0740
    .hword 0x4648    @ 080f67a2 4846
    orrs r7,r0    @ 080f67a4 0743
    ldr r0,[r5,#0x0]                         @ 080f67a6 2868
    ldr r4, DAT_080f67f0                     @ 080f67a8 114c
    adds r0,r0,r4    @ 080f67aa 0019
    ldrb r0,[r0,#0x0]                        @ 080f67ac 0078
    lsls r0,r0,#0x9    @ 080f67ae 4002
    orrs r7,r0    @ 080f67b0 0743
    strh r7,[r2,#0x2]                        @ 080f67b2 5780
    ldr r1,[sp,#0x0]                         @ 080f67b4 0099
    lsls r0,r1,#0x1    @ 080f67b6 4800
    strh r0,[r2,#0x4]                        @ 080f67b8 9080
    ldr r0,[r5,#0x0]                         @ 080f67ba 2868
    adds r0,r0,r4    @ 080f67bc 0019
    ldrb r0,[r0,#0x0]                        @ 080f67be 0078
    .hword 0x4651    @ 080f67c0 5146
    adds r2,r3,#0x0    @ 080f67c2 1a1c
    bl write_obj_affine_rot_scale            @ 080f67c4 fff76afc
    ldr r0,[r5,#0x0]                         @ 080f67c8 2868
    add r0,r8                                @ 080f67ca 4044
    ldrb r1,[r0,#0x0]                        @ 080f67cc 0178
    adds r1,#0x1    @ 080f67ce 0131
    strb r1,[r0,#0x0]                        @ 080f67d0 0170
    ldr r0,[r5,#0x0]                         @ 080f67d2 2868
    adds r0,r0,r4    @ 080f67d4 0019
    ldrb r1,[r0,#0x0]                        @ 080f67d6 0178
    adds r1,#0x1    @ 080f67d8 0131
    strb r1,[r0,#0x0]                        @ 080f67da 0170
LAB_080f67dc:
    add sp,#0x4                              @ 080f67dc 01b0
    pop {r3,r4,r5}                           @ 080f67de 38bc
    .hword 0x4698    @ 080f67e0 9846
    .hword 0x46a1    @ 080f67e2 a146
    .hword 0x46aa    @ 080f67e4 aa46
    pop {r4,r5,r6,r7}                        @ 080f67e6 f0bc
    pop {r0}                                 @ 080f67e8 01bc
    bx r0                                    @ 080f67ea 0047
DAT_080f67ec:
    .word  0x000001ff                     @ 080f67ec ff010000
DAT_080f67f0:
    .word  0x00000401                     @ 080f67f0 01040000

@ 向 OAM 写入一个精灵条目, 但仅当 gPrng 指向的 slot 尚未被标记为 '已写' 时才写入. 入口打包参数 r0 low16=sprite_x, r0 hi16=sprite_y, r1=OAM_attr1, r2=OAM_attr0_low8 (颜色模式等), r3=OAM_attr2 (tile/priority). 内部流程: 从 gPrng+0x1bc (=gPrng+0xde*2) 读出 u8 slot_id; 若 slot_id==0x80 则跳过写入 (slot 未激活); 否则以 slot_id*8 为偏移计算 OAM entry 地址, 将 attr0/attr1/attr2 分别 strh 到 [slot+0]/[slot+2]/[slot+4], 再将 slot_id++ 写回 gPrng+slot*8 (即 OAM 写入计数+1). 被 10 个调用者使用, 是区域动画 OAM 写入的核心出口. Constants: gPrng=0x03000040, slot_offset=0xde*2=0x1bc, sentinel=0x80, OAM_entry_size=8, attr0_mask=0xfffffe00, attr1_mask=0x000001ff.
write_oam_entry_with_slot_check:
    push {r4,r5,r6,r7,lr}                    @ 080f67f4 f0b5
    .hword 0x4647    @ 080f67f6 4746
    push {r7}                                @ 080f67f8 80b4
    lsls r1,r1,#0x10    @ 080f67fa 0904
    lsrs r1,r1,#0x10    @ 080f67fc 090c
    lsls r2,r2,#0x10    @ 080f67fe 1204
    lsrs r2,r2,#0x10    @ 080f6800 120c
    .hword 0x4690    @ 080f6802 9046
    lsls r3,r3,#0x10    @ 080f6804 1b04
    lsrs r3,r3,#0x10    @ 080f6806 1b0c
    .hword 0x469c    @ 080f6808 9c46
    lsls r2,r0,#0x10    @ 080f680a 0204
    lsrs r7,r2,#0x10    @ 080f680c 170c
    lsrs r2,r0,#0x10    @ 080f680e 020c
    movs r4,#0xff    @ 080f6810 ff24
    lsls r4,r4,#0x8    @ 080f6812 2402
    ands r4,r1    @ 080f6814 0c40
    lsls r1,r1,#0x8    @ 080f6816 0902
    ldr r3, DAT_080f686c                     @ 080f6818 144b
    adds r0,r3,#0x0    @ 080f681a 181c
    ands r1,r0    @ 080f681c 0140
    lsls r1,r1,#0x10    @ 080f681e 0904
    lsrs r5,r1,#0x10    @ 080f6820 0d0c
    ldr r0, PTR_gPrng_080f6870               @ 080f6822 1348
    movs r1,#0xde    @ 080f6824 de21
    lsls r1,r1,#0x1    @ 080f6826 4900
    adds r6,r0,r1    @ 080f6828 4618
    ldr r3,[r6,#0x0]                         @ 080f682a 3368
    movs r1,#0x80    @ 080f682c 8021
    lsls r1,r1,#0x3    @ 080f682e c900
    adds r0,r3,r1    @ 080f6830 5818
    ldrb r1,[r0,#0x0]                        @ 080f6832 0178
    cmp r1,#0x80                             @ 080f6834 8029
    beq LAB_080f6862                         @ 080f6836 14d0
    lsls r1,r1,#0x3    @ 080f6838 c900
    adds r1,r1,r3    @ 080f683a c918
    movs r0,#0xff    @ 080f683c ff20
    ands r2,r0    @ 080f683e 0240
    orrs r4,r2    @ 080f6840 1443
    strh r4,[r1,#0x0]                        @ 080f6842 0c80
    ldr r0, DAT_080f6874                     @ 080f6844 0b48
    ands r0,r7    @ 080f6846 3840
    orrs r0,r5    @ 080f6848 2843
    .hword 0x4662    @ 080f684a 6246
    orrs r0,r2    @ 080f684c 1043
    strh r0,[r1,#0x2]                        @ 080f684e 4880
    .hword 0x4643    @ 080f6850 4346
    strh r3,[r1,#0x4]                        @ 080f6852 8b80
    ldr r0,[r6,#0x0]                         @ 080f6854 3068
    movs r1,#0x80    @ 080f6856 8021
    lsls r1,r1,#0x3    @ 080f6858 c900
    adds r0,r0,r1    @ 080f685a 4018
    ldrb r1,[r0,#0x0]                        @ 080f685c 0178
    adds r1,#0x1    @ 080f685e 0131
    strb r1,[r0,#0x0]                        @ 080f6860 0170
LAB_080f6862:
    pop {r3}                                 @ 080f6862 08bc
    .hword 0x4698    @ 080f6864 9846
    pop {r4,r5,r6,r7}                        @ 080f6866 f0bc
    pop {r0}                                 @ 080f6868 01bc
    bx r0                                    @ 080f686a 0047
DAT_080f686c:
    .word  0xfffffe00                     @ 080f686c 00feffff
PTR_gPrng_080f6870:
    .word  gPrng                          @ 080f6870 40000003
DAT_080f6874:
    .word  0x000001ff                     @ 080f6874 ff010000

@ Writes a sprite entry to the gPrng OAM shadow buffer after checking slot availability (slot_flag[0] != 0x80). Same structure as write_oam_entry_with_slot_check (0x080f67f4): reads gPrng+0x400 slot flag; if slot is full returns immediately; otherwise computes attr0/attr1/attr2 from parameters, writes to the corresponding slot, and increments the count. r0=x_coord/entry_key, r1=y_coord, r2=color_mask, r3=extra_attr. .hword 0x469c (asm 423131) = mov r12,r3, saves extra_attr to r12 for use when writing attr2.
@ 
@ Constants:
@ - gPrng = 0x03000040
@ - SPRITE_TABLE_OFFSET = 0xde*2 = 0x1bc
@ - SLOT_FLAGS_OFFSET = 0x80*8 = 0x400 (slot flag array offset within gPrng struct)
@ - SLOT_FULL_MARK = 0x80 (slot-full marker value)
@ - X_MASK = 0xfffffe00 (attr1 X coordinate mask, 9 bits)
@ 
@ Inputs: r0=packed_x (low 16=x_coord; >>0x17 & 0x1ff for attr1 X [0..511]), r1=y_coord [0..255], r2=color_mask (color/palette attribute mask), r3=extra_attr (additional OAM attr value)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [gPrng_sprite_table_ptr + slot*8 + 0]: := attr0 (y + flags)
@ - [gPrng_sprite_table_ptr + slot*8 + 2]: := attr1 (x + size)
@ - [gPrng_sprite_table_ptr + slot*8 + 4]: := attr2 (tile + priority)
@ - [gPrng + 0x400 + 0]: slot count byte +1
@ 
@ Confidence: med. No static callers to confirm extra_attr meaning. Upgrade: scan gPrng OAM write hub for fn-ptr table referencing this function; or runtime breakpoint to capture r3.
write_oam_entry_with_slot_check_b:
    push {r4,r5,r6,r7,lr}                    @ 080f6878 f0b5
    lsls r0,r0,#0x10    @ 080f687a 0004
    lsrs r7,r0,#0x10    @ 080f687c 070c
    lsls r1,r1,#0x10    @ 080f687e 0904
    lsrs r5,r1,#0x10    @ 080f6880 0d0c
    lsls r2,r2,#0x10    @ 080f6882 1204
    lsrs r2,r2,#0x10    @ 080f6884 120c
    lsls r3,r3,#0x10    @ 080f6886 1b04
    lsrs r3,r3,#0x10    @ 080f6888 1b0c
    .hword 0x469c    @ 080f688a 9c46
    movs r3,#0xff    @ 080f688c ff23
    lsls r3,r3,#0x8    @ 080f688e 1b02
    ands r3,r2    @ 080f6890 1340
    lsls r2,r2,#0x8    @ 080f6892 1202
    ldr r1, DWORD_080f68e4                   @ 080f6894 1349
    adds r0,r1,#0x0    @ 080f6896 081c
    ands r2,r0    @ 080f6898 0240
    lsls r2,r2,#0x10    @ 080f689a 1204
    lsrs r4,r2,#0x10    @ 080f689c 140c
    ldr r0, DWORD_080f68e8                   @ 080f689e 1248
    movs r2,#0xde    @ 080f68a0 de22
    lsls r2,r2,#0x1    @ 080f68a2 5200
    adds r6,r0,r2    @ 080f68a4 8618
    ldr r1,[r6,#0x0]                         @ 080f68a6 3168
    movs r2,#0x80    @ 080f68a8 8022
    lsls r2,r2,#0x3    @ 080f68aa d200
    adds r0,r1,r2    @ 080f68ac 8818
    ldrb r2,[r0,#0x0]                        @ 080f68ae 0278
    cmp r2,#0x80                             @ 080f68b0 802a
    beq LAB_080f68de                         @ 080f68b2 14d0
    lsls r2,r2,#0x3    @ 080f68b4 d200
    adds r2,r2,r1    @ 080f68b6 5218
    lsls r0,r5,#0x10    @ 080f68b8 2804
    asrs r0,r0,#0x10    @ 080f68ba 0014
    movs r1,#0xff    @ 080f68bc ff21
    ands r0,r1    @ 080f68be 0840
    orrs r3,r0    @ 080f68c0 0343
    strh r3,[r2,#0x0]                        @ 080f68c2 1380
    lsls r0,r7,#0x17    @ 080f68c4 f805
    lsrs r0,r0,#0x17    @ 080f68c6 c00d
    orrs r0,r4    @ 080f68c8 2043
    strh r0,[r2,#0x2]                        @ 080f68ca 5080
    .hword 0x4660    @ 080f68cc 6046
    strh r0,[r2,#0x4]                        @ 080f68ce 9080
    ldr r0,[r6,#0x0]                         @ 080f68d0 3068
    movs r1,#0x80    @ 080f68d2 8021
    lsls r1,r1,#0x3    @ 080f68d4 c900
    adds r0,r0,r1    @ 080f68d6 4018
    ldrb r1,[r0,#0x0]                        @ 080f68d8 0178
    adds r1,#0x1    @ 080f68da 0131
    strb r1,[r0,#0x0]                        @ 080f68dc 0170
LAB_080f68de:
    pop {r4,r5,r6,r7}                        @ 080f68de f0bc
    pop {r0}                                 @ 080f68e0 01bc
    bx r0                                    @ 080f68e2 0047
DWORD_080f68e4:
    .word  0xfffffe00                     @ 080f68e4 00feffff
DWORD_080f68e8:
    .word  gPrng                          @ 080f68e8 40000003

@ Append an affine double-size OBJ from packed XY r0, shape/size r1 and attr2 r2. The high16 bits of r3 give Q8 scale and low16 give angle modulo128 to write_obj_affine_rot_scale. Apply shape-dependent coordinate offsets, write OAM and the affine matrix, and increment their buffer counts; return without writing when OAM count128 or affine count32 is full. Called by render_pack_card_outline_obj when its scale differs from256.
write_pack_obj_attr_by_dir_split:
    push {r4,r5,r6,r7,lr}                    @ 080f68ec f0b5
    .hword 0x4657    @ 080f68ee 5746
    .hword 0x464e    @ 080f68f0 4e46
    .hword 0x4645    @ 080f68f2 4546
    push {r5,r6,r7}                          @ 080f68f4 e0b4
    sub sp,#0x4                              @ 080f68f6 81b0
    lsls r1,r1,#0x10    @ 080f68f8 0904
    lsrs r4,r1,#0x10    @ 080f68fa 0c0c
    .hword 0x46a0    @ 080f68fc a046
    lsls r2,r2,#0x10    @ 080f68fe 1204
    lsrs r2,r2,#0x10    @ 080f6900 120c
    str r2,[sp,#0x0]                         @ 080f6902 0092
    lsls r1,r0,#0x10    @ 080f6904 0104
    lsrs r7,r1,#0x10    @ 080f6906 0f0c
    lsrs r6,r0,#0x10    @ 080f6908 060c
    movs r0,#0xff    @ 080f690a ff20
    lsls r0,r0,#0x8    @ 080f690c 0002
    .hword 0x4684    @ 080f690e 8446
    .hword 0x4661    @ 080f6910 6146
    ands r1,r4    @ 080f6912 2140
    .hword 0x468c    @ 080f6914 8c46
    lsls r0,r4,#0x8    @ 080f6916 2002
    ldr r2, DAT_080f696c                     @ 080f6918 144a
    adds r1,r2,#0x0    @ 080f691a 111c
    ands r0,r1    @ 080f691c 0840
    lsls r0,r0,#0x10    @ 080f691e 0004
    lsrs r0,r0,#0x10    @ 080f6920 000c
    .hword 0x4681    @ 080f6922 8146
    lsrs r5,r3,#0x10    @ 080f6924 1d0c
    .hword 0x46aa    @ 080f6926 aa46
    lsls r3,r3,#0x10    @ 080f6928 1b04
    lsrs r3,r3,#0x10    @ 080f692a 1b0c
    ldr r1, PTR_gPrng_080f6970               @ 080f692c 1049
    movs r2,#0xde    @ 080f692e de22
    lsls r2,r2,#0x1    @ 080f6930 5200
    adds r0,r1,r2    @ 080f6932 8818
    ldr r2,[r0,#0x0]                         @ 080f6934 0268
    movs r5,#0x80    @ 080f6936 8025
    lsls r5,r5,#0x3    @ 080f6938 ed00
    adds r0,r2,r5    @ 080f693a 5019
    ldrb r0,[r0,#0x0]                        @ 080f693c 0078
    cmp r0,#0x80                             @ 080f693e 8028
    bne LAB_080f6944                         @ 080f6940 00d1
    b LAB_080f6ac4                           @ 080f6942 bfe0
LAB_080f6944:
    adds r5,#0x1    @ 080f6944 0135
    adds r0,r2,r5    @ 080f6946 5019
    ldrb r0,[r0,#0x0]                        @ 080f6948 0078
    cmp r0,#0x20                             @ 080f694a 2028
    bne LAB_080f6950                         @ 080f694c 00d1
    b LAB_080f6ac4                           @ 080f694e b9e0
LAB_080f6950:
    ldr r0, DAT_080f6974                     @ 080f6950 0848
    cmp r4,r0                                @ 080f6952 8442
    beq LAB_080f6a0e                         @ 080f6954 5bd0
    cmp r4,r0                                @ 080f6956 8442
    bgt LAB_080f6986                         @ 080f6958 15dc
    cmp r4,#0x80                             @ 080f695a 802c
    beq LAB_080f6a28                         @ 080f695c 64d0
    cmp r4,#0x80                             @ 080f695e 802c
    bgt LAB_080f6978                         @ 080f6960 0adc
    cmp r4,#0x0                              @ 080f6962 002c
    beq LAB_080f69c4                         @ 080f6964 2ed0
    cmp r4,#0x40                             @ 080f6966 402c
    beq LAB_080f69f2                         @ 080f6968 43d0
    b LAB_080f6a5a                           @ 080f696a 76e0
DAT_080f696c:
    .word  0xfffffe00                     @ 080f696c 00feffff
PTR_gPrng_080f6970:
    .word  gPrng                          @ 080f6970 40000003
DAT_080f6974:
    .word  0x00004040                     @ 080f6974 40400000
LAB_080f6978:
    cmp r4,#0xc0                             @ 080f6978 c02c
    beq LAB_080f6a4a                         @ 080f697a 66d0
    movs r0,#0x80    @ 080f697c 8020
    lsls r0,r0,#0x7    @ 080f697e c001
    cmp r4,r0                                @ 080f6980 8442
    beq LAB_080f69e6                         @ 080f6982 30d0
    b LAB_080f6a5a                           @ 080f6984 69e0
LAB_080f6986:
    movs r0,#0x80    @ 080f6986 8020
    lsls r0,r0,#0x8    @ 080f6988 0002
    cmp r4,r0                                @ 080f698a 8442
    beq LAB_080f69ce                         @ 080f698c 1fd0
    cmp r4,r0                                @ 080f698e 8442
    bgt LAB_080f69a2                         @ 080f6990 07dc
    movs r0,#0x81    @ 080f6992 8120
    lsls r0,r0,#0x7    @ 080f6994 c001
    cmp r4,r0                                @ 080f6996 8442
    beq LAB_080f6a1a                         @ 080f6998 3fd0
    adds r0,#0x40    @ 080f699a 4030
    cmp r4,r0                                @ 080f699c 8442
    beq LAB_080f6a3c                         @ 080f699e 4dd0
    b LAB_080f6a5a                           @ 080f69a0 5be0
LAB_080f69a2:
    ldr r0, DAT_080f69b4                     @ 080f69a2 0448
    cmp r4,r0                                @ 080f69a4 8442
    beq LAB_080f6a00                         @ 080f69a6 2bd0
    cmp r4,r0                                @ 080f69a8 8442
    bgt LAB_080f69b8                         @ 080f69aa 05dc
    subs r0,#0x40    @ 080f69ac 4038
    cmp r4,r0                                @ 080f69ae 8442
    beq LAB_080f69da                         @ 080f69b0 13d0
    b LAB_080f6a5a                           @ 080f69b2 52e0
DAT_080f69b4:
    .word  0x00008080                     @ 080f69b4 80800000
LAB_080f69b8:
    ldr r0, DAT_080f69c0                     @ 080f69b8 0148
    cmp r8,r0                                @ 080f69ba 8045
    beq LAB_080f6a36                         @ 080f69bc 3bd0
    b LAB_080f6a5a                           @ 080f69be 4ce0
DAT_080f69c0:
    .word  0x000080c0                     @ 080f69c0 c0800000
LAB_080f69c4:
    subs r0,r7,#0x4    @ 080f69c4 381f
    lsls r0,r0,#0x10    @ 080f69c6 0004
    lsrs r7,r0,#0x10    @ 080f69c8 070c
    subs r0,r6,#0x4    @ 080f69ca 301f
    b LAB_080f6a56                           @ 080f69cc 43e0
LAB_080f69ce:
    subs r0,r7,#0x4    @ 080f69ce 381f
    lsls r0,r0,#0x10    @ 080f69d0 0004
    lsrs r7,r0,#0x10    @ 080f69d2 070c
    adds r0,r6,#0x0    @ 080f69d4 301c
    subs r0,#0x8    @ 080f69d6 0838
    b LAB_080f6a56                           @ 080f69d8 3de0
LAB_080f69da:
    subs r0,r7,#0x4    @ 080f69da 381f
    lsls r0,r0,#0x10    @ 080f69dc 0004
    lsrs r7,r0,#0x10    @ 080f69de 070c
    adds r0,r6,#0x0    @ 080f69e0 301c
    subs r0,#0x10    @ 080f69e2 1038
    b LAB_080f6a56                           @ 080f69e4 37e0
LAB_080f69e6:
    adds r0,r7,#0x0    @ 080f69e6 381c
    subs r0,#0x8    @ 080f69e8 0838
    lsls r0,r0,#0x10    @ 080f69ea 0004
    lsrs r7,r0,#0x10    @ 080f69ec 070c
    subs r0,r6,#0x4    @ 080f69ee 301f
    b LAB_080f6a56                           @ 080f69f0 31e0
LAB_080f69f2:
    adds r0,r7,#0x0    @ 080f69f2 381c
    subs r0,#0x8    @ 080f69f4 0838
    lsls r0,r0,#0x10    @ 080f69f6 0004
    lsrs r7,r0,#0x10    @ 080f69f8 070c
    adds r0,r6,#0x0    @ 080f69fa 301c
    subs r0,#0x8    @ 080f69fc 0838
    b LAB_080f6a56                           @ 080f69fe 2ae0
LAB_080f6a00:
    adds r0,r7,#0x0    @ 080f6a00 381c
    subs r0,#0x8    @ 080f6a02 0838
    lsls r0,r0,#0x10    @ 080f6a04 0004
    lsrs r7,r0,#0x10    @ 080f6a06 070c
    adds r0,r6,#0x0    @ 080f6a08 301c
    subs r0,#0x10    @ 080f6a0a 1038
    b LAB_080f6a56                           @ 080f6a0c 23e0
LAB_080f6a0e:
    adds r0,r7,#0x0    @ 080f6a0e 381c
    subs r0,#0x10    @ 080f6a10 1038
    lsls r0,r0,#0x10    @ 080f6a12 0004
    lsrs r7,r0,#0x10    @ 080f6a14 070c
    subs r0,r6,#0x4    @ 080f6a16 301f
    b LAB_080f6a56                           @ 080f6a18 1de0
LAB_080f6a1a:
    adds r0,r7,#0x0    @ 080f6a1a 381c
    subs r0,#0x10    @ 080f6a1c 1038
    lsls r0,r0,#0x10    @ 080f6a1e 0004
    lsrs r7,r0,#0x10    @ 080f6a20 070c
    adds r0,r6,#0x0    @ 080f6a22 301c
    subs r0,#0x8    @ 080f6a24 0838
    b LAB_080f6a56                           @ 080f6a26 16e0
LAB_080f6a28:
    adds r0,r7,#0x0    @ 080f6a28 381c
    subs r0,#0x10    @ 080f6a2a 1038
    lsls r0,r0,#0x10    @ 080f6a2c 0004
    lsrs r7,r0,#0x10    @ 080f6a2e 070c
    adds r0,r6,#0x0    @ 080f6a30 301c
    subs r0,#0x10    @ 080f6a32 1038
    b LAB_080f6a56                           @ 080f6a34 0fe0
LAB_080f6a36:
    adds r0,r7,#0x0    @ 080f6a36 381c
    subs r0,#0x10    @ 080f6a38 1038
    b LAB_080f6a4e                           @ 080f6a3a 08e0
LAB_080f6a3c:
    adds r0,r7,#0x0    @ 080f6a3c 381c
    subs r0,#0x20    @ 080f6a3e 2038
    lsls r0,r0,#0x10    @ 080f6a40 0004
    lsrs r7,r0,#0x10    @ 080f6a42 070c
    adds r0,r6,#0x0    @ 080f6a44 301c
    subs r0,#0x10    @ 080f6a46 1038
    b LAB_080f6a56                           @ 080f6a48 05e0
LAB_080f6a4a:
    adds r0,r7,#0x0    @ 080f6a4a 381c
    subs r0,#0x20    @ 080f6a4c 2038
LAB_080f6a4e:
    lsls r0,r0,#0x10    @ 080f6a4e 0004
    lsrs r7,r0,#0x10    @ 080f6a50 070c
    adds r0,r6,#0x0    @ 080f6a52 301c
    subs r0,#0x20    @ 080f6a54 2038
LAB_080f6a56:
    lsls r0,r0,#0x10    @ 080f6a56 0004
    lsrs r6,r0,#0x10    @ 080f6a58 060c
LAB_080f6a5a:
    movs r0,#0xde    @ 080f6a5a de20
    lsls r0,r0,#0x1    @ 080f6a5c 4000
    adds r5,r1,r0    @ 080f6a5e 0d18
    ldr r1,[r5,#0x0]                         @ 080f6a60 2968
    movs r2,#0x80    @ 080f6a62 8022
    lsls r2,r2,#0x3    @ 080f6a64 d200
    .hword 0x4690    @ 080f6a66 9046
    adds r0,r1,r2    @ 080f6a68 8818
    ldrb r0,[r0,#0x0]                        @ 080f6a6a 0078
    lsls r2,r0,#0x3    @ 080f6a6c c200
    adds r2,r2,r1    @ 080f6a6e 5218
    movs r0,#0xff    @ 080f6a70 ff20
    ands r6,r0    @ 080f6a72 0640
    .hword 0x4660    @ 080f6a74 6046
    orrs r0,r6    @ 080f6a76 3043
    .hword 0x4684    @ 080f6a78 8446
    movs r1,#0xc0    @ 080f6a7a c021
    lsls r1,r1,#0x2    @ 080f6a7c 8900
    adds r0,r1,#0x0    @ 080f6a7e 081c
    .hword 0x4661    @ 080f6a80 6146
    orrs r1,r0    @ 080f6a82 0143
    strh r1,[r2,#0x0]                        @ 080f6a84 1180
    ldr r0, DAT_080f6ad4                     @ 080f6a86 1348
    ands r7,r0    @ 080f6a88 0740
    .hword 0x4648    @ 080f6a8a 4846
    orrs r7,r0    @ 080f6a8c 0743
    ldr r0,[r5,#0x0]                         @ 080f6a8e 2868
    ldr r4, DAT_080f6ad8                     @ 080f6a90 114c
    adds r0,r0,r4    @ 080f6a92 0019
    ldrb r0,[r0,#0x0]                        @ 080f6a94 0078
    lsls r0,r0,#0x9    @ 080f6a96 4002
    orrs r7,r0    @ 080f6a98 0743
    strh r7,[r2,#0x2]                        @ 080f6a9a 5780
    .hword 0x4669    @ 080f6a9c 6946
    ldrh r1,[r1,#0x0]                        @ 080f6a9e 0988
    strh r1,[r2,#0x4]                        @ 080f6aa0 9180
    ldr r0,[r5,#0x0]                         @ 080f6aa2 2868
    adds r0,r0,r4    @ 080f6aa4 0019
    ldrb r0,[r0,#0x0]                        @ 080f6aa6 0078
    .hword 0x4651    @ 080f6aa8 5146
    adds r2,r3,#0x0    @ 080f6aaa 1a1c
    bl write_obj_affine_rot_scale            @ 080f6aac fff7f6fa
    ldr r0,[r5,#0x0]                         @ 080f6ab0 2868
    add r0,r8                                @ 080f6ab2 4044
    ldrb r1,[r0,#0x0]                        @ 080f6ab4 0178
    adds r1,#0x1    @ 080f6ab6 0131
    strb r1,[r0,#0x0]                        @ 080f6ab8 0170
    ldr r0,[r5,#0x0]                         @ 080f6aba 2868
    adds r0,r0,r4    @ 080f6abc 0019
    ldrb r1,[r0,#0x0]                        @ 080f6abe 0178
    adds r1,#0x1    @ 080f6ac0 0131
    strb r1,[r0,#0x0]                        @ 080f6ac2 0170
LAB_080f6ac4:
    add sp,#0x4                              @ 080f6ac4 01b0
    pop {r3,r4,r5}                           @ 080f6ac6 38bc
    .hword 0x4698    @ 080f6ac8 9846
    .hword 0x46a1    @ 080f6aca a146
    .hword 0x46aa    @ 080f6acc aa46
    pop {r4,r5,r6,r7}                        @ 080f6ace f0bc
    pop {r0}                                 @ 080f6ad0 01bc
    bx r0                                    @ 080f6ad2 0047
DAT_080f6ad4:
    .word  0x000001ff                     @ 080f6ad4 ff010000
DAT_080f6ad8:
    .word  0x00000401                     @ 080f6ad8 01040000

@ 根据方向码调整屏幕坐标并将 OBJ sprite 写入 OAM 影子缓冲区 (pack/puzzle 场景用). r0 = 打包坐标 (高 16 bit = y, 低 16 bit = x); r1 低 16 = dir_code (方向/角度离散码); r2 低 16 = 附加参数 (保存栈上备用); r3 = affine 参数. 函数首先验证 gPrng+0x1bc 对应 slot 的 availability 字节 (0x80 = 满, 直接退出); 若可用则根据 dir_code (0x0/0x40/0x80/0xc0/0x4040/0x8000/0x8080/0x80c0 等离散值) 对 (x, y) 各减 4/8/16/32 像素以居中对齐不同旋转角度下的 sprite. 随后写入 OAM attr0 (y & 0xff | 0x300 affine 双尺寸标志), attr1 (x & 0x1ff | affine_idx<<9), attr2 (从 slot 复制). 调用 write_obj_affine_scale_diagonal (0x080f6074) 写入缩放矩阵. 最后递增两个使用计数字节 (buf_base+r8 和 buf_base+0x401). 唯一 caller: FUN_080bcc6c (blend/window/display/palette, banner 场景 OBJ 状态机). Constants: gPrng+0x1bc (0xde<<1): OBJ 影子缓冲区基址; gPrng+0x400+slot: slot 可用标志 (0x80=满); DAT_080f6b5c = 0xfffffe00: attr1 X 坐标掩码 (~0x1ff); DAT_080f6cc8 = 0x401: slot 使用计数偏移; 0xc0<<2 = 0x300: OBJ affine double-size 标志位.
write_pack_obj_attr_by_dir:
    push {r4,r5,r6,r7,lr}                    @ 080f6adc f0b5
    .hword 0x4657    @ 080f6ade 5746
    .hword 0x464e    @ 080f6ae0 4e46
    .hword 0x4645    @ 080f6ae2 4546
    push {r5,r6,r7}                          @ 080f6ae4 e0b4
    sub sp,#0x4                              @ 080f6ae6 81b0
    lsls r1,r1,#0x10    @ 080f6ae8 0904
    lsrs r4,r1,#0x10    @ 080f6aea 0c0c
    .hword 0x46a0    @ 080f6aec a046
    lsls r2,r2,#0x10    @ 080f6aee 1204
    lsrs r2,r2,#0x10    @ 080f6af0 120c
    str r2,[sp,#0x0]                         @ 080f6af2 0092
    lsls r1,r0,#0x10    @ 080f6af4 0104
    lsrs r7,r1,#0x10    @ 080f6af6 0f0c
    lsrs r6,r0,#0x10    @ 080f6af8 060c
    movs r0,#0xff    @ 080f6afa ff20
    lsls r0,r0,#0x8    @ 080f6afc 0002
    .hword 0x4684    @ 080f6afe 8446
    .hword 0x4661    @ 080f6b00 6146
    ands r1,r4    @ 080f6b02 2140
    .hword 0x468c    @ 080f6b04 8c46
    lsls r0,r4,#0x8    @ 080f6b06 2002
    ldr r2, DAT_080f6b5c                     @ 080f6b08 144a
    adds r1,r2,#0x0    @ 080f6b0a 111c
    ands r0,r1    @ 080f6b0c 0840
    lsls r0,r0,#0x10    @ 080f6b0e 0004
    lsrs r0,r0,#0x10    @ 080f6b10 000c
    .hword 0x4681    @ 080f6b12 8146
    lsls r0,r3,#0x10    @ 080f6b14 1804
    lsrs r0,r0,#0x10    @ 080f6b16 000c
    .hword 0x4682    @ 080f6b18 8246
    lsrs r3,r3,#0x10    @ 080f6b1a 1b0c
    ldr r1, PTR_gPrng_080f6b60               @ 080f6b1c 1049
    movs r5,#0xde    @ 080f6b1e de25
    lsls r5,r5,#0x1    @ 080f6b20 6d00
    adds r0,r1,r5    @ 080f6b22 4819
    ldr r2,[r0,#0x0]                         @ 080f6b24 0268
    movs r5,#0x80    @ 080f6b26 8025
    lsls r5,r5,#0x3    @ 080f6b28 ed00
    adds r0,r2,r5    @ 080f6b2a 5019
    ldrb r0,[r0,#0x0]                        @ 080f6b2c 0078
    cmp r0,#0x80                             @ 080f6b2e 8028
    bne LAB_080f6b34                         @ 080f6b30 00d1
    b LAB_080f6cb4                           @ 080f6b32 bfe0
LAB_080f6b34:
    adds r5,#0x1    @ 080f6b34 0135
    adds r0,r2,r5    @ 080f6b36 5019
    ldrb r0,[r0,#0x0]                        @ 080f6b38 0078
    cmp r0,#0x20                             @ 080f6b3a 2028
    bne LAB_080f6b40                         @ 080f6b3c 00d1
    b LAB_080f6cb4                           @ 080f6b3e b9e0
LAB_080f6b40:
    ldr r0, DAT_080f6b64                     @ 080f6b40 0848
    cmp r4,r0                                @ 080f6b42 8442
    beq LAB_080f6bfe                         @ 080f6b44 5bd0
    cmp r4,r0                                @ 080f6b46 8442
    bgt LAB_080f6b76                         @ 080f6b48 15dc
    cmp r4,#0x80                             @ 080f6b4a 802c
    beq LAB_080f6c18                         @ 080f6b4c 64d0
    cmp r4,#0x80                             @ 080f6b4e 802c
    bgt LAB_080f6b68                         @ 080f6b50 0adc
    cmp r4,#0x0                              @ 080f6b52 002c
    beq LAB_080f6bb4                         @ 080f6b54 2ed0
    cmp r4,#0x40                             @ 080f6b56 402c
    beq LAB_080f6be2                         @ 080f6b58 43d0
    b LAB_080f6c4a                           @ 080f6b5a 76e0
DAT_080f6b5c:
    .word  0xfffffe00                     @ 080f6b5c 00feffff
PTR_gPrng_080f6b60:
    .word  gPrng                          @ 080f6b60 40000003
DAT_080f6b64:
    .word  0x00004040                     @ 080f6b64 40400000
LAB_080f6b68:
    cmp r4,#0xc0                             @ 080f6b68 c02c
    beq LAB_080f6c3a                         @ 080f6b6a 66d0
    movs r0,#0x80    @ 080f6b6c 8020
    lsls r0,r0,#0x7    @ 080f6b6e c001
    cmp r4,r0                                @ 080f6b70 8442
    beq LAB_080f6bd6                         @ 080f6b72 30d0
    b LAB_080f6c4a                           @ 080f6b74 69e0
LAB_080f6b76:
    movs r0,#0x80    @ 080f6b76 8020
    lsls r0,r0,#0x8    @ 080f6b78 0002
    cmp r4,r0                                @ 080f6b7a 8442
    beq LAB_080f6bbe                         @ 080f6b7c 1fd0
    cmp r4,r0                                @ 080f6b7e 8442
    bgt LAB_080f6b92                         @ 080f6b80 07dc
    movs r0,#0x81    @ 080f6b82 8120
    lsls r0,r0,#0x7    @ 080f6b84 c001
    cmp r4,r0                                @ 080f6b86 8442
    beq LAB_080f6c0a                         @ 080f6b88 3fd0
    adds r0,#0x40    @ 080f6b8a 4030
    cmp r4,r0                                @ 080f6b8c 8442
    beq LAB_080f6c2c                         @ 080f6b8e 4dd0
    b LAB_080f6c4a                           @ 080f6b90 5be0
LAB_080f6b92:
    ldr r0, DAT_080f6ba4                     @ 080f6b92 0448
    cmp r4,r0                                @ 080f6b94 8442
    beq LAB_080f6bf0                         @ 080f6b96 2bd0
    cmp r4,r0                                @ 080f6b98 8442
    bgt LAB_080f6ba8                         @ 080f6b9a 05dc
    subs r0,#0x40    @ 080f6b9c 4038
    cmp r4,r0                                @ 080f6b9e 8442
    beq LAB_080f6bca                         @ 080f6ba0 13d0
    b LAB_080f6c4a                           @ 080f6ba2 52e0
DAT_080f6ba4:
    .word  0x00008080                     @ 080f6ba4 80800000
LAB_080f6ba8:
    ldr r0, DAT_080f6bb0                     @ 080f6ba8 0148
    cmp r8,r0                                @ 080f6baa 8045
    beq LAB_080f6c26                         @ 080f6bac 3bd0
    b LAB_080f6c4a                           @ 080f6bae 4ce0
DAT_080f6bb0:
    .word  0x000080c0                     @ 080f6bb0 c0800000
LAB_080f6bb4:
    subs r0,r7,#0x4    @ 080f6bb4 381f
    lsls r0,r0,#0x10    @ 080f6bb6 0004
    lsrs r7,r0,#0x10    @ 080f6bb8 070c
    subs r0,r6,#0x4    @ 080f6bba 301f
    b LAB_080f6c46                           @ 080f6bbc 43e0
LAB_080f6bbe:
    subs r0,r7,#0x4    @ 080f6bbe 381f
    lsls r0,r0,#0x10    @ 080f6bc0 0004
    lsrs r7,r0,#0x10    @ 080f6bc2 070c
    adds r0,r6,#0x0    @ 080f6bc4 301c
    subs r0,#0x8    @ 080f6bc6 0838
    b LAB_080f6c46                           @ 080f6bc8 3de0
LAB_080f6bca:
    subs r0,r7,#0x4    @ 080f6bca 381f
    lsls r0,r0,#0x10    @ 080f6bcc 0004
    lsrs r7,r0,#0x10    @ 080f6bce 070c
    adds r0,r6,#0x0    @ 080f6bd0 301c
    subs r0,#0x10    @ 080f6bd2 1038
    b LAB_080f6c46                           @ 080f6bd4 37e0
LAB_080f6bd6:
    adds r0,r7,#0x0    @ 080f6bd6 381c
    subs r0,#0x8    @ 080f6bd8 0838
    lsls r0,r0,#0x10    @ 080f6bda 0004
    lsrs r7,r0,#0x10    @ 080f6bdc 070c
    subs r0,r6,#0x4    @ 080f6bde 301f
    b LAB_080f6c46                           @ 080f6be0 31e0
LAB_080f6be2:
    adds r0,r7,#0x0    @ 080f6be2 381c
    subs r0,#0x8    @ 080f6be4 0838
    lsls r0,r0,#0x10    @ 080f6be6 0004
    lsrs r7,r0,#0x10    @ 080f6be8 070c
    adds r0,r6,#0x0    @ 080f6bea 301c
    subs r0,#0x8    @ 080f6bec 0838
    b LAB_080f6c46                           @ 080f6bee 2ae0
LAB_080f6bf0:
    adds r0,r7,#0x0    @ 080f6bf0 381c
    subs r0,#0x8    @ 080f6bf2 0838
    lsls r0,r0,#0x10    @ 080f6bf4 0004
    lsrs r7,r0,#0x10    @ 080f6bf6 070c
    adds r0,r6,#0x0    @ 080f6bf8 301c
    subs r0,#0x10    @ 080f6bfa 1038
    b LAB_080f6c46                           @ 080f6bfc 23e0
LAB_080f6bfe:
    adds r0,r7,#0x0    @ 080f6bfe 381c
    subs r0,#0x10    @ 080f6c00 1038
    lsls r0,r0,#0x10    @ 080f6c02 0004
    lsrs r7,r0,#0x10    @ 080f6c04 070c
    subs r0,r6,#0x4    @ 080f6c06 301f
    b LAB_080f6c46                           @ 080f6c08 1de0
LAB_080f6c0a:
    adds r0,r7,#0x0    @ 080f6c0a 381c
    subs r0,#0x10    @ 080f6c0c 1038
    lsls r0,r0,#0x10    @ 080f6c0e 0004
    lsrs r7,r0,#0x10    @ 080f6c10 070c
    adds r0,r6,#0x0    @ 080f6c12 301c
    subs r0,#0x8    @ 080f6c14 0838
    b LAB_080f6c46                           @ 080f6c16 16e0
LAB_080f6c18:
    adds r0,r7,#0x0    @ 080f6c18 381c
    subs r0,#0x10    @ 080f6c1a 1038
    lsls r0,r0,#0x10    @ 080f6c1c 0004
    lsrs r7,r0,#0x10    @ 080f6c1e 070c
    adds r0,r6,#0x0    @ 080f6c20 301c
    subs r0,#0x10    @ 080f6c22 1038
    b LAB_080f6c46                           @ 080f6c24 0fe0
LAB_080f6c26:
    adds r0,r7,#0x0    @ 080f6c26 381c
    subs r0,#0x10    @ 080f6c28 1038
    b LAB_080f6c3e                           @ 080f6c2a 08e0
LAB_080f6c2c:
    adds r0,r7,#0x0    @ 080f6c2c 381c
    subs r0,#0x20    @ 080f6c2e 2038
    lsls r0,r0,#0x10    @ 080f6c30 0004
    lsrs r7,r0,#0x10    @ 080f6c32 070c
    adds r0,r6,#0x0    @ 080f6c34 301c
    subs r0,#0x10    @ 080f6c36 1038
    b LAB_080f6c46                           @ 080f6c38 05e0
LAB_080f6c3a:
    adds r0,r7,#0x0    @ 080f6c3a 381c
    subs r0,#0x20    @ 080f6c3c 2038
LAB_080f6c3e:
    lsls r0,r0,#0x10    @ 080f6c3e 0004
    lsrs r7,r0,#0x10    @ 080f6c40 070c
    adds r0,r6,#0x0    @ 080f6c42 301c
    subs r0,#0x20    @ 080f6c44 2038
LAB_080f6c46:
    lsls r0,r0,#0x10    @ 080f6c46 0004
    lsrs r6,r0,#0x10    @ 080f6c48 060c
LAB_080f6c4a:
    movs r0,#0xde    @ 080f6c4a de20
    lsls r0,r0,#0x1    @ 080f6c4c 4000
    adds r5,r1,r0    @ 080f6c4e 0d18
    ldr r1,[r5,#0x0]                         @ 080f6c50 2968
    movs r2,#0x80    @ 080f6c52 8022
    lsls r2,r2,#0x3    @ 080f6c54 d200
    .hword 0x4690    @ 080f6c56 9046
    adds r0,r1,r2    @ 080f6c58 8818
    ldrb r0,[r0,#0x0]                        @ 080f6c5a 0078
    lsls r2,r0,#0x3    @ 080f6c5c c200
    adds r2,r2,r1    @ 080f6c5e 5218
    movs r0,#0xff    @ 080f6c60 ff20
    ands r6,r0    @ 080f6c62 0640
    .hword 0x4660    @ 080f6c64 6046
    orrs r0,r6    @ 080f6c66 3043
    .hword 0x4684    @ 080f6c68 8446
    movs r1,#0xc0    @ 080f6c6a c021
    lsls r1,r1,#0x2    @ 080f6c6c 8900
    adds r0,r1,#0x0    @ 080f6c6e 081c
    .hword 0x4661    @ 080f6c70 6146
    orrs r1,r0    @ 080f6c72 0143
    strh r1,[r2,#0x0]                        @ 080f6c74 1180
    ldr r0, DAT_080f6cc4                     @ 080f6c76 1348
    ands r7,r0    @ 080f6c78 0740
    .hword 0x4648    @ 080f6c7a 4846
    orrs r7,r0    @ 080f6c7c 0743
    ldr r0,[r5,#0x0]                         @ 080f6c7e 2868
    ldr r4, DAT_080f6cc8                     @ 080f6c80 114c
    adds r0,r0,r4    @ 080f6c82 0019
    ldrb r0,[r0,#0x0]                        @ 080f6c84 0078
    lsls r0,r0,#0x9    @ 080f6c86 4002
    orrs r7,r0    @ 080f6c88 0743
    strh r7,[r2,#0x2]                        @ 080f6c8a 5780
    .hword 0x4669    @ 080f6c8c 6946
    ldrh r1,[r1,#0x0]                        @ 080f6c8e 0988
    strh r1,[r2,#0x4]                        @ 080f6c90 9180
    ldr r0,[r5,#0x0]                         @ 080f6c92 2868
    adds r0,r0,r4    @ 080f6c94 0019
    ldrb r0,[r0,#0x0]                        @ 080f6c96 0078
    .hword 0x4651    @ 080f6c98 5146
    adds r2,r3,#0x0    @ 080f6c9a 1a1c
    bl write_obj_affine_scale_diagonal       @ 080f6c9c fff7eaf9
    ldr r0,[r5,#0x0]                         @ 080f6ca0 2868
    add r0,r8                                @ 080f6ca2 4044
    ldrb r1,[r0,#0x0]                        @ 080f6ca4 0178
    adds r1,#0x1    @ 080f6ca6 0131
    strb r1,[r0,#0x0]                        @ 080f6ca8 0170
    ldr r0,[r5,#0x0]                         @ 080f6caa 2868
    adds r0,r0,r4    @ 080f6cac 0019
    ldrb r1,[r0,#0x0]                        @ 080f6cae 0178
    adds r1,#0x1    @ 080f6cb0 0131
    strb r1,[r0,#0x0]                        @ 080f6cb2 0170
LAB_080f6cb4:
    add sp,#0x4                              @ 080f6cb4 01b0
    pop {r3,r4,r5}                           @ 080f6cb6 38bc
    .hword 0x4698    @ 080f6cb8 9846
    .hword 0x46a1    @ 080f6cba a146
    .hword 0x46aa    @ 080f6cbc aa46
    pop {r4,r5,r6,r7}                        @ 080f6cbe f0bc
    pop {r0}                                 @ 080f6cc0 01bc
    bx r0                                    @ 080f6cc2 0047
DAT_080f6cc4:
    .word  0x000001ff                     @ 080f6cc4 ff010000
DAT_080f6cc8:
    .word  0x00000401                     @ 080f6cc8 01040000

@ Emit one affine OBJ entry from packed X/Y in r0, shape/size attributes in u16(r1), and tile attributes in u16(r2). r1 selects coordinate adjustments; r2 is not a direction code. Split r3 into two halfword affine parameters. Return without writing when the OBJ index is0x80 or affine index0x20; otherwise write the OBJ and affine state and advance both allocation counters.
write_pack_obj_attr_by_dir_stacked:
    push {r4,r5,r6,r7,lr}                    @ 080f6ccc f0b5
    .hword 0x4657    @ 080f6cce 5746
    .hword 0x464e    @ 080f6cd0 4e46
    .hword 0x4645    @ 080f6cd2 4546
    push {r5,r6,r7}                          @ 080f6cd4 e0b4
    sub sp,#0x8                              @ 080f6cd6 82b0
    lsls r1,r1,#0x10    @ 080f6cd8 0904
    lsrs r4,r1,#0x10    @ 080f6cda 0c0c
    adds r5,r4,#0x0    @ 080f6cdc 251c
    lsls r2,r2,#0x10    @ 080f6cde 1204
    lsrs r2,r2,#0x10    @ 080f6ce0 120c
    .hword 0x4691    @ 080f6ce2 9146
    lsls r1,r0,#0x10    @ 080f6ce4 0104
    lsrs r7,r1,#0x10    @ 080f6ce6 0f0c
    lsrs r6,r0,#0x10    @ 080f6ce8 060c
    movs r0,#0xff    @ 080f6cea ff20
    lsls r0,r0,#0x8    @ 080f6cec 0002
    .hword 0x4684    @ 080f6cee 8446
    .hword 0x4661    @ 080f6cf0 6146
    ands r1,r4    @ 080f6cf2 2140
    .hword 0x468c    @ 080f6cf4 8c46
    lsls r0,r4,#0x8    @ 080f6cf6 2002
    ldr r2, DAT_080f6d50                     @ 080f6cf8 154a
    adds r1,r2,#0x0    @ 080f6cfa 111c
    ands r0,r1    @ 080f6cfc 0840
    lsls r0,r0,#0x10    @ 080f6cfe 0004
    lsrs r0,r0,#0x10    @ 080f6d00 000c
    .hword 0x4682    @ 080f6d02 8246
    lsrs r0,r3,#0x10    @ 080f6d04 180c
    str r0,[sp,#0x0]                         @ 080f6d06 0090
    lsls r3,r3,#0x10    @ 080f6d08 1b04
    lsrs r3,r3,#0x10    @ 080f6d0a 1b0c
    str r3,[sp,#0x4]                         @ 080f6d0c 0193
    ldr r1, PTR_gPrng_080f6d54               @ 080f6d0e 1149
    movs r2,#0xde    @ 080f6d10 de22
    lsls r2,r2,#0x1    @ 080f6d12 5200
    adds r0,r1,r2    @ 080f6d14 8818
    ldr r2,[r0,#0x0]                         @ 080f6d16 0268
    movs r3,#0x80    @ 080f6d18 8023
    lsls r3,r3,#0x3    @ 080f6d1a db00
    adds r0,r2,r3    @ 080f6d1c d018
    ldrb r0,[r0,#0x0]                        @ 080f6d1e 0078
    cmp r0,#0x80                             @ 080f6d20 8028
    bne LAB_080f6d26                         @ 080f6d22 00d1
    b LAB_080f6eae                           @ 080f6d24 c3e0
LAB_080f6d26:
    adds r3,#0x1    @ 080f6d26 0133
    adds r0,r2,r3    @ 080f6d28 d018
    ldrb r0,[r0,#0x0]                        @ 080f6d2a 0078
    cmp r0,#0x20                             @ 080f6d2c 2028
    bne LAB_080f6d32                         @ 080f6d2e 00d1
    b LAB_080f6eae                           @ 080f6d30 bde0
LAB_080f6d32:
    ldr r0, DAT_080f6d58                     @ 080f6d32 0948
    cmp r4,r0                                @ 080f6d34 8442
    beq LAB_080f6df2                         @ 080f6d36 5cd0
    cmp r4,r0                                @ 080f6d38 8442
    bgt LAB_080f6d6a                         @ 080f6d3a 16dc
    cmp r4,#0x80                             @ 080f6d3c 802c
    beq LAB_080f6e0c                         @ 080f6d3e 65d0
    cmp r4,#0x80                             @ 080f6d40 802c
    bgt LAB_080f6d5c                         @ 080f6d42 0bdc
    cmp r4,#0x0                              @ 080f6d44 002c
    beq LAB_080f6da8                         @ 080f6d46 2fd0
    cmp r4,#0x40                             @ 080f6d48 402c
    beq LAB_080f6dd6                         @ 080f6d4a 44d0
    b LAB_080f6e3e                           @ 080f6d4c 77e0
    .zero  0x2
DAT_080f6d50:
    .word  0xfffffe00                     @ 080f6d50 00feffff
PTR_gPrng_080f6d54:
    .word  gPrng                          @ 080f6d54 40000003
DAT_080f6d58:
    .word  0x00004040                     @ 080f6d58 40400000
LAB_080f6d5c:
    cmp r4,#0xc0                             @ 080f6d5c c02c
    beq LAB_080f6e2e                         @ 080f6d5e 66d0
    movs r0,#0x80    @ 080f6d60 8020
    lsls r0,r0,#0x7    @ 080f6d62 c001
    cmp r4,r0                                @ 080f6d64 8442
    beq LAB_080f6dca                         @ 080f6d66 30d0
    b LAB_080f6e3e                           @ 080f6d68 69e0
LAB_080f6d6a:
    movs r0,#0x80    @ 080f6d6a 8020
    lsls r0,r0,#0x8    @ 080f6d6c 0002
    cmp r4,r0                                @ 080f6d6e 8442
    beq LAB_080f6db2                         @ 080f6d70 1fd0
    cmp r4,r0                                @ 080f6d72 8442
    bgt LAB_080f6d86                         @ 080f6d74 07dc
    movs r0,#0x81    @ 080f6d76 8120
    lsls r0,r0,#0x7    @ 080f6d78 c001
    cmp r4,r0                                @ 080f6d7a 8442
    beq LAB_080f6dfe                         @ 080f6d7c 3fd0
    adds r0,#0x40    @ 080f6d7e 4030
    cmp r4,r0                                @ 080f6d80 8442
    beq LAB_080f6e20                         @ 080f6d82 4dd0
    b LAB_080f6e3e                           @ 080f6d84 5be0
LAB_080f6d86:
    ldr r0, DAT_080f6d98                     @ 080f6d86 0448
    cmp r4,r0                                @ 080f6d88 8442
    beq LAB_080f6de4                         @ 080f6d8a 2bd0
    cmp r4,r0                                @ 080f6d8c 8442
    bgt LAB_080f6d9c                         @ 080f6d8e 05dc
    subs r0,#0x40    @ 080f6d90 4038
    cmp r4,r0                                @ 080f6d92 8442
    beq LAB_080f6dbe                         @ 080f6d94 13d0
    b LAB_080f6e3e                           @ 080f6d96 52e0
DAT_080f6d98:
    .word  0x00008080                     @ 080f6d98 80800000
LAB_080f6d9c:
    ldr r0, DAT_080f6da4                     @ 080f6d9c 0148
    cmp r5,r0                                @ 080f6d9e 8542
    beq LAB_080f6e1a                         @ 080f6da0 3bd0
    b LAB_080f6e3e                           @ 080f6da2 4ce0
DAT_080f6da4:
    .word  0x000080c0                     @ 080f6da4 c0800000
LAB_080f6da8:
    subs r0,r7,#0x4    @ 080f6da8 381f
    lsls r0,r0,#0x10    @ 080f6daa 0004
    lsrs r7,r0,#0x10    @ 080f6dac 070c
    subs r0,r6,#0x4    @ 080f6dae 301f
    b LAB_080f6e3a                           @ 080f6db0 43e0
LAB_080f6db2:
    subs r0,r7,#0x4    @ 080f6db2 381f
    lsls r0,r0,#0x10    @ 080f6db4 0004
    lsrs r7,r0,#0x10    @ 080f6db6 070c
    adds r0,r6,#0x0    @ 080f6db8 301c
    subs r0,#0x8    @ 080f6dba 0838
    b LAB_080f6e3a                           @ 080f6dbc 3de0
LAB_080f6dbe:
    subs r0,r7,#0x4    @ 080f6dbe 381f
    lsls r0,r0,#0x10    @ 080f6dc0 0004
    lsrs r7,r0,#0x10    @ 080f6dc2 070c
    adds r0,r6,#0x0    @ 080f6dc4 301c
    subs r0,#0x10    @ 080f6dc6 1038
    b LAB_080f6e3a                           @ 080f6dc8 37e0
LAB_080f6dca:
    adds r0,r7,#0x0    @ 080f6dca 381c
    subs r0,#0x8    @ 080f6dcc 0838
    lsls r0,r0,#0x10    @ 080f6dce 0004
    lsrs r7,r0,#0x10    @ 080f6dd0 070c
    subs r0,r6,#0x4    @ 080f6dd2 301f
    b LAB_080f6e3a                           @ 080f6dd4 31e0
LAB_080f6dd6:
    adds r0,r7,#0x0    @ 080f6dd6 381c
    subs r0,#0x8    @ 080f6dd8 0838
    lsls r0,r0,#0x10    @ 080f6dda 0004
    lsrs r7,r0,#0x10    @ 080f6ddc 070c
    adds r0,r6,#0x0    @ 080f6dde 301c
    subs r0,#0x8    @ 080f6de0 0838
    b LAB_080f6e3a                           @ 080f6de2 2ae0
LAB_080f6de4:
    adds r0,r7,#0x0    @ 080f6de4 381c
    subs r0,#0x8    @ 080f6de6 0838
    lsls r0,r0,#0x10    @ 080f6de8 0004
    lsrs r7,r0,#0x10    @ 080f6dea 070c
    adds r0,r6,#0x0    @ 080f6dec 301c
    subs r0,#0x10    @ 080f6dee 1038
    b LAB_080f6e3a                           @ 080f6df0 23e0
LAB_080f6df2:
    adds r0,r7,#0x0    @ 080f6df2 381c
    subs r0,#0x10    @ 080f6df4 1038
    lsls r0,r0,#0x10    @ 080f6df6 0004
    lsrs r7,r0,#0x10    @ 080f6df8 070c
    subs r0,r6,#0x4    @ 080f6dfa 301f
    b LAB_080f6e3a                           @ 080f6dfc 1de0
LAB_080f6dfe:
    adds r0,r7,#0x0    @ 080f6dfe 381c
    subs r0,#0x10    @ 080f6e00 1038
    lsls r0,r0,#0x10    @ 080f6e02 0004
    lsrs r7,r0,#0x10    @ 080f6e04 070c
    adds r0,r6,#0x0    @ 080f6e06 301c
    subs r0,#0x8    @ 080f6e08 0838
    b LAB_080f6e3a                           @ 080f6e0a 16e0
LAB_080f6e0c:
    adds r0,r7,#0x0    @ 080f6e0c 381c
    subs r0,#0x10    @ 080f6e0e 1038
    lsls r0,r0,#0x10    @ 080f6e10 0004
    lsrs r7,r0,#0x10    @ 080f6e12 070c
    adds r0,r6,#0x0    @ 080f6e14 301c
    subs r0,#0x10    @ 080f6e16 1038
    b LAB_080f6e3a                           @ 080f6e18 0fe0
LAB_080f6e1a:
    adds r0,r7,#0x0    @ 080f6e1a 381c
    subs r0,#0x10    @ 080f6e1c 1038
    b LAB_080f6e32                           @ 080f6e1e 08e0
LAB_080f6e20:
    adds r0,r7,#0x0    @ 080f6e20 381c
    subs r0,#0x20    @ 080f6e22 2038
    lsls r0,r0,#0x10    @ 080f6e24 0004
    lsrs r7,r0,#0x10    @ 080f6e26 070c
    adds r0,r6,#0x0    @ 080f6e28 301c
    subs r0,#0x10    @ 080f6e2a 1038
    b LAB_080f6e3a                           @ 080f6e2c 05e0
LAB_080f6e2e:
    adds r0,r7,#0x0    @ 080f6e2e 381c
    subs r0,#0x20    @ 080f6e30 2038
LAB_080f6e32:
    lsls r0,r0,#0x10    @ 080f6e32 0004
    lsrs r7,r0,#0x10    @ 080f6e34 070c
    adds r0,r6,#0x0    @ 080f6e36 301c
    subs r0,#0x20    @ 080f6e38 2038
LAB_080f6e3a:
    lsls r0,r0,#0x10    @ 080f6e3a 0004
    lsrs r6,r0,#0x10    @ 080f6e3c 060c
LAB_080f6e3e:
    movs r0,#0xde    @ 080f6e3e de20
    lsls r0,r0,#0x1    @ 080f6e40 4000
    adds r5,r1,r0    @ 080f6e42 0d18
    ldr r1,[r5,#0x0]                         @ 080f6e44 2968
    movs r2,#0x80    @ 080f6e46 8022
    lsls r2,r2,#0x3    @ 080f6e48 d200
    .hword 0x4690    @ 080f6e4a 9046
    adds r0,r1,r2    @ 080f6e4c 8818
    ldrb r0,[r0,#0x0]                        @ 080f6e4e 0078
    lsls r2,r0,#0x3    @ 080f6e50 c200
    adds r2,r2,r1    @ 080f6e52 5218
    movs r0,#0xff    @ 080f6e54 ff20
    ands r6,r0    @ 080f6e56 0640
    .hword 0x4663    @ 080f6e58 6346
    orrs r3,r6    @ 080f6e5a 3343
    movs r1,#0x8c    @ 080f6e5c 8c21
    lsls r1,r1,#0x6    @ 080f6e5e 8901
    adds r0,r1,#0x0    @ 080f6e60 081c
    orrs r3,r0    @ 080f6e62 0343
    strh r3,[r2,#0x0]                        @ 080f6e64 1380
    ldr r3, DAT_080f6ec0                     @ 080f6e66 164b
    ands r7,r3    @ 080f6e68 1f40
    .hword 0x4650    @ 080f6e6a 5046
    orrs r7,r0    @ 080f6e6c 0743
    ldr r0,[r5,#0x0]                         @ 080f6e6e 2868
    ldr r4, DAT_080f6ec4                     @ 080f6e70 144c
    adds r0,r0,r4    @ 080f6e72 0019
    ldrb r0,[r0,#0x0]                        @ 080f6e74 0078
    lsls r0,r0,#0x9    @ 080f6e76 4002
    orrs r7,r0    @ 080f6e78 0743
    strh r7,[r2,#0x2]                        @ 080f6e7a 5780
    movs r1,#0xc0    @ 080f6e7c c021
    lsls r1,r1,#0x4    @ 080f6e7e 0901
    .hword 0x4648    @ 080f6e80 4846
    ands r1,r0    @ 080f6e82 0140
    ands r0,r3    @ 080f6e84 1840
    lsls r0,r0,#0x1    @ 080f6e86 4000
    orrs r1,r0    @ 080f6e88 0143
    strh r1,[r2,#0x4]                        @ 080f6e8a 9180
    ldr r0,[r5,#0x0]                         @ 080f6e8c 2868
    adds r0,r0,r4    @ 080f6e8e 0019
    ldrb r0,[r0,#0x0]                        @ 080f6e90 0078
    ldr r1,[sp,#0x0]                         @ 080f6e92 0099
    ldr r2,[sp,#0x4]                         @ 080f6e94 019a
    bl write_obj_affine_rot_scale            @ 080f6e96 fff701f9
    ldr r0,[r5,#0x0]                         @ 080f6e9a 2868
    add r0,r8                                @ 080f6e9c 4044
    ldrb r1,[r0,#0x0]                        @ 080f6e9e 0178
    adds r1,#0x1    @ 080f6ea0 0131
    strb r1,[r0,#0x0]                        @ 080f6ea2 0170
    ldr r0,[r5,#0x0]                         @ 080f6ea4 2868
    adds r0,r0,r4    @ 080f6ea6 0019
    ldrb r1,[r0,#0x0]                        @ 080f6ea8 0178
    adds r1,#0x1    @ 080f6eaa 0131
    strb r1,[r0,#0x0]                        @ 080f6eac 0170
LAB_080f6eae:
    add sp,#0x8                              @ 080f6eae 02b0
    pop {r3,r4,r5}                           @ 080f6eb0 38bc
    .hword 0x4698    @ 080f6eb2 9846
    .hword 0x46a1    @ 080f6eb4 a146
    .hword 0x46aa    @ 080f6eb6 aa46
    pop {r4,r5,r6,r7}                        @ 080f6eb8 f0bc
    pop {r0}                                 @ 080f6eba 01bc
    bx r0                                    @ 080f6ebc 0047
    .zero  0x2
DAT_080f6ec0:
    .word  0x000001ff                     @ 080f6ec0 ff010000
DAT_080f6ec4:
    .word  0x00000401                     @ 080f6ec4 01040000

@ Pack scene card sprite OAM writer (tall+affine_double, no mosaic, diagonal scale). attr0 = 0x2300 (shape=tall, mode=affine_double, mosaic=off). Differs from write_pack_obj_attr_by_dir_tall_mosaic (0x080f6604): mosaic bit off, affine callee is write_obj_affine_scale_diagonal (0x080f6074). Extracts r3 low16/high16 to sp[0]/sp[4], passes both to write_obj_affine_scale_diagonal. Direct caller: 0x080d5264 (scene_pack).
@ 
@ Constants:
@ - ATTR0_TALL_AFF_NO_MOSAIC = 0x2300 (shape=0b10=tall, mode=0b11=affine_double, mosaic=0)
@ - MAX_SPRITE_SENTINEL = 0x80
@ - SLOT_OFFSET = 0x1bc (0xde*2)
@ - STRIDE_OFFSET = 0x401 (DAT_080f70c0)
@ - X_MASK = 0x1ff (DAT_080f70bc)
write_pack_obj_attr_by_dir_tall_diag:
    push {r4,r5,r6,r7,lr}                    @ 080f6ec8 f0b5
    .hword 0x4657    @ 080f6eca 5746
    .hword 0x464e    @ 080f6ecc 4e46
    .hword 0x4645    @ 080f6ece 4546
    push {r5,r6,r7}                          @ 080f6ed0 e0b4
    sub sp,#0x8                              @ 080f6ed2 82b0
    lsls r1,r1,#0x10    @ 080f6ed4 0904
    lsrs r4,r1,#0x10    @ 080f6ed6 0c0c
    adds r5,r4,#0x0    @ 080f6ed8 251c
    lsls r2,r2,#0x10    @ 080f6eda 1204
    lsrs r2,r2,#0x10    @ 080f6edc 120c
    .hword 0x4691    @ 080f6ede 9146
    lsls r1,r0,#0x10    @ 080f6ee0 0104
    lsrs r7,r1,#0x10    @ 080f6ee2 0f0c
    lsrs r6,r0,#0x10    @ 080f6ee4 060c
    movs r0,#0xff    @ 080f6ee6 ff20
    lsls r0,r0,#0x8    @ 080f6ee8 0002
    .hword 0x4684    @ 080f6eea 8446
    .hword 0x4661    @ 080f6eec 6146
    ands r1,r4    @ 080f6eee 2140
    .hword 0x468c    @ 080f6ef0 8c46
    lsls r0,r4,#0x8    @ 080f6ef2 2002
    ldr r2, DAT_080f6f4c                     @ 080f6ef4 154a
    adds r1,r2,#0x0    @ 080f6ef6 111c
    ands r0,r1    @ 080f6ef8 0840
    lsls r0,r0,#0x10    @ 080f6efa 0004
    lsrs r0,r0,#0x10    @ 080f6efc 000c
    .hword 0x4682    @ 080f6efe 8246
    lsls r0,r3,#0x10    @ 080f6f00 1804
    lsrs r0,r0,#0x10    @ 080f6f02 000c
    str r0,[sp,#0x0]                         @ 080f6f04 0090
    lsrs r3,r3,#0x10    @ 080f6f06 1b0c
    str r3,[sp,#0x4]                         @ 080f6f08 0193
    ldr r1, PTR_gPrng_080f6f50               @ 080f6f0a 1149
    movs r3,#0xde    @ 080f6f0c de23
    lsls r3,r3,#0x1    @ 080f6f0e 5b00
    adds r0,r1,r3    @ 080f6f10 c818
    ldr r2,[r0,#0x0]                         @ 080f6f12 0268
    movs r3,#0x80    @ 080f6f14 8023
    lsls r3,r3,#0x3    @ 080f6f16 db00
    adds r0,r2,r3    @ 080f6f18 d018
    ldrb r0,[r0,#0x0]                        @ 080f6f1a 0078
    cmp r0,#0x80                             @ 080f6f1c 8028
    bne LAB_080f6f22                         @ 080f6f1e 00d1
    b LAB_080f70aa                           @ 080f6f20 c3e0
LAB_080f6f22:
    adds r3,#0x1    @ 080f6f22 0133
    adds r0,r2,r3    @ 080f6f24 d018
    ldrb r0,[r0,#0x0]                        @ 080f6f26 0078
    cmp r0,#0x20                             @ 080f6f28 2028
    bne LAB_080f6f2e                         @ 080f6f2a 00d1
    b LAB_080f70aa                           @ 080f6f2c bde0
LAB_080f6f2e:
    ldr r0, DAT_080f6f54                     @ 080f6f2e 0948
    cmp r4,r0                                @ 080f6f30 8442
    beq LAB_080f6fee                         @ 080f6f32 5cd0
    cmp r4,r0                                @ 080f6f34 8442
    bgt LAB_080f6f66                         @ 080f6f36 16dc
    cmp r4,#0x80                             @ 080f6f38 802c
    beq LAB_080f7008                         @ 080f6f3a 65d0
    cmp r4,#0x80                             @ 080f6f3c 802c
    bgt LAB_080f6f58                         @ 080f6f3e 0bdc
    cmp r4,#0x0                              @ 080f6f40 002c
    beq LAB_080f6fa4                         @ 080f6f42 2fd0
    cmp r4,#0x40                             @ 080f6f44 402c
    beq LAB_080f6fd2                         @ 080f6f46 44d0
    b LAB_080f703a                           @ 080f6f48 77e0
    .zero  0x2
DAT_080f6f4c:
    .word  0xfffffe00                     @ 080f6f4c 00feffff
PTR_gPrng_080f6f50:
    .word  gPrng                          @ 080f6f50 40000003
DAT_080f6f54:
    .word  0x00004040                     @ 080f6f54 40400000
LAB_080f6f58:
    cmp r4,#0xc0                             @ 080f6f58 c02c
    beq LAB_080f702a                         @ 080f6f5a 66d0
    movs r0,#0x80    @ 080f6f5c 8020
    lsls r0,r0,#0x7    @ 080f6f5e c001
    cmp r4,r0                                @ 080f6f60 8442
    beq LAB_080f6fc6                         @ 080f6f62 30d0
    b LAB_080f703a                           @ 080f6f64 69e0
LAB_080f6f66:
    movs r0,#0x80    @ 080f6f66 8020
    lsls r0,r0,#0x8    @ 080f6f68 0002
    cmp r4,r0                                @ 080f6f6a 8442
    beq LAB_080f6fae                         @ 080f6f6c 1fd0
    cmp r4,r0                                @ 080f6f6e 8442
    bgt LAB_080f6f82                         @ 080f6f70 07dc
    movs r0,#0x81    @ 080f6f72 8120
    lsls r0,r0,#0x7    @ 080f6f74 c001
    cmp r4,r0                                @ 080f6f76 8442
    beq LAB_080f6ffa                         @ 080f6f78 3fd0
    adds r0,#0x40    @ 080f6f7a 4030
    cmp r4,r0                                @ 080f6f7c 8442
    beq LAB_080f701c                         @ 080f6f7e 4dd0
    b LAB_080f703a                           @ 080f6f80 5be0
LAB_080f6f82:
    ldr r0, DAT_080f6f94                     @ 080f6f82 0448
    cmp r4,r0                                @ 080f6f84 8442
    beq LAB_080f6fe0                         @ 080f6f86 2bd0
    cmp r4,r0                                @ 080f6f88 8442
    bgt LAB_080f6f98                         @ 080f6f8a 05dc
    subs r0,#0x40    @ 080f6f8c 4038
    cmp r4,r0                                @ 080f6f8e 8442
    beq LAB_080f6fba                         @ 080f6f90 13d0
    b LAB_080f703a                           @ 080f6f92 52e0
DAT_080f6f94:
    .word  0x00008080                     @ 080f6f94 80800000
LAB_080f6f98:
    ldr r0, DAT_080f6fa0                     @ 080f6f98 0148
    cmp r5,r0                                @ 080f6f9a 8542
    beq LAB_080f7016                         @ 080f6f9c 3bd0
    b LAB_080f703a                           @ 080f6f9e 4ce0
DAT_080f6fa0:
    .word  0x000080c0                     @ 080f6fa0 c0800000
LAB_080f6fa4:
    subs r0,r7,#0x4    @ 080f6fa4 381f
    lsls r0,r0,#0x10    @ 080f6fa6 0004
    lsrs r7,r0,#0x10    @ 080f6fa8 070c
    subs r0,r6,#0x4    @ 080f6faa 301f
    b LAB_080f7036                           @ 080f6fac 43e0
LAB_080f6fae:
    subs r0,r7,#0x4    @ 080f6fae 381f
    lsls r0,r0,#0x10    @ 080f6fb0 0004
    lsrs r7,r0,#0x10    @ 080f6fb2 070c
    adds r0,r6,#0x0    @ 080f6fb4 301c
    subs r0,#0x8    @ 080f6fb6 0838
    b LAB_080f7036                           @ 080f6fb8 3de0
LAB_080f6fba:
    subs r0,r7,#0x4    @ 080f6fba 381f
    lsls r0,r0,#0x10    @ 080f6fbc 0004
    lsrs r7,r0,#0x10    @ 080f6fbe 070c
    adds r0,r6,#0x0    @ 080f6fc0 301c
    subs r0,#0x10    @ 080f6fc2 1038
    b LAB_080f7036                           @ 080f6fc4 37e0
LAB_080f6fc6:
    adds r0,r7,#0x0    @ 080f6fc6 381c
    subs r0,#0x8    @ 080f6fc8 0838
    lsls r0,r0,#0x10    @ 080f6fca 0004
    lsrs r7,r0,#0x10    @ 080f6fcc 070c
    subs r0,r6,#0x4    @ 080f6fce 301f
    b LAB_080f7036                           @ 080f6fd0 31e0
LAB_080f6fd2:
    adds r0,r7,#0x0    @ 080f6fd2 381c
    subs r0,#0x8    @ 080f6fd4 0838
    lsls r0,r0,#0x10    @ 080f6fd6 0004
    lsrs r7,r0,#0x10    @ 080f6fd8 070c
    adds r0,r6,#0x0    @ 080f6fda 301c
    subs r0,#0x8    @ 080f6fdc 0838
    b LAB_080f7036                           @ 080f6fde 2ae0
LAB_080f6fe0:
    adds r0,r7,#0x0    @ 080f6fe0 381c
    subs r0,#0x8    @ 080f6fe2 0838
    lsls r0,r0,#0x10    @ 080f6fe4 0004
    lsrs r7,r0,#0x10    @ 080f6fe6 070c
    adds r0,r6,#0x0    @ 080f6fe8 301c
    subs r0,#0x10    @ 080f6fea 1038
    b LAB_080f7036                           @ 080f6fec 23e0
LAB_080f6fee:
    adds r0,r7,#0x0    @ 080f6fee 381c
    subs r0,#0x10    @ 080f6ff0 1038
    lsls r0,r0,#0x10    @ 080f6ff2 0004
    lsrs r7,r0,#0x10    @ 080f6ff4 070c
    subs r0,r6,#0x4    @ 080f6ff6 301f
    b LAB_080f7036                           @ 080f6ff8 1de0
LAB_080f6ffa:
    adds r0,r7,#0x0    @ 080f6ffa 381c
    subs r0,#0x10    @ 080f6ffc 1038
    lsls r0,r0,#0x10    @ 080f6ffe 0004
    lsrs r7,r0,#0x10    @ 080f7000 070c
    adds r0,r6,#0x0    @ 080f7002 301c
    subs r0,#0x8    @ 080f7004 0838
    b LAB_080f7036                           @ 080f7006 16e0
LAB_080f7008:
    adds r0,r7,#0x0    @ 080f7008 381c
    subs r0,#0x10    @ 080f700a 1038
    lsls r0,r0,#0x10    @ 080f700c 0004
    lsrs r7,r0,#0x10    @ 080f700e 070c
    adds r0,r6,#0x0    @ 080f7010 301c
    subs r0,#0x10    @ 080f7012 1038
    b LAB_080f7036                           @ 080f7014 0fe0
LAB_080f7016:
    adds r0,r7,#0x0    @ 080f7016 381c
    subs r0,#0x10    @ 080f7018 1038
    b LAB_080f702e                           @ 080f701a 08e0
LAB_080f701c:
    adds r0,r7,#0x0    @ 080f701c 381c
    subs r0,#0x20    @ 080f701e 2038
    lsls r0,r0,#0x10    @ 080f7020 0004
    lsrs r7,r0,#0x10    @ 080f7022 070c
    adds r0,r6,#0x0    @ 080f7024 301c
    subs r0,#0x10    @ 080f7026 1038
    b LAB_080f7036                           @ 080f7028 05e0
LAB_080f702a:
    adds r0,r7,#0x0    @ 080f702a 381c
    subs r0,#0x20    @ 080f702c 2038
LAB_080f702e:
    lsls r0,r0,#0x10    @ 080f702e 0004
    lsrs r7,r0,#0x10    @ 080f7030 070c
    adds r0,r6,#0x0    @ 080f7032 301c
    subs r0,#0x20    @ 080f7034 2038
LAB_080f7036:
    lsls r0,r0,#0x10    @ 080f7036 0004
    lsrs r6,r0,#0x10    @ 080f7038 060c
LAB_080f703a:
    movs r0,#0xde    @ 080f703a de20
    lsls r0,r0,#0x1    @ 080f703c 4000
    adds r5,r1,r0    @ 080f703e 0d18
    ldr r1,[r5,#0x0]                         @ 080f7040 2968
    movs r2,#0x80    @ 080f7042 8022
    lsls r2,r2,#0x3    @ 080f7044 d200
    .hword 0x4690    @ 080f7046 9046
    adds r0,r1,r2    @ 080f7048 8818
    ldrb r0,[r0,#0x0]                        @ 080f704a 0078
    lsls r2,r0,#0x3    @ 080f704c c200
    adds r2,r2,r1    @ 080f704e 5218
    movs r0,#0xff    @ 080f7050 ff20
    ands r6,r0    @ 080f7052 0640
    .hword 0x4663    @ 080f7054 6346
    orrs r3,r6    @ 080f7056 3343
    movs r1,#0x8c    @ 080f7058 8c21
    lsls r1,r1,#0x6    @ 080f705a 8901
    adds r0,r1,#0x0    @ 080f705c 081c
    orrs r3,r0    @ 080f705e 0343
    strh r3,[r2,#0x0]                        @ 080f7060 1380
    ldr r3, DAT_080f70bc                     @ 080f7062 164b
    ands r7,r3    @ 080f7064 1f40
    .hword 0x4650    @ 080f7066 5046
    orrs r7,r0    @ 080f7068 0743
    ldr r0,[r5,#0x0]                         @ 080f706a 2868
    ldr r4, DAT_080f70c0                     @ 080f706c 144c
    adds r0,r0,r4    @ 080f706e 0019
    ldrb r0,[r0,#0x0]                        @ 080f7070 0078
    lsls r0,r0,#0x9    @ 080f7072 4002
    orrs r7,r0    @ 080f7074 0743
    strh r7,[r2,#0x2]                        @ 080f7076 5780
    movs r1,#0xc0    @ 080f7078 c021
    lsls r1,r1,#0x4    @ 080f707a 0901
    .hword 0x4648    @ 080f707c 4846
    ands r1,r0    @ 080f707e 0140
    ands r0,r3    @ 080f7080 1840
    lsls r0,r0,#0x1    @ 080f7082 4000
    orrs r1,r0    @ 080f7084 0143
    strh r1,[r2,#0x4]                        @ 080f7086 9180
    ldr r0,[r5,#0x0]                         @ 080f7088 2868
    adds r0,r0,r4    @ 080f708a 0019
    ldrb r0,[r0,#0x0]                        @ 080f708c 0078
    ldr r1,[sp,#0x0]                         @ 080f708e 0099
    ldr r2,[sp,#0x4]                         @ 080f7090 019a
    bl write_obj_affine_scale_diagonal       @ 080f7092 fef7efff
    ldr r0,[r5,#0x0]                         @ 080f7096 2868
    add r0,r8                                @ 080f7098 4044
    ldrb r1,[r0,#0x0]                        @ 080f709a 0178
    adds r1,#0x1    @ 080f709c 0131
    strb r1,[r0,#0x0]                        @ 080f709e 0170
    ldr r0,[r5,#0x0]                         @ 080f70a0 2868
    adds r0,r0,r4    @ 080f70a2 0019
    ldrb r1,[r0,#0x0]                        @ 080f70a4 0178
    adds r1,#0x1    @ 080f70a6 0131
    strb r1,[r0,#0x0]                        @ 080f70a8 0170
LAB_080f70aa:
    add sp,#0x8                              @ 080f70aa 02b0
    pop {r3,r4,r5}                           @ 080f70ac 38bc
    .hword 0x4698    @ 080f70ae 9846
    .hword 0x46a1    @ 080f70b0 a146
    .hword 0x46aa    @ 080f70b2 aa46
    pop {r4,r5,r6,r7}                        @ 080f70b4 f0bc
    pop {r0}                                 @ 080f70b6 01bc
    bx r0                                    @ 080f70b8 0047
    .zero  0x2
DAT_080f70bc:
    .word  0x000001ff                     @ 080f70bc ff010000
DAT_080f70c0:
    .word  0x00000401                     @ 080f70c0 01040000

@ Write OAM attr0/1/2 (from r2 ptr) to AOB slot array at gPrng+0x1bc, then increment slot write ptr. Skips if slot ptr byte==0x80 (full). Slot stride 8 bytes (lsls r1,#3).
push_oam_entry_to_aob_slot:
    push {r4,lr}                             @ 080f70c4 10b5
    adds r2,r0,#0x0    @ 080f70c6 021c
    ldr r0, PTR_gPrng_080f7104               @ 080f70c8 0e48
    movs r1,#0xde    @ 080f70ca de21
    lsls r1,r1,#0x1    @ 080f70cc 4900
    adds r4,r0,r1    @ 080f70ce 4418
    ldr r3,[r4,#0x0]                         @ 080f70d0 2368
    movs r1,#0x80    @ 080f70d2 8021
    lsls r1,r1,#0x3    @ 080f70d4 c900
    adds r0,r3,r1    @ 080f70d6 5818
    ldrb r1,[r0,#0x0]                        @ 080f70d8 0178
    cmp r1,#0x80                             @ 080f70da 8029
    beq LAB_080f70fe                         @ 080f70dc 0fd0
    lsls r1,r1,#0x3    @ 080f70de c900
    adds r1,r1,r3    @ 080f70e0 c918
    ldrh r0,[r2,#0x0]                        @ 080f70e2 1088
    strh r0,[r1,#0x0]                        @ 080f70e4 0880
    adds r2,#0x2    @ 080f70e6 0232
    ldrh r0,[r2,#0x0]                        @ 080f70e8 1088
    strh r0,[r1,#0x2]                        @ 080f70ea 4880
    ldrh r0,[r2,#0x2]                        @ 080f70ec 5088
    strh r0,[r1,#0x4]                        @ 080f70ee 8880
    ldr r0,[r4,#0x0]                         @ 080f70f0 2068
    movs r1,#0x80    @ 080f70f2 8021
    lsls r1,r1,#0x3    @ 080f70f4 c900
    adds r0,r0,r1    @ 080f70f6 4018
    ldrb r1,[r0,#0x0]                        @ 080f70f8 0178
    adds r1,#0x1    @ 080f70fa 0131
    strb r1,[r0,#0x0]                        @ 080f70fc 0170
LAB_080f70fe:
    pop {r4}                                 @ 080f70fe 10bc
    pop {r0}                                 @ 080f7100 01bc
    bx r0                                    @ 080f7102 0047
PTR_gPrng_080f7104:
    .word  gPrng                          @ 080f7104 40000003

@ Pack scene card sprite OAM writer (square+affine_double, no mosaic, attr-pairs callee). attr0 = 0x0300 (shape=square, mode=affine_double, mosaic=off). Differs from write_pack_obj_attr_by_dir_sq_mosaic (0x080f6260): mosaic bit off, callee is write_oam_entry_attr_pairs (0x080f6144). r2 spilled to r9, r3 to r10 at prologue. 15 direction branches adjust x/y, write attr0/1/2, increment count bytes. indeg=0, runtime function-pointer call.
@ 
@ Constants:
@ - ATTR0_SQ_AFF_NO_MOSAIC = 0x0300 (shape=0b00=square, mode=0b11=affine_double, mosaic=0)
@ - MAX_SPRITE_SENTINEL = 0x80
@ - SLOT_OFFSET = 0x1bc (0xde*2)
@ - STRIDE_OFFSET = 0x401 (DAT_080f72e4)
@ - X_MASK = 0x1ff (DAT_080f72e0)
write_pack_obj_attr_by_dir_sq_pairs:
    push {r4,r5,r6,r7,lr}                    @ 080f7108 f0b5
    .hword 0x4657    @ 080f710a 5746
    .hword 0x464e    @ 080f710c 4e46
    .hword 0x4645    @ 080f710e 4546
    push {r5,r6,r7}                          @ 080f7110 e0b4
    sub sp,#0x4                              @ 080f7112 81b0
    .hword 0x4691    @ 080f7114 9146
    .hword 0x469a    @ 080f7116 9a46
    lsls r2,r0,#0x10    @ 080f7118 0204
    lsrs r3,r2,#0x10    @ 080f711a 130c
    lsrs r4,r0,#0x10    @ 080f711c 040c
    lsrs r0,r1,#0x10    @ 080f711e 080c
    .hword 0x4680    @ 080f7120 8046
    lsls r1,r1,#0x10    @ 080f7122 0904
    lsrs r2,r1,#0x10    @ 080f7124 0a0c
    str r2,[sp,#0x0]                         @ 080f7126 0092
    movs r7,#0xff    @ 080f7128 ff27
    lsls r7,r7,#0x8    @ 080f712a 3f02
    ands r7,r2    @ 080f712c 1740
    lsls r0,r2,#0x8    @ 080f712e 1002
    ldr r5, DAT_080f717c                     @ 080f7130 124d
    adds r1,r5,#0x0    @ 080f7132 291c
    ands r0,r1    @ 080f7134 0840
    lsls r0,r0,#0x10    @ 080f7136 0004
    lsrs r0,r0,#0x10    @ 080f7138 000c
    .hword 0x4684    @ 080f713a 8446
    ldr r1, PTR_gPrng_080f7180               @ 080f713c 1049
    movs r5,#0xde    @ 080f713e de25
    lsls r5,r5,#0x1    @ 080f7140 6d00
    adds r0,r1,r5    @ 080f7142 4819
    ldr r6,[r0,#0x0]                         @ 080f7144 0668
    movs r5,#0x80    @ 080f7146 8025
    lsls r5,r5,#0x3    @ 080f7148 ed00
    adds r0,r6,r5    @ 080f714a 7019
    ldrb r0,[r0,#0x0]                        @ 080f714c 0078
    cmp r0,#0x80                             @ 080f714e 8028
    bne LAB_080f7154                         @ 080f7150 00d1
    b LAB_080f72ce                           @ 080f7152 bce0
LAB_080f7154:
    adds r5,#0x1    @ 080f7154 0135
    adds r0,r6,r5    @ 080f7156 7019
    ldrb r0,[r0,#0x0]                        @ 080f7158 0078
    cmp r0,#0x20                             @ 080f715a 2028
    bne LAB_080f7160                         @ 080f715c 00d1
    b LAB_080f72ce                           @ 080f715e b6e0
LAB_080f7160:
    ldr r0, DAT_080f7184                     @ 080f7160 0848
    cmp r2,r0                                @ 080f7162 8242
    beq LAB_080f7222                         @ 080f7164 5dd0
    cmp r2,r0                                @ 080f7166 8242
    bgt LAB_080f7196                         @ 080f7168 15dc
    cmp r2,#0x80                             @ 080f716a 802a
    beq LAB_080f723c                         @ 080f716c 66d0
    cmp r2,#0x80                             @ 080f716e 802a
    bgt LAB_080f7188                         @ 080f7170 0adc
    cmp r2,#0x0                              @ 080f7172 002a
    beq LAB_080f71d8                         @ 080f7174 30d0
    cmp r2,#0x40                             @ 080f7176 402a
    beq LAB_080f7206                         @ 080f7178 45d0
    b LAB_080f726e                           @ 080f717a 78e0
DAT_080f717c:
    .word  0xfffffe00                     @ 080f717c 00feffff
PTR_gPrng_080f7180:
    .word  gPrng                          @ 080f7180 40000003
DAT_080f7184:
    .word  0x00004040                     @ 080f7184 40400000
LAB_080f7188:
    cmp r2,#0xc0                             @ 080f7188 c02a
    beq LAB_080f725e                         @ 080f718a 68d0
    movs r0,#0x80    @ 080f718c 8020
    lsls r0,r0,#0x7    @ 080f718e c001
    cmp r2,r0                                @ 080f7190 8242
    beq LAB_080f71fa                         @ 080f7192 32d0
    b LAB_080f726e                           @ 080f7194 6be0
LAB_080f7196:
    movs r0,#0x80    @ 080f7196 8020
    lsls r0,r0,#0x8    @ 080f7198 0002
    cmp r2,r0                                @ 080f719a 8242
    beq LAB_080f71e2                         @ 080f719c 21d0
    cmp r2,r0                                @ 080f719e 8242
    bgt LAB_080f71b2                         @ 080f71a0 07dc
    movs r0,#0x81    @ 080f71a2 8120
    lsls r0,r0,#0x7    @ 080f71a4 c001
    cmp r2,r0                                @ 080f71a6 8242
    beq LAB_080f722e                         @ 080f71a8 41d0
    adds r0,#0x40    @ 080f71aa 4030
    cmp r2,r0                                @ 080f71ac 8242
    beq LAB_080f7250                         @ 080f71ae 4fd0
    b LAB_080f726e                           @ 080f71b0 5de0
LAB_080f71b2:
    ldr r0, DAT_080f71c4                     @ 080f71b2 0448
    cmp r2,r0                                @ 080f71b4 8242
    beq LAB_080f7214                         @ 080f71b6 2dd0
    cmp r2,r0                                @ 080f71b8 8242
    bgt LAB_080f71c8                         @ 080f71ba 05dc
    subs r0,#0x40    @ 080f71bc 4038
    cmp r2,r0                                @ 080f71be 8242
    beq LAB_080f71ee                         @ 080f71c0 15d0
    b LAB_080f726e                           @ 080f71c2 54e0
DAT_080f71c4:
    .word  0x00008080                     @ 080f71c4 80800000
LAB_080f71c8:
    ldr r0, DAT_080f71d4                     @ 080f71c8 0248
    ldr r2,[sp,#0x0]                         @ 080f71ca 009a
    cmp r2,r0                                @ 080f71cc 8242
    beq LAB_080f724a                         @ 080f71ce 3cd0
    b LAB_080f726e                           @ 080f71d0 4de0
    .zero  0x2
DAT_080f71d4:
    .word  0x000080c0                     @ 080f71d4 c0800000
LAB_080f71d8:
    subs r0,r3,#0x4    @ 080f71d8 181f
    lsls r0,r0,#0x10    @ 080f71da 0004
    lsrs r3,r0,#0x10    @ 080f71dc 030c
    subs r0,r4,#0x4    @ 080f71de 201f
    b LAB_080f726a                           @ 080f71e0 43e0
LAB_080f71e2:
    subs r0,r3,#0x4    @ 080f71e2 181f
    lsls r0,r0,#0x10    @ 080f71e4 0004
    lsrs r3,r0,#0x10    @ 080f71e6 030c
    adds r0,r4,#0x0    @ 080f71e8 201c
    subs r0,#0x8    @ 080f71ea 0838
    b LAB_080f726a                           @ 080f71ec 3de0
LAB_080f71ee:
    subs r0,r3,#0x4    @ 080f71ee 181f
    lsls r0,r0,#0x10    @ 080f71f0 0004
    lsrs r3,r0,#0x10    @ 080f71f2 030c
    adds r0,r4,#0x0    @ 080f71f4 201c
    subs r0,#0x10    @ 080f71f6 1038
    b LAB_080f726a                           @ 080f71f8 37e0
LAB_080f71fa:
    adds r0,r3,#0x0    @ 080f71fa 181c
    subs r0,#0x8    @ 080f71fc 0838
    lsls r0,r0,#0x10    @ 080f71fe 0004
    lsrs r3,r0,#0x10    @ 080f7200 030c
    subs r0,r4,#0x4    @ 080f7202 201f
    b LAB_080f726a                           @ 080f7204 31e0
LAB_080f7206:
    adds r0,r3,#0x0    @ 080f7206 181c
    subs r0,#0x8    @ 080f7208 0838
    lsls r0,r0,#0x10    @ 080f720a 0004
    lsrs r3,r0,#0x10    @ 080f720c 030c
    adds r0,r4,#0x0    @ 080f720e 201c
    subs r0,#0x8    @ 080f7210 0838
    b LAB_080f726a                           @ 080f7212 2ae0
LAB_080f7214:
    adds r0,r3,#0x0    @ 080f7214 181c
    subs r0,#0x8    @ 080f7216 0838
    lsls r0,r0,#0x10    @ 080f7218 0004
    lsrs r3,r0,#0x10    @ 080f721a 030c
    adds r0,r4,#0x0    @ 080f721c 201c
    subs r0,#0x10    @ 080f721e 1038
    b LAB_080f726a                           @ 080f7220 23e0
LAB_080f7222:
    adds r0,r3,#0x0    @ 080f7222 181c
    subs r0,#0x10    @ 080f7224 1038
    lsls r0,r0,#0x10    @ 080f7226 0004
    lsrs r3,r0,#0x10    @ 080f7228 030c
    subs r0,r4,#0x4    @ 080f722a 201f
    b LAB_080f726a                           @ 080f722c 1de0
LAB_080f722e:
    adds r0,r3,#0x0    @ 080f722e 181c
    subs r0,#0x10    @ 080f7230 1038
    lsls r0,r0,#0x10    @ 080f7232 0004
    lsrs r3,r0,#0x10    @ 080f7234 030c
    adds r0,r4,#0x0    @ 080f7236 201c
    subs r0,#0x8    @ 080f7238 0838
    b LAB_080f726a                           @ 080f723a 16e0
LAB_080f723c:
    adds r0,r3,#0x0    @ 080f723c 181c
    subs r0,#0x10    @ 080f723e 1038
    lsls r0,r0,#0x10    @ 080f7240 0004
    lsrs r3,r0,#0x10    @ 080f7242 030c
    adds r0,r4,#0x0    @ 080f7244 201c
    subs r0,#0x10    @ 080f7246 1038
    b LAB_080f726a                           @ 080f7248 0fe0
LAB_080f724a:
    adds r0,r3,#0x0    @ 080f724a 181c
    subs r0,#0x10    @ 080f724c 1038
    b LAB_080f7262                           @ 080f724e 08e0
LAB_080f7250:
    adds r0,r3,#0x0    @ 080f7250 181c
    subs r0,#0x20    @ 080f7252 2038
    lsls r0,r0,#0x10    @ 080f7254 0004
    lsrs r3,r0,#0x10    @ 080f7256 030c
    adds r0,r4,#0x0    @ 080f7258 201c
    subs r0,#0x10    @ 080f725a 1038
    b LAB_080f726a                           @ 080f725c 05e0
LAB_080f725e:
    adds r0,r3,#0x0    @ 080f725e 181c
    subs r0,#0x20    @ 080f7260 2038
LAB_080f7262:
    lsls r0,r0,#0x10    @ 080f7262 0004
    lsrs r3,r0,#0x10    @ 080f7264 030c
    adds r0,r4,#0x0    @ 080f7266 201c
    subs r0,#0x20    @ 080f7268 2038
LAB_080f726a:
    lsls r0,r0,#0x10    @ 080f726a 0004
    lsrs r4,r0,#0x10    @ 080f726c 040c
LAB_080f726e:
    movs r0,#0xde    @ 080f726e de20
    lsls r0,r0,#0x1    @ 080f7270 4000
    adds r5,r1,r0    @ 080f7272 0d18
    ldr r1,[r5,#0x0]                         @ 080f7274 2968
    movs r6,#0x80    @ 080f7276 8026
    lsls r6,r6,#0x3    @ 080f7278 f600
    adds r0,r1,r6    @ 080f727a 8819
    ldrb r0,[r0,#0x0]                        @ 080f727c 0078
    lsls r2,r0,#0x3    @ 080f727e c200
    adds r2,r2,r1    @ 080f7280 5218
    movs r0,#0xff    @ 080f7282 ff20
    ands r4,r0    @ 080f7284 0440
    orrs r7,r4    @ 080f7286 2743
    movs r1,#0xc0    @ 080f7288 c021
    lsls r1,r1,#0x2    @ 080f728a 8900
    adds r0,r1,#0x0    @ 080f728c 081c
    orrs r7,r0    @ 080f728e 0743
    strh r7,[r2,#0x0]                        @ 080f7290 1780
    ldr r0, DAT_080f72e0                     @ 080f7292 1348
    ands r3,r0    @ 080f7294 0340
    .hword 0x4660    @ 080f7296 6046
    orrs r3,r0    @ 080f7298 0343
    ldr r0,[r5,#0x0]                         @ 080f729a 2868
    ldr r4, DAT_080f72e4                     @ 080f729c 114c
    adds r0,r0,r4    @ 080f729e 0019
    ldrb r0,[r0,#0x0]                        @ 080f72a0 0078
    lsls r0,r0,#0x9    @ 080f72a2 4002
    orrs r3,r0    @ 080f72a4 0343
    strh r3,[r2,#0x2]                        @ 080f72a6 5380
    .hword 0x4641    @ 080f72a8 4146
    strh r1,[r2,#0x4]                        @ 080f72aa 9180
    ldr r0,[r5,#0x0]                         @ 080f72ac 2868
    adds r0,r0,r4    @ 080f72ae 0019
    ldrb r0,[r0,#0x0]                        @ 080f72b0 0078
    .hword 0x4649    @ 080f72b2 4946
    .hword 0x4652    @ 080f72b4 5246
    bl write_oam_entry_attr_pairs            @ 080f72b6 fef745ff
    ldr r0,[r5,#0x0]                         @ 080f72ba 2868
    adds r0,r0,r6    @ 080f72bc 8019
    ldrb r1,[r0,#0x0]                        @ 080f72be 0178
    adds r1,#0x1    @ 080f72c0 0131
    strb r1,[r0,#0x0]                        @ 080f72c2 0170
    ldr r0,[r5,#0x0]                         @ 080f72c4 2868
    adds r0,r0,r4    @ 080f72c6 0019
    ldrb r1,[r0,#0x0]                        @ 080f72c8 0178
    adds r1,#0x1    @ 080f72ca 0131
    strb r1,[r0,#0x0]                        @ 080f72cc 0170
LAB_080f72ce:
    add sp,#0x4                              @ 080f72ce 01b0
    pop {r3,r4,r5}                           @ 080f72d0 38bc
    .hword 0x4698    @ 080f72d2 9846
    .hword 0x46a1    @ 080f72d4 a146
    .hword 0x46aa    @ 080f72d6 aa46
    pop {r4,r5,r6,r7}                        @ 080f72d8 f0bc
    pop {r0}                                 @ 080f72da 01bc
    bx r0                                    @ 080f72dc 0047
    .zero  0x2
DAT_080f72e0:
    .word  0x000001ff                     @ 080f72e0 ff010000
DAT_080f72e4:
    .word  0x00000401                     @ 080f72e4 01040000

@ Write OAM attr pairs to a gPrng sprite table entry with per-flip-mode x/y offset, then increment entry counters. r0=packed_xy (lo16=x, hi16=y), r1=packed_attr (hi16=attr_hi, lo16=sub_type), r2=attr2_hi_packed (saved r9), r3=attr2_lo_packed/flip_mode (saved r10). Guards: sprite count >= 0x80 or sub_type==0x20 -> early exit. 16-case switchD on flip_mode adjusts x/y by +-4/8/0x10/0x20 pixels per case. Calls write_oam_entry_attr_pairs then strb-increments two count bytes. Side effects: gPrng sprite table attr fields written; two count bytes incremented. Constants: MAX_SPRITE_COUNT=0x80, SPRITE_COUNT_OFFSET=0x400, X_MASK=0x1ff, TILE_STRIDE_OFFSET=0x401.
write_oam_sprite_entry_by_flip_mode:
    push {r4,r5,r6,r7,lr}                    @ 080f72e8 f0b5
    .hword 0x4657    @ 080f72ea 5746
    .hword 0x464e    @ 080f72ec 4e46
    .hword 0x4645    @ 080f72ee 4546
    push {r5,r6,r7}                          @ 080f72f0 e0b4
    sub sp,#0x4                              @ 080f72f2 81b0
    .hword 0x4691    @ 080f72f4 9146
    .hword 0x469a    @ 080f72f6 9a46
    lsls r2,r0,#0x10    @ 080f72f8 0204
    lsrs r3,r2,#0x10    @ 080f72fa 130c
    lsrs r4,r0,#0x10    @ 080f72fc 040c
    lsrs r0,r1,#0x10    @ 080f72fe 080c
    .hword 0x4684    @ 080f7300 8446
    lsls r1,r1,#0x10    @ 080f7302 0904
    lsrs r2,r1,#0x10    @ 080f7304 0a0c
    str r2,[sp,#0x0]                         @ 080f7306 0092
    movs r7,#0xff    @ 080f7308 ff27
    lsls r7,r7,#0x8    @ 080f730a 3f02
    ands r7,r2    @ 080f730c 1740
    lsls r0,r2,#0x8    @ 080f730e 1002
    ldr r5, DAT_080f735c                     @ 080f7310 124d
    adds r1,r5,#0x0    @ 080f7312 291c
    ands r0,r1    @ 080f7314 0840
    lsls r0,r0,#0x10    @ 080f7316 0004
    lsrs r0,r0,#0x10    @ 080f7318 000c
    .hword 0x4680    @ 080f731a 8046
    ldr r1, PTR_gPrng_080f7360               @ 080f731c 1049
    movs r5,#0xde    @ 080f731e de25
    lsls r5,r5,#0x1    @ 080f7320 6d00
    adds r0,r1,r5    @ 080f7322 4819
    ldr r6,[r0,#0x0]                         @ 080f7324 0668
    movs r5,#0x80    @ 080f7326 8025
    lsls r5,r5,#0x3    @ 080f7328 ed00
    adds r0,r6,r5    @ 080f732a 7019
    ldrb r0,[r0,#0x0]                        @ 080f732c 0078
    cmp r0,#0x80                             @ 080f732e 8028
    bne LAB_080f7334                         @ 080f7330 00d1
    b LAB_080f74ba                           @ 080f7332 c2e0
LAB_080f7334:
    adds r5,#0x1    @ 080f7334 0135
    adds r0,r6,r5    @ 080f7336 7019
    ldrb r0,[r0,#0x0]                        @ 080f7338 0078
    cmp r0,#0x20                             @ 080f733a 2028
    bne LAB_080f7340                         @ 080f733c 00d1
    b LAB_080f74ba                           @ 080f733e bce0
LAB_080f7340:
    ldr r0, DAT_080f7364                     @ 080f7340 0848
    cmp r2,r0                                @ 080f7342 8242
    beq LAB_080f7402                         @ 080f7344 5dd0
    cmp r2,r0                                @ 080f7346 8242
    bgt LAB_080f7376                         @ 080f7348 15dc
    cmp r2,#0x80                             @ 080f734a 802a
    beq LAB_080f741c                         @ 080f734c 66d0
    cmp r2,#0x80                             @ 080f734e 802a
    bgt LAB_080f7368                         @ 080f7350 0adc
    cmp r2,#0x0                              @ 080f7352 002a
    beq LAB_080f73b8                         @ 080f7354 30d0
    cmp r2,#0x40                             @ 080f7356 402a
    beq LAB_080f73e6                         @ 080f7358 45d0
    b LAB_080f744e                           @ 080f735a 78e0
DAT_080f735c:
    .word  0xfffffe00                     @ 080f735c 00feffff
PTR_gPrng_080f7360:
    .word  gPrng                          @ 080f7360 40000003
DAT_080f7364:
    .word  0x00004040                     @ 080f7364 40400000
LAB_080f7368:
    cmp r2,#0xc0                             @ 080f7368 c02a
    beq LAB_080f743e                         @ 080f736a 68d0
    movs r0,#0x80    @ 080f736c 8020
    lsls r0,r0,#0x7    @ 080f736e c001
    cmp r2,r0                                @ 080f7370 8242
    beq LAB_080f73da                         @ 080f7372 32d0
    b LAB_080f744e                           @ 080f7374 6be0
LAB_080f7376:
    movs r0,#0x80    @ 080f7376 8020
    lsls r0,r0,#0x8    @ 080f7378 0002
    cmp r2,r0                                @ 080f737a 8242
    beq LAB_080f73c2                         @ 080f737c 21d0
    cmp r2,r0                                @ 080f737e 8242
    bgt LAB_080f7392                         @ 080f7380 07dc
    movs r0,#0x81    @ 080f7382 8120
    lsls r0,r0,#0x7    @ 080f7384 c001
    cmp r2,r0                                @ 080f7386 8242
    beq LAB_080f740e                         @ 080f7388 41d0
    adds r0,#0x40    @ 080f738a 4030
    cmp r2,r0                                @ 080f738c 8242
    beq LAB_080f7430                         @ 080f738e 4fd0
    b LAB_080f744e                           @ 080f7390 5de0
LAB_080f7392:
    ldr r0, DAT_080f73a4                     @ 080f7392 0448
    cmp r2,r0                                @ 080f7394 8242
    beq LAB_080f73f4                         @ 080f7396 2dd0
    cmp r2,r0                                @ 080f7398 8242
    bgt LAB_080f73a8                         @ 080f739a 05dc
    subs r0,#0x40    @ 080f739c 4038
    cmp r2,r0                                @ 080f739e 8242
    beq LAB_080f73ce                         @ 080f73a0 15d0
    b LAB_080f744e                           @ 080f73a2 54e0
DAT_080f73a4:
    .word  0x00008080                     @ 080f73a4 80800000
LAB_080f73a8:
    ldr r0, DAT_080f73b4                     @ 080f73a8 0248
    ldr r2,[sp,#0x0]                         @ 080f73aa 009a
    cmp r2,r0                                @ 080f73ac 8242
    beq LAB_080f742a                         @ 080f73ae 3cd0
    b LAB_080f744e                           @ 080f73b0 4de0
    .zero  0x2
DAT_080f73b4:
    .word  0x000080c0                     @ 080f73b4 c0800000
LAB_080f73b8:
    subs r0,r3,#0x4    @ 080f73b8 181f
    lsls r0,r0,#0x10    @ 080f73ba 0004
    lsrs r3,r0,#0x10    @ 080f73bc 030c
    subs r0,r4,#0x4    @ 080f73be 201f
    b LAB_080f744a                           @ 080f73c0 43e0
LAB_080f73c2:
    subs r0,r3,#0x4    @ 080f73c2 181f
    lsls r0,r0,#0x10    @ 080f73c4 0004
    lsrs r3,r0,#0x10    @ 080f73c6 030c
    adds r0,r4,#0x0    @ 080f73c8 201c
    subs r0,#0x8    @ 080f73ca 0838
    b LAB_080f744a                           @ 080f73cc 3de0
LAB_080f73ce:
    subs r0,r3,#0x4    @ 080f73ce 181f
    lsls r0,r0,#0x10    @ 080f73d0 0004
    lsrs r3,r0,#0x10    @ 080f73d2 030c
    adds r0,r4,#0x0    @ 080f73d4 201c
    subs r0,#0x10    @ 080f73d6 1038
    b LAB_080f744a                           @ 080f73d8 37e0
LAB_080f73da:
    adds r0,r3,#0x0    @ 080f73da 181c
    subs r0,#0x8    @ 080f73dc 0838
    lsls r0,r0,#0x10    @ 080f73de 0004
    lsrs r3,r0,#0x10    @ 080f73e0 030c
    subs r0,r4,#0x4    @ 080f73e2 201f
    b LAB_080f744a                           @ 080f73e4 31e0
LAB_080f73e6:
    adds r0,r3,#0x0    @ 080f73e6 181c
    subs r0,#0x8    @ 080f73e8 0838
    lsls r0,r0,#0x10    @ 080f73ea 0004
    lsrs r3,r0,#0x10    @ 080f73ec 030c
    adds r0,r4,#0x0    @ 080f73ee 201c
    subs r0,#0x8    @ 080f73f0 0838
    b LAB_080f744a                           @ 080f73f2 2ae0
LAB_080f73f4:
    adds r0,r3,#0x0    @ 080f73f4 181c
    subs r0,#0x8    @ 080f73f6 0838
    lsls r0,r0,#0x10    @ 080f73f8 0004
    lsrs r3,r0,#0x10    @ 080f73fa 030c
    adds r0,r4,#0x0    @ 080f73fc 201c
    subs r0,#0x10    @ 080f73fe 1038
    b LAB_080f744a                           @ 080f7400 23e0
LAB_080f7402:
    adds r0,r3,#0x0    @ 080f7402 181c
    subs r0,#0x10    @ 080f7404 1038
    lsls r0,r0,#0x10    @ 080f7406 0004
    lsrs r3,r0,#0x10    @ 080f7408 030c
    subs r0,r4,#0x4    @ 080f740a 201f
    b LAB_080f744a                           @ 080f740c 1de0
LAB_080f740e:
    adds r0,r3,#0x0    @ 080f740e 181c
    subs r0,#0x10    @ 080f7410 1038
    lsls r0,r0,#0x10    @ 080f7412 0004
    lsrs r3,r0,#0x10    @ 080f7414 030c
    adds r0,r4,#0x0    @ 080f7416 201c
    subs r0,#0x8    @ 080f7418 0838
    b LAB_080f744a                           @ 080f741a 16e0
LAB_080f741c:
    adds r0,r3,#0x0    @ 080f741c 181c
    subs r0,#0x10    @ 080f741e 1038
    lsls r0,r0,#0x10    @ 080f7420 0004
    lsrs r3,r0,#0x10    @ 080f7422 030c
    adds r0,r4,#0x0    @ 080f7424 201c
    subs r0,#0x10    @ 080f7426 1038
    b LAB_080f744a                           @ 080f7428 0fe0
LAB_080f742a:
    adds r0,r3,#0x0    @ 080f742a 181c
    subs r0,#0x10    @ 080f742c 1038
    b LAB_080f7442                           @ 080f742e 08e0
LAB_080f7430:
    adds r0,r3,#0x0    @ 080f7430 181c
    subs r0,#0x20    @ 080f7432 2038
    lsls r0,r0,#0x10    @ 080f7434 0004
    lsrs r3,r0,#0x10    @ 080f7436 030c
    adds r0,r4,#0x0    @ 080f7438 201c
    subs r0,#0x10    @ 080f743a 1038
    b LAB_080f744a                           @ 080f743c 05e0
LAB_080f743e:
    adds r0,r3,#0x0    @ 080f743e 181c
    subs r0,#0x20    @ 080f7440 2038
LAB_080f7442:
    lsls r0,r0,#0x10    @ 080f7442 0004
    lsrs r3,r0,#0x10    @ 080f7444 030c
    adds r0,r4,#0x0    @ 080f7446 201c
    subs r0,#0x20    @ 080f7448 2038
LAB_080f744a:
    lsls r0,r0,#0x10    @ 080f744a 0004
    lsrs r4,r0,#0x10    @ 080f744c 040c
LAB_080f744e:
    movs r0,#0xde    @ 080f744e de20
    lsls r0,r0,#0x1    @ 080f7450 4000
    adds r5,r1,r0    @ 080f7452 0d18
    ldr r1,[r5,#0x0]                         @ 080f7454 2968
    movs r6,#0x80    @ 080f7456 8026
    lsls r6,r6,#0x3    @ 080f7458 f600
    adds r0,r1,r6    @ 080f745a 8819
    ldrb r0,[r0,#0x0]                        @ 080f745c 0078
    lsls r2,r0,#0x3    @ 080f745e c200
    adds r2,r2,r1    @ 080f7460 5218
    movs r0,#0xff    @ 080f7462 ff20
    ands r4,r0    @ 080f7464 0440
    orrs r7,r4    @ 080f7466 2743
    movs r1,#0x8c    @ 080f7468 8c21
    lsls r1,r1,#0x6    @ 080f746a 8901
    adds r0,r1,#0x0    @ 080f746c 081c
    orrs r7,r0    @ 080f746e 0743
    strh r7,[r2,#0x0]                        @ 080f7470 1780
    ldr r1, DAT_080f74cc                     @ 080f7472 1649
    ands r3,r1    @ 080f7474 0b40
    .hword 0x4640    @ 080f7476 4046
    orrs r3,r0    @ 080f7478 0343
    ldr r0,[r5,#0x0]                         @ 080f747a 2868
    ldr r4, DAT_080f74d0                     @ 080f747c 144c
    adds r0,r0,r4    @ 080f747e 0019
    ldrb r0,[r0,#0x0]                        @ 080f7480 0078
    lsls r0,r0,#0x9    @ 080f7482 4002
    orrs r3,r0    @ 080f7484 0343
    strh r3,[r2,#0x2]                        @ 080f7486 5380
    movs r0,#0xc0    @ 080f7488 c020
    lsls r0,r0,#0x4    @ 080f748a 0001
    .hword 0x4663    @ 080f748c 6346
    ands r0,r3    @ 080f748e 1840
    ands r3,r1    @ 080f7490 0b40
    lsls r1,r3,#0x1    @ 080f7492 5900
    orrs r0,r1    @ 080f7494 0843
    strh r0,[r2,#0x4]                        @ 080f7496 9080
    ldr r0,[r5,#0x0]                         @ 080f7498 2868
    adds r0,r0,r4    @ 080f749a 0019
    ldrb r0,[r0,#0x0]                        @ 080f749c 0078
    .hword 0x4649    @ 080f749e 4946
    .hword 0x4652    @ 080f74a0 5246
    bl write_oam_entry_attr_pairs            @ 080f74a2 fef74ffe
    ldr r0,[r5,#0x0]                         @ 080f74a6 2868
    adds r0,r0,r6    @ 080f74a8 8019
    ldrb r1,[r0,#0x0]                        @ 080f74aa 0178
    adds r1,#0x1    @ 080f74ac 0131
    strb r1,[r0,#0x0]                        @ 080f74ae 0170
    ldr r0,[r5,#0x0]                         @ 080f74b0 2868
    adds r0,r0,r4    @ 080f74b2 0019
    ldrb r1,[r0,#0x0]                        @ 080f74b4 0178
    adds r1,#0x1    @ 080f74b6 0131
    strb r1,[r0,#0x0]                        @ 080f74b8 0170
LAB_080f74ba:
    add sp,#0x4                              @ 080f74ba 01b0
    pop {r3,r4,r5}                           @ 080f74bc 38bc
    .hword 0x4698    @ 080f74be 9846
    .hword 0x46a1    @ 080f74c0 a146
    .hword 0x46aa    @ 080f74c2 aa46
    pop {r4,r5,r6,r7}                        @ 080f74c4 f0bc
    pop {r0}                                 @ 080f74c6 01bc
    bx r0                                    @ 080f74c8 0047
    .zero  0x2
DAT_080f74cc:
    .word  0x000001ff                     @ 080f74cc ff010000
DAT_080f74d0:
    .word  0x00000401                     @ 080f74d0 01040000

@ pack-banner/通用: 按行拷贝 tile 到 2D OBJ VRAM (dest stride 0x400)
tile_2d_row_copy:
    push {r4,r5,r6,r7,lr}                    @ 080f74d4 f0b5
    adds r5,r0,#0x0    @ 080f74d6 051c
    adds r6,r1,#0x0    @ 080f74d8 0e1c
    lsls r2,r2,#0x10    @ 080f74da 1204
    lsls r3,r3,#0x10    @ 080f74dc 1b04
    lsrs r4,r3,#0x10    @ 080f74de 1c0c
    lsrs r7,r2,#0xb    @ 080f74e0 d70a
    cmp r6,#0x0                              @ 080f74e2 002e
    beq LAB_080f751c                         @ 080f74e4 1ad0
    cmp r4,#0x0                              @ 080f74e6 002c
    beq LAB_080f7520                         @ 080f74e8 1ad0
LAB_080f74ea:
    adds r0,r5,#0x0    @ 080f74ea 281c
    adds r1,r6,#0x0    @ 080f74ec 311c
    adds r2,r7,#0x0    @ 080f74ee 3a1c
    bl copy_bytes_by_halfword                @ 080f74f0 fdf7d8fc
    movs r0,#0x80    @ 080f74f4 8020
    lsls r0,r0,#0x3    @ 080f74f6 c000
    adds r5,r5,r0    @ 080f74f8 2d18
    adds r6,r6,r7    @ 080f74fa f619
    subs r0,r4,#0x1    @ 080f74fc 601e
    lsls r0,r0,#0x10    @ 080f74fe 0004
    lsrs r4,r0,#0x10    @ 080f7500 040c
    cmp r4,#0x0                              @ 080f7502 002c
    bne LAB_080f74ea                         @ 080f7504 f1d1
    b LAB_080f7520                           @ 080f7506 0be0
LAB_080f7508:
    adds r0,r5,#0x0    @ 080f7508 281c
    adds r1,r7,#0x0    @ 080f750a 391c
    bl zero_fill_by_halfword                 @ 080f750c fdf7b2fc
    movs r0,#0x80    @ 080f7510 8020
    lsls r0,r0,#0x3    @ 080f7512 c000
    adds r5,r5,r0    @ 080f7514 2d18
    subs r0,r4,#0x1    @ 080f7516 601e
    lsls r0,r0,#0x10    @ 080f7518 0004
    lsrs r4,r0,#0x10    @ 080f751a 040c
LAB_080f751c:
    cmp r4,#0x0                              @ 080f751c 002c
    bne LAB_080f7508                         @ 080f751e f3d1
LAB_080f7520:
    pop {r4,r5,r6,r7}                        @ 080f7520 f0bc
    pop {r0}                                 @ 080f7522 01bc
    bx r0                                    @ 080f7524 0047
    .zero  0x2

@ Copy u16(r3) tile rows from source r1 to destination r0. Each row copies u16(r2)*32 bytes; destination row stride is1024 bytes and source row stride is u16(the fifth argument)*32 bytes. With null source, zero the same row byte count instead. A zero row count performs no writes. The fifth argument is a source stride in tiles, not a column offset.
write_tile_rows_to_vram_by_mode:
    push {r4,r5,r6,r7,lr}                    @ 080f7528 f0b5
    .hword 0x4647    @ 080f752a 4746
    push {r7}                                @ 080f752c 80b4
    adds r5,r0,#0x0    @ 080f752e 051c
    adds r6,r1,#0x0    @ 080f7530 0e1c
    ldr r0,[sp,#0x18]                        @ 080f7532 0698
    lsls r2,r2,#0x10    @ 080f7534 1204
    lsls r3,r3,#0x10    @ 080f7536 1b04
    lsrs r4,r3,#0x10    @ 080f7538 1c0c
    lsls r0,r0,#0x10    @ 080f753a 0004
    lsrs r0,r0,#0x10    @ 080f753c 000c
    lsrs r7,r2,#0xb    @ 080f753e d70a
    cmp r6,#0x0                              @ 080f7540 002e
    beq LAB_080f757e                         @ 080f7542 1cd0
    cmp r4,#0x0                              @ 080f7544 002c
    beq LAB_080f7582                         @ 080f7546 1cd0
    lsls r0,r0,#0x5    @ 080f7548 4001
    .hword 0x4680    @ 080f754a 8046
LAB_080f754c:
    adds r0,r5,#0x0    @ 080f754c 281c
    adds r1,r6,#0x0    @ 080f754e 311c
    adds r2,r7,#0x0    @ 080f7550 3a1c
    bl copy_bytes_by_halfword                @ 080f7552 fdf7a7fc
    movs r0,#0x80    @ 080f7556 8020
    lsls r0,r0,#0x3    @ 080f7558 c000
    adds r5,r5,r0    @ 080f755a 2d18
    add r6,r8                                @ 080f755c 4644
    subs r0,r4,#0x1    @ 080f755e 601e
    lsls r0,r0,#0x10    @ 080f7560 0004
    lsrs r4,r0,#0x10    @ 080f7562 040c
    cmp r4,#0x0                              @ 080f7564 002c
    bne LAB_080f754c                         @ 080f7566 f1d1
    b LAB_080f7582                           @ 080f7568 0be0
LAB_080f756a:
    adds r0,r5,#0x0    @ 080f756a 281c
    adds r1,r7,#0x0    @ 080f756c 391c
    bl zero_fill_by_halfword                 @ 080f756e fdf781fc
    movs r0,#0x80    @ 080f7572 8020
    lsls r0,r0,#0x3    @ 080f7574 c000
    adds r5,r5,r0    @ 080f7576 2d18
    subs r0,r4,#0x1    @ 080f7578 601e
    lsls r0,r0,#0x10    @ 080f757a 0004
    lsrs r4,r0,#0x10    @ 080f757c 040c
LAB_080f757e:
    cmp r4,#0x0                              @ 080f757e 002c
    bne LAB_080f756a                         @ 080f7580 f3d1
LAB_080f7582:
    pop {r3}                                 @ 080f7582 08bc
    .hword 0x4698    @ 080f7584 9846
    pop {r4,r5,r6,r7}                        @ 080f7586 f0bc
    pop {r0}                                 @ 080f7588 01bc
    bx r0                                    @ 080f758a 0047

@ Uploads sprite tile data and palette data to GBA VRAM. r0 low16=sprite_tile_id, r1=tile_struct_ptr (struct with tile width/data/palette), r2=palette_slot_id. Computes OBJ VRAM address via tile_id>>11 (= 0x06010000 + tile_id*2), reads tile data from struct+8, calls copy_bytes_by_halfword to write OBJ VRAM. Computes OBJ PALRAM address (0x05000200 + palette_slot_id*2), writes palette via copy_bytes_by_halfword. Returns r0=tile_row_count (ldrh from struct+0; exit pop{r1};bx r1, Sub-case E). indeg=0, runtime call.
@ 
@ Constants:
@ - OBJ_VRAM_BASE = 0x06010000 (GBA OBJ tile area base)
@ - OBJ_PALRAM_BASE = 0x05000200 (GBA OBJ palette RAM base)
@ - TILE_ID_VRAM_SHIFT = 11 (lsrs #0xb -> tile_id * 2 VRAM byte offset)
upload_sprite_tile_and_palette:
    push {r4,r5,r6,lr}                       @ 080f758c 70b5
    adds r4,r0,#0x0    @ 080f758e 041c
    adds r0,r1,#0x0    @ 080f7590 081c
    adds r5,r2,#0x0    @ 080f7592 151c
    lsls r4,r4,#0x10    @ 080f7594 2404
    lsrs r4,r4,#0x10    @ 080f7596 240c
    lsls r0,r0,#0x10    @ 080f7598 0004
    ldrh r2,[r5,#0x0]                        @ 080f759a 2a88
    lsls r1,r2,#0x1    @ 080f759c 5100
    adds r6,r1,#0x0    @ 080f759e 0e1c
    adds r6,#0x8    @ 080f75a0 0836
    adds r6,r5,r6    @ 080f75a2 ae19
    adds r1,#0x10    @ 080f75a4 1031
    adds r1,r5,r1    @ 080f75a6 6918
    lsrs r0,r0,#0xb    @ 080f75a8 c00a
    ldr r3, DAT_080f75d4                     @ 080f75aa 0a4b
    adds r0,r0,r3    @ 080f75ac c018
    ldrh r3,[r6,#0x0]                        @ 080f75ae 3388
    lsls r2,r3,#0x5    @ 080f75b0 5a01
    bl copy_bytes_by_halfword                @ 080f75b2 fdf777fc
    lsls r4,r4,#0x1    @ 080f75b6 6400
    ldr r0, DAT_080f75d8                     @ 080f75b8 0748
    adds r4,r4,r0    @ 080f75ba 2418
    adds r1,r5,#0x0    @ 080f75bc 291c
    adds r1,#0x8    @ 080f75be 0831
    ldrh r5,[r5,#0x0]                        @ 080f75c0 2d88
    lsls r2,r5,#0x1    @ 080f75c2 6a00
    adds r0,r4,#0x0    @ 080f75c4 201c
    bl copy_bytes_by_halfword                @ 080f75c6 fdf76dfc
    ldrh r0,[r6,#0x0]                        @ 080f75ca 3088
    pop {r4,r5,r6}                           @ 080f75cc 70bc
    pop {r1}                                 @ 080f75ce 02bc
    bx r1                                    @ 080f75d0 0847
    .zero  0x2
DAT_080f75d4:
    .word  0x06010000                     @ 080f75d4 00000106
DAT_080f75d8:
    .word  0x05000200                     @ 080f75d8 00020005

@ Copies the content of one 8x8 4bpp tile slot in BG VRAM to another. r0=dst tile index, r1=src tile index; each multiplied by 32 (lsls/lsrs via <<16>>11) and added to BG VRAM base 0x06010000, then copy_bytes_by_halfword copies 32 bytes. Called by FUN_080f7614 (0x080f7614, batch tile row copy upper function).
@ 
@ Constants:
@ - BG_VRAM_BASE = 0x06010000 (BG tile data bank 1)
@ - TILE_SIZE = 0x20 (32 bytes, 8x8 4bpp tile)
@ - TILE_SHIFT = 0xb (r0<<16>>0xb = r0*32)
@ 
@ Inputs: r0=dst_tile_index [0..0x3ff], r1=src_tile_index [0..0x3ff]
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [BG_VRAM_BASE + dst_tile_index*32 .. +32): overwritten with 32 bytes from source tile
copy_bg_tile_to_vram_slot:
    push {lr}                                @ 080f75dc 00b5
    lsls r0,r0,#0x10    @ 080f75de 0004
    lsls r1,r1,#0x10    @ 080f75e0 0904
    lsrs r0,r0,#0xb    @ 080f75e2 c00a
    ldr r2, DWORD_080f75f8                   @ 080f75e4 044a
    adds r0,r0,r2    @ 080f75e6 8018
    lsrs r1,r1,#0xb    @ 080f75e8 c90a
    adds r1,r1,r2    @ 080f75ea 8918
    movs r2,#0x20    @ 080f75ec 2022
    bl copy_bytes_by_halfword                @ 080f75ee fdf759fc
    pop {r0}                                 @ 080f75f2 01bc
    bx r0                                    @ 080f75f4 0047
    .zero  0x2
DWORD_080f75f8:
    .word  0x06010000                     @ 080f75f8 00000106

@ Zeroes the specified tile slot in BG VRAM. r0=tile index; multiplied by 32 then added to BG VRAM base 0x06010000; calls zero_fill_by_halfword to write 0 for 32 bytes in halfword granularity. Sibling pair with copy_bg_tile_to_vram_slot (0x080f75dc): one copies, one clears. indeg=0, no static callers.
@ 
@ Constants:
@ - BG_VRAM_BASE = 0x06010000
@ - TILE_SIZE = 0x20 (32 bytes)
@ - TILE_SHIFT = 0xb (<<16 >>0xb = *32)
@ 
@ Inputs: r0=tile_index [0..0x3ff]
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [BG_VRAM_BASE + tile_index*32 .. +32): fully zeroed (via zero_fill_by_halfword)
zero_bg_tile_vram_slot:
    push {lr}                                @ 080f75fc 00b5
    lsls r0,r0,#0x10    @ 080f75fe 0004
    lsrs r0,r0,#0xb    @ 080f7600 c00a
    ldr r1, DWORD_080f7610                   @ 080f7602 0349
    adds r0,r0,r1    @ 080f7604 4018
    movs r1,#0x20    @ 080f7606 2021
    bl zero_fill_by_halfword                 @ 080f7608 fdf734fc
    pop {r0}                                 @ 080f760c 01bc
    bx r0                                    @ 080f760e 0047
DWORD_080f7610:
    .word  0x06010000                     @ 080f7610 00000106

@ Copies a rectangular block of BG tiles to BG VRAM. Parameters: r0=dst_col_start (u16), r1=src_row_base (u16), r2=packed (bits[23:16]=col_count u8, bits[31:24]=row_count u8). Non-APCS: r8=src_col_base (caller-set spill r1->r8 via .hword 0x4688), r10=row_count (from r2 bits[31:24]). Double loop: outer r5=0..row_count-1, inner r4=0..col_count-1; each iteration calls copy_bg_tile_to_vram_slot with (r5*col_count+r4+dst_col_start) and (r8+col) to copy a single tile. Overwrites all dst rectangle slots in BG VRAM. indeg=0; no fn-ptr references. Returns void (Pattern B).
@ 
@ Constants:
@ - COL_COUNT_SHIFT = 0x10 (r2 bits[23:16] = col_count)
@ - ROW_COUNT_SHIFT = 0x18 (r2 bits[31:24] = row_count)
@ 
@ Params: r0=u16 dst_col_start [0..0x3ff], r1=u16 src_row_base [0..0x3ff], r2=u32 packed [bits[23:16]=col_count [1..32], bits[31:24]=row_count [1..32]]. Returns: void (Pattern B).
copy_bg_tile_block_to_vram:
    push {r4,r5,r6,r7,lr}                    @ 080f7614 f0b5
    .hword 0x4657    @ 080f7616 5746
    .hword 0x464e    @ 080f7618 4e46
    .hword 0x4645    @ 080f761a 4546
    push {r5,r6,r7}                          @ 080f761c e0b4
    lsls r0,r0,#0x10    @ 080f761e 0004
    lsrs r0,r0,#0x10    @ 080f7620 000c
    .hword 0x4681    @ 080f7622 8146
    lsls r1,r1,#0x10    @ 080f7624 0904
    lsrs r1,r1,#0x10    @ 080f7626 090c
    .hword 0x4688    @ 080f7628 8846
    lsls r2,r2,#0x10    @ 080f762a 1204
    lsrs r0,r2,#0x10    @ 080f762c 100c
    movs r5,#0x0    @ 080f762e 0025
    lsrs r2,r2,#0x18    @ 080f7630 120e
    cmp r5,r2                                @ 080f7632 9542
    bge LAB_080f7666                         @ 080f7634 17da
    lsls r0,r0,#0x18    @ 080f7636 0006
    lsrs r6,r0,#0x18    @ 080f7638 060e
    .hword 0x4692    @ 080f763a 9246
LAB_080f763c:
    movs r4,#0x0    @ 080f763c 0024
    adds r7,r5,#0x1    @ 080f763e 6f1c
    cmp r4,r6                                @ 080f7640 b442
    bge LAB_080f7660                         @ 080f7642 0dda
LAB_080f7644:
    lsls r1,r5,#0x5    @ 080f7644 6901
    adds r1,r4,r1    @ 080f7646 6118
    .hword 0x464a    @ 080f7648 4a46
    adds r0,r2,r1    @ 080f764a 5018
    lsls r0,r0,#0x10    @ 080f764c 0004
    lsrs r0,r0,#0x10    @ 080f764e 000c
    add r1,r8                                @ 080f7650 4144
    lsls r1,r1,#0x10    @ 080f7652 0904
    lsrs r1,r1,#0x10    @ 080f7654 090c
    bl copy_bg_tile_to_vram_slot             @ 080f7656 fff7c1ff
    adds r4,#0x1    @ 080f765a 0134
    cmp r4,r6                                @ 080f765c b442
    blt LAB_080f7644                         @ 080f765e f1db
LAB_080f7660:
    adds r5,r7,#0x0    @ 080f7660 3d1c
    cmp r5,r10                               @ 080f7662 5545
    blt LAB_080f763c                         @ 080f7664 eadb
LAB_080f7666:
    pop {r3,r4,r5}                           @ 080f7666 38bc
    .hword 0x4698    @ 080f7668 9846
    .hword 0x46a1    @ 080f766a a146
    .hword 0x46aa    @ 080f766c aa46
    pop {r4,r5,r6,r7}                        @ 080f766e f0bc
    pop {r0}                                 @ 080f7670 01bc
    bx r0                                    @ 080f7672 0047

@ 读取 DISPCNT (0x04000000) 当前视频模式 (bits 2:0), 将 OBJ PALRAM (0x05000200, 0x200 字节) 清零, 再按模式分支清零对应的 VRAM OBJ tile 区域 (mode 0/1/2: 0x06010000 起 0x8000 字节; mode 3/4/5: 0x06014000 起 0x4000 字节); 若 r5 (r0 输入) 不为 0 则将其写入 gPrng+0x1bc (OBJ 列表指针槽); 最后调用 init_scene_obj_list (FUN_080f5ef4) 重建空 OBJ 列表. indeg=22, 由 card_info_page_init_bg0 及多个 bg/vram/display/palette 场景初始化链在页面切换时调用, 是显示状态完全重置的标准入口.
reset_display_and_obj_vram:
    push {r4,r5,lr}                          @ 080f7674 30b5
    adds r5,r0,#0x0    @ 080f7676 051c
    movs r0,#0x80    @ 080f7678 8020
    lsls r0,r0,#0x13    @ 080f767a c004
    ldrh r4,[r0,#0x0]                        @ 080f767c 0488
    ldr r0, DAT_080f769c                     @ 080f767e 0748
    movs r1,#0x80    @ 080f7680 8021
    lsls r1,r1,#0x2    @ 080f7682 8900
    bl zero_fill_halfword_wrapper            @ 080f7684 fdf708fc
    movs r0,#0x7    @ 080f7688 0720
    ands r0,r4    @ 080f768a 2040
    cmp r0,#0x5                              @ 080f768c 0528
    bhi switchD_080f7698__default            @ 080f768e 2ad8
    lsls r0,r0,#0x2    @ 080f7690 8000
    ldr r1, DAT_080f76a0                     @ 080f7692 0349
    adds r0,r0,r1    @ 080f7694 4018
    ldr r0,[r0,#0x0]                         @ 080f7696 0068
switchD_080f7698__switchD:
    .hword 0x4687    @ 080f7698 8746
    .zero  0x2
DAT_080f769c:
    .word  0x05000200                     @ 080f769c 00020005
DAT_080f76a0:
    .word  0x080f76a4                     @ 080f76a0 a4760f08
switchD_080f7698__switchdataD_080f76a4:
    .word  0x080f76bc                     @ 080f76a4 bc760f08
    .word  0x080f76bc                     @ 080f76a8 bc760f08
    .word  0x080f76bc                     @ 080f76ac bc760f08
    .word  0x080f76cc                     @ 080f76b0 cc760f08
    .word  0x080f76cc                     @ 080f76b4 cc760f08
    .word  0x080f76dc                     @ 080f76b8 dc760f08
switchD_080f7698__caseD_0:
    ldr r0, DAT_080f76c8                     @ 080f76bc 0248
    movs r1,#0x80    @ 080f76be 8021
    lsls r1,r1,#0x8    @ 080f76c0 0902
    bl zero_fill_halfword_wrapper            @ 080f76c2 fdf7e9fb
    b switchD_080f7698__default              @ 080f76c6 0ee0
DAT_080f76c8:
    .word  0x06010000                     @ 080f76c8 00000106
switchD_080f7698__caseD_3:
    ldr r0, DAT_080f76d8                     @ 080f76cc 0248
    movs r1,#0x80    @ 080f76ce 8021
    lsls r1,r1,#0x7    @ 080f76d0 c901
    bl zero_fill_halfword_wrapper            @ 080f76d2 fdf7e1fb
    b switchD_080f7698__default              @ 080f76d6 06e0
DAT_080f76d8:
    .word  0x06014000                     @ 080f76d8 00400106
switchD_080f7698__caseD_5:
    ldr r0, DAT_080f7700                     @ 080f76dc 0848
    movs r1,#0x80    @ 080f76de 8021
    lsls r1,r1,#0x7    @ 080f76e0 c901
    bl zero_fill_halfword_wrapper            @ 080f76e2 fdf7d9fb
switchD_080f7698__default:
    cmp r5,#0x0                              @ 080f76e6 002d
    beq LAB_080f76f4                         @ 080f76e8 04d0
    ldr r0, PTR_gPrng_080f7704               @ 080f76ea 0648
    movs r1,#0xde    @ 080f76ec de21
    lsls r1,r1,#0x1    @ 080f76ee 4900
    adds r0,r0,r1    @ 080f76f0 4018
    str r5,[r0,#0x0]                         @ 080f76f2 0560
LAB_080f76f4:
    bl init_scene_obj_list                   @ 080f76f4 fef7fefb
    pop {r4,r5}                              @ 080f76f8 30bc
    pop {r0}                                 @ 080f76fa 01bc
    bx r0                                    @ 080f76fc 0047
    .zero  0x2
DAT_080f7700:
    .word  0x06014000                     @ 080f7700 00400106
PTR_gPrng_080f7704:
    .word  gPrng                          @ 080f7704 40000003

@ Initializes an animation state struct (anim_state) and uploads the initial palette from the pattern section (ptnsect_ptr) to the OBJ palette slot. Stores ptnsect_ptr to [state+0] and [state+4]; sets DISPCNT bit6 (force blank); copies 32 bytes from ptnsect_ptr to OBJ palette at 0x050003e0; reads frame_count from ptnsect+0x20 into [state+0xe]; computes frame data start offset into [state+4]; calls seek_anim_frame_cursor to seek to frame 0; finally calls suppress_display_output/return_void_noop to complete init. indeg=0.
@ 
@ Constants:
@ - DISPCNT = 0x4000000 (0x80<<0x13), bit6 = FORCED_BLANK
@ - OBJ_PAL_SLOT = 0x050003e0 (OBJ palette + 0x1e0, block 15/16)
@ - PALETTE_SIZE = 0x20 (32 bytes = 16 colors * 2)
@ - BG_VRAM_BASE = 0x06010000
@ - FRAME_COUNT_OFFSET = 0x20 (ptnsect frame count field)
@ 
@ Inputs: r0=ptnsect_ptr (pattern section data pointer, contains palette+frame data), r1=anim_state_ptr (animation state struct pointer)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [DISPCNT]: |= 0x40 (forced blank ON)
@ - [anim_state+0]: := ptnsect_ptr
@ - [anim_state+4]: := ptnsect_ptr (initial; later overwritten by seek as frame read cursor)
@ - [anim_state+0xe]: := frame_count (from ptnsect+0x20)
@ - [OBJ_PAL 0x050003e0..+32]: initial palette copied from ptnsect
@ - [anim_state+0xa], [anim_state+0xc]: written by seek_anim_frame_cursor (frame size/cursor)
init_anim_state_with_ptnsect:
    push {r4,r5,r6,r7,lr}                    @ 080f7708 f0b5
    .hword 0x4647    @ 080f770a 4746
    push {r7}                                @ 080f770c 80b4
    sub sp,#0x4                              @ 080f770e 81b0
    adds r3,r0,#0x0    @ 080f7710 031c
    adds r6,r1,#0x0    @ 080f7712 0e1c
    str r3,[r6,#0x0]                         @ 080f7714 3360
    str r3,[r6,#0x4]                         @ 080f7716 7360
    movs r2,#0x80    @ 080f7718 8022
    lsls r2,r2,#0x13    @ 080f771a d204
    ldrh r0,[r2,#0x0]                        @ 080f771c 1088
    movs r1,#0x40    @ 080f771e 4021
    orrs r0,r1    @ 080f7720 0843
    strh r0,[r2,#0x0]                        @ 080f7722 1080
    ldr r0, DAT_080f77ac                     @ 080f7724 2148
    adds r1,r3,#0x0    @ 080f7726 191c
    movs r2,#0x20    @ 080f7728 2022
    bl copy_bytes_by_halfword                @ 080f772a fdf7bbfb
    ldr r0,[r6,#0x4]                         @ 080f772e 7068
    ldrh r2,[r0,#0x20]                       @ 080f7730 028c
    adds r0,#0x22    @ 080f7732 2230
    strh r2,[r6,#0xe]                        @ 080f7734 f281
    lsls r1,r2,#0x2    @ 080f7736 9100
    adds r0,r0,r1    @ 080f7738 4018
    str r0,[r6,#0x4]                         @ 080f773a 7060
    ldrh r1,[r6,#0x8]                        @ 080f773c 3189
    lsls r0,r1,#0x5    @ 080f773e 4801
    ldr r4, DAT_080f77b0                     @ 080f7740 1b4c
    adds r3,r0,r4    @ 080f7742 0319
    .hword 0x4688    @ 080f7744 8846
    movs r7,#0x0    @ 080f7746 0027
    cmp r7,r2                                @ 080f7748 9742
    bcs LAB_080f777e                         @ 080f774a 18d2
LAB_080f774c:
    ldr r1,[r6,#0x4]                         @ 080f774c 7168
    ldrh r4,[r1,#0x0]                        @ 080f774e 0c88
    adds r1,#0x2    @ 080f7750 0231
    str r1,[r6,#0x4]                         @ 080f7752 7160
    lsls r5,r4,#0x5    @ 080f7754 6501
    adds r0,r3,#0x0    @ 080f7756 181c
    adds r2,r5,#0x0    @ 080f7758 2a1c
    str r3,[sp,#0x0]                         @ 080f775a 0093
    bl copy_bytes_by_halfword                @ 080f775c fdf7a2fb
    ldr r3,[sp,#0x0]                         @ 080f7760 009b
    adds r3,r3,r5    @ 080f7762 5b19
    ldr r0,[r6,#0x4]                         @ 080f7764 7068
    adds r0,r0,r5    @ 080f7766 4019
    str r0,[r6,#0x4]                         @ 080f7768 7060
    add r4,r8                                @ 080f776a 4444
    lsls r4,r4,#0x10    @ 080f776c 2404
    lsrs r4,r4,#0x10    @ 080f776e 240c
    .hword 0x46a0    @ 080f7770 a046
    adds r0,r7,#0x1    @ 080f7772 781c
    lsls r0,r0,#0x10    @ 080f7774 0004
    lsrs r7,r0,#0x10    @ 080f7776 070c
    ldrh r0,[r6,#0xe]                        @ 080f7778 f089
    cmp r7,r0                                @ 080f777a 8742
    bcc LAB_080f774c                         @ 080f777c e6d3
LAB_080f777e:
    ldr r0,[r6,#0x4]                         @ 080f777e 7068
    ldrh r1,[r0,#0x0]                        @ 080f7780 0188
    adds r0,#0x2    @ 080f7782 0230
    str r0,[r6,#0x4]                         @ 080f7784 7060
    movs r0,#0x0    @ 080f7786 0020
    strh r1,[r6,#0xa]                        @ 080f7788 7181
    strh r0,[r6,#0xc]                        @ 080f778a b081
    adds r0,r6,#0x0    @ 080f778c 301c
    bl seek_anim_frame_cursor                @ 080f778e 00f013f8
    ldr r0, DAT_080f77b4                     @ 080f7792 0848
    ldrh r1,[r6,#0x8]                        @ 080f7794 3189
    .hword 0x4642    @ 080f7796 4246
    bl suppress_display_output               @ 080f7798 02f098fe
    bl return_void_noop                      @ 080f779c 02f09cfe
    add sp,#0x4                              @ 080f77a0 01b0
    pop {r3}                                 @ 080f77a2 08bc
    .hword 0x4698    @ 080f77a4 9846
    pop {r4,r5,r6,r7}                        @ 080f77a6 f0bc
    pop {r0}                                 @ 080f77a8 01bc
    bx r0                                    @ 080f77aa 0047
DAT_080f77ac:
    .word  0x050003e0                     @ 080f77ac e0030005
DAT_080f77b0:
    .word  0x06010000                     @ 080f77b0 00000106
DAT_080f77b4:
    .word  0x09e4f498                     @ 080f77b4 98f4e409

@ Initializes animation frame list read cursor to the current frame position. r0=anim_state_ptr. Reads [struct+0]=frame_list_ptr, loads [frame_list+0x20]=frame_count(u16), stores to [struct+0xe]. Computes frame data start: base+0x22+frame_count*4. Scans frame list: each frame header halfword left-shifted gives frame data size; advances read pointer frame_count times. Stores final read cursor to [struct+4], reads frame_size(u16) to [struct+0xa], clears [struct+0xc]=0. Four callers in display;palette module.
@ 
@ Constants:
@ - FRAME_COUNT_OFFSET = 0x20 (frame count field in frame list header)
@ - FRAME_DATA_HEADER_SIZE = 0x22 (frame list header size; frame data begins here)
@ - FRAME_SIZE_SHIFT = 2 (frame header halfword << 2 = frame data byte count)
seek_anim_frame_cursor:
    push {r4,lr}                             @ 080f77b8 10b5
    adds r3,r0,#0x0    @ 080f77ba 031c
    ldr r0,[r3,#0x0]                         @ 080f77bc 1868
    ldrh r2,[r0,#0x20]                       @ 080f77be 028c
    adds r0,#0x22    @ 080f77c0 2230
    strh r2,[r3,#0xe]                        @ 080f77c2 da81
    lsls r1,r2,#0x2    @ 080f77c4 9100
    adds r0,r0,r1    @ 080f77c6 4018
    str r0,[r3,#0x4]                         @ 080f77c8 5860
    movs r4,#0x0    @ 080f77ca 0024
    cmp r4,r2                                @ 080f77cc 9442
    bcs LAB_080f77e6                         @ 080f77ce 0ad2
    adds r1,r0,#0x0    @ 080f77d0 011c
LAB_080f77d2:
    ldrh r0,[r1,#0x0]                        @ 080f77d2 0888
    adds r1,#0x2    @ 080f77d4 0231
    lsls r0,r0,#0x5    @ 080f77d6 4001
    adds r1,r1,r0    @ 080f77d8 0918
    adds r0,r4,#0x1    @ 080f77da 601c
    lsls r0,r0,#0x10    @ 080f77dc 0004
    lsrs r4,r0,#0x10    @ 080f77de 040c
    cmp r4,r2                                @ 080f77e0 9442
    bcc LAB_080f77d2                         @ 080f77e2 f6d3
    str r1,[r3,#0x4]                         @ 080f77e4 5960
LAB_080f77e6:
    ldr r0,[r3,#0x4]                         @ 080f77e6 5868
    ldrh r1,[r0,#0x0]                        @ 080f77e8 0188
    adds r0,#0x2    @ 080f77ea 0230
    str r0,[r3,#0x4]                         @ 080f77ec 5860
    movs r0,#0x0    @ 080f77ee 0020
    strh r1,[r3,#0xa]                        @ 080f77f0 5981
    strh r0,[r3,#0xc]                        @ 080f77f2 9881
    pop {r4}                                 @ 080f77f4 10bc
    pop {r0}                                 @ 080f77f6 01bc
    bx r0                                    @ 080f77f8 0047
    .zero  0x2

@ Advances animation state by one frame and writes the current frame's sprite position/attribute data to the gPrng OAM shadow buffer. r0=x_offset, r1=y_offset, r2=anim_state_ptr, r3=advance_flag. First checks if frame cursor is out of bounds ([state+0xc] >= [state+0xa]): if so, calls seek_anim_frame_cursor to reset to frame 0 and exits. Otherwise sets DISPCNT forced blank, reads frame data (sprite count + per-sprite attr0/attr1/attr2), translates by x_offset/y_offset, and writes to corresponding gPrng sprite table slots. If advance_flag (r3) is nonzero, increments [state+0xc] frame counter. indeg=0.
@ 
@ Constants:
@ - DISPCNT = 0x4000000, FORCED_BLANK = 0x40
@ - gPrng = 0x03000040
@ - SPRITE_TABLE_OFFSET = 0xde*2 = 0x1bc
@ - X_COORD_MASK = 0x000001ff (attr1 X 9 bits)
@ - X_MASK_INV = 0xfffffe00
@ - WIDTH_MASK = 0x000003ff (attr1 width/size mask)
@ - WIDTH_MASK_INV = 0xfffffc00
@ - AFFINE_FLIP_FULL = 0x80*8 = 0x400 (flip/scale flags threshold)
@ 
@ Inputs: r0=x_offset [0..511], r1=y_offset [0..255], r2=anim_state_ptr, r3=advance_flag [0..1] (nonzero=advance frame counter)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [DISPCNT]: |= 0x40 (forced blank to prevent OAM write tearing)
@ - [gPrng sprite table slots]: multiple sprite attr0/1/2 overwritten (count from frame data)
@ - [anim_state+0xc]: if advance_flag != 0, +1
tick_anim_frame_to_oam_by_flag:
    push {r4,r5,r6,r7,lr}                    @ 080f77fc f0b5
    .hword 0x4657    @ 080f77fe 5746
    .hword 0x464e    @ 080f7800 4e46
    .hword 0x4645    @ 080f7802 4546
    push {r5,r6,r7}                          @ 080f7804 e0b4
    sub sp,#0xc                              @ 080f7806 83b0
    adds r7,r2,#0x0    @ 080f7808 171c
    str r3,[sp,#0x8]                         @ 080f780a 0293
    lsls r0,r0,#0x10    @ 080f780c 0004
    lsrs r0,r0,#0x10    @ 080f780e 000c
    str r0,[sp,#0x0]                         @ 080f7810 0090
    lsls r1,r1,#0x10    @ 080f7812 0904
    lsrs r1,r1,#0x10    @ 080f7814 090c
    str r1,[sp,#0x4]                         @ 080f7816 0191
    ldr r6,[r7,#0x4]                         @ 080f7818 7e68
    ldrh r0,[r7,#0xc]                        @ 080f781a b889
    ldrh r1,[r7,#0xa]                        @ 080f781c 7989
    cmp r0,r1                                @ 080f781e 8842
    bcc LAB_080f782a                         @ 080f7820 03d3
    adds r0,r7,#0x0    @ 080f7822 381c
    bl seek_anim_frame_cursor                @ 080f7824 fff7c8ff
    b LAB_080f799e                           @ 080f7828 b9e0
LAB_080f782a:
    movs r2,#0x80    @ 080f782a 8022
    lsls r2,r2,#0x13    @ 080f782c d204
    ldrh r0,[r2,#0x0]                        @ 080f782e 1088
    movs r1,#0x40    @ 080f7830 4021
    orrs r0,r1    @ 080f7832 0843
    strh r0,[r2,#0x0]                        @ 080f7834 1080
    ldrh r0,[r6,#0x0]                        @ 080f7836 3088
    adds r6,#0x2    @ 080f7838 0236
    strh r0,[r7,#0x10]                       @ 080f783a 3882
    movs r5,#0x0    @ 080f783c 0025
    cmp r5,r0                                @ 080f783e 8542
    blt LAB_080f7844                         @ 080f7840 00db
    b LAB_080f7990                           @ 080f7842 a5e0
LAB_080f7844:
    ldr r2, DWORD_080f7928                   @ 080f7844 384a
    movs r4,#0xde    @ 080f7846 de24
    lsls r4,r4,#0x1    @ 080f7848 6400
    adds r2,r2,r4    @ 080f784a 1219
    .hword 0x4692    @ 080f784c 9246
LAB_080f784e:
    ldrh r0,[r6,#0x0]                        @ 080f784e 3088
    adds r6,#0x2    @ 080f7850 0236
    .hword 0x4684    @ 080f7852 8446
    ldrh r2,[r6,#0x0]                        @ 080f7854 3288
    adds r6,#0x2    @ 080f7856 0236
    ldrh r0,[r6,#0x0]                        @ 080f7858 3088
    .hword 0x4680    @ 080f785a 8046
    adds r6,#0x2    @ 080f785c 0236
    .hword 0x4654    @ 080f785e 5446
    ldr r1,[r4,#0x0]                         @ 080f7860 2168
    lsls r3,r5,#0x3    @ 080f7862 eb00
    adds r1,r1,r3    @ 080f7864 c918
    movs r0,#0x21    @ 080f7866 2120
    rsbs r0,r0,#0    @ 080f7868 4042
    ldrb r4,[r1,#0x1]                        @ 080f786a 4c78
    ands r0,r4    @ 080f786c 2040
    strb r0,[r1,#0x1]                        @ 080f786e 4870
    .hword 0x4650    @ 080f7870 5046
    ldr r1,[r0,#0x0]                         @ 080f7872 0168
    adds r1,r1,r3    @ 080f7874 c918
    lsls r2,r2,#0x10    @ 080f7876 1204
    asrs r2,r2,#0x10    @ 080f7878 1214
    ldr r4,[sp,#0x0]                         @ 080f787a 009c
    lsls r0,r4,#0x10    @ 080f787c 2004
    asrs r0,r0,#0x10    @ 080f787e 0014
    adds r2,r2,r0    @ 080f7880 1218
    ldr r4, DWORD_080f792c                   @ 080f7882 2a4c
    adds r0,r4,#0x0    @ 080f7884 201c
    ands r2,r0    @ 080f7886 0240
    ldr r0, DWORD_080f7930                   @ 080f7888 2948
    ldrh r4,[r1,#0x2]                        @ 080f788a 4c88
    ands r0,r4    @ 080f788c 2040
    orrs r0,r2    @ 080f788e 1043
    strh r0,[r1,#0x2]                        @ 080f7890 4880
    .hword 0x4651    @ 080f7892 5146
    ldr r0,[r1,#0x0]                         @ 080f7894 0868
    adds r0,r0,r3    @ 080f7896 c018
    ldr r4,[sp,#0x4]                         @ 080f7898 019c
    add r4,r8                                @ 080f789a 4444
    strb r4,[r0,#0x0]                        @ 080f789c 0470
    .hword 0x4662    @ 080f789e 6246
    ldr r1,[r7,#0x0]                         @ 080f78a0 3968
    adds r1,#0x20    @ 080f78a2 2031
    ldrh r0,[r1,#0x0]                        @ 080f78a4 0888
    adds r1,#0x2    @ 080f78a6 0231
    lsls r0,r0,#0x2    @ 080f78a8 8000
    adds r1,r1,r0    @ 080f78aa 0918
    .hword 0x4698    @ 080f78ac 9846
    adds r5,#0x1    @ 080f78ae 0135
    .hword 0x46a9    @ 080f78b0 a946
LAB_080f78b2:
    ldrh r0,[r1,#0x0]                        @ 080f78b2 0888
    adds r1,#0x2    @ 080f78b4 0231
    adds r4,r0,#0x0    @ 080f78b6 041c
    lsls r0,r4,#0x5    @ 080f78b8 6001
    adds r1,r1,r0    @ 080f78ba 0918
    subs r2,#0x1    @ 080f78bc 013a
    movs r0,#0x1    @ 080f78be 0120
    rsbs r0,r0,#0    @ 080f78c0 4042
    cmp r2,r0                                @ 080f78c2 8242
    bne LAB_080f78b2                         @ 080f78c4 f5d1
    ldr r1, DWORD_080f7928                   @ 080f78c6 1849
    movs r2,#0xde    @ 080f78c8 de22
    lsls r2,r2,#0x1    @ 080f78ca 5200
    adds r5,r1,r2    @ 080f78cc 8d18
    ldr r2,[r5,#0x0]                         @ 080f78ce 2a68
    .hword 0x4643    @ 080f78d0 4346
    adds r2,r2,r3    @ 080f78d2 d218
    .hword 0x4661    @ 080f78d4 6146
    muls r1,r4    @ 080f78d6 6143
    ldrh r4,[r7,#0x8]                        @ 080f78d8 3c89
    adds r1,r4,r1    @ 080f78da 6118
    ldr r4, DWORD_080f7934                   @ 080f78dc 154c
    adds r0,r4,#0x0    @ 080f78de 201c
    ands r1,r0    @ 080f78e0 0140
    ldr r0, DWORD_080f7938                   @ 080f78e2 1548
    ldrh r4,[r2,#0x4]                        @ 080f78e4 9488
    ands r0,r4    @ 080f78e6 2040
    orrs r0,r1    @ 080f78e8 0843
    strh r0,[r2,#0x4]                        @ 080f78ea 9080
    ldr r1,[r5,#0x0]                         @ 080f78ec 2968
    adds r1,r1,r3    @ 080f78ee c918
    movs r0,#0xf0    @ 080f78f0 f020
    ldrb r2,[r1,#0x5]                        @ 080f78f2 4a79
    orrs r0,r2    @ 080f78f4 1043
    strb r0,[r1,#0x5]                        @ 080f78f6 4871
    ldr r1,[r5,#0x0]                         @ 080f78f8 2968
    adds r1,r1,r3    @ 080f78fa c918
    movs r0,#0xd    @ 080f78fc 0d20
    rsbs r0,r0,#0    @ 080f78fe 4042
    ldrb r4,[r1,#0x5]                        @ 080f7900 4c79
    ands r0,r4    @ 080f7902 2040
    strb r0,[r1,#0x5]                        @ 080f7904 4871
    ldr r0,[r7,#0x0]                         @ 080f7906 3868
    adds r0,#0x22    @ 080f7908 2230
    .hword 0x4662    @ 080f790a 6246
    lsls r1,r2,#0x2    @ 080f790c 9100
    adds r0,r0,r1    @ 080f790e 4018
    ldrh r0,[r0,#0x0]                        @ 080f7910 0088
    adds r1,r0,#0x0    @ 080f7912 011c
    movs r0,#0x80    @ 080f7914 8020
    lsls r0,r0,#0x7    @ 080f7916 c001
    cmp r1,r0                                @ 080f7918 8142
    beq LAB_080f795a                         @ 080f791a 1ed0
    cmp r1,r0                                @ 080f791c 8142
    bgt LAB_080f793c                         @ 080f791e 0ddc
    cmp r1,#0x0                              @ 080f7920 0029
    beq LAB_080f794e                         @ 080f7922 14d0
    b LAB_080f7986                           @ 080f7924 2fe0
    .zero  0x2
DWORD_080f7928:
    .word  gPrng                          @ 080f7928 40000003
DWORD_080f792c:
    .word  0x000001ff                     @ 080f792c ff010000
DWORD_080f7930:
    .word  0xfffffe00                     @ 080f7930 00feffff
DWORD_080f7934:
    .word  0x000003ff                     @ 080f7934 ff030000
DWORD_080f7938:
    .word  0xfffffc00                     @ 080f7938 00fcffff
LAB_080f793c:
    movs r0,#0x80    @ 080f793c 8020
    lsls r0,r0,#0x8    @ 080f793e 0002
    cmp r1,r0                                @ 080f7940 8142
    beq LAB_080f7968                         @ 080f7942 11d0
    movs r0,#0xc0    @ 080f7944 c020
    lsls r0,r0,#0x8    @ 080f7946 0002
    cmp r1,r0                                @ 080f7948 8142
    beq LAB_080f797a                         @ 080f794a 16d0
    b LAB_080f7986                           @ 080f794c 1be0
LAB_080f794e:
    ldr r1,[r5,#0x0]                         @ 080f794e 2968
    adds r1,r1,r3    @ 080f7950 c918
    movs r0,#0x3f    @ 080f7952 3f20
    ldrb r4,[r1,#0x3]                        @ 080f7954 cc78
    ands r0,r4    @ 080f7956 2040
    b LAB_080f7984                           @ 080f7958 14e0
LAB_080f795a:
    ldr r0,[r5,#0x0]                         @ 080f795a 2868
    adds r0,r0,r3    @ 080f795c c018
    movs r1,#0x3f    @ 080f795e 3f21
    ldrb r2,[r0,#0x3]                        @ 080f7960 c278
    ands r1,r2    @ 080f7962 1140
    movs r2,#0x40    @ 080f7964 4022
    b LAB_080f7974                           @ 080f7966 05e0
LAB_080f7968:
    ldr r0,[r5,#0x0]                         @ 080f7968 2868
    adds r0,r0,r3    @ 080f796a c018
    movs r1,#0x3f    @ 080f796c 3f21
    ldrb r4,[r0,#0x3]                        @ 080f796e c478
    ands r1,r4    @ 080f7970 2140
    movs r2,#0x80    @ 080f7972 8022
LAB_080f7974:
    orrs r1,r2    @ 080f7974 1143
    strb r1,[r0,#0x3]                        @ 080f7976 c170
    b LAB_080f7986                           @ 080f7978 05e0
LAB_080f797a:
    ldr r1,[r5,#0x0]                         @ 080f797a 2968
    add r1,r8                                @ 080f797c 4144
    movs r0,#0xc0    @ 080f797e c020
    ldrb r2,[r1,#0x3]                        @ 080f7980 ca78
    orrs r0,r2    @ 080f7982 1043
LAB_080f7984:
    strb r0,[r1,#0x3]                        @ 080f7984 c870
LAB_080f7986:
    .hword 0x464d    @ 080f7986 4d46
    ldrh r4,[r7,#0x10]                       @ 080f7988 3c8a
    cmp r5,r4                                @ 080f798a a542
    bge LAB_080f7990                         @ 080f798c 00da
    b LAB_080f784e                           @ 080f798e 5ee7
LAB_080f7990:
    ldr r0,[sp,#0x8]                         @ 080f7990 0298
    cmp r0,#0x0                              @ 080f7992 0028
    beq LAB_080f799e                         @ 080f7994 03d0
    str r6,[r7,#0x4]                         @ 080f7996 7e60
    ldrh r0,[r7,#0xc]                        @ 080f7998 b889
    adds r0,#0x1    @ 080f799a 0130
    strh r0,[r7,#0xc]                        @ 080f799c b881
LAB_080f799e:
    add sp,#0xc                              @ 080f799e 03b0
    pop {r3,r4,r5}                           @ 080f79a0 38bc
    .hword 0x4698    @ 080f79a2 9846
    .hword 0x46a1    @ 080f79a4 a146
    .hword 0x46aa    @ 080f79a6 aa46
    pop {r4,r5,r6,r7}                        @ 080f79a8 f0bc
    pop {r0}                                 @ 080f79aa 01bc
    bx r0                                    @ 080f79ac 0047
    .zero  0x2

@ Advances animation state by one frame and writes the current frame's sprite position/attributes to the gPrng OAM shadow buffer. Structurally symmetric with tick_anim_frame_to_oam_by_flag (0x080f77fc). r0=x_offset, r1=y_offset, r2=anim_state_ptr, r3=frame_data_ptr (pointer to frame read cursor, not advance_flag scalar). First checks frame cursor [state+0xc] >= [state+0xa] (out of bounds triggers seek reset); otherwise reads sprite count from cursor at r3, writes to [state+0x10], translates by x_offset/y_offset, writes to gPrng sprite table. If [sp+0x8] param (advance_flag, stored at entry via str r3,[sp,#8]) is nonzero, saves new cursor to [state+4] and increments [state+0xc]. indeg=0.
@ 
@ Constants:
@ - DISPCNT = 0x4000000, FORCED_BLANK = 0x40
@ - gPrng = 0x03000040
@ - SPRITE_TABLE_OFFSET = 0xde*2 = 0x1bc (0xde<<1)
@ - X_COORD_MASK = 0x000001ff (attr1 X 9 bits)
@ - X_MASK_INV = 0xfffffe00
@ - WIDTH_MASK = 0x000003ff
@ - WIDTH_MASK_INV = 0xfffffc00
@ 
@ Inputs: r0=x_offset [0..511], r1=y_offset [0..255], r2=anim_state_ptr, r3=frame_data_ptr (frame read cursor pointer)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [DISPCNT]: |= 0x40 (forced blank)
@ - [gPrng sprite table slots]: multiple sprite attr0/1/2 overwritten (count from frame data)
@ - [anim_state+0xc]: if advance_flag != 0, +1
@ - [anim_state+4]: if advance_flag != 0, updated to new cursor position
tick_anim_frame_to_oam_by_ptr:
    push {r4,r5,r6,r7,lr}                    @ 080f79b0 f0b5
    .hword 0x4657    @ 080f79b2 5746
    .hword 0x464e    @ 080f79b4 4e46
    .hword 0x4645    @ 080f79b6 4546
    push {r5,r6,r7}                          @ 080f79b8 e0b4
    sub sp,#0xc                              @ 080f79ba 83b0
    adds r6,r2,#0x0    @ 080f79bc 161c
    str r3,[sp,#0x8]                         @ 080f79be 0293
    lsls r0,r0,#0x10    @ 080f79c0 0004
    lsrs r0,r0,#0x10    @ 080f79c2 000c
    str r0,[sp,#0x0]                         @ 080f79c4 0090
    lsls r1,r1,#0x10    @ 080f79c6 0904
    lsrs r1,r1,#0x10    @ 080f79c8 090c
    str r1,[sp,#0x4]                         @ 080f79ca 0191
    ldr r0,[r6,#0x4]                         @ 080f79cc 7068
    .hword 0x4684    @ 080f79ce 8446
    ldrh r1,[r6,#0xc]                        @ 080f79d0 b189
    ldrh r2,[r6,#0xa]                        @ 080f79d2 7289
    cmp r1,r2                                @ 080f79d4 9142
    bcc LAB_080f79e0                         @ 080f79d6 03d3
    adds r0,r6,#0x0    @ 080f79d8 301c
    bl seek_anim_frame_cursor                @ 080f79da fff7edfe
    b LAB_080f7b54                           @ 080f79de b9e0
LAB_080f79e0:
    movs r2,#0x80    @ 080f79e0 8022
    lsls r2,r2,#0x13    @ 080f79e2 d204
    ldrh r0,[r2,#0x0]                        @ 080f79e4 1088
    movs r1,#0x40    @ 080f79e6 4021
    orrs r0,r1    @ 080f79e8 0843
    strh r0,[r2,#0x0]                        @ 080f79ea 1080
    .hword 0x4663    @ 080f79ec 6346
    ldrh r0,[r3,#0x0]                        @ 080f79ee 1888
    movs r5,#0x2    @ 080f79f0 0225
    add r12,r5                               @ 080f79f2 ac44
    strh r0,[r6,#0x10]                       @ 080f79f4 3082
    movs r4,#0x0    @ 080f79f6 0024
    cmp r4,r0                                @ 080f79f8 8442
    blt LAB_080f79fe                         @ 080f79fa 00db
    b LAB_080f7b44                           @ 080f79fc a2e0
LAB_080f79fe:
    ldr r0, DWORD_080f7adc                   @ 080f79fe 3748
    movs r1,#0xde    @ 080f7a00 de21
    lsls r1,r1,#0x1    @ 080f7a02 4900
    adds r0,r0,r1    @ 080f7a04 4018
    .hword 0x4682    @ 080f7a06 8246
LAB_080f7a08:
    .hword 0x4662    @ 080f7a08 6246
    ldrh r0,[r2,#0x0]                        @ 080f7a0a 1088
    movs r3,#0x2    @ 080f7a0c 0223
    add r12,r3                               @ 080f7a0e 9c44
    adds r7,r0,#0x0    @ 080f7a10 071c
    .hword 0x4655    @ 080f7a12 5546
    ldr r1,[r5,#0x0]                         @ 080f7a14 2968
    lsls r3,r4,#0x3    @ 080f7a16 e300
    adds r1,r1,r3    @ 080f7a18 c918
    movs r0,#0x21    @ 080f7a1a 2120
    rsbs r0,r0,#0    @ 080f7a1c 4042
    ldrb r2,[r1,#0x1]                        @ 080f7a1e 4a78
    ands r0,r2    @ 080f7a20 1040
    strb r0,[r1,#0x1]                        @ 080f7a22 4870
    ldr r2,[r5,#0x0]                         @ 080f7a24 2a68
    adds r2,r2,r3    @ 080f7a26 d218
    ldr r5,[sp,#0x0]                         @ 080f7a28 009d
    lsls r1,r5,#0x10    @ 080f7a2a 2904
    asrs r1,r1,#0x10    @ 080f7a2c 0914
    ldr r0, DWORD_080f7ae0                   @ 080f7a2e 2c48
    ands r1,r0    @ 080f7a30 0140
    ldr r0, DWORD_080f7ae4                   @ 080f7a32 2c48
    ldrh r5,[r2,#0x2]                        @ 080f7a34 5588
    ands r0,r5    @ 080f7a36 2840
    orrs r0,r1    @ 080f7a38 0843
    strh r0,[r2,#0x2]                        @ 080f7a3a 5080
    .hword 0x4651    @ 080f7a3c 5146
    ldr r0,[r1,#0x0]                         @ 080f7a3e 0868
    adds r0,r0,r3    @ 080f7a40 c018
    .hword 0x466a    @ 080f7a42 6a46
    ldrb r2,[r2,#0x4]                        @ 080f7a44 1279
    strb r2,[r0,#0x0]                        @ 080f7a46 0270
    adds r2,r7,#0x0    @ 080f7a48 3a1c
    ldr r1,[r6,#0x0]                         @ 080f7a4a 3168
    adds r1,#0x20    @ 080f7a4c 2031
    ldrh r0,[r1,#0x0]                        @ 080f7a4e 0888
    adds r1,#0x2    @ 080f7a50 0231
    lsls r0,r0,#0x2    @ 080f7a52 8000
    adds r1,r1,r0    @ 080f7a54 0918
    .hword 0x4698    @ 080f7a56 9846
    adds r4,#0x1    @ 080f7a58 0134
    .hword 0x46a1    @ 080f7a5a a146
LAB_080f7a5c:
    ldrh r0,[r1,#0x0]                        @ 080f7a5c 0888
    adds r1,#0x2    @ 080f7a5e 0231
    adds r3,r0,#0x0    @ 080f7a60 031c
    lsls r0,r3,#0x5    @ 080f7a62 5801
    adds r1,r1,r0    @ 080f7a64 0918
    subs r2,#0x1    @ 080f7a66 013a
    movs r5,#0x1    @ 080f7a68 0125
    rsbs r5,r5,#0    @ 080f7a6a 6d42
    cmp r2,r5                                @ 080f7a6c aa42
    bne LAB_080f7a5c                         @ 080f7a6e f5d1
    ldr r0, DWORD_080f7adc                   @ 080f7a70 1a48
    movs r1,#0xde    @ 080f7a72 de21
    lsls r1,r1,#0x1    @ 080f7a74 4900
    adds r5,r0,r1    @ 080f7a76 4518
    ldr r2,[r5,#0x0]                         @ 080f7a78 2a68
    .hword 0x4644    @ 080f7a7a 4446
    adds r2,r2,r4    @ 080f7a7c 1219
    adds r1,r7,#0x0    @ 080f7a7e 391c
    muls r1,r3    @ 080f7a80 5943
    ldrh r3,[r6,#0x8]                        @ 080f7a82 3389
    adds r1,r3,r1    @ 080f7a84 5918
    ldr r3, DWORD_080f7ae8                   @ 080f7a86 184b
    adds r0,r3,#0x0    @ 080f7a88 181c
    ands r1,r0    @ 080f7a8a 0140
    ldr r0, DWORD_080f7aec                   @ 080f7a8c 1748
    ldrh r3,[r2,#0x4]                        @ 080f7a8e 9388
    ands r0,r3    @ 080f7a90 1840
    orrs r0,r1    @ 080f7a92 0843
    strh r0,[r2,#0x4]                        @ 080f7a94 9080
    ldr r1,[r5,#0x0]                         @ 080f7a96 2968
    adds r1,r1,r4    @ 080f7a98 0919
    movs r0,#0xf0    @ 080f7a9a f020
    ldrb r2,[r1,#0x5]                        @ 080f7a9c 4a79
    orrs r0,r2    @ 080f7a9e 1043
    strb r0,[r1,#0x5]                        @ 080f7aa0 4871
    ldr r1,[r5,#0x0]                         @ 080f7aa2 2968
    adds r1,r1,r4    @ 080f7aa4 0919
    movs r0,#0xd    @ 080f7aa6 0d20
    rsbs r0,r0,#0    @ 080f7aa8 4042
    ldrb r3,[r1,#0x5]                        @ 080f7aaa 4b79
    ands r0,r3    @ 080f7aac 1840
    strb r0,[r1,#0x5]                        @ 080f7aae 4871
    ldr r1,[r5,#0x0]                         @ 080f7ab0 2968
    adds r1,r1,r4    @ 080f7ab2 0919
    movs r2,#0x3f    @ 080f7ab4 3f22
    adds r0,r2,#0x0    @ 080f7ab6 101c
    ldrb r3,[r1,#0x1]                        @ 080f7ab8 4b78
    ands r0,r3    @ 080f7aba 1840
    strb r0,[r1,#0x1]                        @ 080f7abc 4870
    ldr r0,[r6,#0x0]                         @ 080f7abe 3068
    adds r0,#0x22    @ 080f7ac0 2230
    lsls r1,r7,#0x2    @ 080f7ac2 b900
    adds r0,r0,r1    @ 080f7ac4 4018
    ldrh r0,[r0,#0x0]                        @ 080f7ac6 0088
    adds r1,r0,#0x0    @ 080f7ac8 011c
    movs r0,#0x80    @ 080f7aca 8020
    lsls r0,r0,#0x7    @ 080f7acc c001
    cmp r1,r0                                @ 080f7ace 8142
    beq LAB_080f7b0e                         @ 080f7ad0 1dd0
    cmp r1,r0                                @ 080f7ad2 8142
    bgt LAB_080f7af0                         @ 080f7ad4 0cdc
    cmp r1,#0x0                              @ 080f7ad6 0029
    beq LAB_080f7b02                         @ 080f7ad8 13d0
    b LAB_080f7b3a                           @ 080f7ada 2ee0
DWORD_080f7adc:
    .word  gPrng                          @ 080f7adc 40000003
DWORD_080f7ae0:
    .word  0x000001ff                     @ 080f7ae0 ff010000
DWORD_080f7ae4:
    .word  0xfffffe00                     @ 080f7ae4 00feffff
DWORD_080f7ae8:
    .word  0x000003ff                     @ 080f7ae8 ff030000
DWORD_080f7aec:
    .word  0xfffffc00                     @ 080f7aec 00fcffff
LAB_080f7af0:
    movs r0,#0x80    @ 080f7af0 8020
    lsls r0,r0,#0x8    @ 080f7af2 0002
    cmp r1,r0                                @ 080f7af4 8142
    beq LAB_080f7b1c                         @ 080f7af6 11d0
    movs r0,#0xc0    @ 080f7af8 c020
    lsls r0,r0,#0x8    @ 080f7afa 0002
    cmp r1,r0                                @ 080f7afc 8142
    beq LAB_080f7b2e                         @ 080f7afe 16d0
    b LAB_080f7b3a                           @ 080f7b00 1be0
LAB_080f7b02:
    ldr r1,[r5,#0x0]                         @ 080f7b02 2968
    adds r1,r1,r4    @ 080f7b04 0919
    adds r0,r2,#0x0    @ 080f7b06 101c
    ldrb r5,[r1,#0x3]                        @ 080f7b08 cd78
    ands r0,r5    @ 080f7b0a 2840
    b LAB_080f7b38                           @ 080f7b0c 14e0
LAB_080f7b0e:
    ldr r0,[r5,#0x0]                         @ 080f7b0e 2868
    adds r0,r0,r4    @ 080f7b10 0019
    adds r1,r2,#0x0    @ 080f7b12 111c
    ldrb r2,[r0,#0x3]                        @ 080f7b14 c278
    ands r1,r2    @ 080f7b16 1140
    movs r2,#0x40    @ 080f7b18 4022
    b LAB_080f7b28                           @ 080f7b1a 05e0
LAB_080f7b1c:
    ldr r0,[r5,#0x0]                         @ 080f7b1c 2868
    adds r0,r0,r4    @ 080f7b1e 0019
    adds r1,r2,#0x0    @ 080f7b20 111c
    ldrb r3,[r0,#0x3]                        @ 080f7b22 c378
    ands r1,r3    @ 080f7b24 1940
    movs r2,#0x80    @ 080f7b26 8022
LAB_080f7b28:
    orrs r1,r2    @ 080f7b28 1143
    strb r1,[r0,#0x3]                        @ 080f7b2a c170
    b LAB_080f7b3a                           @ 080f7b2c 05e0
LAB_080f7b2e:
    ldr r1,[r5,#0x0]                         @ 080f7b2e 2968
    add r1,r8                                @ 080f7b30 4144
    movs r0,#0xc0    @ 080f7b32 c020
    ldrb r5,[r1,#0x3]                        @ 080f7b34 cd78
    orrs r0,r5    @ 080f7b36 2843
LAB_080f7b38:
    strb r0,[r1,#0x3]                        @ 080f7b38 c870
LAB_080f7b3a:
    .hword 0x464c    @ 080f7b3a 4c46
    ldrh r0,[r6,#0x10]                       @ 080f7b3c 308a
    cmp r4,r0                                @ 080f7b3e 8442
    bge LAB_080f7b44                         @ 080f7b40 00da
    b LAB_080f7a08                           @ 080f7b42 61e7
LAB_080f7b44:
    ldr r1,[sp,#0x8]                         @ 080f7b44 0299
    cmp r1,#0x0                              @ 080f7b46 0029
    beq LAB_080f7b54                         @ 080f7b48 04d0
    .hword 0x4662    @ 080f7b4a 6246
    str r2,[r6,#0x4]                         @ 080f7b4c 7260
    ldrh r0,[r6,#0xc]                        @ 080f7b4e b089
    adds r0,#0x1    @ 080f7b50 0130
    strh r0,[r6,#0xc]                        @ 080f7b52 b081
LAB_080f7b54:
    add sp,#0xc                              @ 080f7b54 03b0
    pop {r3,r4,r5}                           @ 080f7b56 38bc
    .hword 0x4698    @ 080f7b58 9846
    .hword 0x46a1    @ 080f7b5a a146
    .hword 0x46aa    @ 080f7b5c aa46
    pop {r4,r5,r6,r7}                        @ 080f7b5e f0bc
    pop {r0}                                 @ 080f7b60 01bc
    bx r0                                    @ 080f7b62 0047

@ Advances animation state by one frame and writes to gPrng OAM shadow buffer; third variant in the tick_anim_frame_to_oam cluster. r0=packed parameter (low 16=x_offset, high 16=y_offset), r1=anim_state_ptr, r2=advance_flag, r3=frame_data_ptr (stored on stack at entry). First checks frame cursor out of bounds ([state+0xc] >= [state+0xa]); out-of-bounds triggers seek reset. Otherwise DISPCNT |= 0x40 (forced blank); reads frame sprite count from r3 into [state+0x10]; translates by x_offset/y_offset, writes to gPrng sprite table. If advance_flag ([sp+0x0]) is nonzero, updates cursor and increments [state+0xc]. indeg=0.
@ 
@ Constants:
@ - DISPCNT = 0x4000000, FORCED_BLANK = 0x40
@ - gPrng = 0x03000040
@ - SPRITE_TABLE_OFFSET = 0xde*2 = 0x1bc
@ - X_COORD_MASK = 0x000001ff
@ - X_MASK_INV = 0xfffffe00
@ - WIDTH_MASK = 0x000003ff
@ - WIDTH_MASK_INV = 0xfffffc00
@ - DWORD_080f7cac = 0x030001fc (gPrng sprite list ptr slot)
@ 
@ Inputs: r0=packed_xy (low16=x_offset [0..511], high16=y_offset [0..255]), r1=anim_state_ptr, r2=advance_flag [0..1] (nonzero=advance frame counter), r3=frame_data_ptr (frame read cursor pointer)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [DISPCNT]: |= 0x40 (forced blank)
@ - [gPrng sprite table slots]: multiple sprite attr0/1/2 overwritten
@ - [anim_state+0xc]: if advance_flag != 0, +1
@ - [anim_state+4]: if advance_flag != 0, updated to new cursor
tick_anim_frame_to_oam_packed:
    push {r4,r5,r6,r7,lr}                    @ 080f7b64 f0b5
    .hword 0x4657    @ 080f7b66 5746
    .hword 0x464e    @ 080f7b68 4e46
    .hword 0x4645    @ 080f7b6a 4546
    push {r5,r6,r7}                          @ 080f7b6c e0b4
    sub sp,#0x10                             @ 080f7b6e 84b0
    adds r6,r1,#0x0    @ 080f7b70 0e1c
    str r2,[sp,#0x0]                         @ 080f7b72 0092
    str r3,[sp,#0x4]                         @ 080f7b74 0193
    lsls r1,r0,#0x10    @ 080f7b76 0104
    lsrs r4,r1,#0x10    @ 080f7b78 0c0c
    lsrs r0,r0,#0x10    @ 080f7b7a 000c
    str r0,[sp,#0x8]                         @ 080f7b7c 0290
    ldr r0,[r6,#0x4]                         @ 080f7b7e 7068
    .hword 0x4684    @ 080f7b80 8446
    ldrh r1,[r6,#0xc]                        @ 080f7b82 b189
    ldrh r2,[r6,#0xa]                        @ 080f7b84 7289
    cmp r1,r2                                @ 080f7b86 9142
    bcc LAB_080f7b92                         @ 080f7b88 03d3
    adds r0,r6,#0x0    @ 080f7b8a 301c
    bl seek_anim_frame_cursor                @ 080f7b8c fff714fe
    b LAB_080f7d24                           @ 080f7b90 c8e0
LAB_080f7b92:
    movs r2,#0x80    @ 080f7b92 8022
    lsls r2,r2,#0x13    @ 080f7b94 d204
    ldrh r0,[r2,#0x0]                        @ 080f7b96 1088
    movs r1,#0x40    @ 080f7b98 4021
    orrs r0,r1    @ 080f7b9a 0843
    strh r0,[r2,#0x0]                        @ 080f7b9c 1080
    .hword 0x4663    @ 080f7b9e 6346
    ldrh r0,[r3,#0x0]                        @ 080f7ba0 1888
    movs r7,#0x2    @ 080f7ba2 0227
    add r12,r7                               @ 080f7ba4 bc44
    strh r0,[r6,#0x10]                       @ 080f7ba6 3082
    movs r5,#0x0    @ 080f7ba8 0025
    cmp r5,r0                                @ 080f7baa 8542
    blt LAB_080f7bb0                         @ 080f7bac 00db
    b LAB_080f7d14                           @ 080f7bae b1e0
LAB_080f7bb0:
    ldr r1, DWORD_080f7ca8                   @ 080f7bb0 3d49
    adds r0,r1,#0x0    @ 080f7bb2 081c
    .hword 0x46a2    @ 080f7bb4 a246
    .hword 0x4652    @ 080f7bb6 5246
    ands r2,r0    @ 080f7bb8 0240
    .hword 0x4692    @ 080f7bba 9246
LAB_080f7bbc:
    .hword 0x4663    @ 080f7bbc 6346
    ldrh r0,[r3,#0x0]                        @ 080f7bbe 1888
    movs r7,#0x2    @ 080f7bc0 0227
    add r12,r7                               @ 080f7bc2 bc44
    str r0,[sp,#0xc]                         @ 080f7bc4 0390
    ldr r0, DWORD_080f7cac                   @ 080f7bc6 3948
    ldr r1,[r0,#0x0]                         @ 080f7bc8 0168
    lsls r2,r5,#0x3    @ 080f7bca ea00
    adds r1,r1,r2    @ 080f7bcc 8918
    movs r0,#0x21    @ 080f7bce 2120
    rsbs r0,r0,#0    @ 080f7bd0 4042
    ldrb r3,[r1,#0x1]                        @ 080f7bd2 4b78
    ands r0,r3    @ 080f7bd4 1840
    strb r0,[r1,#0x1]                        @ 080f7bd6 4870
    ldr r7, DWORD_080f7cac                   @ 080f7bd8 344f
    ldr r1,[r7,#0x0]                         @ 080f7bda 3968
    adds r1,r1,r2    @ 080f7bdc 8918
    ldr r0, DWORD_080f7cb0                   @ 080f7bde 3448
    ldrh r3,[r1,#0x2]                        @ 080f7be0 4b88
    ands r0,r3    @ 080f7be2 1840
    .hword 0x4657    @ 080f7be4 5746
    orrs r0,r7    @ 080f7be6 3843
    strh r0,[r1,#0x2]                        @ 080f7be8 4880
    ldr r1, DWORD_080f7cac                   @ 080f7bea 3049
    ldr r0,[r1,#0x0]                         @ 080f7bec 0868
    adds r0,r0,r2    @ 080f7bee 8018
    .hword 0x466b    @ 080f7bf0 6b46
    ldrb r3,[r3,#0x8]                        @ 080f7bf2 1b7a
    strb r3,[r0,#0x0]                        @ 080f7bf4 0370
    ldr r4,[sp,#0xc]                         @ 080f7bf6 039c
    ldr r1,[r6,#0x0]                         @ 080f7bf8 3168
    adds r1,#0x20    @ 080f7bfa 2031
    ldrh r0,[r1,#0x0]                        @ 080f7bfc 0888
    adds r1,#0x2    @ 080f7bfe 0231
    lsls r0,r0,#0x2    @ 080f7c00 8000
    adds r1,r1,r0    @ 080f7c02 0918
    .hword 0x4690    @ 080f7c04 9046
    adds r5,#0x1    @ 080f7c06 0135
    .hword 0x46a9    @ 080f7c08 a946
LAB_080f7c0a:
    ldrh r0,[r1,#0x0]                        @ 080f7c0a 0888
    adds r1,#0x2    @ 080f7c0c 0231
    adds r3,r0,#0x0    @ 080f7c0e 031c
    lsls r0,r3,#0x5    @ 080f7c10 5801
    adds r1,r1,r0    @ 080f7c12 0918
    subs r4,#0x1    @ 080f7c14 013c
    movs r7,#0x1    @ 080f7c16 0127
    rsbs r7,r7,#0    @ 080f7c18 7f42
    cmp r4,r7                                @ 080f7c1a bc42
    bne LAB_080f7c0a                         @ 080f7c1c f5d1
    ldr r0, DWORD_080f7cb4                   @ 080f7c1e 2548
    movs r1,#0xde    @ 080f7c20 de21
    lsls r1,r1,#0x1    @ 080f7c22 4900
    adds r5,r0,r1    @ 080f7c24 4518
    ldr r2,[r5,#0x0]                         @ 080f7c26 2a68
    .hword 0x4644    @ 080f7c28 4446
    adds r2,r2,r4    @ 080f7c2a 1219
    ldr r7,[sp,#0xc]                         @ 080f7c2c 039f
    adds r1,r7,#0x0    @ 080f7c2e 391c
    muls r1,r3    @ 080f7c30 5943
    ldrh r0,[r6,#0x8]                        @ 080f7c32 3089
    adds r1,r0,r1    @ 080f7c34 4118
    ldr r3, DWORD_080f7cb8                   @ 080f7c36 204b
    adds r0,r3,#0x0    @ 080f7c38 181c
    ands r1,r0    @ 080f7c3a 0140
    ldr r0, DWORD_080f7cbc                   @ 080f7c3c 1f48
    ldrh r7,[r2,#0x4]                        @ 080f7c3e 9788
    ands r0,r7    @ 080f7c40 3840
    orrs r0,r1    @ 080f7c42 0843
    strh r0,[r2,#0x4]                        @ 080f7c44 9080
    ldr r1,[r5,#0x0]                         @ 080f7c46 2968
    adds r1,r1,r4    @ 080f7c48 0919
    movs r0,#0xf0    @ 080f7c4a f020
    ldrb r2,[r1,#0x5]                        @ 080f7c4c 4a79
    orrs r0,r2    @ 080f7c4e 1043
    strb r0,[r1,#0x5]                        @ 080f7c50 4871
    ldr r1,[r5,#0x0]                         @ 080f7c52 2968
    adds r1,r1,r4    @ 080f7c54 0919
    movs r0,#0xd    @ 080f7c56 0d20
    rsbs r0,r0,#0    @ 080f7c58 4042
    ldrb r3,[r1,#0x5]                        @ 080f7c5a 4b79
    ands r0,r3    @ 080f7c5c 1840
    strb r0,[r1,#0x5]                        @ 080f7c5e 4871
    ldr r1,[r5,#0x0]                         @ 080f7c60 2968
    adds r1,r1,r4    @ 080f7c62 0919
    movs r3,#0x3f    @ 080f7c64 3f23
    adds r0,r3,#0x0    @ 080f7c66 181c
    ldrb r7,[r1,#0x1]                        @ 080f7c68 4f78
    ands r0,r7    @ 080f7c6a 3840
    strb r0,[r1,#0x1]                        @ 080f7c6c 4870
    ldr r2,[r5,#0x0]                         @ 080f7c6e 2a68
    adds r2,r2,r4    @ 080f7c70 1219
    movs r0,#0x1    @ 080f7c72 0120
    ldr r1,[sp,#0x4]                         @ 080f7c74 0199
    ands r1,r0    @ 080f7c76 0140
    lsls r1,r1,#0x4    @ 080f7c78 0901
    movs r0,#0x11    @ 080f7c7a 1120
    rsbs r0,r0,#0    @ 080f7c7c 4042
    ldrb r7,[r2,#0x3]                        @ 080f7c7e d778
    ands r0,r7    @ 080f7c80 3840
    orrs r0,r1    @ 080f7c82 0843
    strb r0,[r2,#0x3]                        @ 080f7c84 d070
    ldr r0,[r6,#0x0]                         @ 080f7c86 3068
    adds r0,#0x22    @ 080f7c88 2230
    ldr r2,[sp,#0xc]                         @ 080f7c8a 039a
    lsls r1,r2,#0x2    @ 080f7c8c 9100
    adds r0,r0,r1    @ 080f7c8e 4018
    ldrh r0,[r0,#0x0]                        @ 080f7c90 0088
    adds r1,r0,#0x0    @ 080f7c92 011c
    movs r0,#0x80    @ 080f7c94 8020
    lsls r0,r0,#0x7    @ 080f7c96 c001
    cmp r1,r0                                @ 080f7c98 8142
    beq LAB_080f7cde                         @ 080f7c9a 20d0
    cmp r1,r0                                @ 080f7c9c 8142
    bgt LAB_080f7cc0                         @ 080f7c9e 0fdc
    cmp r1,#0x0                              @ 080f7ca0 0029
    beq LAB_080f7cd2                         @ 080f7ca2 16d0
    b LAB_080f7d0a                           @ 080f7ca4 31e0
    .zero  0x2
DWORD_080f7ca8:
    .word  0x000001ff                     @ 080f7ca8 ff010000
DWORD_080f7cac:
    .word  0x030001fc                     @ 080f7cac fc010003
DWORD_080f7cb0:
    .word  0xfffffe00                     @ 080f7cb0 00feffff
DWORD_080f7cb4:
    .word  gPrng                          @ 080f7cb4 40000003
DWORD_080f7cb8:
    .word  0x000003ff                     @ 080f7cb8 ff030000
DWORD_080f7cbc:
    .word  0xfffffc00                     @ 080f7cbc 00fcffff
LAB_080f7cc0:
    movs r0,#0x80    @ 080f7cc0 8020
    lsls r0,r0,#0x8    @ 080f7cc2 0002
    cmp r1,r0                                @ 080f7cc4 8142
    beq LAB_080f7cec                         @ 080f7cc6 11d0
    movs r0,#0xc0    @ 080f7cc8 c020
    lsls r0,r0,#0x8    @ 080f7cca 0002
    cmp r1,r0                                @ 080f7ccc 8142
    beq LAB_080f7cfe                         @ 080f7cce 16d0
    b LAB_080f7d0a                           @ 080f7cd0 1be0
LAB_080f7cd2:
    ldr r1,[r5,#0x0]                         @ 080f7cd2 2968
    adds r1,r1,r4    @ 080f7cd4 0919
    adds r0,r3,#0x0    @ 080f7cd6 181c
    ldrb r3,[r1,#0x3]                        @ 080f7cd8 cb78
    ands r0,r3    @ 080f7cda 1840
    b LAB_080f7d08                           @ 080f7cdc 14e0
LAB_080f7cde:
    ldr r0,[r5,#0x0]                         @ 080f7cde 2868
    adds r0,r0,r4    @ 080f7ce0 0019
    adds r1,r3,#0x0    @ 080f7ce2 191c
    ldrb r7,[r0,#0x3]                        @ 080f7ce4 c778
    ands r1,r7    @ 080f7ce6 3940
    movs r2,#0x40    @ 080f7ce8 4022
    b LAB_080f7cf8                           @ 080f7cea 05e0
LAB_080f7cec:
    ldr r0,[r5,#0x0]                         @ 080f7cec 2868
    adds r0,r0,r4    @ 080f7cee 0019
    adds r1,r3,#0x0    @ 080f7cf0 191c
    ldrb r2,[r0,#0x3]                        @ 080f7cf2 c278
    ands r1,r2    @ 080f7cf4 1140
    movs r2,#0x80    @ 080f7cf6 8022
LAB_080f7cf8:
    orrs r1,r2    @ 080f7cf8 1143
    strb r1,[r0,#0x3]                        @ 080f7cfa c170
    b LAB_080f7d0a                           @ 080f7cfc 05e0
LAB_080f7cfe:
    ldr r1,[r5,#0x0]                         @ 080f7cfe 2968
    add r1,r8                                @ 080f7d00 4144
    movs r0,#0xc0    @ 080f7d02 c020
    ldrb r3,[r1,#0x3]                        @ 080f7d04 cb78
    orrs r0,r3    @ 080f7d06 1843
LAB_080f7d08:
    strb r0,[r1,#0x3]                        @ 080f7d08 c870
LAB_080f7d0a:
    .hword 0x464d    @ 080f7d0a 4d46
    ldrh r7,[r6,#0x10]                       @ 080f7d0c 378a
    cmp r5,r7                                @ 080f7d0e bd42
    bge LAB_080f7d14                         @ 080f7d10 00da
    b LAB_080f7bbc                           @ 080f7d12 53e7
LAB_080f7d14:
    ldr r0,[sp,#0x0]                         @ 080f7d14 0098
    cmp r0,#0x0                              @ 080f7d16 0028
    beq LAB_080f7d24                         @ 080f7d18 04d0
    .hword 0x4661    @ 080f7d1a 6146
    str r1,[r6,#0x4]                         @ 080f7d1c 7160
    ldrh r0,[r6,#0xc]                        @ 080f7d1e b089
    adds r0,#0x1    @ 080f7d20 0130
    strh r0,[r6,#0xc]                        @ 080f7d22 b081
LAB_080f7d24:
    add sp,#0x10                             @ 080f7d24 04b0
    pop {r3,r4,r5}                           @ 080f7d26 38bc
    .hword 0x4698    @ 080f7d28 9846
    .hword 0x46a1    @ 080f7d2a a146
    .hword 0x46aa    @ 080f7d2c aa46
    pop {r4,r5,r6,r7}                        @ 080f7d2e f0bc
    pop {r0}                                 @ 080f7d30 01bc
    bx r0                                    @ 080f7d32 0047

@ Reads from animation state struct current frame cursor position, copies frame data (frame_size*32 bytes) to BG VRAM at the specified tile slot. r0=anim_state_ptr, r1=tile_index. Computes dst address: BG_VRAM_BASE(0x06010000) + tile_index*32 (lsls/lsrs via <<16>>11). Frame data start address: [state+0xc] is sub_offset, state+sub_offset+0x4 is data pointer. Reads frame size [state+0x0] (halfword), multiplied by 32 for byte count; calls copy_bytes_by_halfword. Leaf function. indeg=0.
@ 
@ Constants:
@ - BG_VRAM_BASE = 0x06010000
@ - TILE_SIZE = 0x20 (32 bytes)
@ - TILE_SHIFT = 0xb (<<16 >>0xb = *32)
@ - FRAME_DATA_OFFSET = 0x4 (state+sub_offset+4)
@ 
@ Inputs: r0=anim_state_ptr, r1=tile_index [0..0x3ff]
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [BG_VRAM_BASE + tile_index*32 .. +frame_size*32): overwritten with animation frame data
copy_anim_frame_to_bg_vram_slot:
    push {lr}                                @ 080f7d34 00b5
    lsls r1,r1,#0x10    @ 080f7d36 0904
    ldr r2,[r0,#0xc]                         @ 080f7d38 c268
    adds r0,r0,r2    @ 080f7d3a 8018
    lsrs r1,r1,#0xb    @ 080f7d3c c90a
    ldr r2, DWORD_080f7d54                   @ 080f7d3e 054a
    adds r1,r1,r2    @ 080f7d40 8918
    adds r3,r0,#0x4    @ 080f7d42 031d
    ldrh r0,[r0,#0x0]                        @ 080f7d44 0088
    lsls r2,r0,#0x5    @ 080f7d46 4201
    adds r0,r1,#0x0    @ 080f7d48 081c
    adds r1,r3,#0x0    @ 080f7d4a 191c
    bl copy_bytes_by_halfword                @ 080f7d4c fdf7aaf8
    pop {r0}                                 @ 080f7d50 01bc
    bx r0                                    @ 080f7d52 0047
DWORD_080f7d54:
    .word  0x06010000                     @ 080f7d54 00000106

@ Copies a row of tile data from a source buffer to a BG VRAM tile slot. r0=src_ptr, r1=tile_index, r2=packed_dims (high 8 bits=tile_count, next 8 bits=row_height). tile_index multiplied by 32 plus BG_VRAM_BASE(0x06010000) gives dst address; packed_dims split into row_height (bits[23:16]) and tile_count (bits[31:24]); calls tile_2d_row_copy for row-by-row copy. Leaf function. indeg=0.
@ 
@ Constants:
@ - BG_VRAM_BASE = 0x06010000
@ - TILE_SIZE = 0x20 (32 bytes)
@ - TILE_SHIFT = 0xb (<<16 >>0xb = *32)
@ - PACKED_ROW_SHIFT = 0x8 (bits[23:16] = row_height, <<8>>24)
@ - PACKED_CNT_SHIFT = 0x18 (bits[31:24] = tile_count, >>24)
@ 
@ Inputs: r0=src_ptr (source tile row data pointer), r1=tile_index [0..0x3ff], r2=packed_dims (high8=tile_count, next8=row_height)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [BG_VRAM_BASE + tile_index*32 .. ): overwritten with tile row data from src_ptr (row_height*tile_count rows)
copy_tile_row_to_bg_vram:
    push {r4,lr}                             @ 080f7d58 10b5
    adds r4,r0,#0x0    @ 080f7d5a 041c
    adds r0,r1,#0x0    @ 080f7d5c 081c
    adds r3,r2,#0x0    @ 080f7d5e 131c
    lsls r0,r0,#0x10    @ 080f7d60 0004
    lsls r3,r3,#0x10    @ 080f7d62 1b04
    lsrs r0,r0,#0xb    @ 080f7d64 c00a
    ldr r1, DWORD_080f7d7c                   @ 080f7d66 0549
    adds r0,r0,r1    @ 080f7d68 4018
    lsls r2,r3,#0x8    @ 080f7d6a 1a02
    lsrs r2,r2,#0x18    @ 080f7d6c 120e
    lsrs r3,r3,#0x18    @ 080f7d6e 1b0e
    adds r1,r4,#0x0    @ 080f7d70 211c
    bl tile_2d_row_copy                      @ 080f7d72 fff7affb
    pop {r4}                                 @ 080f7d76 10bc
    pop {r0}                                 @ 080f7d78 01bc
    bx r0                                    @ 080f7d7a 0047
DWORD_080f7d7c:
    .word  0x06010000                     @ 080f7d7c 00000106

@ Reads palette sub-offset [state+0x8] from the animation state struct, then copies palette data to the specified OBJ palette area slot. r0=anim_state_ptr, r1=pal_slot_index. [state+0x8] is sub_offset; state+sub_offset+0x4 is palette data source pointer; [state+sub_offset+0x0] is palette color count (halfword). pal_slot_index multiplied by 32 bytes (lsls #0x18 >> 0x13 = *32) plus OBJ_PAL_BASE (0x05000200) gives dst address; copies color_count*2 bytes. Calls copy_bytes_by_halfword. Leaf function. indeg=0.
@ 
@ Constants:
@ - OBJ_PAL_BASE = 0x05000200 (OBJ palette VRAM)
@ - PAL_ENTRY_SIZE = 2 (bytes per color)
@ - PAL_SLOT_SIZE = 0x20 (32 bytes = 16 colors * 2; slot_index<<5)
@ - PAL_SLOT_SHIFT = 0x18 (<<0x18 >> 0x13 = <<5 = *32)
@ - PALETTE_SUB_OFFSET = state+0x8 (sub offset field)
@ 
@ Inputs: r0=anim_state_ptr, r1=pal_slot_index [0..15] (target OBJ palette slot, 16-color palette)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [OBJ_PAL_BASE + pal_slot_index*32 .. +color_count*2): overwritten with animation palette data
copy_anim_palette_to_obj_pal_slot:
    push {lr}                                @ 080f7d80 00b5
    lsls r1,r1,#0x18    @ 080f7d82 0906
    ldr r2,[r0,#0x8]                         @ 080f7d84 8268
    adds r0,r0,r2    @ 080f7d86 8018
    lsrs r1,r1,#0x13    @ 080f7d88 c90c
    ldr r2, DWORD_080f7da0                   @ 080f7d8a 054a
    adds r1,r1,r2    @ 080f7d8c 8918
    adds r3,r0,#0x4    @ 080f7d8e 031d
    ldrh r0,[r0,#0x0]                        @ 080f7d90 0088
    lsls r2,r0,#0x1    @ 080f7d92 4200
    adds r0,r1,#0x0    @ 080f7d94 081c
    adds r1,r3,#0x0    @ 080f7d96 191c
    bl copy_bytes_by_halfword                @ 080f7d98 fdf784f8
    pop {r0}                                 @ 080f7d9c 01bc
    bx r0                                    @ 080f7d9e 0047
DWORD_080f7da0:
    .word  0x05000200                     @ 080f7da0 00020005

@ Initialize the0x14-byte AOB context r0 from the pattern section r1. r2 high16 supplies the tile base at ctx+0x10; its low4 supplies the palette index in ctx+0x12 bits3:0. Set ctx+0x12 bit7 when u16(r1+u32(r1+8)) exceeds16; render_aob_frame_to_oam maps it to attr0 bit13. Copy r3 bit0 into bit6, set ctx+0xe to1, then resolve pattern0.
init_aob_ctx_from_ptnsect:
    push {r4,r5,r6,r7,lr}                    @ 080f7da4 f0b5
    .hword 0x4647    @ 080f7da6 4746
    push {r7}                                @ 080f7da8 80b4
    adds r7,r0,#0x0    @ 080f7daa 071c
    adds r4,r1,#0x0    @ 080f7dac 0c1c
    adds r5,r2,#0x0    @ 080f7dae 151c
    .hword 0x4698    @ 080f7db0 9846
    ldr r6,[r4,#0x8]                         @ 080f7db2 a668
    adds r6,r4,r6    @ 080f7db4 a619
    movs r1,#0x14    @ 080f7db6 1421
    bl zero_fill_halfword_wrapper            @ 080f7db8 fdf76ef8
    str r4,[r7,#0x0]                         @ 080f7dbc 3c60
    lsrs r0,r5,#0x10    @ 080f7dbe 280c
    strh r0,[r7,#0x10]                       @ 080f7dc0 3882
    movs r0,#0xf    @ 080f7dc2 0f20
    ands r5,r0    @ 080f7dc4 0540
    movs r2,#0x10    @ 080f7dc6 1022
    rsbs r2,r2,#0    @ 080f7dc8 5242
    ldrb r0,[r7,#0x12]                       @ 080f7dca b87c
    ands r2,r0    @ 080f7dcc 0240
    orrs r2,r5    @ 080f7dce 2a43
    strb r2,[r7,#0x12]                       @ 080f7dd0 ba74
    movs r1,#0x0    @ 080f7dd2 0021
    ldrh r6,[r6,#0x0]                        @ 080f7dd4 3688
    cmp r6,#0x10                             @ 080f7dd6 102e
    bls LAB_080f7ddc                         @ 080f7dd8 00d9
    movs r1,#0x1    @ 080f7dda 0121
LAB_080f7ddc:
    lsls r1,r1,#0x7    @ 080f7ddc c901
    movs r0,#0x7f    @ 080f7dde 7f20
    ands r2,r0    @ 080f7de0 0240
    orrs r2,r1    @ 080f7de2 0a43
    movs r0,#0x1    @ 080f7de4 0120
    .hword 0x4641    @ 080f7de6 4146
    ands r1,r0    @ 080f7de8 0140
    lsls r1,r1,#0x6    @ 080f7dea 8901
    movs r0,#0x41    @ 080f7dec 4120
    rsbs r0,r0,#0    @ 080f7dee 4042
    ands r2,r0    @ 080f7df0 0240
    orrs r2,r1    @ 080f7df2 0a43
    strb r2,[r7,#0x12]                       @ 080f7df4 ba74
    movs r0,#0x1    @ 080f7df6 0120
    strb r0,[r7,#0xe]                        @ 080f7df8 b873
    adds r0,r7,#0x0    @ 080f7dfa 381c
    movs r1,#0x0    @ 080f7dfc 0021
    bl resolve_aob_pattern_entry_ptr         @ 080f7dfe 00f005f8
    pop {r3}                                 @ 080f7e02 08bc
    .hword 0x4698    @ 080f7e04 9846
    pop {r4,r5,r6,r7}                        @ 080f7e06 f0bc
    pop {r0}                                 @ 080f7e08 01bc
    bx r0                                    @ 080f7e0a 0047

@ 来自 system/s_opdobj.c line 188. 给定 AOB 上下文指针 (r0) 和图案编号 (r1, u16), 验证图案编号 < AOB_PTNSECT_HEADER->PtnNum (越界触发 suppress_assert_report), 计算对应图案数据指针并写入 [ctx+0x4]. 由 init_aob_ctx_from_ptnsect / init_aob_ctx_with_anm_entry / FUN_080f7f08 调用. Constants: ASSERT_FILE=system/s_opdobj.c, ASSERT_LINE=0xbc(188), AOB_ENTRY_SIZE=4.
resolve_aob_pattern_entry_ptr:
    push {r4,r5,r6,r7,lr}                    @ 080f7e0c f0b5
    adds r7,r0,#0x0    @ 080f7e0e 071c
    lsls r1,r1,#0x10    @ 080f7e10 0904
    lsrs r1,r1,#0x10    @ 080f7e12 090c
    adds r5,r1,#0x0    @ 080f7e14 0d1c
    ldr r1,[r7,#0x0]                         @ 080f7e16 3968
    ldr r0,[r1,#0x0]                         @ 080f7e18 0868
    adds r4,r1,r0    @ 080f7e1a 0c18
    adds r6,r4,#0x4    @ 080f7e1c 261d
    ldrh r0,[r4,#0x0]                        @ 080f7e1e 2088
    cmp r5,r0                                @ 080f7e20 8542
    bcc LAB_080f7e30                         @ 080f7e22 05d3
    ldr r0, resolve_aob_pattern_entry_ptr_s_opdobj_c_filename @ 080f7e24 0648
    ldr r2, resolve_aob_pattern_entry_ptr_assert_ptnno_aob_ptnsect_header_p_ptn @ 080f7e26 074a
    movs r1,#0xbc    @ 080f7e28 bc21
    movs r3,#0x1    @ 080f7e2a 0123
    bl suppress_assert_report                @ 080f7e2c 02f056fb
LAB_080f7e30:
    lsls r0,r5,#0x2    @ 080f7e30 a800
    adds r0,r0,r6    @ 080f7e32 8019
    ldr r0,[r0,#0x0]                         @ 080f7e34 0068
    adds r0,r4,r0    @ 080f7e36 2018
    str r0,[r7,#0x4]                         @ 080f7e38 7860
    pop {r4,r5,r6,r7}                        @ 080f7e3a f0bc
    pop {r0}                                 @ 080f7e3c 01bc
    bx r0                                    @ 080f7e3e 0047
resolve_aob_pattern_entry_ptr_s_opdobj_c_filename:
    .word  s_opdobj_c_filename            @ 080f7e40 b8f4e409  system/s_opdobj.c
resolve_aob_pattern_entry_ptr_assert_ptnno_aob_ptnsect_header_p_ptn:
    .word  assert_ptnno_aob_ptnsect_header_p_ptn @ 080f7e44 ccf4e409  PtnNo < ((AOB_PTNSECT_HEADER*)p_ptnsect)->PtnNum

@ 来自 system/s_opdobj.c line 207. 给定 AOB ctx (r0), 动画编号 (r1, u16), 初始化标志 (r2, u8), 验证动画编号 < AOB_ANMSECT_HEADER->AnmNum, 写动画入口地址到 [ctx+0x8], 根据 [ctx+0x13] bit3/bit4 决定是否调用 resolve_aob_pattern_entry_ptr 初始化图案指针, 并设置帧步进量 [ctx+0xc/0xd/0xe]. 被 14 个调用方共享 (duel field LP / UI effect 3b/38 / palette vram 路径). Constants: AOB_FLAG_HAS_PATTERN=0x8, AOB_FLAG_HAS_FRAME_DIV=0x10, ASSERT_LINE=0xcf(207).
init_aob_ctx_with_anm_entry:
    push {r4,r5,r6,r7,lr}                    @ 080f7e48 f0b5
    .hword 0x464f    @ 080f7e4a 4f46
    .hword 0x4646    @ 080f7e4c 4646
    push {r6,r7}                             @ 080f7e4e c0b4
    adds r4,r0,#0x0    @ 080f7e50 041c
    .hword 0x4690    @ 080f7e52 9046
    lsls r1,r1,#0x10    @ 080f7e54 0904
    lsrs r1,r1,#0x10    @ 080f7e56 090c
    adds r6,r1,#0x0    @ 080f7e58 0e1c
    ldr r1,[r4,#0x0]                         @ 080f7e5a 2168
    ldr r0,[r1,#0x4]                         @ 080f7e5c 4868
    adds r5,r1,r0    @ 080f7e5e 0d18
    adds r7,r5,#0x4    @ 080f7e60 2f1d
    movs r0,#0x1    @ 080f7e62 0120
    .hword 0x4681    @ 080f7e64 8146
    ldrh r1,[r5,#0x0]                        @ 080f7e66 2988
    cmp r6,r1                                @ 080f7e68 8e42
    bcc LAB_080f7e78                         @ 080f7e6a 05d3
    ldr r0, init_aob_ctx_with_anm_entry_s_opdobj_c_filename @ 080f7e6c 0d48
    ldr r2, init_aob_ctx_with_anm_entry_assert_anmno_aob_anmsect_header_p_anm @ 080f7e6e 0e4a
    movs r1,#0xcf    @ 080f7e70 cf21
    movs r3,#0x1    @ 080f7e72 0123
    bl suppress_assert_report                @ 080f7e74 02f032fb
LAB_080f7e78:
    lsls r0,r6,#0x2    @ 080f7e78 b000
    adds r0,r0,r7    @ 080f7e7a c019
    ldr r0,[r0,#0x0]                         @ 080f7e7c 0068
    adds r2,r5,r0    @ 080f7e7e 2a18
    str r2,[r4,#0x8]                         @ 080f7e80 a260
    ldrb r1,[r4,#0x13]                       @ 080f7e82 e17c
    movs r0,#0x8    @ 080f7e84 0820
    ands r0,r1    @ 080f7e86 0840
    lsls r0,r0,#0x18    @ 080f7e88 0006
    lsrs r3,r0,#0x18    @ 080f7e8a 030e
    cmp r3,#0x0                              @ 080f7e8c 002b
    beq LAB_080f7e94                         @ 080f7e8e 01d0
    ldrb r5,[r2,#0x0]                        @ 080f7e90 1578
    .hword 0x46a9    @ 080f7e92 a946
LAB_080f7e94:
    .hword 0x464d    @ 080f7e94 4d46
    lsls r0,r5,#0x2    @ 080f7e96 a800
    adds r5,r2,r0    @ 080f7e98 1518
    cmp r3,#0x0                              @ 080f7e9a 002b
    beq LAB_080f7eac                         @ 080f7e9c 06d0
    ldrb r0,[r2,#0x0]                        @ 080f7e9e 1078
    subs r0,#0x1    @ 080f7ea0 0138
    b LAB_080f7eae                           @ 080f7ea2 04e0
init_aob_ctx_with_anm_entry_s_opdobj_c_filename:
    .word  s_opdobj_c_filename            @ 080f7ea4 b8f4e409  system/s_opdobj.c
init_aob_ctx_with_anm_entry_assert_anmno_aob_anmsect_header_p_anm:
    .word  assert_anmno_aob_anmsect_header_p_anm @ 080f7ea8 00f5e409  AnmNo < ((AOB_ANMSECT_HEADER*)p_anmsect)->AnmNum
LAB_080f7eac:
    movs r0,#0x0    @ 080f7eac 0020
LAB_080f7eae:
    strb r0,[r4,#0xd]                        @ 080f7eae 6073
    movs r0,#0x10    @ 080f7eb0 1020
    ands r0,r1    @ 080f7eb2 0840
    cmp r0,#0x0                              @ 080f7eb4 0028
    beq LAB_080f7ebc                         @ 080f7eb6 01d0
    ldrb r0,[r4,#0xe]                        @ 080f7eb8 a07b
    b LAB_080f7ece                           @ 080f7eba 08e0
LAB_080f7ebc:
    ldrb r0,[r4,#0xe]                        @ 080f7ebc a07b
    cmp r0,#0x0                              @ 080f7ebe 0028
    beq LAB_080f7ecc                         @ 080f7ec0 04d0
    ldrb r0,[r5,#0x2]                        @ 080f7ec2 a878
    ldrb r1,[r4,#0xe]                        @ 080f7ec4 a17b
    bl __udivsi3                             @ 080f7ec6 16f089fc
    b LAB_080f7ece                           @ 080f7eca 00e0
LAB_080f7ecc:
    movs r0,#0x1    @ 080f7ecc 0120
LAB_080f7ece:
    strb r0,[r4,#0xc]                        @ 080f7ece 2073
    ldrb r0,[r4,#0xc]                        @ 080f7ed0 207b
    cmp r0,#0x0                              @ 080f7ed2 0028
    bne LAB_080f7eda                         @ 080f7ed4 01d1
    movs r0,#0x1    @ 080f7ed6 0120
    strb r0,[r4,#0xc]                        @ 080f7ed8 2073
LAB_080f7eda:
    movs r0,#0x1    @ 080f7eda 0120
    .hword 0x4641    @ 080f7edc 4146
    ands r1,r0    @ 080f7ede 0140
    lsls r1,r1,#0x4    @ 080f7ee0 0901
    movs r0,#0x11    @ 080f7ee2 1120
    rsbs r0,r0,#0    @ 080f7ee4 4042
    ldrb r2,[r4,#0x12]                       @ 080f7ee6 a27c
    ands r0,r2    @ 080f7ee8 1040
    orrs r0,r1    @ 080f7eea 0843
    movs r1,#0x21    @ 080f7eec 2121
    rsbs r1,r1,#0    @ 080f7eee 4942
    ands r0,r1    @ 080f7ef0 0840
    strb r0,[r4,#0x12]                       @ 080f7ef2 a074
    ldrh r1,[r5,#0x0]                        @ 080f7ef4 2988
    adds r0,r4,#0x0    @ 080f7ef6 201c
    bl resolve_aob_pattern_entry_ptr         @ 080f7ef8 fff788ff
    pop {r3,r4}                              @ 080f7efc 18bc
    .hword 0x4698    @ 080f7efe 9846
    .hword 0x46a1    @ 080f7f00 a146
    pop {r4,r5,r6,r7}                        @ 080f7f02 f0bc
    pop {r0}                                 @ 080f7f04 01bc
    bx r0                                    @ 080f7f06 0047

@ Advance AOB frame counter (aob+0xc/0xd/0x12/0x13), resolve new ptn entry on frame change. Returns 0 if uninitialized (bit5 of aob+0x12), 1 on normal tick. Shared by same 11 callers as render_aob_frame_to_oam.
tick_aob_frame_counter:
    push {r4,r5,r6,r7,lr}                    @ 080f7f08 f0b5
    .hword 0x4647    @ 080f7f0a 4746
    push {r7}                                @ 080f7f0c 80b4
    adds r4,r0,#0x0    @ 080f7f0e 041c
    ldr r0,[r4,#0x8]                         @ 080f7f10 a068
    ldrb r5,[r0,#0x0]                        @ 080f7f12 0578
    adds r7,r5,#0x0    @ 080f7f14 2f1c
    movs r0,#0x20    @ 080f7f16 2020
    .hword 0x4680    @ 080f7f18 8046
    movs r0,#0x20    @ 080f7f1a 2020
    ldrb r1,[r4,#0x12]                       @ 080f7f1c a17c
    ands r0,r1    @ 080f7f1e 0840
    cmp r0,#0x0                              @ 080f7f20 0028
    beq LAB_080f7f28                         @ 080f7f22 01d0
    movs r0,#0x0    @ 080f7f24 0020
    b LAB_080f7ff4                           @ 080f7f26 65e0
LAB_080f7f28:
    ldrb r0,[r4,#0xc]                        @ 080f7f28 207b
    cmp r0,#0x0                              @ 080f7f2a 0028
    bne LAB_080f7f3a                         @ 080f7f2c 05d1
    ldr r0, tick_aob_frame_counter_s_opdobj_c_filename @ 080f7f2e 1648
    ldr r2, tick_aob_frame_counter_assert_pwork_canmwait_0 @ 080f7f30 164a
    movs r1,#0xf1    @ 080f7f32 f121
    movs r3,#0x1    @ 080f7f34 0123
    bl suppress_assert_report                @ 080f7f36 02f0d1fa
LAB_080f7f3a:
    ldrb r0,[r4,#0xc]                        @ 080f7f3a 207b
    subs r0,#0x1    @ 080f7f3c 0138
    strb r0,[r4,#0xc]                        @ 080f7f3e 2073
    movs r6,#0xff    @ 080f7f40 ff26
    lsls r0,r0,#0x18    @ 080f7f42 0006
    cmp r0,#0x0                              @ 080f7f44 0028
    bne LAB_080f7ff2                         @ 080f7f46 54d1
    ldrb r0,[r4,#0xd]                        @ 080f7f48 607b
    cmp r0,r5                                @ 080f7f4a a842
    bcc LAB_080f7f5a                         @ 080f7f4c 05d3
    ldr r0, tick_aob_frame_counter_s_opdobj_c_filename @ 080f7f4e 0e48
    ldr r2, tick_aob_frame_counter_assert_pwork_canmcrntfrm_frmnum @ 080f7f50 0f4a
    movs r1,#0xf5    @ 080f7f52 f521
    movs r3,#0x1    @ 080f7f54 0123
    bl suppress_assert_report                @ 080f7f56 02f0c1fa
LAB_080f7f5a:
    ldrb r1,[r4,#0x13]                       @ 080f7f5a e17c
    movs r0,#0x8    @ 080f7f5c 0820
    ands r0,r1    @ 080f7f5e 0840
    lsls r0,r0,#0x18    @ 080f7f60 0006
    lsrs r2,r0,#0x18    @ 080f7f62 020e
    adds r3,r1,#0x0    @ 080f7f64 0b1c
    cmp r2,#0x0                              @ 080f7f66 002a
    beq LAB_080f7f94                         @ 080f7f68 14d0
    ldrb r0,[r4,#0xd]                        @ 080f7f6a 607b
    subs r0,#0x1    @ 080f7f6c 0138
    strb r0,[r4,#0xd]                        @ 080f7f6e 6073
    ands r0,r6    @ 080f7f70 3040
    lsls r0,r0,#0x18    @ 080f7f72 0006
    cmp r0,#0x0                              @ 080f7f74 0028
    bge LAB_080f7fb6                         @ 080f7f76 1eda
    ldrb r1,[r4,#0x12]                       @ 080f7f78 a17c
    movs r0,#0x10    @ 080f7f7a 1020
    ands r0,r1    @ 080f7f7c 0840
    cmp r0,#0x0                              @ 080f7f7e 0028
    beq LAB_080f7faa                         @ 080f7f80 13d0
    subs r0,r5,#0x1    @ 080f7f82 681e
    strb r0,[r4,#0xd]                        @ 080f7f84 6073
    b LAB_080f7fb6                           @ 080f7f86 16e0
tick_aob_frame_counter_s_opdobj_c_filename:
    .word  s_opdobj_c_filename            @ 080f7f88 b8f4e409  system/s_opdobj.c
tick_aob_frame_counter_assert_pwork_canmwait_0:
    .word  assert_pwork_canmwait_0        @ 080f7f8c 34f5e409  pWork->cAnmWait > 0
tick_aob_frame_counter_assert_pwork_canmcrntfrm_frmnum:
    .word  assert_pwork_canmcrntfrm_frmnum @ 080f7f90 48f5e409  pWork->cAnmCrntFrm < frmnum
LAB_080f7f94:
    ldrb r0,[r4,#0xd]                        @ 080f7f94 607b
    adds r0,#0x1    @ 080f7f96 0130
    strb r0,[r4,#0xd]                        @ 080f7f98 6073
    ands r0,r6    @ 080f7f9a 3040
    cmp r0,r7                                @ 080f7f9c b842
    bne LAB_080f7fb6                         @ 080f7f9e 0ad1
    ldrb r1,[r4,#0x12]                       @ 080f7fa0 a17c
    movs r0,#0x10    @ 080f7fa2 1020
    ands r0,r1    @ 080f7fa4 0840
    cmp r0,#0x0                              @ 080f7fa6 0028
    bne LAB_080f7fb4                         @ 080f7fa8 04d1
LAB_080f7faa:
    .hword 0x4640    @ 080f7faa 4046
    orrs r0,r1    @ 080f7fac 0843
    strb r0,[r4,#0x12]                       @ 080f7fae a074
    movs r0,#0x0    @ 080f7fb0 0020
    b LAB_080f7ff4                           @ 080f7fb2 1fe0
LAB_080f7fb4:
    strb r2,[r4,#0xd]                        @ 080f7fb4 6273
LAB_080f7fb6:
    ldrb r1,[r4,#0xd]                        @ 080f7fb6 617b
    lsls r0,r1,#0x2    @ 080f7fb8 8800
    adds r0,#0x4    @ 080f7fba 0430
    ldr r1,[r4,#0x8]                         @ 080f7fbc a168
    adds r5,r1,r0    @ 080f7fbe 0d18
    movs r0,#0x10    @ 080f7fc0 1020
    ands r0,r3    @ 080f7fc2 1840
    cmp r0,#0x0                              @ 080f7fc4 0028
    beq LAB_080f7fcc                         @ 080f7fc6 01d0
    ldrb r0,[r4,#0xe]                        @ 080f7fc8 a07b
    b LAB_080f7fde                           @ 080f7fca 08e0
LAB_080f7fcc:
    ldrb r0,[r4,#0xe]                        @ 080f7fcc a07b
    cmp r0,#0x0                              @ 080f7fce 0028
    beq LAB_080f7fdc                         @ 080f7fd0 04d0
    ldrb r0,[r5,#0x2]                        @ 080f7fd2 a878
    ldrb r1,[r4,#0xe]                        @ 080f7fd4 a17b
    bl __udivsi3                             @ 080f7fd6 16f001fc
    b LAB_080f7fde                           @ 080f7fda 00e0
LAB_080f7fdc:
    movs r0,#0x1    @ 080f7fdc 0120
LAB_080f7fde:
    strb r0,[r4,#0xc]                        @ 080f7fde 2073
    ldrb r0,[r4,#0xc]                        @ 080f7fe0 207b
    cmp r0,#0x0                              @ 080f7fe2 0028
    bne LAB_080f7fea                         @ 080f7fe4 01d1
    movs r0,#0x1    @ 080f7fe6 0120
    strb r0,[r4,#0xc]                        @ 080f7fe8 2073
LAB_080f7fea:
    ldrh r1,[r5,#0x0]                        @ 080f7fea 2988
    adds r0,r4,#0x0    @ 080f7fec 201c
    bl resolve_aob_pattern_entry_ptr         @ 080f7fee fff70dff
LAB_080f7ff2:
    movs r0,#0x1    @ 080f7ff2 0120
LAB_080f7ff4:
    pop {r3}                                 @ 080f7ff4 08bc
    .hword 0x4698    @ 080f7ff6 9846
    pop {r4,r5,r6,r7}                        @ 080f7ff8 f0bc
    pop {r1}                                 @ 080f7ffa 02bc
    bx r1                                    @ 080f7ffc 0847
    .zero  0x2

@ Renders the current AOB frame into the OAM buffer and copies frame tiles to OBJ VRAM0x06010000. Its shape/color dispatch emits entries through push_oam_entry_to_aob_slot. Used by play_correct_miss_result_effect, play_windowed_aob_slide_effect, and other AOB effects.
render_aob_frame_to_oam:
    push {r4,r5,r6,r7,lr}                    @ 080f8000 f0b5
    .hword 0x4657    @ 080f8002 5746
    .hword 0x464e    @ 080f8004 4e46
    .hword 0x4645    @ 080f8006 4546
    push {r5,r6,r7}                          @ 080f8008 e0b4
    sub sp,#0x48                             @ 080f800a 92b0
    str r0,[sp,#0x8]                         @ 080f800c 0290
    lsls r2,r2,#0x18    @ 080f800e 1206
    lsrs r2,r2,#0x18    @ 080f8010 120e
    str r2,[sp,#0xc]                         @ 080f8012 0392
    lsls r3,r3,#0x18    @ 080f8014 1b06
    lsrs r3,r3,#0x18    @ 080f8016 1b0e
    ldr r0,[r0,#0x4]                         @ 080f8018 4068
    ldrb r0,[r0,#0x0]                        @ 080f801a 0078
    str r0,[sp,#0x14]                        @ 080f801c 0590
    lsls r0,r1,#0x10    @ 080f801e 0804
    lsrs r0,r0,#0x10    @ 080f8020 000c
    str r0,[sp,#0x18]                        @ 080f8022 0690
    lsrs r1,r1,#0x10    @ 080f8024 090c
    str r1,[sp,#0x1c]                        @ 080f8026 0791
    ldr r1,[sp,#0x8]                         @ 080f8028 0299
    ldrb r1,[r1,#0x13]                       @ 080f802a c97c
    lsls r0,r1,#0x1d    @ 080f802c 4807
    lsrs r1,r0,#0x1e    @ 080f802e 810f
    lsls r2,r1,#0xa    @ 080f8030 8a02
    movs r0,#0x80    @ 080f8032 8020
    ldr r4,[sp,#0x8]                         @ 080f8034 029c
    ldrb r4,[r4,#0x12]                       @ 080f8036 a47c
    ands r0,r4    @ 080f8038 2040
    cmp r0,#0x0                              @ 080f803a 0028
    beq LAB_080f8046                         @ 080f803c 03d0
    movs r0,#0x80    @ 080f803e 8020
    lsls r0,r0,#0x6    @ 080f8040 8001
    orrs r0,r2    @ 080f8042 1043
    b LAB_080f8048                           @ 080f8044 00e0
LAB_080f8046:
    lsls r0,r1,#0xa    @ 080f8046 8802
LAB_080f8048:
    str r0,[sp,#0x20]                        @ 080f8048 0890
    lsls r3,r3,#0xa    @ 080f804a 9b02
    ldr r5,[sp,#0x8]                         @ 080f804c 029d
    ldrb r2,[r5,#0x12]                       @ 080f804e aa7c
    lsls r1,r2,#0x1c    @ 080f8050 1107
    lsls r0,r3,#0x10    @ 080f8052 1804
    orrs r0,r1    @ 080f8054 0843
    lsrs r0,r0,#0x10    @ 080f8056 000c
    str r0,[sp,#0x24]                        @ 080f8058 0990
    movs r0,#0x40    @ 080f805a 4020
    ands r0,r2    @ 080f805c 1040
    str r3,[sp,#0x44]                        @ 080f805e 1193
    cmp r0,#0x0                              @ 080f8060 0028
    beq LAB_080f8066                         @ 080f8062 00d0
    b LAB_080f82c2                           @ 080f8064 2de1
LAB_080f8066:
    ldr r0,[r5,#0x0]                         @ 080f8066 2868
    ldr r1,[r0,#0xc]                         @ 080f8068 c168
    adds r0,r0,r1    @ 080f806a 4018
    adds r0,#0x4    @ 080f806c 0430
    str r0,[sp,#0x28]                        @ 080f806e 0a90
    ldrh r7,[r5,#0x10]                       @ 080f8070 2f8a
    str r7,[sp,#0x2c]                        @ 080f8072 0b97
    movs r0,#0x0    @ 080f8074 0020
    str r0,[sp,#0x30]                        @ 080f8076 0c90
    ldr r1,[r5,#0x4]                         @ 080f8078 6968
    ldr r2,[sp,#0x14]                        @ 080f807a 059a
    lsls r0,r2,#0x3    @ 080f807c d000
    adds r0,r0,r1    @ 080f807e 4018
    subs r0,#0x4    @ 080f8080 0438
    .hword 0x4681    @ 080f8082 8146
    movs r3,#0x0    @ 080f8084 0023
    str r3,[sp,#0x10]                        @ 080f8086 0493
    cmp r3,r2                                @ 080f8088 9342
    blt LAB_080f808e                         @ 080f808a 00db
    b LAB_080f82be                           @ 080f808c 17e1
LAB_080f808e:
    .hword 0x466c    @ 080f808e 6c46
    str r4,[sp,#0x38]                        @ 080f8090 0e94
LAB_080f8092:
    movs r5,#0x0    @ 080f8092 0025
    .hword 0x46aa    @ 080f8094 aa46
    movs r0,#0xf0    @ 080f8096 f020
    .hword 0x464f    @ 080f8098 4f46
    ldrh r7,[r7,#0x6]                        @ 080f809a ff88
    ands r0,r7    @ 080f809c 3840
    cmp r0,#0x60                             @ 080f809e 6028
    beq LAB_080f8128                         @ 080f80a0 42d0
    cmp r0,#0x60                             @ 080f80a2 6028
    bgt LAB_080f80c2                         @ 080f80a4 0ddc
    cmp r0,#0x20                             @ 080f80a6 2028
    beq LAB_080f8120                         @ 080f80a8 3ad0
    cmp r0,#0x20                             @ 080f80aa 2028
    bgt LAB_080f80b8                         @ 080f80ac 04dc
    cmp r0,#0x0                              @ 080f80ae 0028
    beq LAB_080f80e8                         @ 080f80b0 1ad0
    cmp r0,#0x10                             @ 080f80b2 1028
    beq LAB_080f8100                         @ 080f80b4 24d0
    b LAB_080f8140                           @ 080f80b6 43e0
LAB_080f80b8:
    cmp r0,#0x40                             @ 080f80b8 4028
    beq LAB_080f80f0                         @ 080f80ba 19d0
    cmp r0,#0x50                             @ 080f80bc 5028
    beq LAB_080f8108                         @ 080f80be 23d0
    b LAB_080f8140                           @ 080f80c0 3ee0
LAB_080f80c2:
    cmp r0,#0xa0                             @ 080f80c2 a028
    beq LAB_080f8130                         @ 080f80c4 34d0
    cmp r0,#0xa0                             @ 080f80c6 a028
    bgt LAB_080f80d4                         @ 080f80c8 04dc
    cmp r0,#0x80                             @ 080f80ca 8028
    beq LAB_080f80f4                         @ 080f80cc 12d0
    cmp r0,#0x90                             @ 080f80ce 9028
    beq LAB_080f8110                         @ 080f80d0 1ed0
    b LAB_080f8140                           @ 080f80d2 35e0
LAB_080f80d4:
    cmp r0,#0xd0                             @ 080f80d4 d028
    beq LAB_080f8118                         @ 080f80d6 1fd0
    cmp r0,#0xd0                             @ 080f80d8 d028
    bgt LAB_080f80e2                         @ 080f80da 02dc
    cmp r0,#0xc0                             @ 080f80dc c028
    beq LAB_080f80f8                         @ 080f80de 0bd0
    b LAB_080f8140                           @ 080f80e0 2ee0
LAB_080f80e2:
    cmp r0,#0xe0                             @ 080f80e2 e028
    beq LAB_080f8138                         @ 080f80e4 28d0
    b LAB_080f8140                           @ 080f80e6 2be0
LAB_080f80e8:
    movs r0,#0x1    @ 080f80e8 0120
    .hword 0x4682    @ 080f80ea 8246
    movs r5,#0x1    @ 080f80ec 0125
    b LAB_080f814e                           @ 080f80ee 2ee0
LAB_080f80f0:
    movs r1,#0x2    @ 080f80f0 0221
    b LAB_080f8122                           @ 080f80f2 16e0
LAB_080f80f4:
    movs r2,#0x4    @ 080f80f4 0422
    b LAB_080f812a                           @ 080f80f6 18e0
LAB_080f80f8:
    movs r3,#0x8    @ 080f80f8 0823
    .hword 0x469a    @ 080f80fa 9a46
    movs r5,#0x8    @ 080f80fc 0825
    b LAB_080f814e                           @ 080f80fe 26e0
LAB_080f8100:
    movs r4,#0x2    @ 080f8100 0224
    .hword 0x46a2    @ 080f8102 a246
    movs r5,#0x1    @ 080f8104 0125
    b LAB_080f814e                           @ 080f8106 22e0
LAB_080f8108:
    movs r5,#0x4    @ 080f8108 0425
    .hword 0x46aa    @ 080f810a aa46
    movs r5,#0x1    @ 080f810c 0125
    b LAB_080f814e                           @ 080f810e 1ee0
LAB_080f8110:
    movs r7,#0x4    @ 080f8110 0427
    .hword 0x46ba    @ 080f8112 ba46
    movs r5,#0x2    @ 080f8114 0225
    b LAB_080f814e                           @ 080f8116 1ae0
LAB_080f8118:
    movs r0,#0x8    @ 080f8118 0820
    .hword 0x4682    @ 080f811a 8246
    movs r5,#0x4    @ 080f811c 0425
    b LAB_080f814e                           @ 080f811e 16e0
LAB_080f8120:
    movs r1,#0x1    @ 080f8120 0121
LAB_080f8122:
    .hword 0x468a    @ 080f8122 8a46
    movs r5,#0x2    @ 080f8124 0225
    b LAB_080f814e                           @ 080f8126 12e0
LAB_080f8128:
    movs r2,#0x1    @ 080f8128 0122
LAB_080f812a:
    .hword 0x4692    @ 080f812a 9246
    movs r5,#0x4    @ 080f812c 0425
    b LAB_080f814e                           @ 080f812e 0ee0
LAB_080f8130:
    movs r3,#0x2    @ 080f8130 0223
    .hword 0x469a    @ 080f8132 9a46
    movs r5,#0x4    @ 080f8134 0425
    b LAB_080f814e                           @ 080f8136 0ae0
LAB_080f8138:
    movs r4,#0x4    @ 080f8138 0424
    .hword 0x46a2    @ 080f813a a246
    movs r5,#0x8    @ 080f813c 0825
    b LAB_080f814e                           @ 080f813e 06e0
LAB_080f8140:
    ldr r0, render_aob_frame_to_oam_s_opdobj_c_filename @ 080f8140 2748
    movs r1,#0xa6    @ 080f8142 a621
    lsls r1,r1,#0x1    @ 080f8144 4900
    ldr r2, DAT_080f81e4                     @ 080f8146 274a
    movs r3,#0x1    @ 080f8148 0123
    bl suppress_assert_report                @ 080f814a 02f0c7f9
LAB_080f814e:
    ldr r7,[sp,#0x8]                         @ 080f814e 029f
    ldrb r1,[r7,#0x12]                       @ 080f8150 b97c
    movs r0,#0x80    @ 080f8152 8020
    ands r0,r1    @ 080f8154 0840
    cmp r0,#0x0                              @ 080f8156 0028
    beq LAB_080f8162                         @ 080f8158 03d0
    .hword 0x4652    @ 080f815a 5246
    lsls r0,r2,#0x19    @ 080f815c 5006
    lsrs r0,r0,#0x18    @ 080f815e 000e
    .hword 0x4682    @ 080f8160 8246
LAB_080f8162:
    .hword 0x4653    @ 080f8162 5346
    muls r3,r5    @ 080f8164 6b43
    str r3,[sp,#0x34]                        @ 080f8166 0d93
    ldr r4,[sp,#0x30]                        @ 080f8168 0c9c
    adds r0,r4,r3    @ 080f816a e018
    lsls r0,r0,#0x10    @ 080f816c 0004
    lsrs r0,r0,#0x10    @ 080f816e 000c
    str r0,[sp,#0x30]                        @ 080f8170 0c90
    ldr r7,[sp,#0x8]                         @ 080f8172 029f
    ldrb r2,[r7,#0x13]                       @ 080f8174 fa7c
    movs r0,#0x20    @ 080f8176 2020
    ands r0,r2    @ 080f8178 1040
    cmp r0,#0x0                              @ 080f817a 0028
    beq LAB_080f81a2                         @ 080f817c 11d0
    lsls r0,r1,#0x1c    @ 080f817e 0807
    lsrs r0,r0,#0x1c    @ 080f8180 000f
    movs r3,#0xf0    @ 080f8182 f023
    lsls r3,r3,#0x4    @ 080f8184 1b01
    adds r1,r3,#0x0    @ 080f8186 191c
    .hword 0x464c    @ 080f8188 4c46
    ldrh r4,[r4,#0x6]                        @ 080f818a e488
    ands r1,r4    @ 080f818c 2140
    lsrs r1,r1,#0x8    @ 080f818e 090a
    adds r0,r0,r1    @ 080f8190 4018
    movs r1,#0xf    @ 080f8192 0f21
    ands r0,r1    @ 080f8194 0840
    lsls r0,r0,#0xc    @ 080f8196 0003
    ldr r7,[sp,#0x44]                        @ 080f8198 119f
    orrs r0,r7    @ 080f819a 3843
    lsls r0,r0,#0x10    @ 080f819c 0004
    lsrs r0,r0,#0x10    @ 080f819e 000c
    str r0,[sp,#0x24]                        @ 080f81a0 0990
LAB_080f81a2:
    movs r0,#0x1    @ 080f81a2 0120
    ands r0,r2    @ 080f81a4 1040
    cmp r0,#0x0                              @ 080f81a6 0028
    bne LAB_080f81ec                         @ 080f81a8 20d1
    ldr r1,[sp,#0x2c]                        @ 080f81aa 0b99
    lsls r0,r1,#0x5    @ 080f81ac 4801
    ldr r2, DAT_080f81e8                     @ 080f81ae 0e4a
    adds r0,r0,r2    @ 080f81b0 8018
    .hword 0x464b    @ 080f81b2 4b46
    ldrh r3,[r3,#0x0]                        @ 080f81b4 1b88
    lsls r1,r3,#0x5    @ 080f81b6 5901
    ldr r4,[sp,#0x28]                        @ 080f81b8 0a9c
    adds r1,r4,r1    @ 080f81ba 6118
    ldr r5,[sp,#0x34]                        @ 080f81bc 0d9d
    lsls r2,r5,#0x5    @ 080f81be 6a01
    bl copy_bytes_by_halfword                @ 080f81c0 fcf770fe
    ldr r7,[sp,#0x24]                        @ 080f81c4 099f
    .hword 0x46b8    @ 080f81c6 b846
    .hword 0x4640    @ 080f81c8 4046
    ldr r1,[sp,#0x2c]                        @ 080f81ca 0b99
    orrs r0,r1    @ 080f81cc 0843
    .hword 0x4680    @ 080f81ce 8046
    ldr r2,[sp,#0x10]                        @ 080f81d0 049a
    adds r2,#0x1    @ 080f81d2 0132
    str r2,[sp,#0x40]                        @ 080f81d4 1092
    .hword 0x464b    @ 080f81d6 4b46
    subs r3,#0x8    @ 080f81d8 083b
    str r3,[sp,#0x3c]                        @ 080f81da 0f93
    b LAB_080f8234                           @ 080f81dc 2ae0
    .zero  0x2
render_aob_frame_to_oam_s_opdobj_c_filename:
    .word  s_opdobj_c_filename            @ 080f81e0 b8f4e409  system/s_opdobj.c
DAT_080f81e4:
    .word  0x09e4f564                     @ 080f81e4 64f5e409
DAT_080f81e8:
    .word  0x06010000                     @ 080f81e8 00000106
LAB_080f81ec:
    .hword 0x464c    @ 080f81ec 4c46
    ldrh r4,[r4,#0x0]                        @ 080f81ee 2488
    lsls r0,r4,#0x5    @ 080f81f0 6001
    ldr r1,[sp,#0x28]                        @ 080f81f2 0a99
    adds r7,r1,r0    @ 080f81f4 0f18
    ldr r2,[sp,#0x2c]                        @ 080f81f6 0b9a
    lsls r0,r2,#0x5    @ 080f81f8 5001
    ldr r3, DAT_080f829c                     @ 080f81fa 284b
    adds r6,r0,r3    @ 080f81fc c618
    ldr r4,[sp,#0x24]                        @ 080f81fe 099c
    .hword 0x46a0    @ 080f8200 a046
    .hword 0x4640    @ 080f8202 4046
    orrs r0,r2    @ 080f8204 1043
    .hword 0x4680    @ 080f8206 8046
    ldr r1,[sp,#0x10]                        @ 080f8208 0499
    adds r1,#0x1    @ 080f820a 0131
    str r1,[sp,#0x40]                        @ 080f820c 1091
    .hword 0x464a    @ 080f820e 4a46
    subs r2,#0x8    @ 080f8210 083a
    str r2,[sp,#0x3c]                        @ 080f8212 0f92
    cmp r5,#0x0                              @ 080f8214 002d
    beq LAB_080f8234                         @ 080f8216 0dd0
    .hword 0x4653    @ 080f8218 5346
    lsls r4,r3,#0x5    @ 080f821a 5c01
LAB_080f821c:
    adds r0,r6,#0x0    @ 080f821c 301c
    adds r1,r7,#0x0    @ 080f821e 391c
    adds r2,r4,#0x0    @ 080f8220 221c
    bl copy_bytes_by_halfword                @ 080f8222 fcf73ffe
    adds r7,r7,r4    @ 080f8226 3f19
    movs r0,#0x80    @ 080f8228 8020
    lsls r0,r0,#0x3    @ 080f822a c000
    adds r6,r6,r0    @ 080f822c 3618
    subs r5,#0x1    @ 080f822e 013d
    cmp r5,#0x0                              @ 080f8230 002d
    bne LAB_080f821c                         @ 080f8232 f3d1
LAB_080f8234:
    .hword 0x4649    @ 080f8234 4946
    movs r2,#0x2    @ 080f8236 0222
    ldrsh r4,[r1,r2]                         @ 080f8238 8c5e
    movs r3,#0x4    @ 080f823a 0423
    ldrsh r2,[r1,r3]                         @ 080f823c ca5e
    movs r0,#0x30    @ 080f823e 3020
    ldrh r5,[r1,#0x6]                        @ 080f8240 cd88
    ands r0,r5    @ 080f8242 2840
    lsls r0,r0,#0xa    @ 080f8244 8002
    ldr r7,[sp,#0x20]                        @ 080f8246 089f
    orrs r0,r7    @ 080f8248 3843
    ldr r1,[sp,#0x1c]                        @ 080f824a 0799
    adds r2,r2,r1    @ 080f824c 5218
    movs r1,#0xff    @ 080f824e ff21
    ands r2,r1    @ 080f8250 0a40
    orrs r0,r2    @ 080f8252 1043
    ldr r2,[sp,#0x38]                        @ 080f8254 0e9a
    strh r0,[r2,#0x0]                        @ 080f8256 1080
    .hword 0x464d    @ 080f8258 4d46
    ldrh r3,[r5,#0x6]                        @ 080f825a eb88
    movs r1,#0xc0    @ 080f825c c021
    ands r1,r3    @ 080f825e 1940
    lsls r1,r1,#0x8    @ 080f8260 0902
    movs r2,#0x3    @ 080f8262 0322
    ldr r0,[sp,#0xc]                         @ 080f8264 0398
    eors r0,r3    @ 080f8266 5840
    ands r0,r2    @ 080f8268 1040
    lsls r0,r0,#0xc    @ 080f826a 0003
    orrs r1,r0    @ 080f826c 0143
    ldr r7,[sp,#0x18]                        @ 080f826e 069f
    adds r4,r4,r7    @ 080f8270 e419
    ldr r2, DAT_080f82a0                     @ 080f8272 0b4a
    adds r0,r2,#0x0    @ 080f8274 101c
    ands r4,r0    @ 080f8276 0440
    orrs r1,r4    @ 080f8278 2143
    ldr r3,[sp,#0x38]                        @ 080f827a 0e9b
    strh r1,[r3,#0x2]                        @ 080f827c 5980
    .hword 0x4644    @ 080f827e 4446
    strh r4,[r3,#0x4]                        @ 080f8280 9c80
    .hword 0x4668    @ 080f8282 6846
    bl push_oam_entry_to_aob_slot            @ 080f8284 fef71eff
    movs r0,#0x1    @ 080f8288 0120
    ldr r5,[sp,#0x8]                         @ 080f828a 029d
    ldrb r5,[r5,#0x13]                       @ 080f828c ed7c
    ands r0,r5    @ 080f828e 2840
    cmp r0,#0x0                              @ 080f8290 0028
    bne LAB_080f82a4                         @ 080f8292 07d1
    ldr r7,[sp,#0x2c]                        @ 080f8294 0b9f
    ldr r1,[sp,#0x34]                        @ 080f8296 0d99
    adds r0,r7,r1    @ 080f8298 7818
    b LAB_080f82a8                           @ 080f829a 05e0
DAT_080f829c:
    .word  0x06010000                     @ 080f829c 00000106
DAT_080f82a0:
    .word  0x000001ff                     @ 080f82a0 ff010000
LAB_080f82a4:
    ldr r0,[sp,#0x2c]                        @ 080f82a4 0b98
    add r0,r10                               @ 080f82a6 5044
LAB_080f82a8:
    lsls r0,r0,#0x10    @ 080f82a8 0004
    lsrs r0,r0,#0x10    @ 080f82aa 000c
    str r0,[sp,#0x2c]                        @ 080f82ac 0b90
    ldr r2,[sp,#0x40]                        @ 080f82ae 109a
    str r2,[sp,#0x10]                        @ 080f82b0 0492
    ldr r3,[sp,#0x3c]                        @ 080f82b2 0f9b
    .hword 0x4699    @ 080f82b4 9946
    ldr r4,[sp,#0x14]                        @ 080f82b6 059c
    cmp r2,r4                                @ 080f82b8 a242
    bge LAB_080f82be                         @ 080f82ba 00da
    b LAB_080f8092                           @ 080f82bc e9e6
LAB_080f82be:
    ldr r0,[sp,#0x30]                        @ 080f82be 0c98
    b LAB_080f8390                           @ 080f82c0 66e0
LAB_080f82c2:
    ldr r5,[sp,#0x8]                         @ 080f82c2 029d
    ldr r1,[r5,#0x4]                         @ 080f82c4 6968
    ldr r7,[sp,#0x14]                        @ 080f82c6 059f
    lsls r0,r7,#0x3    @ 080f82c8 f800
    adds r0,r0,r1    @ 080f82ca 4018
    subs r0,#0x4    @ 080f82cc 0438
    .hword 0x4681    @ 080f82ce 8146
    cmp r7,#0x0                              @ 080f82d0 002f
    beq LAB_080f838e                         @ 080f82d2 5cd0
    .hword 0x466d    @ 080f82d4 6d46
    str r7,[sp,#0x10]                        @ 080f82d6 0497
LAB_080f82d8:
    .hword 0x4648    @ 080f82d8 4846
    movs r1,#0x2    @ 080f82da 0221
    ldrsh r6,[r0,r1]                         @ 080f82dc 465e
    movs r2,#0x4    @ 080f82de 0422
    ldrsh r3,[r0,r2]                         @ 080f82e0 835e
    ldrb r2,[r0,#0x0]                        @ 080f82e2 0278
    ldrh r4,[r0,#0x0]                        @ 080f82e4 0488
    lsrs r0,r4,#0x8    @ 080f82e6 200a
    lsls r0,r0,#0x5    @ 080f82e8 4001
    adds r0,r2,r0    @ 080f82ea 1018
    ldr r7,[sp,#0x8]                         @ 080f82ec 029f
    ldrh r7,[r7,#0x10]                       @ 080f82ee 3f8a
    adds r0,r7,r0    @ 080f82f0 3818
    lsls r0,r0,#0x10    @ 080f82f2 0004
    lsrs r4,r0,#0x10    @ 080f82f4 040c
    ldr r0,[sp,#0x8]                         @ 080f82f6 0298
    ldrb r1,[r0,#0x12]                       @ 080f82f8 817c
    movs r0,#0x80    @ 080f82fa 8020
    ands r0,r1    @ 080f82fc 0840
    cmp r0,#0x0                              @ 080f82fe 0028
    beq LAB_080f8308                         @ 080f8300 02d0
    adds r0,r4,r2    @ 080f8302 a018
    lsls r0,r0,#0x10    @ 080f8304 0004
    lsrs r4,r0,#0x10    @ 080f8306 040c
LAB_080f8308:
    movs r0,#0x20    @ 080f8308 2020
    ldr r2,[sp,#0x8]                         @ 080f830a 029a
    ldrb r2,[r2,#0x13]                       @ 080f830c d27c
    ands r0,r2    @ 080f830e 1040
    .hword 0x464f    @ 080f8310 4f46
    ldrh r2,[r7,#0x6]                        @ 080f8312 fa88
    cmp r0,#0x0                              @ 080f8314 0028
    beq LAB_080f8338                         @ 080f8316 0fd0
    lsls r1,r1,#0x1c    @ 080f8318 0907
    lsrs r1,r1,#0x1c    @ 080f831a 090f
    movs r7,#0xf0    @ 080f831c f027
    lsls r7,r7,#0x4    @ 080f831e 3f01
    adds r0,r7,#0x0    @ 080f8320 381c
    ands r0,r2    @ 080f8322 1040
    lsrs r0,r0,#0x8    @ 080f8324 000a
    adds r1,r1,r0    @ 080f8326 0918
    movs r0,#0xf    @ 080f8328 0f20
    ands r1,r0    @ 080f832a 0140
    lsls r1,r1,#0xc    @ 080f832c 0903
    ldr r0,[sp,#0x44]                        @ 080f832e 1198
    orrs r1,r0    @ 080f8330 0143
    lsls r1,r1,#0x10    @ 080f8332 0904
    lsrs r1,r1,#0x10    @ 080f8334 090c
    str r1,[sp,#0x24]                        @ 080f8336 0991
LAB_080f8338:
    movs r0,#0x30    @ 080f8338 3020
    ands r0,r2    @ 080f833a 1040
    lsls r0,r0,#0xa    @ 080f833c 8002
    ldr r1,[sp,#0x20]                        @ 080f833e 0899
    orrs r0,r1    @ 080f8340 0843
    ldr r2,[sp,#0x1c]                        @ 080f8342 079a
    adds r1,r3,r2    @ 080f8344 9918
    movs r2,#0xff    @ 080f8346 ff22
    ands r1,r2    @ 080f8348 1140
    orrs r0,r1    @ 080f834a 0843
    strh r0,[r5,#0x0]                        @ 080f834c 2880
    .hword 0x464f    @ 080f834e 4f46
    ldrh r3,[r7,#0x6]                        @ 080f8350 fb88
    movs r2,#0xc0    @ 080f8352 c022
    ands r2,r3    @ 080f8354 1a40
    lsls r2,r2,#0x8    @ 080f8356 1202
    movs r1,#0x3    @ 080f8358 0321
    ldr r0,[sp,#0xc]                         @ 080f835a 0398
    eors r0,r3    @ 080f835c 5840
    ands r0,r1    @ 080f835e 0840
    lsls r0,r0,#0xc    @ 080f8360 0003
    orrs r2,r0    @ 080f8362 0243
    ldr r1,[sp,#0x18]                        @ 080f8364 0699
    adds r0,r6,r1    @ 080f8366 7018
    ldr r3, DAT_080f83a0                     @ 080f8368 0d4b
    adds r1,r3,#0x0    @ 080f836a 191c
    ands r0,r1    @ 080f836c 0840
    orrs r2,r0    @ 080f836e 0243
    strh r2,[r5,#0x2]                        @ 080f8370 6a80
    ldr r7,[sp,#0x24]                        @ 080f8372 099f
    orrs r4,r7    @ 080f8374 3c43
    strh r4,[r5,#0x4]                        @ 080f8376 ac80
    .hword 0x4668    @ 080f8378 6846
    bl push_oam_entry_to_aob_slot            @ 080f837a fef7a3fe
    ldr r0,[sp,#0x10]                        @ 080f837e 0498
    subs r0,#0x1    @ 080f8380 0138
    str r0,[sp,#0x10]                        @ 080f8382 0490
    movs r1,#0x8    @ 080f8384 0821
    rsbs r1,r1,#0    @ 080f8386 4942
    add r9,r1                                @ 080f8388 8944
    cmp r0,#0x0                              @ 080f838a 0028
    bne LAB_080f82d8                         @ 080f838c a4d1
LAB_080f838e:
    movs r0,#0x0    @ 080f838e 0020
LAB_080f8390:
    add sp,#0x48                             @ 080f8390 12b0
    pop {r3,r4,r5}                           @ 080f8392 38bc
    .hword 0x4698    @ 080f8394 9846
    .hword 0x46a1    @ 080f8396 a146
    .hword 0x46aa    @ 080f8398 aa46
    pop {r4,r5,r6,r7}                        @ 080f839a f0bc
    pop {r1}                                 @ 080f839c 02bc
    bx r1                                    @ 080f839e 0847
DAT_080f83a0:
    .word  0x000001ff                     @ 080f83a0 ff010000

@ Renders an AOB (Animation Object Block) sprite in rotate/scale/flip mode to OAM shadow buffer. Source: system/s_opdobj.c (assert "PtnNo < ((AOB_PTNSECT_HEADER*)p_ptnsect)->PtnNum"). r0=aob_obj_ptr, r1=packed_xy (low16=x, high16=y), r2=flip_flags, r3=affine_mode, sp[0x94]=packed_extra. Main flow: (1) read affine index, call write_obj_affine_rot_scale; (2) check [struct+0x12]&0x40 for flip path; (3) iterate frame_count patterns, 15 shape branches, bios_div(offset<<8,scale) for rotated coords; (4) copy_bytes_by_halfword from 0x06010000; (5) assemble attr0/1/2, call push_oam_entry_to_aob_slot. Stack frame 0x74 bytes (5th stack param at sp+0x94). Returns r0=0 (movs r0,#0; pop{r1};bx r1, Sub-case E).
@ 
@ Constants:
@ - OBJ_VRAM_BASE = 0x06010000
@ - SLOT_OFFSET = 0x1bc (gPrng AOB slot ptr, 0xde*2)
@ - STRIDE_OFFSET = 0x401 (DAT_080f84e4)
@ - SKIP_SENTINEL = 0x20 (sub_type == 0x20 -> skip)
@ - X_MASK = 0x1ff (DAT_080f8798)
@ - SIN_TABLE = rom_sin_table_q8 (DAT_080f8720)
@ - ASSERT_FILE = system/s_opdobj.c (DAT_080f862c)
render_aob_sprite_with_rot_scale:
    push {r4,r5,r6,r7,lr}                    @ 080f83a4 f0b5
    .hword 0x4657    @ 080f83a6 5746
    .hword 0x464e    @ 080f83a8 4e46
    .hword 0x4645    @ 080f83aa 4546
    push {r5,r6,r7}                          @ 080f83ac e0b4
    sub sp,#0x74                             @ 080f83ae 9db0
    str r0,[sp,#0x8]                         @ 080f83b0 0290
    ldr r5,[sp,#0x94]                        @ 080f83b2 259d
    lsls r2,r2,#0x18    @ 080f83b4 1206
    lsrs r2,r2,#0x18    @ 080f83b6 120e
    str r2,[sp,#0xc]                         @ 080f83b8 0392
    lsls r3,r3,#0x18    @ 080f83ba 1b06
    lsrs r2,r3,#0x18    @ 080f83bc 1a0e
    ldr r0,[r0,#0x4]                         @ 080f83be 4068
    ldrb r0,[r0,#0x0]                        @ 080f83c0 0078
    str r0,[sp,#0x14]                        @ 080f83c2 0590
    lsls r0,r1,#0x10    @ 080f83c4 0804
    lsrs r0,r0,#0x10    @ 080f83c6 000c
    str r0,[sp,#0x18]                        @ 080f83c8 0690
    lsrs r1,r1,#0x10    @ 080f83ca 090c
    str r1,[sp,#0x1c]                        @ 080f83cc 0791
    movs r0,#0x80    @ 080f83ce 8020
    ldr r1,[sp,#0x8]                         @ 080f83d0 0299
    ldrb r1,[r1,#0x12]                       @ 080f83d2 897c
    ands r0,r1    @ 080f83d4 0840
    lsls r0,r0,#0x18    @ 080f83d6 0006
    lsrs r0,r0,#0x18    @ 080f83d8 000e
    rsbs r0,r0,#0    @ 080f83da 4042
    asrs r1,r0,#0x1f    @ 080f83dc c117
    movs r0,#0x80    @ 080f83de 8020
    lsls r0,r0,#0x6    @ 080f83e0 8001
    ands r1,r0    @ 080f83e2 0140
    ldr r3,[sp,#0x8]                         @ 080f83e4 029b
    ldrb r3,[r3,#0x13]                       @ 080f83e6 db7c
    lsls r0,r3,#0x1d    @ 080f83e8 5807
    lsrs r0,r0,#0x1e    @ 080f83ea 800f
    lsls r4,r0,#0xa    @ 080f83ec 8402
    movs r0,#0x4    @ 080f83ee 0420
    ldr r3,[sp,#0xc]                         @ 080f83f0 039b
    ands r0,r3    @ 080f83f2 1840
    cmp r0,#0x0                              @ 080f83f4 0028
    beq LAB_080f8402                         @ 080f83f6 04d0
    movs r0,#0x80    @ 080f83f8 8020
    lsls r0,r0,#0x5    @ 080f83fa 4001
    orrs r0,r4    @ 080f83fc 2043
    orrs r0,r1    @ 080f83fe 0843
    b LAB_080f8406                           @ 080f8400 01e0
LAB_080f8402:
    adds r0,r1,#0x0    @ 080f8402 081c
    orrs r0,r4    @ 080f8404 2043
LAB_080f8406:
    str r0,[sp,#0x20]                        @ 080f8406 0890
    lsls r2,r2,#0xa    @ 080f8408 9202
    ldr r4,[sp,#0x8]                         @ 080f840a 029c
    ldrb r4,[r4,#0x12]                       @ 080f840c a47c
    lsls r1,r4,#0x1c    @ 080f840e 2107
    lsls r0,r2,#0x10    @ 080f8410 1004
    orrs r0,r1    @ 080f8412 0843
    lsrs r0,r0,#0x10    @ 080f8414 000c
    str r0,[sp,#0x24]                        @ 080f8416 0990
    ldr r0, PTR_gPrng_080f84e0               @ 080f8418 3148
    movs r1,#0xde    @ 080f841a de21
    lsls r1,r1,#0x1    @ 080f841c 4900
    adds r0,r0,r1    @ 080f841e 4018
    ldr r0,[r0,#0x0]                         @ 080f8420 0068
    ldr r3, DAT_080f84e4                     @ 080f8422 304b
    adds r4,r0,r3    @ 080f8424 c418
    ldrb r1,[r4,#0x0]                        @ 080f8426 2178
    str r1,[sp,#0x28]                        @ 080f8428 0a91
    lsrs r0,r5,#0x10    @ 080f842a 280c
    str r0,[sp,#0x2c]                        @ 080f842c 0b90
    lsls r0,r5,#0x10    @ 080f842e 2804
    lsrs r0,r0,#0x10    @ 080f8430 000c
    str r0,[sp,#0x30]                        @ 080f8432 0c90
    str r2,[sp,#0x5c]                        @ 080f8434 1792
    cmp r1,#0x20                             @ 080f8436 2029
    bne LAB_080f843c                         @ 080f8438 00d1
    b LAB_080f8a0e                           @ 080f843a e8e2
LAB_080f843c:
    ldr r2,[sp,#0x2c]                        @ 080f843c 0b9a
    cmp r2,#0x0                              @ 080f843e 002a
    bne LAB_080f8444                         @ 080f8440 00d1
    b LAB_080f8a0e                           @ 080f8442 e4e2
LAB_080f8444:
    adds r0,r1,#0x1    @ 080f8444 481c
    strb r0,[r4,#0x0]                        @ 080f8446 2070
    ldr r0,[sp,#0x28]                        @ 080f8448 0a98
    ldr r1,[sp,#0x2c]                        @ 080f844a 0b99
    ldr r2,[sp,#0x30]                        @ 080f844c 0c9a
    bl write_obj_affine_rot_scale            @ 080f844e fdf725fe
    movs r1,#0x0    @ 080f8452 0021
    ldr r3,[sp,#0x2c]                        @ 080f8454 0b9b
    cmp r3,#0xff                             @ 080f8456 ff2b
    bhi LAB_080f845c                         @ 080f8458 00d8
    movs r1,#0x1    @ 080f845a 0121
LAB_080f845c:
    movs r2,#0x0    @ 080f845c 0022
    movs r0,#0x1f    @ 080f845e 1f20
    ldr r4,[sp,#0x30]                        @ 080f8460 0c9c
    ands r0,r4    @ 080f8462 2040
    cmp r0,#0x0                              @ 080f8464 0028
    bne LAB_080f846a                         @ 080f8466 00d1
    movs r2,#0x1    @ 080f8468 0122
LAB_080f846a:
    orrs r1,r2    @ 080f846a 1143
    movs r0,#0x80    @ 080f846c 8020
    lsls r0,r0,#0x1    @ 080f846e 4000
    cmp r1,#0x0                              @ 080f8470 0029
    beq LAB_080f8478                         @ 080f8472 01d0
    movs r0,#0xc0    @ 080f8474 c020
    lsls r0,r0,#0x2    @ 080f8476 8000
LAB_080f8478:
    str r0,[sp,#0x34]                        @ 080f8478 0d90
    movs r0,#0x40    @ 080f847a 4020
    ldr r5,[sp,#0x8]                         @ 080f847c 029d
    ldrb r5,[r5,#0x12]                       @ 080f847e ad7c
    ands r0,r5    @ 080f8480 2840
    cmp r0,#0x0                              @ 080f8482 0028
    beq LAB_080f8488                         @ 080f8484 00d0
    b LAB_080f87ba                           @ 080f8486 98e1
LAB_080f8488:
    ldr r1,[sp,#0x8]                         @ 080f8488 0299
    ldr r0,[r1,#0x0]                         @ 080f848a 0868
    ldr r1,[r0,#0xc]                         @ 080f848c c168
    adds r0,r0,r1    @ 080f848e 4018
    adds r0,#0x4    @ 080f8490 0430
    str r0,[sp,#0x38]                        @ 080f8492 0e90
    ldr r2,[sp,#0x8]                         @ 080f8494 029a
    ldrh r2,[r2,#0x10]                       @ 080f8496 128a
    str r2,[sp,#0x3c]                        @ 080f8498 0f92
    movs r3,#0x0    @ 080f849a 0023
    str r3,[sp,#0x40]                        @ 080f849c 1093
    ldr r4,[sp,#0x8]                         @ 080f849e 029c
    ldr r0,[r4,#0x4]                         @ 080f84a0 6068
    adds r0,#0x4    @ 080f84a2 0430
    .hword 0x4681    @ 080f84a4 8146
    movs r5,#0x0    @ 080f84a6 0025
    str r5,[sp,#0x10]                        @ 080f84a8 0495
    ldr r0,[sp,#0x14]                        @ 080f84aa 0598
    cmp r5,r0                                @ 080f84ac 8542
    blt LAB_080f84b2                         @ 080f84ae 00db
    b LAB_080f87b6                           @ 080f84b0 81e1
LAB_080f84b2:
    .hword 0x4669    @ 080f84b2 6946
    str r1,[sp,#0x48]                        @ 080f84b4 1291
LAB_080f84b6:
    movs r2,#0x0    @ 080f84b6 0022
    .hword 0x4692    @ 080f84b8 9246
    .hword 0x4690    @ 080f84ba 9046
    movs r0,#0xf0    @ 080f84bc f020
    .hword 0x464b    @ 080f84be 4b46
    ldrh r3,[r3,#0x6]                        @ 080f84c0 db88
    ands r0,r3    @ 080f84c2 1840
    cmp r0,#0x60                             @ 080f84c4 6028
    beq LAB_080f8564                         @ 080f84c6 4dd0
    cmp r0,#0x60                             @ 080f84c8 6028
    bgt LAB_080f84f2                         @ 080f84ca 12dc
    cmp r0,#0x20                             @ 080f84cc 2028
    beq LAB_080f855a                         @ 080f84ce 44d0
    cmp r0,#0x20                             @ 080f84d0 2028
    bgt LAB_080f84e8                         @ 080f84d2 09dc
    cmp r0,#0x0                              @ 080f84d4 0028
    beq LAB_080f8518                         @ 080f84d6 1fd0
    cmp r0,#0x10                             @ 080f84d8 1028
    beq LAB_080f8538                         @ 080f84da 2dd0
    b LAB_080f8582                           @ 080f84dc 51e0
    .zero  0x2
PTR_gPrng_080f84e0:
    .word  gPrng                          @ 080f84e0 40000003
DAT_080f84e4:
    .word  0x00000401                     @ 080f84e4 01040000
LAB_080f84e8:
    cmp r0,#0x40                             @ 080f84e8 4028
    beq LAB_080f8520                         @ 080f84ea 19d0
    cmp r0,#0x50                             @ 080f84ec 5028
    beq LAB_080f8542                         @ 080f84ee 28d0
    b LAB_080f8582                           @ 080f84f0 47e0
LAB_080f84f2:
    cmp r0,#0xa0                             @ 080f84f2 a028
    beq LAB_080f856e                         @ 080f84f4 3bd0
    cmp r0,#0xa0                             @ 080f84f6 a028
    bgt LAB_080f8504                         @ 080f84f8 04dc
    cmp r0,#0x80                             @ 080f84fa 8028
    beq LAB_080f8528                         @ 080f84fc 14d0
    cmp r0,#0x90                             @ 080f84fe 9028
    beq LAB_080f854c                         @ 080f8500 24d0
    b LAB_080f8582                           @ 080f8502 3ee0
LAB_080f8504:
    cmp r0,#0xd0                             @ 080f8504 d028
    beq LAB_080f8556                         @ 080f8506 26d0
    cmp r0,#0xd0                             @ 080f8508 d028
    bgt LAB_080f8512                         @ 080f850a 02dc
    cmp r0,#0xc0                             @ 080f850c c028
    beq LAB_080f8530                         @ 080f850e 0fd0
    b LAB_080f8582                           @ 080f8510 37e0
LAB_080f8512:
    cmp r0,#0xe0                             @ 080f8512 e028
    beq LAB_080f8578                         @ 080f8514 30d0
    b LAB_080f8582                           @ 080f8516 34e0
LAB_080f8518:
    movs r4,#0x1    @ 080f8518 0124
    .hword 0x46a2    @ 080f851a a246
    .hword 0x46a0    @ 080f851c a046
    b LAB_080f8590                           @ 080f851e 37e0
LAB_080f8520:
    movs r5,#0x2    @ 080f8520 0225
    .hword 0x46aa    @ 080f8522 aa46
    .hword 0x46a8    @ 080f8524 a846
    b LAB_080f8590                           @ 080f8526 33e0
LAB_080f8528:
    movs r0,#0x4    @ 080f8528 0420
    .hword 0x4682    @ 080f852a 8246
    .hword 0x4680    @ 080f852c 8046
    b LAB_080f8590                           @ 080f852e 2fe0
LAB_080f8530:
    movs r1,#0x8    @ 080f8530 0821
    .hword 0x468a    @ 080f8532 8a46
    .hword 0x4688    @ 080f8534 8846
    b LAB_080f8590                           @ 080f8536 2be0
LAB_080f8538:
    movs r2,#0x2    @ 080f8538 0222
    .hword 0x4692    @ 080f853a 9246
    movs r3,#0x1    @ 080f853c 0123
    .hword 0x4698    @ 080f853e 9846
    b LAB_080f8590                           @ 080f8540 26e0
LAB_080f8542:
    movs r4,#0x4    @ 080f8542 0424
    .hword 0x46a2    @ 080f8544 a246
    movs r5,#0x1    @ 080f8546 0125
    .hword 0x46a8    @ 080f8548 a846
    b LAB_080f8590                           @ 080f854a 21e0
LAB_080f854c:
    movs r0,#0x4    @ 080f854c 0420
    .hword 0x4682    @ 080f854e 8246
    movs r1,#0x2    @ 080f8550 0221
    .hword 0x4688    @ 080f8552 8846
    b LAB_080f8590                           @ 080f8554 1ce0
LAB_080f8556:
    movs r2,#0x8    @ 080f8556 0822
    b LAB_080f8570                           @ 080f8558 0ae0
LAB_080f855a:
    movs r4,#0x1    @ 080f855a 0124
    .hword 0x46a2    @ 080f855c a246
    movs r5,#0x2    @ 080f855e 0225
    .hword 0x46a8    @ 080f8560 a846
    b LAB_080f8590                           @ 080f8562 15e0
LAB_080f8564:
    movs r0,#0x1    @ 080f8564 0120
    .hword 0x4682    @ 080f8566 8246
    movs r1,#0x4    @ 080f8568 0421
    .hword 0x4688    @ 080f856a 8846
    b LAB_080f8590                           @ 080f856c 10e0
LAB_080f856e:
    movs r2,#0x2    @ 080f856e 0222
LAB_080f8570:
    .hword 0x4692    @ 080f8570 9246
    movs r3,#0x4    @ 080f8572 0423
    .hword 0x4698    @ 080f8574 9846
    b LAB_080f8590                           @ 080f8576 0be0
LAB_080f8578:
    movs r4,#0x4    @ 080f8578 0424
    .hword 0x46a2    @ 080f857a a246
    movs r5,#0x8    @ 080f857c 0825
    .hword 0x46a8    @ 080f857e a846
    b LAB_080f8590                           @ 080f8580 06e0
LAB_080f8582:
    ldr r0, render_aob_sprite_with_rot_scale_s_opdobj_c_filename @ 080f8582 2a48
    movs r1,#0xf7    @ 080f8584 f721
    lsls r1,r1,#0x1    @ 080f8586 4900
    ldr r2, DAT_080f8630                     @ 080f8588 294a
    movs r3,#0x1    @ 080f858a 0123
    bl suppress_assert_report                @ 080f858c 01f0a6ff
LAB_080f8590:
    ldr r0,[sp,#0x8]                         @ 080f8590 0298
    ldrb r1,[r0,#0x12]                       @ 080f8592 817c
    movs r0,#0x80    @ 080f8594 8020
    ands r0,r1    @ 080f8596 0840
    cmp r0,#0x0                              @ 080f8598 0028
    beq LAB_080f85a4                         @ 080f859a 03d0
    .hword 0x4652    @ 080f859c 5246
    lsls r0,r2,#0x19    @ 080f859e 5006
    lsrs r0,r0,#0x18    @ 080f85a0 000e
    .hword 0x4682    @ 080f85a2 8246
LAB_080f85a4:
    .hword 0x4644    @ 080f85a4 4446
    .hword 0x4653    @ 080f85a6 5346
    muls r3,r4    @ 080f85a8 6343
    str r3,[sp,#0x44]                        @ 080f85aa 1193
    ldr r5,[sp,#0x40]                        @ 080f85ac 109d
    adds r0,r5,r3    @ 080f85ae e818
    lsls r0,r0,#0x10    @ 080f85b0 0004
    lsrs r0,r0,#0x10    @ 080f85b2 000c
    str r0,[sp,#0x40]                        @ 080f85b4 1090
    ldr r0,[sp,#0x8]                         @ 080f85b6 0298
    ldrb r2,[r0,#0x13]                       @ 080f85b8 c27c
    movs r0,#0x20    @ 080f85ba 2020
    ands r0,r2    @ 080f85bc 1040
    cmp r0,#0x0                              @ 080f85be 0028
    beq LAB_080f85e6                         @ 080f85c0 11d0
    lsls r0,r1,#0x1c    @ 080f85c2 0807
    lsrs r0,r0,#0x1c    @ 080f85c4 000f
    movs r3,#0xf0    @ 080f85c6 f023
    lsls r3,r3,#0x4    @ 080f85c8 1b01
    adds r1,r3,#0x0    @ 080f85ca 191c
    .hword 0x464c    @ 080f85cc 4c46
    ldrh r4,[r4,#0x6]                        @ 080f85ce e488
    ands r1,r4    @ 080f85d0 2140
    lsrs r1,r1,#0x8    @ 080f85d2 090a
    adds r0,r0,r1    @ 080f85d4 4018
    movs r1,#0xf    @ 080f85d6 0f21
    ands r0,r1    @ 080f85d8 0840
    lsls r0,r0,#0xc    @ 080f85da 0003
    ldr r5,[sp,#0x5c]                        @ 080f85dc 179d
    orrs r0,r5    @ 080f85de 2843
    lsls r0,r0,#0x10    @ 080f85e0 0004
    lsrs r0,r0,#0x10    @ 080f85e2 000c
    str r0,[sp,#0x24]                        @ 080f85e4 0990
LAB_080f85e6:
    movs r0,#0x1    @ 080f85e6 0120
    ands r0,r2    @ 080f85e8 1040
    cmp r0,#0x0                              @ 080f85ea 0028
    bne LAB_080f8638                         @ 080f85ec 24d1
    ldr r1,[sp,#0x3c]                        @ 080f85ee 0f99
    lsls r0,r1,#0x5    @ 080f85f0 4801
    ldr r2, DAT_080f8634                     @ 080f85f2 104a
    adds r0,r0,r2    @ 080f85f4 8018
    .hword 0x464b    @ 080f85f6 4b46
    ldrh r3,[r3,#0x0]                        @ 080f85f8 1b88
    lsls r1,r3,#0x5    @ 080f85fa 5901
    ldr r4,[sp,#0x38]                        @ 080f85fc 0e9c
    adds r1,r4,r1    @ 080f85fe 6118
    ldr r5,[sp,#0x44]                        @ 080f8600 119d
    lsls r2,r5,#0x5    @ 080f8602 6a01
    bl copy_bytes_by_halfword                @ 080f8604 fcf74efc
    .hword 0x4650    @ 080f8608 5046
    lsls r0,r0,#0x2    @ 080f860a 8000
    str r0,[sp,#0x64]                        @ 080f860c 1990
    .hword 0x4641    @ 080f860e 4146
    lsls r1,r1,#0x2    @ 080f8610 8900
    str r1,[sp,#0x68]                        @ 080f8612 1a91
    ldr r2,[sp,#0x24]                        @ 080f8614 099a
    adds r3,r2,#0x0    @ 080f8616 131c
    ldr r4,[sp,#0x3c]                        @ 080f8618 0f9c
    orrs r3,r4    @ 080f861a 2343
    str r3,[sp,#0x6c]                        @ 080f861c 1b93
    ldr r5,[sp,#0x10]                        @ 080f861e 049d
    adds r5,#0x1    @ 080f8620 0135
    str r5,[sp,#0x70]                        @ 080f8622 1c95
    .hword 0x4648    @ 080f8624 4846
    adds r0,#0x8    @ 080f8626 0830
    str r0,[sp,#0x60]                        @ 080f8628 1890
    b LAB_080f868c                           @ 080f862a 2fe0
render_aob_sprite_with_rot_scale_s_opdobj_c_filename:
    .word  s_opdobj_c_filename            @ 080f862c b8f4e409  system/s_opdobj.c
DAT_080f8630:
    .word  0x09e4f564                     @ 080f8630 64f5e409
DAT_080f8634:
    .word  0x06010000                     @ 080f8634 00000106
LAB_080f8638:
    .hword 0x4649    @ 080f8638 4946
    ldrh r1,[r1,#0x0]                        @ 080f863a 0988
    lsls r0,r1,#0x5    @ 080f863c 4801
    ldr r2,[sp,#0x38]                        @ 080f863e 0e9a
    adds r7,r2,r0    @ 080f8640 1718
    ldr r3,[sp,#0x3c]                        @ 080f8642 0f9b
    lsls r0,r3,#0x5    @ 080f8644 5801
    ldr r4, DAT_080f86c0                     @ 080f8646 1e4c
    adds r6,r0,r4    @ 080f8648 0619
    .hword 0x4655    @ 080f864a 5546
    lsls r5,r5,#0x2    @ 080f864c ad00
    str r5,[sp,#0x64]                        @ 080f864e 1995
    .hword 0x4640    @ 080f8650 4046
    lsls r0,r0,#0x2    @ 080f8652 8000
    str r0,[sp,#0x68]                        @ 080f8654 1a90
    ldr r1,[sp,#0x24]                        @ 080f8656 0999
    adds r2,r1,#0x0    @ 080f8658 0a1c
    orrs r2,r3    @ 080f865a 1a43
    str r2,[sp,#0x6c]                        @ 080f865c 1b92
    ldr r3,[sp,#0x10]                        @ 080f865e 049b
    adds r3,#0x1    @ 080f8660 0133
    str r3,[sp,#0x70]                        @ 080f8662 1c93
    .hword 0x464c    @ 080f8664 4c46
    adds r4,#0x8    @ 080f8666 0834
    str r4,[sp,#0x60]                        @ 080f8668 1894
    .hword 0x4645    @ 080f866a 4546
    cmp r5,#0x0                              @ 080f866c 002d
    beq LAB_080f868c                         @ 080f866e 0dd0
    .hword 0x4650    @ 080f8670 5046
    lsls r4,r0,#0x5    @ 080f8672 4401
LAB_080f8674:
    adds r0,r6,#0x0    @ 080f8674 301c
    adds r1,r7,#0x0    @ 080f8676 391c
    adds r2,r4,#0x0    @ 080f8678 221c
    bl copy_bytes_by_halfword                @ 080f867a fcf713fc
    adds r7,r7,r4    @ 080f867e 3f19
    movs r1,#0x80    @ 080f8680 8021
    lsls r1,r1,#0x3    @ 080f8682 c900
    adds r6,r6,r1    @ 080f8684 7618
    subs r5,#0x1    @ 080f8686 013d
    cmp r5,#0x0                              @ 080f8688 002d
    bne LAB_080f8674                         @ 080f868a f3d1
LAB_080f868c:
    .hword 0x464a    @ 080f868c 4a46
    movs r3,#0x2    @ 080f868e 0223
    ldrsh r0,[r2,r3]                         @ 080f8690 d05e
    ldr r4,[sp,#0x64]                        @ 080f8692 199c
    adds r0,r0,r4    @ 080f8694 0019
    lsls r0,r0,#0x8    @ 080f8696 0002
    ldr r1,[sp,#0x2c]                        @ 080f8698 0b99
    bl bios_div                              @ 080f869a 15f0affe
    adds r5,r0,#0x0    @ 080f869e 051c
    .hword 0x4649    @ 080f86a0 4946
    movs r2,#0x4    @ 080f86a2 0422
    ldrsh r0,[r1,r2]                         @ 080f86a4 885e
    ldr r3,[sp,#0x68]                        @ 080f86a6 1a9b
    adds r0,r0,r3    @ 080f86a8 c018
    lsls r0,r0,#0x8    @ 080f86aa 0002
    ldr r1,[sp,#0x2c]                        @ 080f86ac 0b99
    bl bios_div                              @ 080f86ae 15f0a5fe
    adds r4,r0,#0x0    @ 080f86b2 041c
    ldr r0,[sp,#0x30]                        @ 080f86b4 0c98
    cmp r0,#0x0                              @ 080f86b6 0028
    bne LAB_080f86c4                         @ 080f86b8 04d1
    adds r3,r5,#0x0    @ 080f86ba 2b1c
    adds r1,r4,#0x0    @ 080f86bc 211c
    b LAB_080f86f2                           @ 080f86be 18e0
DAT_080f86c0:
    .word  0x06010000                     @ 080f86c0 00000106
LAB_080f86c4:
    ldr r0,[sp,#0x30]                        @ 080f86c4 0c98
    adds r0,#0x20    @ 080f86c6 2030
    movs r1,#0x7f    @ 080f86c8 7f21
    ands r0,r1    @ 080f86ca 0840
    lsls r0,r0,#0x1    @ 080f86cc 4000
    ldr r2, DAT_080f8720                     @ 080f86ce 144a
    adds r0,r0,r2    @ 080f86d0 8018
    ldrh r2,[r0,#0x0]                        @ 080f86d2 0288
    adds r3,r5,#0x0    @ 080f86d4 2b1c
    muls r3,r2    @ 080f86d6 5343
    ldr r0,[sp,#0x30]                        @ 080f86d8 0c98
    ands r0,r1    @ 080f86da 0840
    lsls r0,r0,#0x1    @ 080f86dc 4000
    ldr r1, DAT_080f8720                     @ 080f86de 1049
    adds r0,r0,r1    @ 080f86e0 4018
    ldrh r1,[r0,#0x0]                        @ 080f86e2 0188
    adds r0,r4,#0x0    @ 080f86e4 201c
    muls r0,r1    @ 080f86e6 4843
    subs r3,r3,r0    @ 080f86e8 1b1a
    muls r1,r5    @ 080f86ea 6943
    adds r0,r4,#0x0    @ 080f86ec 201c
    muls r0,r2    @ 080f86ee 5043
    subs r1,r1,r0    @ 080f86f0 091a
LAB_080f86f2:
    movs r0,#0x1    @ 080f86f2 0120
    ldr r2,[sp,#0xc]                         @ 080f86f4 039a
    ands r0,r2    @ 080f86f6 1040
    cmp r0,#0x0                              @ 080f86f8 0028
    beq LAB_080f86fe                         @ 080f86fa 00d0
    rsbs r3,r3,#0    @ 080f86fc 5b42
LAB_080f86fe:
    movs r0,#0x2    @ 080f86fe 0220
    ldr r4,[sp,#0xc]                         @ 080f8700 039c
    ands r0,r4    @ 080f8702 2040
    cmp r0,#0x0                              @ 080f8704 0028
    beq LAB_080f870a                         @ 080f8706 00d0
    rsbs r1,r1,#0    @ 080f8708 4942
LAB_080f870a:
    movs r0,#0xc0    @ 080f870a c020
    lsls r0,r0,#0x2    @ 080f870c 8000
    ldr r5,[sp,#0x34]                        @ 080f870e 0d9d
    cmp r5,r0                                @ 080f8710 8542
    bne LAB_080f8724                         @ 080f8712 07d1
    .hword 0x4652    @ 080f8714 5246
    lsls r0,r2,#0x3    @ 080f8716 d000
    subs r3,r3,r0    @ 080f8718 1b1a
    .hword 0x4644    @ 080f871a 4446
    lsls r0,r4,#0x3    @ 080f871c e000
    b LAB_080f872a                           @ 080f871e 04e0
DAT_080f8720:
    .word  rom_sin_table_q8               @ 080f8720 f0f8e509
LAB_080f8724:
    ldr r5,[sp,#0x64]                        @ 080f8724 199d
    subs r3,r3,r5    @ 080f8726 5b1b
    ldr r0,[sp,#0x68]                        @ 080f8728 1a98
LAB_080f872a:
    subs r1,r1,r0    @ 080f872a 091a
    movs r0,#0x30    @ 080f872c 3020
    .hword 0x464a    @ 080f872e 4a46
    ldrh r2,[r2,#0x6]                        @ 080f8730 d288
    ands r0,r2    @ 080f8732 1040
    lsls r0,r0,#0xa    @ 080f8734 8002
    ldr r4,[sp,#0x20]                        @ 080f8736 089c
    orrs r0,r4    @ 080f8738 2043
    ldr r5,[sp,#0x34]                        @ 080f873a 0d9d
    orrs r0,r5    @ 080f873c 2843
    ldr r2,[sp,#0x1c]                        @ 080f873e 079a
    adds r1,r1,r2    @ 080f8740 8918
    movs r2,#0xff    @ 080f8742 ff22
    ands r1,r2    @ 080f8744 1140
    orrs r0,r1    @ 080f8746 0843
    ldr r4,[sp,#0x48]                        @ 080f8748 129c
    strh r0,[r4,#0x0]                        @ 080f874a 2080
    .hword 0x464d    @ 080f874c 4d46
    ldrh r0,[r5,#0x6]                        @ 080f874e e888
    movs r2,#0xc0    @ 080f8750 c022
    ands r2,r0    @ 080f8752 0240
    lsls r2,r2,#0x8    @ 080f8754 1202
    movs r1,#0x3    @ 080f8756 0321
    ands r1,r0    @ 080f8758 0140
    movs r0,#0x1f    @ 080f875a 1f20
    ldr r4,[sp,#0x28]                        @ 080f875c 0a9c
    ands r0,r4    @ 080f875e 2040
    eors r1,r0    @ 080f8760 4140
    lsls r1,r1,#0x9    @ 080f8762 4902
    orrs r2,r1    @ 080f8764 0a43
    ldr r5,[sp,#0x18]                        @ 080f8766 069d
    adds r0,r3,r5    @ 080f8768 5819
    ldr r3, DAT_080f8798                     @ 080f876a 0b4b
    adds r1,r3,#0x0    @ 080f876c 191c
    ands r0,r1    @ 080f876e 0840
    orrs r2,r0    @ 080f8770 0243
    ldr r4,[sp,#0x48]                        @ 080f8772 129c
    strh r2,[r4,#0x2]                        @ 080f8774 6280
    add r5,sp,#0x6c                          @ 080f8776 1bad
    ldrh r5,[r5,#0x0]                        @ 080f8778 2d88
    strh r5,[r4,#0x4]                        @ 080f877a a580
    .hword 0x4668    @ 080f877c 6846
    bl push_oam_entry_to_aob_slot            @ 080f877e fef7a1fc
    movs r0,#0x1    @ 080f8782 0120
    ldr r1,[sp,#0x8]                         @ 080f8784 0299
    ldrb r1,[r1,#0x13]                       @ 080f8786 c97c
    ands r0,r1    @ 080f8788 0840
    cmp r0,#0x0                              @ 080f878a 0028
    bne LAB_080f879c                         @ 080f878c 06d1
    ldr r2,[sp,#0x3c]                        @ 080f878e 0f9a
    ldr r3,[sp,#0x44]                        @ 080f8790 119b
    adds r0,r2,r3    @ 080f8792 d018
    b LAB_080f87a0                           @ 080f8794 04e0
    .zero  0x2
DAT_080f8798:
    .word  0x000001ff                     @ 080f8798 ff010000
LAB_080f879c:
    ldr r0,[sp,#0x3c]                        @ 080f879c 0f98
    add r0,r10                               @ 080f879e 5044
LAB_080f87a0:
    lsls r0,r0,#0x10    @ 080f87a0 0004
    lsrs r0,r0,#0x10    @ 080f87a2 000c
    str r0,[sp,#0x3c]                        @ 080f87a4 0f90
    ldr r4,[sp,#0x70]                        @ 080f87a6 1c9c
    str r4,[sp,#0x10]                        @ 080f87a8 0494
    ldr r5,[sp,#0x60]                        @ 080f87aa 189d
    .hword 0x46a9    @ 080f87ac a946
    ldr r0,[sp,#0x14]                        @ 080f87ae 0598
    cmp r4,r0                                @ 080f87b0 8442
    bge LAB_080f87b6                         @ 080f87b2 00da
    b LAB_080f84b6                           @ 080f87b4 7fe6
LAB_080f87b6:
    ldr r0,[sp,#0x40]                        @ 080f87b6 1098
    b LAB_080f8a10                           @ 080f87b8 2ae1
LAB_080f87ba:
    ldr r2,[sp,#0x8]                         @ 080f87ba 029a
    ldr r1,[r2,#0x4]                         @ 080f87bc 5168
    ldr r3,[sp,#0x14]                        @ 080f87be 059b
    lsls r0,r3,#0x3    @ 080f87c0 d800
    adds r0,r0,r1    @ 080f87c2 4018
    subs r0,#0x4    @ 080f87c4 0438
    .hword 0x4681    @ 080f87c6 8146
    cmp r3,#0x0                              @ 080f87c8 002b
    bne LAB_080f87ce                         @ 080f87ca 00d1
    b LAB_080f8a0e                           @ 080f87cc 1fe1
LAB_080f87ce:
    .hword 0x466c    @ 080f87ce 6c46
    str r4,[sp,#0x58]                        @ 080f87d0 1694
    str r3,[sp,#0x10]                        @ 080f87d2 0493
LAB_080f87d4:
    .hword 0x464d    @ 080f87d4 4d46
    ldrb r5,[r5,#0x0]                        @ 080f87d6 2d78
    str r5,[sp,#0x4c]                        @ 080f87d8 1395
    .hword 0x4649    @ 080f87da 4946
    ldrh r1,[r1,#0x0]                        @ 080f87dc 0988
    lsrs r0,r1,#0x8    @ 080f87de 080a
    lsls r0,r0,#0x5    @ 080f87e0 4001
    adds r0,r5,r0    @ 080f87e2 2818
    ldr r2,[sp,#0x8]                         @ 080f87e4 029a
    ldrh r2,[r2,#0x10]                       @ 080f87e6 128a
    adds r0,r2,r0    @ 080f87e8 1018
    lsls r0,r0,#0x10    @ 080f87ea 0004
    lsrs r0,r0,#0x10    @ 080f87ec 000c
    .hword 0x4682    @ 080f87ee 8246
    movs r0,#0xf0    @ 080f87f0 f020
    .hword 0x464b    @ 080f87f2 4b46
    ldrh r3,[r3,#0x6]                        @ 080f87f4 db88
    ands r0,r3    @ 080f87f6 1840
    cmp r0,#0x60                             @ 080f87f8 6028
    beq LAB_080f8896                         @ 080f87fa 4cd0
    cmp r0,#0x60                             @ 080f87fc 6028
    bgt LAB_080f881c                         @ 080f87fe 0ddc
    cmp r0,#0x20                             @ 080f8800 2028
    beq LAB_080f888c                         @ 080f8802 43d0
    cmp r0,#0x20                             @ 080f8804 2028
    bgt LAB_080f8812                         @ 080f8806 04dc
    cmp r0,#0x0                              @ 080f8808 0028
    beq LAB_080f8842                         @ 080f880a 1ad0
    cmp r0,#0x10                             @ 080f880c 1028
    beq LAB_080f886a                         @ 080f880e 2cd0
    b LAB_080f88b4                           @ 080f8810 50e0
LAB_080f8812:
    cmp r0,#0x40                             @ 080f8812 4028
    beq LAB_080f884c                         @ 080f8814 1ad0
    cmp r0,#0x50                             @ 080f8816 5028
    beq LAB_080f8874                         @ 080f8818 2cd0
    b LAB_080f88b4                           @ 080f881a 4be0
LAB_080f881c:
    cmp r0,#0xa0                             @ 080f881c a028
    beq LAB_080f88a0                         @ 080f881e 3fd0
    cmp r0,#0xa0                             @ 080f8820 a028
    bgt LAB_080f882e                         @ 080f8822 04dc
    cmp r0,#0x80                             @ 080f8824 8028
    beq LAB_080f8856                         @ 080f8826 16d0
    cmp r0,#0x90                             @ 080f8828 9028
    beq LAB_080f887e                         @ 080f882a 28d0
    b LAB_080f88b4                           @ 080f882c 42e0
LAB_080f882e:
    cmp r0,#0xd0                             @ 080f882e d028
    beq LAB_080f8888                         @ 080f8830 2ad0
    cmp r0,#0xd0                             @ 080f8832 d028
    bgt LAB_080f883c                         @ 080f8834 02dc
    cmp r0,#0xc0                             @ 080f8836 c028
    beq LAB_080f8860                         @ 080f8838 12d0
    b LAB_080f88b4                           @ 080f883a 3be0
LAB_080f883c:
    cmp r0,#0xe0                             @ 080f883c e028
    beq LAB_080f88aa                         @ 080f883e 34d0
    b LAB_080f88b4                           @ 080f8840 38e0
LAB_080f8842:
    movs r4,#0x1    @ 080f8842 0124
    str r4,[sp,#0x50]                        @ 080f8844 1494
    movs r5,#0x1    @ 080f8846 0125
    str r5,[sp,#0x54]                        @ 080f8848 1595
    b LAB_080f88c0                           @ 080f884a 39e0
LAB_080f884c:
    movs r0,#0x2    @ 080f884c 0220
    str r0,[sp,#0x50]                        @ 080f884e 1490
    movs r1,#0x2    @ 080f8850 0221
    str r1,[sp,#0x54]                        @ 080f8852 1591
    b LAB_080f88c0                           @ 080f8854 34e0
LAB_080f8856:
    movs r2,#0x4    @ 080f8856 0422
    str r2,[sp,#0x50]                        @ 080f8858 1492
    movs r3,#0x4    @ 080f885a 0423
    str r3,[sp,#0x54]                        @ 080f885c 1593
    b LAB_080f88c0                           @ 080f885e 2fe0
LAB_080f8860:
    movs r4,#0x8    @ 080f8860 0824
    str r4,[sp,#0x50]                        @ 080f8862 1494
    movs r5,#0x8    @ 080f8864 0825
    str r5,[sp,#0x54]                        @ 080f8866 1595
    b LAB_080f88c0                           @ 080f8868 2ae0
LAB_080f886a:
    movs r0,#0x2    @ 080f886a 0220
    str r0,[sp,#0x50]                        @ 080f886c 1490
    movs r1,#0x1    @ 080f886e 0121
    str r1,[sp,#0x54]                        @ 080f8870 1591
    b LAB_080f88c0                           @ 080f8872 25e0
LAB_080f8874:
    movs r2,#0x4    @ 080f8874 0422
    str r2,[sp,#0x50]                        @ 080f8876 1492
    movs r3,#0x1    @ 080f8878 0123
    str r3,[sp,#0x54]                        @ 080f887a 1593
    b LAB_080f88c0                           @ 080f887c 20e0
LAB_080f887e:
    movs r4,#0x4    @ 080f887e 0424
    str r4,[sp,#0x50]                        @ 080f8880 1494
    movs r5,#0x2    @ 080f8882 0225
    str r5,[sp,#0x54]                        @ 080f8884 1595
    b LAB_080f88c0                           @ 080f8886 1be0
LAB_080f8888:
    movs r0,#0x8    @ 080f8888 0820
    b LAB_080f88a2                           @ 080f888a 0ae0
LAB_080f888c:
    movs r2,#0x1    @ 080f888c 0122
    str r2,[sp,#0x50]                        @ 080f888e 1492
    movs r3,#0x2    @ 080f8890 0223
    str r3,[sp,#0x54]                        @ 080f8892 1593
    b LAB_080f88c0                           @ 080f8894 14e0
LAB_080f8896:
    movs r4,#0x1    @ 080f8896 0124
    str r4,[sp,#0x50]                        @ 080f8898 1494
    movs r5,#0x4    @ 080f889a 0425
    str r5,[sp,#0x54]                        @ 080f889c 1595
    b LAB_080f88c0                           @ 080f889e 0fe0
LAB_080f88a0:
    movs r0,#0x2    @ 080f88a0 0220
LAB_080f88a2:
    str r0,[sp,#0x50]                        @ 080f88a2 1490
    movs r1,#0x4    @ 080f88a4 0421
    str r1,[sp,#0x54]                        @ 080f88a6 1591
    b LAB_080f88c0                           @ 080f88a8 0ae0
LAB_080f88aa:
    movs r2,#0x4    @ 080f88aa 0422
    str r2,[sp,#0x50]                        @ 080f88ac 1492
    movs r3,#0x8    @ 080f88ae 0823
    str r3,[sp,#0x54]                        @ 080f88b0 1593
    b LAB_080f88c0                           @ 080f88b2 05e0
LAB_080f88b4:
    ldr r0, render_aob_sprite_with_rot_scale_s_opdobj_c_filename_8f8 @ 080f88b4 1048
    ldr r1, DAT_080f88fc                     @ 080f88b6 1149
    ldr r2, DAT_080f8900                     @ 080f88b8 114a
    movs r3,#0x1    @ 080f88ba 0123
    bl suppress_assert_report                @ 080f88bc 01f00efe
LAB_080f88c0:
    .hword 0x464c    @ 080f88c0 4c46
    movs r5,#0x2    @ 080f88c2 0225
    ldrsh r0,[r4,r5]                         @ 080f88c4 605f
    ldr r1,[sp,#0x50]                        @ 080f88c6 1499
    lsls r5,r1,#0x2    @ 080f88c8 8d00
    adds r0,r0,r5    @ 080f88ca 4019
    lsls r0,r0,#0x8    @ 080f88cc 0002
    ldr r1,[sp,#0x2c]                        @ 080f88ce 0b99
    bl bios_div                              @ 080f88d0 15f094fd
    adds r7,r0,#0x0    @ 080f88d4 071c
    movs r2,#0x4    @ 080f88d6 0422
    ldrsh r0,[r4,r2]                         @ 080f88d8 a05e
    ldr r3,[sp,#0x54]                        @ 080f88da 159b
    lsls r4,r3,#0x2    @ 080f88dc 9c00
    adds r0,r0,r4    @ 080f88de 0019
    lsls r0,r0,#0x8    @ 080f88e0 0002
    ldr r1,[sp,#0x2c]                        @ 080f88e2 0b99
    bl bios_div                              @ 080f88e4 15f08afd
    adds r6,r0,#0x0    @ 080f88e8 061c
    .hword 0x46a0    @ 080f88ea a046
    ldr r4,[sp,#0x30]                        @ 080f88ec 0c9c
    cmp r4,#0x0                              @ 080f88ee 002c
    bne LAB_080f8904                         @ 080f88f0 08d1
    adds r4,r7,#0x0    @ 080f88f2 3c1c
    adds r3,r6,#0x0    @ 080f88f4 331c
    b LAB_080f8932                           @ 080f88f6 1ce0
render_aob_sprite_with_rot_scale_s_opdobj_c_filename_8f8:
    .word  s_opdobj_c_filename            @ 080f88f8 b8f4e409  system/s_opdobj.c
DAT_080f88fc:
    .word  0x00000263                     @ 080f88fc 63020000
DAT_080f8900:
    .word  0x09e4f564                     @ 080f8900 64f5e409
LAB_080f8904:
    ldr r0,[sp,#0x30]                        @ 080f8904 0c98
    adds r0,#0x20    @ 080f8906 2030
    movs r1,#0x7f    @ 080f8908 7f21
    ands r0,r1    @ 080f890a 0840
    lsls r0,r0,#0x1    @ 080f890c 4000
    ldr r2, DAT_080f8960                     @ 080f890e 144a
    adds r0,r0,r2    @ 080f8910 8018
    ldrh r2,[r0,#0x0]                        @ 080f8912 0288
    adds r3,r7,#0x0    @ 080f8914 3b1c
    muls r3,r2    @ 080f8916 5343
    ldr r0,[sp,#0x30]                        @ 080f8918 0c98
    ands r0,r1    @ 080f891a 0840
    lsls r0,r0,#0x1    @ 080f891c 4000
    ldr r4, DAT_080f8960                     @ 080f891e 104c
    adds r0,r0,r4    @ 080f8920 0019
    ldrh r1,[r0,#0x0]                        @ 080f8922 0188
    adds r0,r6,#0x0    @ 080f8924 301c
    muls r0,r1    @ 080f8926 4843
    subs r4,r3,r0    @ 080f8928 1c1a
    muls r1,r7    @ 080f892a 7943
    adds r0,r6,#0x0    @ 080f892c 301c
    muls r0,r2    @ 080f892e 5043
    subs r3,r1,r0    @ 080f8930 0b1a
LAB_080f8932:
    movs r0,#0x1    @ 080f8932 0120
    ldr r1,[sp,#0xc]                         @ 080f8934 0399
    ands r0,r1    @ 080f8936 0840
    cmp r0,#0x0                              @ 080f8938 0028
    beq LAB_080f893e                         @ 080f893a 00d0
    rsbs r4,r4,#0    @ 080f893c 6442
LAB_080f893e:
    movs r0,#0x2    @ 080f893e 0220
    ldr r2,[sp,#0xc]                         @ 080f8940 039a
    ands r0,r2    @ 080f8942 1040
    cmp r0,#0x0                              @ 080f8944 0028
    beq LAB_080f894a                         @ 080f8946 00d0
    rsbs r3,r3,#0    @ 080f8948 5b42
LAB_080f894a:
    movs r0,#0xc0    @ 080f894a c020
    lsls r0,r0,#0x2    @ 080f894c 8000
    ldr r1,[sp,#0x34]                        @ 080f894e 0d99
    cmp r1,r0                                @ 080f8950 8142
    bne LAB_080f8964                         @ 080f8952 07d1
    ldr r2,[sp,#0x50]                        @ 080f8954 149a
    lsls r0,r2,#0x3    @ 080f8956 d000
    subs r4,r4,r0    @ 080f8958 241a
    ldr r5,[sp,#0x54]                        @ 080f895a 159d
    lsls r0,r5,#0x3    @ 080f895c e800
    b LAB_080f8968                           @ 080f895e 03e0
DAT_080f8960:
    .word  rom_sin_table_q8               @ 080f8960 f0f8e509
LAB_080f8964:
    subs r4,r4,r5    @ 080f8964 641b
    .hword 0x4640    @ 080f8966 4046
LAB_080f8968:
    subs r3,r3,r0    @ 080f8968 1b1a
    ldr r2,[sp,#0x8]                         @ 080f896a 029a
    ldrb r1,[r2,#0x12]                       @ 080f896c 917c
    movs r0,#0x80    @ 080f896e 8020
    ands r0,r1    @ 080f8970 0840
    cmp r0,#0x0                              @ 080f8972 0028
    beq LAB_080f8980                         @ 080f8974 04d0
    ldr r0,[sp,#0x4c]                        @ 080f8976 1398
    add r0,r10                               @ 080f8978 5044
    lsls r0,r0,#0x10    @ 080f897a 0004
    lsrs r0,r0,#0x10    @ 080f897c 000c
    .hword 0x4682    @ 080f897e 8246
LAB_080f8980:
    movs r0,#0x20    @ 080f8980 2020
    ldr r5,[sp,#0x8]                         @ 080f8982 029d
    ldrb r5,[r5,#0x13]                       @ 080f8984 ed7c
    ands r0,r5    @ 080f8986 2840
    .hword 0x464d    @ 080f8988 4d46
    ldrh r2,[r5,#0x6]                        @ 080f898a ea88
    cmp r0,#0x0                              @ 080f898c 0028
    beq LAB_080f89b0                         @ 080f898e 0fd0
    lsls r1,r1,#0x1c    @ 080f8990 0907
    lsrs r1,r1,#0x1c    @ 080f8992 090f
    movs r5,#0xf0    @ 080f8994 f025
    lsls r5,r5,#0x4    @ 080f8996 2d01
    adds r0,r5,#0x0    @ 080f8998 281c
    ands r0,r2    @ 080f899a 1040
    lsrs r0,r0,#0x8    @ 080f899c 000a
    adds r1,r1,r0    @ 080f899e 0918
    movs r0,#0xf    @ 080f89a0 0f20
    ands r1,r0    @ 080f89a2 0140
    lsls r1,r1,#0xc    @ 080f89a4 0903
    ldr r0,[sp,#0x5c]                        @ 080f89a6 1798
    orrs r1,r0    @ 080f89a8 0143
    lsls r1,r1,#0x10    @ 080f89aa 0904
    lsrs r1,r1,#0x10    @ 080f89ac 090c
    str r1,[sp,#0x24]                        @ 080f89ae 0991
LAB_080f89b0:
    movs r0,#0x30    @ 080f89b0 3020
    ands r0,r2    @ 080f89b2 1040
    lsls r0,r0,#0xa    @ 080f89b4 8002
    ldr r1,[sp,#0x20]                        @ 080f89b6 0899
    orrs r0,r1    @ 080f89b8 0843
    ldr r2,[sp,#0x1c]                        @ 080f89ba 079a
    adds r1,r3,r2    @ 080f89bc 9918
    movs r2,#0xff    @ 080f89be ff22
    ands r1,r2    @ 080f89c0 1140
    orrs r0,r1    @ 080f89c2 0843
    ldr r3,[sp,#0x58]                        @ 080f89c4 169b
    strh r0,[r3,#0x0]                        @ 080f89c6 1880
    .hword 0x464d    @ 080f89c8 4d46
    ldrh r3,[r5,#0x6]                        @ 080f89ca eb88
    movs r2,#0xc0    @ 080f89cc c022
    ands r2,r3    @ 080f89ce 1a40
    lsls r2,r2,#0x8    @ 080f89d0 1202
    movs r1,#0x3    @ 080f89d2 0321
    ldr r0,[sp,#0xc]                         @ 080f89d4 0398
    eors r0,r3    @ 080f89d6 5840
    ands r0,r1    @ 080f89d8 0840
    lsls r0,r0,#0xc    @ 080f89da 0003
    orrs r2,r0    @ 080f89dc 0243
    ldr r1,[sp,#0x18]                        @ 080f89de 0699
    adds r0,r4,r1    @ 080f89e0 6018
    ldr r3, DAT_080f8a20                     @ 080f89e2 0f4b
    adds r1,r3,#0x0    @ 080f89e4 191c
    ands r0,r1    @ 080f89e6 0840
    orrs r2,r0    @ 080f89e8 0243
    ldr r4,[sp,#0x58]                        @ 080f89ea 169c
    strh r2,[r4,#0x2]                        @ 080f89ec 6280
    ldr r5,[sp,#0x24]                        @ 080f89ee 099d
    .hword 0x4650    @ 080f89f0 5046
    orrs r5,r0    @ 080f89f2 0543
    strh r5,[r4,#0x4]                        @ 080f89f4 a580
    .hword 0x4668    @ 080f89f6 6846
    bl push_oam_entry_to_aob_slot            @ 080f89f8 fef764fb
    ldr r1,[sp,#0x10]                        @ 080f89fc 0499
    subs r1,#0x1    @ 080f89fe 0139
    str r1,[sp,#0x10]                        @ 080f8a00 0491
    movs r2,#0x8    @ 080f8a02 0822
    rsbs r2,r2,#0    @ 080f8a04 5242
    add r9,r2                                @ 080f8a06 9144
    cmp r1,#0x0                              @ 080f8a08 0029
    beq LAB_080f8a0e                         @ 080f8a0a 00d0
    b LAB_080f87d4                           @ 080f8a0c e2e6
LAB_080f8a0e:
    movs r0,#0x0    @ 080f8a0e 0020
LAB_080f8a10:
    add sp,#0x74                             @ 080f8a10 1db0
    pop {r3,r4,r5}                           @ 080f8a12 38bc
    .hword 0x4698    @ 080f8a14 9846
    .hword 0x46a1    @ 080f8a16 a146
    .hword 0x46aa    @ 080f8a18 aa46
    pop {r4,r5,r6,r7}                        @ 080f8a1a f0bc
    pop {r1}                                 @ 080f8a1c 02bc
    bx r1                                    @ 080f8a1e 0847
DAT_080f8a20:
    .word  0x000001ff                     @ 080f8a20 ff010000

@ Renders an AOB sprite in diagonal-scale (no rotation) mode to OAM shadow buffer. Source: system/s_opdobj.c (same as render_aob_sprite_with_rot_scale, DAT_080f8c10). Symmetric with render_aob_sprite_with_rot_scale (0x080f83a4): differences are (1) stack frame reduced to 0x50 (no 5th stack param); (2) no write_obj_affine_rot_scale call; (3) uses write_obj_affine_scale_diagonal (0x080f6074) path. 15 shape case branches identical. Returns r0=0 (movs r0,#0; pop{r1};bx r1, Sub-case E).
@ 
@ Constants:
@ - OBJ_VRAM_BASE = 0x06010000 (DAT_080f8c1c)
@ - SLOT_OFFSET = 0x1bc (0xde*2)
@ - SKIP_SENTINEL = 0x20 (sub_type 0x20 -> skip)
@ - X_MASK = 0x1ff (DAT_080f8ef0)
@ - ASSERT_FILE = system/s_opdobj.c (DAT_080f8c10=0x09e4f4b8)
render_aob_sprite_with_scale_diag:
    push {r4,r5,r6,r7,lr}                    @ 080f8a24 f0b5
    .hword 0x4657    @ 080f8a26 5746
    .hword 0x464e    @ 080f8a28 4e46
    .hword 0x4645    @ 080f8a2a 4546
    push {r5,r6,r7}                          @ 080f8a2c e0b4
    sub sp,#0x50                             @ 080f8a2e 94b0
    str r0,[sp,#0x8]                         @ 080f8a30 0290
    lsls r2,r2,#0x18    @ 080f8a32 1206
    lsrs r2,r2,#0x18    @ 080f8a34 120e
    str r2,[sp,#0xc]                         @ 080f8a36 0392
    lsls r3,r3,#0x18    @ 080f8a38 1b06
    lsrs r3,r3,#0x18    @ 080f8a3a 1b0e
    ldr r0,[r0,#0x4]                         @ 080f8a3c 4068
    ldrb r0,[r0,#0x0]                        @ 080f8a3e 0078
    str r0,[sp,#0x14]                        @ 080f8a40 0590
    lsls r0,r1,#0x10    @ 080f8a42 0804
    lsrs r0,r0,#0x10    @ 080f8a44 000c
    str r0,[sp,#0x18]                        @ 080f8a46 0690
    lsrs r1,r1,#0x10    @ 080f8a48 090c
    str r1,[sp,#0x1c]                        @ 080f8a4a 0791
    ldr r1,[sp,#0x8]                         @ 080f8a4c 0299
    ldrb r1,[r1,#0x13]                       @ 080f8a4e c97c
    lsls r0,r1,#0x1d    @ 080f8a50 4807
    lsrs r1,r0,#0x1e    @ 080f8a52 810f
    lsls r2,r1,#0xa    @ 080f8a54 8a02
    movs r0,#0x80    @ 080f8a56 8020
    ldr r5,[sp,#0x8]                         @ 080f8a58 029d
    ldrb r5,[r5,#0x12]                       @ 080f8a5a ad7c
    ands r0,r5    @ 080f8a5c 2840
    cmp r0,#0x0                              @ 080f8a5e 0028
    beq LAB_080f8a6a                         @ 080f8a60 03d0
    movs r0,#0x80    @ 080f8a62 8020
    lsls r0,r0,#0x6    @ 080f8a64 8001
    orrs r0,r2    @ 080f8a66 1043
    b LAB_080f8a6c                           @ 080f8a68 00e0
LAB_080f8a6a:
    lsls r0,r1,#0xa    @ 080f8a6a 8802
LAB_080f8a6c:
    str r0,[sp,#0x20]                        @ 080f8a6c 0890
    lsls r3,r3,#0xa    @ 080f8a6e 9b02
    ldr r7,[sp,#0x8]                         @ 080f8a70 029f
    ldrb r2,[r7,#0x12]                       @ 080f8a72 ba7c
    lsls r1,r2,#0x1c    @ 080f8a74 1107
    lsls r0,r3,#0x10    @ 080f8a76 1804
    orrs r0,r1    @ 080f8a78 0843
    lsrs r0,r0,#0x10    @ 080f8a7a 000c
    str r0,[sp,#0x24]                        @ 080f8a7c 0990
    movs r0,#0x40    @ 080f8a7e 4020
    ands r0,r2    @ 080f8a80 1040
    str r3,[sp,#0x48]                        @ 080f8a82 1293
    cmp r0,#0x0                              @ 080f8a84 0028
    beq LAB_080f8a8a                         @ 080f8a86 00d0
    b LAB_080f8d22                           @ 080f8a88 4be1
LAB_080f8a8a:
    ldr r0,[r7,#0x0]                         @ 080f8a8a 3868
    ldr r1,[r0,#0xc]                         @ 080f8a8c c168
    adds r0,r0,r1    @ 080f8a8e 4018
    adds r0,#0x4    @ 080f8a90 0430
    str r0,[sp,#0x28]                        @ 080f8a92 0a90
    ldrh r0,[r7,#0x10]                       @ 080f8a94 388a
    str r0,[sp,#0x2c]                        @ 080f8a96 0b90
    movs r1,#0x0    @ 080f8a98 0021
    str r1,[sp,#0x30]                        @ 080f8a9a 0c91
    ldr r1,[r7,#0x4]                         @ 080f8a9c 7968
    ldr r2,[sp,#0x14]                        @ 080f8a9e 059a
    lsls r0,r2,#0x3    @ 080f8aa0 d000
    adds r0,r0,r1    @ 080f8aa2 4018
    subs r0,#0x4    @ 080f8aa4 0438
    .hword 0x4681    @ 080f8aa6 8146
    movs r3,#0x0    @ 080f8aa8 0023
    str r3,[sp,#0x10]                        @ 080f8aaa 0493
    cmp r3,r2                                @ 080f8aac 9342
    blt LAB_080f8ab2                         @ 080f8aae 00db
    b LAB_080f8d1e                           @ 080f8ab0 35e1
LAB_080f8ab2:
    .hword 0x466c    @ 080f8ab2 6c46
    str r4,[sp,#0x3c]                        @ 080f8ab4 0f94
LAB_080f8ab6:
    movs r0,#0xf0    @ 080f8ab6 f020
    .hword 0x464d    @ 080f8ab8 4d46
    ldrh r5,[r5,#0x6]                        @ 080f8aba ed88
    ands r0,r5    @ 080f8abc 2840
    cmp r0,#0x60                             @ 080f8abe 6028
    beq LAB_080f8b56                         @ 080f8ac0 49d0
    cmp r0,#0x60                             @ 080f8ac2 6028
    bgt LAB_080f8ae2                         @ 080f8ac4 0ddc
    cmp r0,#0x20                             @ 080f8ac6 2028
    beq LAB_080f8b4c                         @ 080f8ac8 40d0
    cmp r0,#0x20                             @ 080f8aca 2028
    bgt LAB_080f8ad8                         @ 080f8acc 04dc
    cmp r0,#0x0                              @ 080f8ace 0028
    beq LAB_080f8b08                         @ 080f8ad0 1ad0
    cmp r0,#0x10                             @ 080f8ad2 1028
    beq LAB_080f8b24                         @ 080f8ad4 26d0
    b LAB_080f8b74                           @ 080f8ad6 4de0
LAB_080f8ad8:
    cmp r0,#0x40                             @ 080f8ad8 4028
    beq LAB_080f8b12                         @ 080f8ada 1ad0
    cmp r0,#0x50                             @ 080f8adc 5028
    beq LAB_080f8b2e                         @ 080f8ade 26d0
    b LAB_080f8b74                           @ 080f8ae0 48e0
LAB_080f8ae2:
    cmp r0,#0xa0                             @ 080f8ae2 a028
    beq LAB_080f8b60                         @ 080f8ae4 3cd0
    cmp r0,#0xa0                             @ 080f8ae6 a028
    bgt LAB_080f8af4                         @ 080f8ae8 04dc
    cmp r0,#0x80                             @ 080f8aea 8028
    beq LAB_080f8b16                         @ 080f8aec 13d0
    cmp r0,#0x90                             @ 080f8aee 9028
    beq LAB_080f8b38                         @ 080f8af0 22d0
    b LAB_080f8b74                           @ 080f8af2 3fe0
LAB_080f8af4:
    cmp r0,#0xd0                             @ 080f8af4 d028
    beq LAB_080f8b42                         @ 080f8af6 24d0
    cmp r0,#0xd0                             @ 080f8af8 d028
    bgt LAB_080f8b02                         @ 080f8afa 02dc
    cmp r0,#0xc0                             @ 080f8afc c028
    beq LAB_080f8b1a                         @ 080f8afe 0cd0
    b LAB_080f8b74                           @ 080f8b00 38e0
LAB_080f8b02:
    cmp r0,#0xe0                             @ 080f8b02 e028
    beq LAB_080f8b6a                         @ 080f8b04 31d0
    b LAB_080f8b74                           @ 080f8b06 35e0
LAB_080f8b08:
    movs r7,#0x1    @ 080f8b08 0127
    .hword 0x46ba    @ 080f8b0a ba46
    movs r0,#0x1    @ 080f8b0c 0120
    str r0,[sp,#0x38]                        @ 080f8b0e 0e90
    b LAB_080f8b80                           @ 080f8b10 36e0
LAB_080f8b12:
    movs r1,#0x2    @ 080f8b12 0221
    b LAB_080f8b4e                           @ 080f8b14 1be0
LAB_080f8b16:
    movs r3,#0x4    @ 080f8b16 0423
    b LAB_080f8b58                           @ 080f8b18 1ee0
LAB_080f8b1a:
    movs r5,#0x8    @ 080f8b1a 0825
    .hword 0x46aa    @ 080f8b1c aa46
    movs r7,#0x8    @ 080f8b1e 0827
    str r7,[sp,#0x38]                        @ 080f8b20 0e97
    b LAB_080f8b80                           @ 080f8b22 2de0
LAB_080f8b24:
    movs r0,#0x2    @ 080f8b24 0220
    .hword 0x4682    @ 080f8b26 8246
    movs r1,#0x1    @ 080f8b28 0121
    str r1,[sp,#0x38]                        @ 080f8b2a 0e91
    b LAB_080f8b80                           @ 080f8b2c 28e0
LAB_080f8b2e:
    movs r2,#0x4    @ 080f8b2e 0422
    .hword 0x4692    @ 080f8b30 9246
    movs r3,#0x1    @ 080f8b32 0123
    str r3,[sp,#0x38]                        @ 080f8b34 0e93
    b LAB_080f8b80                           @ 080f8b36 23e0
LAB_080f8b38:
    movs r4,#0x4    @ 080f8b38 0424
    .hword 0x46a2    @ 080f8b3a a246
    movs r5,#0x2    @ 080f8b3c 0225
    str r5,[sp,#0x38]                        @ 080f8b3e 0e95
    b LAB_080f8b80                           @ 080f8b40 1ee0
LAB_080f8b42:
    movs r7,#0x8    @ 080f8b42 0827
    .hword 0x46ba    @ 080f8b44 ba46
    movs r0,#0x4    @ 080f8b46 0420
    str r0,[sp,#0x38]                        @ 080f8b48 0e90
    b LAB_080f8b80                           @ 080f8b4a 19e0
LAB_080f8b4c:
    movs r1,#0x1    @ 080f8b4c 0121
LAB_080f8b4e:
    .hword 0x468a    @ 080f8b4e 8a46
    movs r2,#0x2    @ 080f8b50 0222
    str r2,[sp,#0x38]                        @ 080f8b52 0e92
    b LAB_080f8b80                           @ 080f8b54 14e0
LAB_080f8b56:
    movs r3,#0x1    @ 080f8b56 0123
LAB_080f8b58:
    .hword 0x469a    @ 080f8b58 9a46
    movs r4,#0x4    @ 080f8b5a 0424
    str r4,[sp,#0x38]                        @ 080f8b5c 0e94
    b LAB_080f8b80                           @ 080f8b5e 0fe0
LAB_080f8b60:
    movs r5,#0x2    @ 080f8b60 0225
    .hword 0x46aa    @ 080f8b62 aa46
    movs r7,#0x4    @ 080f8b64 0427
    str r7,[sp,#0x38]                        @ 080f8b66 0e97
    b LAB_080f8b80                           @ 080f8b68 0ae0
LAB_080f8b6a:
    movs r0,#0x4    @ 080f8b6a 0420
    .hword 0x4682    @ 080f8b6c 8246
    movs r1,#0x8    @ 080f8b6e 0821
    str r1,[sp,#0x38]                        @ 080f8b70 0e91
    b LAB_080f8b80                           @ 080f8b72 05e0
LAB_080f8b74:
    ldr r0, render_aob_sprite_with_scale_diag_s_opdobj_c_filename @ 080f8b74 2648
    ldr r1, DAT_080f8c14                     @ 080f8b76 2749
    ldr r2, DAT_080f8c18                     @ 080f8b78 274a
    movs r3,#0x1    @ 080f8b7a 0123
    bl suppress_assert_report                @ 080f8b7c 01f0aefc
LAB_080f8b80:
    ldr r2,[sp,#0x8]                         @ 080f8b80 029a
    ldrb r1,[r2,#0x12]                       @ 080f8b82 917c
    movs r0,#0x80    @ 080f8b84 8020
    ands r0,r1    @ 080f8b86 0840
    cmp r0,#0x0                              @ 080f8b88 0028
    beq LAB_080f8b94                         @ 080f8b8a 03d0
    .hword 0x4653    @ 080f8b8c 5346
    lsls r0,r3,#0x19    @ 080f8b8e 5806
    lsrs r0,r0,#0x18    @ 080f8b90 000e
    .hword 0x4682    @ 080f8b92 8246
LAB_080f8b94:
    ldr r5,[sp,#0x38]                        @ 080f8b94 0e9d
    .hword 0x4654    @ 080f8b96 5446
    muls r4,r5    @ 080f8b98 6c43
    str r4,[sp,#0x34]                        @ 080f8b9a 0d94
    ldr r7,[sp,#0x30]                        @ 080f8b9c 0c9f
    adds r0,r7,r4    @ 080f8b9e 3819
    lsls r0,r0,#0x10    @ 080f8ba0 0004
    lsrs r0,r0,#0x10    @ 080f8ba2 000c
    str r0,[sp,#0x30]                        @ 080f8ba4 0c90
    ldr r0,[sp,#0x8]                         @ 080f8ba6 0298
    ldrb r2,[r0,#0x13]                       @ 080f8ba8 c27c
    movs r0,#0x20    @ 080f8baa 2020
    ands r0,r2    @ 080f8bac 1040
    cmp r0,#0x0                              @ 080f8bae 0028
    beq LAB_080f8bd6                         @ 080f8bb0 11d0
    lsls r0,r1,#0x1c    @ 080f8bb2 0807
    lsrs r0,r0,#0x1c    @ 080f8bb4 000f
    movs r3,#0xf0    @ 080f8bb6 f023
    lsls r3,r3,#0x4    @ 080f8bb8 1b01
    adds r1,r3,#0x0    @ 080f8bba 191c
    .hword 0x464c    @ 080f8bbc 4c46
    ldrh r4,[r4,#0x6]                        @ 080f8bbe e488
    ands r1,r4    @ 080f8bc0 2140
    lsrs r1,r1,#0x8    @ 080f8bc2 090a
    adds r0,r0,r1    @ 080f8bc4 4018
    movs r1,#0xf    @ 080f8bc6 0f21
    ands r0,r1    @ 080f8bc8 0840
    lsls r0,r0,#0xc    @ 080f8bca 0003
    ldr r5,[sp,#0x48]                        @ 080f8bcc 129d
    orrs r0,r5    @ 080f8bce 2843
    lsls r0,r0,#0x10    @ 080f8bd0 0004
    lsrs r0,r0,#0x10    @ 080f8bd2 000c
    str r0,[sp,#0x24]                        @ 080f8bd4 0990
LAB_080f8bd6:
    movs r0,#0x1    @ 080f8bd6 0120
    ands r0,r2    @ 080f8bd8 1040
    cmp r0,#0x0                              @ 080f8bda 0028
    bne LAB_080f8c20                         @ 080f8bdc 20d1
    ldr r7,[sp,#0x2c]                        @ 080f8bde 0b9f
    lsls r0,r7,#0x5    @ 080f8be0 7801
    ldr r1, DAT_080f8c1c                     @ 080f8be2 0e49
    adds r0,r0,r1    @ 080f8be4 4018
    .hword 0x464a    @ 080f8be6 4a46
    ldrh r2,[r2,#0x0]                        @ 080f8be8 1288
    lsls r1,r2,#0x5    @ 080f8bea 5101
    ldr r3,[sp,#0x28]                        @ 080f8bec 0a9b
    adds r1,r3,r1    @ 080f8bee 5918
    ldr r4,[sp,#0x34]                        @ 080f8bf0 0d9c
    lsls r2,r4,#0x5    @ 080f8bf2 6201
    bl copy_bytes_by_halfword                @ 080f8bf4 fcf756f9
    ldr r5,[sp,#0x24]                        @ 080f8bf8 099d
    .hword 0x46a8    @ 080f8bfa a846
    .hword 0x4640    @ 080f8bfc 4046
    orrs r0,r7    @ 080f8bfe 3843
    .hword 0x4680    @ 080f8c00 8046
    ldr r1,[sp,#0x10]                        @ 080f8c02 0499
    adds r1,#0x1    @ 080f8c04 0131
    str r1,[sp,#0x44]                        @ 080f8c06 1191
    .hword 0x464a    @ 080f8c08 4a46
    subs r2,#0x8    @ 080f8c0a 083a
    str r2,[sp,#0x4c]                        @ 080f8c0c 1392
    b LAB_080f8c6c                           @ 080f8c0e 2de0
render_aob_sprite_with_scale_diag_s_opdobj_c_filename:
    .word  s_opdobj_c_filename            @ 080f8c10 b8f4e409  system/s_opdobj.c
DAT_080f8c14:
    .word  0x000002d3                     @ 080f8c14 d3020000
DAT_080f8c18:
    .word  0x09e4f564                     @ 080f8c18 64f5e409
DAT_080f8c1c:
    .word  0x06010000                     @ 080f8c1c 00000106
LAB_080f8c20:
    .hword 0x464b    @ 080f8c20 4b46
    ldrh r3,[r3,#0x0]                        @ 080f8c22 1b88
    lsls r0,r3,#0x5    @ 080f8c24 5801
    ldr r4,[sp,#0x28]                        @ 080f8c26 0a9c
    adds r7,r4,r0    @ 080f8c28 2718
    ldr r5,[sp,#0x2c]                        @ 080f8c2a 0b9d
    lsls r0,r5,#0x5    @ 080f8c2c 6801
    ldr r1, DAT_080f8cfc                     @ 080f8c2e 3349
    adds r6,r0,r1    @ 080f8c30 4618
    ldr r2,[sp,#0x24]                        @ 080f8c32 099a
    .hword 0x4690    @ 080f8c34 9046
    .hword 0x4643    @ 080f8c36 4346
    orrs r3,r5    @ 080f8c38 2b43
    .hword 0x4698    @ 080f8c3a 9846
    ldr r4,[sp,#0x10]                        @ 080f8c3c 049c
    adds r4,#0x1    @ 080f8c3e 0134
    str r4,[sp,#0x44]                        @ 080f8c40 1194
    .hword 0x464d    @ 080f8c42 4d46
    subs r5,#0x8    @ 080f8c44 083d
    str r5,[sp,#0x4c]                        @ 080f8c46 1395
    ldr r0,[sp,#0x38]                        @ 080f8c48 0e98
    cmp r0,#0x0                              @ 080f8c4a 0028
    ble LAB_080f8c6c                         @ 080f8c4c 0edd
    .hword 0x4651    @ 080f8c4e 5146
    lsls r4,r1,#0x5    @ 080f8c50 4c01
    adds r5,r0,#0x0    @ 080f8c52 051c
LAB_080f8c54:
    adds r0,r6,#0x0    @ 080f8c54 301c
    adds r1,r7,#0x0    @ 080f8c56 391c
    adds r2,r4,#0x0    @ 080f8c58 221c
    bl copy_bytes_by_halfword                @ 080f8c5a fcf723f9
    adds r7,r7,r4    @ 080f8c5e 3f19
    movs r2,#0x80    @ 080f8c60 8022
    lsls r2,r2,#0x3    @ 080f8c62 d200
    adds r6,r6,r2    @ 080f8c64 b618
    subs r5,#0x1    @ 080f8c66 013d
    cmp r5,#0x0                              @ 080f8c68 002d
    bne LAB_080f8c54                         @ 080f8c6a f3d1
LAB_080f8c6c:
    .hword 0x464b    @ 080f8c6c 4b46
    movs r5,#0x2    @ 080f8c6e 0225
    ldrsh r4,[r3,r5]                         @ 080f8c70 5c5f
    movs r7,#0x4    @ 080f8c72 0427
    ldrsh r1,[r3,r7]                         @ 080f8c74 d95f
    movs r5,#0x1    @ 080f8c76 0125
    ldr r0,[sp,#0xc]                         @ 080f8c78 0398
    ands r0,r5    @ 080f8c7a 2840
    cmp r0,#0x0                              @ 080f8c7c 0028
    beq LAB_080f8c88                         @ 080f8c7e 03d0
    .hword 0x4652    @ 080f8c80 5246
    lsls r0,r2,#0x3    @ 080f8c82 d000
    adds r0,r4,r0    @ 080f8c84 2018
    rsbs r4,r0,#0    @ 080f8c86 4442
LAB_080f8c88:
    movs r0,#0x2    @ 080f8c88 0220
    ldr r3,[sp,#0xc]                         @ 080f8c8a 039b
    ands r0,r3    @ 080f8c8c 1840
    cmp r0,#0x0                              @ 080f8c8e 0028
    beq LAB_080f8c9a                         @ 080f8c90 03d0
    ldr r7,[sp,#0x38]                        @ 080f8c92 0e9f
    lsls r0,r7,#0x3    @ 080f8c94 f800
    adds r0,r1,r0    @ 080f8c96 0818
    rsbs r1,r0,#0    @ 080f8c98 4142
LAB_080f8c9a:
    movs r0,#0x30    @ 080f8c9a 3020
    .hword 0x464a    @ 080f8c9c 4a46
    ldrh r2,[r2,#0x6]                        @ 080f8c9e d288
    ands r0,r2    @ 080f8ca0 1040
    lsls r0,r0,#0xa    @ 080f8ca2 8002
    ldr r3,[sp,#0x20]                        @ 080f8ca4 089b
    orrs r0,r3    @ 080f8ca6 1843
    ldr r7,[sp,#0x1c]                        @ 080f8ca8 079f
    adds r1,r1,r7    @ 080f8caa c919
    movs r2,#0xff    @ 080f8cac ff22
    ands r1,r2    @ 080f8cae 1140
    orrs r0,r1    @ 080f8cb0 0843
    ldr r1,[sp,#0x3c]                        @ 080f8cb2 0f99
    strh r0,[r1,#0x0]                        @ 080f8cb4 0880
    .hword 0x464a    @ 080f8cb6 4a46
    ldrh r3,[r2,#0x6]                        @ 080f8cb8 d388
    movs r2,#0xc0    @ 080f8cba c022
    ands r2,r3    @ 080f8cbc 1a40
    lsls r2,r2,#0x8    @ 080f8cbe 1202
    movs r1,#0x3    @ 080f8cc0 0321
    ldr r0,[sp,#0xc]                         @ 080f8cc2 0398
    eors r0,r3    @ 080f8cc4 5840
    ands r0,r1    @ 080f8cc6 0840
    lsls r0,r0,#0xc    @ 080f8cc8 0003
    orrs r2,r0    @ 080f8cca 0243
    ldr r3,[sp,#0x18]                        @ 080f8ccc 069b
    adds r0,r4,r3    @ 080f8cce e018
    ldr r4, DAT_080f8d00                     @ 080f8cd0 0b4c
    adds r1,r4,#0x0    @ 080f8cd2 211c
    ands r0,r1    @ 080f8cd4 0840
    orrs r2,r0    @ 080f8cd6 0243
    ldr r7,[sp,#0x3c]                        @ 080f8cd8 0f9f
    strh r2,[r7,#0x2]                        @ 080f8cda 7a80
    .hword 0x4640    @ 080f8cdc 4046
    strh r0,[r7,#0x4]                        @ 080f8cde b880
    .hword 0x4668    @ 080f8ce0 6846
    bl push_oam_entry_to_aob_slot            @ 080f8ce2 fef7eff9
    adds r0,r5,#0x0    @ 080f8ce6 281c
    ldr r1,[sp,#0x8]                         @ 080f8ce8 0299
    ldrb r1,[r1,#0x13]                       @ 080f8cea c97c
    ands r0,r1    @ 080f8cec 0840
    cmp r0,#0x0                              @ 080f8cee 0028
    bne LAB_080f8d04                         @ 080f8cf0 08d1
    ldr r2,[sp,#0x2c]                        @ 080f8cf2 0b9a
    ldr r3,[sp,#0x34]                        @ 080f8cf4 0d9b
    adds r0,r2,r3    @ 080f8cf6 d018
    b LAB_080f8d08                           @ 080f8cf8 06e0
    .zero  0x2
DAT_080f8cfc:
    .word  0x06010000                     @ 080f8cfc 00000106
DAT_080f8d00:
    .word  0x000001ff                     @ 080f8d00 ff010000
LAB_080f8d04:
    ldr r0,[sp,#0x2c]                        @ 080f8d04 0b98
    add r0,r10                               @ 080f8d06 5044
LAB_080f8d08:
    lsls r0,r0,#0x10    @ 080f8d08 0004
    lsrs r0,r0,#0x10    @ 080f8d0a 000c
    str r0,[sp,#0x2c]                        @ 080f8d0c 0b90
    ldr r4,[sp,#0x44]                        @ 080f8d0e 119c
    str r4,[sp,#0x10]                        @ 080f8d10 0494
    ldr r5,[sp,#0x4c]                        @ 080f8d12 139d
    .hword 0x46a9    @ 080f8d14 a946
    ldr r7,[sp,#0x14]                        @ 080f8d16 059f
    cmp r4,r7                                @ 080f8d18 bc42
    bge LAB_080f8d1e                         @ 080f8d1a 00da
    b LAB_080f8ab6                           @ 080f8d1c cbe6
LAB_080f8d1e:
    ldr r0,[sp,#0x30]                        @ 080f8d1e 0c98
    b LAB_080f8ed8                           @ 080f8d20 dae0
LAB_080f8d22:
    ldr r0,[sp,#0x8]                         @ 080f8d22 0298
    ldr r1,[r0,#0x4]                         @ 080f8d24 4168
    ldr r2,[sp,#0x14]                        @ 080f8d26 059a
    lsls r0,r2,#0x3    @ 080f8d28 d000
    adds r0,r0,r1    @ 080f8d2a 4018
    subs r0,#0x4    @ 080f8d2c 0438
    .hword 0x4681    @ 080f8d2e 8146
    cmp r2,#0x0                              @ 080f8d30 002a
    bne LAB_080f8d36                         @ 080f8d32 00d1
    b LAB_080f8ed6                           @ 080f8d34 cfe0
LAB_080f8d36:
    .hword 0x46ea    @ 080f8d36 ea46
    str r2,[sp,#0x10]                        @ 080f8d38 0492
LAB_080f8d3a:
    .hword 0x464b    @ 080f8d3a 4b46
    movs r5,#0x2    @ 080f8d3c 0225
    ldrsh r3,[r3,r5]                         @ 080f8d3e 5b5f
    str r3,[sp,#0x40]                        @ 080f8d40 1093
    .hword 0x464f    @ 080f8d42 4f46
    movs r0,#0x4    @ 080f8d44 0420
    ldrsh r7,[r7,r0]                         @ 080f8d46 3f5e
    .hword 0x46b8    @ 080f8d48 b846
    .hword 0x4649    @ 080f8d4a 4946
    ldrb r7,[r1,#0x0]                        @ 080f8d4c 0f78
    ldrh r2,[r1,#0x0]                        @ 080f8d4e 0a88
    lsrs r0,r2,#0x8    @ 080f8d50 100a
    lsls r0,r0,#0x5    @ 080f8d52 4001
    adds r0,r7,r0    @ 080f8d54 3818
    ldr r3,[sp,#0x8]                         @ 080f8d56 029b
    ldrh r3,[r3,#0x10]                       @ 080f8d58 1b8a
    adds r0,r3,r0    @ 080f8d5a 1818
    lsls r0,r0,#0x10    @ 080f8d5c 0004
    lsrs r5,r0,#0x10    @ 080f8d5e 050c
    movs r0,#0xf0    @ 080f8d60 f020
    ldrh r1,[r1,#0x6]                        @ 080f8d62 c988
    ands r0,r1    @ 080f8d64 0840
    cmp r0,#0x60                             @ 080f8d66 6028
    beq LAB_080f8de6                         @ 080f8d68 3dd0
    cmp r0,#0x60                             @ 080f8d6a 6028
    bgt LAB_080f8d8a                         @ 080f8d6c 0ddc
    cmp r0,#0x20                             @ 080f8d6e 2028
    beq LAB_080f8de0                         @ 080f8d70 36d0
    cmp r0,#0x20                             @ 080f8d72 2028
    bgt LAB_080f8d80                         @ 080f8d74 04dc
    cmp r0,#0x0                              @ 080f8d76 0028
    beq LAB_080f8db0                         @ 080f8d78 1ad0
    cmp r0,#0x10                             @ 080f8d7a 1028
    beq LAB_080f8dc8                         @ 080f8d7c 24d0
    b LAB_080f8df8                           @ 080f8d7e 3be0
LAB_080f8d80:
    cmp r0,#0x40                             @ 080f8d80 4028
    beq LAB_080f8db6                         @ 080f8d82 18d0
    cmp r0,#0x50                             @ 080f8d84 5028
    beq LAB_080f8dce                         @ 080f8d86 22d0
    b LAB_080f8df8                           @ 080f8d88 36e0
LAB_080f8d8a:
    cmp r0,#0xa0                             @ 080f8d8a a028
    beq LAB_080f8dec                         @ 080f8d8c 2ed0
    cmp r0,#0xa0                             @ 080f8d8e a028
    bgt LAB_080f8d9c                         @ 080f8d90 04dc
    cmp r0,#0x80                             @ 080f8d92 8028
    beq LAB_080f8dbc                         @ 080f8d94 12d0
    cmp r0,#0x90                             @ 080f8d96 9028
    beq LAB_080f8dd4                         @ 080f8d98 1cd0
    b LAB_080f8df8                           @ 080f8d9a 2de0
LAB_080f8d9c:
    cmp r0,#0xd0                             @ 080f8d9c d028
    beq LAB_080f8dda                         @ 080f8d9e 1cd0
    cmp r0,#0xd0                             @ 080f8da0 d028
    bgt LAB_080f8daa                         @ 080f8da2 02dc
    cmp r0,#0xc0                             @ 080f8da4 c028
    beq LAB_080f8dc2                         @ 080f8da6 0cd0
    b LAB_080f8df8                           @ 080f8da8 26e0
LAB_080f8daa:
    cmp r0,#0xe0                             @ 080f8daa e028
    beq LAB_080f8df2                         @ 080f8dac 21d0
    b LAB_080f8df8                           @ 080f8dae 23e0
LAB_080f8db0:
    movs r6,#0x1    @ 080f8db0 0126
    movs r4,#0x1    @ 080f8db2 0124
    b LAB_080f8e06                           @ 080f8db4 27e0
LAB_080f8db6:
    movs r6,#0x2    @ 080f8db6 0226
    movs r4,#0x2    @ 080f8db8 0224
    b LAB_080f8e06                           @ 080f8dba 24e0
LAB_080f8dbc:
    movs r6,#0x4    @ 080f8dbc 0426
    movs r4,#0x4    @ 080f8dbe 0424
    b LAB_080f8e06                           @ 080f8dc0 21e0
LAB_080f8dc2:
    movs r6,#0x8    @ 080f8dc2 0826
    movs r4,#0x8    @ 080f8dc4 0824
    b LAB_080f8e06                           @ 080f8dc6 1ee0
LAB_080f8dc8:
    movs r6,#0x2    @ 080f8dc8 0226
    movs r4,#0x1    @ 080f8dca 0124
    b LAB_080f8e06                           @ 080f8dcc 1be0
LAB_080f8dce:
    movs r6,#0x4    @ 080f8dce 0426
    movs r4,#0x1    @ 080f8dd0 0124
    b LAB_080f8e06                           @ 080f8dd2 18e0
LAB_080f8dd4:
    movs r6,#0x4    @ 080f8dd4 0426
    movs r4,#0x2    @ 080f8dd6 0224
    b LAB_080f8e06                           @ 080f8dd8 15e0
LAB_080f8dda:
    movs r6,#0x8    @ 080f8dda 0826
    movs r4,#0x4    @ 080f8ddc 0424
    b LAB_080f8e06                           @ 080f8dde 12e0
LAB_080f8de0:
    movs r6,#0x1    @ 080f8de0 0126
    movs r4,#0x2    @ 080f8de2 0224
    b LAB_080f8e06                           @ 080f8de4 0fe0
LAB_080f8de6:
    movs r6,#0x1    @ 080f8de6 0126
    movs r4,#0x4    @ 080f8de8 0424
    b LAB_080f8e06                           @ 080f8dea 0ce0
LAB_080f8dec:
    movs r6,#0x2    @ 080f8dec 0226
    movs r4,#0x4    @ 080f8dee 0424
    b LAB_080f8e06                           @ 080f8df0 09e0
LAB_080f8df2:
    movs r6,#0x4    @ 080f8df2 0426
    movs r4,#0x8    @ 080f8df4 0824
    b LAB_080f8e06                           @ 080f8df6 06e0
LAB_080f8df8:
    ldr r0, render_aob_sprite_with_scale_diag_s_opdobj_c_filename_ee8 @ 080f8df8 3b48
    movs r1,#0xcc    @ 080f8dfa cc21
    lsls r1,r1,#0x2    @ 080f8dfc 8900
    ldr r2, DAT_080f8eec                     @ 080f8dfe 3b4a
    movs r3,#0x1    @ 080f8e00 0123
    bl suppress_assert_report                @ 080f8e02 01f06bfb
LAB_080f8e06:
    movs r0,#0x1    @ 080f8e06 0120
    ldr r2,[sp,#0xc]                         @ 080f8e08 039a
    ands r0,r2    @ 080f8e0a 1040
    cmp r0,#0x0                              @ 080f8e0c 0028
    beq LAB_080f8e1e                         @ 080f8e0e 06d0
    .hword 0x464b    @ 080f8e10 4b46
    movs r1,#0x2    @ 080f8e12 0221
    ldrsh r0,[r3,r1]                         @ 080f8e14 585e
    lsls r1,r6,#0x3    @ 080f8e16 f100
    adds r0,r0,r1    @ 080f8e18 4018
    rsbs r0,r0,#0    @ 080f8e1a 4042
    str r0,[sp,#0x40]                        @ 080f8e1c 1090
LAB_080f8e1e:
    movs r0,#0x2    @ 080f8e1e 0220
    ldr r2,[sp,#0xc]                         @ 080f8e20 039a
    ands r0,r2    @ 080f8e22 1040
    cmp r0,#0x0                              @ 080f8e24 0028
    beq LAB_080f8e36                         @ 080f8e26 06d0
    .hword 0x464b    @ 080f8e28 4b46
    movs r1,#0x4    @ 080f8e2a 0421
    ldrsh r0,[r3,r1]                         @ 080f8e2c 585e
    lsls r1,r4,#0x3    @ 080f8e2e e100
    adds r0,r0,r1    @ 080f8e30 4018
    rsbs r0,r0,#0    @ 080f8e32 4042
    .hword 0x4680    @ 080f8e34 8046
LAB_080f8e36:
    ldr r2,[sp,#0x8]                         @ 080f8e36 029a
    ldrb r1,[r2,#0x12]                       @ 080f8e38 917c
    movs r0,#0x80    @ 080f8e3a 8020
    ands r0,r1    @ 080f8e3c 0840
    cmp r0,#0x0                              @ 080f8e3e 0028
    beq LAB_080f8e48                         @ 080f8e40 02d0
    adds r0,r5,r7    @ 080f8e42 e819
    lsls r0,r0,#0x10    @ 080f8e44 0004
    lsrs r5,r0,#0x10    @ 080f8e46 050c
LAB_080f8e48:
    movs r0,#0x20    @ 080f8e48 2020
    ldr r3,[sp,#0x8]                         @ 080f8e4a 029b
    ldrb r3,[r3,#0x13]                       @ 080f8e4c db7c
    ands r0,r3    @ 080f8e4e 1840
    .hword 0x464f    @ 080f8e50 4f46
    ldrh r2,[r7,#0x6]                        @ 080f8e52 fa88
    cmp r0,#0x0                              @ 080f8e54 0028
    beq LAB_080f8e78                         @ 080f8e56 0fd0
    lsls r1,r1,#0x1c    @ 080f8e58 0907
    lsrs r1,r1,#0x1c    @ 080f8e5a 090f
    movs r3,#0xf0    @ 080f8e5c f023
    lsls r3,r3,#0x4    @ 080f8e5e 1b01
    adds r0,r3,#0x0    @ 080f8e60 181c
    ands r0,r2    @ 080f8e62 1040
    lsrs r0,r0,#0x8    @ 080f8e64 000a
    adds r1,r1,r0    @ 080f8e66 0918
    movs r0,#0xf    @ 080f8e68 0f20
    ands r1,r0    @ 080f8e6a 0140
    lsls r1,r1,#0xc    @ 080f8e6c 0903
    ldr r7,[sp,#0x48]                        @ 080f8e6e 129f
    orrs r1,r7    @ 080f8e70 3943
    lsls r1,r1,#0x10    @ 080f8e72 0904
    lsrs r1,r1,#0x10    @ 080f8e74 090c
    str r1,[sp,#0x24]                        @ 080f8e76 0991
LAB_080f8e78:
    movs r0,#0x30    @ 080f8e78 3020
    ands r0,r2    @ 080f8e7a 1040
    lsls r0,r0,#0xa    @ 080f8e7c 8002
    ldr r1,[sp,#0x20]                        @ 080f8e7e 0899
    orrs r0,r1    @ 080f8e80 0843
    ldr r1,[sp,#0x1c]                        @ 080f8e82 0799
    add r1,r8                                @ 080f8e84 4144
    movs r2,#0xff    @ 080f8e86 ff22
    ands r1,r2    @ 080f8e88 1140
    orrs r0,r1    @ 080f8e8a 0843
    .hword 0x4652    @ 080f8e8c 5246
    strh r0,[r2,#0x0]                        @ 080f8e8e 1080
    .hword 0x464f    @ 080f8e90 4f46
    ldrh r3,[r7,#0x6]                        @ 080f8e92 fb88
    movs r2,#0xc0    @ 080f8e94 c022
    ands r2,r3    @ 080f8e96 1a40
    lsls r2,r2,#0x8    @ 080f8e98 1202
    movs r1,#0x3    @ 080f8e9a 0321
    ldr r0,[sp,#0xc]                         @ 080f8e9c 0398
    eors r0,r3    @ 080f8e9e 5840
    ands r0,r1    @ 080f8ea0 0840
    lsls r0,r0,#0xc    @ 080f8ea2 0003
    orrs r2,r0    @ 080f8ea4 0243
    ldr r1,[sp,#0x40]                        @ 080f8ea6 1099
    ldr r3,[sp,#0x18]                        @ 080f8ea8 069b
    adds r0,r1,r3    @ 080f8eaa c818
    ldr r7, DAT_080f8ef0                     @ 080f8eac 104f
    adds r1,r7,#0x0    @ 080f8eae 391c
    ands r0,r1    @ 080f8eb0 0840
    orrs r2,r0    @ 080f8eb2 0243
    .hword 0x4650    @ 080f8eb4 5046
    strh r2,[r0,#0x2]                        @ 080f8eb6 4280
    ldr r1,[sp,#0x24]                        @ 080f8eb8 0999
    orrs r5,r1    @ 080f8eba 0d43
    strh r5,[r0,#0x4]                        @ 080f8ebc 8580
    .hword 0x4668    @ 080f8ebe 6846
    bl push_oam_entry_to_aob_slot            @ 080f8ec0 fef700f9
    ldr r2,[sp,#0x10]                        @ 080f8ec4 049a
    subs r2,#0x1    @ 080f8ec6 013a
    str r2,[sp,#0x10]                        @ 080f8ec8 0492
    movs r3,#0x8    @ 080f8eca 0823
    rsbs r3,r3,#0    @ 080f8ecc 5b42
    add r9,r3                                @ 080f8ece 9944
    cmp r2,#0x0                              @ 080f8ed0 002a
    beq LAB_080f8ed6                         @ 080f8ed2 00d0
    b LAB_080f8d3a                           @ 080f8ed4 31e7
LAB_080f8ed6:
    movs r0,#0x0    @ 080f8ed6 0020
LAB_080f8ed8:
    add sp,#0x50                             @ 080f8ed8 14b0
    pop {r3,r4,r5}                           @ 080f8eda 38bc
    .hword 0x4698    @ 080f8edc 9846
    .hword 0x46a1    @ 080f8ede a146
    .hword 0x46aa    @ 080f8ee0 aa46
    pop {r4,r5,r6,r7}                        @ 080f8ee2 f0bc
    pop {r1}                                 @ 080f8ee4 02bc
    bx r1                                    @ 080f8ee6 0847
render_aob_sprite_with_scale_diag_s_opdobj_c_filename_ee8:
    .word  s_opdobj_c_filename            @ 080f8ee8 b8f4e409  system/s_opdobj.c
DAT_080f8eec:
    .word  0x09e4f564                     @ 080f8eec 64f5e409
DAT_080f8ef0:
    .word  0x000001ff                     @ 080f8ef0 ff010000

@ Single-step linear congruential PRNG (LCG) tick function. Called by run_campaign_step26_init_duel_puzzle_scene (0x0802752c) and 7 other callers in duel_puzzle scene functions (8 total callers). Executes one LCG iteration: new_val = gPrng[0]*0x343fd + 0x269ec3; swaps the high and low 16-bit words of the 32-bit result and writes back to gPrng[0]. Returns r0 = (swapped result >> 16 >> 1) = 15-bit random value [0..32767]. Provides a seedless global PRNG step interface for duel_puzzle random shuffles and animation frame jitter.
@ 
@ Constants:
@ - gPrng[0]=0x03000040 (global PRNG state register)
@ - LCG_mul=0x000343fd
@ - LCG_add=0x00269ec3
@ - result_range=[0..32767] (15-bit)
tick_prng_lcg_rand15:
    ldr r2, PTR_gPrng_080f8f10               @ 080f8ef4 064a
    ldr r1,[r2,#0x0]                         @ 080f8ef6 1168
    ldr r0, DAT_080f8f14                     @ 080f8ef8 0648
    muls r0,r1    @ 080f8efa 4843
    ldr r1, DAT_080f8f18                     @ 080f8efc 0649
    adds r0,r0,r1    @ 080f8efe 4018
    lsls r1,r0,#0x10    @ 080f8f00 0104
    lsrs r0,r0,#0x10    @ 080f8f02 000c
    orrs r0,r1    @ 080f8f04 0843
    str r0,[r2,#0x0]                         @ 080f8f06 1060
    lsls r0,r0,#0x1    @ 080f8f08 4000
    lsrs r0,r0,#0x11    @ 080f8f0a 400c
    bx lr                                    @ 080f8f0c 7047
    .zero  0x2
PTR_gPrng_080f8f10:
    .word  gPrng                          @ 080f8f10 40000003
DAT_080f8f14:
    .word  0x000343fd                     @ 080f8f14 fd430300
DAT_080f8f18:
    .word  0x00269ec3                     @ 080f8f18 c39e2600

@ Add incoming r0 to saved DP at EWRAM+6C38 using32-bit arithmetic. Write the sum when it is at most99999998; otherwise write99999999. Always call init_puzzle_wram_and_checksum afterward. Used by duel-reward paths including tick_theme_duel_page. Preserve the existing Function name and native return behavior.
accrue_money_with_cap:
    push {lr}                                @ 080f8f1c 00b5
    ldr r1, DAT_080f8f34                     @ 080f8f1e 0549
    ldr r3, DAT_080f8f38                     @ 080f8f20 054b
    adds r2,r1,r3    @ 080f8f22 ca18
    ldr r1,[r2,#0x0]                         @ 080f8f24 1168
    adds r1,r1,r0    @ 080f8f26 0918
    ldr r0, DAT_080f8f3c                     @ 080f8f28 0448
    cmp r1,r0                                @ 080f8f2a 8142
    bhi LAB_080f8f40                         @ 080f8f2c 08d8
    str r1,[r2,#0x0]                         @ 080f8f2e 1160
    b LAB_080f8f44                           @ 080f8f30 08e0
    .zero  0x2
DAT_080f8f34:
    .word  0x02000000                     @ 080f8f34 00000002
DAT_080f8f38:
    .word  0x00006c38                     @ 080f8f38 386c0000
DAT_080f8f3c:
    .word  0x05f5e0fe                     @ 080f8f3c fee0f505
LAB_080f8f40:
    ldr r0, DAT_080f8f4c                     @ 080f8f40 0248
    str r0,[r2,#0x0]                         @ 080f8f42 1060
LAB_080f8f44:
    bl init_puzzle_wram_and_checksum         @ 080f8f44 00f090fe
    pop {r0}                                 @ 080f8f48 01bc
    bx r0                                    @ 080f8f4a 0047
DAT_080f8f4c:
    .word  0x05f5e0ff                     @ 080f8f4c ffe0f505

@ Reads current money value from EWRAM [0x02006c38], subtracts r0 deduct_amount, clamps result to 0 if negative (floor protection), writes back, then calls init_puzzle_wram_and_checksum to sync checksum. Called by duel_puzzle money-deduction flow (caller 0x080d8be0, tags: [scene_duel_puzzle;duel_puzzle;money]).
@ 
@ Constants:
@ - MONEY_ADDR = 0x02006c38 (0x02000000 + 0x6c38, money storage)
@ - FLOOR = 0 (minimum value; bls branch -> movs r0,#0)
deduct_money_clamped:
    push {lr}                                @ 080f8f50 00b5
    adds r2,r0,#0x0    @ 080f8f52 021c
    ldr r0, DAT_080f8f64                     @ 080f8f54 0348
    ldr r3, DAT_080f8f68                     @ 080f8f56 044b
    adds r1,r0,r3    @ 080f8f58 c118
    ldr r0,[r1,#0x0]                         @ 080f8f5a 0868
    cmp r0,r2                                @ 080f8f5c 9042
    bls LAB_080f8f6c                         @ 080f8f5e 05d9
    subs r0,r0,r2    @ 080f8f60 801a
    b LAB_080f8f6e                           @ 080f8f62 04e0
DAT_080f8f64:
    .word  0x02000000                     @ 080f8f64 00000002
DAT_080f8f68:
    .word  0x00006c38                     @ 080f8f68 386c0000
LAB_080f8f6c:
    movs r0,#0x0    @ 080f8f6c 0020
LAB_080f8f6e:
    str r0,[r1,#0x0]                         @ 080f8f6e 0860
    bl init_puzzle_wram_and_checksum         @ 080f8f70 00f07afe
    pop {r0}                                 @ 080f8f74 01bc
    bx r0                                    @ 080f8f76 0047

@ Writes r0 directly to EWRAM [0x02006c38] (money storage address) with no bounds check, then calls init_puzzle_wram_and_checksum to sync checksum. Paired with deduct_money_clamped (0x080f8f50): deduct applies floor clamp, this function unconditionally assigns. indeg=0, runtime call.
@ 
@ Constants:
@ - MONEY_ADDR = 0x02006c38 (0x02000000 + 0x6c38)
set_money_direct:
    push {lr}                                @ 080f8f78 00b5
    ldr r1, DAT_080f8f8c                     @ 080f8f7a 0449
    ldr r2, DAT_080f8f90                     @ 080f8f7c 044a
    adds r1,r1,r2    @ 080f8f7e 8918
    str r0,[r1,#0x0]                         @ 080f8f80 0860
    bl init_puzzle_wram_and_checksum         @ 080f8f82 00f071fe
    pop {r0}                                 @ 080f8f86 01bc
    bx r0                                    @ 080f8f88 0047
    .zero  0x2
DAT_080f8f8c:
    .word  0x02000000                     @ 080f8f8c 00000002
DAT_080f8f90:
    .word  0x00006c38                     @ 080f8f90 386c0000

@ Iterates OAM hand-card entry array at EWRAM 0x02000006, counts entries whose low-4-bit field is nonzero (active entries). Reads total entry count (u16) from ROM 0x095b7cca; iterates 2-byte-stride entries. When r4=0 (filter mode): counts only entries with low4 > 0. When r4!=0: counts all entries unconditionally (absolute count). indeg=0, runtime call.
@ 
@ Constants:
@ - HAND_OAM_COUNT_ADDR = 0x095b7cca (ROM: total hand entry count)
@ - HAND_OAM_BASE = 0x02000006 (EWRAM hand OAM entry array base)
@ - ENTRY_STRIDE = 2 (bytes per entry)
@ - ACTIVE_MASK = 0xf (low-4-bit field)
count_active_hand_oam_entries:
    push {r4,lr}                             @ 080f8f94 10b5
    adds r4,r0,#0x0    @ 080f8f96 041c
    movs r3,#0x0    @ 080f8f98 0023
    ldr r0, DAT_080f8fc8                     @ 080f8f9a 0b48
    ldrh r1,[r0,#0x0]                        @ 080f8f9c 0188
    cmp r1,#0x0                              @ 080f8f9e 0029
    beq LAB_080f8fc0                         @ 080f8fa0 0ed0
    ldr r0, DAT_080f8fcc                     @ 080f8fa2 0a48
    adds r2,r0,#0x2    @ 080f8fa4 821c
LAB_080f8fa6:
    ldr r0,[r2,#0x0]                         @ 080f8fa6 1068
    lsls r0,r0,#0x1c    @ 080f8fa8 0007
    lsrs r0,r0,#0x1c    @ 080f8faa 000f
    cmp r4,#0x0                              @ 080f8fac 002c
    bne LAB_080f8fb6                         @ 080f8fae 02d1
    cmp r0,#0x0                              @ 080f8fb0 0028
    ble LAB_080f8fb6                         @ 080f8fb2 00dd
    movs r0,#0x1    @ 080f8fb4 0120
LAB_080f8fb6:
    adds r3,r3,r0    @ 080f8fb6 1b18
    adds r2,#0x2    @ 080f8fb8 0232
    subs r1,#0x1    @ 080f8fba 0139
    cmp r1,#0x0                              @ 080f8fbc 0029
    bne LAB_080f8fa6                         @ 080f8fbe f2d1
LAB_080f8fc0:
    adds r0,r3,#0x0    @ 080f8fc0 181c
    pop {r4}                                 @ 080f8fc2 10bc
    pop {r1}                                 @ 080f8fc4 02bc
    bx r1                                    @ 080f8fc6 0847
DAT_080f8fc8:
    .word  0x095b7cca                     @ 080f8fc8 ca7c5b09
DAT_080f8fcc:
    .word  0x02000006                     @ 080f8fcc 06000002

@ Adds r0 (delta) to the low-4-bit field of every hand OAM entry in EWRAM 0x02000006 array, capping each result at 0x9. Reads total entry count (u16) from ROM 0x095b7cca; iterates: reads current low4, adds delta, if result > 8 writes 0x9, else writes result (with bit4 set). After loop calls init_puzzle_wram_and_checksum. indeg=0, runtime call. Batch counterpart to apply_delta_to_hand_oam_entry (0x080f9054) which processes one entry.
@ 
@ Constants:
@ - HAND_OAM_COUNT_ADDR = 0x095b7cca
@ - HAND_OAM_BASE = 0x02000006
@ - CAP_VALUE = 0x9 (low-4-bit upper limit)
@ - ACTIVE_BIT = 0x10 (bit4 active flag, orrs into next byte)
apply_delta_to_hand_oam_entries:
    push {r4,r5,r6,r7,lr}                    @ 080f8fd0 f0b5
    .hword 0x4647    @ 080f8fd2 4746
    push {r7}                                @ 080f8fd4 80b4
    adds r4,r0,#0x0    @ 080f8fd6 041c
    movs r3,#0x1    @ 080f8fd8 0123
    ldr r0, DAT_080f9024                     @ 080f8fda 1248
    adds r6,r0,#0x0    @ 080f8fdc 061c
    ldrh r0,[r6,#0x0]                        @ 080f8fde 3088
    cmp r3,r0                                @ 080f8fe0 8342
    bhi LAB_080f9044                         @ 080f8fe2 2fd8
    movs r1,#0xf    @ 080f8fe4 0f21
    .hword 0x468c    @ 080f8fe6 8c46
    movs r5,#0x10    @ 080f8fe8 1025
    rsbs r5,r5,#0    @ 080f8fea 6d42
    ldr r7, DAT_080f9028                     @ 080f8fec 0e4f
    .hword 0x46b8    @ 080f8fee b846
LAB_080f8ff0:
    lsls r0,r3,#0x1    @ 080f8ff0 5800
    .hword 0x4641    @ 080f8ff2 4146
    adds r2,r0,r1    @ 080f8ff4 4218
    movs r0,#0xf    @ 080f8ff6 0f20
    ldrb r7,[r2,#0x0]                        @ 080f8ff8 1778
    ands r0,r7    @ 080f8ffa 3840
    cmp r0,#0x0                              @ 080f8ffc 0028
    bne LAB_080f9008                         @ 080f8ffe 03d1
    movs r0,#0x10    @ 080f9000 1020
    ldrb r1,[r2,#0x1]                        @ 080f9002 5178
    orrs r0,r1    @ 080f9004 0843
    strb r0,[r2,#0x1]                        @ 080f9006 5070
LAB_080f9008:
    ldr r0,[r2,#0x0]                         @ 080f9008 1068
    lsls r1,r0,#0x1c    @ 080f900a 0107
    lsrs r0,r1,#0x1c    @ 080f900c 080f
    adds r0,r0,r4    @ 080f900e 0019
    cmp r0,#0x8                              @ 080f9010 0828
    bgt LAB_080f902c                         @ 080f9012 0bdc
    lsrs r1,r1,#0x1c    @ 080f9014 090f
    adds r1,r1,r4    @ 080f9016 0919
    .hword 0x4667    @ 080f9018 6746
    ands r1,r7    @ 080f901a 3940
    adds r0,r5,#0x0    @ 080f901c 281c
    ldrb r7,[r2,#0x0]                        @ 080f901e 1778
    ands r0,r7    @ 080f9020 3840
    b LAB_080f9034                           @ 080f9022 07e0
DAT_080f9024:
    .word  0x095b7cca                     @ 080f9024 ca7c5b09
DAT_080f9028:
    .word  0x02000006                     @ 080f9028 06000002
LAB_080f902c:
    adds r0,r5,#0x0    @ 080f902c 281c
    ldrb r1,[r2,#0x0]                        @ 080f902e 1178
    ands r0,r1    @ 080f9030 0840
    movs r1,#0x9    @ 080f9032 0921
LAB_080f9034:
    orrs r0,r1    @ 080f9034 0843
    strb r0,[r2,#0x0]                        @ 080f9036 1070
    adds r0,r3,#0x1    @ 080f9038 581c
    lsls r0,r0,#0x10    @ 080f903a 0004
    lsrs r3,r0,#0x10    @ 080f903c 030c
    ldrh r7,[r6,#0x0]                        @ 080f903e 3788
    cmp r3,r7                                @ 080f9040 bb42
    bls LAB_080f8ff0                         @ 080f9042 d5d9
LAB_080f9044:
    bl init_puzzle_wram_and_checksum         @ 080f9044 00f010fe
    pop {r3}                                 @ 080f9048 08bc
    .hword 0x4698    @ 080f904a 9846
    pop {r4,r5,r6,r7}                        @ 080f904c f0bc
    pop {r0}                                 @ 080f904e 01bc
    bx r0                                    @ 080f9050 0047
    .zero  0x2

@ Adds r1 (delta) to the low-4-bit field of the single hand OAM entry at index r0 in EWRAM 0x02000006 array, capping at 0x9. r0 low16 is shifted (lsls#0x10/lsrs#0xf) to compute byte address offset (word_index*2). Leaf function; no checksum update. Called by 6 callers across campaign (0x080282a0/0x080282c2), duel_puzzle+deck (0x080d8be0/0x080e0d40), starter_deck (0x080f4468), game_str (0x080fbb60).
@ 
@ Constants:
@ - HAND_OAM_BASE = 0x02000006 (DAT_080f9094)
@ - CAP_VALUE = 0x9 (low-4-bit upper limit)
@ - INDEX_SHIFT = 0xf (lsls#0x10 / lsrs#0xf -> word_index * 2)
apply_delta_to_hand_oam_entry:
    adds r3,r1,#0x0    @ 080f9054 0b1c
    lsls r0,r0,#0x10    @ 080f9056 0004
    lsrs r0,r0,#0xf    @ 080f9058 c00b
    ldr r1, DAT_080f9094                     @ 080f905a 0e49
    adds r2,r0,r1    @ 080f905c 4218
    movs r0,#0xf    @ 080f905e 0f20
    ldrb r1,[r2,#0x0]                        @ 080f9060 1178
    ands r0,r1    @ 080f9062 0840
    cmp r0,#0x0                              @ 080f9064 0028
    bne LAB_080f9070                         @ 080f9066 03d1
    movs r0,#0x10    @ 080f9068 1020
    ldrb r1,[r2,#0x1]                        @ 080f906a 5178
    orrs r0,r1    @ 080f906c 0843
    strb r0,[r2,#0x1]                        @ 080f906e 5070
LAB_080f9070:
    ldr r0,[r2,#0x0]                         @ 080f9070 1068
    lsls r1,r0,#0x1c    @ 080f9072 0107
    lsrs r0,r1,#0x1c    @ 080f9074 080f
    adds r0,r0,r3    @ 080f9076 c018
    cmp r0,#0x8                              @ 080f9078 0828
    bgt LAB_080f9098                         @ 080f907a 0ddc
    lsrs r0,r1,#0x1c    @ 080f907c 080f
    adds r0,r0,r3    @ 080f907e c018
    movs r1,#0xf    @ 080f9080 0f21
    ands r0,r1    @ 080f9082 0840
    movs r1,#0x10    @ 080f9084 1021
    rsbs r1,r1,#0    @ 080f9086 4942
    ldrb r3,[r2,#0x0]                        @ 080f9088 1378
    ands r1,r3    @ 080f908a 1940
    orrs r1,r0    @ 080f908c 0143
    strb r1,[r2,#0x0]                        @ 080f908e 1170
    b LAB_080f90a6                           @ 080f9090 09e0
    .zero  0x2
DAT_080f9094:
    .word  0x02000006                     @ 080f9094 06000002
LAB_080f9098:
    movs r0,#0x10    @ 080f9098 1020
    rsbs r0,r0,#0    @ 080f909a 4042
    ldrb r1,[r2,#0x0]                        @ 080f909c 1178
    ands r0,r1    @ 080f909e 0840
    movs r1,#0x9    @ 080f90a0 0921
    orrs r0,r1    @ 080f90a2 0843
    strb r0,[r2,#0x0]                        @ 080f90a4 1070
LAB_080f90a6:
    bx lr                                    @ 080f90a6 7047

@ Applies a signed delta adjustment to the low-4-bit count field of the specified index entry in the hand OAM entry array (EWRAM 0x02000006). r0=slot_index, r1=delta (signed). Computes entry address: 0x02000006 + slot_index*2 (lsls r0,#0x10; lsrs r0,#0xf = *2). Reads [entry] low-4-bit count; if count > delta, writes (count-delta) & 0xf back to low 4 bits; otherwise clears low 4 bits ([entry+0] &= ~0x10). Called by campaign card select path (0x080282ac) during frame advance to adjust frame-offset counts for all hand OAM entries.
@ 
@ Constants:
@ - HAND_OAM_BASE = 0x02000006 (EWRAM hand OAM array base)
@ - ENTRY_STRIDE = 2 (bytes per entry)
@ - COUNT_MASK = 0x0f (low 4 bits)
@ - COUNT_CLEAR_MASK = ~0x10 = 0xf0 (bits[7:5] preserved, low 4 bits cleared)
@ 
@ Inputs: r0=slot_index [0..9] (hand OAM array slot index; hand limit 10, indices 0..9), r1=delta [0..15] (count delta, signed)
@ Returns: void (bx lr, leaf)
@ 
@ Side effects:
@ - [HAND_OAM_BASE + slot_index*2]: low-4-bit count field adjusted by +/- delta or cleared
@ 
@ Confidence: med. delta parameter semantic (whether count is y_offset or frame_counter) not directly stated in caller body. Upgrade: trace r1=1 meaning in caller 0x080282ac; or runtime breakpoint to capture r0/r1.
apply_delta_to_hand_oam_entry__080f90a8:
    adds r3,r1,#0x0    @ 080f90a8 0b1c
    lsls r0,r0,#0x10    @ 080f90aa 0004
    lsrs r0,r0,#0xf    @ 080f90ac c00b
    ldr r1, DWORD_080f90d0                   @ 080f90ae 0849
    adds r2,r0,r1    @ 080f90b0 4218
    ldr r0,[r2,#0x0]                         @ 080f90b2 1068
    lsls r1,r0,#0x1c    @ 080f90b4 0107
    lsrs r0,r1,#0x1c    @ 080f90b6 080f
    cmp r0,r3                                @ 080f90b8 9842
    ble LAB_080f90d4                         @ 080f90ba 0bdd
    subs r0,r0,r3    @ 080f90bc c01a
    movs r1,#0xf    @ 080f90be 0f21
    ands r0,r1    @ 080f90c0 0840
    movs r1,#0x10    @ 080f90c2 1021
    rsbs r1,r1,#0    @ 080f90c4 4942
    ldrb r3,[r2,#0x0]                        @ 080f90c6 1378
    ands r1,r3    @ 080f90c8 1940
    orrs r1,r0    @ 080f90ca 0143
    strb r1,[r2,#0x0]                        @ 080f90cc 1170
    b LAB_080f90de                           @ 080f90ce 06e0
DWORD_080f90d0:
    .word  0x02000006                     @ 080f90d0 06000002
LAB_080f90d4:
    movs r0,#0x10    @ 080f90d4 1020
    rsbs r0,r0,#0    @ 080f90d6 4042
    ldrb r1,[r2,#0x0]                        @ 080f90d8 1178
    ands r0,r1    @ 080f90da 0840
    strb r0,[r2,#0x0]                        @ 080f90dc 1070
LAB_080f90de:
    bx lr                                    @ 080f90de 7047

@ Sets bit4 (0x10=active flag) on all hand OAM entry array entries (EWRAM 0x02000006) at indices [1..count]. Reads hand_count halfword from ROM pointer 0x095b7cca; if hand_count < 1 returns immediately. Otherwise loops slot=1..hand_count: computes entry addr = base+slot*2, ORs 0x10 into [addr+0x1] high byte. Symmetric counterpart to clear_oam_active_flags_in_hand_range (0x080f9114). indeg=0.
@ 
@ Constants:
@ - HAND_OAM_BASE = 0x02000006 (EWRAM hand OAM array base)
@ - HAND_COUNT_ROM_PTR = 0x095b7cca (ROM hand entry count)
@ - ENTRY_STRIDE = 2 (bytes per entry)
@ - ACTIVE_FLAG = 0x10 (bit4)
@ - LOOP_START = 1 (starts from index 1)
@ 
@ Inputs: (none)
@ Returns: void (pop{r0};bx r0 Sub-case E)
@ 
@ Side effects:
@ - [HAND_OAM_BASE + slot*2 + 0x1] |= 0x10 (slot in [1..hand_count])
set_active_flag_all_hand_oam_slots:
    push {r4,r5,lr}                          @ 080f90e0 30b5
    movs r2,#0x1    @ 080f90e2 0122
    ldr r3, DWORD_080f910c                   @ 080f90e4 094b
    ldrh r0,[r3,#0x0]                        @ 080f90e6 1888
    cmp r2,r0                                @ 080f90e8 8242
    bhi LAB_080f9106                         @ 080f90ea 0cd8
    ldr r5, DWORD_080f9110                   @ 080f90ec 084d
    movs r4,#0x10    @ 080f90ee 1024
LAB_080f90f0:
    lsls r0,r2,#0x1    @ 080f90f0 5000
    adds r0,r0,r5    @ 080f90f2 4019
    ldrb r1,[r0,#0x1]                        @ 080f90f4 4178
    orrs r1,r4    @ 080f90f6 2143
    strb r1,[r0,#0x1]                        @ 080f90f8 4170
    adds r0,r2,#0x1    @ 080f90fa 501c
    lsls r0,r0,#0x10    @ 080f90fc 0004
    lsrs r2,r0,#0x10    @ 080f90fe 020c
    ldrh r0,[r3,#0x0]                        @ 080f9100 1888
    cmp r2,r0                                @ 080f9102 8242
    bls LAB_080f90f0                         @ 080f9104 f4d9
LAB_080f9106:
    pop {r4,r5}                              @ 080f9106 30bc
    pop {r0}                                 @ 080f9108 01bc
    bx r0                                    @ 080f910a 0047
DWORD_080f910c:
    .word  0x095b7cca                     @ 080f910c ca7c5b09
DWORD_080f9110:
    .word  0x02000006                     @ 080f9110 06000002

@ Clears active flag bits for all OAM entries in the hand card range. Called by run_campaign_step26_init_duel_puzzle_scene (0x0802752c) during duel entry initialization. Reads hand entry count from ROM pointer 0x095b7cca and upper count from EWRAM+6 (0x02000006). If count is 0 returns immediately. Otherwise loops slot index from 1 to [0x095b7cca] count: for each entry (base=0x02000006, stride=2 bytes) ANDs byte+1 with 0xee (clears bit4=0x10 and bit0=0x01), zeroing active/visible flags. Ensures all hand card sprites are hidden before new duel starts.
@ 
@ Constants:
@ - OAM_count_rom_ptr=0x095b7cca (ROM hand entry count)
@ - OAM_base=0x02000006 (EWRAM OAM hand entry array base)
@ - OAM_entry_stride=2 (bytes per entry)
@ - active_flag_mask=~0x11=0xee (clears bit4+bit0)
@ - loop_range=[1..[0x095b7cca]] (starts from slot 1)
clear_oam_active_flags_in_hand_range:
    push {r4,r5,r6,lr}                       @ 080f9114 70b5
    movs r2,#0x1    @ 080f9116 0122
    ldr r3, DWORD_080f9144                   @ 080f9118 0a4b
    ldrh r0,[r3,#0x0]                        @ 080f911a 1888
    cmp r2,r0                                @ 080f911c 8242
    bhi LAB_080f913e                         @ 080f911e 0ed8
    ldr r4, DWORD_080f9148                   @ 080f9120 094c
    movs r5,#0x11    @ 080f9122 1125
    rsbs r5,r5,#0    @ 080f9124 6d42
LAB_080f9126:
    lsls r0,r2,#0x1    @ 080f9126 5000
    adds r0,r0,r4    @ 080f9128 0019
    adds r1,r5,#0x0    @ 080f912a 291c
    ldrb r6,[r0,#0x1]                        @ 080f912c 4678
    ands r1,r6    @ 080f912e 3140
    strb r1,[r0,#0x1]                        @ 080f9130 4170
    adds r0,r2,#0x1    @ 080f9132 501c
    lsls r0,r0,#0x10    @ 080f9134 0004
    lsrs r2,r0,#0x10    @ 080f9136 020c
    ldrh r0,[r3,#0x0]                        @ 080f9138 1888
    cmp r2,r0                                @ 080f913a 8242
    bls LAB_080f9126                         @ 080f913c f3d9
LAB_080f913e:
    pop {r4,r5,r6}                           @ 080f913e 70bc
    pop {r0}                                 @ 080f9140 01bc
    bx r0                                    @ 080f9142 0047
DWORD_080f9144:
    .word  0x095b7cca                     @ 080f9144 ca7c5b09
DWORD_080f9148:
    .word  0x02000006                     @ 080f9148 06000002

@ Counts occurrences of card_id r0 across all three deck zones (main + side + extra) in EWRAM 0x02001150 region. Reads main deck count from +0x1150, iterates main data from +0x1154 (stride=2), compares against card_stats_table[card_id*0x16+0]. Then reads side deck count (+0x1151) and data (+0x11f4), then extra deck count (+0x1152) and data (+0x1212). Returns cumulative count r4. Called by card_stats module (0x080ef02c, [banlist;card_stats]).
@ 
@ Constants:
@ - DECK_BASE = 0x02000000
@ - MAIN_COUNT_OFFSET = 0x1150
@ - MAIN_DATA_OFFSET = 0x1154 (stride=2)
@ - SIDE_COUNT_OFFSET = 0x1151
@ - SIDE_DATA_OFFSET = 0x11f4
@ - EXTRA_COUNT_OFFSET = 0x1152
@ - EXTRA_DATA_OFFSET = 0x1212
@ - CARD_STATS_STRIDE = 0x16 (card_stats_table bytes per card)
count_card_in_full_deck:
    push {r4,r5,r6,r7,lr}                    @ 080f914c f0b5
    adds r5,r0,#0x0    @ 080f914e 051c
    movs r4,#0x0    @ 080f9150 0024
    ldr r1, DAT_080f91e8                     @ 080f9152 2549
    ldr r2, DAT_080f91ec                     @ 080f9154 254a
    adds r0,r1,r2    @ 080f9156 8818
    ldrb r0,[r0,#0x0]                        @ 080f9158 0078
    adds r6,r1,#0x0    @ 080f915a 0e1c
    cmp r4,r0                                @ 080f915c 8442
    bge LAB_080f9184                         @ 080f915e 11da
    ldr r7, PTR_card_stats_table_080f91f0    @ 080f9160 234f
    .hword 0x46bc    @ 080f9162 bc46
    ldr r1, DAT_080f91f4                     @ 080f9164 2349
    adds r3,r6,r1    @ 080f9166 7318
    movs r1,#0x16    @ 080f9168 1621
    adds r2,r0,#0x0    @ 080f916a 021c
LAB_080f916c:
    ldrh r7,[r3,#0x0]                        @ 080f916c 1f88
    adds r0,r7,#0x0    @ 080f916e 381c
    muls r0,r1    @ 080f9170 4843
    add r0,r12                               @ 080f9172 6044
    ldrh r0,[r0,#0x0]                        @ 080f9174 0088
    cmp r0,r5                                @ 080f9176 a842
    bne LAB_080f917c                         @ 080f9178 00d1
    adds r4,#0x1    @ 080f917a 0134
LAB_080f917c:
    adds r3,#0x2    @ 080f917c 0233
    subs r2,#0x1    @ 080f917e 013a
    cmp r2,#0x0                              @ 080f9180 002a
    bne LAB_080f916c                         @ 080f9182 f3d1
LAB_080f9184:
    ldr r1, DAT_080f91f8                     @ 080f9184 1c49
    adds r0,r6,r1    @ 080f9186 7018
    ldrb r0,[r0,#0x0]                        @ 080f9188 0078
    cmp r0,#0x0                              @ 080f918a 0028
    beq LAB_080f91b2                         @ 080f918c 11d0
    ldr r2, PTR_card_stats_table_080f91f0    @ 080f918e 184a
    .hword 0x4694    @ 080f9190 9446
    ldr r7, DAT_080f91fc                     @ 080f9192 1a4f
    adds r3,r6,r7    @ 080f9194 f319
    movs r1,#0x16    @ 080f9196 1621
    adds r2,r0,#0x0    @ 080f9198 021c
LAB_080f919a:
    ldrh r7,[r3,#0x0]                        @ 080f919a 1f88
    adds r0,r7,#0x0    @ 080f919c 381c
    muls r0,r1    @ 080f919e 4843
    add r0,r12                               @ 080f91a0 6044
    ldrh r0,[r0,#0x0]                        @ 080f91a2 0088
    cmp r0,r5                                @ 080f91a4 a842
    bne LAB_080f91aa                         @ 080f91a6 00d1
    adds r4,#0x1    @ 080f91a8 0134
LAB_080f91aa:
    adds r3,#0x2    @ 080f91aa 0233
    subs r2,#0x1    @ 080f91ac 013a
    cmp r2,#0x0                              @ 080f91ae 002a
    bne LAB_080f919a                         @ 080f91b0 f3d1
LAB_080f91b2:
    ldr r1, DAT_080f9200                     @ 080f91b2 1349
    adds r0,r6,r1    @ 080f91b4 7018
    ldrb r0,[r0,#0x0]                        @ 080f91b6 0078
    cmp r0,#0x0                              @ 080f91b8 0028
    beq LAB_080f91de                         @ 080f91ba 10d0
    ldr r7, PTR_card_stats_table_080f91f0    @ 080f91bc 0c4f
    ldr r2, DAT_080f9204                     @ 080f91be 114a
    adds r1,r6,r2    @ 080f91c0 b118
    movs r3,#0x16    @ 080f91c2 1623
    adds r2,r0,#0x0    @ 080f91c4 021c
LAB_080f91c6:
    ldrh r6,[r1,#0x0]                        @ 080f91c6 0e88
    adds r0,r6,#0x0    @ 080f91c8 301c
    muls r0,r3    @ 080f91ca 5843
    adds r0,r0,r7    @ 080f91cc c019
    ldrh r0,[r0,#0x0]                        @ 080f91ce 0088
    cmp r0,r5                                @ 080f91d0 a842
    bne LAB_080f91d6                         @ 080f91d2 00d1
    adds r4,#0x1    @ 080f91d4 0134
LAB_080f91d6:
    adds r1,#0x2    @ 080f91d6 0231
    subs r2,#0x1    @ 080f91d8 013a
    cmp r2,#0x0                              @ 080f91da 002a
    bne LAB_080f91c6                         @ 080f91dc f3d1
LAB_080f91de:
    adds r0,r4,#0x0    @ 080f91de 201c
    pop {r4,r5,r6,r7}                        @ 080f91e0 f0bc
    pop {r1}                                 @ 080f91e2 02bc
    bx r1                                    @ 080f91e4 0847
    .zero  0x2
DAT_080f91e8:
    .word  0x02000000                     @ 080f91e8 00000002
DAT_080f91ec:
    .word  0x00001150                     @ 080f91ec 50110000
PTR_card_stats_table_080f91f0:
    .word  card_stats_table               @ 080f91f0 b8698109
DAT_080f91f4:
    .word  0x00001154                     @ 080f91f4 54110000
DAT_080f91f8:
    .word  0x00001151                     @ 080f91f8 51110000
DAT_080f91fc:
    .word  0x000011f4                     @ 080f91fc f4110000
DAT_080f9200:
    .word  0x00001152                     @ 080f9200 52110000
DAT_080f9204:
    .word  0x00001212                     @ 080f9204 12120000

@ Counts occurrences of card_id r0 in main deck and extra deck only (excluding side deck). Two-zone version of count_card_in_full_deck (0x080f914c): iterates main deck (+0x1150 count, +0x1154 data, stride=2) and extra deck (+0x1152 count, +0x1212 data); compares against card_stats_table[card_id*0x16+0]. Returns two-zone cumulative count. indeg=1, called by card_stats module (0x080e3ee8, [banlist;card_ids;card_stats]).
@ 
@ Constants:
@ - DECK_BASE = 0x02000000
@ - MAIN_COUNT_OFFSET = 0x1150
@ - MAIN_DATA_OFFSET = 0x1154 (MAIN_COUNT_OFFSET + 4)
@ - EXTRA_COUNT_OFFSET = 0x1152
@ - EXTRA_DATA_OFFSET = 0x1212
@ - CARD_STATS_STRIDE = 0x16
count_card_in_main_extra_deck:
    push {r4,r5,r6,r7,lr}                    @ 080f9208 f0b5
    adds r5,r0,#0x0    @ 080f920a 051c
    movs r4,#0x0    @ 080f920c 0024
    ldr r1, DAT_080f9274                     @ 080f920e 1949
    ldr r2, DAT_080f9278                     @ 080f9210 194a
    adds r0,r1,r2    @ 080f9212 8818
    ldrb r0,[r0,#0x0]                        @ 080f9214 0078
    cmp r4,r0                                @ 080f9216 8442
    bge LAB_080f923e                         @ 080f9218 11da
    ldr r7, PTR_card_stats_table_080f927c    @ 080f921a 184f
    .hword 0x46bc    @ 080f921c bc46
    adds r2,#0x4    @ 080f921e 0432
    adds r3,r1,r2    @ 080f9220 8b18
    movs r6,#0x16    @ 080f9222 1626
    adds r2,r0,#0x0    @ 080f9224 021c
LAB_080f9226:
    ldrh r7,[r3,#0x0]                        @ 080f9226 1f88
    adds r0,r7,#0x0    @ 080f9228 381c
    muls r0,r6    @ 080f922a 7043
    add r0,r12                               @ 080f922c 6044
    ldrh r0,[r0,#0x0]                        @ 080f922e 0088
    cmp r0,r5                                @ 080f9230 a842
    bne LAB_080f9236                         @ 080f9232 00d1
    adds r4,#0x1    @ 080f9234 0134
LAB_080f9236:
    adds r3,#0x2    @ 080f9236 0233
    subs r2,#0x1    @ 080f9238 013a
    cmp r2,#0x0                              @ 080f923a 002a
    bne LAB_080f9226                         @ 080f923c f3d1
LAB_080f923e:
    ldr r2, DAT_080f9280                     @ 080f923e 104a
    adds r0,r1,r2    @ 080f9240 8818
    ldrb r0,[r0,#0x0]                        @ 080f9242 0078
    cmp r0,#0x0                              @ 080f9244 0028
    beq LAB_080f926a                         @ 080f9246 10d0
    ldr r6, PTR_card_stats_table_080f927c    @ 080f9248 0c4e
    ldr r7, DAT_080f9284                     @ 080f924a 0e4f
    adds r1,r1,r7    @ 080f924c c919
    movs r3,#0x16    @ 080f924e 1623
    adds r2,r0,#0x0    @ 080f9250 021c
LAB_080f9252:
    ldrh r7,[r1,#0x0]                        @ 080f9252 0f88
    adds r0,r7,#0x0    @ 080f9254 381c
    muls r0,r3    @ 080f9256 5843
    adds r0,r0,r6    @ 080f9258 8019
    ldrh r0,[r0,#0x0]                        @ 080f925a 0088
    cmp r0,r5                                @ 080f925c a842
    bne LAB_080f9262                         @ 080f925e 00d1
    adds r4,#0x1    @ 080f9260 0134
LAB_080f9262:
    adds r1,#0x2    @ 080f9262 0231
    subs r2,#0x1    @ 080f9264 013a
    cmp r2,#0x0                              @ 080f9266 002a
    bne LAB_080f9252                         @ 080f9268 f3d1
LAB_080f926a:
    adds r0,r4,#0x0    @ 080f926a 201c
    pop {r4,r5,r6,r7}                        @ 080f926c f0bc
    pop {r1}                                 @ 080f926e 02bc
    bx r1                                    @ 080f9270 0847
    .zero  0x2
DAT_080f9274:
    .word  0x02000000                     @ 080f9274 00000002
DAT_080f9278:
    .word  0x00001150                     @ 080f9278 50110000
PTR_card_stats_table_080f927c:
    .word  card_stats_table               @ 080f927c b8698109
DAT_080f9280:
    .word  0x00001152                     @ 080f9280 52110000
DAT_080f9284:
    .word  0x00001212                     @ 080f9284 12120000

@ Copies deck slot data from src slot r1 to dst slot r0. Computes byte offsets using formula 280*n (lsls#3+adds+lsls#2-subs+lsls#3). Copies three flag bytes at +0x1268, +0x1269, +0x126a, then copies 80 card-slot halfwords (offset +0x130c, stride=2) via inner loop. Calls init_puzzle_wram_and_checksum after copy. indeg=0, runtime call.
@ 
@ Constants:
@ - DECK_BASE = 0x02000000
@ - SLOT_STRIDE = 280 (0x118, computed by 5-step shift sequence)
@ - FLAG0_OFFSET = 0x1268
@ - FLAG1_OFFSET = 0x1269
@ - FLAG2_OFFSET = 0x126a
@ - CARD_DATA_OFFSET = 0x130c (DAT_080f930c)
@ - CARD_DATA_COUNT = 80 (cmp r7,#0x4f; ble loop -> indices 0..0x4f)
copy_deck_slot_data:
    push {r4,r5,r6,r7,lr}                    @ 080f9288 f0b5
    ldr r6, DAT_080f92fc                     @ 080f928a 1c4e
    lsls r3,r0,#0x3    @ 080f928c c300
    adds r3,r3,r0    @ 080f928e 1b18
    lsls r3,r3,#0x2    @ 080f9290 9b00
    subs r3,r3,r0    @ 080f9292 1b1a
    lsls r3,r3,#0x3    @ 080f9294 db00
    adds r5,r3,r6    @ 080f9296 9d19
    lsls r2,r1,#0x3    @ 080f9298 ca00
    adds r2,r2,r1    @ 080f929a 5218
    lsls r2,r2,#0x2    @ 080f929c 9200
    subs r2,r2,r1    @ 080f929e 521a
    lsls r2,r2,#0x3    @ 080f92a0 d200
    adds r4,r2,r6    @ 080f92a2 9419
    ldr r0, DAT_080f9300                     @ 080f92a4 1648
    adds r1,r4,r0    @ 080f92a6 2118
    ldrb r1,[r1,#0x0]                        @ 080f92a8 0978
    adds r0,r5,r0    @ 080f92aa 2818
    strb r1,[r0,#0x0]                        @ 080f92ac 0170
    ldr r0, DAT_080f9304                     @ 080f92ae 1548
    adds r1,r4,r0    @ 080f92b0 2118
    ldrb r1,[r1,#0x0]                        @ 080f92b2 0978
    adds r0,r5,r0    @ 080f92b4 2818
    strb r1,[r0,#0x0]                        @ 080f92b6 0170
    ldr r0, DAT_080f9308                     @ 080f92b8 1348
    adds r4,r4,r0    @ 080f92ba 2418
    ldrb r1,[r4,#0x0]                        @ 080f92bc 2178
    adds r5,r5,r0    @ 080f92be 2d18
    strb r1,[r5,#0x0]                        @ 080f92c0 2970
    movs r7,#0x0    @ 080f92c2 0027
    adds r0,#0x2    @ 080f92c4 0230
    adds r1,r6,r0    @ 080f92c6 3118
    adds r5,r3,r1    @ 080f92c8 5d18
    ldr r4, DAT_080f930c                     @ 080f92ca 104c
    adds r0,r6,r4    @ 080f92cc 3019
    adds r4,r2,r0    @ 080f92ce 1418
    adds r2,r2,r1    @ 080f92d0 5218
    ldr r0, DAT_080f930c                     @ 080f92d2 0e48
    adds r3,r3,r0    @ 080f92d4 1b18
    adds r3,r3,r6    @ 080f92d6 9b19
LAB_080f92d8:
    ldrh r0,[r2,#0x0]                        @ 080f92d8 1088
    strh r0,[r5,#0x0]                        @ 080f92da 2880
    ldrh r0,[r4,#0x0]                        @ 080f92dc 2088
    strh r0,[r3,#0x0]                        @ 080f92de 1880
    ldrh r0,[r4,#0x1e]                       @ 080f92e0 e08b
    strh r0,[r3,#0x1e]                       @ 080f92e2 d883
    adds r5,#0x2    @ 080f92e4 0235
    adds r3,#0x2    @ 080f92e6 0233
    adds r4,#0x2    @ 080f92e8 0234
    adds r2,#0x2    @ 080f92ea 0232
    adds r7,#0x1    @ 080f92ec 0137
    cmp r7,#0x4f                             @ 080f92ee 4f2f
    ble LAB_080f92d8                         @ 080f92f0 f2dd
    bl init_puzzle_wram_and_checksum         @ 080f92f2 00f0b9fc
    pop {r4,r5,r6,r7}                        @ 080f92f6 f0bc
    pop {r0}                                 @ 080f92f8 01bc
    bx r0                                    @ 080f92fa 0047
DAT_080f92fc:
    .word  0x02000000                     @ 080f92fc 00000002
DAT_080f9300:
    .word  0x00001268                     @ 080f9300 68120000
DAT_080f9304:
    .word  0x00001269                     @ 080f9304 69120000
DAT_080f9308:
    .word  0x0000126a                     @ 080f9308 6a120000
DAT_080f930c:
    .word  0x0000130c                     @ 080f930c 0c130000

@ Clears the three flag bytes of deck slot r0. Uses same 280*n offset formula as copy_deck_slot_data (0x080f9288). Writes 0 to +0x1268, +0x1269, +0x126a (strb each), then calls init_puzzle_wram_and_checksum. Short function (~15 instructions); does not copy card_data region. indeg=0, runtime call.
@ 
@ Constants:
@ - DECK_BASE = 0x02000000
@ - SLOT_STRIDE = 280
@ - FLAG0_OFFSET = 0x1268
@ - FLAG1_OFFSET = 0x1269
@ - FLAG2_OFFSET = 0x126a
clear_deck_slot_data:
    push {lr}                                @ 080f9310 00b5
    ldr r2, DAT_080f933c                     @ 080f9312 0a4a
    lsls r1,r0,#0x3    @ 080f9314 c100
    adds r1,r1,r0    @ 080f9316 0918
    lsls r1,r1,#0x2    @ 080f9318 8900
    subs r1,r1,r0    @ 080f931a 091a
    lsls r1,r1,#0x3    @ 080f931c c900
    adds r1,r1,r2    @ 080f931e 8918
    ldr r2, DAT_080f9340                     @ 080f9320 074a
    adds r0,r1,r2    @ 080f9322 8818
    movs r2,#0x0    @ 080f9324 0022
    strb r2,[r0,#0x0]                        @ 080f9326 0270
    ldr r3, DAT_080f9344                     @ 080f9328 064b
    adds r0,r1,r3    @ 080f932a c818
    strb r2,[r0,#0x0]                        @ 080f932c 0270
    ldr r0, DAT_080f9348                     @ 080f932e 0648
    adds r1,r1,r0    @ 080f9330 0918
    strb r2,[r1,#0x0]                        @ 080f9332 0a70
    bl init_puzzle_wram_and_checksum         @ 080f9334 00f098fc
    pop {r0}                                 @ 080f9338 01bc
    bx r0                                    @ 080f933a 0047
DAT_080f933c:
    .word  0x02000000                     @ 080f933c 00000002
DAT_080f9340:
    .word  0x00001268                     @ 080f9340 68120000
DAT_080f9344:
    .word  0x00001269                     @ 080f9344 69120000
DAT_080f9348:
    .word  0x0000126a                     @ 080f9348 6a120000

@ Counts occurrences of card_id r1 in the hand list of deck slot r0. Guards: if slot_index > 0x3b (59) returns 0. Computes EWRAM offset via 280*n formula, reads [slot+0x126a]=hand_card_count(u8), iterates hand entries at [slot+0x132a] (stride=2, comparing ldrh against r1=card_id), accumulates count in r5, returns r5. Two callers (0x080f93c0 and 0x080f943c) use different slot field offsets (0x1268/0x126c and 0x130c/0x130c+4).
@ 
@ Constants:
@ - DECK_BASE = 0x02000000
@ - SLOT_STRIDE = 280
@ - HAND_COUNT_OFFSET = 0x126a (DAT_080f93ac)
@ - HAND_DATA_OFFSET = 0x132a (DAT_080f93b0)
@ - MAX_SLOT = 0x3b (59; out-of-range returns 0)
count_card_in_slot_hand:
    push {r4,r5,r6,r7,lr}                    @ 080f934c f0b5
    .hword 0x4647    @ 080f934e 4746
    push {r7}                                @ 080f9350 80b4
    adds r3,r0,#0x0    @ 080f9352 031c
    lsls r1,r1,#0x10    @ 080f9354 0904
    lsrs r7,r1,#0x10    @ 080f9356 0f0c
    cmp r3,#0x3b                             @ 080f9358 3b2b
    bhi LAB_080f93b4                         @ 080f935a 2bd8
    movs r5,#0x0    @ 080f935c 0025
    movs r4,#0x0    @ 080f935e 0024
    ldr r6, DAT_080f93a8                     @ 080f9360 114e
    lsls r2,r3,#0x3    @ 080f9362 da00
    adds r0,r2,r3    @ 080f9364 d018
    lsls r0,r0,#0x2    @ 080f9366 8000
    subs r0,r0,r3    @ 080f9368 c01a
    lsls r0,r0,#0x3    @ 080f936a c000
    adds r0,r0,r6    @ 080f936c 8019
    ldr r1, DAT_080f93ac                     @ 080f936e 0f49
    adds r0,r0,r1    @ 080f9370 4018
    ldrb r0,[r0,#0x0]                        @ 080f9372 0078
    cmp r5,r0                                @ 080f9374 8542
    bge LAB_080f93a2                         @ 080f9376 14da
    ldr r0, DAT_080f93b0                     @ 080f9378 0d48
    adds r0,r0,r6    @ 080f937a 8019
    .hword 0x4680    @ 080f937c 8046
    .hword 0x468c    @ 080f937e 8c46
LAB_080f9380:
    lsls r1,r4,#0x1    @ 080f9380 6100
    adds r0,r2,r3    @ 080f9382 d018
    lsls r0,r0,#0x2    @ 080f9384 8000
    subs r0,r0,r3    @ 080f9386 c01a
    lsls r0,r0,#0x3    @ 080f9388 c000
    adds r1,r1,r0    @ 080f938a 0918
    add r1,r8                                @ 080f938c 4144
    ldrh r1,[r1,#0x0]                        @ 080f938e 0988
    cmp r1,r7                                @ 080f9390 b942
    bne LAB_080f9396                         @ 080f9392 00d1
    adds r5,#0x1    @ 080f9394 0135
LAB_080f9396:
    adds r4,#0x1    @ 080f9396 0134
    adds r0,r0,r6    @ 080f9398 8019
    add r0,r12                               @ 080f939a 6044
    ldrb r0,[r0,#0x0]                        @ 080f939c 0078
    cmp r4,r0                                @ 080f939e 8442
    blt LAB_080f9380                         @ 080f93a0 eedb
LAB_080f93a2:
    adds r0,r5,#0x0    @ 080f93a2 281c
    b LAB_080f93b6                           @ 080f93a4 07e0
    .zero  0x2
DAT_080f93a8:
    .word  0x02000000                     @ 080f93a8 00000002
DAT_080f93ac:
    .word  0x0000126a                     @ 080f93ac 6a120000
DAT_080f93b0:
    .word  0x0000132a                     @ 080f93b0 2a130000
LAB_080f93b4:
    movs r0,#0x0    @ 080f93b4 0020
LAB_080f93b6:
    pop {r3}                                 @ 080f93b6 08bc
    .hword 0x4698    @ 080f93b8 9846
    pop {r4,r5,r6,r7}                        @ 080f93ba f0bc
    pop {r1}                                 @ 080f93bc 02bc
    bx r1                                    @ 080f93be 0847

@ Counts occurrences of card_id in the deck Zone A (spell/trap area, offset 0x1268/0x126c) of the specified puzzle slot. r0=slot_index [0..0x3b], r1=card_id. If slot_index > 0x3b, delegates to count_card_in_slot_hand for hand zone. Otherwise computes slot EWRAM base (0x02000000 + slot*280); reads Zone A count from [base+0x1268]; reads Zone A data array from [base+0x126c] (stride=2); compares card_id entry by entry, increments counter on match. Returns r0=hit count. Symmetric with count_card_in_slot_deck_zone_b (0x080f943c).
@ 
@ Constants:
@ - SLOT_BASE = 0x02000000 (EWRAM)
@ - SLOT_STRIDE = 280 (slot_index * 280)
@ - ZONE_A_COUNT_OFFSET = 0x1268
@ - ZONE_A_DATA_OFFSET = 0x126c
@ - SLOT_MAX = 0x3b (slot_index [0..59])
@ - CARD_ENTRY_STRIDE = 2 (halfword per entry)
@ 
@ Inputs: r0=slot_index [0..0x3b=59] (>0x3b delegates to hand handler), r1=card_id [1..0x1431]
@ Returns: r0=hit count [0..zone_count] (Sub-case E: adds r0,r6,#0 independent assign then pass-through)
@ 
@ Side effects: (read-only, no external writes)
count_card_in_slot_deck_zone_a:
    push {r4,r5,r6,r7,lr}                    @ 080f93c0 f0b5
    .hword 0x4647    @ 080f93c2 4746
    push {r7}                                @ 080f93c4 80b4
    adds r2,r0,#0x0    @ 080f93c6 021c
    lsls r1,r1,#0x10    @ 080f93c8 0904
    lsrs r5,r1,#0x10    @ 080f93ca 0d0c
    cmp r2,#0x3b                             @ 080f93cc 3b2a
    bhi LAB_080f9428                         @ 080f93ce 2bd8
    movs r6,#0x0    @ 080f93d0 0026
    movs r4,#0x0    @ 080f93d2 0024
    ldr r7, DAT_080f941c                     @ 080f93d4 114f
    lsls r3,r2,#0x3    @ 080f93d6 d300
    adds r0,r3,r2    @ 080f93d8 9818
    lsls r0,r0,#0x2    @ 080f93da 8000
    subs r0,r0,r2    @ 080f93dc 801a
    lsls r0,r0,#0x3    @ 080f93de c000
    adds r0,r0,r7    @ 080f93e0 c019
    ldr r1, DAT_080f9420                     @ 080f93e2 0f49
    adds r0,r0,r1    @ 080f93e4 4018
    ldrb r0,[r0,#0x0]                        @ 080f93e6 0078
    cmp r6,r0                                @ 080f93e8 8642
    bge LAB_080f9416                         @ 080f93ea 14da
    ldr r0, DAT_080f9424                     @ 080f93ec 0d48
    adds r0,r0,r7    @ 080f93ee c019
    .hword 0x4680    @ 080f93f0 8046
    .hword 0x468c    @ 080f93f2 8c46
LAB_080f93f4:
    lsls r1,r4,#0x1    @ 080f93f4 6100
    adds r0,r3,r2    @ 080f93f6 9818
    lsls r0,r0,#0x2    @ 080f93f8 8000
    subs r0,r0,r2    @ 080f93fa 801a
    lsls r0,r0,#0x3    @ 080f93fc c000
    adds r1,r1,r0    @ 080f93fe 0918
    add r1,r8                                @ 080f9400 4144
    ldrh r1,[r1,#0x0]                        @ 080f9402 0988
    cmp r1,r5                                @ 080f9404 a942
    bne LAB_080f940a                         @ 080f9406 00d1
    adds r6,#0x1    @ 080f9408 0136
LAB_080f940a:
    adds r4,#0x1    @ 080f940a 0134
    adds r0,r0,r7    @ 080f940c c019
    add r0,r12                               @ 080f940e 6044
    ldrb r0,[r0,#0x0]                        @ 080f9410 0078
    cmp r4,r0                                @ 080f9412 8442
    blt LAB_080f93f4                         @ 080f9414 eedb
LAB_080f9416:
    adds r0,r6,#0x0    @ 080f9416 301c
    b LAB_080f9430                           @ 080f9418 0ae0
    .zero  0x2
DAT_080f941c:
    .word  0x02000000                     @ 080f941c 00000002
DAT_080f9420:
    .word  0x00001268                     @ 080f9420 68120000
DAT_080f9424:
    .word  0x0000126c                     @ 080f9424 6c120000
LAB_080f9428:
    adds r0,r2,#0x0    @ 080f9428 101c
    adds r1,r5,#0x0    @ 080f942a 291c
    bl count_card_in_slot_hand               @ 080f942c fff78eff
LAB_080f9430:
    pop {r3}                                 @ 080f9430 08bc
    .hword 0x4698    @ 080f9432 9846
    pop {r4,r5,r6,r7}                        @ 080f9434 f0bc
    pop {r1}                                 @ 080f9436 02bc
    bx r1                                    @ 080f9438 0847
    .zero  0x2

@ Counts occurrences of card_id in the deck Zone B (monster area, offset 0x1269/0x130c) of the specified puzzle slot. r0=slot_index [0..0x3b], r1=card_id. If slot_index > 0x3b, delegates to count_card_in_slot_hand. Otherwise computes slot EWRAM base (0x02000000 + slot*280); reads Zone B count from [base+0x1269]; reads Zone B data array from [base+0x130c] (stride=2); compares card_id entry by entry, increments counter on match. Returns r0=hit count. Symmetric with count_card_in_slot_deck_zone_a (0x080f93c0); only difference is zone offset.
@ 
@ Constants:
@ - SLOT_BASE = 0x02000000 (EWRAM)
@ - SLOT_STRIDE = 280
@ - ZONE_B_COUNT_OFFSET = 0x1269
@ - ZONE_B_DATA_OFFSET = 0x130c
@ - SLOT_MAX = 0x3b (slot_index [0..59])
@ - CARD_ENTRY_STRIDE = 2
@ 
@ Inputs: r0=slot_index [0..0x3b=59] (>0x3b delegates to hand handler), r1=card_id [1..0x1431]
@ Returns: r0=hit count [0..zone_count] (Sub-case E: adds r0,r6 independent assign then pass-through)
@ 
@ Side effects: (read-only, no external writes)
count_card_in_slot_deck_zone_b:
    push {r4,r5,r6,r7,lr}                    @ 080f943c f0b5
    .hword 0x4647    @ 080f943e 4746
    push {r7}                                @ 080f9440 80b4
    adds r2,r0,#0x0    @ 080f9442 021c
    lsls r1,r1,#0x10    @ 080f9444 0904
    lsrs r5,r1,#0x10    @ 080f9446 0d0c
    cmp r2,#0x3b                             @ 080f9448 3b2a
    bhi LAB_080f94a4                         @ 080f944a 2bd8
    movs r6,#0x0    @ 080f944c 0026
    movs r4,#0x0    @ 080f944e 0024
    ldr r7, DWORD_080f9498                   @ 080f9450 114f
    lsls r3,r2,#0x3    @ 080f9452 d300
    adds r0,r3,r2    @ 080f9454 9818
    lsls r0,r0,#0x2    @ 080f9456 8000
    subs r0,r0,r2    @ 080f9458 801a
    lsls r0,r0,#0x3    @ 080f945a c000
    adds r0,r0,r7    @ 080f945c c019
    ldr r1, DWORD_080f949c                   @ 080f945e 0f49
    adds r0,r0,r1    @ 080f9460 4018
    ldrb r0,[r0,#0x0]                        @ 080f9462 0078
    cmp r6,r0                                @ 080f9464 8642
    bge LAB_080f9492                         @ 080f9466 14da
    ldr r0, DWORD_080f94a0                   @ 080f9468 0d48
    adds r0,r0,r7    @ 080f946a c019
    .hword 0x4680    @ 080f946c 8046
    .hword 0x468c    @ 080f946e 8c46
LAB_080f9470:
    lsls r1,r4,#0x1    @ 080f9470 6100
    adds r0,r3,r2    @ 080f9472 9818
    lsls r0,r0,#0x2    @ 080f9474 8000
    subs r0,r0,r2    @ 080f9476 801a
    lsls r0,r0,#0x3    @ 080f9478 c000
    adds r1,r1,r0    @ 080f947a 0918
    add r1,r8                                @ 080f947c 4144
    ldrh r1,[r1,#0x0]                        @ 080f947e 0988
    cmp r1,r5                                @ 080f9480 a942
    bne LAB_080f9486                         @ 080f9482 00d1
    adds r6,#0x1    @ 080f9484 0136
LAB_080f9486:
    adds r4,#0x1    @ 080f9486 0134
    adds r0,r0,r7    @ 080f9488 c019
    add r0,r12                               @ 080f948a 6044
    ldrb r0,[r0,#0x0]                        @ 080f948c 0078
    cmp r4,r0                                @ 080f948e 8442
    blt LAB_080f9470                         @ 080f9490 eedb
LAB_080f9492:
    adds r0,r6,#0x0    @ 080f9492 301c
    b LAB_080f94ac                           @ 080f9494 0ae0
    .zero  0x2
DWORD_080f9498:
    .word  0x02000000                     @ 080f9498 00000002
DWORD_080f949c:
    .word  0x00001269                     @ 080f949c 69120000
DWORD_080f94a0:
    .word  0x0000130c                     @ 080f94a0 0c130000
LAB_080f94a4:
    adds r0,r2,#0x0    @ 080f94a4 101c
    adds r1,r5,#0x0    @ 080f94a6 291c
    bl count_card_in_slot_hand               @ 080f94a8 fff750ff
LAB_080f94ac:
    pop {r3}                                 @ 080f94ac 08bc
    .hword 0x4698    @ 080f94ae 9846
    pop {r4,r5,r6,r7}                        @ 080f94b0 f0bc
    pop {r1}                                 @ 080f94b2 02bc
    bx r1                                    @ 080f94b4 0847
    .zero  0x2

@ Inserts a card (card_id) into the deck of the specified puzzle slot, stored by card type in the appropriate zone. r0=slot_index, r1=card_id. Returns 0 immediately if card_id==0. Calls check_card_type_is_spell: if spell/trap, checks Zone A+C combined capacity <= 0x4f, appends card_id to [base+0x132a] array, increments [base+0x126a] Zone C count. Otherwise (monster etc.), checks Zone A+B combined capacity <= 0x4f, appends card_id to [base+0x126c] array, increments [base+0x1268] Zone A count. Returns r0=1 on success, 0 on full or invalid card. No checksum update (distinguishes from insert_card_to_slot_deck_with_checksum, 0x080f9564).
@ 
@ Constants:
@ - SLOT_BASE = 0x02000000 (EWRAM)
@ - SLOT_STRIDE = 280
@ - ZONE_A_COUNT = 0x1268, ZONE_A_DATA = 0x126c
@ - ZONE_C_COUNT = 0x126a, ZONE_C_DATA = 0x132a
@ - DECK_CAP = 0x4f (79, maximum capacity limit)
@ - CARD_ENTRY_STRIDE = 2 (halfword)
@ 
@ Inputs: r0=slot_index [0..0x3b], r1=card_id [1..0x1431] (0=invalid, immediate fail; max index 0x1431)
@ Returns: r0=1 (insert success) or 0 (fail: full/card_id==0) (Sub-case E: movs r0,#1/#0 then pass-through)
@ 
@ Side effects:
@ - spell/trap path: [SLOT_BASE+slot*280+0x126a] += 1; [SLOT_BASE+slot*280+0x132a + old_count_c*2] := card_id
@ - monster path: [SLOT_BASE+slot*280+0x1268] += 1; [SLOT_BASE+slot*280+0x126c + old_count_a*2] := card_id
insert_card_to_slot_deck:
    push {r4,r5,r6,lr}                       @ 080f94b8 70b5
    adds r4,r0,#0x0    @ 080f94ba 041c
    lsls r1,r1,#0x10    @ 080f94bc 0904
    lsrs r5,r1,#0x10    @ 080f94be 0d0c
    adds r6,r5,#0x0    @ 080f94c0 2e1c
    cmp r5,#0x0                              @ 080f94c2 002d
    beq LAB_080f955c                         @ 080f94c4 4ad0
    adds r0,r5,#0x0    @ 080f94c6 281c
    bl check_card_type_is_spell              @ 080f94c8 51f77efc
    cmp r0,#0x0                              @ 080f94cc 0028
    beq LAB_080f9514                         @ 080f94ce 21d0
    ldr r6, DWORD_080f9508                   @ 080f94d0 0d4e
    lsls r0,r4,#0x3    @ 080f94d2 e000
    adds r0,r0,r4    @ 080f94d4 0019
    lsls r0,r0,#0x2    @ 080f94d6 8000
    subs r0,r0,r4    @ 080f94d8 001b
    lsls r4,r0,#0x3    @ 080f94da c400
    adds r0,r4,r6    @ 080f94dc a019
    ldr r2, DWORD_080f950c                   @ 080f94de 0b4a
    adds r1,r0,r2    @ 080f94e0 8118
    adds r2,#0x2    @ 080f94e2 0232
    adds r3,r0,r2    @ 080f94e4 8318
    ldrb r2,[r3,#0x0]                        @ 080f94e6 1a78
    ldrb r1,[r1,#0x0]                        @ 080f94e8 0978
    adds r0,r1,r2    @ 080f94ea 8818
    cmp r0,#0x4f                             @ 080f94ec 4f28
    bgt LAB_080f955c                         @ 080f94ee 35dc
    lsls r0,r2,#0x1    @ 080f94f0 5000
    adds r0,r0,r4    @ 080f94f2 0019
    ldr r2, DWORD_080f9510                   @ 080f94f4 064a
    adds r1,r6,r2    @ 080f94f6 b118
    adds r0,r0,r1    @ 080f94f8 4018
    strh r5,[r0,#0x0]                        @ 080f94fa 0580
    ldrb r0,[r3,#0x0]                        @ 080f94fc 1878
    adds r0,#0x1    @ 080f94fe 0130
    strb r0,[r3,#0x0]                        @ 080f9500 1870
    movs r0,#0x1    @ 080f9502 0120
    b LAB_080f955e                           @ 080f9504 2be0
    .zero  0x2
DWORD_080f9508:
    .word  0x02000000                     @ 080f9508 00000002
DWORD_080f950c:
    .word  0x00001268                     @ 080f950c 68120000
DWORD_080f9510:
    .word  0x0000132a                     @ 080f9510 2a130000
LAB_080f9514:
    ldr r1, DWORD_080f954c                   @ 080f9514 0d49
    lsls r0,r4,#0x3    @ 080f9516 e000
    adds r0,r0,r4    @ 080f9518 0019
    lsls r0,r0,#0x2    @ 080f951a 8000
    subs r0,r0,r4    @ 080f951c 001b
    lsls r4,r0,#0x3    @ 080f951e c400
    adds r0,r4,r1    @ 080f9520 6018
    ldr r3, DWORD_080f9550                   @ 080f9522 0b4b
    adds r2,r0,r3    @ 080f9524 c218
    ldrb r3,[r2,#0x0]                        @ 080f9526 1378
    ldr r5, DWORD_080f9554                   @ 080f9528 0a4d
    adds r0,r0,r5    @ 080f952a 4019
    ldrb r0,[r0,#0x0]                        @ 080f952c 0078
    adds r0,r0,r3    @ 080f952e c018
    cmp r0,#0x4f                             @ 080f9530 4f28
    bgt LAB_080f955c                         @ 080f9532 13dc
    lsls r0,r3,#0x1    @ 080f9534 5800
    adds r0,r0,r4    @ 080f9536 0019
    ldr r3, DWORD_080f9558                   @ 080f9538 074b
    adds r1,r1,r3    @ 080f953a c918
    adds r0,r0,r1    @ 080f953c 4018
    strh r6,[r0,#0x0]                        @ 080f953e 0680
    ldrb r0,[r2,#0x0]                        @ 080f9540 1078
    adds r0,#0x1    @ 080f9542 0130
    strb r0,[r2,#0x0]                        @ 080f9544 1070
    movs r0,#0x1    @ 080f9546 0120
    b LAB_080f955e                           @ 080f9548 09e0
    .zero  0x2
DWORD_080f954c:
    .word  0x02000000                     @ 080f954c 00000002
DWORD_080f9550:
    .word  0x00001268                     @ 080f9550 68120000
DWORD_080f9554:
    .word  0x0000126a                     @ 080f9554 6a120000
DWORD_080f9558:
    .word  0x0000126c                     @ 080f9558 6c120000
LAB_080f955c:
    movs r0,#0x0    @ 080f955c 0020
LAB_080f955e:
    pop {r4,r5,r6}                           @ 080f955e 70bc
    pop {r1}                                 @ 080f9560 02bc
    bx r1                                    @ 080f9562 0847

@ Inserts a card into the deck of the specified puzzle slot, then calls init_puzzle_wram_and_checksum to update the checksum on successful insert. Logic identical to insert_card_to_slot_deck (0x080f94b8): card_id==0 returns 0; check_card_type_is_spell partitions by type; spell/trap appended to Zone C (0x126a/0x132a), monster appended to Zone A (0x1268/0x126c); capacity limit 0x4f. Only difference is the additional init_puzzle_wram_and_checksum call at the end of the success path. Returns 1 on success, 0 on failure.
@ 
@ Constants:
@ - SLOT_BASE = 0x02000000 (EWRAM)
@ - SLOT_STRIDE = 280
@ - ZONE_A_COUNT = 0x1268, ZONE_A_DATA = 0x126c
@ - ZONE_C_COUNT = 0x126a, ZONE_C_DATA = 0x132a
@ - ZONE_B_COUNT = 0x1269, ZONE_B_DATA = 0x130c
@ - DECK_CAP = 0x4f (79)
@ - CARD_ENTRY_STRIDE = 2
@ 
@ Inputs: r0=slot_index [0..0x3b], r1=card_id [1..0x1431] (0=invalid; max index 0x1431)
@ Returns: r0=1 (insert success) or 0 (fail) (Sub-case E: movs r0,#1/#0 then pass-through)
@ 
@ Side effects:
@ - spell/trap path: [SLOT_BASE+slot*280+0x126a] += 1; [+0x132a + old_count*2] := card_id
@ - monster path: [SLOT_BASE+slot*280+0x1268] += 1; [+0x126c + old_count*2] := card_id
@ - on success: init_puzzle_wram_and_checksum global update
insert_card_to_slot_deck_with_checksum:
    push {r4,r5,r6,lr}                       @ 080f9564 70b5
    adds r4,r0,#0x0    @ 080f9566 041c
    lsls r1,r1,#0x10    @ 080f9568 0904
    lsrs r5,r1,#0x10    @ 080f956a 0d0c
    adds r6,r5,#0x0    @ 080f956c 2e1c
    cmp r5,#0x0                              @ 080f956e 002d
    beq LAB_080f95fc                         @ 080f9570 44d0
    adds r0,r5,#0x0    @ 080f9572 281c
    bl check_card_type_is_spell              @ 080f9574 51f728fc
    cmp r0,#0x0                              @ 080f9578 0028
    beq LAB_080f95bc                         @ 080f957a 1fd0
    ldr r6, DWORD_080f95b0                   @ 080f957c 0c4e
    lsls r0,r4,#0x3    @ 080f957e e000
    adds r0,r0,r4    @ 080f9580 0019
    lsls r0,r0,#0x2    @ 080f9582 8000
    subs r0,r0,r4    @ 080f9584 001b
    lsls r4,r0,#0x3    @ 080f9586 c400
    adds r0,r4,r6    @ 080f9588 a019
    ldr r2, DWORD_080f95b4                   @ 080f958a 0a4a
    adds r1,r0,r2    @ 080f958c 8118
    adds r2,#0x2    @ 080f958e 0232
    adds r3,r0,r2    @ 080f9590 8318
    ldrb r2,[r3,#0x0]                        @ 080f9592 1a78
    ldrb r1,[r1,#0x0]                        @ 080f9594 0978
    adds r0,r1,r2    @ 080f9596 8818
    cmp r0,#0x4f                             @ 080f9598 4f28
    bgt LAB_080f95fc                         @ 080f959a 2fdc
    lsls r0,r2,#0x1    @ 080f959c 5000
    adds r0,r0,r4    @ 080f959e 0019
    ldr r4, DWORD_080f95b8                   @ 080f95a0 054c
    adds r1,r6,r4    @ 080f95a2 3119
    adds r0,r0,r1    @ 080f95a4 4018
    strh r5,[r0,#0x0]                        @ 080f95a6 0580
    ldrb r0,[r3,#0x0]                        @ 080f95a8 1878
    adds r0,#0x1    @ 080f95aa 0130
    strb r0,[r3,#0x0]                        @ 080f95ac 1870
    b LAB_080f95e6                           @ 080f95ae 1ae0
DWORD_080f95b0:
    .word  0x02000000                     @ 080f95b0 00000002
DWORD_080f95b4:
    .word  0x00001268                     @ 080f95b4 68120000
DWORD_080f95b8:
    .word  0x0000132a                     @ 080f95b8 2a130000
LAB_080f95bc:
    ldr r1, DWORD_080f95f0                   @ 080f95bc 0c49
    lsls r0,r4,#0x3    @ 080f95be e000
    adds r0,r0,r4    @ 080f95c0 0019
    lsls r0,r0,#0x2    @ 080f95c2 8000
    subs r0,r0,r4    @ 080f95c4 001b
    lsls r3,r0,#0x3    @ 080f95c6 c300
    adds r0,r3,r1    @ 080f95c8 5818
    ldr r4, DWORD_080f95f4                   @ 080f95ca 0a4c
    adds r2,r0,r4    @ 080f95cc 0219
    ldrb r0,[r2,#0x0]                        @ 080f95ce 1078
    cmp r0,#0xe                              @ 080f95d0 0e28
    bhi LAB_080f95fc                         @ 080f95d2 13d8
    lsls r0,r0,#0x1    @ 080f95d4 4000
    adds r0,r0,r3    @ 080f95d6 c018
    ldr r3, DWORD_080f95f8                   @ 080f95d8 074b
    adds r1,r1,r3    @ 080f95da c918
    adds r0,r0,r1    @ 080f95dc 4018
    strh r6,[r0,#0x0]                        @ 080f95de 0680
    ldrb r0,[r2,#0x0]                        @ 080f95e0 1078
    adds r0,#0x1    @ 080f95e2 0130
    strb r0,[r2,#0x0]                        @ 080f95e4 1070
LAB_080f95e6:
    bl init_puzzle_wram_and_checksum         @ 080f95e6 00f03ffb
    movs r0,#0x1    @ 080f95ea 0120
    b LAB_080f95fe                           @ 080f95ec 07e0
    .zero  0x2
DWORD_080f95f0:
    .word  0x02000000                     @ 080f95f0 00000002
DWORD_080f95f4:
    .word  0x00001269                     @ 080f95f4 69120000
DWORD_080f95f8:
    .word  0x0000130c                     @ 080f95f8 0c130000
LAB_080f95fc:
    movs r0,#0x0    @ 080f95fc 0020
LAB_080f95fe:
    pop {r4,r5,r6}                           @ 080f95fe 70bc
    pop {r1}                                 @ 080f9600 02bc
    bx r1                                    @ 080f9602 0847

@ Removes the first occurrence of card_id from deck Zone A (0x1268/0x126c) and Zone C (0x126a/0x132a) of the specified puzzle slot, then calls init_puzzle_wram_and_checksum to update the checksum. r0=slot_index, r1=card_id. Returns 0 immediately if card_id==0. Computes slot base (0x02000000+slot*280); first scan loop over Zone A array: on match, shifts subsequent elements forward by one and decrements count, calls checksum update, returns 1. If not found in Zone A, scans Zone C array the same way. Returns 0 if not found in either zone.
@ 
@ Constants:
@ - SLOT_BASE = 0x02000000 (EWRAM)
@ - SLOT_STRIDE = 280
@ - ZONE_A_COUNT = 0x1268, ZONE_A_DATA = 0x126c
@ - ZONE_C_COUNT = 0x126a, ZONE_C_DATA = 0x132a
@ - SHIFT_OFFSET_A = 0xffffed94 (= -0x126c, data base negative offset for shift loop)
@ - SHIFT_OFFSET_C = 0xffffecd6 (= -0x132a, data base negative offset for shift loop)
@ 
@ Inputs: r0=slot_index [0..0x3b], r1=card_id [1..0x1431] (0=invalid; max index 0x1431)
@ Returns: r0=1 (removed and checksum updated) or 0 (not found) (Sub-case E: movs r0,#1/#0 then pass-through)
@ 
@ Side effects:
@ - Zone A remove path: [+0x1268] -= 1; [+0x126c] array compacted forward
@ - Zone C remove path: [+0x126a] -= 1; [+0x132a] array compacted forward
@ - on success: init_puzzle_wram_and_checksum global update
remove_card_from_slot_zones_ac:
    push {r4,r5,r6,r7,lr}                    @ 080f9604 f0b5
    .hword 0x4657    @ 080f9606 5746
    .hword 0x464e    @ 080f9608 4e46
    .hword 0x4645    @ 080f960a 4546
    push {r5,r6,r7}                          @ 080f960c e0b4
    adds r7,r0,#0x0    @ 080f960e 071c
    lsls r1,r1,#0x10    @ 080f9610 0904
    lsrs r1,r1,#0x10    @ 080f9612 090c
    .hword 0x4688    @ 080f9614 8846
    cmp r1,#0x0                              @ 080f9616 0029
    bne LAB_080f961c                         @ 080f9618 00d1
    b LAB_080f9754                           @ 080f961a 9be0
LAB_080f961c:
    movs r6,#0x0    @ 080f961c 0026
    ldr r1, DWORD_080f9694                   @ 080f961e 1d49
    lsls r2,r7,#0x3    @ 080f9620 fa00
    adds r0,r2,r7    @ 080f9622 d019
    lsls r0,r0,#0x2    @ 080f9624 8000
    subs r0,r0,r7    @ 080f9626 c01b
    lsls r3,r0,#0x3    @ 080f9628 c300
    adds r0,r3,r1    @ 080f962a 5818
    ldr r4, DWORD_080f9698                   @ 080f962c 1a4c
    adds r0,r0,r4    @ 080f962e 0019
    .hword 0x468c    @ 080f9630 8c46
    ldrb r0,[r0,#0x0]                        @ 080f9632 0078
    cmp r6,r0                                @ 080f9634 8642
    bge LAB_080f96ba                         @ 080f9636 40da
    .hword 0x4692    @ 080f9638 9246
    adds r1,r3,#0x0    @ 080f963a 191c
    .hword 0x46b1    @ 080f963c b146
LAB_080f963e:
    .hword 0x4655    @ 080f963e 5546
    ldr r4, DWORD_080f969c                   @ 080f9640 164c
    add r4,r12                               @ 080f9642 6444
    adds r0,r3,r4    @ 080f9644 1819
    ldrh r0,[r0,#0x0]                        @ 080f9646 0088
    cmp r0,r8                                @ 080f9648 4045
    bne LAB_080f96a4                         @ 080f964a 2bd1
    add r1,r12                               @ 080f964c 6144
    ldr r0, DWORD_080f9698                   @ 080f964e 1248
    .hword 0x4680    @ 080f9650 8046
    add r1,r8                                @ 080f9652 4144
    ldrb r0,[r1,#0x0]                        @ 080f9654 0878
    subs r0,#0x1    @ 080f9656 0138
    strb r0,[r1,#0x0]                        @ 080f9658 0870
    adds r3,r6,#0x0    @ 080f965a 331c
    cmp r3,r0                                @ 080f965c 8342
    bge LAB_080f9728                         @ 080f965e 63da
    ldr r0, DWORD_080f96a0                   @ 080f9660 0f48
    adds r0,r0,r4    @ 080f9662 0019
    .hword 0x4684    @ 080f9664 8446
    adds r6,r4,#0x0    @ 080f9666 261c
    .hword 0x464c    @ 080f9668 4c46
    adds r4,#0x2    @ 080f966a 0234
LAB_080f966c:
    lsls r2,r3,#0x1    @ 080f966c 5a00
    adds r1,r5,r7    @ 080f966e e919
    lsls r1,r1,#0x2    @ 080f9670 8900
    subs r1,r1,r7    @ 080f9672 c91b
    lsls r1,r1,#0x3    @ 080f9674 c900
    adds r2,r2,r1    @ 080f9676 5218
    adds r2,r2,r6    @ 080f9678 9219
    adds r0,r4,r1    @ 080f967a 6018
    adds r0,r0,r6    @ 080f967c 8019
    ldrh r0,[r0,#0x0]                        @ 080f967e 0088
    strh r0,[r2,#0x0]                        @ 080f9680 1080
    adds r4,#0x2    @ 080f9682 0234
    adds r3,#0x1    @ 080f9684 0133
    add r1,r12                               @ 080f9686 6144
    add r1,r8                                @ 080f9688 4144
    ldrb r1,[r1,#0x0]                        @ 080f968a 0978
    cmp r3,r1                                @ 080f968c 8b42
    blt LAB_080f966c                         @ 080f968e eddb
    b LAB_080f9728                           @ 080f9690 4ae0
    .zero  0x2
DWORD_080f9694:
    .word  0x02000000                     @ 080f9694 00000002
DWORD_080f9698:
    .word  0x00001268                     @ 080f9698 68120000
DWORD_080f969c:
    .word  0x0000126c                     @ 080f969c 6c120000
DWORD_080f96a0:
    .word  0xffffed94                     @ 080f96a0 94edffff
LAB_080f96a4:
    movs r4,#0x2    @ 080f96a4 0224
    add r9,r4                                @ 080f96a6 a144
    adds r3,#0x2    @ 080f96a8 0233
    adds r6,#0x1    @ 080f96aa 0136
    .hword 0x4664    @ 080f96ac 6446
    adds r0,r1,r4    @ 080f96ae 0819
    ldr r4, DWORD_080f9730                   @ 080f96b0 1f4c
    adds r0,r0,r4    @ 080f96b2 0019
    ldrb r0,[r0,#0x0]                        @ 080f96b4 0078
    cmp r6,r0                                @ 080f96b6 8642
    blt LAB_080f963e                         @ 080f96b8 c1db
LAB_080f96ba:
    movs r6,#0x0    @ 080f96ba 0026
    adds r0,r2,r7    @ 080f96bc d019
    lsls r0,r0,#0x2    @ 080f96be 8000
    subs r0,r0,r7    @ 080f96c0 c01b
    lsls r1,r0,#0x3    @ 080f96c2 c100
    .hword 0x4663    @ 080f96c4 6346
    adds r0,r1,r3    @ 080f96c6 c818
    ldr r4, DWORD_080f9734                   @ 080f96c8 1a4c
    adds r0,r0,r4    @ 080f96ca 0019
    ldrb r0,[r0,#0x0]                        @ 080f96cc 0078
    cmp r6,r0                                @ 080f96ce 8642
    bge LAB_080f9754                         @ 080f96d0 40da
    .hword 0x4691    @ 080f96d2 9146
    movs r2,#0x0    @ 080f96d4 0022
    adds r3,r1,#0x0    @ 080f96d6 0b1c
LAB_080f96d8:
    .hword 0x464d    @ 080f96d8 4d46
    ldr r4, DWORD_080f9738                   @ 080f96da 174c
    add r4,r12                               @ 080f96dc 6444
    adds r0,r3,r4    @ 080f96de 1819
    ldrh r0,[r0,#0x0]                        @ 080f96e0 0088
    cmp r0,r8                                @ 080f96e2 4045
    bne LAB_080f9740                         @ 080f96e4 2cd1
    add r1,r12                               @ 080f96e6 6144
    ldr r0, DWORD_080f9734                   @ 080f96e8 1248
    .hword 0x4680    @ 080f96ea 8046
    add r1,r8                                @ 080f96ec 4144
    ldrb r0,[r1,#0x0]                        @ 080f96ee 0878
    subs r0,#0x1    @ 080f96f0 0138
    strb r0,[r1,#0x0]                        @ 080f96f2 0870
    adds r3,r6,#0x0    @ 080f96f4 331c
    cmp r3,r0                                @ 080f96f6 8342
    bge LAB_080f9728                         @ 080f96f8 16da
    ldr r0, DWORD_080f973c                   @ 080f96fa 1048
    adds r0,r0,r4    @ 080f96fc 0019
    .hword 0x4684    @ 080f96fe 8446
    adds r6,r4,#0x0    @ 080f9700 261c
    adds r4,r2,#0x2    @ 080f9702 941c
LAB_080f9704:
    lsls r2,r3,#0x1    @ 080f9704 5a00
    adds r1,r5,r7    @ 080f9706 e919
    lsls r1,r1,#0x2    @ 080f9708 8900
    subs r1,r1,r7    @ 080f970a c91b
    lsls r1,r1,#0x3    @ 080f970c c900
    adds r2,r2,r1    @ 080f970e 5218
    adds r2,r2,r6    @ 080f9710 9219
    adds r0,r4,r1    @ 080f9712 6018
    adds r0,r0,r6    @ 080f9714 8019
    ldrh r0,[r0,#0x0]                        @ 080f9716 0088
    strh r0,[r2,#0x0]                        @ 080f9718 1080
    adds r4,#0x2    @ 080f971a 0234
    adds r3,#0x1    @ 080f971c 0133
    add r1,r12                               @ 080f971e 6144
    add r1,r8                                @ 080f9720 4144
    ldrb r1,[r1,#0x0]                        @ 080f9722 0978
    cmp r3,r1                                @ 080f9724 8b42
    blt LAB_080f9704                         @ 080f9726 eddb
LAB_080f9728:
    bl init_puzzle_wram_and_checksum         @ 080f9728 00f09efa
    movs r0,#0x1    @ 080f972c 0120
    b LAB_080f9756                           @ 080f972e 12e0
DWORD_080f9730:
    .word  0x00001268                     @ 080f9730 68120000
DWORD_080f9734:
    .word  0x0000126a                     @ 080f9734 6a120000
DWORD_080f9738:
    .word  0x0000132a                     @ 080f9738 2a130000
DWORD_080f973c:
    .word  0xffffecd6                     @ 080f973c d6ecffff
LAB_080f9740:
    adds r2,#0x2    @ 080f9740 0232
    adds r3,#0x2    @ 080f9742 0233
    adds r6,#0x1    @ 080f9744 0136
    .hword 0x4664    @ 080f9746 6446
    adds r0,r1,r4    @ 080f9748 0819
    ldr r4, DWORD_080f9764                   @ 080f974a 064c
    adds r0,r0,r4    @ 080f974c 0019
    ldrb r0,[r0,#0x0]                        @ 080f974e 0078
    cmp r6,r0                                @ 080f9750 8642
    blt LAB_080f96d8                         @ 080f9752 c1db
LAB_080f9754:
    movs r0,#0x0    @ 080f9754 0020
LAB_080f9756:
    pop {r3,r4,r5}                           @ 080f9756 38bc
    .hword 0x4698    @ 080f9758 9846
    .hword 0x46a1    @ 080f975a a146
    .hword 0x46aa    @ 080f975c aa46
    pop {r4,r5,r6,r7}                        @ 080f975e f0bc
    pop {r1}                                 @ 080f9760 02bc
    bx r1                                    @ 080f9762 0847
DWORD_080f9764:
    .word  0x0000126a                     @ 080f9764 6a120000

@ Removes the first occurrence of card_id from deck Zone B (0x1269/0x130c) and Zone C (0x126a/0x132a) of the specified puzzle slot, then calls init_puzzle_wram_and_checksum to update the checksum. r0=slot_index, r1=card_id. Returns 0 immediately if card_id==0. Computes slot base (0x02000000+slot*280); first scan loop over Zone B array: on match, shifts subsequent elements forward and decrements count, calls checksum update, returns 1. If not found, scans Zone C array the same way. Returns 0 if not found in either zone. Symmetric with remove_card_from_slot_zones_ac (0x080f9604); only difference is Zone B instead of Zone A as first scan target.
@ 
@ Constants:
@ - SLOT_BASE = 0x02000000 (EWRAM)
@ - SLOT_STRIDE = 280
@ - ZONE_B_COUNT = 0x1269, ZONE_B_DATA = 0x130c
@ - ZONE_C_COUNT = 0x126a, ZONE_C_DATA = 0x132a
@ - SHIFT_OFFSET_B = 0xffffecf4 (= -0x130c, data base negative offset for shift loop)
@ - SHIFT_OFFSET_C = 0xffffecd6 (= -0x132a)
@ 
@ Inputs: r0=slot_index [0..0x3b], r1=card_id [1..0x1431] (0=invalid; max index 0x1431)
@ Returns: r0=1 (removed and checksum updated) or 0 (not found) (Sub-case E: movs r0,#1/#0 then pass-through)
@ 
@ Side effects:
@ - Zone B remove path: [+0x1269] -= 1; [+0x130c] array compacted forward
@ - Zone C remove path: [+0x126a] -= 1; [+0x132a] array compacted forward
@ - on success: init_puzzle_wram_and_checksum global update
remove_card_from_slot_zones_bc:
    push {r4,r5,r6,r7,lr}                    @ 080f9768 f0b5
    .hword 0x4657    @ 080f976a 5746
    .hword 0x464e    @ 080f976c 4e46
    .hword 0x4645    @ 080f976e 4546
    push {r5,r6,r7}                          @ 080f9770 e0b4
    adds r7,r0,#0x0    @ 080f9772 071c
    lsls r1,r1,#0x10    @ 080f9774 0904
    lsrs r1,r1,#0x10    @ 080f9776 090c
    .hword 0x4688    @ 080f9778 8846
    cmp r1,#0x0                              @ 080f977a 0029
    bne LAB_080f9780                         @ 080f977c 00d1
    b LAB_080f98b8                           @ 080f977e 9be0
LAB_080f9780:
    movs r6,#0x0    @ 080f9780 0026
    ldr r1, DWORD_080f97f8                   @ 080f9782 1d49
    lsls r2,r7,#0x3    @ 080f9784 fa00
    adds r0,r2,r7    @ 080f9786 d019
    lsls r0,r0,#0x2    @ 080f9788 8000
    subs r0,r0,r7    @ 080f978a c01b
    lsls r3,r0,#0x3    @ 080f978c c300
    adds r0,r3,r1    @ 080f978e 5818
    ldr r4, DWORD_080f97fc                   @ 080f9790 1a4c
    adds r0,r0,r4    @ 080f9792 0019
    .hword 0x468c    @ 080f9794 8c46
    ldrb r0,[r0,#0x0]                        @ 080f9796 0078
    cmp r6,r0                                @ 080f9798 8642
    bge LAB_080f981e                         @ 080f979a 40da
    .hword 0x4692    @ 080f979c 9246
    adds r1,r3,#0x0    @ 080f979e 191c
    .hword 0x46b1    @ 080f97a0 b146
LAB_080f97a2:
    .hword 0x4655    @ 080f97a2 5546
    ldr r4, DWORD_080f9800                   @ 080f97a4 164c
    add r4,r12                               @ 080f97a6 6444
    adds r0,r3,r4    @ 080f97a8 1819
    ldrh r0,[r0,#0x0]                        @ 080f97aa 0088
    cmp r0,r8                                @ 080f97ac 4045
    bne LAB_080f9808                         @ 080f97ae 2bd1
    add r1,r12                               @ 080f97b0 6144
    ldr r0, DWORD_080f97fc                   @ 080f97b2 1248
    .hword 0x4680    @ 080f97b4 8046
    add r1,r8                                @ 080f97b6 4144
    ldrb r0,[r1,#0x0]                        @ 080f97b8 0878
    subs r0,#0x1    @ 080f97ba 0138
    strb r0,[r1,#0x0]                        @ 080f97bc 0870
    adds r3,r6,#0x0    @ 080f97be 331c
    cmp r3,r0                                @ 080f97c0 8342
    bge LAB_080f988c                         @ 080f97c2 63da
    ldr r0, DWORD_080f9804                   @ 080f97c4 0f48
    adds r0,r0,r4    @ 080f97c6 0019
    .hword 0x4684    @ 080f97c8 8446
    adds r6,r4,#0x0    @ 080f97ca 261c
    .hword 0x464c    @ 080f97cc 4c46
    adds r4,#0x2    @ 080f97ce 0234
LAB_080f97d0:
    lsls r2,r3,#0x1    @ 080f97d0 5a00
    adds r1,r5,r7    @ 080f97d2 e919
    lsls r1,r1,#0x2    @ 080f97d4 8900
    subs r1,r1,r7    @ 080f97d6 c91b
    lsls r1,r1,#0x3    @ 080f97d8 c900
    adds r2,r2,r1    @ 080f97da 5218
    adds r2,r2,r6    @ 080f97dc 9219
    adds r0,r4,r1    @ 080f97de 6018
    adds r0,r0,r6    @ 080f97e0 8019
    ldrh r0,[r0,#0x0]                        @ 080f97e2 0088
    strh r0,[r2,#0x0]                        @ 080f97e4 1080
    adds r4,#0x2    @ 080f97e6 0234
    adds r3,#0x1    @ 080f97e8 0133
    add r1,r12                               @ 080f97ea 6144
    add r1,r8                                @ 080f97ec 4144
    ldrb r1,[r1,#0x0]                        @ 080f97ee 0978
    cmp r3,r1                                @ 080f97f0 8b42
    blt LAB_080f97d0                         @ 080f97f2 eddb
    b LAB_080f988c                           @ 080f97f4 4ae0
    .zero  0x2
DWORD_080f97f8:
    .word  0x02000000                     @ 080f97f8 00000002
DWORD_080f97fc:
    .word  0x00001269                     @ 080f97fc 69120000
DWORD_080f9800:
    .word  0x0000130c                     @ 080f9800 0c130000
DWORD_080f9804:
    .word  0xffffecf4                     @ 080f9804 f4ecffff
LAB_080f9808:
    movs r4,#0x2    @ 080f9808 0224
    add r9,r4                                @ 080f980a a144
    adds r3,#0x2    @ 080f980c 0233
    adds r6,#0x1    @ 080f980e 0136
    .hword 0x4664    @ 080f9810 6446
    adds r0,r1,r4    @ 080f9812 0819
    ldr r4, DWORD_080f9894                   @ 080f9814 1f4c
    adds r0,r0,r4    @ 080f9816 0019
    ldrb r0,[r0,#0x0]                        @ 080f9818 0078
    cmp r6,r0                                @ 080f981a 8642
    blt LAB_080f97a2                         @ 080f981c c1db
LAB_080f981e:
    movs r6,#0x0    @ 080f981e 0026
    adds r0,r2,r7    @ 080f9820 d019
    lsls r0,r0,#0x2    @ 080f9822 8000
    subs r0,r0,r7    @ 080f9824 c01b
    lsls r1,r0,#0x3    @ 080f9826 c100
    .hword 0x4663    @ 080f9828 6346
    adds r0,r1,r3    @ 080f982a c818
    ldr r4, DWORD_080f9898                   @ 080f982c 1a4c
    adds r0,r0,r4    @ 080f982e 0019
    ldrb r0,[r0,#0x0]                        @ 080f9830 0078
    cmp r6,r0                                @ 080f9832 8642
    bge LAB_080f98b8                         @ 080f9834 40da
    .hword 0x4691    @ 080f9836 9146
    movs r2,#0x0    @ 080f9838 0022
    adds r3,r1,#0x0    @ 080f983a 0b1c
LAB_080f983c:
    .hword 0x464d    @ 080f983c 4d46
    ldr r4, DWORD_080f989c                   @ 080f983e 174c
    add r4,r12                               @ 080f9840 6444
    adds r0,r3,r4    @ 080f9842 1819
    ldrh r0,[r0,#0x0]                        @ 080f9844 0088
    cmp r0,r8                                @ 080f9846 4045
    bne LAB_080f98a4                         @ 080f9848 2cd1
    add r1,r12                               @ 080f984a 6144
    ldr r0, DWORD_080f9898                   @ 080f984c 1248
    .hword 0x4680    @ 080f984e 8046
    add r1,r8                                @ 080f9850 4144
    ldrb r0,[r1,#0x0]                        @ 080f9852 0878
    subs r0,#0x1    @ 080f9854 0138
    strb r0,[r1,#0x0]                        @ 080f9856 0870
    adds r3,r6,#0x0    @ 080f9858 331c
    cmp r3,r0                                @ 080f985a 8342
    bge LAB_080f988c                         @ 080f985c 16da
    ldr r0, DWORD_080f98a0                   @ 080f985e 1048
    adds r0,r0,r4    @ 080f9860 0019
    .hword 0x4684    @ 080f9862 8446
    adds r6,r4,#0x0    @ 080f9864 261c
    adds r4,r2,#0x2    @ 080f9866 941c
LAB_080f9868:
    lsls r2,r3,#0x1    @ 080f9868 5a00
    adds r1,r5,r7    @ 080f986a e919
    lsls r1,r1,#0x2    @ 080f986c 8900
    subs r1,r1,r7    @ 080f986e c91b
    lsls r1,r1,#0x3    @ 080f9870 c900
    adds r2,r2,r1    @ 080f9872 5218
    adds r2,r2,r6    @ 080f9874 9219
    adds r0,r4,r1    @ 080f9876 6018
    adds r0,r0,r6    @ 080f9878 8019
    ldrh r0,[r0,#0x0]                        @ 080f987a 0088
    strh r0,[r2,#0x0]                        @ 080f987c 1080
    adds r4,#0x2    @ 080f987e 0234
    adds r3,#0x1    @ 080f9880 0133
    add r1,r12                               @ 080f9882 6144
    add r1,r8                                @ 080f9884 4144
    ldrb r1,[r1,#0x0]                        @ 080f9886 0978
    cmp r3,r1                                @ 080f9888 8b42
    blt LAB_080f9868                         @ 080f988a eddb
LAB_080f988c:
    bl init_puzzle_wram_and_checksum         @ 080f988c 00f0ecf9
    movs r0,#0x1    @ 080f9890 0120
    b LAB_080f98ba                           @ 080f9892 12e0
DWORD_080f9894:
    .word  0x00001269                     @ 080f9894 69120000
DWORD_080f9898:
    .word  0x0000126a                     @ 080f9898 6a120000
DWORD_080f989c:
    .word  0x0000132a                     @ 080f989c 2a130000
DWORD_080f98a0:
    .word  0xffffecd6                     @ 080f98a0 d6ecffff
LAB_080f98a4:
    adds r2,#0x2    @ 080f98a4 0232
    adds r3,#0x2    @ 080f98a6 0233
    adds r6,#0x1    @ 080f98a8 0136
    .hword 0x4664    @ 080f98aa 6446
    adds r0,r1,r4    @ 080f98ac 0819
    ldr r4, DWORD_080f98c8                   @ 080f98ae 064c
    adds r0,r0,r4    @ 080f98b0 0019
    ldrb r0,[r0,#0x0]                        @ 080f98b2 0078
    cmp r6,r0                                @ 080f98b4 8642
    blt LAB_080f983c                         @ 080f98b6 c1db
LAB_080f98b8:
    movs r0,#0x0    @ 080f98b8 0020
LAB_080f98ba:
    pop {r3,r4,r5}                           @ 080f98ba 38bc
    .hword 0x4698    @ 080f98bc 9846
    .hword 0x46a1    @ 080f98be a146
    .hword 0x46aa    @ 080f98c0 aa46
    pop {r4,r5,r6,r7}                        @ 080f98c2 f0bc
    pop {r1}                                 @ 080f98c4 02bc
    bx r1                                    @ 080f98c6 0847
DWORD_080f98c8:
    .word  0x0000126a                     @ 080f98c8 6a120000

@ Iterates over bits[0..25] of gUnlockedDuelists and counts the number of set bits, returning the total count of unlocked duelists.
@ Callers use this count to evaluate unlock progress or compute completion ratios. No external write side-effects; reads only the first word of gUnlockedDuelists.
@ 
@ Constants:
@ - DUELIST_COUNT = 26 (0x1a+1, bits[0..25], 26 duelist slots)
count_unlocked_duelists:
    push {r4,lr}                             @ 080f98cc 10b5
    movs r2,#0x0    @ 080f98ce 0022
    movs r1,#0x0    @ 080f98d0 0021
    ldr r0, DWORD_080f98f4                   @ 080f98d2 0848
    movs r4,#0x1    @ 080f98d4 0124
    ldr r3,[r0,#0x0]                         @ 080f98d6 0368
LAB_080f98d8:
    adds r0,r4,#0x0    @ 080f98d8 201c
    lsls r0,r1    @ 080f98da 8840
    ands r0,r3    @ 080f98dc 1840
    cmp r0,#0x0                              @ 080f98de 0028
    beq LAB_080f98e4                         @ 080f98e0 00d0
    adds r2,#0x1    @ 080f98e2 0132
LAB_080f98e4:
    adds r1,#0x1    @ 080f98e4 0131
    cmp r1,#0x1a                             @ 080f98e6 1a29
    ble LAB_080f98d8                         @ 080f98e8 f6dd
    adds r0,r2,#0x0    @ 080f98ea 101c
    pop {r4}                                 @ 080f98ec 10bc
    pop {r1}                                 @ 080f98ee 02bc
    bx r1                                    @ 080f98f0 0847
    .zero  0x2
DWORD_080f98f4:
    .word  gUnlockedDuelists              @ 080f98f4 5c6e0002

@ Iterates over a struct array at r0, counting entries whose bits[1:0] equal 1, and returns the count.
@ Entry stride is r1 bytes; total entries is r2. Caller (0x080f9944) uses this to count activated-flag entries in a pack scene context.
@ 
@ Constants:
@ - FLAG_MASK = 0x3 (bits[1:0])
@ - FLAG_VALUE = 0x1 (target flag value)
count_entries_with_flag_set:
    push {r4,lr}                             @ 080f98f8 10b5
    adds r4,r0,#0x0    @ 080f98fa 041c
    movs r3,#0x0    @ 080f98fc 0023
    cmp r2,#0x0                              @ 080f98fe 002a
    bne LAB_080f9906                         @ 080f9900 01d1
    movs r0,#0x0    @ 080f9902 0020
    b LAB_080f9924                           @ 080f9904 0ee0
LAB_080f9906:
    cmp r3,r2                                @ 080f9906 9342
    bge LAB_080f9922                         @ 080f9908 0bda
    lsls r0,r1,#0x2    @ 080f990a 8800
    adds r1,r0,r4    @ 080f990c 0119
LAB_080f990e:
    ldr r0,[r1,#0x0]                         @ 080f990e 0868
    lsls r0,r0,#0x1e    @ 080f9910 8007
    lsrs r0,r0,#0x1e    @ 080f9912 800f
    cmp r0,#0x1                              @ 080f9914 0128
    bne LAB_080f991a                         @ 080f9916 00d1
    adds r3,#0x1    @ 080f9918 0133
LAB_080f991a:
    adds r1,#0x4    @ 080f991a 0431
    subs r2,#0x1    @ 080f991c 013a
    cmp r2,#0x0                              @ 080f991e 002a
    bne LAB_080f990e                         @ 080f9920 f5d1
LAB_080f9922:
    adds r0,r3,#0x0    @ 080f9922 181c
LAB_080f9924:
    pop {r4}                                 @ 080f9924 10bc
    pop {r1}                                 @ 080f9926 02bc
    bx r1                                    @ 080f9928 0847
    .zero  0x2

@ Computes r0*1000/r1 as an integer (promille / per-mille ratio), used to convert an unlock count to per-mille progress.
@ Multiplication by 1000 is implemented via shifts: r0*32-r0=r0*31, r0*31*4=r0*124, r0*124+r0=r0*125, r0*125*8=r0*1000.
@ Then calls __divsi3 for integer division. No external write side-effects.
@ 
@ Constants:
@ - PROMILLE_FACTOR = 1000 (0x3e8, multiplier applied to numerator)
compute_promille_ratio:
    push {lr}                                @ 080f992c 00b5
    adds r2,r0,#0x0    @ 080f992e 021c
    lsls r0,r2,#0x5    @ 080f9930 5001
    subs r0,r0,r2    @ 080f9932 801a
    lsls r0,r0,#0x2    @ 080f9934 8000
    adds r0,r0,r2    @ 080f9936 8018
    lsls r0,r0,#0x3    @ 080f9938 c000
    bl __divsi3                              @ 080f993a 14f063fe
    pop {r1}                                 @ 080f993e 02bc
    bx r1                                    @ 080f9940 0847
    .zero  0x2

@ Compute player rank0..11. Count completion records in the caller-supplied save base at group offsets0,35 and76 using Expert, Limited and Theme counts; form the integer completion percentage. Read the separate u16 at EWRAM+6E34. Test completion/percentage/extra-record thresholds, then use sum_duelist_result_counters(1) thresholds for lower ranks. Preserve the existing Function name and native ABI.
compute_player_rank_from_records:
    push {r4,r5,r6,r7,lr}                    @ 080f9944 f0b5
    .hword 0x4657    @ 080f9946 5746
    .hword 0x464e    @ 080f9948 4e46
    .hword 0x4645    @ 080f994a 4546
    push {r5,r6,r7}                          @ 080f994c e0b4
    adds r4,r0,#0x0    @ 080f994e 041c
    bl get_expert_challenge_count            @ 080f9950 e7f71aff
    adds r2,r0,#0x0    @ 080f9954 021c
    adds r0,r4,#0x0    @ 080f9956 201c
    movs r1,#0x0    @ 080f9958 0021
    bl count_entries_with_flag_set           @ 080f995a fff7cdff
    .hword 0x4680    @ 080f995e 8046
    bl get_standard_challenge_count          @ 080f9960 e7f744fb
    adds r2,r0,#0x0    @ 080f9964 021c
    adds r0,r4,#0x0    @ 080f9966 201c
    movs r1,#0x23    @ 080f9968 2321
    bl count_entries_with_flag_set           @ 080f996a fff7c5ff
    .hword 0x4682    @ 080f996e 8246
    bl get_theme_duel_count                 @ 080f9970 e9f772fc
    adds r2,r0,#0x0    @ 080f9974 021c
    adds r0,r4,#0x0    @ 080f9976 201c
    movs r1,#0x4c    @ 080f9978 4c21
    bl count_entries_with_flag_set           @ 080f997a fff7bdff
    .hword 0x4681    @ 080f997e 8146
    ldr r0, DWORD_080f99d0                   @ 080f9980 1348
    ldr r1, DWORD_080f99d4                   @ 080f9982 1449
    adds r0,r0,r1    @ 080f9984 4018
    ldrh r7,[r0,#0x0]                        @ 080f9986 0788
    .hword 0x4645    @ 080f9988 4546
    add r5,r10                               @ 080f998a 5544
    add r5,r9                                @ 080f998c 4d44
    bl get_expert_challenge_count            @ 080f998e e7f7fbfe
    adds r4,r0,#0x0    @ 080f9992 041c
    bl get_standard_challenge_count          @ 080f9994 e7f72afb
    adds r6,r0,#0x0    @ 080f9998 061c
    bl get_theme_duel_count                 @ 080f999a e9f75dfc
    adds r4,r4,r6    @ 080f999e a419
    adds r4,r4,r0    @ 080f99a0 2418
    movs r0,#0x64    @ 080f99a2 6420
    muls r0,r5    @ 080f99a4 6843
    adds r1,r4,#0x0    @ 080f99a6 211c
    bl __divsi3                              @ 080f99a8 14f02cfe
    adds r4,r0,#0x0    @ 080f99ac 041c
    bl get_expert_challenge_count            @ 080f99ae e7f7ebfe
    cmp r8,r0                                @ 080f99b2 8045
    bne LAB_080f99d8                         @ 080f99b4 10d1
    bl get_standard_challenge_count          @ 080f99b6 e7f719fb
    cmp r10,r0                               @ 080f99ba 8245
    bne LAB_080f99d8                         @ 080f99bc 0cd1
    bl get_theme_duel_count                 @ 080f99be e9f74bfc
    cmp r9,r0                                @ 080f99c2 8145
    bne LAB_080f99d8                         @ 080f99c4 08d1
    cmp r7,#0x1d                             @ 080f99c6 1d2f
    ble LAB_080f99d8                         @ 080f99c8 06dd
    movs r0,#0xb    @ 080f99ca 0b20
    b LAB_080f9a50                           @ 080f99cc 40e0
    .zero  0x2
DWORD_080f99d0:
    .word  0x02000000                     @ 080f99d0 00000002
DWORD_080f99d4:
    .word  0x00006e34                     @ 080f99d4 346e0000
LAB_080f99d8:
    cmp r4,#0x59                             @ 080f99d8 592c
    ble LAB_080f99e4                         @ 080f99da 03dd
    cmp r7,#0x13                             @ 080f99dc 132f
    ble LAB_080f99e4                         @ 080f99de 01dd
    movs r0,#0xa    @ 080f99e0 0a20
    b LAB_080f9a50                           @ 080f99e2 35e0
LAB_080f99e4:
    cmp r4,#0x54                             @ 080f99e4 542c
    ble LAB_080f99f0                         @ 080f99e6 03dd
    cmp r7,#0x9                              @ 080f99e8 092f
    ble LAB_080f99f0                         @ 080f99ea 01dd
    movs r0,#0x9    @ 080f99ec 0920
    b LAB_080f9a50                           @ 080f99ee 2fe0
LAB_080f99f0:
    cmp r4,#0x4f                             @ 080f99f0 4f2c
    ble LAB_080f99f8                         @ 080f99f2 01dd
    movs r0,#0x8    @ 080f99f4 0820
    b LAB_080f9a50                           @ 080f99f6 2be0
LAB_080f99f8:
    cmp r4,#0x45                             @ 080f99f8 452c
    ble LAB_080f9a00                         @ 080f99fa 01dd
    movs r0,#0x7    @ 080f99fc 0720
    b LAB_080f9a50                           @ 080f99fe 27e0
LAB_080f9a00:
    cmp r4,#0x3b                             @ 080f9a00 3b2c
    ble LAB_080f9a08                         @ 080f9a02 01dd
    movs r0,#0x6    @ 080f9a04 0620
    b LAB_080f9a50                           @ 080f9a06 23e0
LAB_080f9a08:
    movs r0,#0x1    @ 080f9a08 0120
    bl sum_duelist_result_counters           @ 080f9a0a eaf7edf9
    cmp r0,#0x81                             @ 080f9a0e 8128
    ble LAB_080f9a16                         @ 080f9a10 01dd
    movs r0,#0x5    @ 080f9a12 0520
    b LAB_080f9a50                           @ 080f9a14 1ce0
LAB_080f9a16:
    movs r0,#0x1    @ 080f9a16 0120
    bl sum_duelist_result_counters           @ 080f9a18 eaf7e6f9
    cmp r0,#0x63                             @ 080f9a1c 6328
    ble LAB_080f9a24                         @ 080f9a1e 01dd
    movs r0,#0x4    @ 080f9a20 0420
    b LAB_080f9a50                           @ 080f9a22 15e0
LAB_080f9a24:
    movs r0,#0x0    @ 080f9a24 0020
    bl sum_duelist_result_counters           @ 080f9a26 eaf7dff9
    cmp r0,#0x59                             @ 080f9a2a 5928
    ble LAB_080f9a32                         @ 080f9a2c 01dd
    movs r0,#0x3    @ 080f9a2e 0320
    b LAB_080f9a50                           @ 080f9a30 0ee0
LAB_080f9a32:
    movs r0,#0x0    @ 080f9a32 0020
    bl sum_duelist_result_counters           @ 080f9a34 eaf7d8f9
    cmp r0,#0x3b                             @ 080f9a38 3b28
    ble LAB_080f9a40                         @ 080f9a3a 01dd
    movs r0,#0x2    @ 080f9a3c 0220
    b LAB_080f9a50                           @ 080f9a3e 07e0
LAB_080f9a40:
    movs r0,#0x0    @ 080f9a40 0020
    bl sum_duelist_result_counters           @ 080f9a42 eaf7d1f9
    cmp r0,#0x1d                             @ 080f9a46 1d28
    bgt LAB_080f9a4e                         @ 080f9a48 01dc
    movs r0,#0x0    @ 080f9a4a 0020
    b LAB_080f9a50                           @ 080f9a4c 00e0
LAB_080f9a4e:
    movs r0,#0x1    @ 080f9a4e 0120
LAB_080f9a50:
    pop {r3,r4,r5}                           @ 080f9a50 38bc
    .hword 0x4698    @ 080f9a52 9846
    .hword 0x46a1    @ 080f9a54 a146
    .hword 0x46aa    @ 080f9a56 aa46
    pop {r4,r5,r6,r7}                        @ 080f9a58 f0bc
    pop {r1}                                 @ 080f9a5a 02bc
    bx r1                                    @ 080f9a5c 0847
    .zero  0x2

@ Tests a bit in the card flag bit array at EWRAM 0x02006e40. Encoding: r0[7:4]=word_index (high nibble), r0[3:0]=bit_position (low nibble). Loads [0x02006e40 + word_index*2] (u16), arithmetic-right-shifts by bit_position, tests bit0: returns 0 if clear, 1 if set. Leaf function. Two callers in scene_pack module (0x080db1b4, 0x080db4f4).
@ 
@ Constants:
@ - FLAG_ARRAY_BASE = 0x02006e40 (0x02000000 + 0x6e40)
@ - WORD_INDEX_SHIFT = 4 (asrs r2,r0,#4)
@ - BIT_MASK = 0xf (r0 & 0xf = bit_position)
@ - WORD_STRIDE = 2 (lsls r2,r2,#1)
test_card_flag_bit__080f9a60:
    ldr r1, DAT_080f9a84                     @ 080f9a60 0849
    asrs r2,r0,#0x4    @ 080f9a62 0211
    lsls r2,r2,#0x1    @ 080f9a64 5200
    ldr r3, DAT_080f9a88                     @ 080f9a66 084b
    adds r1,r1,r3    @ 080f9a68 c918
    adds r2,r2,r1    @ 080f9a6a 5218
    movs r1,#0xf    @ 080f9a6c 0f21
    ands r1,r0    @ 080f9a6e 0140
    ldrh r2,[r2,#0x0]                        @ 080f9a70 1288
    asrs r2,r1    @ 080f9a72 0a41
    adds r1,r2,#0x0    @ 080f9a74 111c
    movs r0,#0x1    @ 080f9a76 0120
    ands r1,r0    @ 080f9a78 0140
    cmp r1,#0x0                              @ 080f9a7a 0029
    bne LAB_080f9a8c                         @ 080f9a7c 06d1
    movs r0,#0x0    @ 080f9a7e 0020
    b LAB_080f9a8e                           @ 080f9a80 05e0
    .zero  0x2
DAT_080f9a84:
    .word  0x02000000                     @ 080f9a84 00000002
DAT_080f9a88:
    .word  0x00006e40                     @ 080f9a88 406e0000
LAB_080f9a8c:
    movs r0,#0x1    @ 080f9a8c 0120
LAB_080f9a8e:
    bx lr                                    @ 080f9a8e 7047

@ Sets a bit in the card flag bit array at EWRAM 0x02006e40. Same index encoding as test_card_flag_bit (0x080f9a60): r0[7:4]=word_index, r0[3:0]=bit_position. Generates mask (1 << bit_position), ORs into [0x02006e40 + word_index*2] (u16), writes back (strh). Leaf function; no checksum update. Caller: 0x080d88a8 ([scene_duel_puzzle;duel_puzzle;prng]).
@ 
@ Constants:
@ - FLAG_ARRAY_BASE = 0x02006e40 (0x02000000 + 0x6e40)
@ - WORD_INDEX_SHIFT = 4
@ - BIT_MASK = 0xf
@ - WORD_STRIDE = 2
set_card_flag_bit:
    ldr r1, DAT_080f9aac                     @ 080f9a90 0649
    asrs r2,r0,#0x4    @ 080f9a92 0211
    lsls r2,r2,#0x1    @ 080f9a94 5200
    ldr r3, DAT_080f9ab0                     @ 080f9a96 064b
    adds r1,r1,r3    @ 080f9a98 c918
    adds r2,r2,r1    @ 080f9a9a 5218
    movs r1,#0xf    @ 080f9a9c 0f21
    ands r1,r0    @ 080f9a9e 0140
    movs r0,#0x1    @ 080f9aa0 0120
    lsls r0,r1    @ 080f9aa2 8840
    ldrh r1,[r2,#0x0]                        @ 080f9aa4 1188
    orrs r0,r1    @ 080f9aa6 0843
    strh r0,[r2,#0x0]                        @ 080f9aa8 1080
    bx lr                                    @ 080f9aaa 7047
DAT_080f9aac:
    .word  0x02000000                     @ 080f9aac 00000002
DAT_080f9ab0:
    .word  0x00006e40                     @ 080f9ab0 406e0000

@ 高频工具函数 (indeg=77), 负责监测 IWRAM 状态变量并在变化时触发 sprite 初始化. 读取 gPrng+0x20c (0x0300024c, 旧状态快照 halfword) 与 gPrng+0x218 (0x03000258, 当前状态 halfword), 若两者相同则直接返回 (无变化); 若不同则将 0x0300024c 的值同步到 0x03000258, 再以入参 r0 (callback_data) 调用 init_sprite_entry_by_id. 被 banlist/settings/card_info 等多个模块在 UI 状态切换时调用, 实质是状态脏标记+sprite 重建触发器.
sync_state_and_init_sprite:
    push {lr}                                @ 080f9ab4 00b5
    adds r1,r0,#0x0    @ 080f9ab6 011c
    ldr r0, PTR_gPrng_080f9ad8               @ 080f9ab8 0748
    movs r3,#0x86    @ 080f9aba 8623
    lsls r3,r3,#0x2    @ 080f9abc 9b00
    adds r2,r0,r3    @ 080f9abe c218
    subs r3,#0xc    @ 080f9ac0 0c3b
    adds r0,r0,r3    @ 080f9ac2 c018
    ldrh r0,[r0,#0x0]                        @ 080f9ac4 0088
    ldrh r3,[r2,#0x0]                        @ 080f9ac6 1388
    cmp r3,r0                                @ 080f9ac8 8342
    beq LAB_080f9ad4                         @ 080f9aca 03d0
    strh r0,[r2,#0x0]                        @ 080f9acc 1080
    adds r0,r1,#0x0    @ 080f9ace 081c
    bl init_sprite_entry_by_id               @ 080f9ad0 13f03efb
LAB_080f9ad4:
    pop {r0}                                 @ 080f9ad4 01bc
    bx r0                                    @ 080f9ad6 0047
PTR_gPrng_080f9ad8:
    .word  gPrng                          @ 080f9ad8 40000003

@ set_channel_if_changed: reads EWRAM 0x0200af10 halfword (active channel_id), compares with r0; if equal returns immediately (lazy update, no-op). If different: writes r0 to [0x0200af10], calls reset_sound_channel_entry (0x0810cf54). Standard lazy-update pattern. indeg=15, called by demo_shuen_state_machine, banner_anim_state_machine, and display/palette/demo/fs scene functions.
set_channel_if_changed:
    push {lr}                                @ 080f9adc 00b5
    adds r1,r0,#0x0    @ 080f9ade 011c
    ldr r2, DAT_080f9af4                     @ 080f9ae0 044a
    ldrh r0,[r2,#0x0]                        @ 080f9ae2 1088
    cmp r0,r1                                @ 080f9ae4 8842
    beq LAB_080f9af0                         @ 080f9ae6 03d0
    strh r1,[r2,#0x0]                        @ 080f9ae8 1180
    adds r0,r1,#0x0    @ 080f9aea 081c
    bl reset_sound_channel_entry             @ 080f9aec 13f032fa
LAB_080f9af0:
    pop {r0}                                 @ 080f9af0 01bc
    bx r0                                    @ 080f9af2 0047
DAT_080f9af4:
    .word  0x0200af10                     @ 080f9af4 10af0002

@ Forwards the channel ID in r0 unchanged to set_channel_if_changed. Unconditional trampoline wrapper; indeg=0, no known direct callers.
forward_channel_id_to_sound:
    push {lr}                                @ 080f9af8 00b5
    bl set_channel_if_changed                @ 080f9afa fff7efff
    pop {r0}                                 @ 080f9afe 01bc
    bx r0                                    @ 080f9b00 0047
    .zero  0x2

@ Second channel ID forwarding wrapper, fully symmetric with forward_channel_id_to_sound (0x080f9af8). Passes r0 unchanged to set_channel_if_changed.
@ Adjacent sibling pair (offset 0xc bytes apart); indeg=0.
forward_channel_id_alt:
    push {lr}                                @ 080f9b04 00b5
    bl set_channel_if_changed                @ 080f9b06 fff7e9ff
    pop {r0}                                 @ 080f9b0a 01bc
    bx r0                                    @ 080f9b0c 0047
    ROM_INCBIN 0xf9b0e, 0x16

@ Writes 0xffff (invalid value) to the active channel_id field at EWRAM 0x0200af10, then calls set_sound_engine_bit0_flag to trigger a sound engine reset signal.
@ Caller 0x080fd2f0 uses this at scene exit or reset to clear the channel binding and reset the sound engine state.
@ 
@ Constants:
@ - ACTIVE_CHANNEL_ADDR = 0x0200af10 (EWRAM active channel field)
@ - INVALID_CHANNEL_ID = 0xffff (invalid channel marker)
invalidate_active_channel_id:
    push {lr}                                @ 080f9b24 00b5
    ldr r1, DAT_080f9b38                     @ 080f9b26 0449
    ldr r2, DAT_080f9b3c                     @ 080f9b28 044a
    adds r0,r2,#0x0    @ 080f9b2a 101c
    strh r0,[r1,#0x0]                        @ 080f9b2c 0880
    bl set_sound_engine_bit0_flag            @ 080f9b2e 14f0cbf9
    pop {r0}                                 @ 080f9b32 01bc
    bx r0                                    @ 080f9b34 0047
    .zero  0x2
DAT_080f9b38:
    .word  0x0200af10                     @ 080f9b38 10af0002
DAT_080f9b3c:
    .word  0x0000ffff                     @ 080f9b3c ffff0000

@ Specialized wrapper for write_sound_engine_request (FUN_0810d0a4) with fixed request_code=0x10. No parameters. Returns void. Called by scene_duel_puzzle state machine branches (0x080bd06c, 0x080bd334, 0x080bd5fe, 0x080bd812, 0x080cc884, 0x0801ea08 -- 6 callsites), all at blend-fade transition completion nodes. Body: movs r0,#0x10; bl write_sound_engine_request. Semantic: trigger sound engine opcode 0x10 at scene-transition checkpoint.
request_sound_engine_code10:
    push {lr}                                @ 080f9b40 00b5
    movs r0,#0x10    @ 080f9b42 1020
    bl write_sound_engine_request            @ 080f9b44 13f0aefa
    pop {r0}                                 @ 080f9b48 01bc
    bx r0                                    @ 080f9b4a 0047

@ Forwards the request value in r0 unchanged to write_sound_engine_request. Single trampoline wrapper; indeg=0, no additional logic.
forward_sound_engine_request:
    push {lr}                                @ 080f9b4c 00b5
    bl write_sound_engine_request            @ 080f9b4e 13f0a9fa
    pop {r0}                                 @ 080f9b52 01bc
    bx r0                                    @ 080f9b54 0047
    .zero  0x2

@ Resets the sound engine to fixed channel slot 0x17. No parameters. Steps: (1) call set_sound_engine_bit0_flag to set engine request bit 0; (2) call set_sound_engine_bit2_flag to set request bit 2; (3) write 0x17 to EWRAM 0x0200af10 (active channel_id field). Combined effect: sends dual reset signal (bit0+bit2) to sound engine and forces channel switch to slot 17. indeg=0; grep ".word 0x080f9b59" => 0 hits; no fn-ptr references. Returns void (Pattern B).
@ 
@ Constants:
@ - ACTIVE_CHANNEL_ADDR = 0x0200af10 (EWRAM active channel_id halfword)
@ - CHANNEL_SLOT_17 = 0x17 (forced target channel number)
@ 
@ Params: void. Returns: void (Pattern B).
reset_sound_channel_to_slot17:
    push {lr}                                @ 080f9b58 00b5
    bl set_sound_engine_bit0_flag            @ 080f9b5a 14f0b5f9
    bl set_sound_engine_bit2_flag            @ 080f9b5e 14f0a7f9
    ldr r1, DWORD_080f9b6c                   @ 080f9b62 0249
    movs r0,#0x17    @ 080f9b64 1720
    strh r0,[r1,#0x0]                        @ 080f9b66 0880
    pop {r0}                                 @ 080f9b68 01bc
    bx r0                                    @ 080f9b6a 0047
DWORD_080f9b6c:
    .word  0x0200af10                     @ 080f9b6c 10af0002

@ compare_bytes_exact
@ Compares two memory regions byte-by-byte. Returns 0 if all bytes equal, returns 1 on first mismatch (short-circuit). Equivalent to a simplified boolean memcmp. Called by FUN_080f9b98 (0x080f9b98) in puzzle init flow with fixed args r0=0x09e4f568 (ROM puzzle seed), r1=0x02000000 (EWRAM workspace), r2=8 for 8-byte integrity check; on pass jumps to FUN_080f9c40 for checksum second verification. Pure comparison leaf, no external write side effects.
compare_bytes_exact:
    push {r4,lr}                             @ 080f9b70 10b5
    adds r4,r0,#0x0    @ 080f9b72 041c
    adds r3,r1,#0x0    @ 080f9b74 0b1c
    cmp r2,#0x0                              @ 080f9b76 002a
    beq LAB_080f9b90                         @ 080f9b78 0ad0
LAB_080f9b7a:
    ldrb r1,[r4,#0x0]                        @ 080f9b7a 2178
    ldrb r0,[r3,#0x0]                        @ 080f9b7c 1878
    adds r3,#0x1    @ 080f9b7e 0133
    adds r4,#0x1    @ 080f9b80 0134
    cmp r1,r0                                @ 080f9b82 8142
    beq LAB_080f9b8a                         @ 080f9b84 01d0
    movs r0,#0x1    @ 080f9b86 0120
    b LAB_080f9b92                           @ 080f9b88 03e0
LAB_080f9b8a:
    subs r2,#0x1    @ 080f9b8a 013a
    cmp r2,#0x0                              @ 080f9b8c 002a
    bne LAB_080f9b7a                         @ 080f9b8e f4d1
LAB_080f9b90:
    movs r0,#0x0    @ 080f9b90 0020
LAB_080f9b92:
    pop {r4}                                 @ 080f9b92 10bc
    pop {r1}                                 @ 080f9b94 02bc
    bx r1                                    @ 080f9b96 0847

@ Verifies puzzle EWRAM integrity: first calls compare_bytes_exact to compare the ROM seed (DAT 0x09e4f568) against 8 bytes at EWRAM 0x02000000, then calls verify_puzzle_checksum to validate the checksum.
@ Returns 1 if both checks pass, 0 if either fails. Multiple scenes (language-select, puzzle load, puzzle verify) call this function as a precondition gate.
@ 
@ Constants:
@ - PUZZLE_SEED_ADDR = 0x09e4f568 (ROM puzzle seed address)
@ - EWRAM_BASE = 0x02000000 (EWRAM start address)
@ - SEED_LEN = 8 (number of bytes compared)
verify_puzzle_ewram_integrity:
    push {lr}                                @ 080f9b98 00b5
    ldr r0, DAT_080f9bb4                     @ 080f9b9a 0648
    ldr r1, DAT_080f9bb8                     @ 080f9b9c 0649
    movs r2,#0x8    @ 080f9b9e 0822
    bl compare_bytes_exact                   @ 080f9ba0 fff7e6ff
    cmp r0,#0x0                              @ 080f9ba4 0028
    bne LAB_080f9bbc                         @ 080f9ba6 09d1
    bl verify_puzzle_checksum                @ 080f9ba8 00f04af8
    cmp r0,#0x0                              @ 080f9bac 0028
    beq LAB_080f9bbc                         @ 080f9bae 05d0
    movs r0,#0x1    @ 080f9bb0 0120
    b LAB_080f9bbe                           @ 080f9bb2 04e0
DAT_080f9bb4:
    .word  0x09e4f568                     @ 080f9bb4 68f5e409
DAT_080f9bb8:
    .word  0x02000000                     @ 080f9bb8 00000002
LAB_080f9bbc:
    movs r0,#0x0    @ 080f9bbc 0020
LAB_080f9bbe:
    pop {r1}                                 @ 080f9bbe 02bc
    bx r1                                    @ 080f9bc0 0847
    .zero  0x2

@ copy_puzzle_seed_to_wram: copies 8 bytes from ROM 0x09e4f568 (puzzle seed data) to EWRAM 0x02000000 via fixed-count ldrb/strb loop (r1=7, countdown to 0). No args, no return value. Called by init_puzzle_wram_and_checksum (0x080f9c68) during puzzle state init to load the ROM-stored initial seed into working memory.
copy_puzzle_seed_to_wram:
    ldr r3, DAT_080f9bdc                     @ 080f9bc4 054b
    ldr r2, DAT_080f9be0                     @ 080f9bc6 064a
    movs r1,#0x7    @ 080f9bc8 0721
LAB_080f9bca:
    ldrb r0,[r3,#0x0]                        @ 080f9bca 1878
    strb r0,[r2,#0x0]                        @ 080f9bcc 1070
    adds r3,#0x1    @ 080f9bce 0133
    adds r2,#0x1    @ 080f9bd0 0132
    subs r1,#0x1    @ 080f9bd2 0139
    cmp r1,#0x0                              @ 080f9bd4 0029
    bge LAB_080f9bca                         @ 080f9bd6 f8da
    bx lr                                    @ 080f9bd8 7047
    .zero  0x2
DAT_080f9bdc:
    .word  0x09e4f568                     @ 080f9bdc 68f5e409
DAT_080f9be0:
    .word  0x02000000                     @ 080f9be0 00000002

@ write_puzzle_charset_flag
@ Writes the low 3 bits of r0 into the low 3 bits of EWRAM [0x02000000+0x6c2c], updating the puzzle workspace charset/encoding flag byte. bit[1:0]=charset_id (0=OCG, other=non-OCG), bit2=auxiliary flag. Clears low 3 bits first using 0x8 (NOT mask), then ORs in new value. Called by scene init functions such as FUN_080f46dc (0x080f46dc, tags: [dma;sys;display]), FUN_080f4d90 (0x080f4d90, tags: [frame_counter;prng;settings]) during puzzle/settings load with r0=0 or r0=1, and FUN_080fb134 (0x080fb134) before rendering to refresh charset. Side effect: [0x02000000+0x6c2c] bits[2:0] := r0&7.
write_puzzle_charset_flag:
    lsls r0,r0,#0x10    @ 080f9be4 0004
    lsrs r0,r0,#0x10    @ 080f9be6 000c
    ldr r2, DAT_080f9c00                     @ 080f9be8 054a
    ldr r1, DAT_080f9c04                     @ 080f9bea 0649
    adds r2,r2,r1    @ 080f9bec 5218
    movs r1,#0x7    @ 080f9bee 0721
    ands r0,r1    @ 080f9bf0 0840
    movs r1,#0x8    @ 080f9bf2 0821
    rsbs r1,r1,#0    @ 080f9bf4 4942
    ldrb r3,[r2,#0x0]                        @ 080f9bf6 1378
    ands r1,r3    @ 080f9bf8 1940
    orrs r1,r0    @ 080f9bfa 0143
    strb r1,[r2,#0x0]                        @ 080f9bfc 1170
    bx lr                                    @ 080f9bfe 7047
DAT_080f9c00:
    .word  0x02000000                     @ 080f9c00 00000002
DAT_080f9c04:
    .word  0x00006c2c                     @ 080f9c04 2c6c0000

@ compute_puzzle_checksum: computes 16-bit rolling checksum over EWRAM 0x02000000, length 0x6ecc halfwords. Init value 0x5847 (magic). Per-halfword: acc = (acc + halfword) << 16, XOR 0xffff0000, >> 16. No args; returns r0=u16 checksum. No external writes (pure compute). Called by init_puzzle_wram_and_checksum (stores result) and FUN_080f9c40 (verifies).
compute_puzzle_checksum:
    push {r4,lr}                             @ 080f9c08 10b5
    ldr r0, DAT_080f9c30                     @ 080f9c0a 0948
    ldr r2, DAT_080f9c34                     @ 080f9c0c 094a
    ldr r3, DAT_080f9c38                     @ 080f9c0e 0a4b
    adds r1,r2,r3    @ 080f9c10 d118
    cmp r2,r1                                @ 080f9c12 8a42
    beq LAB_080f9c2a                         @ 080f9c14 09d0
    adds r3,r1,#0x0    @ 080f9c16 0b1c
LAB_080f9c18:
    ldrh r4,[r2,#0x0]                        @ 080f9c18 1488
    adds r1,r4,r0    @ 080f9c1a 2118
    lsls r1,r1,#0x10    @ 080f9c1c 0904
    adds r2,#0x2    @ 080f9c1e 0232
    ldr r0, DAT_080f9c3c                     @ 080f9c20 0648
    eors r1,r0    @ 080f9c22 4140
    lsrs r0,r1,#0x10    @ 080f9c24 080c
    cmp r2,r3                                @ 080f9c26 9a42
    bne LAB_080f9c18                         @ 080f9c28 f6d1
LAB_080f9c2a:
    pop {r4}                                 @ 080f9c2a 10bc
    pop {r1}                                 @ 080f9c2c 02bc
    bx r1                                    @ 080f9c2e 0847
DAT_080f9c30:
    .word  0x00005847                     @ 080f9c30 47580000
DAT_080f9c34:
    .word  0x02000000                     @ 080f9c34 00000002
DAT_080f9c38:
    .word  0x00006ecc                     @ 080f9c38 cc6e0000
DAT_080f9c3c:
    .word  0xffff0000                     @ 080f9c3c 0000ffff

@ verify_puzzle_checksum
@ Calls compute_puzzle_checksum (0x080f9c08) to compute a rolling checksum of EWRAM 0x02000000 over 0x6ecc halfwords, then compares with the stored u16 at [0x02000000+0x6ecc]. Returns 1 if equal (checksum valid), 0 if different (data corrupted). Called by FUN_080f9b98 (0x080f9b98) as the second step in puzzle EWRAM integrity verification after compare_bytes_exact passes, and by FUN_080f4d90 (0x080f4d90, tags: [frame_counter;prng;settings]) after puzzle data load. Pure read verification, no external write side effects.
verify_puzzle_checksum:
    push {lr}                                @ 080f9c40 00b5
    bl compute_puzzle_checksum               @ 080f9c42 fff7e1ff
    lsls r0,r0,#0x10    @ 080f9c46 0004
    lsrs r0,r0,#0x10    @ 080f9c48 000c
    ldr r1, DAT_080f9c60                     @ 080f9c4a 0549
    ldr r2, DAT_080f9c64                     @ 080f9c4c 054a
    adds r1,r1,r2    @ 080f9c4e 8918
    movs r2,#0x0    @ 080f9c50 0022
    ldrh r1,[r1,#0x0]                        @ 080f9c52 0988
    cmp r0,r1                                @ 080f9c54 8842
    bne LAB_080f9c5a                         @ 080f9c56 00d1
    movs r2,#0x1    @ 080f9c58 0122
LAB_080f9c5a:
    adds r0,r2,#0x0    @ 080f9c5a 101c
    pop {r1}                                 @ 080f9c5c 02bc
    bx r1                                    @ 080f9c5e 0847
DAT_080f9c60:
    .word  0x02000000                     @ 080f9c60 00000002
DAT_080f9c64:
    .word  0x00006ecc                     @ 080f9c64 cc6e0000

@ init_puzzle_wram_and_checksum: scene_duel_puzzle EWRAM init entry. Calls copy_puzzle_seed_to_wram (0x080f9bc4) to load ROM seed to EWRAM 0x02000000, then compute_puzzle_checksum (0x080f9c08) for the data block, then writes checksum to EWRAM [0x02000000+0x6ecc] halfword. Called by 12 callers covering scene_duel_puzzle/money/pack on init or reward update nodes.
init_puzzle_wram_and_checksum:
    push {lr}                                @ 080f9c68 00b5
    bl copy_puzzle_seed_to_wram              @ 080f9c6a fff7abff
    bl compute_puzzle_checksum               @ 080f9c6e fff7cbff
    ldr r1, DAT_080f9c80                     @ 080f9c72 0349
    ldr r2, DAT_080f9c84                     @ 080f9c74 034a
    adds r1,r1,r2    @ 080f9c76 8918
    strh r0,[r1,#0x0]                        @ 080f9c78 0880
    pop {r0}                                 @ 080f9c7a 01bc
    bx r0                                    @ 080f9c7c 0047
    .zero  0x2
DAT_080f9c80:
    .word  0x02000000                     @ 080f9c80 00000002
DAT_080f9c84:
    .word  0x00006ecc                     @ 080f9c84 cc6e0000

@ Call init_puzzle_wram_and_checksum, then copy_with_waitcnt_and_verify_loop with source02000000, destination0E000000 and byte count0x6ED0. Used by tick_duel_puzzle_page, tick_limited_duel_page and tick_theme_duel_page. Preserve its existing save-memory transfer and return behavior.
init_puzzle_wram_then_copy:
    push {lr}                                @ 080f9c88 00b5
    bl init_puzzle_wram_and_checksum         @ 080f9c8a fff7edff
    ldr r0, DAT_080f9ca0                     @ 080f9c8e 0448
    movs r1,#0xe0    @ 080f9c90 e021
    lsls r1,r1,#0x14    @ 080f9c92 0905
    ldr r2, DAT_080f9ca4                     @ 080f9c94 034a
    bl copy_with_waitcnt_and_verify_loop     @ 080f9c96 14f077fc
    pop {r0}                                 @ 080f9c9a 01bc
    bx r0                                    @ 080f9c9c 0047
    .zero  0x2
DAT_080f9ca0:
    .word  0x02000000                     @ 080f9ca0 00000002
DAT_080f9ca4:
    .word  0x00006ed0                     @ 080f9ca4 d06e0000

@ render_card_detail_panel_to_vram
@ Given card_id (r0), renders the card name / ATK / DEF values / card image tiles and commits them to sprite VRAM. Flow: initializes line buffer and font ctx; loads Japanese card name and renders; if CHARSET_FLAG is nonzero appends English name as second line; renders ATK/DEF values; commit_line_buffer_to_sprite_vram submits sprite tiles; copies medium/mini card frame tiles to OBJ VRAM. Called by pack scene state machine (0x080fa07c) and pack anim state machine (0x080fa138) during card preview panel init or refresh.
@ Constants:
@   OBJ_VRAM_CARD_TEXT = 0x06004200 (sprite tile: card name + stat lines)
@   OBJ_VRAM_CARD_IMG_MED = 0x06008400 (card image medium frame)
@   OBJ_VRAM_CARD_IMG_MINI = 0x06008a00 (card image mini frame)
@   OBJ_VRAM_CARD2_IMG_MED = 0x06008e80 (second card image medium frame)
@   OBJ_VRAM_CARD2_IMG_MINI = 0x06009480 (second card image mini frame)
@   CHARSET_FLAG_ADDR = 0x02006c2c (EWRAM bits[2:0]=charset_id)
@   FONT_CTX_BASE = 0x02006ed0 (font_jp render context)
render_card_detail_panel_to_vram:
    push {r4,r5,r6,r7,lr}                    @ 080f9ca8 f0b5
    .hword 0x4657    @ 080f9caa 5746
    .hword 0x464e    @ 080f9cac 4e46
    .hword 0x4645    @ 080f9cae 4546
    push {r5,r6,r7}                          @ 080f9cb0 e0b4
    lsls r0,r0,#0x10    @ 080f9cb2 0004
    lsrs r6,r0,#0x10    @ 080f9cb4 060c
    adds r4,r6,#0x0    @ 080f9cb6 341c
    movs r0,#0x20    @ 080f9cb8 2020
    movs r1,#0x6    @ 080f9cba 0621
    bl setup_line_buf_pos_and_font           @ 080f9cbc f6f77aff
    ldr r5, DAT_080f9dec                     @ 080f9cc0 4a4d
    movs r0,#0x2    @ 080f9cc2 0220
    rsbs r0,r0,#0    @ 080f9cc4 4042
    .hword 0x4681    @ 080f9cc6 8146
    ldrb r1,[r5,#0x8]                        @ 080f9cc8 297a
    ands r0,r1    @ 080f9cca 0840
    movs r7,#0x2    @ 080f9ccc 0227
    orrs r0,r7    @ 080f9cce 3843
    strb r0,[r5,#0x8]                        @ 080f9cd0 2872
    ldr r2, PTR_font_jp_base_table_080f9df0  @ 080f9cd2 474a
    .hword 0x4690    @ 080f9cd4 9046
    lsls r0,r0,#0x1e    @ 080f9cd6 8007
    lsrs r0,r0,#0x1f    @ 080f9cd8 c00f
    lsls r0,r0,#0x2    @ 080f9cda 8000
    add r0,r8                                @ 080f9cdc 4044
    ldr r0,[r0,#0x0]                         @ 080f9cde 0068
    str r0,[r5,#0x4]                         @ 080f9ce0 6860
    adds r0,r6,#0x0    @ 080f9ce2 301c
    movs r1,#0x0    @ 080f9ce4 0021
    bl get_localized_card_name               @ 080f9ce6 f4f761fd
    adds r3,r0,#0x0    @ 080f9cea 031c
    movs r0,#0x1    @ 080f9cec 0120
    movs r1,#0x1    @ 080f9cee 0121
    movs r2,#0x7    @ 080f9cf0 0722
    bl text_render_wrapper                   @ 080f9cf2 f8f7c3fe
    ldr r0, DAT_080f9df4                     @ 080f9cf6 3f48
    ldr r1, DAT_080f9df8                     @ 080f9cf8 3f49
    adds r0,r0,r1    @ 080f9cfa 4018
    ldrb r2,[r0,#0x0]                        @ 080f9cfc 0278
    movs r0,#0x7    @ 080f9cfe 0720
    ands r0,r2    @ 080f9d00 1040
    cmp r0,#0x0                              @ 080f9d02 0028
    beq LAB_080f9d3a                         @ 080f9d04 19d0
    movs r0,#0x1    @ 080f9d06 0120
    ldrb r1,[r5,#0x8]                        @ 080f9d08 297a
    orrs r0,r1    @ 080f9d0a 0843
    orrs r0,r7    @ 080f9d0c 3843
    strb r0,[r5,#0x8]                        @ 080f9d0e 2872
    lsls r1,r0,#0x1e    @ 080f9d10 8107
    lsrs r1,r1,#0x1f    @ 080f9d12 c90f
    lsls r1,r1,#0x2    @ 080f9d14 8900
    lsls r0,r0,#0x1f    @ 080f9d16 c007
    lsrs r0,r0,#0x1f    @ 080f9d18 c00f
    lsls r0,r0,#0x3    @ 080f9d1a c000
    adds r1,r1,r0    @ 080f9d1c 0918
    add r1,r8                                @ 080f9d1e 4144
    ldr r0,[r1,#0x0]                         @ 080f9d20 0868
    str r0,[r5,#0x4]                         @ 080f9d22 6860
    lsls r1,r2,#0x1d    @ 080f9d24 5107
    lsrs r1,r1,#0x1d    @ 080f9d26 490f
    adds r0,r6,#0x0    @ 080f9d28 301c
    bl get_localized_card_name               @ 080f9d2a f4f73ffd
    adds r3,r0,#0x0    @ 080f9d2e 031c
    movs r0,#0x2    @ 080f9d30 0220
    movs r1,#0x12    @ 080f9d32 1221
    movs r2,#0x7    @ 080f9d34 0722
    bl text_render_wrapper                   @ 080f9d36 f8f7a1fe
LAB_080f9d3a:
    .hword 0x4648    @ 080f9d3a 4846
    ldrb r2,[r5,#0x8]                        @ 080f9d3c 2a7a
    ands r0,r2    @ 080f9d3e 1040
    orrs r0,r7    @ 080f9d40 3843
    strb r0,[r5,#0x8]                        @ 080f9d42 2872
    lsls r0,r0,#0x1e    @ 080f9d44 8007
    lsrs r0,r0,#0x1f    @ 080f9d46 c00f
    lsls r0,r0,#0x2    @ 080f9d48 8000
    add r0,r8                                @ 080f9d4a 4044
    ldr r0,[r0,#0x0]                         @ 080f9d4c 0068
    str r0,[r5,#0x4]                         @ 080f9d4e 6860
    movs r0,#0x20    @ 080f9d50 2020
    movs r1,#0x20    @ 080f9d52 2021
    movs r2,#0x7    @ 080f9d54 0722
    adds r3,r4,#0x0    @ 080f9d56 231c
    bl render_decimal_digits_jp_signed       @ 080f9d58 f8f778ff
    ldr r1, PTR_card_stats_table_080f9dfc    @ 080f9d5c 2749
    movs r0,#0x16    @ 080f9d5e 1620
    muls r0,r4    @ 080f9d60 6043
    adds r0,r0,r1    @ 080f9d62 4018
    ldrh r3,[r0,#0x0]                        @ 080f9d64 0388
    movs r0,#0x70    @ 080f9d66 7020
    movs r1,#0x20    @ 080f9d68 2021
    movs r2,#0x7    @ 080f9d6a 0722
    bl render_decimal_digits_jp_signed       @ 080f9d6c f8f76eff
    ldr r0, DAT_080f9e00                     @ 080f9d70 2348
    movs r1,#0x9    @ 080f9d72 0921
    bl commit_line_buffer_to_sprite_vram     @ 080f9d74 f9f76af8
    ldr r0, DAT_080f9e04                     @ 080f9d78 2248
    ldr r1, PTR_card_image_index_080f9e08    @ 080f9d7a 2349
    .hword 0x468a    @ 080f9d7c 8a46
    lsls r5,r4,#0x1    @ 080f9d7e 6500
    lsls r4,r4,#0x2    @ 080f9d80 a400
    add r4,r10                               @ 080f9d82 5444
    ldrh r2,[r4,#0x0]                        @ 080f9d84 2288
    lsls r1,r2,#0x1    @ 080f9d86 5100
    adds r1,r1,r2    @ 080f9d88 8918
    lsls r1,r1,#0x9    @ 080f9d8a 4902
    ldr r2, PTR_card_medium_frame_tile_data_080f9e0c @ 080f9d8c 1f4a
    .hword 0x4690    @ 080f9d8e 9046
    add r1,r8                                @ 080f9d90 4144
    movs r2,#0xc0    @ 080f9d92 c022
    lsls r2,r2,#0x3    @ 080f9d94 d200
    .hword 0x4691    @ 080f9d96 9146
    bl copy_bytes_by_halfword                @ 080f9d98 fbf784f8
    ldr r0, DAT_080f9e10                     @ 080f9d9c 1c48
    ldrh r2,[r4,#0x0]                        @ 080f9d9e 2288
    lsls r1,r2,#0x3    @ 080f9da0 d100
    adds r1,r1,r2    @ 080f9da2 8918
    lsls r1,r1,#0x7    @ 080f9da4 c901
    ldr r4, PTR_card_mini_frame_tile_data_080f9e14 @ 080f9da6 1b4c
    adds r1,r1,r4    @ 080f9da8 0919
    movs r6,#0x90    @ 080f9daa 9026
    lsls r6,r6,#0x3    @ 080f9dac f600
    adds r2,r6,#0x0    @ 080f9dae 321c
    bl copy_bytes_by_halfword                @ 080f9db0 fbf778f8
    ldr r0, DAT_080f9e18                     @ 080f9db4 1848
    adds r5,#0x1    @ 080f9db6 0135
    lsls r5,r5,#0x1    @ 080f9db8 6d00
    add r5,r10                               @ 080f9dba 5544
    ldrh r2,[r5,#0x0]                        @ 080f9dbc 2a88
    lsls r1,r2,#0x1    @ 080f9dbe 5100
    adds r1,r1,r2    @ 080f9dc0 8918
    lsls r1,r1,#0x9    @ 080f9dc2 4902
    add r1,r8                                @ 080f9dc4 4144
    .hword 0x464a    @ 080f9dc6 4a46
    bl copy_bytes_by_halfword                @ 080f9dc8 fbf76cf8
    ldr r0, DAT_080f9e1c                     @ 080f9dcc 1348
    ldrh r2,[r5,#0x0]                        @ 080f9dce 2a88
    lsls r1,r2,#0x3    @ 080f9dd0 d100
    adds r1,r1,r2    @ 080f9dd2 8918
    lsls r1,r1,#0x7    @ 080f9dd4 c901
    adds r1,r1,r4    @ 080f9dd6 0919
    adds r2,r6,#0x0    @ 080f9dd8 321c
    bl copy_bytes_by_halfword                @ 080f9dda fbf763f8
    pop {r3,r4,r5}                           @ 080f9dde 38bc
    .hword 0x4698    @ 080f9de0 9846
    .hword 0x46a1    @ 080f9de2 a146
    .hword 0x46aa    @ 080f9de4 aa46
    pop {r4,r5,r6,r7}                        @ 080f9de6 f0bc
    pop {r0}                                 @ 080f9de8 01bc
    bx r0                                    @ 080f9dea 0047
DAT_080f9dec:
    .word  0x02006ed0                     @ 080f9dec d06e0002
PTR_font_jp_base_table_080f9df0:
    .word  font_jp_base_table             @ 080f9df0 54f8e509
DAT_080f9df4:
    .word  0x02000000                     @ 080f9df4 00000002
DAT_080f9df8:
    .word  0x00006c2c                     @ 080f9df8 2c6c0000
PTR_card_stats_table_080f9dfc:
    .word  card_stats_table               @ 080f9dfc b8698109
DAT_080f9e00:
    .word  0x06004200                     @ 080f9e00 00420006
DAT_080f9e04:
    .word  0x06008400                     @ 080f9e04 00840006
PTR_card_image_index_080f9e08:
    .word  card_image_index               @ 080f9e08 005c5b09
PTR_card_medium_frame_tile_data_080f9e0c:
    .word  card_medium_frame_tile_data    @ 080f9e0c 80c0fb08
DAT_080f9e10:
    .word  0x06008a00                     @ 080f9e10 008a0006
PTR_card_mini_frame_tile_data_080f9e14:
    .word  card_mini_frame_tile_data      @ 080f9e14 80623209
DAT_080f9e18:
    .word  0x06008e80                     @ 080f9e18 808e0006
DAT_080f9e1c:
    .word  0x06009480                     @ 080f9e1c 80940006

@ Initialize a 0x20 by 2 tile buffer with setup_line_buf_pos_and_font. Resolve the string ID 0x0fa0 (4000) + (gSettings & 7) through game_str_id_to_row and game_str_pointer_table, whose address comes from the literal at 0x080f9ec4. Add the resulting offset to game_str_ja and pass that string in r3 to render_text_with_packed_glyph_style_a with X=1, Y=1 and style=0x87. Reselect the font and draw the second text resource at X=0x50, Y=1 with style=0x15 through render_text_with_packed_glyph_style. Commit the line buffer to BG character VRAM at 0x06005a00.
render_pack_title_text_to_vram:
    push {r4,r5,r6,lr}                       @ 080f9e20 70b5
    movs r0,#0x20    @ 080f9e22 2020
    movs r1,#0x2    @ 080f9e24 0221
    bl setup_line_buf_pos_and_font           @ 080f9e26 f6f7c5fe
    ldr r4, DWORD_080f9eb4                   @ 080f9e2a 224c
    movs r0,#0x2    @ 080f9e2c 0220
    rsbs r0,r0,#0    @ 080f9e2e 4042
    ldrb r1,[r4,#0x8]                        @ 080f9e30 217a
    ands r0,r1    @ 080f9e32 0840
    movs r5,#0x2    @ 080f9e34 0225
    orrs r0,r5    @ 080f9e36 2843
    strb r0,[r4,#0x8]                        @ 080f9e38 2072
    ldr r6, DWORD_080f9eb8                   @ 080f9e3a 1f4e
    lsls r0,r0,#0x1e    @ 080f9e3c 8007
    lsrs r0,r0,#0x1f    @ 080f9e3e c00f
    lsls r0,r0,#0x2    @ 080f9e40 8000
    adds r0,r0,r6    @ 080f9e42 8019
    ldr r0,[r0,#0x0]                         @ 080f9e44 0068
    str r0,[r4,#0x4]                         @ 080f9e46 6060
    ldr r0, DWORD_080f9ebc                   @ 080f9e48 1c48
    ldr r1, DWORD_080f9ec0                   @ 080f9e4a 1d49
    adds r0,r0,r1    @ 080f9e4c 4018
    ldrb r0,[r0,#0x0]                        @ 080f9e4e 0078
    lsls r0,r0,#0x1d    @ 080f9e50 4007
    lsrs r0,r0,#0x1d    @ 080f9e52 400f
    movs r1,#0xfa    @ 080f9e54 fa21
    lsls r1,r1,#0x4    @ 080f9e56 0901
    adds r0,r0,r1    @ 080f9e58 4018
    bl game_str_id_to_row                    @ 080f9e5a faf7ddff
    ldr r2, DWORD_080f9ec4                   @ 080f9e5e 194a
    lsls r0,r0,#0x10    @ 080f9e60 0004
    lsrs r0,r0,#0x10    @ 080f9e62 000c
    lsls r1,r0,#0x1    @ 080f9e64 4100
    adds r1,r1,r0    @ 080f9e66 0918
    lsls r1,r1,#0x3    @ 080f9e68 c900
    adds r1,r1,r2    @ 080f9e6a 8918
    ldr r3,[r1,#0x0]                         @ 080f9e6c 0b68
    ldr r0, DWORD_080f9ec8                   @ 080f9e6e 1648
    adds r3,r3,r0    @ 080f9e70 1b18
    movs r0,#0x1    @ 080f9e72 0120
    movs r1,#0x1    @ 080f9e74 0121
    movs r2,#0x87    @ 080f9e76 8722
    bl render_text_with_packed_glyph_style_a @ 080f9e78 f8f7d0fe
    movs r0,#0x1    @ 080f9e7c 0120
    ldrb r1,[r4,#0x8]                        @ 080f9e7e 217a
    orrs r0,r1    @ 080f9e80 0843
    orrs r0,r5    @ 080f9e82 2843
    strb r0,[r4,#0x8]                        @ 080f9e84 2072
    lsls r1,r0,#0x1e    @ 080f9e86 8107
    lsrs r1,r1,#0x1f    @ 080f9e88 c90f
    lsls r1,r1,#0x2    @ 080f9e8a 8900
    lsls r0,r0,#0x1f    @ 080f9e8c c007
    lsrs r0,r0,#0x1f    @ 080f9e8e c00f
    lsls r0,r0,#0x3    @ 080f9e90 c000
    adds r1,r1,r0    @ 080f9e92 0918
    adds r1,r1,r6    @ 080f9e94 8919
    ldr r0,[r1,#0x0]                         @ 080f9e96 0868
    str r0,[r4,#0x4]                         @ 080f9e98 6060
    ldr r3, DWORD_080f9ecc                   @ 080f9e9a 0c4b
    movs r0,#0x50    @ 080f9e9c 5020
    movs r1,#0x1    @ 080f9e9e 0121
    movs r2,#0x15    @ 080f9ea0 1522
    bl render_text_with_packed_glyph_style   @ 080f9ea2 f8f7c3fe
    ldr r0, DWORD_080f9ed0                   @ 080f9ea6 0a48
    movs r1,#0xc    @ 080f9ea8 0c21
    bl commit_line_buffer_to_sprite_vram     @ 080f9eaa f8f7cfff
    pop {r4,r5,r6}                           @ 080f9eae 70bc
    pop {r0}                                 @ 080f9eb0 01bc
    bx r0                                    @ 080f9eb2 0047
DWORD_080f9eb4:
    .word  0x02006ed0                     @ 080f9eb4 d06e0002
DWORD_080f9eb8:
    .word  font_jp_base_table             @ 080f9eb8 54f8e509
DWORD_080f9ebc:
    .word  0x02000000                     @ 080f9ebc 00000002
DWORD_080f9ec0:
    .word  0x00006c2c                     @ 080f9ec0 2c6c0000
DWORD_080f9ec4:
    .word  game_str_pointer_table         @ 080f9ec4 400f0008
DWORD_080f9ec8:
    .word  game_str_ja                    @ 080f9ec8 109cdb09
DWORD_080f9ecc:
    .word  0x09e4f570                     @ 080f9ecc 70f5e409
DWORD_080f9ed0:
    .word  0x06005a00                     @ 080f9ed0 005a0006

@ Clears pack scene OBJ VRAM (base 0x06000000) then fills multiple sprite regions with sequentially incrementing tile indices.
@ Pipeline:
@ (1) zero_fill_by_halfword(0x06000000, 0x800) clears the first 0x1000 bytes of OBJ VRAM;
@ (2) segment A: writes 0x40 sequential halfwords from r4=0x06000000 (start value 0xd0);
@ (3) segment B: writes 0xc0 sequential halfwords from 0x06000080 (start value 0x10);
@ (4) segments C-G: uses r12 (DWORD base addresses) and r6 (row offset driven by 0xa0/0xac<<0xe) to compute write addresses, covering three sprite region bases 0x06000008, 0x0600000e, 0x06000016.
@ Called only by 0x080fa07c during pack scene case1 initialization.
@ 
@ Constants:
@ - OBJ_VRAM_BASE = 0x06000000 (0xc0<<0x13, OBJ VRAM start)
@ - OBJ_VRAM_ZERO_LEN = 0x800 (0x80<<4, halfword count for zero_fill)
@ - OBJ_VRAM_SEG_B = 0x06000080 (DWORD_080fa04c, segment B base)
@ - OBJ_VRAM_SEG_C = 0x06000008 (DWORD_080fa050, segment C/D base)
@ - OBJ_VRAM_SEG_E = 0x0600000e (DWORD_080fa054, segment E base)
@ - OBJ_VRAM_SEG_F = 0x06000016 (DWORD_080fa058, segment F/G base)
@ - ROW_STRIDE = 0x10000 (0x80<<9, row increment per outer-loop step)
init_pack_obj_vram_tile_seq:
    push {r4,r5,r6,r7,lr}                    @ 080f9ed4 f0b5
    movs r4,#0xc0    @ 080f9ed6 c024
    lsls r4,r4,#0x13    @ 080f9ed8 e404
    movs r1,#0x80    @ 080f9eda 8021
    lsls r1,r1,#0x4    @ 080f9edc 0901
    adds r0,r4,#0x0    @ 080f9ede 201c
    bl zero_fill_by_halfword                 @ 080f9ee0 faf7c8ff
    movs r5,#0xd0    @ 080f9ee4 d025
    movs r3,#0x3f    @ 080f9ee6 3f23
LAB_080f9ee8:
    adds r1,r5,#0x0    @ 080f9ee8 291c
    adds r0,r1,#0x1    @ 080f9eea 481c
    lsls r0,r0,#0x10    @ 080f9eec 0004
    lsrs r5,r0,#0x10    @ 080f9eee 050c
    strh r1,[r4,#0x0]                        @ 080f9ef0 2180
    adds r4,#0x2    @ 080f9ef2 0234
    subs r3,#0x1    @ 080f9ef4 013b
    cmp r3,#0x0                              @ 080f9ef6 002b
    bge LAB_080f9ee8                         @ 080f9ef8 f6da
    ldr r4, DWORD_080fa04c                   @ 080f9efa 544c
    movs r5,#0x10    @ 080f9efc 1025
    movs r3,#0xbf    @ 080f9efe bf23
LAB_080f9f00:
    adds r1,r5,#0x0    @ 080f9f00 291c
    adds r0,r1,#0x1    @ 080f9f02 481c
    lsls r0,r0,#0x10    @ 080f9f04 0004
    lsrs r5,r0,#0x10    @ 080f9f06 050c
    strh r1,[r4,#0x0]                        @ 080f9f08 2180
    adds r4,#0x2    @ 080f9f0a 0234
    subs r3,#0x1    @ 080f9f0c 013b
    cmp r3,#0x0                              @ 080f9f0e 002b
    bge LAB_080f9f00                         @ 080f9f10 f6da
    movs r5,#0x88    @ 080f9f12 8825
    lsls r5,r5,#0x1    @ 080f9f14 6d00
    movs r3,#0x0    @ 080f9f16 0023
    movs r0,#0xc0    @ 080f9f18 c020
    lsls r0,r0,#0x13    @ 080f9f1a c004
    .hword 0x4684    @ 080f9f1c 8446
    movs r6,#0xa0    @ 080f9f1e a026
    lsls r6,r6,#0xe    @ 080f9f20 b603
    movs r7,#0x80    @ 080f9f22 8027
    lsls r7,r7,#0x9    @ 080f9f24 7f02
LAB_080f9f26:
    lsrs r0,r6,#0x10    @ 080f9f26 300c
    lsls r0,r0,#0x6    @ 080f9f28 8001
    .hword 0x4661    @ 080f9f2a 6146
    adds r4,r0,r1    @ 080f9f2c 4418
    movs r2,#0x3    @ 080f9f2e 0322
LAB_080f9f30:
    adds r1,r5,#0x0    @ 080f9f30 291c
    adds r0,r1,#0x1    @ 080f9f32 481c
    lsls r0,r0,#0x10    @ 080f9f34 0004
    lsrs r5,r0,#0x10    @ 080f9f36 050c
    strh r1,[r4,#0x0]                        @ 080f9f38 2180
    adds r4,#0x2    @ 080f9f3a 0234
    subs r2,#0x1    @ 080f9f3c 013a
    cmp r2,#0x0                              @ 080f9f3e 002a
    bge LAB_080f9f30                         @ 080f9f40 f6da
    adds r6,r6,r7    @ 080f9f42 f619
    adds r3,#0x1    @ 080f9f44 0133
    cmp r3,#0x5                              @ 080f9f46 052b
    ble LAB_080f9f26                         @ 080f9f48 eddd
    movs r5,#0x94    @ 080f9f4a 9425
    lsls r5,r5,#0x1    @ 080f9f4c 6d00
    movs r3,#0x0    @ 080f9f4e 0023
    ldr r0, DWORD_080fa050                   @ 080f9f50 3f48
    .hword 0x4684    @ 080f9f52 8446
    movs r6,#0xa0    @ 080f9f54 a026
    lsls r6,r6,#0xe    @ 080f9f56 b603
    movs r7,#0x80    @ 080f9f58 8027
    lsls r7,r7,#0x9    @ 080f9f5a 7f02
LAB_080f9f5c:
    lsrs r0,r6,#0x10    @ 080f9f5c 300c
    lsls r0,r0,#0x6    @ 080f9f5e 8001
    .hword 0x4661    @ 080f9f60 6146
    adds r4,r0,r1    @ 080f9f62 4418
    movs r2,#0x2    @ 080f9f64 0222
LAB_080f9f66:
    adds r1,r5,#0x0    @ 080f9f66 291c
    adds r0,r1,#0x1    @ 080f9f68 481c
    lsls r0,r0,#0x10    @ 080f9f6a 0004
    lsrs r5,r0,#0x10    @ 080f9f6c 050c
    strh r1,[r4,#0x0]                        @ 080f9f6e 2180
    adds r4,#0x2    @ 080f9f70 0234
    subs r2,#0x1    @ 080f9f72 013a
    cmp r2,#0x0                              @ 080f9f74 002a
    bge LAB_080f9f66                         @ 080f9f76 f6da
    adds r6,r6,r7    @ 080f9f78 f619
    adds r3,#0x1    @ 080f9f7a 0133
    cmp r3,#0x2                              @ 080f9f7c 022b
    ble LAB_080f9f5c                         @ 080f9f7e eddd
    movs r3,#0x0    @ 080f9f80 0023
    ldr r0, DWORD_080fa050                   @ 080f9f82 3348
    .hword 0x4684    @ 080f9f84 8446
    movs r6,#0xac    @ 080f9f86 ac26
    lsls r6,r6,#0xe    @ 080f9f88 b603
    movs r7,#0x80    @ 080f9f8a 8027
    lsls r7,r7,#0x9    @ 080f9f8c 7f02
LAB_080f9f8e:
    lsrs r0,r6,#0x10    @ 080f9f8e 300c
    lsls r0,r0,#0x6    @ 080f9f90 8001
    .hword 0x4661    @ 080f9f92 6146
    adds r4,r0,r1    @ 080f9f94 4418
    movs r2,#0x2    @ 080f9f96 0222
LAB_080f9f98:
    adds r1,r5,#0x0    @ 080f9f98 291c
    adds r0,r1,#0x1    @ 080f9f9a 481c
    lsls r0,r0,#0x10    @ 080f9f9c 0004
    lsrs r5,r0,#0x10    @ 080f9f9e 050c
    strh r1,[r4,#0x0]                        @ 080f9fa0 2180
    adds r4,#0x2    @ 080f9fa2 0234
    subs r2,#0x1    @ 080f9fa4 013a
    cmp r2,#0x0                              @ 080f9fa6 002a
    bge LAB_080f9f98                         @ 080f9fa8 f6da
    adds r6,r6,r7    @ 080f9faa f619
    adds r3,#0x1    @ 080f9fac 0133
    cmp r3,#0x2                              @ 080f9fae 022b
    ble LAB_080f9f8e                         @ 080f9fb0 eddd
    movs r5,#0x9d    @ 080f9fb2 9d25
    lsls r5,r5,#0x1    @ 080f9fb4 6d00
    movs r3,#0x0    @ 080f9fb6 0023
    ldr r0, DWORD_080fa054                   @ 080f9fb8 2648
    .hword 0x4684    @ 080f9fba 8446
    movs r6,#0xa0    @ 080f9fbc a026
    lsls r6,r6,#0xe    @ 080f9fbe b603
    movs r7,#0x80    @ 080f9fc0 8027
    lsls r7,r7,#0x9    @ 080f9fc2 7f02
LAB_080f9fc4:
    lsrs r0,r6,#0x10    @ 080f9fc4 300c
    lsls r0,r0,#0x6    @ 080f9fc6 8001
    .hword 0x4661    @ 080f9fc8 6146
    adds r4,r0,r1    @ 080f9fca 4418
    movs r2,#0x3    @ 080f9fcc 0322
LAB_080f9fce:
    adds r1,r5,#0x0    @ 080f9fce 291c
    adds r0,r1,#0x1    @ 080f9fd0 481c
    lsls r0,r0,#0x10    @ 080f9fd2 0004
    lsrs r5,r0,#0x10    @ 080f9fd4 050c
    strh r1,[r4,#0x0]                        @ 080f9fd6 2180
    adds r4,#0x2    @ 080f9fd8 0234
    subs r2,#0x1    @ 080f9fda 013a
    cmp r2,#0x0                              @ 080f9fdc 002a
    bge LAB_080f9fce                         @ 080f9fde f6da
    adds r6,r6,r7    @ 080f9fe0 f619
    adds r3,#0x1    @ 080f9fe2 0133
    cmp r3,#0x5                              @ 080f9fe4 052b
    ble LAB_080f9fc4                         @ 080f9fe6 eddd
    movs r5,#0xa9    @ 080f9fe8 a925
    lsls r5,r5,#0x1    @ 080f9fea 6d00
    movs r3,#0x0    @ 080f9fec 0023
    ldr r0, DWORD_080fa058                   @ 080f9fee 1a48
    .hword 0x4684    @ 080f9ff0 8446
    movs r6,#0xa0    @ 080f9ff2 a026
    lsls r6,r6,#0xe    @ 080f9ff4 b603
    movs r7,#0x80    @ 080f9ff6 8027
    lsls r7,r7,#0x9    @ 080f9ff8 7f02
LAB_080f9ffa:
    lsrs r0,r6,#0x10    @ 080f9ffa 300c
    lsls r0,r0,#0x6    @ 080f9ffc 8001
    .hword 0x4661    @ 080f9ffe 6146
    adds r4,r0,r1    @ 080fa000 4418
    movs r2,#0x2    @ 080fa002 0222
LAB_080fa004:
    adds r1,r5,#0x0    @ 080fa004 291c
    adds r0,r1,#0x1    @ 080fa006 481c
    lsls r0,r0,#0x10    @ 080fa008 0004
    lsrs r5,r0,#0x10    @ 080fa00a 050c
    strh r1,[r4,#0x0]                        @ 080fa00c 2180
    adds r4,#0x2    @ 080fa00e 0234
    subs r2,#0x1    @ 080fa010 013a
    cmp r2,#0x0                              @ 080fa012 002a
    bge LAB_080fa004                         @ 080fa014 f6da
    adds r6,r6,r7    @ 080fa016 f619
    adds r3,#0x1    @ 080fa018 0133
    cmp r3,#0x2                              @ 080fa01a 022b
    ble LAB_080f9ffa                         @ 080fa01c eddd
    movs r3,#0x0    @ 080fa01e 0023
    ldr r6, DWORD_080fa058                   @ 080fa020 0d4e
LAB_080fa022:
    adds r0,r3,#0x0    @ 080fa022 181c
    adds r0,#0x2b    @ 080fa024 2b30
    lsls r0,r0,#0x10    @ 080fa026 0004
    lsrs r0,r0,#0xa    @ 080fa028 800a
    adds r4,r0,r6    @ 080fa02a 8419
    adds r3,#0x1    @ 080fa02c 0133
    movs r2,#0x2    @ 080fa02e 0222
LAB_080fa030:
    adds r1,r5,#0x0    @ 080fa030 291c
    adds r0,r1,#0x1    @ 080fa032 481c
    lsls r0,r0,#0x10    @ 080fa034 0004
    lsrs r5,r0,#0x10    @ 080fa036 050c
    strh r1,[r4,#0x0]                        @ 080fa038 2180
    adds r4,#0x2    @ 080fa03a 0234
    subs r2,#0x1    @ 080fa03c 013a
    cmp r2,#0x0                              @ 080fa03e 002a
    bge LAB_080fa030                         @ 080fa040 f6da
    cmp r3,#0x2                              @ 080fa042 022b
    ble LAB_080fa022                         @ 080fa044 eddd
    pop {r4,r5,r6,r7}                        @ 080fa046 f0bc
    pop {r0}                                 @ 080fa048 01bc
    bx r0                                    @ 080fa04a 0047
DWORD_080fa04c:
    .word  0x06000080                     @ 080fa04c 80000006
DWORD_080fa050:
    .word  0x06000008                     @ 080fa050 08000006
DWORD_080fa054:
    .word  0x0600000e                     @ 080fa054 0e000006
DWORD_080fa058:
    .word  0x06000016                     @ 080fa058 16000006

@ Pack state machine A (table 0x09e5f9f0) case 0 handler. Calls write_puzzle_charset_flag(0) to clear the charset flag; calls zero_fill_by_halfword on pack display context (0x02029eb0, 4 halfwords) to zero it; then writes [0x02029eb0] := 1 to set the initial state value.
@ Dispatched by dispatch_pack_state_handler_a (0x080fa438) when state=0.
@ 
@ Constants:
@ - PACK_CTX_BASE = 0x02029eb0 (pack display context EWRAM)
@ - CTX_CLEAR_LEN = 4 (halfword count for zero_fill_by_halfword)
@ - INIT_STATE = 1 (initial value written to ctx first halfword)
init_pack_display_ctx_and_state:
    push {r4,lr}                             @ 080fa05c 10b5
    movs r0,#0x0    @ 080fa05e 0020
    bl write_puzzle_charset_flag             @ 080fa060 fff7c0fd
    ldr r4, DWORD_080fa078                   @ 080fa064 044c
    adds r0,r4,#0x0    @ 080fa066 201c
    movs r1,#0x4    @ 080fa068 0421
    bl zero_fill_by_halfword                 @ 080fa06a faf703ff
    movs r0,#0x1    @ 080fa06e 0120
    strh r0,[r4,#0x0]                        @ 080fa070 2080
    pop {r4}                                 @ 080fa072 10bc
    pop {r1}                                 @ 080fa074 02bc
    bx r1                                    @ 080fa076 0847
DWORD_080fa078:
    .word  0x02029eb0                     @ 080fa078 b09e0202

@ Single-step driver for the pack scene display initialization state machine. No APCS parameters. Reads gPrng+0x206 halfword bits[13:6] (lsls #0x12; lsrs #0x18) as state index. State 0: clear gPrng+0x174 (0xba*2) + set DISPCNT (0x04000000) to 0; set blend step start value 0x40. State 1: call reset_affine_bg_matrix_and_scroll; write BG1CNT (0x0400000a) = 0x184 (0xc2<<1); call upload_pack_vram_and_palette, copy_bytes_by_halfword (palette copy 0x80 halfwords from 0x08510460 to 0x05000020), reset_all_bg_scroll_regs_and_shadows, disable_blend_and_clear_step, store_ewram_ctx_ptr_and_clear_mode_flags (gDemoState), render_pack_title_text_to_vram, render_card_detail_panel_to_vram, init_pack_obj_vram_tile_seq. State 2+: OR DISPCNT with 0x300 (blend mode enable), call tick_blend_step_by_delta(4) fadein. Each state end writes state+1 back to gPrng+0x206 bits[13:6] (mask 0xffffc03f). Returns 0 always. indeg=0; no fn-ptr references.
@ 
@ Constants:
@ - STATE_FIELD_ADDR = gPrng + 0x206 (bits[13:6] = state index)
@ - STATE_MASK = 0xffffc03f (DWORD_080fa134)
@ - STATE_SHIFT_LO = 6
@ - BG1CNT = 0x0400000a
@ - BG1CNT_INIT = 0x184 = 0xc2<<1
@ - PALETTE_COPY_SRC = 0x08510460
@ - PALETTE_DST = 0x05000020
@ - PALETTE_HALFWORDS = 0x80
@ - DISPCNT = 0x04000000
@ - BLEND_ENABLE_BITS = 0x300 = 0xc0<<2
@ - BLEND_DELTA = 4
@ - SCROLL_FIELD_OFF = 0x174 = 0xba*2
@ 
@ Params: void. Returns: r0=u32 0 fixed (Sub-case E).
tick_pack_display_init_state:
    push {r4,r5,lr}                          @ 080fa07c 30b5
    ldr r3, DWORD_080fa0ac                   @ 080fa07e 0b4b
    ldr r0, DWORD_080fa0b0                   @ 080fa080 0b48
    adds r4,r3,r0    @ 080fa082 1c18
    ldrh r2,[r4,#0x0]                        @ 080fa084 2288
    lsls r0,r2,#0x12    @ 080fa086 9004
    lsrs r1,r0,#0x18    @ 080fa088 010e
    cmp r1,#0x0                              @ 080fa08a 0029
    beq LAB_080fa0b4                         @ 080fa08c 12d0
    cmp r1,#0x1                              @ 080fa08e 0129
    beq LAB_080fa0c6                         @ 080fa090 19d0
    movs r2,#0x80    @ 080fa092 8022
    lsls r2,r2,#0x13    @ 080fa094 d204
    ldrh r0,[r2,#0x0]                        @ 080fa096 1088
    movs r3,#0xc0    @ 080fa098 c023
    lsls r3,r3,#0x2    @ 080fa09a 9b00
    adds r1,r3,#0x0    @ 080fa09c 191c
    orrs r0,r1    @ 080fa09e 0843
    strh r0,[r2,#0x0]                        @ 080fa0a0 1080
    movs r0,#0x4    @ 080fa0a2 0420
    bl tick_blend_step_by_delta              @ 080fa0a4 fbf708fc
    b LAB_080fa11a                           @ 080fa0a8 37e0
    .zero  0x2
DWORD_080fa0ac:
    .word  gPrng                          @ 080fa0ac 40000003
DWORD_080fa0b0:
    .word  0x00000206                     @ 080fa0b0 06020000
LAB_080fa0b4:
    movs r5,#0xba    @ 080fa0b4 ba25
    lsls r5,r5,#0x1    @ 080fa0b6 6d00
    adds r0,r3,r5    @ 080fa0b8 5819
    strh r1,[r0,#0x0]                        @ 080fa0ba 0180
    movs r0,#0x80    @ 080fa0bc 8020
    lsls r0,r0,#0x13    @ 080fa0be c004
    strh r1,[r0,#0x0]                        @ 080fa0c0 0180
    movs r1,#0x40    @ 080fa0c2 4021
    b LAB_080fa110                           @ 080fa0c4 24e0
LAB_080fa0c6:
    bl reset_affine_bg_matrix_and_scroll     @ 080fa0c6 f3f7c9fe
    ldr r1, DWORD_080fa120                   @ 080fa0ca 1549
    movs r2,#0xc2    @ 080fa0cc c222
    lsls r2,r2,#0x1    @ 080fa0ce 5200
    adds r0,r2,#0x0    @ 080fa0d0 101c
    strh r0,[r1,#0x0]                        @ 080fa0d2 0880
    bl upload_pack_vram_and_palette          @ 080fa0d4 fbf7e0fc
    ldr r0, DWORD_080fa124                   @ 080fa0d8 1248
    ldr r1, DWORD_080fa128                   @ 080fa0da 1349
    movs r2,#0x80    @ 080fa0dc 8022
    lsls r2,r2,#0x1    @ 080fa0de 5200
    bl copy_bytes_by_halfword                @ 080fa0e0 faf7e0fe
    bl reset_all_bg_scroll_regs_and_shadows  @ 080fa0e4 fbf7d0fc
    bl disable_blend_and_clear_step          @ 080fa0e8 fbf774fa
    ldr r0, DWORD_080fa12c                   @ 080fa0ec 0f48
    bl store_ewram_ctx_ptr_and_clear_mode_flags @ 080fa0ee faf7d7f8
    bl render_pack_title_text_to_vram        @ 080fa0f2 fff795fe
    ldr r0, DWORD_080fa130                   @ 080fa0f6 0e48
    ldrh r0,[r0,#0x0]                        @ 080fa0f8 0088
    bl render_card_detail_panel_to_vram      @ 080fa0fa fff7d5fd
    bl init_pack_obj_vram_tile_seq           @ 080fa0fe fff7e9fe
    ldrh r2,[r4,#0x0]                        @ 080fa102 2288
    lsls r1,r2,#0x12    @ 080fa104 9104
    lsrs r1,r1,#0x18    @ 080fa106 090e
    adds r1,#0x1    @ 080fa108 0131
    movs r0,#0xff    @ 080fa10a ff20
    ands r1,r0    @ 080fa10c 0140
    lsls r1,r1,#0x6    @ 080fa10e 8901
LAB_080fa110:
    ldr r0, DWORD_080fa134                   @ 080fa110 0848
    ands r0,r2    @ 080fa112 1040
    orrs r0,r1    @ 080fa114 0843
    strh r0,[r4,#0x0]                        @ 080fa116 2080
    movs r0,#0x0    @ 080fa118 0020
LAB_080fa11a:
    pop {r4,r5}                              @ 080fa11a 30bc
    pop {r1}                                 @ 080fa11c 02bc
    bx r1                                    @ 080fa11e 0847
DWORD_080fa120:
    .word  BG1CNT                         @ 080fa120 0a000004
DWORD_080fa124:
    .word  0x05000020                     @ 080fa124 20000005
DWORD_080fa128:
    .word  0x08510460                     @ 080fa128 60045108
DWORD_080fa12c:
    .word  gDemoState                     @ 080fa12c c09e0202
DWORD_080fa130:
    .word  0x02029eb0                     @ 080fa130 b09e0202
DWORD_080fa134:
    .word  0xffffc03f                     @ 080fa134 3fc0ffff

@ Pack scene card display animation state machine dispatcher. Reads gPrng+0x206 bits[21:14] to get current animation state field (lsls/lsrs extracts 8 bits), routes to three branches: state 1 calls start_blend_fadein_to_card_list_page + registers on_select handler; state 2 calls tick_card_info_page_by_state to drive card detail page; state 3 advances gPrng state and writes flag; other states call render_card_detail_panel_to_vram and handle key input check. This function is an independent scene tick entry with no callgraph in-edges, called indirectly by the frame driver via fn-ptr table slot.
@ 
@ Constants:
@ STATE_FIELD_SHIFT_LO=0xe (lsrs bits[21:14] = 14 -> shift)
@ STATE_FIELD_SHIFT_HI=0x15 (lsls 32-21=0xb -> shift, then lsrs 0x18)
@ GPRNG_AUX_OFF=0x206 (gPrng auxiliary animation state halfword)
dispatch_pack_anim_state:
    push {r4,r5,lr}                          @ 080fa138 30b5
    ldr r3, DWORD_080fa154                   @ 080fa13a 064b
    ldr r0, DWORD_080fa158                   @ 080fa13c 0648
    adds r4,r3,r0    @ 080fa13e 1c18
    ldrh r1,[r4,#0x0]                        @ 080fa140 2188
    lsls r0,r1,#0x12    @ 080fa142 8804
    lsrs r0,r0,#0x18    @ 080fa144 000e
    cmp r0,#0x2                              @ 080fa146 0228
    beq LAB_080fa18c                         @ 080fa148 20d0
    cmp r0,#0x2                              @ 080fa14a 0228
    bgt LAB_080fa15c                         @ 080fa14c 06dc
    cmp r0,#0x1                              @ 080fa14e 0128
    beq LAB_080fa162                         @ 080fa150 07d0
    b LAB_080fa1e0                           @ 080fa152 45e0
DWORD_080fa154:
    .word  gPrng                          @ 080fa154 40000003
DWORD_080fa158:
    .word  0x00000206                     @ 080fa158 06020000
LAB_080fa15c:
    cmp r0,#0x3                              @ 080fa15c 0328
    beq LAB_080fa1b4                         @ 080fa15e 29d0
    b LAB_080fa1e0                           @ 080fa160 3ee0
LAB_080fa162:
    movs r0,#0x4    @ 080fa162 0420
    bl start_blend_fadein_with_target        @ 080fa164 fbf76cfb
    cmp r0,#0x0                              @ 080fa168 0028
    bne LAB_080fa16e                         @ 080fa16a 00d1
    b LAB_080fa398                           @ 080fa16c 14e1
LAB_080fa16e:
    ldr r0, DWORD_080fa180                   @ 080fa16e 0448
    ldrh r0,[r0,#0x0]                        @ 080fa170 0088
    ldr r2, DWORD_080fa184                   @ 080fa172 044a
    ldr r3, DWORD_080fa188                   @ 080fa174 044b
    movs r1,#0x0    @ 080fa176 0021
    bl card_list_on_select_to_info_page      @ 080fa178 24f762fa
    b LAB_080fa196                           @ 080fa17c 0be0
    .zero  0x2
DWORD_080fa180:
    .word  0x02029eb0                     @ 080fa180 b09e0202
DWORD_080fa184:
    .word  pack_ui_state                  @ 080fa184 50580003
DWORD_080fa188:
    .word  gDemoState                     @ 080fa188 c09e0202
LAB_080fa18c:
    bl tick_card_info_page_by_state          @ 080fa18c 24f7c2fa
    cmp r0,#0x0                              @ 080fa190 0028
    bne LAB_080fa196                         @ 080fa192 00d1
    b LAB_080fa398                           @ 080fa194 00e1
LAB_080fa196:
    ldrh r2,[r4,#0x0]                        @ 080fa196 2288
    lsls r1,r2,#0x12    @ 080fa198 9104
    lsrs r1,r1,#0x18    @ 080fa19a 090e
    adds r1,#0x1    @ 080fa19c 0131
    movs r0,#0xff    @ 080fa19e ff20
    ands r1,r0    @ 080fa1a0 0140
    lsls r1,r1,#0x6    @ 080fa1a2 8901
    ldr r0, DWORD_080fa1b0                   @ 080fa1a4 0248
    ands r0,r2    @ 080fa1a6 1040
    orrs r0,r1    @ 080fa1a8 0843
    strh r0,[r4,#0x0]                        @ 080fa1aa 2080
    b LAB_080fa398                           @ 080fa1ac f4e0
    .zero  0x2
DWORD_080fa1b0:
    .word  0xffffc03f                     @ 080fa1b0 3fc0ffff
LAB_080fa1b4:
    ldr r0, DWORD_080fa1d8                   @ 080fa1b4 0848
    ands r0,r1    @ 080fa1b6 0840
    strh r0,[r4,#0x0]                        @ 080fa1b8 2080
    movs r1,#0x81    @ 080fa1ba 8121
    lsls r1,r1,#0x2    @ 080fa1bc 8900
    adds r3,r3,r1    @ 080fa1be 5b18
    ldr r2,[r3,#0x0]                         @ 080fa1c0 1a68
    lsls r1,r2,#0xa    @ 080fa1c2 9102
    lsrs r1,r1,#0x18    @ 080fa1c4 090e
    subs r1,#0x1    @ 080fa1c6 0139
    movs r0,#0xff    @ 080fa1c8 ff20
    ands r1,r0    @ 080fa1ca 0140
    lsls r1,r1,#0xe    @ 080fa1cc 8903
    ldr r0, DWORD_080fa1dc                   @ 080fa1ce 0348
    ands r0,r2    @ 080fa1d0 1040
    orrs r0,r1    @ 080fa1d2 0843
    str r0,[r3,#0x0]                         @ 080fa1d4 1860
    b LAB_080fa398                           @ 080fa1d6 dfe0
DWORD_080fa1d8:
    .word  0xffffc03f                     @ 080fa1d8 3fc0ffff
DWORD_080fa1dc:
    .word  0xffc03fff                     @ 080fa1dc ff3fc0ff
LAB_080fa1e0:
    ldr r1, DWORD_080fa254                   @ 080fa1e0 1c49
    movs r2,#0xa4    @ 080fa1e2 a422
    lsls r2,r2,#0x1    @ 080fa1e4 5200
    adds r1,r1,r2    @ 080fa1e6 8918
    movs r0,#0x40    @ 080fa1e8 4020
    ldrh r1,[r1,#0x0]                        @ 080fa1ea 0988
    ands r0,r1    @ 080fa1ec 0840
    cmp r0,#0x0                              @ 080fa1ee 0028
    beq LAB_080fa204                         @ 080fa1f0 08d0
    ldr r1, DWORD_080fa258                   @ 080fa1f2 1949
    ldrh r0,[r1,#0x0]                        @ 080fa1f4 0888
    cmp r0,#0x1                              @ 080fa1f6 0128
    bls LAB_080fa204                         @ 080fa1f8 04d9
    subs r0,#0x1    @ 080fa1fa 0138
    strh r0,[r1,#0x0]                        @ 080fa1fc 0880
    ldrh r0,[r1,#0x0]                        @ 080fa1fe 0888
    bl render_card_detail_panel_to_vram      @ 080fa200 fff752fd
LAB_080fa204:
    ldr r1, DWORD_080fa254                   @ 080fa204 1349
    movs r0,#0xa4    @ 080fa206 a420
    lsls r0,r0,#0x1    @ 080fa208 4000
    adds r1,r1,r0    @ 080fa20a 0918
    movs r0,#0x80    @ 080fa20c 8020
    ldrh r1,[r1,#0x0]                        @ 080fa20e 0988
    ands r0,r1    @ 080fa210 0840
    cmp r0,#0x0                              @ 080fa212 0028
    beq LAB_080fa22c                         @ 080fa214 0ad0
    ldr r2, DWORD_080fa258                   @ 080fa216 104a
    ldr r0, DWORD_080fa25c                   @ 080fa218 1048
    ldrh r1,[r2,#0x0]                        @ 080fa21a 1188
    ldrh r0,[r0,#0x0]                        @ 080fa21c 0088
    cmp r1,r0                                @ 080fa21e 8142
    bcs LAB_080fa22c                         @ 080fa220 04d2
    adds r0,r1,#0x1    @ 080fa222 481c
    strh r0,[r2,#0x0]                        @ 080fa224 1080
    ldrh r0,[r2,#0x0]                        @ 080fa226 1088
    bl render_card_detail_panel_to_vram      @ 080fa228 fff73efd
LAB_080fa22c:
    ldr r1, DWORD_080fa254                   @ 080fa22c 0949
    movs r2,#0xa4    @ 080fa22e a422
    lsls r2,r2,#0x1    @ 080fa230 5200
    adds r1,r1,r2    @ 080fa232 8918
    movs r0,#0x20    @ 080fa234 2020
    ldrh r1,[r1,#0x0]                        @ 080fa236 0988
    ands r0,r1    @ 080fa238 0840
    cmp r0,#0x0                              @ 080fa23a 0028
    beq LAB_080fa268                         @ 080fa23c 14d0
    ldr r1, DWORD_080fa258                   @ 080fa23e 0649
    ldrh r0,[r1,#0x0]                        @ 080fa240 0888
    cmp r0,#0xa                              @ 080fa242 0a28
    bls LAB_080fa260                         @ 080fa244 0cd9
    subs r0,#0xa    @ 080fa246 0a38
    strh r0,[r1,#0x0]                        @ 080fa248 0880
    ldrh r0,[r1,#0x0]                        @ 080fa24a 0888
    bl render_card_detail_panel_to_vram      @ 080fa24c fff72cfd
    b LAB_080fa268                           @ 080fa250 0ae0
    .zero  0x2
DWORD_080fa254:
    .word  gPrng                          @ 080fa254 40000003
DWORD_080fa258:
    .word  0x02029eb0                     @ 080fa258 b09e0202
DWORD_080fa25c:
    .word  0x095b7cc8                     @ 080fa25c c87c5b09
LAB_080fa260:
    movs r0,#0x1    @ 080fa260 0120
    strh r0,[r1,#0x0]                        @ 080fa262 0880
    bl render_card_detail_panel_to_vram      @ 080fa264 fff720fd
LAB_080fa268:
    ldr r1, DWORD_080fa298                   @ 080fa268 0b49
    movs r0,#0xa4    @ 080fa26a a420
    lsls r0,r0,#0x1    @ 080fa26c 4000
    adds r1,r1,r0    @ 080fa26e 0918
    movs r0,#0x10    @ 080fa270 1020
    ldrh r1,[r1,#0x0]                        @ 080fa272 0988
    ands r0,r1    @ 080fa274 0840
    cmp r0,#0x0                              @ 080fa276 0028
    beq LAB_080fa2ac                         @ 080fa278 18d0
    ldr r2, DWORD_080fa29c                   @ 080fa27a 084a
    ldrh r3,[r2,#0x0]                        @ 080fa27c 1388
    ldr r0, DWORD_080fa2a0                   @ 080fa27e 0848
    ldrh r1,[r0,#0x0]                        @ 080fa280 0188
    adds r0,r1,#0x0    @ 080fa282 081c
    subs r0,#0xa    @ 080fa284 0a38
    cmp r3,r0                                @ 080fa286 8342
    bge LAB_080fa2a4                         @ 080fa288 0cda
    adds r0,r3,#0x0    @ 080fa28a 181c
    adds r0,#0xa    @ 080fa28c 0a30
    strh r0,[r2,#0x0]                        @ 080fa28e 1080
    ldrh r0,[r2,#0x0]                        @ 080fa290 1088
    bl render_card_detail_panel_to_vram      @ 080fa292 fff709fd
    b LAB_080fa2ac                           @ 080fa296 09e0
DWORD_080fa298:
    .word  gPrng                          @ 080fa298 40000003
DWORD_080fa29c:
    .word  0x02029eb0                     @ 080fa29c b09e0202
DWORD_080fa2a0:
    .word  0x095b7cc8                     @ 080fa2a0 c87c5b09
LAB_080fa2a4:
    strh r1,[r2,#0x0]                        @ 080fa2a4 1180
    ldrh r0,[r2,#0x0]                        @ 080fa2a6 1088
    bl render_card_detail_panel_to_vram      @ 080fa2a8 fff7fefc
LAB_080fa2ac:
    ldr r1, DWORD_080fa2d4                   @ 080fa2ac 0949
    movs r2,#0xa4    @ 080fa2ae a422
    lsls r2,r2,#0x1    @ 080fa2b0 5200
    adds r1,r1,r2    @ 080fa2b2 8918
    movs r0,#0x80    @ 080fa2b4 8020
    lsls r0,r0,#0x2    @ 080fa2b6 8000
    ldrh r1,[r1,#0x0]                        @ 080fa2b8 0988
    ands r0,r1    @ 080fa2ba 0840
    cmp r0,#0x0                              @ 080fa2bc 0028
    beq LAB_080fa2e4                         @ 080fa2be 11d0
    ldr r1, DWORD_080fa2d8                   @ 080fa2c0 0549
    ldrh r0,[r1,#0x0]                        @ 080fa2c2 0888
    cmp r0,#0x64                             @ 080fa2c4 6428
    bls LAB_080fa2dc                         @ 080fa2c6 09d9
    subs r0,#0x64    @ 080fa2c8 6438
    strh r0,[r1,#0x0]                        @ 080fa2ca 0880
    ldrh r0,[r1,#0x0]                        @ 080fa2cc 0888
    bl render_card_detail_panel_to_vram      @ 080fa2ce fff7ebfc
    b LAB_080fa2e4                           @ 080fa2d2 07e0
DWORD_080fa2d4:
    .word  gPrng                          @ 080fa2d4 40000003
DWORD_080fa2d8:
    .word  0x02029eb0                     @ 080fa2d8 b09e0202
LAB_080fa2dc:
    movs r0,#0x1    @ 080fa2dc 0120
    strh r0,[r1,#0x0]                        @ 080fa2de 0880
    bl render_card_detail_panel_to_vram      @ 080fa2e0 fff7e2fc
LAB_080fa2e4:
    ldr r1, DWORD_080fa314                   @ 080fa2e4 0b49
    movs r0,#0xa4    @ 080fa2e6 a420
    lsls r0,r0,#0x1    @ 080fa2e8 4000
    adds r1,r1,r0    @ 080fa2ea 0918
    subs r0,#0x48    @ 080fa2ec 4838
    ldrh r1,[r1,#0x0]                        @ 080fa2ee 0988
    ands r0,r1    @ 080fa2f0 0840
    cmp r0,#0x0                              @ 080fa2f2 0028
    beq LAB_080fa328                         @ 080fa2f4 18d0
    ldr r2, DWORD_080fa318                   @ 080fa2f6 084a
    ldrh r3,[r2,#0x0]                        @ 080fa2f8 1388
    ldr r0, DWORD_080fa31c                   @ 080fa2fa 0848
    ldrh r1,[r0,#0x0]                        @ 080fa2fc 0188
    adds r0,r1,#0x0    @ 080fa2fe 081c
    subs r0,#0x64    @ 080fa300 6438
    cmp r3,r0                                @ 080fa302 8342
    bge LAB_080fa320                         @ 080fa304 0cda
    adds r0,r3,#0x0    @ 080fa306 181c
    adds r0,#0x64    @ 080fa308 6430
    strh r0,[r2,#0x0]                        @ 080fa30a 1080
    ldrh r0,[r2,#0x0]                        @ 080fa30c 1088
    bl render_card_detail_panel_to_vram      @ 080fa30e fff7cbfc
    b LAB_080fa328                           @ 080fa312 09e0
DWORD_080fa314:
    .word  gPrng                          @ 080fa314 40000003
DWORD_080fa318:
    .word  0x02029eb0                     @ 080fa318 b09e0202
DWORD_080fa31c:
    .word  0x095b7cc8                     @ 080fa31c c87c5b09
LAB_080fa320:
    strh r1,[r2,#0x0]                        @ 080fa320 1180
    ldrh r0,[r2,#0x0]                        @ 080fa322 1088
    bl render_card_detail_panel_to_vram      @ 080fa324 fff7c0fc
LAB_080fa328:
    ldr r5, DWORD_080fa370                   @ 080fa328 114d
    movs r1,#0xa4    @ 080fa32a a421
    lsls r1,r1,#0x1    @ 080fa32c 4900
    adds r4,r5,r1    @ 080fa32e 6c18
    movs r0,#0x4    @ 080fa330 0420
    ldrh r2,[r4,#0x0]                        @ 080fa332 2288
    ands r0,r2    @ 080fa334 1040
    cmp r0,#0x0                              @ 080fa336 0028
    beq LAB_080fa362                         @ 080fa338 13d0
    ldr r0, DWORD_080fa374                   @ 080fa33a 0e48
    ldr r1, DWORD_080fa378                   @ 080fa33c 0e49
    adds r0,r0,r1    @ 080fa33e 4018
    ldrb r0,[r0,#0x0]                        @ 080fa340 0078
    lsls r0,r0,#0x1d    @ 080fa342 4007
    lsrs r0,r0,#0x1d    @ 080fa344 400f
    adds r0,#0x1    @ 080fa346 0130
    movs r1,#0x6    @ 080fa348 0621
    bl __modsi3                              @ 080fa34a 14f0a7f9
    lsls r0,r0,#0x10    @ 080fa34e 0004
    lsrs r0,r0,#0x10    @ 080fa350 000c
    bl write_puzzle_charset_flag             @ 080fa352 fff747fc
    bl render_pack_title_text_to_vram        @ 080fa356 fff763fd
    ldr r0, DWORD_080fa37c                   @ 080fa35a 0848
    ldrh r0,[r0,#0x0]                        @ 080fa35c 0088
    bl render_card_detail_panel_to_vram      @ 080fa35e fff7a3fc
LAB_080fa362:
    ldrh r1,[r4,#0x0]                        @ 080fa362 2188
    movs r0,#0x2    @ 080fa364 0220
    ands r0,r1    @ 080fa366 0840
    cmp r0,#0x0                              @ 080fa368 0028
    beq LAB_080fa380                         @ 080fa36a 09d0
    movs r0,#0x1    @ 080fa36c 0120
    b LAB_080fa39a                           @ 080fa36e 14e0
DWORD_080fa370:
    .word  gPrng                          @ 080fa370 40000003
DWORD_080fa374:
    .word  0x02000000                     @ 080fa374 00000002
DWORD_080fa378:
    .word  0x00006c2c                     @ 080fa378 2c6c0000
DWORD_080fa37c:
    .word  0x02029eb0                     @ 080fa37c b09e0202
LAB_080fa380:
    movs r0,#0x1    @ 080fa380 0120
    ands r0,r1    @ 080fa382 0840
    cmp r0,#0x0                              @ 080fa384 0028
    beq LAB_080fa398                         @ 080fa386 07d0
    ldr r2, DWORD_080fa3a0                   @ 080fa388 054a
    adds r0,r5,r2    @ 080fa38a a818
    ldr r1, DWORD_080fa3a4                   @ 080fa38c 0549
    ldrh r2,[r0,#0x0]                        @ 080fa38e 0288
    ands r1,r2    @ 080fa390 1140
    movs r2,#0x40    @ 080fa392 4022
    orrs r1,r2    @ 080fa394 1143
    strh r1,[r0,#0x0]                        @ 080fa396 0180
LAB_080fa398:
    movs r0,#0x0    @ 080fa398 0020
LAB_080fa39a:
    pop {r4,r5}                              @ 080fa39a 30bc
    pop {r1}                                 @ 080fa39c 02bc
    bx r1                                    @ 080fa39e 0847
DWORD_080fa3a0:
    .word  0x00000206                     @ 080fa3a0 06020000
DWORD_080fa3a4:
    .word  0xffffc03f                     @ 080fa3a4 3fc0ffff

@ Advances the pack scene fade-in animation; when fade-in completes, performs the card-info page transition and clears DISPCNT.
@ Calls tick_blend_fadein_and_poll_done; if not yet done (r0=0) returns immediately. On completion: (1) calls card_list_on_select_to_info_page to navigate to the pack info page; (2) writes 0 to DISPCNT (0x4000000); (3) updates two bit-fields in gPrng+0x204 state word.
@ indeg=0 (CALLEE-COLUMN GREP 0 hits, Sub-type A; no direct bl callers in static callgraph).
@ 
@ Constants:
@ - PACK_CTX_BASE = 0x02029eb0 (pack display context EWRAM)
@ - DISPCNT = 0x4000000 (0x80<<0x13)
@ - FIELD_MASK_A = 0xffc03fff (gPrng+0x204 upper field mask)
@ - FIELD_MASK_B = 0xffffc03f (gPrng+0x206 lower field mask)
@ - STATE_FIELD_OFFSET = 0x204 (0x81<<2, pack state word offset in gPrng)
advance_pack_fadein_to_card_info:
    push {r4,lr}                             @ 080fa3a8 10b5
    bl tick_blend_fadein_and_poll_done       @ 080fa3aa 23f7cbff
    cmp r0,#0x0                              @ 080fa3ae 0028
    beq LAB_080fa3f2                         @ 080fa3b0 1fd0
    ldr r0, DWORD_080fa3fc                   @ 080fa3b2 1248
    ldrh r0,[r0,#0x0]                        @ 080fa3b4 0088
    ldr r2, DWORD_080fa400                   @ 080fa3b6 124a
    ldr r3, DWORD_080fa404                   @ 080fa3b8 124b
    movs r1,#0x0    @ 080fa3ba 0021
    bl card_list_on_select_to_info_page      @ 080fa3bc 24f740f9
    movs r1,#0x80    @ 080fa3c0 8021
    lsls r1,r1,#0x13    @ 080fa3c2 c904
    movs r0,#0x0    @ 080fa3c4 0020
    strh r0,[r1,#0x0]                        @ 080fa3c6 0880
    ldr r2, DWORD_080fa408                   @ 080fa3c8 0f4a
    movs r0,#0x81    @ 080fa3ca 8120
    lsls r0,r0,#0x2    @ 080fa3cc 8000
    adds r4,r2,r0    @ 080fa3ce 1418
    ldr r3,[r4,#0x0]                         @ 080fa3d0 2368
    lsls r1,r3,#0xa    @ 080fa3d2 9902
    lsrs r1,r1,#0x18    @ 080fa3d4 090e
    subs r1,#0x2    @ 080fa3d6 0239
    movs r0,#0xff    @ 080fa3d8 ff20
    ands r1,r0    @ 080fa3da 0140
    lsls r1,r1,#0xe    @ 080fa3dc 8903
    ldr r0, DWORD_080fa40c                   @ 080fa3de 0b48
    ands r0,r3    @ 080fa3e0 1840
    orrs r0,r1    @ 080fa3e2 0843
    str r0,[r4,#0x0]                         @ 080fa3e4 2060
    ldr r1, DWORD_080fa410                   @ 080fa3e6 0a49
    adds r2,r2,r1    @ 080fa3e8 5218
    ldr r0, DWORD_080fa414                   @ 080fa3ea 0a48
    ldrh r1,[r2,#0x0]                        @ 080fa3ec 1188
    ands r0,r1    @ 080fa3ee 0840
    strh r0,[r2,#0x0]                        @ 080fa3f0 1080
LAB_080fa3f2:
    movs r0,#0x0    @ 080fa3f2 0020
    pop {r4}                                 @ 080fa3f4 10bc
    pop {r1}                                 @ 080fa3f6 02bc
    bx r1                                    @ 080fa3f8 0847
    .zero  0x2
DWORD_080fa3fc:
    .word  0x02029eb0                     @ 080fa3fc b09e0202
DWORD_080fa400:
    .word  pack_ui_state                  @ 080fa400 50580003
DWORD_080fa404:
    .word  gDemoState                     @ 080fa404 c09e0202
DWORD_080fa408:
    .word  gPrng                          @ 080fa408 40000003
DWORD_080fa40c:
    .word  0xffc03fff                     @ 080fa40c ff3fc0ff
DWORD_080fa410:
    .word  0x00000206                     @ 080fa410 06020000
DWORD_080fa414:
    .word  0xffffc03f                     @ 080fa414 3fc0ffff

@ Pack state machine A (table 0x09e5f9f0) case 3 handler. Calls start_blend_fadein_with_target(4) to advance the fade-in; returns 0 while in progress. When fade-in completes (r0!=0), clears DISPCNT (0x4000000) and returns 1 to signal the state machine to advance.
@ Dispatched by dispatch_pack_state_handler_a (0x080fa438) when state=3.
@ 
@ Constants:
@ - FADEIN_TARGET = 4 (fade-in target value passed to start_blend_fadein_with_target)
@ - DISPCNT = 0x4000000 (0x80<<0x13)
tick_pack_state_fadein_done:
    push {lr}                                @ 080fa418 00b5
    movs r0,#0x4    @ 080fa41a 0420
    bl start_blend_fadein_with_target        @ 080fa41c fbf710fa
    cmp r0,#0x0                              @ 080fa420 0028
    bne LAB_080fa428                         @ 080fa422 01d1
    movs r0,#0x0    @ 080fa424 0020
    b LAB_080fa432                           @ 080fa426 04e0
LAB_080fa428:
    movs r1,#0x80    @ 080fa428 8021
    lsls r1,r1,#0x13    @ 080fa42a c904
    movs r0,#0x0    @ 080fa42c 0020
    strh r0,[r1,#0x0]                        @ 080fa42e 0880
    movs r0,#0x1    @ 080fa430 0120
LAB_080fa432:
    pop {r1}                                 @ 080fa432 02bc
    bx r1                                    @ 080fa434 0847
    .zero  0x2

@ Pack scene state machine A dispatcher. Manages fn-ptr table 0x09e5f9f0 (4 case handlers: case0=init, case1=setup, case2=anim, case3=fadein_done).
@ Extracts bits[21:14] (8-bit state field) from gPrng+0x204, multiplies by 4 to get table offset, loads the function pointer, and calls via invoke_r0.
@ Returns 1 if handler pointer is NULL; advances state field by +1 and clears gPrng flags when handler returns 1; returns 0 while handler is waiting.
@ 
@ Constants:
@ - FN_TABLE = 0x09e5f9f0 (case handler fn-ptr table, 4 entries)
@ - STATE_FIELD_OFFSET = 0x204 (0x81<<2, state word offset in gPrng)
@ - STATE_SHIFT_LO = 0xa (lsls #0xa)
@ - STATE_SHIFT_HI = 0x18 (lsrs #0x18, extracts bits[21:14])
@ - STATE_MASK = 0xff (8-bit state)
@ - FIELD_MASK_A = 0xffc03fff (state field write mask)
@ - FIELD_MASK_B = 0xffffc03f (+0x206 related field mask)
@ - BYTE_MASK_3F = 0x3f (gPrng+0x207 byte mask)
@ - BIT40_NEG = -0x40 (rsbs; gPrng+0x208 bit clear)
dispatch_pack_state_handler_a:
    push {r4,r5,lr}                          @ 080fa438 30b5
    ldr r1, DWORD_080fa4a0                   @ 080fa43a 1949
    ldr r5, DWORD_080fa4a4                   @ 080fa43c 194d
    movs r0,#0x81    @ 080fa43e 8120
    lsls r0,r0,#0x2    @ 080fa440 8000
    adds r4,r5,r0    @ 080fa442 2c18
    ldr r0,[r4,#0x0]                         @ 080fa444 2068
    lsls r0,r0,#0xa    @ 080fa446 8002
    lsrs r0,r0,#0x18    @ 080fa448 000e
    lsls r0,r0,#0x2    @ 080fa44a 8000
    adds r0,r0,r1    @ 080fa44c 4018
    ldr r0,[r0,#0x0]                         @ 080fa44e 0068
    cmp r0,#0x0                              @ 080fa450 0028
    beq LAB_080fa4b8                         @ 080fa452 31d0
    bl invoke_r0                             @ 080fa454 14f0b8f8
    cmp r0,#0x0                              @ 080fa458 0028
    beq LAB_080fa49a                         @ 080fa45a 1ed0
    ldr r2,[r4,#0x0]                         @ 080fa45c 2268
    lsls r1,r2,#0xa    @ 080fa45e 9102
    lsrs r1,r1,#0x18    @ 080fa460 090e
    adds r1,#0x1    @ 080fa462 0131
    movs r0,#0xff    @ 080fa464 ff20
    ands r1,r0    @ 080fa466 0140
    lsls r1,r1,#0xe    @ 080fa468 8903
    ldr r0, DWORD_080fa4a8                   @ 080fa46a 0f48
    ands r0,r2    @ 080fa46c 1040
    orrs r0,r1    @ 080fa46e 0843
    str r0,[r4,#0x0]                         @ 080fa470 2060
    ldr r2, DWORD_080fa4ac                   @ 080fa472 0e4a
    adds r1,r5,r2    @ 080fa474 a918
    ldr r0, DWORD_080fa4b0                   @ 080fa476 0e48
    ldrh r2,[r1,#0x0]                        @ 080fa478 0a88
    ands r0,r2    @ 080fa47a 1040
    strh r0,[r1,#0x0]                        @ 080fa47c 0880
    ldr r0, DWORD_080fa4b4                   @ 080fa47e 0d48
    adds r1,r5,r0    @ 080fa480 2918
    movs r0,#0x3f    @ 080fa482 3f20
    ldrb r2,[r1,#0x0]                        @ 080fa484 0a78
    ands r0,r2    @ 080fa486 1040
    strb r0,[r1,#0x0]                        @ 080fa488 0870
    movs r0,#0x82    @ 080fa48a 8220
    lsls r0,r0,#0x2    @ 080fa48c 8000
    adds r1,r5,r0    @ 080fa48e 2918
    movs r0,#0x40    @ 080fa490 4020
    rsbs r0,r0,#0    @ 080fa492 4042
    ldrb r2,[r1,#0x0]                        @ 080fa494 0a78
    ands r0,r2    @ 080fa496 1040
    strb r0,[r1,#0x0]                        @ 080fa498 0870
LAB_080fa49a:
    movs r0,#0x0    @ 080fa49a 0020
    b LAB_080fa4ba                           @ 080fa49c 0de0
    .zero  0x2
DWORD_080fa4a0:
    .word  0x09e5f9f0                     @ 080fa4a0 f0f9e509
DWORD_080fa4a4:
    .word  gPrng                          @ 080fa4a4 40000003
DWORD_080fa4a8:
    .word  0xffc03fff                     @ 080fa4a8 ff3fc0ff
DWORD_080fa4ac:
    .word  0x00000206                     @ 080fa4ac 06020000
DWORD_080fa4b0:
    .word  0xffffc03f                     @ 080fa4b0 3fc0ffff
DWORD_080fa4b4:
    .word  0x00000207                     @ 080fa4b4 07020000
LAB_080fa4b8:
    movs r0,#0x1    @ 080fa4b8 0120
LAB_080fa4ba:
    pop {r4,r5}                              @ 080fa4ba 30bc
    pop {r1}                                 @ 080fa4bc 02bc
    bx r1                                    @ 080fa4be 0847

@ return_void_stub_a
@ Single-instruction bx lr immediate return. Accepts no parameters, has no side effects. Called by FUN_080f4c14 (0x080f4c14, tags: [dma;sys;display]) in DMA/display system init sequence, immediately followed by suppress_display_output and return_void_noop calls. These three form a release build no-op stub cluster. Sibling of return_void_handler (0x080fa4d4) and return_void_noop (0x080fa4d8), all zero-parameter empty stubs, distinct from 4-parameter mute stub suppress_assert_report (0x080fa4dc). Type B zero-parameter no-op stub.
return_void_stub_a:
    bx lr                                    @ 080fa4c0 7047
    .byte  0x00, 0x00, 0x70, 0x47, 0x00, 0x00, 0x70, 0x47, 0x00, 0x00

@ Release-build four-argument display-output stub. Pushes r0-r3, immediately restores sp, and returns without output or side effects. Callers include banlist/settings setup, play_attack_flip_card_display_effect, dump_nclr_palette_entries, and tick_sio_deck_sync_round. This is the parameter-taking output-suppression member of the adjacent no-op cluster.
suppress_display_output:
    push {r0,r1,r2,r3}                       @ 080fa4cc 0fb4
    add sp,#0x10                             @ 080fa4ce 04b0
    bx lr                                    @ 080fa4d0 7047
    .zero  0x2

@ 空回调函数体, 单指令 bx lr 立即返回. 由 page_state_dispatcher (0x08019574, tags: banlist,font_jp,name_input,settings) 及其他 8 个页面状态机函数注册为 no-op 页面处理器槽位 (init/tick/exit 等). 不接受任何参数, 无任何副作用, 无返回值. 与同簇 0x080fa4c0/0x080fa4d8 均为相同结构的空 handler 占位, 区别于 suppress_assert_report (0x080fa4dc, 4 参数断言 nop).
return_void_handler:
    bx lr                                    @ 080fa4d4 7047
    .zero  0x2

@ Release-build zero-argument no-op. Executes only bx lr. Four call sites invoke it immediately after suppress_display_output: play_attack_flip_card_display_effect, tick_sio_deck_sync_session, init_system_hardware_and_drivers, and init_anim_state_with_ptnsect. Unlike suppress_assert_report, it has no prepared arguments.
return_void_noop:
    bx lr                                    @ 080fa4d8 7047
    .zero  0x2

@ 发布版空断言回调 (release build no-op). 由 GL/FS/nnsys/游戏各模块断言宏在条件不满足时调用; 接收 filename/line/expr/assert_type 后立即 bx lr, 不产生任何输出或副作用. 共 137 个调用函数、364 处调用点, 覆盖 GL_Common.c / GL_File.c / nnsys/g2d/*.c 等 26 个源文件模块.
suppress_assert_report:
    bx lr                                    @ 080fa4dc 7047
    .byte  0x00, 0x00, 0x01, 0x20, 0x70, 0x47

@ render_decimal_oam_digit_pair
@ Renders a two-digit decimal number (r2) as two OAM sprite entries, writing to OAM slots starting at base+0x18. Loops 2 times (r7 counting down from 2): each iteration gets current digit via r2 mod 10 (tile_id = 0x60+digit), next digit via r2 div 10; calls write_oam_entry_from_packed_args to write OAM. OAM y_coord starts at r1 (saved in r8) and decreases by 8 each iteration (sprite moves up 8px). Called by FUN_080fa7e4 (0x080fa7e4, tags: [font_jp]) during pack scene numeric display init.
@ Constants:
@   DIGIT_TILE_BASE = 0x60 (tile 0x60..0x69 = digits 0..9)
@   OAM_DIGIT_STEP = 8 (y offset per digit, upward)
render_decimal_oam_digit_pair:
    push {r4,r5,r6,r7,lr}                    @ 080fa4e4 f0b5
    .hword 0x4647    @ 080fa4e6 4746
    push {r7}                                @ 080fa4e8 80b4
    adds r5,r0,#0x0    @ 080fa4ea 051c
    .hword 0x4688    @ 080fa4ec 8846
    adds r6,r2,#0x0    @ 080fa4ee 161c
    adds r5,#0x18    @ 080fa4f0 1835
    movs r7,#0x2    @ 080fa4f2 0227
LAB_080fa4f4:
    .hword 0x4640    @ 080fa4f4 4046
    lsls r4,r0,#0x10    @ 080fa4f6 0404
    orrs r4,r5    @ 080fa4f8 2c43
    adds r0,r6,#0x0    @ 080fa4fa 301c
    movs r1,#0xa    @ 080fa4fc 0a21
    bl __modsi3                              @ 080fa4fe 14f0cdf8
    adds r2,r0,#0x0    @ 080fa502 021c
    adds r2,#0x60    @ 080fa504 6032
    lsls r2,r2,#0x10    @ 080fa506 1204
    lsrs r2,r2,#0x10    @ 080fa508 120c
    adds r0,r4,#0x0    @ 080fa50a 201c
    movs r1,#0x0    @ 080fa50c 0021
    bl write_oam_entry_from_packed_args      @ 080fa50e fbf72dfe
    adds r0,r6,#0x0    @ 080fa512 301c
    movs r1,#0xa    @ 080fa514 0a21
    bl __divsi3                              @ 080fa516 14f075f8
    adds r6,r0,#0x0    @ 080fa51a 061c
    subs r5,#0x8    @ 080fa51c 083d
    subs r7,#0x1    @ 080fa51e 013f
    cmp r7,#0x0                              @ 080fa520 002f
    bge LAB_080fa4f4                         @ 080fa522 e7da
    pop {r3}                                 @ 080fa524 08bc
    .hword 0x4698    @ 080fa526 9846
    pop {r4,r5,r6,r7}                        @ 080fa528 f0bc
    pop {r0}                                 @ 080fa52a 01bc
    bx r0                                    @ 080fa52c 0047
    .zero  0x2

@ render_nibble_pair_oam_from_table
@ Extracts two low nibbles from r2, looks up tile_id from ROM table at 0x09e5fa04, and writes two OAM sprite entries. r0=OAM base (+0x10 offset), r1=y_pos, r2=packed nibble field. Loops 2 times: each iteration extracts low 4 bits (AND 0xf), multiplies by 2 to index into ROM table (ldrh), calls write_oam_entry_from_packed_args; then asrs r5,#4 to get next nibble. Called by FUN_080fa7e4 (0x080fa7e4, tags: [font_jp]) alongside render_decimal_oam_digit_pair to render the pack scene numeric panel second row. ROM table at 0x09e5fa04 is a nibble-to-tile mapping table (16 entries). med confidence: table contents unverified.
@ Constants:
@   NIBBLE_TILE_TABLE = 0x09e5fa04 (16-entry nibble-to-tile-id ROM lookup)
render_nibble_pair_oam_from_table:
    push {r4,r5,r6,r7,lr}                    @ 080fa530 f0b5
    .hword 0x4647    @ 080fa532 4746
    push {r7}                                @ 080fa534 80b4
    adds r4,r0,#0x0    @ 080fa536 041c
    adds r7,r1,#0x0    @ 080fa538 0f1c
    adds r5,r2,#0x0    @ 080fa53a 151c
    adds r4,#0x10    @ 080fa53c 1034
    ldr r0, DAT_080fa56c                     @ 080fa53e 0b48
    .hword 0x4680    @ 080fa540 8046
    movs r6,#0x1    @ 080fa542 0126
LAB_080fa544:
    lsls r0,r7,#0x10    @ 080fa544 3804
    orrs r0,r4    @ 080fa546 2043
    movs r1,#0xf    @ 080fa548 0f21
    ands r1,r5    @ 080fa54a 2940
    lsls r1,r1,#0x1    @ 080fa54c 4900
    add r1,r8                                @ 080fa54e 4144
    ldrh r2,[r1,#0x0]                        @ 080fa550 0a88
    movs r1,#0x0    @ 080fa552 0021
    bl write_oam_entry_from_packed_args      @ 080fa554 fbf70afe
    asrs r5,r5,#0x4    @ 080fa558 2d11
    subs r4,#0x8    @ 080fa55a 083c
    subs r6,#0x1    @ 080fa55c 013e
    cmp r6,#0x0                              @ 080fa55e 002e
    bge LAB_080fa544                         @ 080fa560 f0da
    pop {r3}                                 @ 080fa562 08bc
    .hword 0x4698    @ 080fa564 9846
    pop {r4,r5,r6,r7}                        @ 080fa566 f0bc
    pop {r0}                                 @ 080fa568 01bc
    bx r0                                    @ 080fa56a 0047
DAT_080fa56c:
    .word  0x09e5fa04                     @ 080fa56c 04fae509

@ Run the SIO session callback registered by dispatch_pack_scene_frame. Guard against reentry and pass ctx+0x12 as the destination of dequeue_sio_receive_payload. Store the returned byte count in ctx+0x10 and check session status bit 0. Dispatch complete payloads on message types 0x5731 and 0x5733, including the eight-byte copy for type 0x5733.
tick_puzzle_prng_anim_entry:
    push {r4,r5,r6,r7,lr}                    @ 080fa570 f0b5
    ldr r5, DAT_080fa5bc                     @ 080fa572 124d
    ldrb r1,[r5,#0xe]                        @ 080fa574 a97b
    movs r4,#0x1    @ 080fa576 0124
    movs r6,#0x1    @ 080fa578 0126
    adds r0,r6,#0x0    @ 080fa57a 301c
    ands r0,r1    @ 080fa57c 0840
    cmp r0,#0x0                              @ 080fa57e 0028
    bne LAB_080fa628                         @ 080fa580 52d1
    adds r0,r1,#0x0    @ 080fa582 081c
    orrs r0,r4    @ 080fa584 2043
    strb r0,[r5,#0xe]                        @ 080fa586 a873
    adds r7,r5,#0x0    @ 080fa588 2f1c
    adds r7,#0x12    @ 080fa58a 1237
    adds r0,r7,#0x0    @ 080fa58c 381c
    bl dequeue_sio_receive_payload           @ 080fa58e f3f7b5f8
    adds r2,r0,#0x0    @ 080fa592 021c
    strh r2,[r5,#0x10]                       @ 080fa594 2a82
    ldr r0, PTR_gPrng_080fa5c0               @ 080fa596 0a48
    movs r1,#0xe0    @ 080fa598 e021
    lsls r1,r1,#0x1    @ 080fa59a 4900
    adds r0,r0,r1    @ 080fa59c 4018
    ldr r1,[r0,#0x0]                         @ 080fa59e 0168
    ldr r0, DAT_080fa5c4                     @ 080fa5a0 0848
    adds r1,r1,r0    @ 080fa5a2 0918
    adds r0,r6,#0x0    @ 080fa5a4 301c
    ldrb r1,[r1,#0x0]                        @ 080fa5a6 0978
    ands r0,r1    @ 080fa5a8 0840
    cmp r0,#0x0                              @ 080fa5aa 0028
    beq LAB_080fa5c8                         @ 080fa5ac 0cd0
    movs r0,#0x2    @ 080fa5ae 0220
    rsbs r0,r0,#0    @ 080fa5b0 4042
    ldrb r1,[r5,#0xe]                        @ 080fa5b2 a97b
    ands r0,r1    @ 080fa5b4 0840
    strb r0,[r5,#0xe]                        @ 080fa5b6 a873
    b LAB_080fa628                           @ 080fa5b8 36e0
    .zero  0x2
DAT_080fa5bc:
    .word  0x02029eb0                     @ 080fa5bc b09e0202
PTR_gPrng_080fa5c0:
    .word  gPrng                          @ 080fa5c0 40000003
DAT_080fa5c4:
    .word  0x00000584                     @ 080fa5c4 84050000
LAB_080fa5c8:
    lsls r0,r2,#0x10    @ 080fa5c8 1004
    cmp r0,#0x0                              @ 080fa5ca 0028
    bne LAB_080fa5da                         @ 080fa5cc 05d1
    movs r0,#0x2    @ 080fa5ce 0220
    rsbs r0,r0,#0    @ 080fa5d0 4042
    ldrb r2,[r5,#0xe]                        @ 080fa5d2 aa7b
    ands r0,r2    @ 080fa5d4 1040
    strb r0,[r5,#0xe]                        @ 080fa5d6 a873
    b LAB_080fa628                           @ 080fa5d8 26e0
LAB_080fa5da:
    ldrh r1,[r5,#0x12]                       @ 080fa5da 698a
    ldr r0, DAT_080fa5ec                     @ 080fa5dc 0348
    cmp r1,r0                                @ 080fa5de 8142
    beq LAB_080fa5f0                         @ 080fa5e0 06d0
    adds r0,#0x2    @ 080fa5e2 0230
    cmp r1,r0                                @ 080fa5e4 8142
    beq LAB_080fa5f8                         @ 080fa5e6 07d0
    b LAB_080fa61c                           @ 080fa5e8 18e0
    .zero  0x2
DAT_080fa5ec:
    .word  0x00005731                     @ 080fa5ec 31570000
LAB_080fa5f0:
    ldrb r0,[r5,#0x0]                        @ 080fa5f0 2878
    orrs r0,r4    @ 080fa5f2 2043
    strb r0,[r5,#0x0]                        @ 080fa5f4 2870
    b LAB_080fa61c                           @ 080fa5f6 11e0
LAB_080fa5f8:
    ldrb r0,[r5,#0x0]                        @ 080fa5f8 2878
    orrs r0,r4    @ 080fa5fa 2043
    strb r0,[r5,#0x0]                        @ 080fa5fc 2870
    ldr r0, DAT_080fa630                     @ 080fa5fe 0c48
    adds r4,r5,r0    @ 080fa600 2c18
    ldrb r1,[r4,#0x0]                        @ 080fa602 2178
    lsls r0,r1,#0x3    @ 080fa604 c800
    movs r2,#0x8a    @ 080fa606 8a22
    lsls r2,r2,#0x1    @ 080fa608 5200
    adds r1,r5,r2    @ 080fa60a a918
    adds r0,r0,r1    @ 080fa60c 4018
    adds r1,r7,#0x0    @ 080fa60e 391c
    movs r2,#0x8    @ 080fa610 0822
    bl copy_memory_dma3_with_cpu_fallback    @ 080fa612 faf779fc
    ldrb r0,[r4,#0x0]                        @ 080fa616 2078
    adds r0,#0x1    @ 080fa618 0130
    strb r0,[r4,#0x0]                        @ 080fa61a 2070
LAB_080fa61c:
    ldr r1, DAT_080fa634                     @ 080fa61c 0549
    movs r0,#0x2    @ 080fa61e 0220
    rsbs r0,r0,#0    @ 080fa620 4042
    ldrb r2,[r1,#0xe]                        @ 080fa622 8a7b
    ands r0,r2    @ 080fa624 1040
    strb r0,[r1,#0xe]                        @ 080fa626 8873
LAB_080fa628:
    pop {r4,r5,r6,r7}                        @ 080fa628 f0bc
    pop {r0}                                 @ 080fa62a 01bc
    bx r0                                    @ 080fa62c 0047
    .zero  0x2
DAT_080fa630:
    .word  0x00000914                     @ 080fa630 14090000
DAT_080fa634:
    .word  0x02029eb0                     @ 080fa634 b09e0202

@ Initialize a 0x20 by 4 tile buffer with setup_line_buf_pos_and_font. Select the font from font_jp_base_table using bit 1 of the updated gFontJpCtx flags. Pass the input string from r0 in r3 to render_text_with_packed_glyph_style_a with X=8, Y=0 and style=5. Commit the rendered line buffer to BG character VRAM at 0x06005c00.
render_pack_label_text_to_vram:
    push {r4,lr}                             @ 080fa638 10b5
    adds r4,r0,#0x0    @ 080fa63a 041c
    movs r0,#0x20    @ 080fa63c 2020
    movs r1,#0x4    @ 080fa63e 0421
    bl setup_line_buf_pos_and_font           @ 080fa640 f6f7b8fa
    ldr r2, DAT_080fa67c                     @ 080fa644 0d4a
    movs r0,#0x2    @ 080fa646 0220
    rsbs r0,r0,#0    @ 080fa648 4042
    ldrb r1,[r2,#0x8]                        @ 080fa64a 117a
    ands r0,r1    @ 080fa64c 0840
    movs r1,#0x2    @ 080fa64e 0221
    orrs r0,r1    @ 080fa650 0843
    strb r0,[r2,#0x8]                        @ 080fa652 1072
    ldr r1, PTR_font_jp_base_table_080fa680  @ 080fa654 0a49
    lsls r0,r0,#0x1e    @ 080fa656 8007
    lsrs r0,r0,#0x1f    @ 080fa658 c00f
    lsls r0,r0,#0x2    @ 080fa65a 8000
    adds r0,r0,r1    @ 080fa65c 4018
    ldr r0,[r0,#0x0]                         @ 080fa65e 0068
    str r0,[r2,#0x4]                         @ 080fa660 5060
    movs r0,#0x8    @ 080fa662 0820
    movs r1,#0x0    @ 080fa664 0021
    movs r2,#0x5    @ 080fa666 0522
    adds r3,r4,#0x0    @ 080fa668 231c
    bl render_text_with_packed_glyph_style_a @ 080fa66a f8f7d7fa
    ldr r0, DAT_080fa684                     @ 080fa66e 0548
    movs r1,#0x0    @ 080fa670 0021
    bl commit_line_buffer_to_sprite_vram     @ 080fa672 f8f7ebfb
    pop {r4}                                 @ 080fa676 10bc
    pop {r0}                                 @ 080fa678 01bc
    bx r0                                    @ 080fa67a 0047
DAT_080fa67c:
    .word  0x02006ed0                     @ 080fa67c d06e0002
PTR_font_jp_base_table_080fa680:
    .word  font_jp_base_table             @ 080fa680 54f8e509
DAT_080fa684:
    .word  0x06005c00                     @ 080fa684 005c0006

@ Pack state machine B (table 0x09e5fa24) case 0 handler. Two-instruction body: movs r0,#1; bx lr.
@ Returns 1 unconditionally, signaling to dispatch_pack_state_handler_b that the current state is ready to advance. No parameters or side-effects.
return_pack_state_ready:
    movs r0,#0x1    @ 080fa688 0120
    bx lr                                    @ 080fa68a 7047

@ Pack state machine B (table 0x09e5fa24) case 1 handler. Manages three sub-phases of the pack scene initialization sequence.
@ Sub-phase is determined by bits[13:6] of gPrng+0x206 (r4):
@   r4=0: full scene init (reset_affine_bg + store_ewram_ctx + reset_display_and_obj_vram + upload_pack_vram + reset_bg_scroll + disable_blend + apply_blend_fadeout);
@   r4=1: tile_2d_row_copy + render pack label text to VRAM;
@   r4>=2: set DISPCNT and call tick_blend_step_by_delta.
@ Each sub-phase completion increments r4 and writes it back to the state field. Returns 0 (waiting) or 1 (done).
@ 
@ Constants:
@ - STATE_FIELD_OFFSET = 0x206 (gPrng+0x206)
@ - STATE_BITS = bits[13:6] (lsls#0x12; lsrs#0x18)
@ - DISPCNT = 0x4000000 (0x80<<0x13)
@ - DISPCNT_BG_ENABLE = 0x1100 (0x88<<5, BG enable bits)
@ - BLEND_DELTA = 4 (tick_blend_step_by_delta parameter)
@ - BG0CNT = 0x4000008 (BG0 control register, written 5)
@ - PACK_TILE_SRC = 0x06010000 (tile_2d_row_copy source)
@ - TILE_COLS = 0x10; TILE_ROWS = 0x8 (tile_2d_row_copy parameters)
tick_pack_scene_init_sequence:
    push {r4,r5,r6,lr}                       @ 080fa68c 70b5
    ldr r6, DWORD_080fa6bc                   @ 080fa68e 0b4e
    ldr r0, DWORD_080fa6c0                   @ 080fa690 0b48
    adds r5,r6,r0    @ 080fa692 3518
    ldrh r1,[r5,#0x0]                        @ 080fa694 2988
    lsls r0,r1,#0x12    @ 080fa696 8804
    lsrs r4,r0,#0x18    @ 080fa698 040e
    cmp r4,#0x0                              @ 080fa69a 002c
    beq LAB_080fa6c4                         @ 080fa69c 12d0
    cmp r4,#0x1                              @ 080fa69e 012c
    beq LAB_080fa724                         @ 080fa6a0 40d0
    movs r2,#0x80    @ 080fa6a2 8022
    lsls r2,r2,#0x13    @ 080fa6a4 d204
    ldrh r0,[r2,#0x0]                        @ 080fa6a6 1088
    movs r3,#0x88    @ 080fa6a8 8823
    lsls r3,r3,#0x5    @ 080fa6aa 5b01
    adds r1,r3,#0x0    @ 080fa6ac 191c
    orrs r0,r1    @ 080fa6ae 0843
    strh r0,[r2,#0x0]                        @ 080fa6b0 1080
    movs r0,#0x4    @ 080fa6b2 0420
    bl tick_blend_step_by_delta              @ 080fa6b4 fbf700f9
    b LAB_080fa7b2                           @ 080fa6b8 7be0
    .zero  0x2
DWORD_080fa6bc:
    .word  gPrng                          @ 080fa6bc 40000003
DWORD_080fa6c0:
    .word  0x00000206                     @ 080fa6c0 06020000
LAB_080fa6c4:
    bl reset_affine_bg_matrix_and_scroll     @ 080fa6c4 f3f7cafb
    ldr r0, DWORD_080fa714                   @ 080fa6c8 1248
    bl store_ewram_ctx_ptr_and_clear_mode_flags @ 080fa6ca f9f7e9fd
    ldr r0, DWORD_080fa718                   @ 080fa6ce 1248
    bl reset_display_and_obj_vram            @ 080fa6d0 fcf7d0ff
    bl upload_pack_vram_and_palette          @ 080fa6d4 fbf7e0f9
    bl reset_all_bg_scroll_regs_and_shadows  @ 080fa6d8 fbf7d6f9
    bl disable_blend_and_clear_step          @ 080fa6dc faf77aff
    bl apply_blend_fadeout_flat              @ 080fa6e0 fbf776f8
    movs r0,#0xba    @ 080fa6e4 ba20
    lsls r0,r0,#0x1    @ 080fa6e6 4000
    adds r1,r6,r0    @ 080fa6e8 3118
    movs r0,#0x1    @ 080fa6ea 0120
    strh r0,[r1,#0x0]                        @ 080fa6ec 0880
    movs r0,#0x80    @ 080fa6ee 8020
    lsls r0,r0,#0x13    @ 080fa6f0 c004
    strh r4,[r0,#0x0]                        @ 080fa6f2 0480
    ldr r1, DWORD_080fa71c                   @ 080fa6f4 0949
    movs r0,#0x5    @ 080fa6f6 0520
    strh r0,[r1,#0x0]                        @ 080fa6f8 0880
    ldrh r2,[r5,#0x0]                        @ 080fa6fa 2a88
    lsls r1,r2,#0x12    @ 080fa6fc 9104
    lsrs r1,r1,#0x18    @ 080fa6fe 090e
    adds r1,#0x1    @ 080fa700 0131
    movs r0,#0xff    @ 080fa702 ff20
    ands r1,r0    @ 080fa704 0140
    lsls r1,r1,#0x6    @ 080fa706 8901
    ldr r0, DWORD_080fa720                   @ 080fa708 0548
    ands r0,r2    @ 080fa70a 1040
    orrs r0,r1    @ 080fa70c 0843
    strh r0,[r5,#0x0]                        @ 080fa70e 2880
    b LAB_080fa7b0                           @ 080fa710 4ee0
    .zero  0x2
DWORD_080fa714:
    .word  gDemoState                     @ 080fa714 c09e0202
DWORD_080fa718:
    .word  pack_ui_state                  @ 080fa718 50580003
DWORD_080fa71c:
    .word  BG0CNT                         @ 080fa71c 08000004
DWORD_080fa720:
    .word  0xffffc03f                     @ 080fa720 3fc0ffff
LAB_080fa724:
    ldr r0, DWORD_080fa7b8                   @ 080fa724 2448
    ldr r1, DWORD_080fa7bc                   @ 080fa726 2549
    movs r2,#0x10    @ 080fa728 1022
    movs r3,#0x8    @ 080fa72a 0823
    bl tile_2d_row_copy                      @ 080fa72c fcf7d2fe
    movs r3,#0xc0    @ 080fa730 c023
    lsls r3,r3,#0x13    @ 080fa732 db04
    movs r0,#0x20    @ 080fa734 2020
    movs r2,#0x80    @ 080fa736 8022
    lsls r2,r2,#0x3    @ 080fa738 d200
LAB_080fa73a:
    adds r1,r0,#0x0    @ 080fa73a 011c
    adds r0,r1,#0x1    @ 080fa73c 481c
    lsls r0,r0,#0x10    @ 080fa73e 0004
    lsrs r0,r0,#0x10    @ 080fa740 000c
    strh r1,[r3,#0x0]                        @ 080fa742 1980
    adds r3,#0x2    @ 080fa744 0233
    subs r2,#0x1    @ 080fa746 013a
    cmp r2,#0x0                              @ 080fa748 002a
    bne LAB_080fa73a                         @ 080fa74a f6d1
    movs r0,#0x20    @ 080fa74c 2020
    movs r1,#0x14    @ 080fa74e 1421
    bl setup_line_buf_pos_and_font           @ 080fa750 f6f730fa
    ldr r2, DWORD_080fa7c0                   @ 080fa754 1a4a
    movs r0,#0x2    @ 080fa756 0220
    rsbs r0,r0,#0    @ 080fa758 4042
    ldrb r1,[r2,#0x8]                        @ 080fa75a 117a
    ands r0,r1    @ 080fa75c 0840
    movs r1,#0x2    @ 080fa75e 0221
    orrs r0,r1    @ 080fa760 0843
    strb r0,[r2,#0x8]                        @ 080fa762 1072
    ldr r1, DWORD_080fa7c4                   @ 080fa764 1749
    lsls r0,r0,#0x1e    @ 080fa766 8007
    lsrs r0,r0,#0x1f    @ 080fa768 c00f
    lsls r0,r0,#0x2    @ 080fa76a 8000
    adds r0,r0,r1    @ 080fa76c 4018
    ldr r0,[r0,#0x0]                         @ 080fa76e 0068
    str r0,[r2,#0x4]                         @ 080fa770 5060
    ldr r2, DWORD_080fa7c8                   @ 080fa772 154a
    ldr r4, DWORD_080fa7cc                   @ 080fa774 154c
    movs r0,#0x40    @ 080fa776 4020
    movs r1,#0xc    @ 080fa778 0c21
    adds r3,r4,#0x0    @ 080fa77a 231c
    bl render_text_with_packed_glyph_style_a @ 080fa77c f8f74efa
    ldr r2, DWORD_080fa7d0                   @ 080fa780 134a
    movs r0,#0x40    @ 080fa782 4020
    movs r1,#0xc    @ 080fa784 0c21
    adds r3,r4,#0x0    @ 080fa786 231c
    bl render_text_with_packed_glyph_style_a @ 080fa788 f8f748fa
    ldr r0, DWORD_080fa7d4                   @ 080fa78c 1148
    movs r1,#0x0    @ 080fa78e 0021
    bl commit_line_buffer_to_sprite_vram     @ 080fa790 f8f75cfb
    ldr r2, DWORD_080fa7d8                   @ 080fa794 104a
    ldr r3, DWORD_080fa7dc                   @ 080fa796 114b
    adds r2,r2,r3    @ 080fa798 d218
    ldrh r3,[r2,#0x0]                        @ 080fa79a 1388
    lsls r1,r3,#0x12    @ 080fa79c 9904
    lsrs r1,r1,#0x18    @ 080fa79e 090e
    adds r1,#0x1    @ 080fa7a0 0131
    movs r0,#0xff    @ 080fa7a2 ff20
    ands r1,r0    @ 080fa7a4 0140
    lsls r1,r1,#0x6    @ 080fa7a6 8901
    ldr r0, DWORD_080fa7e0                   @ 080fa7a8 0d48
    ands r0,r3    @ 080fa7aa 1840
    orrs r0,r1    @ 080fa7ac 0843
    strh r0,[r2,#0x0]                        @ 080fa7ae 1080
LAB_080fa7b0:
    movs r0,#0x0    @ 080fa7b0 0020
LAB_080fa7b2:
    pop {r4,r5,r6}                           @ 080fa7b2 70bc
    pop {r1}                                 @ 080fa7b4 02bc
    bx r1                                    @ 080fa7b6 0847
DWORD_080fa7b8:
    .word  0x06010000                     @ 080fa7b8 00000106
DWORD_080fa7bc:
    .word  0x09ccd2b0                     @ 080fa7bc b0d2cc09
DWORD_080fa7c0:
    .word  0x02006ed0                     @ 080fa7c0 d06e0002
DWORD_080fa7c4:
    .word  font_jp_base_table             @ 080fa7c4 54f8e509
DWORD_080fa7c8:
    .word  0x00008406                     @ 080fa7c8 06840000
DWORD_080fa7cc:
    .word  0x09e4f588                     @ 080fa7cc 88f5e409
DWORD_080fa7d0:
    .word  0x00000401                     @ 080fa7d0 01040000
DWORD_080fa7d4:
    .word  0x06004400                     @ 080fa7d4 00440006
DWORD_080fa7d8:
    .word  gPrng                          @ 080fa7d8 40000003
DWORD_080fa7dc:
    .word  0x00000206                     @ 080fa7dc 06020000
DWORD_080fa7e0:
    .word  0xffffc03f                     @ 080fa7e0 3fc0ffff

@ Dispatch pack-scene frames through a 12-entry switch. The instruction at 080fa808 is 0x4687 (mov pc, r0) and branches to the target loaded from the table. State 0 clears work data, sets up SIO and renders the pack label. States 1 and 2 use queue_sio_send_payload. State 10 tears down the SIO link when the counter reaches 0x3c. State 11 clears the packed stage field at gPrng+0x206. States 3 through 9 use the default sprite and pack-card display path. The frame driver calls this indirectly.
@ 
@ Constants:
@ SIO_COUNTER_MAX=0x3c (SIO frame counter upper limit, case A triggers teardown)
@ GPRNG_AUX_OFF=0x206 (case B clears gPrng auxiliary field)
@ CASE_COUNT=0xc (switch branch total count 0..0xb)
dispatch_pack_scene_frame:
    push {r4,r5,r6,r7,lr}                    @ 080fa7e4 f0b5
    .hword 0x4647    @ 080fa7e6 4746
    push {r7}                                @ 080fa7e8 80b4
    sub sp,#0x8                              @ 080fa7ea 82b0
    ldr r0, PTR_gPrng_080fa80c               @ 080fa7ec 0748
    ldr r2, DAT_080fa810                     @ 080fa7ee 084a
    adds r1,r0,r2    @ 080fa7f0 8118
    ldrh r1,[r1,#0x0]                        @ 080fa7f2 0988
    lsls r1,r1,#0x12    @ 080fa7f4 8904
    lsrs r1,r1,#0x18    @ 080fa7f6 090e
    adds r7,r0,#0x0    @ 080fa7f8 071c
    cmp r1,#0xb                              @ 080fa7fa 0b29
    bls LAB_080fa800                         @ 080fa7fc 00d9
    b switchD_080fa808__caseD_3              @ 080fa7fe 1fe1
LAB_080fa800:
    lsls r0,r1,#0x2    @ 080fa800 8800
    ldr r1, DAT_080fa814                     @ 080fa802 0449
    adds r0,r0,r1    @ 080fa804 4018
    ldr r0,[r0,#0x0]                         @ 080fa806 0068
switchD_080fa808__switchD:
    .hword 0x4687    @ 080fa808 8746
    .zero  0x2
PTR_gPrng_080fa80c:
    .word  gPrng                          @ 080fa80c 40000003
DAT_080fa810:
    .word  0x00000206                     @ 080fa810 06020000
DAT_080fa814:
    .word  0x080fa818                     @ 080fa814 18a80f08
switchD_080fa808__switchdataD_080fa818:
    .word  0x080fa848                     @ 080fa818 48a80f08
    .word  0x080fa8a4                     @ 080fa81c a4a80f08
    .word  0x080fa8c8                     @ 080fa820 c8a80f08
    .word  0x080faa40                     @ 080fa824 40aa0f08
    .word  0x080faa40                     @ 080fa828 40aa0f08
    .word  0x080faa40                     @ 080fa82c 40aa0f08
    .word  0x080faa40                     @ 080fa830 40aa0f08
    .word  0x080faa40                     @ 080fa834 40aa0f08
    .word  0x080faa40                     @ 080fa838 40aa0f08
    .word  0x080faa40                     @ 080fa83c 40aa0f08
    .word  0x080fa9b4                     @ 080fa840 b4a90f08
    .word  0x080faa28                     @ 080fa844 28aa0f08
switchD_080fa808__caseD_0:
    ldr r0, DAT_080fa884                     @ 080fa848 0e48
    ldr r1, DAT_080fa888                     @ 080fa84a 0f49
    bl zero_fill_by_halfword                 @ 080fa84c faf712fb
    ldr r0, DAT_080fa88c                     @ 080fa850 0e48
    ldr r1, DAT_080fa890                     @ 080fa852 0f49
    bl setup_sio_link_session                @ 080fa854 f3f79cfa
    ldr r0, DAT_080fa894                     @ 080fa858 0e48
    bl render_pack_label_text_to_vram        @ 080fa85a fff7edfe
    ldr r2, PTR_gPrng_080fa898               @ 080fa85e 0e4a
    ldr r3, DAT_080fa89c                     @ 080fa860 0e4b
    adds r1,r2,r3    @ 080fa862 d118
    movs r0,#0x3f    @ 080fa864 3f20
    ldrb r5,[r1,#0x0]                        @ 080fa866 0d78
    ands r0,r5    @ 080fa868 2840
    strb r0,[r1,#0x0]                        @ 080fa86a 0870
    movs r0,#0x82    @ 080fa86c 8220
    lsls r0,r0,#0x2    @ 080fa86e 8000
    adds r1,r2,r0    @ 080fa870 1118
    movs r0,#0x40    @ 080fa872 4020
    rsbs r0,r0,#0    @ 080fa874 4042
    ldrb r3,[r1,#0x0]                        @ 080fa876 0b78
    ands r0,r3    @ 080fa878 1840
    strb r0,[r1,#0x0]                        @ 080fa87a 0870
    ldr r5, DAT_080fa8a0                     @ 080fa87c 084d
    adds r2,r2,r5    @ 080fa87e 5219
    b LAB_080fa8e0                           @ 080fa880 2ee0
    .zero  0x2
DAT_080fa884:
    .word  0x02029eb0                     @ 080fa884 b09e0202
DAT_080fa888:
    .word  0x00000918                     @ 080fa888 18090000
DAT_080fa88c:
    .word  0x0202a7d0                     @ 080fa88c d0a70202
DAT_080fa890:
    .word  0x080fa571                     @ 080fa890 71a50f08
DAT_080fa894:
    .word  0x09e4f598                     @ 080fa894 98f5e409
PTR_gPrng_080fa898:
    .word  gPrng                          @ 080fa898 40000003
DAT_080fa89c:
    .word  0x00000207                     @ 080fa89c 07020000
DAT_080fa8a0:
    .word  0x00000206                     @ 080fa8a0 06020000
switchD_080fa808__caseD_1:
    .hword 0x4669    @ 080fa8a4 6946
    ldr r0, DAT_080fa8bc                     @ 080fa8a6 0548
    strh r0,[r1,#0x0]                        @ 080fa8a8 0880
    .hword 0x4668    @ 080fa8aa 6846
    movs r1,#0x8    @ 080fa8ac 0821
    bl queue_sio_send_payload                @ 080fa8ae f2f7d3ff
    ldr r2, PTR_gPrng_080fa8c0               @ 080fa8b2 034a
    ldr r0, DAT_080fa8c4                     @ 080fa8b4 0348
    adds r2,r2,r0    @ 080fa8b6 1218
    b LAB_080fa8e0                           @ 080fa8b8 12e0
    .zero  0x2
DAT_080fa8bc:
    .word  0x00005731                     @ 080fa8bc 31570000
PTR_gPrng_080fa8c0:
    .word  gPrng                          @ 080fa8c0 40000003
DAT_080fa8c4:
    .word  0x00000206                     @ 080fa8c4 06020000
switchD_080fa808__caseD_2:
    ldr r1, DAT_080fa8fc                     @ 080fa8c8 0c49
    movs r0,#0x1    @ 080fa8ca 0120
    ldrb r1,[r1,#0x0]                        @ 080fa8cc 0978
    ands r0,r1    @ 080fa8ce 0840
    cmp r0,#0x0                              @ 080fa8d0 0028
    beq LAB_080fa910                         @ 080fa8d2 1dd0
    ldr r0, DAT_080fa900                     @ 080fa8d4 0a48
    bl render_pack_label_text_to_vram        @ 080fa8d6 fff7affe
    ldr r2, PTR_gPrng_080fa904               @ 080fa8da 0a4a
    ldr r1, DAT_080fa908                     @ 080fa8dc 0a49
    adds r2,r2,r1    @ 080fa8de 5218
LAB_080fa8e0:
    ldrh r3,[r2,#0x0]                        @ 080fa8e0 1388
    lsls r1,r3,#0x12    @ 080fa8e2 9904
    lsrs r1,r1,#0x18    @ 080fa8e4 090e
    adds r1,#0x1    @ 080fa8e6 0131
    movs r0,#0xff    @ 080fa8e8 ff20
    ands r1,r0    @ 080fa8ea 0140
    lsls r1,r1,#0x6    @ 080fa8ec 8901
    ldr r0, DAT_080fa90c                     @ 080fa8ee 0748
    ands r0,r3    @ 080fa8f0 1840
    orrs r0,r1    @ 080fa8f2 0843
    strh r0,[r2,#0x0]                        @ 080fa8f4 1080
LAB_080fa8f6:
    movs r0,#0x0    @ 080fa8f6 0020
    b LAB_080fac20                           @ 080fa8f8 92e1
    .zero  0x2
DAT_080fa8fc:
    .word  0x02029eb0                     @ 080fa8fc b09e0202
DAT_080fa900:
    .word  0x09e4f5a8                     @ 080fa900 a8f5e409
PTR_gPrng_080fa904:
    .word  gPrng                          @ 080fa904 40000003
DAT_080fa908:
    .word  0x00000206                     @ 080fa908 06020000
DAT_080fa90c:
    .word  0xffffc03f                     @ 080fa90c 3fc0ffff
LAB_080fa910:
    ldr r2, DAT_080fa988                     @ 080fa910 1d4a
    adds r6,r7,r2    @ 080fa912 be18
    ldrb r3,[r6,#0x0]                        @ 080fa914 3378
    lsrs r0,r3,#0x6    @ 080fa916 9809
    movs r5,#0x82    @ 080fa918 8225
    lsls r5,r5,#0x2    @ 080fa91a ad00
    adds r4,r7,r5    @ 080fa91c 7c19
    movs r5,#0x3f    @ 080fa91e 3f25
    adds r1,r5,#0x0    @ 080fa920 291c
    ldrb r2,[r4,#0x0]                        @ 080fa922 2278
    ands r1,r2    @ 080fa924 1140
    lsls r1,r1,#0x2    @ 080fa926 8900
    orrs r1,r0    @ 080fa928 0143
    adds r1,#0x1    @ 080fa92a 0131
    movs r0,#0x3    @ 080fa92c 0320
    ands r0,r1    @ 080fa92e 0840
    lsls r0,r0,#0x6    @ 080fa930 8001
    adds r2,r5,#0x0    @ 080fa932 2a1c
    ands r2,r3    @ 080fa934 1a40
    orrs r2,r0    @ 080fa936 0243
    strb r2,[r6,#0x0]                        @ 080fa938 3270
    lsrs r1,r1,#0x2    @ 080fa93a 8908
    ands r1,r5    @ 080fa93c 2940
    movs r3,#0x40    @ 080fa93e 4023
    rsbs r3,r3,#0    @ 080fa940 5b42
    .hword 0x4698    @ 080fa942 9846
    .hword 0x4640    @ 080fa944 4046
    ldrb r3,[r4,#0x0]                        @ 080fa946 2378
    ands r0,r3    @ 080fa948 1840
    orrs r0,r1    @ 080fa94a 0843
    strb r0,[r4,#0x0]                        @ 080fa94c 2070
    lsrs r2,r2,#0x6    @ 080fa94e 9209
    adds r0,r5,#0x0    @ 080fa950 281c
    ldrb r1,[r4,#0x0]                        @ 080fa952 2178
    ands r0,r1    @ 080fa954 0840
    lsls r1,r0,#0x2    @ 080fa956 8100
    orrs r1,r2    @ 080fa958 1143
    cmp r1,#0xf0                             @ 080fa95a f029
    ble LAB_080fa998                         @ 080fa95c 1cdd
    ldr r0, DAT_080fa98c                     @ 080fa95e 0b48
    bl render_pack_label_text_to_vram        @ 080fa960 fff76afe
    ldr r3, DAT_080fa990                     @ 080fa964 0a4b
    adds r2,r7,r3    @ 080fa966 fa18
    ldr r0, DAT_080fa994                     @ 080fa968 0a48
    ldrh r1,[r2,#0x0]                        @ 080fa96a 1188
    ands r0,r1    @ 080fa96c 0840
    adds r3,#0x7a    @ 080fa96e 7a33
    adds r1,r3,#0x0    @ 080fa970 191c
    orrs r0,r1    @ 080fa972 0843
    strh r0,[r2,#0x0]                        @ 080fa974 1080
    adds r0,r5,#0x0    @ 080fa976 281c
    ldrb r5,[r6,#0x0]                        @ 080fa978 3578
    ands r0,r5    @ 080fa97a 2840
    strb r0,[r6,#0x0]                        @ 080fa97c 3070
    .hword 0x4640    @ 080fa97e 4046
    ldrb r1,[r4,#0x0]                        @ 080fa980 2178
    ands r0,r1    @ 080fa982 0840
    strb r0,[r4,#0x0]                        @ 080fa984 2070
    b LAB_080fa8f6                           @ 080fa986 b6e7
DAT_080fa988:
    .word  0x00000207                     @ 080fa988 07020000
DAT_080fa98c:
    .word  0x09e4f5b8                     @ 080fa98c b8f5e409
DAT_080fa990:
    .word  0x00000206                     @ 080fa990 06020000
DAT_080fa994:
    .word  0xffffc03f                     @ 080fa994 3fc0ffff
LAB_080fa998:
    movs r0,#0x2    @ 080fa998 0220
    ands r1,r0    @ 080fa99a 0140
    cmp r1,#0x0                              @ 080fa99c 0029
    beq LAB_080fa8f6                         @ 080fa99e aad0
    .hword 0x4669    @ 080fa9a0 6946
    ldr r0, DAT_080fa9b0                     @ 080fa9a2 0348
    strh r0,[r1,#0x0]                        @ 080fa9a4 0880
    .hword 0x4668    @ 080fa9a6 6846
    movs r1,#0x8    @ 080fa9a8 0821
    bl queue_sio_send_payload                @ 080fa9aa f2f755ff
    b LAB_080fa8f6                           @ 080fa9ae a2e7
DAT_080fa9b0:
    .word  0x00005731                     @ 080fa9b0 31570000
switchD_080fa808__caseD_a:
    ldr r2, DAT_080faa1c                     @ 080fa9b4 194a
    adds r6,r7,r2    @ 080fa9b6 be18
    ldrb r5,[r6,#0x0]                        @ 080fa9b8 3578
    lsrs r0,r5,#0x6    @ 080fa9ba a809
    movs r3,#0x82    @ 080fa9bc 8223
    lsls r3,r3,#0x2    @ 080fa9be 9b00
    adds r4,r7,r3    @ 080fa9c0 fc18
    movs r3,#0x3f    @ 080fa9c2 3f23
    adds r1,r3,#0x0    @ 080fa9c4 191c
    ldrb r2,[r4,#0x0]                        @ 080fa9c6 2278
    ands r1,r2    @ 080fa9c8 1140
    lsls r1,r1,#0x2    @ 080fa9ca 8900
    orrs r1,r0    @ 080fa9cc 0143
    adds r1,#0x1    @ 080fa9ce 0131
    movs r0,#0x3    @ 080fa9d0 0320
    ands r0,r1    @ 080fa9d2 0840
    lsls r0,r0,#0x6    @ 080fa9d4 8001
    adds r2,r3,#0x0    @ 080fa9d6 1a1c
    ands r2,r5    @ 080fa9d8 2a40
    orrs r2,r0    @ 080fa9da 0243
    strb r2,[r6,#0x0]                        @ 080fa9dc 3270
    lsrs r1,r1,#0x2    @ 080fa9de 8908
    ands r1,r3    @ 080fa9e0 1940
    movs r0,#0x40    @ 080fa9e2 4020
    rsbs r0,r0,#0    @ 080fa9e4 4042
    ldrb r5,[r4,#0x0]                        @ 080fa9e6 2578
    ands r0,r5    @ 080fa9e8 2840
    orrs r0,r1    @ 080fa9ea 0843
    strb r0,[r4,#0x0]                        @ 080fa9ec 2070
    lsrs r2,r2,#0x6    @ 080fa9ee 9209
    ands r3,r0    @ 080fa9f0 0340
    lsls r3,r3,#0x2    @ 080fa9f2 9b00
    orrs r3,r2    @ 080fa9f4 1343
    cmp r3,#0x3c                             @ 080fa9f6 3c2b
    bgt LAB_080fa9fc                         @ 080fa9f8 00dc
    b LAB_080fa8f6                           @ 080fa9fa 7ce7
LAB_080fa9fc:
    bl teardown_sio_link_session             @ 080fa9fc f3f714fa
    ldr r0, DAT_080faa20                     @ 080faa00 0748
    adds r3,r7,r0    @ 080faa02 3b18
    ldrh r2,[r3,#0x0]                        @ 080faa04 1a88
    lsls r1,r2,#0x12    @ 080faa06 9104
    lsrs r1,r1,#0x18    @ 080faa08 090e
    adds r1,#0x1    @ 080faa0a 0131
    movs r0,#0xff    @ 080faa0c ff20
    ands r1,r0    @ 080faa0e 0140
    lsls r1,r1,#0x6    @ 080faa10 8901
    ldr r0, DAT_080faa24                     @ 080faa12 0448
    ands r0,r2    @ 080faa14 1040
    orrs r0,r1    @ 080faa16 0843
    strh r0,[r3,#0x0]                        @ 080faa18 1880
    b LAB_080fa8f6                           @ 080faa1a 6ce7
DAT_080faa1c:
    .word  0x00000207                     @ 080faa1c 07020000
DAT_080faa20:
    .word  0x00000206                     @ 080faa20 06020000
DAT_080faa24:
    .word  0xffffc03f                     @ 080faa24 3fc0ffff
switchD_080fa808__caseD_b:
    ldr r2, DAT_080faa38                     @ 080faa28 034a
    adds r1,r7,r2    @ 080faa2a b918
    ldr r0, DAT_080faa3c                     @ 080faa2c 0348
    ldrh r3,[r1,#0x0]                        @ 080faa2e 0b88
    ands r0,r3    @ 080faa30 1840
    strh r0,[r1,#0x0]                        @ 080faa32 0880
    b LAB_080fa8f6                           @ 080faa34 5fe7
    .zero  0x2
DAT_080faa38:
    .word  0x00000206                     @ 080faa38 06020000
DAT_080faa3c:
    .word  0xffffc03f                     @ 080faa3c 3fc0ffff
switchD_080fa808__caseD_3:
    ldr r0, DAT_080fabe4                     @ 080faa40 6848
    ldr r5, DAT_080fabe8                     @ 080faa42 694d
    adds r1,r0,r5    @ 080faa44 4119
    ldr r3, DAT_080fabec                     @ 080faa46 694b
    adds r2,r0,r3    @ 080faa48 c218
    ldrb r3,[r1,#0x0]                        @ 080faa4a 0b78
    adds r4,r0,#0x0    @ 080faa4c 041c
    ldrb r5,[r2,#0x0]                        @ 080faa4e 1578
    cmp r3,r5                                @ 080faa50 ab42
    beq LAB_080faa94                         @ 080faa52 1fd0
    adds r1,r4,#0x0    @ 080faa54 211c
LAB_080faa56:
    ldrb r5,[r2,#0x0]                        @ 080faa56 1578
    lsls r0,r5,#0x3    @ 080faa58 e800
    adds r0,r0,r1    @ 080faa5a 4018
    movs r5,#0x8b    @ 080faa5c 8b25
    lsls r5,r5,#0x1    @ 080faa5e 6d00
    adds r0,r0,r5    @ 080faa60 4019
    ldrh r0,[r0,#0x0]                        @ 080faa62 0088
    strh r0,[r1,#0x6]                        @ 080faa64 c880
    ldrb r5,[r2,#0x0]                        @ 080faa66 1578
    lsls r0,r5,#0x3    @ 080faa68 e800
    adds r0,r0,r1    @ 080faa6a 4018
    movs r5,#0x8c    @ 080faa6c 8c25
    lsls r5,r5,#0x1    @ 080faa6e 6d00
    adds r0,r0,r5    @ 080faa70 4019
    ldrh r0,[r0,#0x0]                        @ 080faa72 0088
    strh r0,[r1,#0x8]                        @ 080faa74 0881
    ldrb r5,[r2,#0x0]                        @ 080faa76 1578
    lsls r0,r5,#0x3    @ 080faa78 e800
    adds r0,r0,r1    @ 080faa7a 4018
    movs r5,#0x8d    @ 080faa7c 8d25
    lsls r5,r5,#0x1    @ 080faa7e 6d00
    adds r0,r0,r5    @ 080faa80 4019
    ldrh r0,[r0,#0x0]                        @ 080faa82 0088
    strh r0,[r1,#0xc]                        @ 080faa84 8881
    ldrb r0,[r2,#0x0]                        @ 080faa86 1078
    adds r0,#0x1    @ 080faa88 0130
    strb r0,[r2,#0x0]                        @ 080faa8a 1070
    lsls r0,r0,#0x18    @ 080faa8c 0006
    lsrs r0,r0,#0x18    @ 080faa8e 000e
    cmp r3,r0                                @ 080faa90 8342
    bne LAB_080faa56                         @ 080faa92 e0d1
LAB_080faa94:
    movs r3,#0x0    @ 080faa94 0023
    movs r0,#0xa3    @ 080faa96 a320
    lsls r0,r0,#0x1    @ 080faa98 4000
    adds r1,r7,r0    @ 080faa9a 3918
    movs r0,#0x20    @ 080faa9c 2020
    ldrh r1,[r1,#0x0]                        @ 080faa9e 0988
    ands r0,r1    @ 080faaa0 0840
    cmp r0,#0x0                              @ 080faaa2 0028
    beq LAB_080faab2                         @ 080faaa4 05d0
    ldrh r0,[r4,#0x2]                        @ 080faaa6 6088
    cmp r0,#0x0                              @ 080faaa8 0028
    beq LAB_080faab2                         @ 080faaaa 02d0
    subs r0,#0x4    @ 080faaac 0438
    strh r0,[r4,#0x2]                        @ 080faaae 6080
    movs r3,#0x1    @ 080faab0 0123
LAB_080faab2:
    movs r2,#0xa3    @ 080faab2 a322
    lsls r2,r2,#0x1    @ 080faab4 5200
    adds r1,r7,r2    @ 080faab6 b918
    movs r0,#0x10    @ 080faab8 1020
    ldrh r1,[r1,#0x0]                        @ 080faaba 0988
    ands r0,r1    @ 080faabc 0840
    cmp r0,#0x0                              @ 080faabe 0028
    beq LAB_080faace                         @ 080faac0 05d0
    ldrh r0,[r4,#0x2]                        @ 080faac2 6088
    cmp r0,#0xef                             @ 080faac4 ef28
    bhi LAB_080faace                         @ 080faac6 02d8
    adds r0,#0x4    @ 080faac8 0430
    strh r0,[r4,#0x2]                        @ 080faaca 6080
    movs r3,#0x1    @ 080faacc 0123
LAB_080faace:
    movs r5,#0xa3    @ 080faace a325
    lsls r5,r5,#0x1    @ 080faad0 6d00
    adds r1,r7,r5    @ 080faad2 7919
    movs r0,#0x40    @ 080faad4 4020
    ldrh r1,[r1,#0x0]                        @ 080faad6 0988
    ands r0,r1    @ 080faad8 0840
    cmp r0,#0x0                              @ 080faada 0028
    beq LAB_080faaea                         @ 080faadc 05d0
    ldrh r0,[r4,#0x4]                        @ 080faade a088
    cmp r0,#0x0                              @ 080faae0 0028
    beq LAB_080faaea                         @ 080faae2 02d0
    subs r0,#0x4    @ 080faae4 0438
    strh r0,[r4,#0x4]                        @ 080faae6 a080
    movs r3,#0x1    @ 080faae8 0123
LAB_080faaea:
    movs r0,#0xa3    @ 080faaea a320
    lsls r0,r0,#0x1    @ 080faaec 4000
    adds r1,r7,r0    @ 080faaee 3918
    movs r0,#0x80    @ 080faaf0 8020
    ldrh r1,[r1,#0x0]                        @ 080faaf2 0988
    ands r0,r1    @ 080faaf4 0840
    cmp r0,#0x0                              @ 080faaf6 0028
    beq LAB_080fab06                         @ 080faaf8 05d0
    ldrh r0,[r4,#0x4]                        @ 080faafa a088
    cmp r0,#0x8f                             @ 080faafc 8f28
    bhi LAB_080fab06                         @ 080faafe 02d8
    adds r0,#0x4    @ 080fab00 0430
    strh r0,[r4,#0x4]                        @ 080fab02 a080
    movs r3,#0x1    @ 080fab04 0123
LAB_080fab06:
    adds r2,r4,#0x0    @ 080fab06 221c
    adds r5,r7,#0x0    @ 080fab08 3d1c
    movs r1,#0xa3    @ 080fab0a a321
    lsls r1,r1,#0x1    @ 080fab0c 4900
    adds r0,r5,r1    @ 080fab0e 6818
    ldrh r0,[r0,#0x0]                        @ 080fab10 0088
    ldrh r1,[r2,#0xa]                        @ 080fab12 5189
    cmp r1,r0                                @ 080fab14 8142
    beq LAB_080fab1c                         @ 080fab16 01d0
    strh r0,[r2,#0xa]                        @ 080fab18 5081
    movs r3,#0x1    @ 080fab1a 0123
LAB_080fab1c:
    cmp r3,#0x0                              @ 080fab1c 002b
    beq LAB_080fab3a                         @ 080fab1e 0cd0
    .hword 0x4669    @ 080fab20 6946
    ldr r0, DAT_080fabf0                     @ 080fab22 3348
    strh r0,[r1,#0x0]                        @ 080fab24 0880
    ldrh r0,[r2,#0x2]                        @ 080fab26 5088
    strh r0,[r1,#0x2]                        @ 080fab28 4880
    ldrh r0,[r2,#0x4]                        @ 080fab2a 9088
    strh r0,[r1,#0x4]                        @ 080fab2c 8880
    ldrh r0,[r2,#0xa]                        @ 080fab2e 5089
    strh r0,[r1,#0x6]                        @ 080fab30 c880
    .hword 0x4668    @ 080fab32 6846
    movs r1,#0x8    @ 080fab34 0821
    bl queue_sio_send_payload                @ 080fab36 f2f78ffe
LAB_080fab3a:
    ldrh r2,[r4,#0x4]                        @ 080fab3a a288
    lsls r0,r2,#0x10    @ 080fab3c 1004
    ldrh r3,[r4,#0x2]                        @ 080fab3e 6388
    orrs r0,r3    @ 080fab40 1843
    movs r1,#0x0    @ 080fab42 0021
    movs r2,#0x1    @ 080fab44 0122
    bl write_oam_entry_from_packed_args      @ 080fab46 fbf711fb
    ldrh r2,[r4,#0x2]                        @ 080fab4a 6288
    movs r0,#0x20    @ 080fab4c 2020
    movs r1,#0x40    @ 080fab4e 4021
    bl render_decimal_oam_digit_pair         @ 080fab50 fff7c8fc
    ldrh r2,[r4,#0x4]                        @ 080fab54 a288
    movs r0,#0x40    @ 080fab56 4020
    movs r1,#0x40    @ 080fab58 4021
    bl render_decimal_oam_digit_pair         @ 080fab5a fff7c3fc
    ldrh r2,[r4,#0xa]                        @ 080fab5e 6289
    movs r0,#0x60    @ 080fab60 6020
    movs r1,#0x40    @ 080fab62 4021
    bl render_nibble_pair_oam_from_table     @ 080fab64 fff7e4fc
    ldrh r1,[r4,#0x8]                        @ 080fab68 2189
    lsls r0,r1,#0x10    @ 080fab6a 0804
    ldrh r2,[r4,#0x6]                        @ 080fab6c e288
    orrs r0,r2    @ 080fab6e 1043
    movs r1,#0x0    @ 080fab70 0021
    movs r2,#0x1    @ 080fab72 0122
    bl write_oam_entry_from_packed_args      @ 080fab74 fbf7fafa
    ldrh r2,[r4,#0x6]                        @ 080fab78 e288
    movs r0,#0x20    @ 080fab7a 2020
    movs r1,#0x60    @ 080fab7c 6021
    bl render_decimal_oam_digit_pair         @ 080fab7e fff7b1fc
    ldrh r2,[r4,#0x8]                        @ 080fab82 2289
    movs r0,#0x40    @ 080fab84 4020
    movs r1,#0x60    @ 080fab86 6021
    bl render_decimal_oam_digit_pair         @ 080fab88 fff7acfc
    ldrh r2,[r4,#0xc]                        @ 080fab8c a289
    movs r0,#0x60    @ 080fab8e 6020
    movs r1,#0x60    @ 080fab90 6021
    bl render_nibble_pair_oam_from_table     @ 080fab92 fff7cdfc
    movs r3,#0xe0    @ 080fab96 e023
    lsls r3,r3,#0x1    @ 080fab98 5b00
    adds r0,r5,r3    @ 080fab9a e818
    ldr r1,[r0,#0x0]                         @ 080fab9c 0168
    ldr r0, DAT_080fabf4                     @ 080fab9e 1548
    adds r1,r1,r0    @ 080faba0 0918
    movs r0,#0x1    @ 080faba2 0120
    ldrb r1,[r1,#0x0]                        @ 080faba4 0978
    ands r0,r1    @ 080faba6 0840
    cmp r0,#0x0                              @ 080faba8 0028
    beq LAB_080fac08                         @ 080fabaa 2dd0
    ldr r0, DAT_080fabf8                     @ 080fabac 1248
    bl render_pack_label_text_to_vram        @ 080fabae fff743fd
    ldr r1, DAT_080fabfc                     @ 080fabb2 1249
    adds r2,r5,r1    @ 080fabb4 6a18
    ldr r0, DAT_080fac00                     @ 080fabb6 1248
    ldrh r3,[r2,#0x0]                        @ 080fabb8 1388
    ands r0,r3    @ 080fabba 1840
    movs r3,#0xa0    @ 080fabbc a023
    lsls r3,r3,#0x2    @ 080fabbe 9b00
    adds r1,r3,#0x0    @ 080fabc0 191c
    orrs r0,r1    @ 080fabc2 0843
    strh r0,[r2,#0x0]                        @ 080fabc4 1080
    ldr r0, DAT_080fac04                     @ 080fabc6 0f48
    adds r1,r5,r0    @ 080fabc8 2918
    movs r0,#0x3f    @ 080fabca 3f20
    ldrb r2,[r1,#0x0]                        @ 080fabcc 0a78
    ands r0,r2    @ 080fabce 1040
    strb r0,[r1,#0x0]                        @ 080fabd0 0870
    subs r3,#0x78    @ 080fabd2 783b
    adds r1,r5,r3    @ 080fabd4 e918
    movs r0,#0x40    @ 080fabd6 4020
    rsbs r0,r0,#0    @ 080fabd8 4042
    ldrb r5,[r1,#0x0]                        @ 080fabda 0d78
    ands r0,r5    @ 080fabdc 2840
    strb r0,[r1,#0x0]                        @ 080fabde 0870
    b LAB_080fa8f6                           @ 080fabe0 89e6
    .zero  0x2
DAT_080fabe4:
    .word  0x02029eb0                     @ 080fabe4 b09e0202
DAT_080fabe8:
    .word  0x00000914                     @ 080fabe8 14090000
DAT_080fabec:
    .word  0x00000915                     @ 080fabec 15090000
DAT_080fabf0:
    .word  0x00005733                     @ 080fabf0 33570000
DAT_080fabf4:
    .word  0x00000584                     @ 080fabf4 84050000
DAT_080fabf8:
    .word  0x09e4f5d0                     @ 080fabf8 d0f5e409
DAT_080fabfc:
    .word  0x00000206                     @ 080fabfc 06020000
DAT_080fac00:
    .word  0xffffc03f                     @ 080fac00 3fc0ffff
DAT_080fac04:
    .word  0x00000207                     @ 080fac04 07020000
LAB_080fac08:
    movs r0,#0xa4    @ 080fac08 a420
    lsls r0,r0,#0x1    @ 080fac0a 4000
    adds r1,r7,r0    @ 080fac0c 3918
    movs r0,#0x2    @ 080fac0e 0220
    ldrh r1,[r1,#0x0]                        @ 080fac10 0988
    ands r0,r1    @ 080fac12 0840
    cmp r0,#0x0                              @ 080fac14 0028
    bne LAB_080fac1a                         @ 080fac16 00d1
    b LAB_080fa8f6                           @ 080fac18 6de6
LAB_080fac1a:
    bl teardown_sio_link_session             @ 080fac1a f3f705f9
    movs r0,#0x1    @ 080fac1e 0120
LAB_080fac20:
    add sp,#0x8                              @ 080fac20 02b0
    pop {r3}                                 @ 080fac22 08bc
    .hword 0x4698    @ 080fac24 9846
    pop {r4,r5,r6,r7}                        @ 080fac26 f0bc
    pop {r1}                                 @ 080fac28 02bc
    bx r1                                    @ 080fac2a 0847

@ Pack state machine B (table 0x09e5fa24) case 3 handler. Fully symmetric with tick_pack_state_fadein_done (0x080fa418): calls start_blend_fadein_with_target(4); returns 0 while in progress; when complete clears DISPCNT and returns 1.
@ Dispatched by dispatch_pack_state_handler_b (0x080fac4c) when state=3. Both state machines (A/B) share the same case-3 fade-in completion pattern.
@ 
@ Constants:
@ - FADEIN_TARGET = 4 (fade-in target value)
@ - DISPCNT = 0x4000000 (0x80<<0x13)
tick_pack_state_fadein_done_b:
    push {lr}                                @ 080fac2c 00b5
    movs r0,#0x4    @ 080fac2e 0420
    bl start_blend_fadein_with_target        @ 080fac30 faf706fe
    cmp r0,#0x0                              @ 080fac34 0028
    bne LAB_080fac3c                         @ 080fac36 01d1
    movs r0,#0x0    @ 080fac38 0020
    b LAB_080fac46                           @ 080fac3a 04e0
LAB_080fac3c:
    movs r1,#0x80    @ 080fac3c 8021
    lsls r1,r1,#0x13    @ 080fac3e c904
    movs r0,#0x0    @ 080fac40 0020
    strh r0,[r1,#0x0]                        @ 080fac42 0880
    movs r0,#0x1    @ 080fac44 0120
LAB_080fac46:
    pop {r1}                                 @ 080fac46 02bc
    bx r1                                    @ 080fac48 0847
    .zero  0x2

@ Pack scene state machine B dispatcher. Fully symmetric with dispatch_pack_state_handler_a (0x080fa438). Manages fn-ptr table 0x09e5fa24 (4 case handlers).
@ Extracts bits[21:14] state field from gPrng+0x204, looks up handler in 0x09e5fa24, calls via invoke_r0; NULL handler returns 1; on handler completion, advances state +1 and clears gPrng bit-field flags.
@ 
@ Constants:
@ - FN_TABLE = 0x09e5fa24 (case handler fn-ptr table, 4 entries)
@ - STATE_FIELD_OFFSET = 0x204 (0x81<<2)
@ - STATE_SHIFT_LO = 0xa; STATE_SHIFT_HI = 0x18 (extract bits[21:14])
@ - STATE_MASK = 0xff
@ - FIELD_MASK_A = 0xffc03fff
@ - FIELD_MASK_B = 0xffffc03f
@ - BYTE_MASK_3F = 0x3f (gPrng+0x207)
@ - BIT40_NEG = -0x40 (gPrng+0x208)
dispatch_pack_state_handler_b:
    push {r4,r5,lr}                          @ 080fac4c 30b5
    ldr r1, DWORD_080facb4                   @ 080fac4e 1949
    ldr r5, DWORD_080facb8                   @ 080fac50 194d
    movs r0,#0x81    @ 080fac52 8120
    lsls r0,r0,#0x2    @ 080fac54 8000
    adds r4,r5,r0    @ 080fac56 2c18
    ldr r0,[r4,#0x0]                         @ 080fac58 2068
    lsls r0,r0,#0xa    @ 080fac5a 8002
    lsrs r0,r0,#0x18    @ 080fac5c 000e
    lsls r0,r0,#0x2    @ 080fac5e 8000
    adds r0,r0,r1    @ 080fac60 4018
    ldr r0,[r0,#0x0]                         @ 080fac62 0068
    cmp r0,#0x0                              @ 080fac64 0028
    beq LAB_080faccc                         @ 080fac66 31d0
    bl invoke_r0                             @ 080fac68 13f0aefc
    cmp r0,#0x0                              @ 080fac6c 0028
    beq LAB_080facae                         @ 080fac6e 1ed0
    ldr r2,[r4,#0x0]                         @ 080fac70 2268
    lsls r1,r2,#0xa    @ 080fac72 9102
    lsrs r1,r1,#0x18    @ 080fac74 090e
    adds r1,#0x1    @ 080fac76 0131
    movs r0,#0xff    @ 080fac78 ff20
    ands r1,r0    @ 080fac7a 0140
    lsls r1,r1,#0xe    @ 080fac7c 8903
    ldr r0, DWORD_080facbc                   @ 080fac7e 0f48
    ands r0,r2    @ 080fac80 1040
    orrs r0,r1    @ 080fac82 0843
    str r0,[r4,#0x0]                         @ 080fac84 2060
    ldr r2, DWORD_080facc0                   @ 080fac86 0e4a
    adds r1,r5,r2    @ 080fac88 a918
    ldr r0, DWORD_080facc4                   @ 080fac8a 0e48
    ldrh r2,[r1,#0x0]                        @ 080fac8c 0a88
    ands r0,r2    @ 080fac8e 1040
    strh r0,[r1,#0x0]                        @ 080fac90 0880
    ldr r0, DWORD_080facc8                   @ 080fac92 0d48
    adds r1,r5,r0    @ 080fac94 2918
    movs r0,#0x3f    @ 080fac96 3f20
    ldrb r2,[r1,#0x0]                        @ 080fac98 0a78
    ands r0,r2    @ 080fac9a 1040
    strb r0,[r1,#0x0]                        @ 080fac9c 0870
    movs r0,#0x82    @ 080fac9e 8220
    lsls r0,r0,#0x2    @ 080faca0 8000
    adds r1,r5,r0    @ 080faca2 2918
    movs r0,#0x40    @ 080faca4 4020
    rsbs r0,r0,#0    @ 080faca6 4042
    ldrb r2,[r1,#0x0]                        @ 080faca8 0a78
    ands r0,r2    @ 080facaa 1040
    strb r0,[r1,#0x0]                        @ 080facac 0870
LAB_080facae:
    movs r0,#0x0    @ 080facae 0020
    b LAB_080facce                           @ 080facb0 0de0
    .zero  0x2
DWORD_080facb4:
    .word  0x09e5fa24                     @ 080facb4 24fae509
DWORD_080facb8:
    .word  gPrng                          @ 080facb8 40000003
DWORD_080facbc:
    .word  0xffc03fff                     @ 080facbc ff3fc0ff
DWORD_080facc0:
    .word  0x00000206                     @ 080facc0 06020000
DWORD_080facc4:
    .word  0xffffc03f                     @ 080facc4 3fc0ffff
DWORD_080facc8:
    .word  0x00000207                     @ 080facc8 07020000
LAB_080faccc:
    movs r0,#0x1    @ 080faccc 0120
LAB_080facce:
    pop {r4,r5}                              @ 080facce 30bc
    pop {r1}                                 @ 080facd0 02bc
    bx r1                                    @ 080facd2 0847
    .byte  0x01, 0x20, 0x70, 0x47

@ write_decimal_oam_by_digit_count
@ Decomposes an arbitrary decimal number r2 digit by digit and writes each digit as an OAM sprite entry until quotient reaches 0 (digit count self-adapting). Each iteration: r2 mod 10 gives current lowest digit, converted to tile_id (digit+0x60); r2 div 10 gives higher digits; writes OAM entry. OAM y coordinate starts at r1 decreasing by 8 per digit. Called repeatedly by FUN_080fad10 (0x080fad10, tags: [card_stats]) with different x/y coords and card_stats field values (card_id, ATK, DEF, etc.). Unlike render_decimal_oam_digit_pair (0x080fa4e4, fixed 2 digits), this function loops until quotient is 0, supporting arbitrary digit counts.
@ Constants:
@   DIGIT_TILE_BASE = 0x60 (tile 0x60..0x69 = digits 0..9)
write_decimal_oam_by_digit_count:
    push {r4,r5,r6,lr}                       @ 080facd8 70b5
    adds r5,r0,#0x0    @ 080facda 051c
    adds r6,r1,#0x0    @ 080facdc 0e1c
    adds r4,r2,#0x0    @ 080facde 141c
LAB_080face0:
    adds r0,r4,#0x0    @ 080face0 201c
    movs r1,#0xa    @ 080face2 0a21
    bl __modsi3                              @ 080face4 13f0dafc
    adds r2,r0,#0x0    @ 080face8 021c
    lsls r0,r6,#0x10    @ 080facea 3004
    orrs r0,r5    @ 080facec 2843
    adds r2,#0x60    @ 080facee 6032
    lsls r2,r2,#0x10    @ 080facf0 1204
    lsrs r2,r2,#0x10    @ 080facf2 120c
    movs r1,#0x0    @ 080facf4 0021
    bl write_oam_entry_from_packed_args      @ 080facf6 fbf739fa
    adds r0,r4,#0x0    @ 080facfa 201c
    movs r1,#0xa    @ 080facfc 0a21
    bl __divsi3                              @ 080facfe 13f081fc
    adds r4,r0,#0x0    @ 080fad02 041c
    subs r5,#0x8    @ 080fad04 083d
    cmp r4,#0x0                              @ 080fad06 002c
    bne LAB_080face0                         @ 080fad08 ead1
    pop {r4,r5,r6}                           @ 080fad0a 70bc
    pop {r0}                                 @ 080fad0c 01bc
    bx r0                                    @ 080fad0e 0047

@ Reads card statistics from EWRAM 0x02039eb0 and renders card number, ATK, DEF and other fields as OAM sprites.
@ Checks [0x02039eb0] bit4 to select dual-OAM path (write_oam_entry_from_packed_args x2) or single path; then calls write_decimal_oam_by_digit_count in sequence to render: card number field ([+0x4] ldrh), ATK type (card_stats_table strided lookup, stride=22*2), DEF type, DEF label, ATK label, ATK value, DEF value, star level ([+0x8]). Saves/restores r8 as callee-save (mov r6,r8 / mov r8,r3).
@ 
@ Constants:
@ - STATS_BUF_BASE = 0x02039eb0 (second OAM stats buffer EWRAM)
@ - OAM_ENTRY_ARGS = 0x000040c0 (write_oam_entry_from_packed_args first arg: packed attrs)
@ - OAM_BLEND_FLAG = 0x220000 (0x88<<0xe, OAM attr blend attribute)
@ - CARD_STATS_TABLE = card_stats_table (card attribute lookup table)
@ - CARD_STATS_ENTRY_STRIDE_A = 0x2c (ATK type field stride, 22 entries * 2 bytes)
@ - CARD_STATS_ENTRY_STRIDE_B = 0x18 (DEF type field stride, 11*2+2)
@ - ATK_OAM_Y = 0x80 (write_decimal_oam_by_digit_count Y parameter for ATK)
@ - DEF_OAM_Y = 0xa0 (write_decimal_oam_by_digit_count Y parameter for DEF)
render_card_oam_stats_panel:
    push {r4,r5,r6,lr}                       @ 080fad10 70b5
    .hword 0x4646    @ 080fad12 4646
    push {r6}                                @ 080fad14 40b4
    ldr r4, DAT_080fad78                     @ 080fad16 184c
    ldrb r1,[r4,#0x0]                        @ 080fad18 2178
    movs r0,#0x10    @ 080fad1a 1020
    ands r0,r1    @ 080fad1c 0840
    cmp r0,#0x0                              @ 080fad1e 0028
    beq LAB_080fad84                         @ 080fad20 30d0
    ldr r1, DAT_080fad7c                     @ 080fad22 1649
    movs r2,#0x80    @ 080fad24 8022
    lsls r2,r2,#0x2    @ 080fad26 9200
    movs r0,#0x78    @ 080fad28 7820
    bl write_oam_entry_from_packed_args      @ 080fad2a fbf71ffa
    ldrb r1,[r4,#0x0]                        @ 080fad2e 2178
    lsls r0,r1,#0x1c    @ 080fad30 0807
    lsrs r0,r0,#0x8    @ 080fad32 000a
    movs r2,#0x88    @ 080fad34 8822
    lsls r2,r2,#0xe    @ 080fad36 9203
    adds r0,r0,r2    @ 080fad38 8018
    movs r1,#0x4    @ 080fad3a 0421
    orrs r0,r1    @ 080fad3c 0843
    ldr r1, PTR_gPrng_080fad80               @ 080fad3e 1049
    movs r2,#0x83    @ 080fad40 8322
    lsls r2,r2,#0x2    @ 080fad42 9200
    adds r1,r1,r2    @ 080fad44 8918
    ldrh r1,[r1,#0x0]                        @ 080fad46 0988
    lsrs r2,r1,#0x4    @ 080fad48 0a09
    movs r1,#0x3    @ 080fad4a 0321
    ands r2,r1    @ 080fad4c 0a40
    adds r2,#0x4    @ 080fad4e 0432
    movs r1,#0x0    @ 080fad50 0021
    bl write_oam_entry_from_packed_args      @ 080fad52 fbf70bfa
    ldrh r1,[r4,#0x0]                        @ 080fad56 2188
    lsls r0,r1,#0x12    @ 080fad58 8804
    lsrs r0,r0,#0x18    @ 080fad5a 000e
    cmp r0,#0x3                              @ 080fad5c 0328
    bne LAB_080fad9a                         @ 080fad5e 1cd1
    ldrb r2,[r4,#0x0]                        @ 080fad60 2278
    lsls r0,r2,#0x1c    @ 080fad62 1007
    cmp r0,#0x0                              @ 080fad64 0028
    bne LAB_080fad9a                         @ 080fad66 18d1
    ldr r2,[r4,#0x0]                         @ 080fad68 2268
    lsls r2,r2,#0xa    @ 080fad6a 9202
    lsrs r2,r2,#0x18    @ 080fad6c 120e
    movs r0,#0x80    @ 080fad6e 8020
    movs r1,#0x22    @ 080fad70 2221
    bl write_decimal_oam_by_digit_count      @ 080fad72 fff7b1ff
    b LAB_080fad9a                           @ 080fad76 10e0
DAT_080fad78:
    .word  0x02039eb0                     @ 080fad78 b09e0302
DAT_080fad7c:
    .word  0x000040c0                     @ 080fad7c c0400000
PTR_gPrng_080fad80:
    .word  gPrng                          @ 080fad80 40000003
LAB_080fad84:
    lsls r0,r1,#0x1c    @ 080fad84 0807
    lsrs r0,r0,#0x8    @ 080fad86 000a
    movs r1,#0x88    @ 080fad88 8821
    lsls r1,r1,#0xe    @ 080fad8a 8903
    adds r0,r0,r1    @ 080fad8c 4018
    movs r1,#0x4    @ 080fad8e 0421
    orrs r0,r1    @ 080fad90 0843
    movs r1,#0x0    @ 080fad92 0021
    movs r2,#0x1    @ 080fad94 0122
    bl write_oam_entry_from_packed_args      @ 080fad96 fbf7e9f9
LAB_080fad9a:
    ldr r4, DAT_080fae1c                     @ 080fad9a 204c
    ldrh r2,[r4,#0x4]                        @ 080fad9c a288
    movs r0,#0x80    @ 080fad9e 8020
    movs r1,#0x42    @ 080fada0 4221
    bl write_decimal_oam_by_digit_count      @ 080fada2 fff799ff
    ldr r5, PTR_card_stats_table_080fae20    @ 080fada6 1e4d
    movs r2,#0x16    @ 080fada8 1622
    .hword 0x4690    @ 080fadaa 9046
    ldrh r1,[r4,#0x4]                        @ 080fadac a188
    .hword 0x4640    @ 080fadae 4046
    muls r0,r1    @ 080fadb0 4843
    adds r0,r0,r5    @ 080fadb2 4019
    ldrh r2,[r0,#0x0]                        @ 080fadb4 0288
    movs r0,#0xa8    @ 080fadb6 a820
    movs r1,#0x42    @ 080fadb8 4221
    bl write_decimal_oam_by_digit_count      @ 080fadba fff78dff
    movs r6,#0xb    @ 080fadbe 0b26
    ldrh r2,[r4,#0x4]                        @ 080fadc0 a288
    adds r0,r2,#0x0    @ 080fadc2 101c
    muls r0,r6    @ 080fadc4 7043
    adds r0,#0x1    @ 080fadc6 0130
    lsls r0,r0,#0x1    @ 080fadc8 4000
    adds r0,r0,r5    @ 080fadca 4019
    ldrh r2,[r0,#0x0]                        @ 080fadcc 0288
    movs r0,#0xb8    @ 080fadce b820
    movs r1,#0x42    @ 080fadd0 4221
    bl write_decimal_oam_by_digit_count      @ 080fadd2 fff781ff
    ldrh r2,[r4,#0x6]                        @ 080fadd6 e288
    movs r0,#0x80    @ 080fadd8 8020
    movs r1,#0x52    @ 080fadda 5221
    bl write_decimal_oam_by_digit_count      @ 080faddc fff77cff
    ldrh r1,[r4,#0x6]                        @ 080fade0 e188
    .hword 0x4640    @ 080fade2 4046
    muls r0,r1    @ 080fade4 4843
    adds r0,r0,r5    @ 080fade6 4019
    ldrh r2,[r0,#0x0]                        @ 080fade8 0288
    movs r0,#0xa8    @ 080fadea a820
    movs r1,#0x52    @ 080fadec 5221
    bl write_decimal_oam_by_digit_count      @ 080fadee fff773ff
    ldrh r2,[r4,#0x6]                        @ 080fadf2 e288
    adds r0,r2,#0x0    @ 080fadf4 101c
    muls r0,r6    @ 080fadf6 7043
    adds r0,#0x1    @ 080fadf8 0130
    lsls r0,r0,#0x1    @ 080fadfa 4000
    adds r0,r0,r5    @ 080fadfc 4019
    ldrh r2,[r0,#0x0]                        @ 080fadfe 0288
    movs r0,#0xb8    @ 080fae00 b820
    movs r1,#0x52    @ 080fae02 5221
    bl write_decimal_oam_by_digit_count      @ 080fae04 fff768ff
    ldr r2,[r4,#0x8]                         @ 080fae08 a268
    movs r0,#0xa0    @ 080fae0a a020
    movs r1,#0x82    @ 080fae0c 8221
    bl write_decimal_oam_by_digit_count      @ 080fae0e fff763ff
    pop {r3}                                 @ 080fae12 08bc
    .hword 0x4698    @ 080fae14 9846
    pop {r4,r5,r6}                           @ 080fae16 70bc
    pop {r0}                                 @ 080fae18 01bc
    bx r0                                    @ 080fae1a 0047
DAT_080fae1c:
    .word  0x02039eb0                     @ 080fae1c b09e0302
PTR_card_stats_table_080fae20:
    .word  card_stats_table               @ 080fae20 b8698109

@ Read bit 0 of the byte at +0x584 in the SIO session pointed to by gPrng+0x1c0. If that bit is set, return zero before calling dequeue_sio_receive_payload. A type 8 message sets the scene visibility bit. A type 4 message updates the frame state, can copy a 0x118-byte frame record, and can queue the next frame index with queue_sio_send_payload. Return status to the caller.
tick_pack_prng_anim_frame:
    push {r4,lr}                             @ 080fae24 10b5
    sub sp,#0x4                              @ 080fae26 81b0
    ldr r0, PTR_gPrng_080fae44               @ 080fae28 0648
    movs r1,#0xe0    @ 080fae2a e021
    lsls r1,r1,#0x1    @ 080fae2c 4900
    adds r0,r0,r1    @ 080fae2e 4018
    ldr r1,[r0,#0x0]                         @ 080fae30 0168
    ldr r0, DAT_080fae48                     @ 080fae32 0548
    adds r1,r1,r0    @ 080fae34 0918
    movs r0,#0x1    @ 080fae36 0120
    ldrb r1,[r1,#0x0]                        @ 080fae38 0978
    ands r0,r1    @ 080fae3a 0840
    cmp r0,#0x0                              @ 080fae3c 0028
    beq LAB_080fae4c                         @ 080fae3e 05d0
LAB_080fae40:
    movs r0,#0x0    @ 080fae40 0020
    b LAB_080faf0c                           @ 080fae42 63e0
PTR_gPrng_080fae44:
    .word  gPrng                          @ 080fae44 40000003
DAT_080fae48:
    .word  0x00000584                     @ 080fae48 84050000
LAB_080fae4c:
    ldr r4, DAT_080fae70                     @ 080fae4c 084c
    adds r0,r4,#0x0    @ 080fae4e 201c
    bl dequeue_sio_receive_payload           @ 080fae50 f2f754fc
    cmp r0,#0x0                              @ 080fae54 0028
    beq LAB_080faf0a                         @ 080fae56 58d0
    adds r3,r4,#0x0    @ 080fae58 231c
    subs r3,#0xc    @ 080fae5a 0c3b
    ldrh r0,[r3,#0xc]                        @ 080fae5c 9889
    cmp r0,#0x4                              @ 080fae5e 0428
    beq LAB_080fae74                         @ 080fae60 08d0
    cmp r0,#0x8                              @ 080fae62 0828
    bne LAB_080faf0a                         @ 080fae64 51d1
    movs r0,#0x20    @ 080fae66 2020
    ldrb r1,[r3,#0x0]                        @ 080fae68 1978
    orrs r0,r1    @ 080fae6a 0843
    strb r0,[r3,#0x0]                        @ 080fae6c 1870
    b LAB_080faf0a                           @ 080fae6e 4ce0
DAT_080fae70:
    .word  0x02039ebc                     @ 080fae70 bc9e0302
LAB_080fae74:
    ldrh r0,[r3,#0x10]                       @ 080fae74 188a
    cmp r0,#0x0                              @ 080fae76 0028
    beq LAB_080faebc                         @ 080fae78 20d0
    adds r4,#0x6    @ 080fae7a 0634
    ldrh r1,[r3,#0xe]                        @ 080fae7c d989
    cmp r1,#0x0                              @ 080fae7e 0029
    blt LAB_080fae40                         @ 080fae80 dedb
    cmp r1,#0x3b                             @ 080fae82 3b29
    ble LAB_080fae94                         @ 080fae84 06dd
    ldr r0, DAT_080fae90                     @ 080fae86 0248
    cmp r1,r0                                @ 080fae88 8142
    beq LAB_080faea8                         @ 080fae8a 0dd0
    b LAB_080fae40                           @ 080fae8c d8e7
    .zero  0x2
DAT_080fae90:
    .word  0x0000ffff                     @ 080fae90 ffff0000
LAB_080fae94:
    lsls r0,r1,#0x3    @ 080fae94 c800
    adds r0,r0,r1    @ 080fae96 4018
    lsls r0,r0,#0x2    @ 080fae98 8000
    subs r0,r0,r1    @ 080fae9a 401a
    lsls r0,r0,#0x3    @ 080fae9c c000
    ldr r1, DAT_080faea4                     @ 080fae9e 0149
    adds r0,r0,r1    @ 080faea0 4018
    b LAB_080faeaa                           @ 080faea2 02e0
DAT_080faea4:
    .word  0x02001250                     @ 080faea4 50120002
LAB_080faea8:
    ldr r0, DAT_080faeb8                     @ 080faea8 0348
LAB_080faeaa:
    movs r2,#0x8c    @ 080faeaa 8c22
    lsls r2,r2,#0x1    @ 080faeac 5200
    adds r1,r4,#0x0    @ 080faeae 211c
    bl copy_bytes_by_halfword                @ 080faeb0 f9f7f8ff
    b LAB_080faeca                           @ 080faeb4 09e0
    .zero  0x2
DAT_080faeb8:
    .word  0x02001138                     @ 080faeb8 38110002
LAB_080faebc:
    ldrb r1,[r3,#0xe]                        @ 080faebc 997b
    lsls r0,r1,#0xe    @ 080faebe 8803
    ldr r1,[r3,#0x0]                         @ 080faec0 1968
    ldr r2, DAT_080faef4                     @ 080faec2 0c4a
    ands r1,r2    @ 080faec4 1140
    orrs r1,r0    @ 080faec6 0143
    str r1,[r3,#0x0]                         @ 080faec8 1960
LAB_080faeca:
    ldr r0, DAT_080faef8                     @ 080faeca 0b48
    ldrh r1,[r0,#0xe]                        @ 080faecc c189
    adds r2,r0,#0x0    @ 080faece 021c
    cmp r1,#0x3b                             @ 080faed0 3b29
    beq LAB_080faf02                         @ 080faed2 16d0
    cmp r1,#0x3b                             @ 080faed4 3b29
    bgt LAB_080faefc                         @ 080faed6 11dc
    cmp r1,#0x0                              @ 080faed8 0029
    blt LAB_080faf0a                         @ 080faeda 16db
    .hword 0x4669    @ 080faedc 6946
    movs r0,#0x9    @ 080faede 0920
    strh r0,[r1,#0x0]                        @ 080faee0 0880
    ldrh r0,[r2,#0xe]                        @ 080faee2 d089
    adds r0,#0x1    @ 080faee4 0130
    strh r0,[r1,#0x2]                        @ 080faee6 4880
    .hword 0x4668    @ 080faee8 6846
    movs r1,#0x4    @ 080faeea 0421
    bl queue_sio_send_payload                @ 080faeec f2f7b4fc
    b LAB_080faf0a                           @ 080faef0 0be0
    .zero  0x2
DAT_080faef4:
    .word  0xffc03fff                     @ 080faef4 ff3fc0ff
DAT_080faef8:
    .word  0x02039eb0                     @ 080faef8 b09e0302
LAB_080faefc:
    ldr r0, DAT_080faf14                     @ 080faefc 0548
    cmp r1,r0                                @ 080faefe 8142
    bne LAB_080faf0a                         @ 080faf00 03d1
LAB_080faf02:
    movs r0,#0x20    @ 080faf02 2020
    ldrb r1,[r2,#0x0]                        @ 080faf04 1178
    orrs r0,r1    @ 080faf06 0843
    strb r0,[r2,#0x0]                        @ 080faf08 1070
LAB_080faf0a:
    movs r0,#0x1    @ 080faf0a 0120
LAB_080faf0c:
    add sp,#0x4                              @ 080faf0c 01b0
    pop {r4}                                 @ 080faf0e 10bc
    pop {r1}                                 @ 080faf10 02bc
    bx r1                                    @ 080faf12 0847
DAT_080faf14:
    .word  0x0000ffff                     @ 080faf14 ffff0000

@ Advance the pack-scene SIO link protocol once per frame. State 0 calls setup_sio_link_session. State 1 checks the local sub-state and SIO work state. State 2 dispatches protocol opcodes and can call queue_sio_send_payload and tick_pack_prng_anim_frame. State 3 calls tick_pack_prng_anim_frame and checks progress. The default path tears down the session. tick_pack_scene_sio_and_controls reaches this routine when 080fb35c through 080fb362 extract bits 6 through 13 of the halfword at gPrng+0x206 and compare the result with 1.
@ 
@ Constants:
@ SIO_CTX_BASE=0x02039eb0 (pack B EWRAM context base address)
@ SIO_STATE_OFF=0x434 (SIO sub-state field offset)
tick_sio_link_state:
    push {r4,r5,lr}                          @ 080faf18 30b5
    sub sp,#0x20                             @ 080faf1a 88b0
    ldr r0, DAT_080faf34                     @ 080faf1c 0548
    ldrh r2,[r0,#0x0]                        @ 080faf1e 0288
    lsls r3,r2,#0x12    @ 080faf20 9304
    lsrs r1,r3,#0x18    @ 080faf22 190e
    adds r4,r0,#0x0    @ 080faf24 041c
    cmp r1,#0x1                              @ 080faf26 0129
    beq LAB_080faf8c                         @ 080faf28 30d0
    cmp r1,#0x1                              @ 080faf2a 0129
    bgt LAB_080faf38                         @ 080faf2c 04dc
    cmp r1,#0x0                              @ 080faf2e 0029
    beq LAB_080faf44                         @ 080faf30 08d0
    b LAB_080fb11c                           @ 080faf32 f3e0
DAT_080faf34:
    .word  0x02039eb0                     @ 080faf34 b09e0302
LAB_080faf38:
    cmp r1,#0x2                              @ 080faf38 0229
    beq LAB_080faff0                         @ 080faf3a 59d0
    cmp r1,#0x3                              @ 080faf3c 0329
    bne LAB_080faf42                         @ 080faf3e 00d1
    b LAB_080fb0f0                           @ 080faf40 d6e0
LAB_080faf42:
    b LAB_080fb11c                           @ 080faf42 ebe0
LAB_080faf44:
    ldr r0, DAT_080faf7c                     @ 080faf44 0d48
    movs r1,#0x0    @ 080faf46 0021
    bl setup_sio_link_session                @ 080faf48 f2f722ff
    ldr r1, PTR_gPrng_080faf80               @ 080faf4c 0c49
    ldr r0, DAT_080faf84                     @ 080faf4e 0d48
    adds r1,r1,r0    @ 080faf50 0918
    ldr r2, DAT_080faf88                     @ 080faf52 0d4a
    adds r0,r2,#0x0    @ 080faf54 101c
    ldrh r3,[r1,#0x0]                        @ 080faf56 0b88
    ands r0,r3    @ 080faf58 1840
    strh r0,[r1,#0x0]                        @ 080faf5a 0880
    movs r0,#0x10    @ 080faf5c 1020
    ldrb r5,[r4,#0x0]                        @ 080faf5e 2578
    orrs r0,r5    @ 080faf60 2843
    strb r0,[r4,#0x0]                        @ 080faf62 2070
    ldrh r3,[r4,#0x0]                        @ 080faf64 2388
    lsls r0,r3,#0x12    @ 080faf66 9804
    lsrs r0,r0,#0x18    @ 080faf68 000e
    adds r0,#0x1    @ 080faf6a 0130
    movs r1,#0xff    @ 080faf6c ff21
    ands r0,r1    @ 080faf6e 0840
    lsls r0,r0,#0x6    @ 080faf70 8001
    ands r2,r3    @ 080faf72 1a40
    orrs r2,r0    @ 080faf74 0243
    strh r2,[r4,#0x0]                        @ 080faf76 2280
LAB_080faf78:
    movs r0,#0x0    @ 080faf78 0020
    b LAB_080fb12c                           @ 080faf7a d7e0
DAT_080faf7c:
    .word  0x0201eb00                     @ 080faf7c 00eb0102
PTR_gPrng_080faf80:
    .word  gPrng                          @ 080faf80 40000003
DAT_080faf84:
    .word  0x00000202                     @ 080faf84 02020000
DAT_080faf88:
    .word  0xffffc03f                     @ 080faf88 3fc0ffff
LAB_080faf8c:
    ldr r1, PTR_gPrng_080fafa8               @ 080faf8c 0649
    movs r0,#0xa4    @ 080faf8e a420
    lsls r0,r0,#0x1    @ 080faf90 4000
    adds r1,r1,r0    @ 080faf92 0918
    movs r0,#0x2    @ 080faf94 0220
    ldrh r1,[r1,#0x0]                        @ 080faf96 0988
    ands r0,r1    @ 080faf98 0840
    lsls r0,r0,#0x10    @ 080faf9a 0004
    lsrs r1,r0,#0x10    @ 080faf9c 010c
    cmp r1,#0x0                              @ 080faf9e 0029
    beq LAB_080fafb0                         @ 080fafa0 06d0
    ldr r0, DAT_080fafac                     @ 080fafa2 0248
    ands r0,r2    @ 080fafa4 1040
    b LAB_080fb10a                           @ 080fafa6 b0e0
PTR_gPrng_080fafa8:
    .word  gPrng                          @ 080fafa8 40000003
DAT_080fafac:
    .word  0xffffc03f                     @ 080fafac 3fc0ffff
LAB_080fafb0:
    ldr r0, DAT_080fafdc                     @ 080fafb0 0a48
    ldr r5, DAT_080fafe0                     @ 080fafb2 0b4d
    adds r0,r0,r5    @ 080fafb4 4019
    strh r1,[r0,#0x0]                        @ 080fafb6 0180
    ldr r1, DAT_080fafe4                     @ 080fafb8 0a49
    ldr r0, DAT_080fafe8                     @ 080fafba 0b48
    adds r1,r1,r0    @ 080fafbc 0918
    movs r0,#0xf    @ 080fafbe 0f20
    ldrh r1,[r1,#0x0]                        @ 080fafc0 0988
    ands r0,r1    @ 080fafc2 0840
    cmp r0,#0x3                              @ 080fafc4 0328
    bne LAB_080faf78                         @ 080fafc6 d7d1
    lsrs r0,r3,#0x18    @ 080fafc8 180e
    adds r0,#0x1    @ 080fafca 0130
    movs r1,#0xff    @ 080fafcc ff21
    ands r0,r1    @ 080fafce 0840
    lsls r0,r0,#0x6    @ 080fafd0 8001
    ldr r1, DAT_080fafec                     @ 080fafd2 0649
    ands r1,r2    @ 080fafd4 1140
    orrs r1,r0    @ 080fafd6 0143
    strh r1,[r4,#0x0]                        @ 080fafd8 2180
    b LAB_080faf78                           @ 080fafda cde7
DAT_080fafdc:
    .word  0x0201eb00                     @ 080fafdc 00eb0102
DAT_080fafe0:
    .word  0x00000582                     @ 080fafe0 82050000
DAT_080fafe4:
    .word  0x030003a0                     @ 080fafe4 a0030003
DAT_080fafe8:
    .word  0x00000434                     @ 080fafe8 34040000
DAT_080fafec:
    .word  0xffffc03f                     @ 080fafec 3fc0ffff
LAB_080faff0:
    movs r0,#0x21    @ 080faff0 2120
    rsbs r0,r0,#0    @ 080faff2 4042
    ldrb r1,[r4,#0x0]                        @ 080faff4 2178
    ands r0,r1    @ 080faff6 0840
    strb r0,[r4,#0x0]                        @ 080faff8 2070
    lsls r0,r0,#0x1c    @ 080faffa 0007
    lsrs r0,r0,#0x1c    @ 080faffc 000f
    cmp r0,#0x6                              @ 080faffe 0628
    bhi switchD_080fb00a__default            @ 080fb000 57d8
    lsls r0,r0,#0x2    @ 080fb002 8000
    ldr r1, DAT_080fb00c                     @ 080fb004 0149
    adds r0,r0,r1    @ 080fb006 4018
    ldr r0,[r0,#0x0]                         @ 080fb008 0068
switchD_080fb00a__switchD:
    .hword 0x4687    @ 080fb00a 8746
DAT_080fb00c:
    .word  0x080fb010                     @ 080fb00c 10b00f08
switchD_080fb00a__switchdataD_080fb010:
    .word  0x080fb02c                     @ 080fb010 2cb00f08
    .word  0x080fb050                     @ 080fb014 50b00f08
    .word  0x080fb056                     @ 080fb018 56b00f08
    .word  0x080fb068                     @ 080fb01c 68b00f08
    .word  0x080fb07c                     @ 080fb020 7cb00f08
    .word  0x080fb080                     @ 080fb024 80b00f08
    .word  0x080fb09c                     @ 080fb028 9cb00f08
switchD_080fb00a__caseD_0:
    .hword 0x4669    @ 080fb02c 6946
    movs r2,#0x0    @ 080fb02e 0022
    movs r0,#0x9    @ 080fb030 0920
    strh r0,[r1,#0x0]                        @ 080fb032 0880
    .hword 0x4668    @ 080fb034 6846
    strh r2,[r0,#0x2]                        @ 080fb036 4280
    ldr r2, DAT_080fb048                     @ 080fb038 034a
    ldr r0,[r2,#0x0]                         @ 080fb03a 1068
    ldr r1, DAT_080fb04c                     @ 080fb03c 0349
    ands r0,r1    @ 080fb03e 0840
    str r0,[r2,#0x0]                         @ 080fb040 1060
    .hword 0x4668    @ 080fb042 6846
    b LAB_080fb08e                           @ 080fb044 23e0
    .zero  0x2
DAT_080fb048:
    .word  0x02039eb0                     @ 080fb048 b09e0302
DAT_080fb04c:
    .word  0xffc03fff                     @ 080fb04c ff3fc0ff
switchD_080fb00a__caseD_1:
    add r0,sp,#0x4                           @ 080fb050 01a8
    movs r1,#0xa    @ 080fb052 0a21
    b LAB_080fb08c                           @ 080fb054 1ae0
switchD_080fb00a__caseD_2:
    add r0,sp,#0x8                           @ 080fb056 02a8
    movs r1,#0xb    @ 080fb058 0b21
    strh r1,[r0,#0x0]                        @ 080fb05a 0180
    ldr r1, DAT_080fb064                     @ 080fb05c 0149
    ldrh r1,[r1,#0x4]                        @ 080fb05e 8988
    strh r1,[r0,#0x2]                        @ 080fb060 4180
    b LAB_080fb08e                           @ 080fb062 14e0
DAT_080fb064:
    .word  0x02039eb0                     @ 080fb064 b09e0302
switchD_080fb00a__caseD_3:
    add r0,sp,#0xc                           @ 080fb068 03a8
    movs r1,#0xc    @ 080fb06a 0c21
    strh r1,[r0,#0x0]                        @ 080fb06c 0180
    ldr r1, DAT_080fb078                     @ 080fb06e 0249
    ldrh r1,[r1,#0x4]                        @ 080fb070 8988
    strh r1,[r0,#0x2]                        @ 080fb072 4180
    b LAB_080fb08e                           @ 080fb074 0be0
    .zero  0x2
DAT_080fb078:
    .word  0x02039eb0                     @ 080fb078 b09e0302
switchD_080fb00a__caseD_4:
    add r0,sp,#0x10                          @ 080fb07c 04a8
    b LAB_080fb082                           @ 080fb07e 00e0
switchD_080fb00a__caseD_5:
    add r0,sp,#0x14                          @ 080fb080 05a8
LAB_080fb082:
    ldr r1, DAT_080fb098                     @ 080fb082 0549
    ldrb r1,[r1,#0x0]                        @ 080fb084 0978
    lsls r1,r1,#0x1c    @ 080fb086 0907
    lsrs r1,r1,#0x1c    @ 080fb088 090f
    adds r1,#0x9    @ 080fb08a 0931
LAB_080fb08c:
    strh r1,[r0,#0x0]                        @ 080fb08c 0180
LAB_080fb08e:
    movs r1,#0x4    @ 080fb08e 0421
    bl queue_sio_send_payload                @ 080fb090 f2f7e2fb
    b switchD_080fb00a__default              @ 080fb094 0de0
    .zero  0x2
DAT_080fb098:
    .word  0x02039eb0                     @ 080fb098 b09e0302
switchD_080fb00a__caseD_6:
    add r0,sp,#0x18                          @ 080fb09c 06a8
    movs r1,#0xf    @ 080fb09e 0f21
    strh r1,[r0,#0x0]                        @ 080fb0a0 0180
    ldr r1, DAT_080fb0e8                     @ 080fb0a2 1149
    ldr r1,[r1,#0x8]                         @ 080fb0a4 8968
    strh r1,[r0,#0x2]                        @ 080fb0a6 4180
    lsrs r1,r1,#0x10    @ 080fb0a8 090c
    strh r1,[r0,#0x4]                        @ 080fb0aa 8180
    movs r1,#0x6    @ 080fb0ac 0621
    bl queue_sio_send_payload                @ 080fb0ae f2f7d3fb
switchD_080fb00a__default:
    ldr r4, DAT_080fb0e8                     @ 080fb0b2 0d4c
    ldrh r2,[r4,#0x0]                        @ 080fb0b4 2288
    lsls r1,r2,#0x12    @ 080fb0b6 9104
    lsrs r1,r1,#0x18    @ 080fb0b8 090e
    adds r1,#0x1    @ 080fb0ba 0131
    movs r0,#0xff    @ 080fb0bc ff20
    ands r1,r0    @ 080fb0be 0140
    lsls r1,r1,#0x6    @ 080fb0c0 8901
    ldr r5, DAT_080fb0ec                     @ 080fb0c2 0a4d
    adds r0,r5,#0x0    @ 080fb0c4 281c
    ands r0,r2    @ 080fb0c6 1040
    orrs r0,r1    @ 080fb0c8 0843
    strh r0,[r4,#0x0]                        @ 080fb0ca 2080
    bl tick_pack_prng_anim_frame             @ 080fb0cc fff7aafe
    cmp r0,#0x0                              @ 080fb0d0 0028
    beq LAB_080fb0d6                         @ 080fb0d2 00d0
    b LAB_080faf78                           @ 080fb0d4 50e7
LAB_080fb0d6:
    adds r0,r5,#0x0    @ 080fb0d6 281c
    ldrh r2,[r4,#0x0]                        @ 080fb0d8 2288
    ands r0,r2    @ 080fb0da 1040
    movs r3,#0xc8    @ 080fb0dc c823
    lsls r3,r3,#0x6    @ 080fb0de 9b01
    adds r1,r3,#0x0    @ 080fb0e0 191c
    orrs r0,r1    @ 080fb0e2 0843
    strh r0,[r4,#0x0]                        @ 080fb0e4 2080
    b LAB_080faf78                           @ 080fb0e6 47e7
DAT_080fb0e8:
    .word  0x02039eb0                     @ 080fb0e8 b09e0302
DAT_080fb0ec:
    .word  0xffffc03f                     @ 080fb0ec 3fc0ffff
LAB_080fb0f0:
    bl tick_pack_prng_anim_frame             @ 080fb0f0 fff798fe
    cmp r0,#0x0                              @ 080fb0f4 0028
    beq LAB_080fb104                         @ 080fb0f6 05d0
    movs r0,#0x20    @ 080fb0f8 2020
    ldrb r3,[r4,#0x0]                        @ 080fb0fa 2378
    ands r0,r3    @ 080fb0fc 1840
    cmp r0,#0x0                              @ 080fb0fe 0028
    bne LAB_080fb104                         @ 080fb100 00d1
    b LAB_080faf78                           @ 080fb102 39e7
LAB_080fb104:
    ldr r0, DAT_080fb118                     @ 080fb104 0448
    ldrh r5,[r4,#0x0]                        @ 080fb106 2588
    ands r0,r5    @ 080fb108 2840
LAB_080fb10a:
    movs r2,#0xc8    @ 080fb10a c822
    lsls r2,r2,#0x6    @ 080fb10c 9201
    adds r1,r2,#0x0    @ 080fb10e 111c
    orrs r0,r1    @ 080fb110 0843
    strh r0,[r4,#0x0]                        @ 080fb112 2080
    b LAB_080faf78                           @ 080fb114 30e7
    .zero  0x2
DAT_080fb118:
    .word  0xffffc03f                     @ 080fb118 3fc0ffff
LAB_080fb11c:
    movs r0,#0x11    @ 080fb11c 1120
    rsbs r0,r0,#0    @ 080fb11e 4042
    ldrb r3,[r4,#0x0]                        @ 080fb120 2378
    ands r0,r3    @ 080fb122 1840
    strb r0,[r4,#0x0]                        @ 080fb124 2070
    bl teardown_sio_link_session             @ 080fb126 f2f77ffe
    movs r0,#0x1    @ 080fb12a 0120
LAB_080fb12c:
    add sp,#0x20                             @ 080fb12c 08b0
    pop {r4,r5}                              @ 080fb12e 30bc
    pop {r1}                                 @ 080fb130 02bc
    bx r1                                    @ 080fb132 0847

@ Pack scene card info page full initialization function. First reads gPrng+0x206 bits[21:14]: if non-zero calls render_card_oam_stats_panel + tick_blend_step_by_delta then returns immediately (already in display). If zero: executes full page init sequence - write_puzzle_charset_flag(0), zero_fill_by_halfword(0x02039eb0, 0x40c), writes gPrng+0x174=1, clears DISPCNT, sets BG0CNT=5, bios_cpu_fast_set, reset_affine_bg_matrix_and_scroll, store_ewram_ctx_ptr_and_clear_mode_flags, reset_display_and_obj_vram, upload_pack_vram_and_palette, tile_2d_row_copy, reset_all_bg_scroll_regs_and_shadows, apply_blend_fadeout_flat, then 8x text_render_wrapper with setup_line_buf_pos_and_font + commit_line_buffer_to_sprite_vram + write_line_buf_to_bg_tile_vram to render card text info, finally sets [0x02039eb0+4/6]=1, [+8]=0x3e8. indeg=0, fn-ptr table entry.
@ 
@ Constants:
@ PACK_CTX_B=0x02039eb0 (pack B EWRAM context base address)
@ CTX_CLEAR_SIZE=0x40c (bytes to zero, counted in halfwords)
@ CTX_DISPLAY_OFF4=0x4 (display done flag field +4, :=1)
@ CTX_DISPLAY_OFF6=0x6 (display done flag field +6, :=1)
@ CTX_TICK_COUNT=0x8 (tick counter field +8, :=0x3e8=1000)
@ BG0CNT_VAL=0x5 (BG0 control register initial value)
init_pack_card_info_page:
    push {r4,r5,r6,lr}                       @ 080fb134 70b5
    .hword 0x464e    @ 080fb136 4e46
    .hword 0x4645    @ 080fb138 4546
    push {r5,r6}                             @ 080fb13a 60b4
    sub sp,#0x4                              @ 080fb13c 81b0
    ldr r5, PTR_gPrng_080fb2c8               @ 080fb13e 624d
    ldr r1, DAT_080fb2cc                     @ 080fb140 6249
    adds r0,r5,r1    @ 080fb142 6818
    ldrh r0,[r0,#0x0]                        @ 080fb144 0088
    lsls r0,r0,#0x12    @ 080fb146 8004
    lsrs r4,r0,#0x18    @ 080fb148 040e
    cmp r4,#0x0                              @ 080fb14a 002c
    beq LAB_080fb150                         @ 080fb14c 00d0
    b LAB_080fb328                           @ 080fb14e ebe0
LAB_080fb150:
    movs r0,#0x0    @ 080fb150 0020
    bl write_puzzle_charset_flag             @ 080fb152 fef747fd
    ldr r0, DAT_080fb2d0                     @ 080fb156 5e48
    ldr r1, DAT_080fb2d4                     @ 080fb158 5e49
    bl zero_fill_by_halfword                 @ 080fb15a f9f78bfe
    movs r3,#0xba    @ 080fb15e ba23
    lsls r3,r3,#0x1    @ 080fb160 5b00
    adds r1,r5,r3    @ 080fb162 e918
    movs r0,#0x1    @ 080fb164 0120
    strh r0,[r1,#0x0]                        @ 080fb166 0880
    movs r0,#0x80    @ 080fb168 8020
    lsls r0,r0,#0x13    @ 080fb16a c004
    strh r4,[r0,#0x0]                        @ 080fb16c 0480
    ldr r1, PTR_BG0CNT_080fb2d8              @ 080fb16e 5a49
    movs r0,#0x5    @ 080fb170 0520
    strh r0,[r1,#0x0]                        @ 080fb172 0880
    str r4,[sp,#0x0]                         @ 080fb174 0094
    movs r4,#0xc0    @ 080fb176 c024
    lsls r4,r4,#0x13    @ 080fb178 e404
    ldr r2, DAT_080fb2dc                     @ 080fb17a 584a
    .hword 0x4668    @ 080fb17c 6846
    adds r1,r4,#0x0    @ 080fb17e 211c
    bl bios_cpu_fast_set                     @ 080fb180 13f038f9
    bl reset_affine_bg_matrix_and_scroll     @ 080fb184 f2f76afe
    ldr r0, DAT_080fb2e0                     @ 080fb188 5548
    bl store_ewram_ctx_ptr_and_clear_mode_flags @ 080fb18a f9f789f8
    ldr r0, DAT_080fb2e4                     @ 080fb18e 5548
    bl reset_display_and_obj_vram            @ 080fb190 fcf770fa
    bl upload_pack_vram_and_palette          @ 080fb194 faf780fc
    ldr r0, DAT_080fb2e8                     @ 080fb198 5348
    ldr r1, DAT_080fb2ec                     @ 080fb19a 5449
    movs r2,#0x10    @ 080fb19c 1022
    movs r3,#0x8    @ 080fb19e 0823
    bl tile_2d_row_copy                      @ 080fb1a0 fcf798f9
    bl reset_all_bg_scroll_regs_and_shadows  @ 080fb1a4 faf770fc
    bl apply_blend_fadeout_flat              @ 080fb1a8 faf712fb
    movs r0,#0x20    @ 080fb1ac 2020
    movs r2,#0x80    @ 080fb1ae 8022
    lsls r2,r2,#0x3    @ 080fb1b0 d200
LAB_080fb1b2:
    adds r1,r0,#0x0    @ 080fb1b2 011c
    adds r0,r1,#0x1    @ 080fb1b4 481c
    lsls r0,r0,#0x10    @ 080fb1b6 0004
    lsrs r0,r0,#0x10    @ 080fb1b8 000c
    strh r1,[r4,#0x0]                        @ 080fb1ba 2180
    adds r4,#0x2    @ 080fb1bc 0234
    subs r2,#0x1    @ 080fb1be 013a
    cmp r2,#0x0                              @ 080fb1c0 002a
    bne LAB_080fb1b2                         @ 080fb1c2 f6d1
    movs r0,#0x20    @ 080fb1c4 2020
    movs r1,#0x14    @ 080fb1c6 1421
    bl setup_line_buf_pos_and_font           @ 080fb1c8 f5f7f4fc
    ldr r6, DAT_080fb2f0                     @ 080fb1cc 484e
    movs r4,#0x2    @ 080fb1ce 0224
    rsbs r4,r4,#0    @ 080fb1d0 6442
    adds r0,r4,#0x0    @ 080fb1d2 201c
    ldrb r1,[r6,#0x8]                        @ 080fb1d4 317a
    ands r0,r1    @ 080fb1d6 0840
    movs r3,#0x2    @ 080fb1d8 0223
    .hword 0x4698    @ 080fb1da 9846
    .hword 0x4641    @ 080fb1dc 4146
    orrs r0,r1    @ 080fb1de 0843
    strb r0,[r6,#0x8]                        @ 080fb1e0 3072
    ldr r3, PTR_font_jp_base_table_080fb2f4  @ 080fb1e2 444b
    .hword 0x4699    @ 080fb1e4 9946
    lsls r0,r0,#0x1e    @ 080fb1e6 8007
    lsrs r0,r0,#0x1f    @ 080fb1e8 c00f
    lsls r0,r0,#0x2    @ 080fb1ea 8000
    add r0,r9                                @ 080fb1ec 4844
    ldr r0,[r0,#0x0]                         @ 080fb1ee 0068
    str r0,[r6,#0x4]                         @ 080fb1f0 7060
    ldr r5, DAT_080fb2f8                     @ 080fb1f2 414d
    movs r0,#0x2    @ 080fb1f4 0220
    movs r1,#0x2    @ 080fb1f6 0221
    movs r2,#0x1    @ 080fb1f8 0122
    adds r3,r5,#0x0    @ 080fb1fa 2b1c
    bl text_render_wrapper                   @ 080fb1fc f7f73efc
    movs r0,#0x1    @ 080fb200 0120
    movs r1,#0x1    @ 080fb202 0121
    movs r2,#0x5    @ 080fb204 0522
    adds r3,r5,#0x0    @ 080fb206 2b1c
    bl text_render_wrapper                   @ 080fb208 f7f738fc
    ldr r3, DAT_080fb2fc                     @ 080fb20c 3b4b
    movs r0,#0x10    @ 080fb20e 1020
    movs r1,#0x20    @ 080fb210 2021
    movs r2,#0x7    @ 080fb212 0722
    bl text_render_wrapper                   @ 080fb214 f7f732fc
    ldr r3, DAT_080fb300                     @ 080fb218 394b
    movs r0,#0x10    @ 080fb21a 1020
    movs r1,#0x30    @ 080fb21c 3021
    movs r2,#0x7    @ 080fb21e 0722
    bl text_render_wrapper                   @ 080fb220 f7f72cfc
    ldr r3, DAT_080fb304                     @ 080fb224 374b
    movs r0,#0x10    @ 080fb226 1020
    movs r1,#0x40    @ 080fb228 4021
    movs r2,#0x7    @ 080fb22a 0722
    bl text_render_wrapper                   @ 080fb22c f7f726fc
    ldr r3, DAT_080fb308                     @ 080fb230 354b
    movs r0,#0x10    @ 080fb232 1020
    movs r1,#0x50    @ 080fb234 5021
    movs r2,#0x7    @ 080fb236 0722
    bl text_render_wrapper                   @ 080fb238 f7f720fc
    ldr r3, DAT_080fb30c                     @ 080fb23c 334b
    movs r0,#0x10    @ 080fb23e 1020
    movs r1,#0x60    @ 080fb240 6021
    movs r2,#0x7    @ 080fb242 0722
    bl text_render_wrapper                   @ 080fb244 f7f71afc
    ldr r3, DAT_080fb310                     @ 080fb248 314b
    movs r0,#0x10    @ 080fb24a 1020
    movs r1,#0x70    @ 080fb24c 7021
    movs r2,#0x7    @ 080fb24e 0722
    bl text_render_wrapper                   @ 080fb250 f7f714fc
    ldr r3, DAT_080fb314                     @ 080fb254 2f4b
    movs r0,#0x10    @ 080fb256 1020
    movs r1,#0x80    @ 080fb258 8021
    movs r2,#0x7    @ 080fb25a 0722
    bl text_render_wrapper                   @ 080fb25c f7f70efc
    ldr r0, DAT_080fb318                     @ 080fb260 2d48
    movs r1,#0x0    @ 080fb262 0021
    bl commit_line_buffer_to_sprite_vram     @ 080fb264 f7f7f2fd
    movs r0,#0x20    @ 080fb268 2020
    movs r1,#0x10    @ 080fb26a 1021
    bl setup_line_buf_pos_and_font           @ 080fb26c f5f7a2fc
    ldrb r0,[r6,#0x8]                        @ 080fb270 307a
    ands r4,r0    @ 080fb272 0440
    .hword 0x4641    @ 080fb274 4146
    orrs r4,r1    @ 080fb276 0c43
    strb r4,[r6,#0x8]                        @ 080fb278 3472
    lsls r4,r4,#0x1e    @ 080fb27a a407
    lsrs r4,r4,#0x1f    @ 080fb27c e40f
    lsls r4,r4,#0x2    @ 080fb27e a400
    add r4,r9                                @ 080fb280 4c44
    ldr r0,[r4,#0x0]                         @ 080fb282 2068
    str r0,[r6,#0x4]                         @ 080fb284 7060
    ldr r3, DAT_080fb31c                     @ 080fb286 254b
    movs r0,#0x0    @ 080fb288 0020
    movs r1,#0x0    @ 080fb28a 0021
    movs r2,#0x7    @ 080fb28c 0722
    bl text_render_wrapper                   @ 080fb28e f7f7f5fb
    ldr r0, DAT_080fb320                     @ 080fb292 2348
    movs r1,#0x0    @ 080fb294 0021
    bl write_line_buf_to_bg_tile_vram        @ 080fb296 f8f79dfa
    ldr r1, DAT_080fb2d0                     @ 080fb29a 0d49
    movs r0,#0x1    @ 080fb29c 0120
    strh r0,[r1,#0x4]                        @ 080fb29e 8880
    strh r0,[r1,#0x6]                        @ 080fb2a0 c880
    movs r0,#0xfa    @ 080fb2a2 fa20
    lsls r0,r0,#0x2    @ 080fb2a4 8000
    str r0,[r1,#0x8]                         @ 080fb2a6 8860
    ldr r2, PTR_gPrng_080fb2c8               @ 080fb2a8 074a
    ldr r3, DAT_080fb2cc                     @ 080fb2aa 084b
    adds r2,r2,r3    @ 080fb2ac d218
    ldrh r3,[r2,#0x0]                        @ 080fb2ae 1388
    lsls r1,r3,#0x12    @ 080fb2b0 9904
    lsrs r1,r1,#0x18    @ 080fb2b2 090e
    adds r1,#0x1    @ 080fb2b4 0131
    movs r0,#0xff    @ 080fb2b6 ff20
    ands r1,r0    @ 080fb2b8 0140
    lsls r1,r1,#0x6    @ 080fb2ba 8901
    ldr r0, DAT_080fb324                     @ 080fb2bc 1948
    ands r0,r3    @ 080fb2be 1840
    orrs r0,r1    @ 080fb2c0 0843
    strh r0,[r2,#0x0]                        @ 080fb2c2 1080
    movs r0,#0x0    @ 080fb2c4 0020
    b LAB_080fb342                           @ 080fb2c6 3ce0
PTR_gPrng_080fb2c8:
    .word  gPrng                          @ 080fb2c8 40000003
DAT_080fb2cc:
    .word  0x00000206                     @ 080fb2cc 06020000
DAT_080fb2d0:
    .word  0x02039eb0                     @ 080fb2d0 b09e0302
DAT_080fb2d4:
    .word  0x0000040c                     @ 080fb2d4 0c040000
PTR_BG0CNT_080fb2d8:
    .word  BG0CNT                         @ 080fb2d8 08000004
DAT_080fb2dc:
    .word  0x01006000                     @ 080fb2dc 00600001
DAT_080fb2e0:
    .word  0x02029eb0                     @ 080fb2e0 b09e0202
DAT_080fb2e4:
    .word  pack_ui_state                  @ 080fb2e4 50580003
DAT_080fb2e8:
    .word  0x06010000                     @ 080fb2e8 00000106
DAT_080fb2ec:
    .word  0x09ccd2b0                     @ 080fb2ec b0d2cc09
DAT_080fb2f0:
    .word  0x02006ed0                     @ 080fb2f0 d06e0002
PTR_font_jp_base_table_080fb2f4:
    .word  font_jp_base_table             @ 080fb2f4 54f8e509
DAT_080fb2f8:
    .word  0x09e4fde4                     @ 080fb2f8 e4fde409
DAT_080fb2fc:
    .word  0x09e4fdfc                     @ 080fb2fc fcfde409
DAT_080fb300:
    .word  0x09e4fe0c                     @ 080fb300 0cfee409
DAT_080fb304:
    .word  0x09e4fe1c                     @ 080fb304 1cfee409
DAT_080fb308:
    .word  0x09e4fe2c                     @ 080fb308 2cfee409
DAT_080fb30c:
    .word  0x09e4fe3c                     @ 080fb30c 3cfee409
DAT_080fb310:
    .word  0x09e4fe4c                     @ 080fb310 4cfee409
DAT_080fb314:
    .word  0x09e4fe60                     @ 080fb314 60fee409
DAT_080fb318:
    .word  0x06004400                     @ 080fb318 00440006
DAT_080fb31c:
    .word  0x09e4fe6c                     @ 080fb31c 6cfee409
DAT_080fb320:
    .word  0x06014000                     @ 080fb320 00400106
DAT_080fb324:
    .word  0xffffc03f                     @ 080fb324 3fc0ffff
LAB_080fb328:
    bl render_card_oam_stats_panel           @ 080fb328 fff7f2fc
    movs r2,#0x80    @ 080fb32c 8022
    lsls r2,r2,#0x13    @ 080fb32e d204
    ldrh r0,[r2,#0x0]                        @ 080fb330 1088
    movs r3,#0x88    @ 080fb332 8823
    lsls r3,r3,#0x5    @ 080fb334 5b01
    adds r1,r3,#0x0    @ 080fb336 191c
    orrs r0,r1    @ 080fb338 0843
    strh r0,[r2,#0x0]                        @ 080fb33a 1080
    movs r0,#0x8    @ 080fb33c 0820
    bl tick_blend_step_by_delta              @ 080fb33e faf7bbfa
LAB_080fb342:
    add sp,#0x4                              @ 080fb342 01b0
    pop {r3,r4}                              @ 080fb344 18bc
    .hword 0x4698    @ 080fb346 9846
    .hword 0x46a1    @ 080fb348 a146
    pop {r4,r5,r6}                           @ 080fb34a 70bc
    pop {r1}                                 @ 080fb34c 02bc
    bx r1                                    @ 080fb34e 0847

@ Called by dispatch_game_text_scene_step_by_table_fa38 (0x080fb638, tags: [pack_scene,sio]) via indirect table as the pack scene core per-frame tick function.
@ First calls render_card_oam_stats_panel to refresh card attribute panel OAM display.
@ Reads gPrng+0x206 bits[13:6] as current SIO state field: if 1 calls tick_sio_link_state; on failure returns 0, on success clears SIO bit-field and returns 0.
@ If state != 1 enters pack scene operation branch: by current UI state value (bits[3:0] of [0x02039eb0+0]) handles 6 paths processing gPrng+0x148 key state (A/B/LEFT/RIGHT/UP/DOWN); updates two card compare values ([0x02039eb0+0x4] and +0x6 halfword) with boundary clamp/step. Checks exit condition (gPrng+0x14a bits[1:0]) to return 0 (continue) or 1 (trigger scene switch).
@ 
@ Constants:
@   PACK_STATE_BASE = 0x02039eb0 (DWORD_080fb3fc; pack scene UI state struct base addr)
@   SIO_FIELD_OFF = 0x206 (gPrng+0x206; SIO state field, bits[13:6])
@   SIO_MASK_CLEAR = 0xffffc03f (DWORD_080fb384; clear SIO state bits)
@   KEY_UP_MASK = 0x0040 (gPrng+0x148 bit6 = UP key)
@   KEY_DOWN_MASK = 0x0080 (gPrng+0x148 bit7 = DOWN key)
@   KEY_RIGHT_MASK = 0x0100 (bit8 = RIGHT)
@   KEY_A_MASK = 0x0200 (bit9 = A)
@   MAX_CARD_COUNT = 0x095b7cca (halfword, total card count upper bound)
@   STEP_FINE = 0x9 (fine step size)
@   STEP_COARSE = 0x63 (coarse step size 99)
@   LP_THRESHOLD = 0x000f423f (DWORD_080fb5dc; LP upper bound 999999)
tick_pack_scene_sio_and_controls:
    push {r4,r5,lr}                          @ 080fb350 30b5
    bl render_card_oam_stats_panel           @ 080fb352 fff7ddfc
    ldr r1, DWORD_080fb37c                   @ 080fb356 0949
    ldr r0, DWORD_080fb380                   @ 080fb358 0948
    adds r4,r1,r0    @ 080fb35a 0c18
    ldrh r2,[r4,#0x0]                        @ 080fb35c 2288
    lsls r0,r2,#0x12    @ 080fb35e 9004
    lsrs r0,r0,#0x18    @ 080fb360 000e
    cmp r0,#0x1                              @ 080fb362 0128
    bne LAB_080fb388                         @ 080fb364 10d1
    bl tick_sio_link_state                   @ 080fb366 fff7d7fd
    cmp r0,#0x0                              @ 080fb36a 0028
    bne LAB_080fb370                         @ 080fb36c 00d1
    b LAB_080fb604                           @ 080fb36e 49e1
LAB_080fb370:
    ldr r0, DWORD_080fb384                   @ 080fb370 0448
    ldrh r1,[r4,#0x0]                        @ 080fb372 2188
    ands r0,r1    @ 080fb374 0840
    strh r0,[r4,#0x0]                        @ 080fb376 2080
    b LAB_080fb604                           @ 080fb378 44e1
    .zero  0x2
DWORD_080fb37c:
    .word  gPrng                          @ 080fb37c 40000003
DWORD_080fb380:
    .word  0x00000206                     @ 080fb380 06020000
DWORD_080fb384:
    .word  0xffffc03f                     @ 080fb384 3fc0ffff
LAB_080fb388:
    movs r2,#0xa4    @ 080fb388 a422
    lsls r2,r2,#0x1    @ 080fb38a 5200
    adds r1,r1,r2    @ 080fb38c 8918
    movs r0,#0x40    @ 080fb38e 4020
    ldrh r1,[r1,#0x0]                        @ 080fb390 0988
    ands r0,r1    @ 080fb392 0840
    ldr r4, DWORD_080fb3fc                   @ 080fb394 194c
    cmp r0,#0x0                              @ 080fb396 0028
    beq LAB_080fb3b8                         @ 080fb398 0ed0
    ldrb r2,[r4,#0x0]                        @ 080fb39a 2278
    movs r0,#0xf    @ 080fb39c 0f20
    ands r0,r2    @ 080fb39e 1040
    cmp r0,#0x0                              @ 080fb3a0 0028
    beq LAB_080fb3b8                         @ 080fb3a2 09d0
    lsls r0,r2,#0x1c    @ 080fb3a4 1007
    lsrs r0,r0,#0x1c    @ 080fb3a6 000f
    subs r0,#0x1    @ 080fb3a8 0138
    movs r1,#0xf    @ 080fb3aa 0f21
    ands r0,r1    @ 080fb3ac 0840
    movs r1,#0x10    @ 080fb3ae 1021
    rsbs r1,r1,#0    @ 080fb3b0 4942
    ands r1,r2    @ 080fb3b2 1140
    orrs r1,r0    @ 080fb3b4 0143
    strb r1,[r4,#0x0]                        @ 080fb3b6 2170
LAB_080fb3b8:
    ldr r2, DWORD_080fb400                   @ 080fb3b8 114a
    movs r0,#0xa4    @ 080fb3ba a420
    lsls r0,r0,#0x1    @ 080fb3bc 4000
    adds r1,r2,r0    @ 080fb3be 1118
    movs r0,#0x80    @ 080fb3c0 8020
    ldrh r1,[r1,#0x0]                        @ 080fb3c2 0988
    ands r0,r1    @ 080fb3c4 0840
    adds r3,r2,#0x0    @ 080fb3c6 131c
    cmp r0,#0x0                              @ 080fb3c8 0028
    beq LAB_080fb3e6                         @ 080fb3ca 0cd0
    ldrb r2,[r4,#0x0]                        @ 080fb3cc 2278
    lsls r1,r2,#0x1c    @ 080fb3ce 1107
    lsrs r0,r1,#0x1c    @ 080fb3d0 080f
    cmp r0,#0x5                              @ 080fb3d2 0528
    bhi LAB_080fb3e6                         @ 080fb3d4 07d8
    adds r0,#0x1    @ 080fb3d6 0130
    movs r1,#0xf    @ 080fb3d8 0f21
    ands r0,r1    @ 080fb3da 0840
    movs r1,#0x10    @ 080fb3dc 1021
    rsbs r1,r1,#0    @ 080fb3de 4942
    ands r1,r2    @ 080fb3e0 1140
    orrs r1,r0    @ 080fb3e2 0143
    strb r1,[r4,#0x0]                        @ 080fb3e4 2170
LAB_080fb3e6:
    ldrb r1,[r4,#0x0]                        @ 080fb3e6 2178
    lsls r0,r1,#0x1c    @ 080fb3e8 0807
    lsrs r0,r0,#0x1c    @ 080fb3ea 000f
    cmp r0,#0x3                              @ 080fb3ec 0328
    beq LAB_080fb4cc                         @ 080fb3ee 6dd0
    cmp r0,#0x3                              @ 080fb3f0 0328
    bgt LAB_080fb404                         @ 080fb3f2 07dc
    cmp r0,#0x2                              @ 080fb3f4 0228
    beq LAB_080fb40c                         @ 080fb3f6 09d0
    b LAB_080fb5c8                           @ 080fb3f8 e6e0
    .zero  0x2
DWORD_080fb3fc:
    .word  0x02039eb0                     @ 080fb3fc b09e0302
DWORD_080fb400:
    .word  gPrng                          @ 080fb400 40000003
LAB_080fb404:
    cmp r0,#0x6                              @ 080fb404 0628
    bne LAB_080fb40a                         @ 080fb406 00d1
    b LAB_080fb588                           @ 080fb408 bee0
LAB_080fb40a:
    b LAB_080fb5c8                           @ 080fb40a dde0
LAB_080fb40c:
    movs r2,#0xa4    @ 080fb40c a422
    lsls r2,r2,#0x1    @ 080fb40e 5200
    adds r1,r3,r2    @ 080fb410 9918
    movs r0,#0x10    @ 080fb412 1020
    ldrh r1,[r1,#0x0]                        @ 080fb414 0988
    ands r0,r1    @ 080fb416 0840
    cmp r0,#0x0                              @ 080fb418 0028
    beq LAB_080fb470                         @ 080fb41a 29d0
    ldrh r2,[r4,#0x4]                        @ 080fb41c a288
    ldr r0, DWORD_080fb4c8                   @ 080fb41e 2a48
    ldrh r1,[r0,#0x0]                        @ 080fb420 0188
    subs r1,#0x1    @ 080fb422 0139
    adds r5,r0,#0x0    @ 080fb424 051c
    cmp r2,r1                                @ 080fb426 8a42
    bge LAB_080fb42e                         @ 080fb428 01da
    adds r0,r2,#0x1    @ 080fb42a 501c
    strh r0,[r4,#0x4]                        @ 080fb42c a080
LAB_080fb42e:
    movs r0,#0xa3    @ 080fb42e a320
    lsls r0,r0,#0x1    @ 080fb430 4000
    adds r1,r3,r0    @ 080fb432 1918
    subs r0,#0x46    @ 080fb434 4638
    ldrh r1,[r1,#0x0]                        @ 080fb436 0988
    ands r0,r1    @ 080fb438 0840
    cmp r0,#0x0                              @ 080fb43a 0028
    beq LAB_080fb44e                         @ 080fb43c 07d0
    ldrh r1,[r4,#0x4]                        @ 080fb43e a188
    ldrh r0,[r5,#0x0]                        @ 080fb440 2888
    subs r0,#0xa    @ 080fb442 0a38
    cmp r1,r0                                @ 080fb444 8142
    bge LAB_080fb44e                         @ 080fb446 02da
    adds r0,r1,#0x0    @ 080fb448 081c
    adds r0,#0x9    @ 080fb44a 0930
    strh r0,[r4,#0x4]                        @ 080fb44c a080
LAB_080fb44e:
    movs r2,#0xa3    @ 080fb44e a322
    lsls r2,r2,#0x1    @ 080fb450 5200
    adds r1,r3,r2    @ 080fb452 9918
    movs r0,#0x80    @ 080fb454 8020
    lsls r0,r0,#0x2    @ 080fb456 8000
    ldrh r1,[r1,#0x0]                        @ 080fb458 0988
    ands r0,r1    @ 080fb45a 0840
    cmp r0,#0x0                              @ 080fb45c 0028
    beq LAB_080fb470                         @ 080fb45e 07d0
    ldrh r1,[r4,#0x4]                        @ 080fb460 a188
    ldrh r0,[r5,#0x0]                        @ 080fb462 2888
    subs r0,#0x64    @ 080fb464 6438
    cmp r1,r0                                @ 080fb466 8142
    bge LAB_080fb470                         @ 080fb468 02da
    adds r0,r1,#0x0    @ 080fb46a 081c
    adds r0,#0x63    @ 080fb46c 6330
    strh r0,[r4,#0x4]                        @ 080fb46e a080
LAB_080fb470:
    movs r0,#0xa4    @ 080fb470 a420
    lsls r0,r0,#0x1    @ 080fb472 4000
    adds r1,r3,r0    @ 080fb474 1918
    movs r0,#0x20    @ 080fb476 2020
    ldrh r1,[r1,#0x0]                        @ 080fb478 0988
    ands r0,r1    @ 080fb47a 0840
    cmp r0,#0x0                              @ 080fb47c 0028
    bne LAB_080fb482                         @ 080fb47e 00d1
    b LAB_080fb5c8                           @ 080fb480 a2e0
LAB_080fb482:
    ldrh r0,[r4,#0x4]                        @ 080fb482 a088
    cmp r0,#0x1                              @ 080fb484 0128
    bls LAB_080fb48c                         @ 080fb486 01d9
    subs r0,#0x1    @ 080fb488 0138
    strh r0,[r4,#0x4]                        @ 080fb48a a080
LAB_080fb48c:
    movs r2,#0xa3    @ 080fb48c a322
    lsls r2,r2,#0x1    @ 080fb48e 5200
    adds r1,r3,r2    @ 080fb490 9918
    movs r0,#0x80    @ 080fb492 8020
    lsls r0,r0,#0x1    @ 080fb494 4000
    ldrh r1,[r1,#0x0]                        @ 080fb496 0988
    ands r0,r1    @ 080fb498 0840
    cmp r0,#0x0                              @ 080fb49a 0028
    beq LAB_080fb4a8                         @ 080fb49c 04d0
    ldrh r0,[r4,#0x4]                        @ 080fb49e a088
    cmp r0,#0x9                              @ 080fb4a0 0928
    bls LAB_080fb4a8                         @ 080fb4a2 01d9
    subs r0,#0x9    @ 080fb4a4 0938
    strh r0,[r4,#0x4]                        @ 080fb4a6 a080
LAB_080fb4a8:
    movs r0,#0xa3    @ 080fb4a8 a320
    lsls r0,r0,#0x1    @ 080fb4aa 4000
    adds r1,r3,r0    @ 080fb4ac 1918
    adds r0,#0xba    @ 080fb4ae ba30
    ldrh r1,[r1,#0x0]                        @ 080fb4b0 0988
    ands r0,r1    @ 080fb4b2 0840
    cmp r0,#0x0                              @ 080fb4b4 0028
    bne LAB_080fb4ba                         @ 080fb4b6 00d1
    b LAB_080fb5c8                           @ 080fb4b8 86e0
LAB_080fb4ba:
    ldrh r0,[r4,#0x4]                        @ 080fb4ba a088
    cmp r0,#0x63                             @ 080fb4bc 6328
    bhi LAB_080fb4c2                         @ 080fb4be 00d8
    b LAB_080fb5c8                           @ 080fb4c0 82e0
LAB_080fb4c2:
    subs r0,#0x63    @ 080fb4c2 6338
    strh r0,[r4,#0x4]                        @ 080fb4c4 a080
    b LAB_080fb5c8                           @ 080fb4c6 7fe0
DWORD_080fb4c8:
    .word  0x095b7cca                     @ 080fb4c8 ca7c5b09
LAB_080fb4cc:
    movs r2,#0xa4    @ 080fb4cc a422
    lsls r2,r2,#0x1    @ 080fb4ce 5200
    adds r1,r3,r2    @ 080fb4d0 9918
    movs r0,#0x10    @ 080fb4d2 1020
    ldrh r1,[r1,#0x0]                        @ 080fb4d4 0988
    ands r0,r1    @ 080fb4d6 0840
    cmp r0,#0x0                              @ 080fb4d8 0028
    beq LAB_080fb530                         @ 080fb4da 29d0
    ldrh r2,[r4,#0x6]                        @ 080fb4dc e288
    ldr r0, DWORD_080fb584                   @ 080fb4de 2948
    ldrh r1,[r0,#0x0]                        @ 080fb4e0 0188
    subs r1,#0x1    @ 080fb4e2 0139
    adds r5,r0,#0x0    @ 080fb4e4 051c
    cmp r2,r1                                @ 080fb4e6 8a42
    bge LAB_080fb4ee                         @ 080fb4e8 01da
    adds r0,r2,#0x1    @ 080fb4ea 501c
    strh r0,[r4,#0x6]                        @ 080fb4ec e080
LAB_080fb4ee:
    movs r0,#0xa3    @ 080fb4ee a320
    lsls r0,r0,#0x1    @ 080fb4f0 4000
    adds r1,r3,r0    @ 080fb4f2 1918
    subs r0,#0x46    @ 080fb4f4 4638
    ldrh r1,[r1,#0x0]                        @ 080fb4f6 0988
    ands r0,r1    @ 080fb4f8 0840
    cmp r0,#0x0                              @ 080fb4fa 0028
    beq LAB_080fb50e                         @ 080fb4fc 07d0
    ldrh r1,[r4,#0x6]                        @ 080fb4fe e188
    ldrh r0,[r5,#0x0]                        @ 080fb500 2888
    subs r0,#0xa    @ 080fb502 0a38
    cmp r1,r0                                @ 080fb504 8142
    bge LAB_080fb50e                         @ 080fb506 02da
    adds r0,r1,#0x0    @ 080fb508 081c
    adds r0,#0x9    @ 080fb50a 0930
    strh r0,[r4,#0x6]                        @ 080fb50c e080
LAB_080fb50e:
    movs r2,#0xa3    @ 080fb50e a322
    lsls r2,r2,#0x1    @ 080fb510 5200
    adds r1,r3,r2    @ 080fb512 9918
    movs r0,#0x80    @ 080fb514 8020
    lsls r0,r0,#0x2    @ 080fb516 8000
    ldrh r1,[r1,#0x0]                        @ 080fb518 0988
    ands r0,r1    @ 080fb51a 0840
    cmp r0,#0x0                              @ 080fb51c 0028
    beq LAB_080fb530                         @ 080fb51e 07d0
    ldrh r1,[r4,#0x6]                        @ 080fb520 e188
    ldrh r0,[r5,#0x0]                        @ 080fb522 2888
    subs r0,#0x64    @ 080fb524 6438
    cmp r1,r0                                @ 080fb526 8142
    bge LAB_080fb530                         @ 080fb528 02da
    adds r0,r1,#0x0    @ 080fb52a 081c
    adds r0,#0x63    @ 080fb52c 6330
    strh r0,[r4,#0x6]                        @ 080fb52e e080
LAB_080fb530:
    movs r0,#0xa4    @ 080fb530 a420
    lsls r0,r0,#0x1    @ 080fb532 4000
    adds r1,r3,r0    @ 080fb534 1918
    movs r0,#0x20    @ 080fb536 2020
    ldrh r1,[r1,#0x0]                        @ 080fb538 0988
    ands r0,r1    @ 080fb53a 0840
    cmp r0,#0x0                              @ 080fb53c 0028
    beq LAB_080fb5c8                         @ 080fb53e 43d0
    ldrh r0,[r4,#0x6]                        @ 080fb540 e088
    cmp r0,#0x1                              @ 080fb542 0128
    bls LAB_080fb54a                         @ 080fb544 01d9
    subs r0,#0x1    @ 080fb546 0138
    strh r0,[r4,#0x6]                        @ 080fb548 e080
LAB_080fb54a:
    movs r2,#0xa3    @ 080fb54a a322
    lsls r2,r2,#0x1    @ 080fb54c 5200
    adds r1,r3,r2    @ 080fb54e 9918
    movs r0,#0x80    @ 080fb550 8020
    lsls r0,r0,#0x1    @ 080fb552 4000
    ldrh r1,[r1,#0x0]                        @ 080fb554 0988
    ands r0,r1    @ 080fb556 0840
    cmp r0,#0x0                              @ 080fb558 0028
    beq LAB_080fb566                         @ 080fb55a 04d0
    ldrh r0,[r4,#0x6]                        @ 080fb55c e088
    cmp r0,#0x9                              @ 080fb55e 0928
    bls LAB_080fb566                         @ 080fb560 01d9
    subs r0,#0x9    @ 080fb562 0938
    strh r0,[r4,#0x6]                        @ 080fb564 e080
LAB_080fb566:
    movs r0,#0xa3    @ 080fb566 a320
    lsls r0,r0,#0x1    @ 080fb568 4000
    adds r1,r3,r0    @ 080fb56a 1918
    adds r0,#0xba    @ 080fb56c ba30
    ldrh r1,[r1,#0x0]                        @ 080fb56e 0988
    ands r0,r1    @ 080fb570 0840
    cmp r0,#0x0                              @ 080fb572 0028
    beq LAB_080fb5c8                         @ 080fb574 28d0
    ldrh r0,[r4,#0x6]                        @ 080fb576 e088
    cmp r0,#0x63                             @ 080fb578 6328
    bls LAB_080fb5c8                         @ 080fb57a 25d9
    subs r0,#0x63    @ 080fb57c 6338
    strh r0,[r4,#0x6]                        @ 080fb57e e080
    b LAB_080fb5c8                           @ 080fb580 22e0
    .zero  0x2
DWORD_080fb584:
    .word  0x095b7cca                     @ 080fb584 ca7c5b09
LAB_080fb588:
    movs r2,#0xa4    @ 080fb588 a422
    lsls r2,r2,#0x1    @ 080fb58a 5200
    adds r1,r3,r2    @ 080fb58c 9918
    movs r0,#0x10    @ 080fb58e 1020
    ldrh r1,[r1,#0x0]                        @ 080fb590 0988
    ands r0,r1    @ 080fb592 0840
    cmp r0,#0x0                              @ 080fb594 0028
    beq LAB_080fb5a8                         @ 080fb596 07d0
    ldr r1,[r4,#0x8]                         @ 080fb598 a168
    ldr r0, DWORD_080fb5dc                   @ 080fb59a 1048
    cmp r1,r0                                @ 080fb59c 8142
    bhi LAB_080fb5a8                         @ 080fb59e 03d8
    movs r2,#0xfa    @ 080fb5a0 fa22
    lsls r2,r2,#0x2    @ 080fb5a2 9200
    adds r0,r1,r2    @ 080fb5a4 8818
    str r0,[r4,#0x8]                         @ 080fb5a6 a060
LAB_080fb5a8:
    movs r0,#0xa4    @ 080fb5a8 a420
    lsls r0,r0,#0x1    @ 080fb5aa 4000
    adds r1,r3,r0    @ 080fb5ac 1918
    movs r0,#0x20    @ 080fb5ae 2020
    ldrh r1,[r1,#0x0]                        @ 080fb5b0 0988
    ands r0,r1    @ 080fb5b2 0840
    cmp r0,#0x0                              @ 080fb5b4 0028
    beq LAB_080fb5c8                         @ 080fb5b6 07d0
    ldr r1,[r4,#0x8]                         @ 080fb5b8 a168
    movs r0,#0xfa    @ 080fb5ba fa20
    lsls r0,r0,#0x2    @ 080fb5bc 8000
    cmp r1,r0                                @ 080fb5be 8142
    bls LAB_080fb5c8                         @ 080fb5c0 02d9
    ldr r2, DWORD_080fb5e0                   @ 080fb5c2 074a
    adds r0,r1,r2    @ 080fb5c4 8818
    str r0,[r4,#0x8]                         @ 080fb5c6 a060
LAB_080fb5c8:
    movs r1,#0xa4    @ 080fb5c8 a421
    lsls r1,r1,#0x1    @ 080fb5ca 4900
    adds r0,r3,r1    @ 080fb5cc 5818
    ldrh r1,[r0,#0x0]                        @ 080fb5ce 0188
    movs r0,#0x2    @ 080fb5d0 0220
    ands r0,r1    @ 080fb5d2 0840
    cmp r0,#0x0                              @ 080fb5d4 0028
    beq LAB_080fb5e4                         @ 080fb5d6 05d0
    movs r0,#0x1    @ 080fb5d8 0120
    b LAB_080fb606                           @ 080fb5da 14e0
DWORD_080fb5dc:
    .word  0x000f423f                     @ 080fb5dc 3f420f00
DWORD_080fb5e0:
    .word  0xfffffc18                     @ 080fb5e0 18fcffff
LAB_080fb5e4:
    movs r0,#0x1    @ 080fb5e4 0120
    ands r0,r1    @ 080fb5e6 0840
    cmp r0,#0x0                              @ 080fb5e8 0028
    beq LAB_080fb604                         @ 080fb5ea 0bd0
    ldr r1, DWORD_080fb60c                   @ 080fb5ec 0749
    adds r0,r1,#0x0    @ 080fb5ee 081c
    ldrh r2,[r4,#0x0]                        @ 080fb5f0 2288
    ands r0,r2    @ 080fb5f2 1040
    strh r0,[r4,#0x0]                        @ 080fb5f4 2080
    ldr r0, DWORD_080fb610                   @ 080fb5f6 0648
    adds r2,r3,r0    @ 080fb5f8 1a18
    ldrh r0,[r2,#0x0]                        @ 080fb5fa 1088
    ands r1,r0    @ 080fb5fc 0140
    movs r0,#0x40    @ 080fb5fe 4020
    orrs r1,r0    @ 080fb600 0143
    strh r1,[r2,#0x0]                        @ 080fb602 1180
LAB_080fb604:
    movs r0,#0x0    @ 080fb604 0020
LAB_080fb606:
    pop {r4,r5}                              @ 080fb606 30bc
    pop {r1}                                 @ 080fb608 02bc
    bx r1                                    @ 080fb60a 0847
DWORD_080fb60c:
    .word  0xffffc03f                     @ 080fb60c 3fc0ffff
DWORD_080fb610:
    .word  0x00000206                     @ 080fb610 06020000

@ Pack scene fade-in animation driver, simultaneously renders card OAM stats panel. Each frame calls render_card_oam_stats_panel to update card attribute display, then calls start_blend_fadein_with_target(8) to advance fade-in progress. Returns 0 while fade-in is in progress; when fade-in completes writes DISPCNT=0 (disable display for subsequent page switch) and returns 1. indeg=0, called via fn-ptr table slot by frame driver.
@ 
@ Constants:
@ FADEIN_TARGET=0x8 (start_blend_fadein_with_target target brightness parameter)
@ DISPCNT=0x04000000 (GBA display control register, :=0 on completion)
tick_pack_fadein_with_stats:
    push {lr}                                @ 080fb614 00b5
    bl render_card_oam_stats_panel           @ 080fb616 fff77bfb
    movs r0,#0x8    @ 080fb61a 0820
    bl start_blend_fadein_with_target        @ 080fb61c faf710f9
    cmp r0,#0x0                              @ 080fb620 0028
    bne LAB_080fb628                         @ 080fb622 01d1
    movs r0,#0x0    @ 080fb624 0020
    b LAB_080fb632                           @ 080fb626 04e0
LAB_080fb628:
    movs r1,#0x80    @ 080fb628 8021
    lsls r1,r1,#0x13    @ 080fb62a c904
    movs r0,#0x0    @ 080fb62c 0020
    strh r0,[r1,#0x0]                        @ 080fb62e 0880
    movs r0,#0x1    @ 080fb630 0120
LAB_080fb632:
    pop {r1}                                 @ 080fb632 02bc
    bx r1                                    @ 080fb634 0847
    .zero  0x2

@ starter_deck/game_str scene third-step sequence dispatcher. Reads current step index from gPrng+0x204 bits[21:14] (8 bits), multiplies by 4 to index ROM dispatch table 0x09e5fa38 and fetches callback pointer, then calls invoke_r0.
@ If callback returns non-zero (step done): writes (index+1)&0xff back to bits[21:14] (mask 0xffc03fff); also clears [gPrng+0x204+0x2] field (mask 0xffffc03f, offset 0x206) and [gPrng+0x207] low 6 bits (mask 0x3f).
@ If step pointer is NULL: returns r0=1 (sequence done); normal step returns r0=0.
@ Exit: pop {r4,r5}; pop {r1}; bx r1 (Sub-case E, r0 is real return value).
@ Indirectly triggered by a case handler in ROM dispatch table 0x09e5fa48 (FUN_080fbad0 system).
@ Constants:
@   PRNG_DISPATCH_OFFSET = 0x81<<2 = 0x204 (gPrng step field offset)
@   STEP_INDEX_MASK = 0xffc03fff (clear bits[21:14] mask)
@   AUX_FIELD_MASK = 0xffffc03f (clear bits[13:6] mask)
@   LOW6_MASK = 0x3f (clear low 6 bits mask)
dispatch_game_text_scene_step_by_table_fa38:
    push {r4,r5,lr}                          @ 080fb638 30b5
    ldr r1, DWORD_080fb6a0                   @ 080fb63a 1949
    ldr r5, DWORD_080fb6a4                   @ 080fb63c 194d
    movs r0,#0x81    @ 080fb63e 8120
    lsls r0,r0,#0x2    @ 080fb640 8000
    adds r4,r5,r0    @ 080fb642 2c18
    ldr r0,[r4,#0x0]                         @ 080fb644 2068
    lsls r0,r0,#0xa    @ 080fb646 8002
    lsrs r0,r0,#0x18    @ 080fb648 000e
    lsls r0,r0,#0x2    @ 080fb64a 8000
    adds r0,r0,r1    @ 080fb64c 4018
    ldr r0,[r0,#0x0]                         @ 080fb64e 0068
    cmp r0,#0x0                              @ 080fb650 0028
    beq LAB_080fb6b8                         @ 080fb652 31d0
    bl invoke_r0                             @ 080fb654 12f0b8ff
    cmp r0,#0x0                              @ 080fb658 0028
    beq LAB_080fb69a                         @ 080fb65a 1ed0
    ldr r2,[r4,#0x0]                         @ 080fb65c 2268
    lsls r1,r2,#0xa    @ 080fb65e 9102
    lsrs r1,r1,#0x18    @ 080fb660 090e
    adds r1,#0x1    @ 080fb662 0131
    movs r0,#0xff    @ 080fb664 ff20
    ands r1,r0    @ 080fb666 0140
    lsls r1,r1,#0xe    @ 080fb668 8903
    ldr r0, DWORD_080fb6a8                   @ 080fb66a 0f48
    ands r0,r2    @ 080fb66c 1040
    orrs r0,r1    @ 080fb66e 0843
    str r0,[r4,#0x0]                         @ 080fb670 2060
    ldr r2, DWORD_080fb6ac                   @ 080fb672 0e4a
    adds r1,r5,r2    @ 080fb674 a918
    ldr r0, DWORD_080fb6b0                   @ 080fb676 0e48
    ldrh r2,[r1,#0x0]                        @ 080fb678 0a88
    ands r0,r2    @ 080fb67a 1040
    strh r0,[r1,#0x0]                        @ 080fb67c 0880
    ldr r0, DWORD_080fb6b4                   @ 080fb67e 0d48
    adds r1,r5,r0    @ 080fb680 2918
    movs r0,#0x3f    @ 080fb682 3f20
    ldrb r2,[r1,#0x0]                        @ 080fb684 0a78
    ands r0,r2    @ 080fb686 1040
    strb r0,[r1,#0x0]                        @ 080fb688 0870
    movs r0,#0x82    @ 080fb68a 8220
    lsls r0,r0,#0x2    @ 080fb68c 8000
    adds r1,r5,r0    @ 080fb68e 2918
    movs r0,#0x40    @ 080fb690 4020
    rsbs r0,r0,#0    @ 080fb692 4042
    ldrb r2,[r1,#0x0]                        @ 080fb694 0a78
    ands r0,r2    @ 080fb696 1040
    strb r0,[r1,#0x0]                        @ 080fb698 0870
LAB_080fb69a:
    movs r0,#0x0    @ 080fb69a 0020
    b LAB_080fb6ba                           @ 080fb69c 0de0
    .zero  0x2
DWORD_080fb6a0:
    .word  0x09e5fa38                     @ 080fb6a0 38fae509
DWORD_080fb6a4:
    .word  gPrng                          @ 080fb6a4 40000003
DWORD_080fb6a8:
    .word  0xffc03fff                     @ 080fb6a8 ff3fc0ff
DWORD_080fb6ac:
    .word  0x00000206                     @ 080fb6ac 06020000
DWORD_080fb6b0:
    .word  0xffffc03f                     @ 080fb6b0 3fc0ffff
DWORD_080fb6b4:
    .word  0x00000207                     @ 080fb6b4 07020000
LAB_080fb6b8:
    movs r0,#0x1    @ 080fb6b8 0120
LAB_080fb6ba:
    pop {r4,r5}                              @ 080fb6ba 30bc
    pop {r1}                                 @ 080fb6bc 02bc
    bx r1                                    @ 080fb6be 0847

@ Pack scene step-0 initialization function. Writes [gPrng+0x174]=0 (resets frame driver state flag), calls reset_affine_bg_matrix_and_scroll (clears BG affine transform matrix and scroll offsets), store_ewram_ctx_ptr_and_clear_mode_flags(0x02029eb0) (writes EWRAM pack A context base address and clears mode flags), reset_all_bg_scroll_regs_and_shadows (resets all BG scroll registers and shadows), init_blend_fadein_state (initializes fade-in state machine). Returns 1. indeg=0, called via fn-ptr table slot by frame driver as scene init entry.
@ 
@ Constants:
@ GPRNG_STEP_FLAG=0x174 (gPrng step activation flag field, :=0)
@ PACK_CTX_A=0x02029eb0 (pack A EWRAM context base address)
init_pack_scene_step0:
    push {lr}                                @ 080fb6c0 00b5
    ldr r0, DWORD_080fb6e8                   @ 080fb6c2 0948
    movs r1,#0xba    @ 080fb6c4 ba21
    lsls r1,r1,#0x1    @ 080fb6c6 4900
    adds r0,r0,r1    @ 080fb6c8 4018
    movs r1,#0x0    @ 080fb6ca 0021
    strh r1,[r0,#0x0]                        @ 080fb6cc 0180
    bl reset_affine_bg_matrix_and_scroll     @ 080fb6ce f2f7c5fb
    ldr r0, DWORD_080fb6ec                   @ 080fb6d2 0648
    bl store_ewram_ctx_ptr_and_clear_mode_flags @ 080fb6d4 f8f7e4fd
    bl reset_all_bg_scroll_regs_and_shadows  @ 080fb6d8 faf7d6f9
    bl init_blend_fadein_state               @ 080fb6dc faf794f8
    movs r0,#0x1    @ 080fb6e0 0120
    pop {r1}                                 @ 080fb6e2 02bc
    bx r1                                    @ 080fb6e4 0847
    .zero  0x2
DWORD_080fb6e8:
    .word  gPrng                          @ 080fb6e8 40000003
DWORD_080fb6ec:
    .word  0x02029eb0                     @ 080fb6ec b09e0202

@ game_str/starter_deck scene step sequence dispatcher JP variant.
@ Reads step index from gPrng+0x204 bits[21:14]; cmp r0,#0x5 bls validates range [0..5].
@ If out of range: calls start_blend_fadein_with_target(2) and returns.
@ If in range: multiplies by 4 to index inline table 0x080fb71c (6 function pointers), fetches pointer then .hword 0x4687 (mov pc,r0) tail-calls.
@ Called by FUN_080fba94 when [0x080000ae]>>8 == 0x4a (JP ROM region identifier).
@ Exit: pop {r4,r5,r6}; pop {r1}; bx r1 (Sub-case E, r0 determined by tail-called function).
@ Constants:
@   PRNG_DISPATCH_OFFSET = 0x81<<2 = 0x204 (gPrng step field offset)
@   STEP_INDEX_MAX = 0x5 (JP step range upper bound [0..5])
dispatch_game_text_step_handler_jp:
    push {r4,r5,r6,lr}                       @ 080fb6f0 70b5
    ldr r1, DWORD_080fb714                   @ 080fb6f2 0849
    movs r2,#0x81    @ 080fb6f4 8122
    lsls r2,r2,#0x2    @ 080fb6f6 9200
    adds r0,r1,r2    @ 080fb6f8 8818
    ldr r0,[r0,#0x0]                         @ 080fb6fa 0068
    lsls r0,r0,#0xa    @ 080fb6fc 8002
    lsrs r0,r0,#0x18    @ 080fb6fe 000e
    adds r5,r1,#0x0    @ 080fb700 0d1c
    cmp r0,#0x5                              @ 080fb702 0528
    bls LAB_080fb708                         @ 080fb704 00d9
    b LAB_080fb884                           @ 080fb706 bde0
LAB_080fb708:
    lsls r0,r0,#0x2    @ 080fb708 8000
    ldr r1, DWORD_080fb718                   @ 080fb70a 0349
    adds r0,r0,r1    @ 080fb70c 4018
    ldr r0,[r0,#0x0]                         @ 080fb70e 0068
    .hword 0x4687    @ 080fb710 8746
    .zero  0x2
DWORD_080fb714:
    .word  gPrng                          @ 080fb714 40000003
DWORD_080fb718:
    .word  0x080fb71c                     @ 080fb718 1cb70f08
    .word  0x080fb734                     @ 080fb71c 34b70f08
    .word  0x080fb75c                     @ 080fb720 5cb70f08
    .word  0x080fb778                     @ 080fb724 78b70f08
    .word  0x080fb7b8                     @ 080fb728 b8b70f08
    .word  0x080fb7dc                     @ 080fb72c dcb70f08
    .word  0x080fb824                     @ 080fb730 24b80f08
DAT_080fb734:
    ROM_INCBIN 0xfb734, 0x150
LAB_080fb884:
    movs r0,#0x2    @ 080fb884 0220
    bl start_blend_fadein_with_target        @ 080fb886 f9f7dbff
    pop {r4,r5,r6}                           @ 080fb88a 70bc
    pop {r1}                                 @ 080fb88c 02bc
    bx r1                                    @ 080fb88e 0847

@ game_str/starter_deck scene step sequence dispatcher US/non-JP variant.
@ Structure is fully symmetric with dispatch_game_text_step_handler_jp (0x080fb6f0):
@ reads step index from gPrng+0x204 bits[21:14]; range [0..5] bls gate;
@ if out of range: start_blend_fadein_with_target(2) and return.
@ If in range: indexes inline table 0x080fb8bc (7 function pointers, 2 duplicate same-address entries), fetches pointer then .hword 0x4687 tail-calls.
@ Called by FUN_080fba94 when [0x080000ae]>>8 != 0x4a (US/EU ROM region).
@ Exit: pop {r4,r5}; pop {r1}; bx r1 (Sub-case E, r0 determined by tail-called function).
@ Constants:
@   PRNG_DISPATCH_OFFSET = 0x81<<2 = 0x204 (gPrng step field offset)
@   STEP_INDEX_MAX = 0x5 (US step range upper bound [0..5])
dispatch_game_text_step_handler_us:
    push {r4,r5,lr}                          @ 080fb890 30b5
    ldr r1, DWORD_080fb8b4                   @ 080fb892 0849
    movs r2,#0x81    @ 080fb894 8122
    lsls r2,r2,#0x2    @ 080fb896 9200
    adds r0,r1,r2    @ 080fb898 8818
    ldr r0,[r0,#0x0]                         @ 080fb89a 0068
    lsls r0,r0,#0xa    @ 080fb89c 8002
    lsrs r0,r0,#0x18    @ 080fb89e 000e
    adds r5,r1,#0x0    @ 080fb8a0 0d1c
    cmp r0,#0x5                              @ 080fb8a2 0528
    bls LAB_080fb8a8                         @ 080fb8a4 00d9
    b LAB_080fba88                           @ 080fb8a6 efe0
LAB_080fb8a8:
    lsls r0,r0,#0x2    @ 080fb8a8 8000
    ldr r1, DWORD_080fb8b8                   @ 080fb8aa 0349
    adds r0,r0,r1    @ 080fb8ac 4018
    ldr r0,[r0,#0x0]                         @ 080fb8ae 0068
    .hword 0x4687    @ 080fb8b0 8746
    .zero  0x2
DWORD_080fb8b4:
    .word  gPrng                          @ 080fb8b4 40000003
DWORD_080fb8b8:
    .word  0x080fb8bc                     @ 080fb8b8 bcb80f08
    .word  0x080fb8d4                     @ 080fb8bc d4b80f08
    .word  0x080fb99c                     @ 080fb8c0 9cb90f08
    .word  0x080fba38                     @ 080fb8c4 38ba0f08
    .word  0x080fb9b8                     @ 080fb8c8 b8b90f08
    .word  0x080fb9f0                     @ 080fb8cc f0b90f08
    .word  0x080fba38                     @ 080fb8d0 38ba0f08
DAT_080fb8d4:
    ROM_INCBIN 0xfb8d4, 0x1b4
LAB_080fba88:
    movs r0,#0x2    @ 080fba88 0220
    bl start_blend_fadein_with_target        @ 080fba8a f9f7d9fe
    pop {r4,r5}                              @ 080fba8e 30bc
    pop {r1}                                 @ 080fba90 02bc
    bx r1                                    @ 080fba92 0847

@ Game text step handler dispatch function by ROM region. Reads [0x080000ae] (ROM header region byte) shifted right 8 bits to get region ID; if equal to 0x4a (JP) calls dispatch_game_text_step_handler_jp; otherwise (EN=0x45/PT=0x50) calls dispatch_game_text_step_handler_us. Passes through the return value of the called handler. indeg=0, called via fn-ptr table slot by frame driver.
@ 
@ Constants:
@ ROM_REGION_ADDR=0x080000ae (ROM header region ID byte address)
@ REGION_JP=0x4a (Japanese version region ID)
@ REGION_EN=0x45 (English version region ID)
@ REGION_PT=0x50 (Portuguese version region ID)
@ REGION_SHIFT=0x8 (halfword high byte extraction shift amount)
dispatch_game_text_step_by_region:
    push {lr}                                @ 080fba94 00b5
    ldr r0, DWORD_080fbaa8                   @ 080fba96 0448
    ldrh r0,[r0,#0x0]                        @ 080fba98 0088
    lsrs r0,r0,#0x8    @ 080fba9a 000a
    cmp r0,#0x4a                             @ 080fba9c 4a28
    beq LAB_080fbaac                         @ 080fba9e 05d0
    bl dispatch_game_text_step_handler_us    @ 080fbaa0 fff7f6fe
    b LAB_080fbab0                           @ 080fbaa4 04e0
    .zero  0x2
DWORD_080fbaa8:
    .word  0x080000ae                     @ 080fbaa8 ae000008
LAB_080fbaac:
    bl dispatch_game_text_step_handler_jp    @ 080fbaac fff720fe
LAB_080fbab0:
    pop {r1}                                 @ 080fbab0 02bc
    bx r1                                    @ 080fbab2 0847

@ game_str/starter_deck scene frame handler installation function.
@ Writes 0 to DISPCNT (0x04000000) to disable display, then calls set_active_page_handler(0x080fde9d),
@ registering FUN_080fde9c (game_str step sequence dispatcher) as the main-loop frame handler.
@ Returns r0=0 (state machine continues). Exit: pop {r1}; bx r1 (Sub-case E, r0=0 is real return value).
@ Called by FUN_080fbad0 (game_str scene frame dispatcher) via indirect table as the init case in the step sequence.
@ Constants:
@   DISPCNT = 0x04000000 (GBA display control register)
@   FUN_080fde9c_THUMB_PTR = 0x080fde9d (game_str step dispatcher THUMB fn-ptr)
init_game_text_scene_page_handler:
    push {lr}                                @ 080fbab4 00b5
    movs r0,#0x80    @ 080fbab6 8020
    lsls r0,r0,#0x13    @ 080fbab8 c004
    movs r1,#0x0    @ 080fbaba 0021
    strh r1,[r0,#0x0]                        @ 080fbabc 0180
    ldr r0, DWORD_080fbacc                   @ 080fbabe 0348
    bl set_active_page_handler               @ 080fbac0 f8f71aff
    movs r0,#0x0    @ 080fbac4 0020
    pop {r1}                                 @ 080fbac6 02bc
    bx r1                                    @ 080fbac8 0847
    .zero  0x2
DWORD_080fbacc:
    .word  0x080fde9d                     @ 080fbacc 9dde0f08

@ game_str/starter_deck scene frame-level dispatcher.
@ Reads current frame handler index from gPrng+0x204 bits[13:6] (8 bits),
@ multiplies by 4 to index ROM function pointer table 0x09e5fa48, fetches callback pointer, calls invoke_r0.
@ If callback returns non-zero (frame done): writes (index+1)&0xff back to bits[13:6] (mask 0xffffc03f);
@ also clears [gPrng+0x206] bits[13:6] (mask 0xffffc03f) and [gPrng+0x207] low 6 bits.
@ If frame handler pointer is NULL: returns r0=1 (dispatch chain done); normal frame returns r0=0.
@ Exit: pop {r4,r5}; pop {r1}; bx r1 (Sub-case E, r0 is real return value).
@ Referenced by ROM data table 0x09e5fa48 series; installed by FUN_080f4d90 (game_str scene init) via set_active_page_handler.
@ Constants:
@   FRAME_HANDLER_TABLE = 0x09e5fa48 (game_str frame handler function pointer table)
@   PRNG_DISPATCH_OFFSET = 0x81<<2 = 0x204 (gPrng step field offset)
@   FRAME_INDEX_MASK = 0xffffc03f (clear bits[13:6] mask)
dispatch_game_text_scene_frame_handler:
    push {r4,r5,lr}                          @ 080fbad0 30b5
    ldr r1, DAT_080fbb40                     @ 080fbad2 1b49
    ldr r5, PTR_gPrng_080fbb44               @ 080fbad4 1b4d
    movs r0,#0x81    @ 080fbad6 8120
    lsls r0,r0,#0x2    @ 080fbad8 8000
    adds r4,r5,r0    @ 080fbada 2c18
    ldrh r2,[r4,#0x0]                        @ 080fbadc 2288
    lsls r0,r2,#0x12    @ 080fbade 9004
    lsrs r0,r0,#0x18    @ 080fbae0 000e
    lsls r0,r0,#0x2    @ 080fbae2 8000
    adds r0,r0,r1    @ 080fbae4 4018
    ldr r0,[r0,#0x0]                         @ 080fbae6 0068
    cmp r0,#0x0                              @ 080fbae8 0028
    beq LAB_080fbb58                         @ 080fbaea 35d0
    bl invoke_r0                             @ 080fbaec 12f06cfd
    cmp r0,#0x0                              @ 080fbaf0 0028
    beq LAB_080fbb3a                         @ 080fbaf2 22d0
    ldrh r3,[r4,#0x0]                        @ 080fbaf4 2388
    lsls r1,r3,#0x12    @ 080fbaf6 9904
    lsrs r1,r1,#0x18    @ 080fbaf8 090e
    adds r1,#0x1    @ 080fbafa 0131
    movs r0,#0xff    @ 080fbafc ff20
    ands r1,r0    @ 080fbafe 0140
    lsls r1,r1,#0x6    @ 080fbb00 8901
    ldr r2, DAT_080fbb48                     @ 080fbb02 114a
    adds r0,r2,#0x0    @ 080fbb04 101c
    ands r0,r3    @ 080fbb06 1840
    orrs r0,r1    @ 080fbb08 0843
    strh r0,[r4,#0x0]                        @ 080fbb0a 2080
    ldr r0,[r4,#0x0]                         @ 080fbb0c 2068
    ldr r1, DAT_080fbb4c                     @ 080fbb0e 0f49
    ands r0,r1    @ 080fbb10 0840
    str r0,[r4,#0x0]                         @ 080fbb12 2060
    ldr r1, DAT_080fbb50                     @ 080fbb14 0e49
    adds r0,r5,r1    @ 080fbb16 6818
    ldrh r1,[r0,#0x0]                        @ 080fbb18 0188
    ands r2,r1    @ 080fbb1a 0a40
    strh r2,[r0,#0x0]                        @ 080fbb1c 0280
    ldr r2, DAT_080fbb54                     @ 080fbb1e 0d4a
    adds r1,r5,r2    @ 080fbb20 a918
    movs r0,#0x3f    @ 080fbb22 3f20
    ldrb r2,[r1,#0x0]                        @ 080fbb24 0a78
    ands r0,r2    @ 080fbb26 1040
    strb r0,[r1,#0x0]                        @ 080fbb28 0870
    movs r0,#0x82    @ 080fbb2a 8220
    lsls r0,r0,#0x2    @ 080fbb2c 8000
    adds r1,r5,r0    @ 080fbb2e 2918
    movs r0,#0x40    @ 080fbb30 4020
    rsbs r0,r0,#0    @ 080fbb32 4042
    ldrb r2,[r1,#0x0]                        @ 080fbb34 0a78
    ands r0,r2    @ 080fbb36 1040
    strb r0,[r1,#0x0]                        @ 080fbb38 0870
LAB_080fbb3a:
    movs r0,#0x0    @ 080fbb3a 0020
    b LAB_080fbb5a                           @ 080fbb3c 0de0
    .zero  0x2
DAT_080fbb40:
    .word  0x09e5fa48                     @ 080fbb40 48fae509
PTR_gPrng_080fbb44:
    .word  gPrng                          @ 080fbb44 40000003
DAT_080fbb48:
    .word  0xffffc03f                     @ 080fbb48 3fc0ffff
DAT_080fbb4c:
    .word  0xffc03fff                     @ 080fbb4c ff3fc0ff
DAT_080fbb50:
    .word  0x00000206                     @ 080fbb50 06020000
DAT_080fbb54:
    .word  0x00000207                     @ 080fbb54 07020000
LAB_080fbb58:
    movs r0,#0x1    @ 080fbb58 0120
LAB_080fbb5a:
    pop {r4,r5}                              @ 080fbb5a 30bc
    pop {r1}                                 @ 080fbb5c 02bc
    bx r1                                    @ 080fbb5e 0847

@ Builds a single deck display entry for the starter_deck selection UI.
@ r0=deck_index [0..5]; reads deck pointer and slot count from struct_deck_table (ROM 0x09e5fd54) at deck_index*8.
@ Clears EWRAM 0x02001138 for 0x8c*2=0x118 bytes (zero_fill_by_halfword).
@ Reads charset_id from [0x02006c2c] bits[2:0] and writes to buffer [+0x17].
@ Gets game_str id = deck_index + 0x5e7 (Dragon's Roar=0x5e7 ... Spellcaster's Judgement=0x5ec),
@ resolves to localized deck name via game_str_id_to_row + game_str_pointer_table, strncpy 0x16 bytes to buffer [+0].
@ Iterates deck card entries (up to slot_count cards): calls apply_delta_to_hand_oam_entry (hand OAM update) and writes card_id to EWRAM 0x02001138 card slot array.
@ Finally copy_bytes_by_halfword copies 0x118 bytes from 0x02001138 to 0x02001368 (display target buffer);
@ sets bit1 at [0x02001368 + 0x4088].
@ Exit: pop{r3,r4,r5}; mov r8,r3; mov r9,r4; mov r10,r5; pop{r4,r5,r6,r7}; pop{r0}; bx r0.
@ Constants:
@   STRUCT_DECK_TABLE = 0x09e5fd54 (ROM preset deck pointer/slot count table)
@   DISP_BUF_BASE = 0x02001138 (deck display buffer base)
@   DISP_BUF_SIZE = 0x118 (display buffer size: 0x8c*2 bytes)
@   CHARSET_FIELD_OFFSET = 0x5af4 (from DISP_BUF_BASE to charset field: 0x02006c2c-0x02001138)
@   DECK_NAME_STR_BASE = 0x5e7 (first preset deck name game_str id: Dragon's Roar)
@   DISP_DST_BASE = 0x02001368 (display destination buffer base)
@   DONE_FLAG_OFFSET = 0x4088 (done flag field offset)
build_starter_deck_display_entry:
    push {r4,r5,r6,r7,lr}                    @ 080fbb60 f0b5
    .hword 0x4657    @ 080fbb62 5746
    .hword 0x464e    @ 080fbb64 4e46
    .hword 0x4645    @ 080fbb66 4546
    push {r5,r6,r7}                          @ 080fbb68 e0b4
    sub sp,#0x4                              @ 080fbb6a 81b0
    adds r4,r0,#0x0    @ 080fbb6c 041c
    ldr r0, DAT_080fbc5c                     @ 080fbb6e 3b48
    .hword 0x4681    @ 080fbb70 8146
    ldr r0, PTR_struct_deck_table_080fbc60   @ 080fbb72 3b48
    lsls r1,r4,#0x3    @ 080fbb74 e100
    adds r2,r1,r0    @ 080fbb76 0a18
    ldr r6,[r2,#0x0]                         @ 080fbb78 1668
    adds r0,#0x4    @ 080fbb7a 0430
    adds r1,r1,r0    @ 080fbb7c 0918
    ldr r1,[r1,#0x0]                         @ 080fbb7e 0968
    str r1,[sp,#0x0]                         @ 080fbb80 0091
    movs r1,#0x0    @ 080fbb82 0021
    .hword 0x468a    @ 080fbb84 8a46
    movs r1,#0x8c    @ 080fbb86 8c21
    lsls r1,r1,#0x1    @ 080fbb88 4900
    .hword 0x4648    @ 080fbb8a 4846
    bl zero_fill_by_halfword                 @ 080fbb8c f9f772f9
    ldr r5, DAT_080fbc64                     @ 080fbb90 344d
    add r5,r9                                @ 080fbb92 4d44
    ldrb r2,[r5,#0x0]                        @ 080fbb94 2a78
    lsls r0,r2,#0x1d    @ 080fbb96 5007
    lsrs r0,r0,#0x1d    @ 080fbb98 400f
    .hword 0x4649    @ 080fbb9a 4946
    strb r0,[r1,#0x17]                       @ 080fbb9c c875
    ldr r2, DAT_080fbc68                     @ 080fbb9e 324a
    adds r4,r4,r2    @ 080fbba0 a418
    adds r0,r4,#0x0    @ 080fbba2 201c
    bl game_str_id_to_row                    @ 080fbba4 f9f738f9
    ldr r2, PTR_game_str_pointer_table_080fbc6c @ 080fbba8 304a
    lsls r0,r0,#0x10    @ 080fbbaa 0004
    lsrs r0,r0,#0x10    @ 080fbbac 000c
    lsls r1,r0,#0x1    @ 080fbbae 4100
    adds r1,r1,r0    @ 080fbbb0 0918
    lsls r1,r1,#0x1    @ 080fbbb2 4900
    ldrb r5,[r5,#0x0]                        @ 080fbbb4 2d78
    lsls r0,r5,#0x1d    @ 080fbbb6 6807
    lsrs r0,r0,#0x1d    @ 080fbbb8 400f
    adds r1,r1,r0    @ 080fbbba 0918
    lsls r1,r1,#0x2    @ 080fbbbc 8900
    adds r1,r1,r2    @ 080fbbbe 8918
    ldr r1,[r1,#0x0]                         @ 080fbbc0 0968
    ldr r0, PTR_game_str_ja_080fbc70         @ 080fbbc2 2b48
    adds r1,r1,r0    @ 080fbbc4 0918
    .hword 0x4648    @ 080fbbc6 4846
    movs r2,#0x16    @ 080fbbc8 1622
    bl strncpy                               @ 080fbbca 13f0edfa
    .hword 0x4650    @ 080fbbce 5046
    .hword 0x464c    @ 080fbbd0 4c46
    strb r0,[r4,#0x16]                       @ 080fbbd2 a075
    movs r1,#0x0    @ 080fbbd4 0021
    .hword 0x4688    @ 080fbbd6 8846
    ldr r2,[sp,#0x0]                         @ 080fbbd8 009a
    cmp r10,r2                               @ 080fbbda 9245
    bge LAB_080fbc26                         @ 080fbbdc 23da
    movs r7,#0x1c    @ 080fbbde 1c27
LAB_080fbbe0:
    ldr r0,[r6,#0x0]                         @ 080fbbe0 3068
    lsls r0,r0,#0x10    @ 080fbbe2 0004
    lsrs r0,r0,#0x12    @ 080fbbe4 800c
    bl internal_card_id_to_card_id           @ 080fbbe6 f2f7c1fd
    lsls r0,r0,#0x10    @ 080fbbea 0004
    lsrs r5,r0,#0x10    @ 080fbbec 050c
    ldmia r6!,{r0}                           @ 080fbbee 01ce
    lsls r0,r0,#0x1e    @ 080fbbf0 8007
    lsrs r4,r0,#0x1e    @ 080fbbf2 840f
    adds r0,r5,#0x0    @ 080fbbf4 281c
    adds r1,r4,#0x0    @ 080fbbf6 211c
    bl apply_delta_to_hand_oam_entry         @ 080fbbf8 fdf72cfa
    adds r0,r6,#0x0    @ 080fbbfc 301c
    .hword 0x4642    @ 080fbbfe 4246
    adds r2,#0x1    @ 080fbc00 0132
    cmp r4,#0x0                              @ 080fbc02 002c
    beq LAB_080fbc1c                         @ 080fbc04 0ad0
    adds r1,r4,#0x0    @ 080fbc06 211c
    .hword 0x464c    @ 080fbc08 4c46
    adds r3,r7,r4    @ 080fbc0a 3b19
LAB_080fbc0c:
    strh r5,[r3,#0x0]                        @ 080fbc0c 1d80
    adds r3,#0x2    @ 080fbc0e 0233
    adds r7,#0x2    @ 080fbc10 0237
    movs r4,#0x1    @ 080fbc12 0124
    add r10,r4                               @ 080fbc14 a244
    subs r1,#0x1    @ 080fbc16 0139
    cmp r1,#0x0                              @ 080fbc18 0029
    bne LAB_080fbc0c                         @ 080fbc1a f7d1
LAB_080fbc1c:
    adds r6,r0,#0x0    @ 080fbc1c 061c
    .hword 0x4690    @ 080fbc1e 9046
    ldr r0,[sp,#0x0]                         @ 080fbc20 0098
    cmp r8,r0                                @ 080fbc22 8045
    blt LAB_080fbbe0                         @ 080fbc24 dcdb
LAB_080fbc26:
    movs r0,#0x0    @ 080fbc26 0020
    .hword 0x4652    @ 080fbc28 5246
    .hword 0x4649    @ 080fbc2a 4946
    strb r2,[r1,#0x18]                       @ 080fbc2c 0a76
    strb r0,[r1,#0x19]                       @ 080fbc2e 4876
    strb r0,[r1,#0x1a]                       @ 080fbc30 8876
    ldr r4, DAT_080fbc74                     @ 080fbc32 104c
    movs r2,#0x8c    @ 080fbc34 8c22
    lsls r2,r2,#0x1    @ 080fbc36 5200
    adds r0,r4,#0x0    @ 080fbc38 201c
    bl copy_bytes_by_halfword                @ 080fbc3a f9f733f9
    ldr r0, DAT_080fbc78                     @ 080fbc3e 0e48
    adds r4,r4,r0    @ 080fbc40 2418
    ldr r0,[r4,#0x0]                         @ 080fbc42 2068
    movs r1,#0x2    @ 080fbc44 0221
    orrs r0,r1    @ 080fbc46 0843
    str r0,[r4,#0x0]                         @ 080fbc48 2060
    add sp,#0x4                              @ 080fbc4a 01b0
    pop {r3,r4,r5}                           @ 080fbc4c 38bc
    .hword 0x4698    @ 080fbc4e 9846
    .hword 0x46a1    @ 080fbc50 a146
    .hword 0x46aa    @ 080fbc52 aa46
    pop {r4,r5,r6,r7}                        @ 080fbc54 f0bc
    pop {r0}                                 @ 080fbc56 01bc
    bx r0                                    @ 080fbc58 0047
    .zero  0x2
DAT_080fbc5c:
    .word  0x02001138                     @ 080fbc5c 38110002
PTR_struct_deck_table_080fbc60:
    .word  struct_deck_table              @ 080fbc60 54fde509
DAT_080fbc64:
    .word  0x00005af4                     @ 080fbc64 f45a0000
DAT_080fbc68:
    .word  0x000005e7                     @ 080fbc68 e7050000
PTR_game_str_pointer_table_080fbc6c:
    .word  game_str_pointer_table         @ 080fbc6c 400f0008
PTR_game_str_ja_080fbc70:
    .word  game_str_ja                    @ 080fbc70 109cdb09
DAT_080fbc74:
    .word  0x02001368                     @ 080fbc74 68130002
DAT_080fbc78:
    .word  0x00004088                     @ 080fbc78 88400000

@ Loads background tileset pixels and palette from ROM data block to GBA VRAM.
@ r0 = data block pointer, format: [count u16][palette_data (count*2 bytes)][width u16][height u16][pixel_data (width*height bytes)].
@ Calls copy_bytes_by_halfword(dst=0x06000000, src=pixels_ptr, count=width*height) to write BG char VRAM;
@ then calls copy_bytes_by_halfword(dst=0x05000000, src=palette_ptr, count=count*2) to write BG palette RAM.
@ Exit: pop{r4,r5,r6,r7}; pop{r0}; bx r0 (Pattern B void, r0 overwritten by lr).
@ Indirectly triggered by game_str/starter_deck scene step dispatch chain for scene background tileset initialization.
@ Constants:
@   BG_CHAR_VRAM = 0xc0<<0x13 = 0x06000000 (GBA BG character VRAM base)
@   BG_PALETTE_RAM = 0xa0<<0x13 = 0x05000000 (GBA BG palette RAM base)
load_bg_tileset_and_palette_to_vram:
    push {r4,r5,r6,r7,lr}                    @ 080fbc7c f0b5
    adds r4,r0,#0x4    @ 080fbc7e 041d
    ldrh r0,[r0,#0x0]                        @ 080fbc80 0088
    lsls r5,r0,#0x1    @ 080fbc82 4500
    adds r2,r4,r5    @ 080fbc84 6219
    adds r1,r2,#0x4    @ 080fbc86 111d
    movs r0,#0xc0    @ 080fbc88 c020
    lsls r0,r0,#0x13    @ 080fbc8a c004
    ldrh r6,[r2,#0x2]                        @ 080fbc8c 5688
    ldrh r7,[r2,#0x0]                        @ 080fbc8e 1788
    adds r3,r6,#0x0    @ 080fbc90 331c
    muls r3,r7    @ 080fbc92 7b43
    adds r2,r3,#0x0    @ 080fbc94 1a1c
    bl copy_bytes_by_halfword                @ 080fbc96 f9f705f9
    movs r0,#0xa0    @ 080fbc9a a020
    lsls r0,r0,#0x13    @ 080fbc9c c004
    adds r1,r4,#0x0    @ 080fbc9e 211c
    adds r2,r5,#0x0    @ 080fbca0 2a1c
    bl copy_bytes_by_halfword                @ 080fbca2 f9f7fff8
    pop {r4,r5,r6,r7}                        @ 080fbca6 f0bc
    pop {r0}                                 @ 080fbca8 01bc
    bx r0                                    @ 080fbcaa 0047

@ Renders two cursor OAM entries (left/right indicators) for the starter_deck selection UI.
@ First checks [0x020297e4] bit0: if 0 enters alternate path (4 fixed-position OAM writes); if 1 executes main path.
@ Main path: loops slot_idx=0,1 (2 iterations); each time computes x base = slot_idx*15 + 0x200,
@ reads [0x020297e4] bit1 to decide whether to add 0x40 x offset (when slot_idx != bit1);
@ inner loop 4 times calls write_oam_entry_from_packed_args with same OAM content, each iteration y += 0x20.
@ Alternate path (bit0==0): loops slot_idx=0..3, writes 4 placeholder OAMs at fixed y=0x38+slot_idx*0x20 and x=0x020f0000 base + slot_idx*0x40000.
@ Exit: pop{r4,r5,r6,r7}; pop{r0}; bx r0 (Pattern B void).
@ Constants:
@   CURSOR_STATE_ADDR = 0x020297e4 (starter_deck cursor control state byte address)
@   X_BASE_OFFSCREEN = 0x80<<2 = 0x200 (OAM attr1 x base: offscreen initial position)
@   X_PLAYER_OFFSET = 0x40 (non-active player cursor x offset)
@   Y_STEP = 0x20 (OAM entry y spacing)
@   Y_ALT_BASE = 0x38 (alternate path y start value)
@   Y_OAM_STEP_PACKED = 0x80<<0xb = 0x40000 (packed OAM y+0x20 step high word)
render_starter_deck_cursor_oam_pair:
    push {r4,r5,r6,r7,lr}                    @ 080fbcac f0b5
    ldr r1, DWORD_080fbd0c                   @ 080fbcae 1749
    movs r0,#0x1    @ 080fbcb0 0120
    ldrb r1,[r1,#0x0]                        @ 080fbcb2 0978
    ands r0,r1    @ 080fbcb4 0840
    cmp r0,#0x0                              @ 080fbcb6 0028
    beq LAB_080fbd10                         @ 080fbcb8 2ad0
    movs r1,#0x0    @ 080fbcba 0021
LAB_080fbcbc:
    lsls r0,r1,#0x4    @ 080fbcbc 0801
    subs r3,r0,r1    @ 080fbcbe 431a
    movs r2,#0x80    @ 080fbcc0 8022
    lsls r2,r2,#0x2    @ 080fbcc2 9200
    adds r0,r3,r2    @ 080fbcc4 9818
    lsls r0,r0,#0x10    @ 080fbcc6 0004
    lsrs r2,r0,#0x10    @ 080fbcc8 020c
    ldr r0, DWORD_080fbd0c                   @ 080fbcca 1048
    ldr r0,[r0,#0x0]                         @ 080fbccc 0068
    lsls r0,r0,#0x1e    @ 080fbcce 8007
    lsrs r0,r0,#0x1f    @ 080fbcd0 c00f
    cmp r1,r0                                @ 080fbcd2 8142
    beq LAB_080fbcde                         @ 080fbcd4 03d0
    adds r0,r2,#0x0    @ 080fbcd6 101c
    adds r0,#0x40    @ 080fbcd8 4030
    lsls r0,r0,#0x10    @ 080fbcda 0004
    lsrs r2,r0,#0x10    @ 080fbcdc 020c
LAB_080fbcde:
    adds r7,r1,#0x1    @ 080fbcde 4f1c
    lsls r5,r2,#0x10    @ 080fbce0 1504
    lsls r4,r3,#0x3    @ 080fbce2 dc00
    movs r6,#0x3    @ 080fbce4 0326
LAB_080fbce6:
    movs r0,#0x80    @ 080fbce6 8020
    lsls r0,r0,#0x10    @ 080fbce8 0004
    orrs r0,r4    @ 080fbcea 2043
    lsrs r2,r5,#0x10    @ 080fbcec 2a0c
    movs r1,#0x81    @ 080fbcee 8121
    lsls r1,r1,#0x7    @ 080fbcf0 c901
    bl write_oam_entry_from_packed_args      @ 080fbcf2 faf73bfa
    movs r0,#0x80    @ 080fbcf6 8020
    lsls r0,r0,#0xb    @ 080fbcf8 c002
    adds r5,r5,r0    @ 080fbcfa 2d18
    adds r4,#0x20    @ 080fbcfc 2034
    subs r6,#0x1    @ 080fbcfe 013e
    cmp r6,#0x0                              @ 080fbd00 002e
    bge LAB_080fbce6                         @ 080fbd02 f0da
    adds r1,r7,#0x0    @ 080fbd04 391c
    cmp r1,#0x1                              @ 080fbd06 0129
    ble LAB_080fbcbc                         @ 080fbd08 d8dd
    b LAB_080fbd32                           @ 080fbd0a 12e0
DWORD_080fbd0c:
    .word  0x020297e4                     @ 080fbd0c e4970202
LAB_080fbd10:
    movs r4,#0x0    @ 080fbd10 0024
    movs r5,#0x38    @ 080fbd12 3825
LAB_080fbd14:
    movs r0,#0x80    @ 080fbd14 8020
    lsls r0,r0,#0x10    @ 080fbd16 0004
    orrs r0,r5    @ 080fbd18 2843
    lsls r2,r4,#0x12    @ 080fbd1a a204
    ldr r1, DWORD_080fbd38                   @ 080fbd1c 0649
    adds r2,r2,r1    @ 080fbd1e 5218
    lsrs r2,r2,#0x10    @ 080fbd20 120c
    movs r1,#0x81    @ 080fbd22 8121
    lsls r1,r1,#0x7    @ 080fbd24 c901
    bl write_oam_entry_from_packed_args      @ 080fbd26 faf721fa
    adds r5,#0x20    @ 080fbd2a 2035
    adds r4,#0x1    @ 080fbd2c 0134
    cmp r4,#0x3                              @ 080fbd2e 032c
    ble LAB_080fbd14                         @ 080fbd30 f0dd
LAB_080fbd32:
    pop {r4,r5,r6,r7}                        @ 080fbd32 f0bc
    pop {r0}                                 @ 080fbd34 01bc
    bx r0                                    @ 080fbd36 0047
DWORD_080fbd38:
    .word  0x020f0000                     @ 080fbd38 00000f02

@ Writes one cursor OAM entry at the current cursor position in the starter_deck 5x3 selection grid.
@ Reads 1 byte from [0x02000000+0x6e57] = [0x02006e57], extracts bits[6:3] to get 4-bit grid position index [0..14].
@ Computes: mod 5 -> col [0..4]; div 5 -> row [0..2].
@ x = col*40 + 0x1c; y encoded to attr0 high word with 0x90<<0xf base.
@ Calls write_oam_entry_from_packed_args(packed_attr, r1=0x80, r2=DWORD_080fbd94=0x1804).
@ Exit: pop{r4,r5}; pop{r0}; bx r0 (Pattern B void).
@ Constants:
@   CURSOR_STATE_BYTE = 0x02006e57 (starter_deck grid cursor state byte; 0x02000000+0x6e57)
@   X_START_OFFSET = 0x1c (x coordinate start offset = 28 px)
@   X_COL_STEP = 40 (column width = col*5*8)
@   Y_ATTR0_BASE = 0x90<<0xf = 0x480000 (OAM attr0 base y offset packed value)
@   OAM_CURSOR_ATTRS = 0x1804 (tile_idx=4, palette=1 packed cursor OAM attributes)
render_deck_cursor_grid_oam:
    push {r4,r5,lr}                          @ 080fbd3c 30b5
    ldr r0, DWORD_080fbd8c                   @ 080fbd3e 1348
    ldr r1, DWORD_080fbd90                   @ 080fbd40 1349
    adds r0,r0,r1    @ 080fbd42 4018
    ldrb r0,[r0,#0x0]                        @ 080fbd44 0078
    lsls r5,r0,#0x19    @ 080fbd46 4506
    lsrs r0,r5,#0x1c    @ 080fbd48 280f
    movs r1,#0x5    @ 080fbd4a 0521
    bl __umodsi3                             @ 080fbd4c 12f082fd
    adds r4,r0,#0x0    @ 080fbd50 041c
    lsls r4,r4,#0x10    @ 080fbd52 2404
    lsrs r4,r4,#0x10    @ 080fbd54 240c
    lsrs r5,r5,#0x1c    @ 080fbd56 2d0f
    adds r0,r5,#0x0    @ 080fbd58 281c
    movs r1,#0x5    @ 080fbd5a 0521
    bl __udivsi3                             @ 080fbd5c 12f03efd
    adds r2,r0,#0x0    @ 080fbd60 021c
    lsls r2,r2,#0x10    @ 080fbd62 1204
    lsrs r2,r2,#0x10    @ 080fbd64 120c
    lsls r0,r4,#0x2    @ 080fbd66 a000
    adds r0,r0,r4    @ 080fbd68 0019
    lsls r0,r0,#0x3    @ 080fbd6a c000
    lsls r1,r2,#0x2    @ 080fbd6c 9100
    adds r1,r1,r2    @ 080fbd6e 8918
    adds r0,#0x1c    @ 080fbd70 1c30
    lsls r1,r1,#0x13    @ 080fbd72 c904
    movs r2,#0x90    @ 080fbd74 9022
    lsls r2,r2,#0xf    @ 080fbd76 d203
    adds r1,r1,r2    @ 080fbd78 8918
    orrs r0,r1    @ 080fbd7a 0843
    ldr r2, DWORD_080fbd94                   @ 080fbd7c 054a
    movs r1,#0x80    @ 080fbd7e 8021
    bl write_oam_entry_from_packed_args      @ 080fbd80 faf7f4f9
    pop {r4,r5}                              @ 080fbd84 30bc
    pop {r0}                                 @ 080fbd86 01bc
    bx r0                                    @ 080fbd88 0047
    .zero  0x2
DWORD_080fbd8c:
    .word  0x02000000                     @ 080fbd8c 00000002
DWORD_080fbd90:
    .word  0x00006e57                     @ 080fbd90 576e0000
DWORD_080fbd94:
    .word  0x00001804                     @ 080fbd94 04180000

@ Renders the full set of OAM entries for the starter_deck info panel (7+6 entries).
@ r0 = visible_flag: if non-zero, first writes 1 card icon OAM entry at y=0x60/x=0x1c via write_oam_entry_with_tile_inc
@ (tile_idx=0x4c=76, 0x4c tiles total; x base determined by [0x020297e4] bits[4:2]*32).
@ Then loop1 (r5=0..5, 7 iterations including r5=-1 path): computes x=r5*0x20+0x1c (panel row x), y per loop body,
@ each call to write_oam_entry_with_tile_inc writes 1 row OAM.
@ loop2 (r5=0..5, 6 iterations): fixed attr 0x88<<0xf=0x440000 + tile offset,
@ plus [0x020297e4] bits[4:2]<<6 (tile_base by selected deck) plus 0xe2<<7=0x7100 offset,
@ each write_oam_entry_from_packed_args writes 1 supplemental OAM entry.
@ Exit: pop{r4,r5}; pop{r0}; bx r0 (Pattern B void).
@ Constants:
@   PANEL_STATE_ADDR = 0x020297e4 (starter_deck panel state control byte address)
@   ICON_Y = 0x60 (card icon OAM y = 96 px)
@   ICON_TILE_COUNT = 0x4c (card icon tile count = 76)
@   PANEL_ATTR0_BASE = 0x88<<0xf = 0x440000 (loop2 OAM attr0 type field)
@   PANEL_TILE_BASE_OFFSET = 0xe2<<7 = 0x7100 (loop2 tile base offset)
render_starter_deck_info_panel_oam:
    push {r4,r5,lr}                          @ 080fbd98 30b5
    cmp r0,#0x0                              @ 080fbd9a 0028
    beq LAB_080fbdb4                         @ 080fbd9c 0ad0
    ldr r0, DWORD_080fbe24                   @ 080fbd9e 2148
    ldr r0,[r0,#0x0]                         @ 080fbda0 0068
    lsls r0,r0,#0x1b    @ 080fbda2 c006
    lsrs r0,r0,#0x1d    @ 080fbda4 400f
    lsls r0,r0,#0x5    @ 080fbda6 4001
    ldr r1, DWORD_080fbe28                   @ 080fbda8 1f49
    orrs r0,r1    @ 080fbdaa 0843
    movs r1,#0x80    @ 080fbdac 8021
    movs r2,#0x4c    @ 080fbdae 4c22
    bl write_oam_entry_with_tile_inc         @ 080fbdb0 faf74efb
LAB_080fbdb4:
    movs r5,#0x0    @ 080fbdb4 0025
LAB_080fbdb6:
    lsls r0,r5,#0x5    @ 080fbdb6 6801
    adds r1,r0,#0x0    @ 080fbdb8 011c
    adds r1,#0x1c    @ 080fbdba 1c31
    adds r4,r5,#0x1    @ 080fbdbc 6c1c
    adds r0,r4,#0x0    @ 080fbdbe 201c
    cmp r4,#0x0                              @ 080fbdc0 002c
    bge LAB_080fbdc6                         @ 080fbdc2 00da
    adds r0,r5,#0x4    @ 080fbdc4 281d
LAB_080fbdc6:
    asrs r2,r0,#0x2    @ 080fbdc6 8210
    lsls r0,r2,#0x2    @ 080fbdc8 9000
    subs r0,r4,r0    @ 080fbdca 201a
    lsls r3,r0,#0x2    @ 080fbdcc 8300
    movs r0,#0xc0    @ 080fbdce c020
    lsls r0,r0,#0xf    @ 080fbdd0 c003
    orrs r1,r0    @ 080fbdd2 0143
    lsls r2,r2,#0x6    @ 080fbdd4 9201
    adds r2,r3,r2    @ 080fbdd6 9a18
    lsls r2,r2,#0x10    @ 080fbdd8 1204
    lsrs r2,r2,#0x10    @ 080fbdda 120c
    adds r0,r1,#0x0    @ 080fbddc 081c
    movs r1,#0x80    @ 080fbdde 8021
    bl write_oam_entry_with_tile_inc         @ 080fbde0 faf736fb
    adds r5,r4,#0x0    @ 080fbde4 251c
    cmp r5,#0x5                              @ 080fbde6 052d
    ble LAB_080fbdb6                         @ 080fbde8 e5dd
    movs r5,#0x0    @ 080fbdea 0025
    movs r4,#0x18    @ 080fbdec 1824
LAB_080fbdee:
    movs r0,#0x88    @ 080fbdee 8820
    lsls r0,r0,#0xf    @ 080fbdf0 c003
    orrs r0,r4    @ 080fbdf2 2043
    lsls r2,r5,#0x2    @ 080fbdf4 aa00
    ldr r1, DWORD_080fbe24                   @ 080fbdf6 0b49
    ldr r1,[r1,#0x0]                         @ 080fbdf8 0968
    lsls r1,r1,#0x1b    @ 080fbdfa c906
    lsrs r1,r1,#0x1d    @ 080fbdfc 490f
    lsls r1,r1,#0x6    @ 080fbdfe 8901
    adds r2,r2,r1    @ 080fbe00 5218
    movs r1,#0xe2    @ 080fbe02 e221
    lsls r1,r1,#0x7    @ 080fbe04 c901
    adds r2,r2,r1    @ 080fbe06 5218
    lsls r2,r2,#0x10    @ 080fbe08 1204
    lsrs r2,r2,#0x10    @ 080fbe0a 120c
    movs r1,#0x81    @ 080fbe0c 8121
    lsls r1,r1,#0x7    @ 080fbe0e c901
    bl write_oam_entry_from_packed_args      @ 080fbe10 faf7acf9
    adds r4,#0x20    @ 080fbe14 2034
    adds r5,#0x1    @ 080fbe16 0135
    cmp r5,#0x5                              @ 080fbe18 052d
    ble LAB_080fbdee                         @ 080fbe1a e8dd
    pop {r4,r5}                              @ 080fbe1c 30bc
    pop {r0}                                 @ 080fbe1e 01bc
    bx r0                                    @ 080fbe20 0047
    .zero  0x2
DWORD_080fbe24:
    .word  0x020297e4                     @ 080fbe24 e4970202
DWORD_080fbe28:
    .word  0x0060001c                     @ 080fbe28 1c006000

@ Puzzle scene initialization function. Writes [gPrng+0x174]=1 (marks scene active), clears [0x020297e4] bits0/1, calls verify_puzzle_ewram_integrity to verify EWRAM integrity (result written to [0x020297e4] bit0; if verification fails sets bit1 as error flag), then sequentially calls reset_affine_bg_matrix_and_scroll, store_ewram_ctx_ptr_and_clear_mode_flags(0x02029eb0), reset_display_and_obj_vram(0x02039eb0), reset_all_bg_scroll_regs_and_shadows, apply_blend_fadeout_flat, finally writes BG2CNT=1. Called by FUN_080fdd3c (tags: [puzzle_scene, page_handler]; role: puzzle scene page handler frame driver, routes to this function after verify_puzzle_ewram_integrity succeeds).
@ 
@ Constants:
@ GPRNG_STEP_FLAG=0x174 (gPrng step activation flag field, :=1)
@ PUZZLE_FLAGS_ADDR=0x020297e4 (puzzle EWRAM flags byte)
@ PUZZLE_EWRAM_OK_BIT=0x1 (bit0: verify success flag)
@ PUZZLE_EWRAM_ERR_BIT=0x2 (bit1: verify failure error flag)
@ PACK_CTX_A=0x02029eb0 (pack A/puzzle EWRAM context base address)
@ PACK_CTX_B=0x02039eb0 (pack B EWRAM context base address)
@ BG2CNT=0x0400000c (GBA BG2 control register, :=1)
init_puzzle_scene:
    push {r4,r5,lr}                          @ 080fbe2c 30b5
    ldr r0, PTR_gPrng_080fbe8c               @ 080fbe2e 1748
    movs r1,#0xba    @ 080fbe30 ba21
    lsls r1,r1,#0x1    @ 080fbe32 4900
    adds r0,r0,r1    @ 080fbe34 4018
    movs r5,#0x1    @ 080fbe36 0125
    strh r5,[r0,#0x0]                        @ 080fbe38 0580
    ldr r4, DAT_080fbe90                     @ 080fbe3a 154c
    movs r0,#0x3    @ 080fbe3c 0320
    rsbs r0,r0,#0    @ 080fbe3e 4042
    ldrb r2,[r4,#0x0]                        @ 080fbe40 2278
    ands r0,r2    @ 080fbe42 1040
    strb r0,[r4,#0x0]                        @ 080fbe44 2070
    bl verify_puzzle_ewram_integrity         @ 080fbe46 fdf7a7fe
    movs r1,#0x1    @ 080fbe4a 0121
    ands r0,r1    @ 080fbe4c 0840
    movs r1,#0x2    @ 080fbe4e 0221
    rsbs r1,r1,#0    @ 080fbe50 4942
    ldrb r2,[r4,#0x0]                        @ 080fbe52 2278
    ands r1,r2    @ 080fbe54 1140
    orrs r1,r0    @ 080fbe56 0143
    strb r1,[r4,#0x0]                        @ 080fbe58 2170
    adds r0,r1,#0x0    @ 080fbe5a 081c
    ands r0,r5    @ 080fbe5c 2840
    cmp r0,#0x0                              @ 080fbe5e 0028
    bne LAB_080fbe68                         @ 080fbe60 02d1
    movs r0,#0x2    @ 080fbe62 0220
    orrs r1,r0    @ 080fbe64 0143
    strb r1,[r4,#0x0]                        @ 080fbe66 2170
LAB_080fbe68:
    bl reset_affine_bg_matrix_and_scroll     @ 080fbe68 f1f7f8ff
    ldr r0, DAT_080fbe94                     @ 080fbe6c 0948
    bl store_ewram_ctx_ptr_and_clear_mode_flags @ 080fbe6e f8f717fa
    ldr r0, DAT_080fbe98                     @ 080fbe72 0948
    bl reset_display_and_obj_vram            @ 080fbe74 fbf7fefb
    bl reset_all_bg_scroll_regs_and_shadows  @ 080fbe78 f9f706fe
    bl apply_blend_fadeout_flat              @ 080fbe7c f9f7a8fc
    ldr r0, PTR_BG2CNT_080fbe9c              @ 080fbe80 0648
    strh r5,[r0,#0x0]                        @ 080fbe82 0580
    pop {r4,r5}                              @ 080fbe84 30bc
    pop {r0}                                 @ 080fbe86 01bc
    bx r0                                    @ 080fbe88 0047
    .zero  0x2
PTR_gPrng_080fbe8c:
    .word  gPrng                          @ 080fbe8c 40000003
DAT_080fbe90:
    .word  0x020297e4                     @ 080fbe90 e4970202
DAT_080fbe94:
    .word  0x02029eb0                     @ 080fbe94 b09e0202
DAT_080fbe98:
    .word  0x02039eb0                     @ 080fbe98 b09e0302
PTR_BG2CNT_080fbe9c:
    .word  BG2CNT                         @ 080fbe9c 0c000004

@ init_pack_vram_minimal
@ Pack scene lightweight VRAM/hardware init. Clears pack state flag, turns off display (DISPCNT=0), configures BG0CNT/BG1CNT; calls reset_all_bg_scroll_regs_and_shadows and upload_pack_vram_and_palette; clears three VRAM blocks (BG tile/OBJ tile/BG screen); finally load_bg_tiles_palette_and_tilemap_4bpp loads pack tiles. Compared to init_pack_scene_vram_full (0x080fbf18), omits font rendering and BG2/BG3 configuration.
@ Constants:
@   DISPCNT = 0x04000000
@   BG0CNT = 0x04000008
@   BG1CNT_VAL = 0x0105 (screen_base=4, char_base=1)
init_pack_vram_minimal:
    push {r4,lr}                             @ 080fbea0 10b5
    ldr r0, PTR_gPrng_080fbf00               @ 080fbea2 1748
    movs r1,#0xba    @ 080fbea4 ba21
    lsls r1,r1,#0x1    @ 080fbea6 4900
    adds r0,r0,r1    @ 080fbea8 4018
    movs r1,#0x0    @ 080fbeaa 0021
    strh r1,[r0,#0x0]                        @ 080fbeac 0180
    movs r0,#0x80    @ 080fbeae 8020
    lsls r0,r0,#0x13    @ 080fbeb0 c004
    strh r1,[r0,#0x0]                        @ 080fbeb2 0180
    ldr r1, PTR_BG0CNT_080fbf04              @ 080fbeb4 1349
    movs r0,#0x4    @ 080fbeb6 0420
    strh r0,[r1,#0x0]                        @ 080fbeb8 0880
    adds r1,#0x2    @ 080fbeba 0231
    ldr r2, DAT_080fbf08                     @ 080fbebc 124a
    adds r0,r2,#0x0    @ 080fbebe 101c
    strh r0,[r1,#0x0]                        @ 080fbec0 0880
    bl reset_all_bg_scroll_regs_and_shadows  @ 080fbec2 f9f7e1fd
    bl upload_pack_vram_and_palette          @ 080fbec6 f9f7e7fd
    ldr r0, DAT_080fbf0c                     @ 080fbeca 1048
    movs r4,#0x80    @ 080fbecc 8024
    lsls r4,r4,#0x8    @ 080fbece 2402
    adds r1,r4,#0x0    @ 080fbed0 211c
    bl zero_fill_by_halfword                 @ 080fbed2 f8f7cfff
    movs r0,#0xc0    @ 080fbed6 c020
    lsls r0,r0,#0x13    @ 080fbed8 c004
    movs r1,#0x80    @ 080fbeda 8021
    lsls r1,r1,#0x6    @ 080fbedc 8901
    bl zero_fill_by_halfword                 @ 080fbede f8f7c9ff
    ldr r0, DAT_080fbf10                     @ 080fbee2 0b48
    adds r1,r4,#0x0    @ 080fbee4 211c
    bl zero_fill_by_halfword                 @ 080fbee6 f8f7c5ff
    movs r0,#0x80    @ 080fbeea 8020
    lsls r0,r0,#0x3    @ 080fbeec c000
    ldr r3, DAT_080fbf14                     @ 080fbeee 094b
    movs r1,#0x10    @ 080fbef0 1021
    movs r2,#0x2    @ 080fbef2 0222
    bl load_bg_tiles_palette_and_tilemap_4bpp @ 080fbef4 f2f78cf8
    pop {r4}                                 @ 080fbef8 10bc
    pop {r0}                                 @ 080fbefa 01bc
    bx r0                                    @ 080fbefc 0047
    .zero  0x2
PTR_gPrng_080fbf00:
    .word  gPrng                          @ 080fbf00 40000003
PTR_BG0CNT_080fbf04:
    .word  BG0CNT                         @ 080fbf04 08000004
DAT_080fbf08:
    .word  0x00000105                     @ 080fbf08 05010000
DAT_080fbf0c:
    .word  0x06004000                     @ 080fbf0c 00400006
DAT_080fbf10:
    .word  0x06010000                     @ 080fbf10 00000106
DAT_080fbf14:
    .word  0x09e1270c                     @ 080fbf14 0c27e109

@ init_pack_scene_vram_full
@ Pack scene full VRAM/hardware/font init. Initializes EWRAM ctx A/B (store_ewram_ctx_ptr_and_clear_mode_flags + reset_display_and_obj_vram); configures DISPCNT=0 and BG0-3 CNT registers; sets pack state active; reset_all_bg_scroll_regs_and_shadows + upload_pack_vram_and_palette; clears three VRAM blocks + copies BG screen map + palette; load_bg_tiles_palette_and_tilemap_4bpp; selects ROM font data by charset (5-way branch), renders two title text lines and commit_line_buffer_to_sprite_vram; icon tile init double loop (20 rows x 5 cols). indeg>=8, called by multiple pack scene entry points.
@ Constants:
@   BG0CNT_VAL = 0x4, BG1CNT_VAL = 0x105, BG2CNT_VAL = 0x206, BG3CNT_VAL = 0x307
@   PACK_STATE_ACTIVE = 0x21 (gPrng+0x174)
@   CHARSET_FONT_0 = 0x09dbefe0 (charset 0 font data)
@   CHARSET_FONT_1 = 0x09dbefe0+0x3aa50 (charset 1 offset)
@   CHARSET_FONT_2 = 0x09dd564e, CHARSET_FONT_3 = 0x09de1976
@   CHARSET_FONT_4 = 0x09dede3e, CHARSET_FONT_5 = 0x09dc9f24
init_pack_scene_vram_full:
    push {r4,r5,r6,r7,lr}                    @ 080fbf18 f0b5
    .hword 0x4657    @ 080fbf1a 5746
    .hword 0x464e    @ 080fbf1c 4e46
    .hword 0x4645    @ 080fbf1e 4546
    push {r5,r6,r7}                          @ 080fbf20 e0b4
    sub sp,#0xc                              @ 080fbf22 83b0
    ldr r0, DAT_080fc00c                     @ 080fbf24 3948
    bl store_ewram_ctx_ptr_and_clear_mode_flags @ 080fbf26 f8f7bbf9
    ldr r0, DAT_080fc010                     @ 080fbf2a 3948
    bl reset_display_and_obj_vram            @ 080fbf2c fbf7a2fb
    movs r1,#0x80    @ 080fbf30 8021
    lsls r1,r1,#0x13    @ 080fbf32 c904
    movs r0,#0x0    @ 080fbf34 0020
    strh r0,[r1,#0x0]                        @ 080fbf36 0880
    adds r1,#0x8    @ 080fbf38 0831
    movs r0,#0x4    @ 080fbf3a 0420
    strh r0,[r1,#0x0]                        @ 080fbf3c 0880
    adds r1,#0x2    @ 080fbf3e 0231
    ldr r2, DAT_080fc014                     @ 080fbf40 344a
    adds r0,r2,#0x0    @ 080fbf42 101c
    strh r0,[r1,#0x0]                        @ 080fbf44 0880
    adds r1,#0x2    @ 080fbf46 0231
    ldr r3, DAT_080fc018                     @ 080fbf48 334b
    adds r0,r3,#0x0    @ 080fbf4a 181c
    strh r0,[r1,#0x0]                        @ 080fbf4c 0880
    ldr r0, PTR_gPrng_080fc01c               @ 080fbf4e 3348
    movs r1,#0xba    @ 080fbf50 ba21
    lsls r1,r1,#0x1    @ 080fbf52 4900
    adds r0,r0,r1    @ 080fbf54 4018
    movs r1,#0x21    @ 080fbf56 2121
    strh r1,[r0,#0x0]                        @ 080fbf58 0180
    bl reset_all_bg_scroll_regs_and_shadows  @ 080fbf5a f9f795fd
    bl upload_pack_vram_and_palette          @ 080fbf5e f9f79bfd
    ldr r0, DAT_080fc020                     @ 080fbf62 2f48
    movs r4,#0x80    @ 080fbf64 8024
    lsls r4,r4,#0x8    @ 080fbf66 2402
    adds r1,r4,#0x0    @ 080fbf68 211c
    bl zero_fill_by_halfword                 @ 080fbf6a f8f783ff
    movs r0,#0xc0    @ 080fbf6e c020
    lsls r0,r0,#0x13    @ 080fbf70 c004
    movs r1,#0x80    @ 080fbf72 8021
    lsls r1,r1,#0x6    @ 080fbf74 8901
    bl zero_fill_by_halfword                 @ 080fbf76 f8f77dff
    ldr r0, DAT_080fc024                     @ 080fbf7a 2a48
    adds r1,r4,#0x0    @ 080fbf7c 211c
    bl zero_fill_by_halfword                 @ 080fbf7e f8f779ff
    ldr r0, DAT_080fc028                     @ 080fbf82 2948
    ldr r1, DAT_080fc02c                     @ 080fbf84 2949
    movs r2,#0x3    @ 080fbf86 0322
    movs r3,#0x3    @ 080fbf88 0323
    bl tile_2d_row_copy                      @ 080fbf8a fbf7a3fa
    ldr r0, DAT_080fc030                     @ 080fbf8e 2848
    ldr r1, DAT_080fc034                     @ 080fbf90 2849
    movs r2,#0x20    @ 080fbf92 2022
    bl copy_bytes_by_halfword                @ 080fbf94 f8f786ff
    movs r0,#0x80    @ 080fbf98 8020
    lsls r0,r0,#0x4    @ 080fbf9a 0001
    ldr r3, DAT_080fc038                     @ 080fbf9c 264b
    movs r1,#0x10    @ 080fbf9e 1021
    movs r2,#0x2    @ 080fbfa0 0222
    bl load_bg_tiles_palette_and_tilemap_4bpp @ 080fbfa2 f2f735f8
    movs r0,#0x1e    @ 080fbfa6 1e20
    movs r1,#0x14    @ 080fbfa8 1421
    bl setup_line_buf_pos_and_font           @ 080fbfaa f4f703fe
    ldr r2, DAT_080fc03c                     @ 080fbfae 234a
    ldr r0, DAT_080fc040                     @ 080fbfb0 2348
    ldr r3, DAT_080fc044                     @ 080fbfb2 244b
    adds r0,r0,r3    @ 080fbfb4 c018
    movs r4,#0x7    @ 080fbfb6 0724
    ldrb r0,[r0,#0x0]                        @ 080fbfb8 0078
    ands r4,r0    @ 080fbfba 0440
    rsbs r1,r4,#0    @ 080fbfbc 6142
    lsrs r1,r1,#0x1f    @ 080fbfbe c90f
    movs r0,#0x2    @ 080fbfc0 0220
    rsbs r0,r0,#0    @ 080fbfc2 4042
    ldrb r3,[r2,#0x8]                        @ 080fbfc4 137a
    ands r0,r3    @ 080fbfc6 1840
    orrs r0,r1    @ 080fbfc8 0843
    movs r1,#0x2    @ 080fbfca 0221
    orrs r0,r1    @ 080fbfcc 0843
    strb r0,[r2,#0x8]                        @ 080fbfce 1072
    ldr r3, PTR_font_jp_base_table_080fc048  @ 080fbfd0 1d4b
    lsls r1,r0,#0x1e    @ 080fbfd2 8107
    lsrs r1,r1,#0x1f    @ 080fbfd4 c90f
    lsls r1,r1,#0x2    @ 080fbfd6 8900
    lsls r0,r0,#0x1f    @ 080fbfd8 c007
    lsrs r0,r0,#0x1f    @ 080fbfda c00f
    lsls r0,r0,#0x3    @ 080fbfdc c000
    adds r1,r1,r0    @ 080fbfde 0918
    adds r1,r1,r3    @ 080fbfe0 c918
    ldr r0,[r1,#0x0]                         @ 080fbfe2 0868
    str r0,[r2,#0x4]                         @ 080fbfe4 5060
    movs r0,#0x41    @ 080fbfe6 4120
    rsbs r0,r0,#0    @ 080fbfe8 4042
    ldrb r1,[r2,#0x15]                       @ 080fbfea 517d
    ands r0,r1    @ 080fbfec 0840
    strb r0,[r2,#0x15]                       @ 080fbfee 5075
    cmp r4,#0x1                              @ 080fbff0 012c
    beq LAB_080fc06c                         @ 080fbff2 3bd0
    cmp r4,#0x2                              @ 080fbff4 022c
    beq LAB_080fc064                         @ 080fbff6 35d0
    cmp r4,#0x3                              @ 080fbff8 032c
    beq LAB_080fc05c                         @ 080fbffa 2fd0
    cmp r4,#0x4                              @ 080fbffc 042c
    beq LAB_080fc054                         @ 080fbffe 29d0
    ldr r0, DAT_080fc04c                     @ 080fc000 1248
    cmp r4,#0x5                              @ 080fc002 052c
    bne LAB_080fc06e                         @ 080fc004 33d1
    ldr r2, DAT_080fc050                     @ 080fc006 124a
    adds r0,r0,r2    @ 080fc008 8018
    b LAB_080fc06e                           @ 080fc00a 30e0
DAT_080fc00c:
    .word  0x02029eb0                     @ 080fc00c b09e0202
DAT_080fc010:
    .word  0x02039eb0                     @ 080fc010 b09e0302
DAT_080fc014:
    .word  0x00000105                     @ 080fc014 05010000
DAT_080fc018:
    .word  0x00000206                     @ 080fc018 06020000
PTR_gPrng_080fc01c:
    .word  gPrng                          @ 080fc01c 40000003
DAT_080fc020:
    .word  0x06004000                     @ 080fc020 00400006
DAT_080fc024:
    .word  0x06010000                     @ 080fc024 00000106
DAT_080fc028:
    .word  0x06010080                     @ 080fc028 80000106
DAT_080fc02c:
    .word  0x09e18cf4                     @ 080fc02c f48ce109
DAT_080fc030:
    .word  0x05000220                     @ 080fc030 20020005
DAT_080fc034:
    .word  0x09e18cd4                     @ 080fc034 d48ce109
DAT_080fc038:
    .word  0x09e13f9c                     @ 080fc038 9c3fe109
DAT_080fc03c:
    .word  0x02006ed0                     @ 080fc03c d06e0002
DAT_080fc040:
    .word  0x02000000                     @ 080fc040 00000002
DAT_080fc044:
    .word  0x00006c2c                     @ 080fc044 2c6c0000
PTR_font_jp_base_table_080fc048:
    .word  font_jp_base_table             @ 080fc048 54f8e509
DAT_080fc04c:
    .word  0x09dbefe0                     @ 080fc04c e0efdb09
DAT_080fc050:
    .word  0x0003aa50                     @ 080fc050 50aa0300
LAB_080fc054:
    ldr r0, DAT_080fc058                     @ 080fc054 0048
    b LAB_080fc06e                           @ 080fc056 0ae0
DAT_080fc058:
    .word  0x09dede3e                     @ 080fc058 3edede09
LAB_080fc05c:
    ldr r0, DAT_080fc060                     @ 080fc05c 0048
    b LAB_080fc06e                           @ 080fc05e 06e0
DAT_080fc060:
    .word  0x09de1976                     @ 080fc060 7619de09
LAB_080fc064:
    ldr r0, DAT_080fc068                     @ 080fc064 0048
    b LAB_080fc06e                           @ 080fc066 02e0
DAT_080fc068:
    .word  0x09dd564e                     @ 080fc068 4e56dd09
LAB_080fc06c:
    ldr r0, DAT_080fc0a4                     @ 080fc06c 0d48
LAB_080fc06e:
    bl count_bytes_until_null                @ 080fc06e f9f737fa
    lsls r1,r0,#0x1    @ 080fc072 4100
    adds r1,r1,r0    @ 080fc074 0918
    movs r0,#0x79    @ 080fc076 7920
    subs r2,r0,r1    @ 080fc078 421a
    ldr r0, DAT_080fc0a8                     @ 080fc07a 0b48
    ldr r3, DAT_080fc0ac                     @ 080fc07c 0b4b
    adds r0,r0,r3    @ 080fc07e c018
    movs r1,#0x7    @ 080fc080 0721
    ldrb r0,[r0,#0x0]                        @ 080fc082 0078
    ands r1,r0    @ 080fc084 0140
    cmp r1,#0x1                              @ 080fc086 0129
    beq LAB_080fc0d0                         @ 080fc088 22d0
    cmp r1,#0x2                              @ 080fc08a 0229
    beq LAB_080fc0c8                         @ 080fc08c 1cd0
    cmp r1,#0x3                              @ 080fc08e 0329
    beq LAB_080fc0c0                         @ 080fc090 16d0
    cmp r1,#0x4                              @ 080fc092 0429
    beq LAB_080fc0b8                         @ 080fc094 10d0
    ldr r3, DAT_080fc0b0                     @ 080fc096 064b
    cmp r1,#0x5                              @ 080fc098 0529
    bne LAB_080fc0d2                         @ 080fc09a 1ad1
    ldr r0, DAT_080fc0b4                     @ 080fc09c 0548
    adds r3,r3,r0    @ 080fc09e 1b18
    b LAB_080fc0d2                           @ 080fc0a0 17e0
    .zero  0x2
DAT_080fc0a4:
    .word  0x09dc9f24                     @ 080fc0a4 249fdc09
DAT_080fc0a8:
    .word  0x02000000                     @ 080fc0a8 00000002
DAT_080fc0ac:
    .word  0x00006c2c                     @ 080fc0ac 2c6c0000
DAT_080fc0b0:
    .word  0x09dbefe0                     @ 080fc0b0 e0efdb09
DAT_080fc0b4:
    .word  0x0003aa50                     @ 080fc0b4 50aa0300
LAB_080fc0b8:
    ldr r3, DAT_080fc0bc                     @ 080fc0b8 004b
    b LAB_080fc0d2                           @ 080fc0ba 0ae0
DAT_080fc0bc:
    .word  0x09dede3e                     @ 080fc0bc 3edede09
LAB_080fc0c0:
    ldr r3, DAT_080fc0c4                     @ 080fc0c0 004b
    b LAB_080fc0d2                           @ 080fc0c2 06e0
DAT_080fc0c4:
    .word  0x09de1976                     @ 080fc0c4 7619de09
LAB_080fc0c8:
    ldr r3, DAT_080fc0cc                     @ 080fc0c8 004b
    b LAB_080fc0d2                           @ 080fc0ca 02e0
DAT_080fc0cc:
    .word  0x09dd564e                     @ 080fc0cc 4e56dd09
LAB_080fc0d0:
    ldr r3, DAT_080fc104                     @ 080fc0d0 0c4b
LAB_080fc0d2:
    adds r0,r2,#0x0    @ 080fc0d2 101c
    movs r1,#0x14    @ 080fc0d4 1421
    movs r2,#0x2    @ 080fc0d6 0222
    bl text_render_wrapper                   @ 080fc0d8 f6f7d0fc
    ldr r0, DAT_080fc108                     @ 080fc0dc 0a48
    ldr r1, DAT_080fc10c                     @ 080fc0de 0b49
    adds r0,r0,r1    @ 080fc0e0 4018
    movs r1,#0x7    @ 080fc0e2 0721
    ldrb r0,[r0,#0x0]                        @ 080fc0e4 0078
    ands r1,r0    @ 080fc0e6 0140
    cmp r1,#0x1                              @ 080fc0e8 0129
    beq LAB_080fc130                         @ 080fc0ea 21d0
    cmp r1,#0x2                              @ 080fc0ec 0229
    beq LAB_080fc128                         @ 080fc0ee 1bd0
    cmp r1,#0x3                              @ 080fc0f0 0329
    beq LAB_080fc120                         @ 080fc0f2 15d0
    cmp r1,#0x4                              @ 080fc0f4 0429
    beq LAB_080fc118                         @ 080fc0f6 0fd0
    ldr r0, DAT_080fc110                     @ 080fc0f8 0548
    cmp r1,#0x5                              @ 080fc0fa 0529
    bne LAB_080fc132                         @ 080fc0fc 19d1
    ldr r2, DAT_080fc114                     @ 080fc0fe 054a
    adds r0,r0,r2    @ 080fc100 8018
    b LAB_080fc132                           @ 080fc102 16e0
DAT_080fc104:
    .word  0x09dc9f24                     @ 080fc104 249fdc09
DAT_080fc108:
    .word  0x02000000                     @ 080fc108 00000002
DAT_080fc10c:
    .word  0x00006c2c                     @ 080fc10c 2c6c0000
DAT_080fc110:
    .word  0x09dbefe0                     @ 080fc110 e0efdb09
DAT_080fc114:
    .word  0x0003aa50                     @ 080fc114 50aa0300
LAB_080fc118:
    ldr r0, DAT_080fc11c                     @ 080fc118 0048
    b LAB_080fc132                           @ 080fc11a 0ae0
DAT_080fc11c:
    .word  0x09dede3e                     @ 080fc11c 3edede09
LAB_080fc120:
    ldr r0, DAT_080fc124                     @ 080fc120 0048
    b LAB_080fc132                           @ 080fc122 06e0
DAT_080fc124:
    .word  0x09de1976                     @ 080fc124 7619de09
LAB_080fc128:
    ldr r0, DAT_080fc12c                     @ 080fc128 0048
    b LAB_080fc132                           @ 080fc12a 02e0
DAT_080fc12c:
    .word  0x09dd564e                     @ 080fc12c 4e56dd09
LAB_080fc130:
    ldr r0, DAT_080fc168                     @ 080fc130 0d48
LAB_080fc132:
    bl count_bytes_until_null                @ 080fc132 f9f7d5f9
    lsls r1,r0,#0x1    @ 080fc136 4100
    adds r1,r1,r0    @ 080fc138 0918
    movs r0,#0x78    @ 080fc13a 7820
    subs r2,r0,r1    @ 080fc13c 421a
    ldr r0, DAT_080fc16c                     @ 080fc13e 0b48
    ldr r3, DAT_080fc170                     @ 080fc140 0b4b
    adds r0,r0,r3    @ 080fc142 c018
    movs r1,#0x7    @ 080fc144 0721
    ldrb r0,[r0,#0x0]                        @ 080fc146 0078
    ands r1,r0    @ 080fc148 0140
    cmp r1,#0x1                              @ 080fc14a 0129
    beq LAB_080fc194                         @ 080fc14c 22d0
    cmp r1,#0x2                              @ 080fc14e 0229
    beq LAB_080fc18c                         @ 080fc150 1cd0
    cmp r1,#0x3                              @ 080fc152 0329
    beq LAB_080fc184                         @ 080fc154 16d0
    cmp r1,#0x4                              @ 080fc156 0429
    beq LAB_080fc17c                         @ 080fc158 10d0
    ldr r3, DAT_080fc174                     @ 080fc15a 064b
    cmp r1,#0x5                              @ 080fc15c 0529
    bne LAB_080fc196                         @ 080fc15e 1ad1
    ldr r0, DAT_080fc178                     @ 080fc160 0548
    adds r3,r3,r0    @ 080fc162 1b18
    b LAB_080fc196                           @ 080fc164 17e0
    .zero  0x2
DAT_080fc168:
    .word  0x09dc9f24                     @ 080fc168 249fdc09
DAT_080fc16c:
    .word  0x02000000                     @ 080fc16c 00000002
DAT_080fc170:
    .word  0x00006c2c                     @ 080fc170 2c6c0000
DAT_080fc174:
    .word  0x09dbefe0                     @ 080fc174 e0efdb09
DAT_080fc178:
    .word  0x0003aa50                     @ 080fc178 50aa0300
LAB_080fc17c:
    ldr r3, DAT_080fc180                     @ 080fc17c 004b
    b LAB_080fc196                           @ 080fc17e 0ae0
DAT_080fc180:
    .word  0x09dede3e                     @ 080fc180 3edede09
LAB_080fc184:
    ldr r3, DAT_080fc188                     @ 080fc184 004b
    b LAB_080fc196                           @ 080fc186 06e0
DAT_080fc188:
    .word  0x09de1976                     @ 080fc188 7619de09
LAB_080fc18c:
    ldr r3, DAT_080fc190                     @ 080fc18c 004b
    b LAB_080fc196                           @ 080fc18e 02e0
DAT_080fc190:
    .word  0x09dd564e                     @ 080fc190 4e56dd09
LAB_080fc194:
    ldr r3, DAT_080fc2c4                     @ 080fc194 4b4b
LAB_080fc196:
    adds r0,r2,#0x0    @ 080fc196 101c
    movs r1,#0x13    @ 080fc198 1321
    movs r2,#0x7    @ 080fc19a 0722
    bl text_render_wrapper                   @ 080fc19c f6f76efc
    ldr r0, DAT_080fc2c8                     @ 080fc1a0 4948
    movs r1,#0x0    @ 080fc1a2 0021
    bl commit_line_buffer_to_sprite_vram     @ 080fc1a4 f6f752fe
    movs r5,#0x10    @ 080fc1a8 1025
    movs r1,#0x0    @ 080fc1aa 0021
    movs r6,#0xc0    @ 080fc1ac c026
    lsls r6,r6,#0x13    @ 080fc1ae f604
LAB_080fc1b0:
    lsls r0,r1,#0x10    @ 080fc1b0 0804
    lsrs r0,r0,#0xa    @ 080fc1b2 800a
    adds r2,r0,r6    @ 080fc1b4 8219
    adds r4,r1,#0x1    @ 080fc1b6 4c1c
    movs r3,#0x1d    @ 080fc1b8 1d23
LAB_080fc1ba:
    adds r1,r5,#0x0    @ 080fc1ba 291c
    adds r0,r1,#0x1    @ 080fc1bc 481c
    lsls r0,r0,#0x10    @ 080fc1be 0004
    lsrs r5,r0,#0x10    @ 080fc1c0 050c
    strh r1,[r2,#0x0]                        @ 080fc1c2 1180
    adds r2,#0x2    @ 080fc1c4 0232
    subs r3,#0x1    @ 080fc1c6 013b
    cmp r3,#0x0                              @ 080fc1c8 002b
    bge LAB_080fc1ba                         @ 080fc1ca f6da
    adds r1,r4,#0x0    @ 080fc1cc 211c
    cmp r1,#0x13                             @ 080fc1ce 1329
    ble LAB_080fc1b0                         @ 080fc1d0 eedd
    movs r0,#0x0    @ 080fc1d2 0020
LAB_080fc1d4:
    movs r1,#0x0    @ 080fc1d4 0021
    str r1,[sp,#0x0]                         @ 080fc1d6 0091
    lsls r2,r0,#0x2    @ 080fc1d8 8200
    adds r3,r0,#0x1    @ 080fc1da 431c
    str r3,[sp,#0x4]                         @ 080fc1dc 0193
    adds r1,r2,r0    @ 080fc1de 1118
    .hword 0x468a    @ 080fc1e0 8a46
    adds r1,#0x9    @ 080fc1e2 0931
    lsls r1,r1,#0x5    @ 080fc1e4 4901
    adds r0,#0x2    @ 080fc1e6 0230
    adds r6,r2,r0    @ 080fc1e8 1618
    adds r1,#0x4    @ 080fc1ea 0431
    .hword 0x4689    @ 080fc1ec 8946
    .hword 0x4652    @ 080fc1ee 5246
    lsls r0,r2,#0x3    @ 080fc1f0 d000
    add r0,r10                               @ 080fc1f2 5044
    lsls r3,r0,#0x5    @ 080fc1f4 4301
    .hword 0x4680    @ 080fc1f6 8046
    lsls r0,r6,#0x5    @ 080fc1f8 7001
    movs r1,#0xa0    @ 080fc1fa a021
    lsls r1,r1,#0x13    @ 080fc1fc c904
    adds r7,r0,r1    @ 080fc1fe 4718
LAB_080fc200:
    ldr r1,[sp,#0x0]                         @ 080fc200 0099
    add r1,r10                               @ 080fc202 5144
    movs r4,#0x9a    @ 080fc204 9a24
    lsls r4,r4,#0x2    @ 080fc206 a400
    add r4,r8                                @ 080fc208 4444
    lsls r4,r4,#0x10    @ 080fc20a 2404
    lsrs r4,r4,#0x10    @ 080fc20c 240c
    .hword 0x464a    @ 080fc20e 4a46
    lsls r5,r2,#0x10    @ 080fc210 1504
    lsrs r5,r5,#0x10    @ 080fc212 2d0c
    lsls r1,r1,#0x5    @ 080fc214 4901
    ldr r0, PTR_icon_palettes_base_080fc2cc  @ 080fc216 2d48
    adds r1,r1,r0    @ 080fc218 0918
    adds r0,r7,#0x0    @ 080fc21a 381c
    movs r2,#0x20    @ 080fc21c 2022
    str r3,[sp,#0x8]                         @ 080fc21e 0293
    bl copy_bytes_by_halfword                @ 080fc220 f8f740fe
    lsls r0,r4,#0x5    @ 080fc224 6001
    ldr r1, DAT_080fc2d0                     @ 080fc226 2a49
    adds r0,r0,r1    @ 080fc228 4018
    ldr r1, PTR_icon_tiles_base_080fc2d4     @ 080fc22a 2a49
    ldr r3,[sp,#0x8]                         @ 080fc22c 029b
    adds r1,r3,r1    @ 080fc22e 5918
    movs r2,#0x90    @ 080fc230 9022
    lsls r2,r2,#0x1    @ 080fc232 5200
    bl copy_bytes_by_halfword                @ 080fc234 f8f736fe
    lsls r5,r5,#0x1    @ 080fc238 6d00
    ldr r2, DAT_080fc2d8                     @ 080fc23a 274a
    adds r1,r5,r2    @ 080fc23c a918
    lsls r0,r6,#0xc    @ 080fc23e 3003
    adds r4,r4,r0    @ 080fc240 2418
    strh r4,[r1,#0x0]                        @ 080fc242 0c80
    ldr r0, PTR_DAT_080fc2dc                 @ 080fc244 2548
    adds r1,r5,r0    @ 080fc246 2918
    adds r0,r4,#0x1    @ 080fc248 601c
    strh r0,[r1,#0x0]                        @ 080fc24a 0880
    adds r2,#0x4    @ 080fc24c 0432
    adds r1,r5,r2    @ 080fc24e a918
    adds r0,r4,#0x2    @ 080fc250 a01c
    strh r0,[r1,#0x0]                        @ 080fc252 0880
    ldr r0, PTR_DAT_080fc2e0                 @ 080fc254 2248
    adds r1,r5,r0    @ 080fc256 2918
    adds r0,r4,#0x3    @ 080fc258 e01c
    strh r0,[r1,#0x0]                        @ 080fc25a 0880
    adds r2,#0x3e    @ 080fc25c 3e32
    adds r1,r5,r2    @ 080fc25e a918
    adds r0,r4,#0x4    @ 080fc260 201d
    strh r0,[r1,#0x0]                        @ 080fc262 0880
    ldr r0, PTR_DAT_080fc2e4                 @ 080fc264 1f48
    adds r1,r5,r0    @ 080fc266 2918
    adds r0,r4,#0x5    @ 080fc268 601d
    strh r0,[r1,#0x0]                        @ 080fc26a 0880
    adds r2,#0x3e    @ 080fc26c 3e32
    adds r1,r5,r2    @ 080fc26e a918
    adds r0,r4,#0x6    @ 080fc270 a01d
    strh r0,[r1,#0x0]                        @ 080fc272 0880
    ldr r0, PTR_DAT_080fc2e8                 @ 080fc274 1c48
    adds r1,r5,r0    @ 080fc276 2918
    adds r0,r4,#0x7    @ 080fc278 e01d
    strh r0,[r1,#0x0]                        @ 080fc27a 0880
    ldr r1, PTR_DAT_080fc2ec                 @ 080fc27c 1b49
    adds r5,r5,r1    @ 080fc27e 6d18
    adds r4,#0x8    @ 080fc280 0834
    strh r4,[r5,#0x0]                        @ 080fc282 2c80
    adds r7,#0x20    @ 080fc284 2037
    adds r6,#0x1    @ 080fc286 0136
    movs r2,#0x5    @ 080fc288 0522
    add r9,r2                                @ 080fc28a 9144
    ldr r3,[sp,#0x8]                         @ 080fc28c 029b
    movs r0,#0x90    @ 080fc28e 9020
    lsls r0,r0,#0x1    @ 080fc290 4000
    adds r3,r3,r0    @ 080fc292 1b18
    movs r1,#0x9    @ 080fc294 0921
    add r8,r1                                @ 080fc296 8844
    ldr r2,[sp,#0x0]                         @ 080fc298 009a
    adds r2,#0x1    @ 080fc29a 0132
    str r2,[sp,#0x0]                         @ 080fc29c 0092
    cmp r2,#0x4                              @ 080fc29e 042a
    ble LAB_080fc200                         @ 080fc2a0 aedd
    ldr r0,[sp,#0x4]                         @ 080fc2a2 0198
    cmp r0,#0x1                              @ 080fc2a4 0128
    ble LAB_080fc1d4                         @ 080fc2a6 95dd
    ldr r0, PTR_gPrng_080fc2f0               @ 080fc2a8 1148
    movs r3,#0xf1    @ 080fc2aa f123
    lsls r3,r3,#0x1    @ 080fc2ac 5b00
    adds r1,r0,r3    @ 080fc2ae c118
    movs r0,#0x4    @ 080fc2b0 0420
    strh r0,[r1,#0x0]                        @ 080fc2b2 0880
    add sp,#0xc                              @ 080fc2b4 03b0
    pop {r3,r4,r5}                           @ 080fc2b6 38bc
    .hword 0x4698    @ 080fc2b8 9846
    .hword 0x46a1    @ 080fc2ba a146
    .hword 0x46aa    @ 080fc2bc aa46
    pop {r4,r5,r6,r7}                        @ 080fc2be f0bc
    pop {r0}                                 @ 080fc2c0 01bc
    bx r0                                    @ 080fc2c2 0047
DAT_080fc2c4:
    .word  0x09dc9f24                     @ 080fc2c4 249fdc09
DAT_080fc2c8:
    .word  0x06004200                     @ 080fc2c8 00420006
PTR_icon_palettes_base_080fc2cc:
    .word  icon_palettes_base             @ 080fc2cc 90628909
DAT_080fc2d0:
    .word  0x06004000                     @ 080fc2d0 00400006
PTR_icon_tiles_base_080fc2d4:
    .word  icon_tiles_base                @ 080fc2d4 30cf8809
DAT_080fc2d8:
    .word  0x06000800                     @ 080fc2d8 00080006
PTR_DAT_080fc2dc:
    .word  0x06000802                     @ 080fc2dc 02080006
PTR_DAT_080fc2e0:
    .word  0x06000840                     @ 080fc2e0 40080006
PTR_DAT_080fc2e4:
    .word  0x06000844                     @ 080fc2e4 44080006
PTR_DAT_080fc2e8:
    .word  0x06000882                     @ 080fc2e8 82080006
PTR_DAT_080fc2ec:
    .word  0x06000884                     @ 080fc2ec 84080006
PTR_gPrng_080fc2f0:
    .word  gPrng                          @ 080fc2f0 40000003

@ Pack scene initialization state machine main dispatcher. Reads step state code from gPrng+0x204 bits[13:6],
@ subtracts offset 0xa to get table index [0..0x5a] (91 slots); if out of range jumps to exit_pack_init_with_failure.
@ If in range, uses index*4 to index ROM function pointer table 0x080fc32c, tail-calls via .hword 0x4687 (mov pc,r0).
@ Most indices (5..9 and 24..35 and 37..91) point to exit_pack_init_with_failure (default/empty step).
@ Valid steps: indices 0/1/2/3/4/10/11/12/13/14/15/16/17/18/19/20/21/22/23/36 contain real case logic.
@ Exit: pop {r1}; bx r1 (Sub-case E, r0 determined by tail-called function).
@ Installed as frame handler by FUN_080fdd3c via set_active_page_handler(0x080fc2f5).
@ Constants:
@   STEP_FN_TABLE = 0x080fc32c (pack init step function pointer table, 0x5b entries)
@   PRNG_DISPATCH_OFFSET = 0x81<<2 = 0x204 (gPrng step field offset)
@   STATE_TABLE_OFFSET = 0xa (step state code to table index offset: index = state - 0xa)
@   STATE_INDEX_MAX = 0x5a (valid table index upper bound: 0..0x5a = 91 slots)
dispatch_pack_init_state_machine:
    push {r4,r5,r6,r7,lr}                    @ 080fc2f4 f0b5
    .hword 0x4657    @ 080fc2f6 5746
    .hword 0x464e    @ 080fc2f8 4e46
    .hword 0x4645    @ 080fc2fa 4546
    push {r5,r6,r7}                          @ 080fc2fc e0b4
    sub sp,#0x4                              @ 080fc2fe 81b0
    ldr r1, PTR_gPrng_080fc324               @ 080fc300 0849
    movs r2,#0x81    @ 080fc302 8122
    lsls r2,r2,#0x2    @ 080fc304 9200
    adds r0,r1,r2    @ 080fc306 8818
    ldrh r0,[r0,#0x0]                        @ 080fc308 0088
    lsls r0,r0,#0x12    @ 080fc30a 8004
    lsrs r0,r0,#0x18    @ 080fc30c 000e
    subs r0,#0xa    @ 080fc30e 0a38
    adds r5,r1,#0x0    @ 080fc310 0d1c
    cmp r0,#0x5a                             @ 080fc312 5a28
    bls LAB_080fc31a                         @ 080fc314 01d9
    bl exit_pack_init_with_failure           @ 080fc316 00f0e0ff
LAB_080fc31a:
    lsls r0,r0,#0x2    @ 080fc31a 8000
    ldr r1, DAT_080fc328                     @ 080fc31c 0249
    adds r0,r0,r1    @ 080fc31e 4018
    ldr r0,[r0,#0x0]                         @ 080fc320 0068
    .hword 0x4687    @ 080fc322 8746
PTR_gPrng_080fc324:
    .word  gPrng                          @ 080fc324 40000003
DAT_080fc328:
    .word  0x080fc32c                     @ 080fc328 2cc30f08
PTR_DAT_080fc32c:
    .word  0x080fc498                     @ 080fc32c 98c40f08
    .word  0x080fc4bc                     @ 080fc330 bcc40f08
    .word  0x080fc7c0                     @ 080fc334 c0c70f08
    .word  0x080fc7f0                     @ 080fc338 f0c70f08
    .word  0x080fc83c                     @ 080fc33c 3cc80f08
    .word  0x080fd2da                     @ 080fc340 dad20f08
    .word  0x080fd2da                     @ 080fc344 dad20f08
    .word  0x080fd2da                     @ 080fc348 dad20f08
    .word  0x080fd2da                     @ 080fc34c dad20f08
    .word  0x080fd2da                     @ 080fc350 dad20f08
    .word  0x080fc854                     @ 080fc354 54c80f08
    .word  0x080fc87c                     @ 080fc358 7cc80f08
    .word  0x080fcad0                     @ 080fc35c d0ca0f08
    .word  0x080fcafc                     @ 080fc360 fcca0f08
    .word  0x080fcb34                     @ 080fc364 34cb0f08
    .word  0x080fcb58                     @ 080fc368 58cb0f08
    .word  0x080fcbe4                     @ 080fc36c e4cb0f08
    .word  0x080fcbf8                     @ 080fc370 f8cb0f08
    .word  0x080fcc28                     @ 080fc374 28cc0f08
    .word  0x080fcd44                     @ 080fc378 44cd0f08
    .word  0x080fcdbc                     @ 080fc37c bccd0f08
    .word  0x080fd0f4                     @ 080fc380 f4d00f08
    .word  0x080fd124                     @ 080fc384 24d10f08
    .word  0x080fd1ec                     @ 080fc388 ecd10f08
    .word  0x080fd2da                     @ 080fc38c dad20f08
    .word  0x080fd2da                     @ 080fc390 dad20f08
    .word  0x080fd2da                     @ 080fc394 dad20f08
    .word  0x080fd2da                     @ 080fc398 dad20f08
    .word  0x080fd2da                     @ 080fc39c dad20f08
    .word  0x080fd2da                     @ 080fc3a0 dad20f08
    .word  0x080fd2da                     @ 080fc3a4 dad20f08
    .word  0x080fd2da                     @ 080fc3a8 dad20f08
    .word  0x080fd2da                     @ 080fc3ac dad20f08
    .word  0x080fd2da                     @ 080fc3b0 dad20f08
    .word  0x080fd2da                     @ 080fc3b4 dad20f08
    .word  0x080fd2da                     @ 080fc3b8 dad20f08
    .word  0x080fd2da                     @ 080fc3bc dad20f08
    .word  0x080fd2da                     @ 080fc3c0 dad20f08
    .word  0x080fd2da                     @ 080fc3c4 dad20f08
    .word  0x080fd2da                     @ 080fc3c8 dad20f08
    .word  0x080fd2da                     @ 080fc3cc dad20f08
    .word  0x080fd2da                     @ 080fc3d0 dad20f08
    .word  0x080fd2da                     @ 080fc3d4 dad20f08
    .word  0x080fd2da                     @ 080fc3d8 dad20f08
    .word  0x080fd2da                     @ 080fc3dc dad20f08
    .word  0x080fd2da                     @ 080fc3e0 dad20f08
    .word  0x080fd2da                     @ 080fc3e4 dad20f08
    .word  0x080fd2da                     @ 080fc3e8 dad20f08
    .word  0x080fd2da                     @ 080fc3ec dad20f08
    .word  0x080fd2da                     @ 080fc3f0 dad20f08
    .word  0x080fd2da                     @ 080fc3f4 dad20f08
    .word  0x080fd2da                     @ 080fc3f8 dad20f08
    .word  0x080fd2da                     @ 080fc3fc dad20f08
    .word  0x080fd2da                     @ 080fc400 dad20f08
    .word  0x080fd2da                     @ 080fc404 dad20f08
    .word  0x080fd2da                     @ 080fc408 dad20f08
    .word  0x080fd2da                     @ 080fc40c dad20f08
    .word  0x080fd2da                     @ 080fc410 dad20f08
    .word  0x080fd2da                     @ 080fc414 dad20f08
    .word  0x080fd2da                     @ 080fc418 dad20f08
    .word  0x080fd2da                     @ 080fc41c dad20f08
    .word  0x080fd2da                     @ 080fc420 dad20f08
    .word  0x080fd2da                     @ 080fc424 dad20f08
    .word  0x080fd2da                     @ 080fc428 dad20f08
    .word  0x080fd2da                     @ 080fc42c dad20f08
    .word  0x080fd2da                     @ 080fc430 dad20f08
    .word  0x080fd2da                     @ 080fc434 dad20f08
    .word  0x080fd2da                     @ 080fc438 dad20f08
    .word  0x080fd2da                     @ 080fc43c dad20f08
    .word  0x080fd2da                     @ 080fc440 dad20f08
    .word  0x080fd2da                     @ 080fc444 dad20f08
    .word  0x080fd2da                     @ 080fc448 dad20f08
    .word  0x080fd2da                     @ 080fc44c dad20f08
    .word  0x080fd2da                     @ 080fc450 dad20f08
    .word  0x080fd2da                     @ 080fc454 dad20f08
    .word  0x080fd2da                     @ 080fc458 dad20f08
    .word  0x080fd2da                     @ 080fc45c dad20f08
    .word  0x080fd2da                     @ 080fc460 dad20f08
    .word  0x080fd2da                     @ 080fc464 dad20f08
    .word  0x080fd2da                     @ 080fc468 dad20f08
    .word  0x080fd2da                     @ 080fc46c dad20f08
    .word  0x080fd2da                     @ 080fc470 dad20f08
    .word  0x080fd2da                     @ 080fc474 dad20f08
    .word  0x080fd2da                     @ 080fc478 dad20f08
    .word  0x080fd2da                     @ 080fc47c dad20f08
    .word  0x080fd2da                     @ 080fc480 dad20f08
    .word  0x080fd2da                     @ 080fc484 dad20f08
    .word  0x080fd2da                     @ 080fc488 dad20f08
    .word  0x080fd2da                     @ 080fc48c dad20f08
    .word  0x080fd2da                     @ 080fc490 dad20f08
    .word  0x080fd242                     @ 080fc494 42d20f08
DAT_080fc498:
    ROM_INCBIN 0xfc498, 0xe42

@ exit_pack_init_with_failure
@ Inline epilogue exit fragment of FUN_080fc2f4 (pack init state machine, tags: [prng]). Sets r0=0 (failure/default return value), restores FUN_080fc2f4 call frame (add sp,#4; pop {r3,r4,r5}; mov r8,r3; mov r9,r4; mov r10,r5; pop {r4,r5,r6,r7}; pop {r1}; bx r1). Called directly via bl from FUN_080fc2f4 when gPrng pack_state is out of range (cmp 0x5a bls skips bl), and also serves as dispatch table default case (indices 5/6/7 all point to this address). No independent register inputs; all effects come from parent frame (FUN_080fc2f4) stack layout.
exit_pack_init_with_failure:
    movs r0,#0x0    @ 080fd2da 0020
    add sp,#0x4                              @ 080fd2dc 01b0
    pop {r3,r4,r5}                           @ 080fd2de 38bc
    .hword 0x4698    @ 080fd2e0 9846
    .hword 0x46a1    @ 080fd2e2 a146
    .hword 0x46aa    @ 080fd2e4 aa46
    pop {r4,r5,r6,r7}                        @ 080fd2e6 f0bc
    pop {r1}                                 @ 080fd2e8 02bc
    bx r1                                    @ 080fd2ea 0847
    .byte  0x0d, 0x7e, 0x0e, 0x08

@ GL scene hardware initialization function. Calls bios_cpu_set to zero 0x02029eb0 (EWRAM GL context, control word 0x050000e7), calls gl_clear_vram_palram_scroll to clear VRAM/palette/scroll, writes DISPCNT=0x40 (force blank), BG0CNT=0x1e01, BG1CNT=0x1f02, BG3CNT=0x9b0b (configures each BG layer), calls gl_set_brightness(-0x10, 0x3f) to set initial brightness, gl_state_init to initialize GL state, reset_ig2d_load_counters to reset IG2D load counters, verify_puzzle_ewram_integrity to verify EWRAM integrity, invalidate_active_channel_id to invalidate audio channel ID. Returns 1. indeg=0.
@ 
@ Constants:
@ GL_CTX_EWRAM=0x02029eb0 (GL scene EWRAM context base address)
@ BIOS_CPUSET_CTRL=0x050000e7 (bios_cpu_set control word: word-fill, len=0xe7)
@ DISPCNT=0x04000000 (GBA display control register, :=0x40)
@ BG0CNT=0x04000008 (BG0 control register, :=0x1e01)
@ BG1CNT=0x0400000a (BG1 control register, :=0x1f02)
@ BG3CNT=0x0400000e (BG3 control register, :=0x9b0b)
@ GL_BRIGHTNESS_START=-0x10 (initial brightness offset, fade-in start point)
@ GL_BRIGHTNESS_MAX=0x3f (maximum brightness parameter)
init_gl_scene_hardware:
    push {r4,lr}                             @ 080fd2f0 10b5
    sub sp,#0x4                              @ 080fd2f2 81b0
    ldr r4, DAT_080fd384                     @ 080fd2f4 234c
    movs r0,#0x0    @ 080fd2f6 0020
    str r0,[sp,#0x0]                         @ 080fd2f8 0090
    ldr r2, DAT_080fd388                     @ 080fd2fa 234a
    .hword 0x4668    @ 080fd2fc 6846
    adds r1,r4,#0x0    @ 080fd2fe 211c
    bl bios_cpu_set                          @ 080fd300 11f07af8
    bl gl_clear_vram_palram_scroll           @ 080fd304 17f798f9
    movs r1,#0x80    @ 080fd308 8021
    lsls r1,r1,#0x13    @ 080fd30a c904
    movs r0,#0x40    @ 080fd30c 4020
    strh r0,[r1,#0x0]                        @ 080fd30e 0880
    adds r1,#0x8    @ 080fd310 0831
    movs r0,#0xe8    @ 080fd312 e820
    lsls r0,r0,#0x5    @ 080fd314 4001
    strh r0,[r1,#0x0]                        @ 080fd316 0880
    adds r1,#0x2    @ 080fd318 0231
    ldr r0, DAT_080fd38c                     @ 080fd31a 1c48
    strh r0,[r1,#0x0]                        @ 080fd31c 0880
    adds r1,#0x2    @ 080fd31e 0231
    ldr r0, DAT_080fd390                     @ 080fd320 1b48
    strh r0,[r1,#0x0]                        @ 080fd322 0880
    adds r1,#0x2    @ 080fd324 0231
    ldr r0, DAT_080fd394                     @ 080fd326 1b48
    strh r0,[r1,#0x0]                        @ 080fd328 0880
    movs r1,#0x10    @ 080fd32a 1021
    rsbs r1,r1,#0    @ 080fd32c 4942
    movs r0,#0x3f    @ 080fd32e 3f20
    bl gl_set_brightness                     @ 080fd330 17f7e4f9
    bl gl_state_init                         @ 080fd334 17f700ff
    bl reset_ig2d_load_counters              @ 080fd338 18f7b8f9
    bl verify_puzzle_ewram_integrity         @ 080fd33c fcf72cfc
    movs r1,#0xe4    @ 080fd340 e421
    lsls r1,r1,#0x2    @ 080fd342 8900
    adds r4,r4,r1    @ 080fd344 6418
    movs r1,#0x1    @ 080fd346 0121
    ands r0,r1    @ 080fd348 0840
    lsls r0,r0,#0x1    @ 080fd34a 4000
    movs r1,#0x3    @ 080fd34c 0321
    rsbs r1,r1,#0    @ 080fd34e 4942
    ldrb r2,[r4,#0x0]                        @ 080fd350 2278
    ands r1,r2    @ 080fd352 1140
    orrs r1,r0    @ 080fd354 0143
    strb r1,[r4,#0x0]                        @ 080fd356 2170
    lsls r0,r1,#0x1e    @ 080fd358 8807
    cmp r0,#0x0                              @ 080fd35a 0028
    bge LAB_080fd364                         @ 080fd35c 02da
    movs r0,#0x4    @ 080fd35e 0420
    orrs r1,r0    @ 080fd360 0143
    strb r1,[r4,#0x0]                        @ 080fd362 2170
LAB_080fd364:
    ldr r1, PTR_gPrng_080fd398               @ 080fd364 0c49
    ldr r0, DAT_080fd39c                     @ 080fd366 0d48
    adds r1,r1,r0    @ 080fd368 0918
    movs r0,#0x2    @ 080fd36a 0220
    rsbs r0,r0,#0    @ 080fd36c 4042
    ldrb r2,[r1,#0x0]                        @ 080fd36e 0a78
    ands r0,r2    @ 080fd370 1040
    strb r0,[r1,#0x0]                        @ 080fd372 0870
    bl invalidate_active_channel_id          @ 080fd374 fcf7d6fb
    movs r0,#0x1    @ 080fd378 0120
    add sp,#0x4                              @ 080fd37a 01b0
    pop {r4}                                 @ 080fd37c 10bc
    pop {r1}                                 @ 080fd37e 02bc
    bx r1                                    @ 080fd380 0847
    .zero  0x2
DAT_080fd384:
    .word  0x02029eb0                     @ 080fd384 b09e0202
DAT_080fd388:
    .word  0x050000e7                     @ 080fd388 e7000005
DAT_080fd38c:
    .word  0x00001e01                     @ 080fd38c 011e0000
DAT_080fd390:
    .word  0x00001f02                     @ 080fd390 021f0000
DAT_080fd394:
    .word  0x00009b0b                     @ 080fd394 0b9b0000
PTR_gPrng_080fd398:
    .word  gPrng                          @ 080fd398 40000003
DAT_080fd39c:
    .word  0x0000023a                     @ 080fd39c 3a020000

@ apply_title_ex_gfx_resource
@ Applies a GFX resource descriptor set for the title_ex scene. Reads TITLE_EX_CTX+0x388 resource_ptr; memcpys two 8-byte ROM descriptors (TITLE_EX_RES_A/B) to stack; zero_struct_36bytes clears work struct; fills OAM fields (tile_group/tile_base_idx/palette/priority) from parameters; sets visible flag based on tile_shape being 0; finally apply_gfx_resource_list writes the result. Called by 0x080fd49c ([scene_title_ex]) with slot_index=0/1/2/3 etc.
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   TITLE_EX_RES_A = 0x09e50692 (GFX resource descriptor A)
@   TITLE_EX_RES_B = 0x09e5069a (GFX resource descriptor B)
@   OAM_PRIORITY_BIT = 0x40
@   OAM_TILE_IDX_MASK = 0xffffc07f
apply_title_ex_gfx_resource:
    push {r4,r5,r6,r7,lr}                    @ 080fd3a0 f0b5
    .hword 0x4657    @ 080fd3a2 5746
    .hword 0x464e    @ 080fd3a4 4e46
    .hword 0x4645    @ 080fd3a6 4546
    push {r5,r6,r7}                          @ 080fd3a8 e0b4
    sub sp,#0x40                             @ 080fd3aa 90b0
    str r0,[sp,#0x34]                        @ 080fd3ac 0d90
    .hword 0x4688    @ 080fd3ae 8846
    str r2,[sp,#0x38]                        @ 080fd3b0 0e92
    str r3,[sp,#0x3c]                        @ 080fd3b2 0f93
    ldr r6,[sp,#0x60]                        @ 080fd3b4 189e
    ldr r7,[sp,#0x64]                        @ 080fd3b6 199f
    ldr r5,[sp,#0x68]                        @ 080fd3b8 1a9d
    ldr r4, DAT_080fd484                     @ 080fd3ba 324c
    add r0,sp,#0x24                          @ 080fd3bc 09a8
    .hword 0x4681    @ 080fd3be 8146
    ldr r1, DAT_080fd488                     @ 080fd3c0 3149
    movs r2,#0x8    @ 080fd3c2 0822
    bl memcpy                                @ 080fd3c4 11f0cafa
    add r1,sp,#0x2c                          @ 080fd3c8 0ba9
    .hword 0x468a    @ 080fd3ca 8a46
    ldr r1, DAT_080fd48c                     @ 080fd3cc 2f49
    .hword 0x4650    @ 080fd3ce 5046
    movs r2,#0x8    @ 080fd3d0 0822
    bl memcpy                                @ 080fd3d2 11f0c3fa
    .hword 0x4668    @ 080fd3d6 6846
    bl zero_struct_36bytes                   @ 080fd3d8 18f7f6fd
    movs r2,#0xe2    @ 080fd3dc e222
    lsls r2,r2,#0x2    @ 080fd3de 9200
    adds r4,r4,r2    @ 080fd3e0 a418
    ldr r0,[r4,#0x0]                         @ 080fd3e2 2068
    str r0,[sp,#0x0]                         @ 080fd3e4 0090
    .hword 0x4669    @ 080fd3e6 6946
    movs r0,#0xf    @ 080fd3e8 0f20
    ands r6,r0    @ 080fd3ea 0640
    movs r0,#0x10    @ 080fd3ec 1020
    rsbs r0,r0,#0    @ 080fd3ee 4042
    ldrb r2,[r1,#0x14]                       @ 080fd3f0 0a7d
    ands r0,r2    @ 080fd3f2 1040
    orrs r0,r6    @ 080fd3f4 3043
    strb r0,[r1,#0x14]                       @ 080fd3f6 0875
    movs r0,#0x7f    @ 080fd3f8 7f20
    ands r7,r0    @ 080fd3fa 0740
    movs r0,#0x80    @ 080fd3fc 8020
    rsbs r0,r0,#0    @ 080fd3fe 4042
    ldrb r2,[r1,#0x18]                       @ 080fd400 0a7e
    ands r0,r2    @ 080fd402 1040
    orrs r0,r7    @ 080fd404 3843
    strb r0,[r1,#0x18]                       @ 080fd406 0876
    movs r0,#0x7f    @ 080fd408 7f20
    ands r5,r0    @ 080fd40a 0540
    lsls r5,r5,#0x7    @ 080fd40c ed01
    ldr r0, DAT_080fd490                     @ 080fd40e 2048
    ldrh r2,[r1,#0x18]                       @ 080fd410 0a8b
    ands r0,r2    @ 080fd412 1040
    orrs r0,r5    @ 080fd414 2843
    strh r0,[r1,#0x18]                       @ 080fd416 0883
    movs r0,#0x40    @ 080fd418 4020
    ldrb r2,[r1,#0x17]                       @ 080fd41a ca7d
    orrs r0,r2    @ 080fd41c 1043
    strb r0,[r1,#0x17]                       @ 080fd41e c875
    ldr r0, DAT_080fd494                     @ 080fd420 1c48
    str r0,[sp,#0x20]                        @ 080fd422 0890
    .hword 0x4642    @ 080fd424 4246
    mvns r2,r2    @ 080fd426 d243
    lsls r2,r2,#0x7    @ 080fd428 d201
    .hword 0x4690    @ 080fd42a 9046
    movs r0,#0x7f    @ 080fd42c 7f20
    ldrb r2,[r1,#0x17]                       @ 080fd42e ca7d
    ands r0,r2    @ 080fd430 1040
    .hword 0x4642    @ 080fd432 4246
    orrs r0,r2    @ 080fd434 1043
    strb r0,[r1,#0x17]                       @ 080fd436 c875
    movs r2,#0x0    @ 080fd438 0022
    ldr r0,[sp,#0x38]                        @ 080fd43a 0e98
    cmp r0,#0x0                              @ 080fd43c 0028
    bne LAB_080fd442                         @ 080fd43e 00d1
    subs r2,#0x1    @ 080fd440 013a
LAB_080fd442:
    movs r0,#0xe0    @ 080fd442 e020
    lsls r0,r0,#0x9    @ 080fd444 4002
    ands r2,r0    @ 080fd446 0240
    ldr r0,[sp,#0x18]                        @ 080fd448 0698
    ldr r1, DAT_080fd498                     @ 080fd44a 1349
    ands r0,r1    @ 080fd44c 0840
    orrs r0,r2    @ 080fd44e 1043
    str r0,[sp,#0x18]                        @ 080fd450 0690
    ldr r2,[sp,#0x34]                        @ 080fd452 0d9a
    lsls r1,r2,#0x1    @ 080fd454 5100
    .hword 0x464a    @ 080fd456 4a46
    adds r0,r2,r1    @ 080fd458 5018
    ldrh r0,[r0,#0x0]                        @ 080fd45a 0088
    str r0,[sp,#0xc]                         @ 080fd45c 0390
    movs r0,#0x0    @ 080fd45e 0020
    str r0,[sp,#0x8]                         @ 080fd460 0290
    add r1,r10                               @ 080fd462 5144
    ldrh r0,[r1,#0x0]                        @ 080fd464 0888
    str r0,[sp,#0x1c]                        @ 080fd466 0790
    .hword 0x4668    @ 080fd468 6846
    ldrh r1,[r0,#0x3c]                       @ 080fd46a 818f
    strh r1,[r0,#0x10]                       @ 080fd46c 0182
    bl apply_gfx_resource_list               @ 080fd46e 19f705fb
    add sp,#0x40                             @ 080fd472 10b0
    pop {r3,r4,r5}                           @ 080fd474 38bc
    .hword 0x4698    @ 080fd476 9846
    .hword 0x46a1    @ 080fd478 a146
    .hword 0x46aa    @ 080fd47a aa46
    pop {r4,r5,r6,r7}                        @ 080fd47c f0bc
    pop {r0}                                 @ 080fd47e 01bc
    bx r0                                    @ 080fd480 0047
    .zero  0x2
DAT_080fd484:
    .word  0x02029eb0                     @ 080fd484 b09e0202
DAT_080fd488:
    .word  0x09e50692                     @ 080fd488 9206e509
DAT_080fd48c:
    .word  0x09e5069a                     @ 080fd48c 9a06e509
DAT_080fd490:
    .word  0xffffc07f                     @ 080fd490 7fc0ffff
DAT_080fd494:
    .word  0x141e0000                     @ 080fd494 00001e14
DAT_080fd498:
    .word  0xfffe3fff                     @ 080fd498 ff3ffeff

@ title_ex scene graphics resource conditional application wrapper.
@ r0 = slot_gate: if r0 != 0, skips (adjusts stack then returns); if r0 == 0:
@ reads 3 extra parameters from caller stack frame ([sp+0x14/0x18/0x1c]), combines with r1/r2/r3, then
@ calls apply_title_ex_gfx_resource(r0=r1, r1=r2, r2=r3, r3=[sp+0x10]).
@ Used in title_ex scene main driver (FUN_080fda04) to skip non-zero slots when calling in batch by slot index.
@ Called by FUN_080fda04 (title_ex scene state machine, case 0/init steps) via bl directly.
@ Constants:
@   SP_PARAM3_OFFSET = 0x10 (caller stack 4th parameter offset: [sp+0x10])
@   SP_PARAM4_OFFSET = 0x14 (caller stack 5th parameter offset: [sp+0x14])
@   SP_PARAM5_OFFSET = 0x18 (caller stack 6th parameter offset: [sp+0x18])
@   SP_PARAM6_OFFSET = 0x1c (caller stack 7th parameter offset: [sp+0x1c])
apply_title_ex_gfx_resource_if_slot_zero:
    push {lr}                                @ 080fd49c 00b5
    sub sp,#0xc                              @ 080fd49e 83b0
    cmp r0,#0x0                              @ 080fd4a0 0028
    bne LAB_080fd4bc                         @ 080fd4a2 0bd1
    ldr r0,[sp,#0x14]                        @ 080fd4a4 0598
    str r0,[sp,#0x0]                         @ 080fd4a6 0090
    ldr r0,[sp,#0x18]                        @ 080fd4a8 0698
    str r0,[sp,#0x4]                         @ 080fd4aa 0190
    ldr r0,[sp,#0x1c]                        @ 080fd4ac 0798
    str r0,[sp,#0x8]                         @ 080fd4ae 0290
    adds r0,r1,#0x0    @ 080fd4b0 081c
    adds r1,r2,#0x0    @ 080fd4b2 111c
    adds r2,r3,#0x0    @ 080fd4b4 1a1c
    ldr r3,[sp,#0x10]                        @ 080fd4b6 049b
    bl apply_title_ex_gfx_resource           @ 080fd4b8 fff772ff
LAB_080fd4bc:
    add sp,#0xc                              @ 080fd4bc 03b0
    pop {r0}                                 @ 080fd4be 01bc
    bx r0                                    @ 080fd4c0 0047
    .zero  0x2

@ title_ex scene OBJ graphics resource full initialization function.
@ Calls fs_load(r0=?, r1=0) to load file system resource, saves return pointer to r7.
@ Calls zero_struct_36bytes twice (each clears 0x24 byte struct) using sp buffer as target,
@ fills OBJ tile attribute fields each time, then calls apply_gfx_resource_list to submit resource list.
@ First pass: tile attr bits[7:0]=0x03 (dual-color mode), bit7 cleared (non-mosaic), palette mask 0xffffc07f, slot 0.
@ Second pass: additionally sets bit7=1 (Horizontal-flip), size field 0xa0<<4=0xa00 written to attr1 high bits,
@            color depth flag 0xe0<<9=0x1c000, then writes OBJ palette register high halfword.
@ Exit: pop{r3,r4,r5}; .hword 0x4698/0x46a1/0x46aa (mov r8,r3; mov r9,r4; mov r10,r5); pop{r4,r5,r6,r7}; pop{r0}; bx r0 (Pattern B void).
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   OBJ_ATTR_MODE_MASK = 0x03 (attr0 bits[1:0] OBJ mode)
@   HFLIP_BIT = 0x80 (attr1 bit7 = horizontal flip)
@   OBJ_PAL_DEST = 0x05000000 (OBJ palette base via 0xa0<<0x13)
@   ATTR1_SIZE_FIELD = 0xa0<<4 = 0xa00 (attr1 size field encoding)
@   COLOR_DEPTH_FLAG = 0xe0<<9 = 0x1c000
init_title_ex_obj_gfx_resources:
    push {r4,r5,r6,r7,lr}                    @ 080fd4c4 f0b5
    .hword 0x4657    @ 080fd4c6 5746
    .hword 0x464e    @ 080fd4c8 4e46
    .hword 0x4645    @ 080fd4ca 4546
    push {r5,r6,r7}                          @ 080fd4cc e0b4
    sub sp,#0x24                             @ 080fd4ce 89b0
    movs r1,#0x0    @ 080fd4d0 0021
    bl fs_load                               @ 080fd4d2 17f769fd
    adds r7,r0,#0x0    @ 080fd4d6 071c
    .hword 0x4668    @ 080fd4d8 6846
    bl zero_struct_36bytes                   @ 080fd4da 18f775fd
    str r7,[sp,#0x0]                         @ 080fd4de 0097
    .hword 0x4669    @ 080fd4e0 6946
    movs r5,#0x10    @ 080fd4e2 1025
    rsbs r5,r5,#0    @ 080fd4e4 6d42
    adds r0,r5,#0x0    @ 080fd4e6 281c
    ldrb r2,[r1,#0x14]                       @ 080fd4e8 0a7d
    ands r0,r2    @ 080fd4ea 1040
    movs r2,#0x3    @ 080fd4ec 0322
    .hword 0x4691    @ 080fd4ee 9146
    .hword 0x464a    @ 080fd4f0 4a46
    orrs r0,r2    @ 080fd4f2 1043
    strb r0,[r1,#0x14]                       @ 080fd4f4 0875
    movs r6,#0x80    @ 080fd4f6 8026
    rsbs r6,r6,#0    @ 080fd4f8 7642
    adds r0,r6,#0x0    @ 080fd4fa 301c
    ldrb r2,[r1,#0x18]                       @ 080fd4fc 0a7e
    ands r0,r2    @ 080fd4fe 1040
    strb r0,[r1,#0x18]                       @ 080fd500 0876
    ldr r4, DWORD_080fd588                   @ 080fd502 214c
    adds r0,r4,#0x0    @ 080fd504 201c
    ldrh r2,[r1,#0x18]                       @ 080fd506 0a8b
    ands r0,r2    @ 080fd508 1040
    strh r0,[r1,#0x18]                       @ 080fd50a 0883
    movs r0,#0x0    @ 080fd50c 0020
    .hword 0x4680    @ 080fd50e 8046
    str r0,[sp,#0x8]                         @ 080fd510 0290
    movs r1,#0x41    @ 080fd512 4121
    .hword 0x468a    @ 080fd514 8a46
    str r1,[sp,#0xc]                         @ 080fd516 0391
    .hword 0x4668    @ 080fd518 6846
    .hword 0x4642    @ 080fd51a 4246
    strh r2,[r0,#0x10]                       @ 080fd51c 0282
    bl apply_gfx_resource_list               @ 080fd51e 19f7adfa
    .hword 0x4668    @ 080fd522 6846
    bl zero_struct_36bytes                   @ 080fd524 18f750fd
    str r7,[sp,#0x0]                         @ 080fd528 0097
    .hword 0x4668    @ 080fd52a 6846
    ldrb r1,[r0,#0x14]                       @ 080fd52c 017d
    ands r5,r1    @ 080fd52e 0d40
    .hword 0x464a    @ 080fd530 4a46
    orrs r5,r2    @ 080fd532 1543
    strb r5,[r0,#0x14]                       @ 080fd534 0575
    ldrb r1,[r0,#0x18]                       @ 080fd536 017e
    ands r6,r1    @ 080fd538 0e40
    strb r6,[r0,#0x18]                       @ 080fd53a 0676
    .hword 0x4669    @ 080fd53c 6946
    ldrh r2,[r1,#0x18]                       @ 080fd53e 0a8b
    ands r4,r2    @ 080fd540 1440
    movs r2,#0xa0    @ 080fd542 a022
    lsls r2,r2,#0x4    @ 080fd544 1201
    adds r0,r2,#0x0    @ 080fd546 101c
    orrs r4,r0    @ 080fd548 0443
    strh r4,[r1,#0x18]                       @ 080fd54a 0c83
    .hword 0x4640    @ 080fd54c 4046
    str r0,[sp,#0x8]                         @ 080fd54e 0290
    movs r0,#0x80    @ 080fd550 8020
    ldrb r2,[r1,#0x17]                       @ 080fd552 ca7d
    orrs r0,r2    @ 080fd554 1043
    strb r0,[r1,#0x17]                       @ 080fd556 c875
    .hword 0x4650    @ 080fd558 5046
    str r0,[sp,#0xc]                         @ 080fd55a 0390
    ldr r0,[sp,#0x18]                        @ 080fd55c 0698
    movs r1,#0xe0    @ 080fd55e e021
    lsls r1,r1,#0x9    @ 080fd560 4902
    orrs r0,r1    @ 080fd562 0843
    str r0,[sp,#0x18]                        @ 080fd564 0690
    .hword 0x4668    @ 080fd566 6846
    .hword 0x4641    @ 080fd568 4146
    strh r1,[r0,#0x10]                       @ 080fd56a 0182
    bl apply_gfx_resource_list               @ 080fd56c 19f786fa
    movs r0,#0xa0    @ 080fd570 a020
    lsls r0,r0,#0x13    @ 080fd572 c004
    .hword 0x4642    @ 080fd574 4246
    strh r2,[r0,#0x0]                        @ 080fd576 0280
    add sp,#0x24                             @ 080fd578 09b0
    pop {r3,r4,r5}                           @ 080fd57a 38bc
    .hword 0x4698    @ 080fd57c 9846
    .hword 0x46a1    @ 080fd57e a146
    .hword 0x46aa    @ 080fd580 aa46
    pop {r4,r5,r6,r7}                        @ 080fd582 f0bc
    pop {r0}                                 @ 080fd584 01bc
    bx r0                                    @ 080fd586 0047
DWORD_080fd588:
    .word  0xffffc07f                     @ 080fd588 7fc0ffff

@ load_title_ex_obj_resource_set
@ Title_ex scene OBJ resource set initialization. Loads 4 words from ROM 0x09e50714 (ldmia 3 + ldr 1) into stack buffer [sp+0x14..+0x20]; sets stack params: [sp+0x0]=0, [sp+0x4]=1, [sp+0x8]=sp+0x14+r0*16 (per-slot resource ptr), [sp+0xc]=0, [sp+0x10]=0x200; calls load_g2d_obj_resource_set with r0=ctx_base (0x02029eb0), r1=ctx_base+4, r2=ctx_base+8, r3=0 to complete OBJ resource binding. r0=slot_index multiplied by 16 bytes selects ROM descriptor entry. Called by FUN_080fd5d4 (0x080fd5d4, tags: [fs]) with r0=0 fixed.
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   TITLE_EX_OBJ_RES_TABLE = 0x09e50714 (ROM OBJ resource descriptor table)
@   OBJ_ATTR_FLAG = 0x200
load_title_ex_obj_resource_set:
    push {r4,r5,r6,lr}                       @ 080fd58c 70b5
    sub sp,#0x24                             @ 080fd58e 89b0
    ldr r4, DAT_080fd5cc                     @ 080fd590 0e4c
    add r2,sp,#0x14                          @ 080fd592 05aa
    ldr r1, DAT_080fd5d0                     @ 080fd594 0e49
    ldmia r1!,{r3,r5,r6}                     @ 080fd596 68c9
    stmia r2!,{r3,r5,r6}                     @ 080fd598 68c2
    ldr r1,[r1,#0x0]                         @ 080fd59a 0968
    str r1,[r2,#0x0]                         @ 080fd59c 1160
    adds r1,r4,#0x4    @ 080fd59e 211d
    adds r2,r4,#0x0    @ 080fd5a0 221c
    adds r2,#0x8    @ 080fd5a2 0832
    movs r5,#0x0    @ 080fd5a4 0025
    str r5,[sp,#0x0]                         @ 080fd5a6 0095
    movs r3,#0x1    @ 080fd5a8 0123
    str r3,[sp,#0x4]                         @ 080fd5aa 0193
    lsls r0,r0,#0x4    @ 080fd5ac 0001
    add r0,sp                                @ 080fd5ae 6844
    adds r0,#0x14    @ 080fd5b0 1430
    str r0,[sp,#0x8]                         @ 080fd5b2 0290
    str r5,[sp,#0xc]                         @ 080fd5b4 0395
    movs r0,#0x80    @ 080fd5b6 8020
    lsls r0,r0,#0x2    @ 080fd5b8 8000
    str r0,[sp,#0x10]                        @ 080fd5ba 0490
    adds r0,r4,#0x0    @ 080fd5bc 201c
    movs r3,#0x0    @ 080fd5be 0023
    bl load_g2d_obj_resource_set             @ 080fd5c0 18f7b6fb
    add sp,#0x24                             @ 080fd5c4 09b0
    pop {r4,r5,r6}                           @ 080fd5c6 70bc
    pop {r0}                                 @ 080fd5c8 01bc
    bx r0                                    @ 080fd5ca 0047
DAT_080fd5cc:
    .word  0x02029eb0                     @ 080fd5cc b09e0202
DAT_080fd5d0:
    .word  0x09e50714                     @ 080fd5d0 1407e509

@ title_ex scene step handler: calls load_title_ex_obj_resource_set with argument 0, then returns 1 indicating step complete.
@ Function body is only 6 instructions: push{lr}; movs r0,#0; bl load_title_ex_obj_resource_set; movs r0,#1; pop{r1}; bx r1.
@ Fixed return value 1 (step done). Called by dispatch_game_str_scene_step_by_table (0x080fde9c) via indirect table entry
@ at game string step sequence table 0x09e5fd84. Single call completes the corresponding step.
@ Constants:
@   STEP_DONE = 1 (step handler return value: 1=done, 0=continue)
load_title_ex_obj_resource_set_step:
    push {lr}                                @ 080fd5d4 00b5
    movs r0,#0x0    @ 080fd5d6 0020
    bl load_title_ex_obj_resource_set        @ 080fd5d8 fff7d8ff
    movs r0,#0x1    @ 080fd5dc 0120
    pop {r1}                                 @ 080fd5de 02bc
    bx r1                                    @ 080fd5e0 0847
    .zero  0x2

@ set_bg1_scroll_xy
@ Writes BG1 horizontal/vertical scroll register for title_ex scene. Leaf function, no push/pop frame. Writes r0 & 0x1ff to BG1HOFS (0x04000014), r1 & 0x1ff to BG1VOFS (0x04000016). The 9-bit mask ensures scroll values stay within GBA BG register valid range [0..511]. Called by three title_ex scroll driver functions: FUN_080fd600 (computes EWRAM ctx horizontal period offset then calls with r0=offset, r1=0), FUN_080fd63c (computes vertical period offset and negates, calls with r0=0, r1=neg_offset), FUN_080fd7d4 (computes linear coordinates then calls).
@ Constants:
@   BG1HOFS = 0x04000014
@   BG1VOFS = 0x04000016
@   BG1_SCROLL_MASK = 0x1ff (GBA BG scroll register 9-bit mask [0..511])
set_bg1_scroll_xy:
    ldr r3, DAT_080fd5f4                     @ 080fd5e4 034b
    ands r0,r3    @ 080fd5e6 1840
    ldr r2, PTR_BG1HOFS_080fd5f8             @ 080fd5e8 034a
    strh r0,[r2,#0x0]                        @ 080fd5ea 1080
    ands r1,r3    @ 080fd5ec 1940
    ldr r0, PTR_BG1VOFS_080fd5fc             @ 080fd5ee 0348
    strh r1,[r0,#0x0]                        @ 080fd5f0 0180
    bx lr                                    @ 080fd5f2 7047
DAT_080fd5f4:
    .word  0x000001ff                     @ 080fd5f4 ff010000
PTR_BG1HOFS_080fd5f8:
    .word  BG1HOFS                        @ 080fd5f8 14000004
PTR_BG1VOFS_080fd5fc:
    .word  BG1VOFS                        @ 080fd5fc 16000004

@ title_ex scene BG1 horizontal scroll cycle frame driver.
@ Reads 1-byte scroll counter from TITLE_EX_CTX+0x38c ([0x02029eb0+0xe3*4]),
@ takes modulo 0xa0 (160 pixels = GBA screen width) to get horizontal offset, calls set_bg1_scroll_xy(offset, 0).
@ Then counter +1; if new value > 0xa0, resets to old+0x61 (re-enters cycle from next frame).
@ Exit: pop{r4}; pop{r0}; bx r0 (Pattern B void).
@ Called once per frame, cycles BG1 horizontally with period of 160 pixels.
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   HSCROLL_CTR_OFFSET = 0x38c (ctx field: BG1 h-scroll counter)
@   HSCROLL_PERIOD = 0xa0 (160 pixels = screen width)
@   HSCROLL_WRAP_BIAS = 0x61 (wrap restart bias: old+0x61 resets phase)
tick_bg1_hscroll_cycle:
    push {r4,lr}                             @ 080fd600 10b5
    ldr r0, DAT_080fd638                     @ 080fd602 0d48
    movs r1,#0xe3    @ 080fd604 e321
    lsls r1,r1,#0x2    @ 080fd606 8900
    adds r4,r0,r1    @ 080fd608 4418
    ldrb r0,[r4,#0x0]                        @ 080fd60a 2078
    movs r1,#0xa0    @ 080fd60c a021
    bl __umodsi3                             @ 080fd60e 11f021f9
    adds r1,r0,#0x0    @ 080fd612 011c
    lsls r1,r1,#0x18    @ 080fd614 0906
    lsrs r1,r1,#0x18    @ 080fd616 090e
    movs r0,#0x0    @ 080fd618 0020
    bl set_bg1_scroll_xy                     @ 080fd61a fff7e3ff
    ldrb r1,[r4,#0x0]                        @ 080fd61e 2178
    adds r0,r1,#0x1    @ 080fd620 481c
    strb r0,[r4,#0x0]                        @ 080fd622 2070
    lsls r0,r0,#0x18    @ 080fd624 0006
    lsrs r0,r0,#0x18    @ 080fd626 000e
    cmp r0,#0xa0                             @ 080fd628 a028
    bls LAB_080fd632                         @ 080fd62a 02d9
    adds r0,r1,#0x0    @ 080fd62c 081c
    adds r0,#0x61    @ 080fd62e 6130
    strb r0,[r4,#0x0]                        @ 080fd630 2070
LAB_080fd632:
    pop {r4}                                 @ 080fd632 10bc
    pop {r0}                                 @ 080fd634 01bc
    bx r0                                    @ 080fd636 0047
DAT_080fd638:
    .word  0x02029eb0                     @ 080fd638 b09e0202

@ title_ex scene BG1 vertical scroll cycle frame driver; symmetric sibling of tick_bg1_hscroll_cycle.
@ Reads same 1-byte counter from TITLE_EX_CTX+0x38c (shared with horizontal driver),
@ takes modulo 0xf0 (240 pixels = GBA screen height) then negates (rsbs r0,r0,#0), calls set_bg1_scroll_xy(0, neg_offset).
@ Counter +2; if new value > 0xf0, resets to old+0x12.
@ Exit: pop{r4}; pop{r0}; bx r0 (Pattern B void).
@ Called once per frame, cycles BG1 vertically in reverse direction with period of 240 pixels.
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   VSCROLL_CTR_OFFSET = 0x38c (ctx field: shared counter byte with h-scroll)
@   VSCROLL_PERIOD = 0xf0 (240 pixels = screen height)
@   VSCROLL_STEP = 2 (step per frame)
@   VSCROLL_WRAP_BIAS = 0x12 (wrap restart bias: old+0x12 resets)
tick_bg1_vscroll_cycle:
    push {r4,lr}                             @ 080fd63c 10b5
    ldr r0, DAT_080fd674                     @ 080fd63e 0d48
    movs r1,#0xe3    @ 080fd640 e321
    lsls r1,r1,#0x2    @ 080fd642 8900
    adds r4,r0,r1    @ 080fd644 4418
    ldrb r0,[r4,#0x0]                        @ 080fd646 2078
    movs r1,#0xf0    @ 080fd648 f021
    bl __umodsi3                             @ 080fd64a 11f003f9
    lsls r0,r0,#0x18    @ 080fd64e 0006
    lsrs r0,r0,#0x18    @ 080fd650 000e
    rsbs r0,r0,#0    @ 080fd652 4042
    movs r1,#0x0    @ 080fd654 0021
    bl set_bg1_scroll_xy                     @ 080fd656 fff7c5ff
    ldrb r1,[r4,#0x0]                        @ 080fd65a 2178
    adds r0,r1,#0x2    @ 080fd65c 881c
    strb r0,[r4,#0x0]                        @ 080fd65e 2070
    lsls r0,r0,#0x18    @ 080fd660 0006
    lsrs r0,r0,#0x18    @ 080fd662 000e
    cmp r0,#0xf0                             @ 080fd664 f028
    bls LAB_080fd66e                         @ 080fd666 02d9
    adds r0,r1,#0x0    @ 080fd668 081c
    adds r0,#0x12    @ 080fd66a 1230
    strb r0,[r4,#0x0]                        @ 080fd66c 2070
LAB_080fd66e:
    pop {r4}                                 @ 080fd66e 10bc
    pop {r0}                                 @ 080fd670 01bc
    bx r0                                    @ 080fd672 0047
DAT_080fd674:
    .word  0x02029eb0                     @ 080fd674 b09e0202

@ tick_title_ex_cell_anim_slot
@ Drives a single cell animation slot frame for title_ex scene. Fetches cell anim handle from TITLE_EX_CTX+slot_idx*4+8 and validates; if anim_cmd==-1: dispatch_cell_anim_frame_advance advances frame by frame, conditionally dispatch_cell_anim_sequence_step + set_title_ex_obj_field8 on field8; if anim_cmd>=0: dispatch_cell_anim_sequence_step(seq_id) directly. Finally dispatch_isd_cell_anim_oam_setup builds OAM frame unconditionally. x/y coordinates left-shifted by 12 and forwarded. Called by 0x080fd780 (batch slot loop) / 0x080fd970 (single slot) / 0x080fda04 (scene main tick).
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   ANIM_CMD_FRAME_ADVANCE = -1 (r1=-1 triggers dispatch_cell_anim_frame_advance)
@   CELL_ANIM_ADVANCE_FLAGS = 0x1000 (dispatch_cell_anim_frame_advance r1 param)
tick_title_ex_cell_anim_slot:
    push {r4,r5,r6,r7,lr}                    @ 080fd678 f0b5
    sub sp,#0x28                             @ 080fd67a 8ab0
    adds r5,r0,#0x0    @ 080fd67c 051c
    adds r6,r1,#0x0    @ 080fd67e 0e1c
    ldr r7, DAT_080fd6e4                     @ 080fd680 184f
    lsls r2,r2,#0xc    @ 080fd682 1203
    str r2,[sp,#0x20]                        @ 080fd684 0892
    lsls r3,r3,#0xc    @ 080fd686 1b03
    str r3,[sp,#0x24]                        @ 080fd688 0993
    lsls r4,r5,#0x2    @ 080fd68a ac00
    adds r0,r4,r7    @ 080fd68c e019
    ldr r0,[r0,#0x0]                         @ 080fd68e 0068
    bl read_obj_id_field                     @ 080fd690 18f742f8
    cmp r5,r0                                @ 080fd694 8542
    blt LAB_080fd6a6                         @ 080fd696 06db
    ldr r0, tick_title_ex_cell_anim_slot_titleex_main_c_filename @ 080fd698 1348
    movs r1,#0x84    @ 080fd69a 8421
    lsls r1,r1,#0x1    @ 080fd69c 4900
    ldr r2, tick_title_ex_cell_anim_slot_assert_anmid_ig2d_getanmsequencescoun_73c @ 080fd69e 134a
    movs r3,#0x1    @ 080fd6a0 0123
    bl suppress_assert_report                @ 080fd6a2 fcf71bff
LAB_080fd6a6:
    adds r0,r7,#0x0    @ 080fd6a6 381c
    adds r0,#0x8    @ 080fd6a8 0830
    adds r0,r4,r0    @ 080fd6aa 2018
    ldr r4,[r0,#0x0]                         @ 080fd6ac 0468
    movs r0,#0x1    @ 080fd6ae 0120
    rsbs r0,r0,#0    @ 080fd6b0 4042
    cmp r6,r0                                @ 080fd6b2 8642
    bne LAB_080fd6f0                         @ 080fd6b4 1cd1
    movs r1,#0x80    @ 080fd6b6 8021
    lsls r1,r1,#0x5    @ 080fd6b8 4901
    adds r0,r4,#0x0    @ 080fd6ba 201c
    bl dispatch_cell_anim_frame_advance      @ 080fd6bc 18f72ef8
    adds r0,r4,#0x0    @ 080fd6c0 201c
    bl get_title_ex_obj_field8               @ 080fd6c2 18f701f8
    cmp r0,#0x0                              @ 080fd6c6 0028
    bne LAB_080fd6fa                         @ 080fd6c8 17d1
    movs r1,#0x2    @ 080fd6ca 0221
    subs r0,r5,#0x5    @ 080fd6cc 681f
    cmp r0,#0xa                              @ 080fd6ce 0a28
    bhi LAB_080fd6d4                         @ 080fd6d0 00d8
    movs r1,#0x1    @ 080fd6d2 0121
LAB_080fd6d4:
    adds r0,r4,#0x0    @ 080fd6d4 201c
    bl dispatch_cell_anim_sequence_step      @ 080fd6d6 18f703f8
    adds r0,r4,#0x0    @ 080fd6da 201c
    movs r1,#0x1    @ 080fd6dc 0121
    bl set_title_ex_obj_field8               @ 080fd6de 17f7f5ff
    b LAB_080fd6fa                           @ 080fd6e2 0ae0
DAT_080fd6e4:
    .word  0x02029eb0                     @ 080fd6e4 b09e0202
tick_title_ex_cell_anim_slot_titleex_main_c_filename:
    .word  titleex_main_c_filename        @ 080fd6e8 2407e509  titleEx/TitleEx_main.c
tick_title_ex_cell_anim_slot_assert_anmid_ig2d_getanmsequencescoun_73c:
    .word  assert_anmid_ig2d_getanmsequencescoun_73c @ 080fd6ec 3c07e509  anmID < IG2D_GetAnmSequencesCount(pThis->pAnimBank[anmID])
LAB_080fd6f0:
    lsls r1,r6,#0x10    @ 080fd6f0 3104
    lsrs r1,r1,#0x10    @ 080fd6f2 090c
    adds r0,r4,#0x0    @ 080fd6f4 201c
    bl dispatch_cell_anim_sequence_step      @ 080fd6f6 17f7f3ff
LAB_080fd6fa:
    ldr r1,[r4,#0x2c]                        @ 080fd6fa e16a
    movs r2,#0x0    @ 080fd6fc 0022
    str r2,[sp,#0x0]                         @ 080fd6fe 0092
    str r2,[sp,#0x4]                         @ 080fd700 0192
    ldr r0,[sp,#0x40]                        @ 080fd702 1098
    str r0,[sp,#0x8]                         @ 080fd704 0290
    ldr r0,[sp,#0x3c]                        @ 080fd706 0f98
    str r0,[sp,#0xc]                         @ 080fd708 0390
    str r2,[sp,#0x10]                        @ 080fd70a 0492
    str r2,[sp,#0x14]                        @ 080fd70c 0592
    str r2,[sp,#0x18]                        @ 080fd70e 0692
    str r2,[sp,#0x1c]                        @ 080fd710 0792
    movs r0,#0x1    @ 080fd712 0120
    add r2,sp,#0x20                          @ 080fd714 08aa
    movs r3,#0x0    @ 080fd716 0023
    bl dispatch_isd_cell_anim_oam_setup      @ 080fd718 18f7b8f9
    add sp,#0x28                             @ 080fd71c 0ab0
    pop {r4,r5,r6,r7}                        @ 080fd71e f0bc
    pop {r0}                                 @ 080fd720 01bc
    bx r0                                    @ 080fd722 0047
    ROM_INCBIN 0xfd724, 0x24
    .word  0x080fd74c                     @ 080fd748 4cd70f08
PTR_DAT_080fd74c:
    .word  0x080fd764                     @ 080fd74c 64d70f08
    .word  0x080fd778                     @ 080fd750 78d70f08
    .word  0x080fd768                     @ 080fd754 68d70f08
    .word  0x080fd76c                     @ 080fd758 6cd70f08
    .word  0x080fd770                     @ 080fd75c 70d70f08
    .word  0x080fd774                     @ 080fd760 74d70f08
DAT_080fd764:
    ROM_INCBIN 0xfd764, 0x1c

@ title_ex scene full-batch cell animation slot frame driver.
@ r0 is raw animation parameter; divides by 0xb=11 to get upper bound r7 = r0 / 11.
@ Copies 0x28 (40) bytes from ROM 0x09e50777 to stack frame buffer as slot configuration table.
@ Loops r5=0..19 (20 iterations): if r5 <= r7, calls tick_title_ex_cell_anim_slot with slot_idx=r5, r1=-1, r2/r3 read from table; otherwise skips.
@ Exit: pop{r4,r5,r6,r7}; pop{r0}; bx r0 (Pattern B void).
@ Constants:
@   CELL_ANIM_TABLE = 0x09e50777 (ROM slot configuration table, 0x28 bytes)
@   BATCH_SIZE = 20 (maximum slot count r5=0..19)
@   ANIM_DIVISOR = 0xb = 11 (slot upper bound = r0 / 11)
tick_title_ex_cell_anim_batch:
    push {r4,r5,r6,r7,lr}                    @ 080fd780 f0b5
    sub sp,#0x30                             @ 080fd782 8cb0
    adds r4,r0,#0x0    @ 080fd784 041c
    ldr r1, DAT_080fd7d0                     @ 080fd786 1249
    add r0,sp,#0x8                           @ 080fd788 02a8
    movs r2,#0x28    @ 080fd78a 2822
    bl memcpy                                @ 080fd78c 11f0e6f8
    movs r5,#0x0    @ 080fd790 0025
    adds r0,r4,#0x0    @ 080fd792 201c
    movs r1,#0xb    @ 080fd794 0b21
    bl __divsi3                              @ 080fd796 10f035ff
    adds r7,r0,#0x0    @ 080fd79a 071c
    add r4,sp,#0x8                           @ 080fd79c 02ac
    movs r6,#0x0    @ 080fd79e 0026
LAB_080fd7a0:
    cmp r7,r5                                @ 080fd7a0 af42
    blt LAB_080fd7be                         @ 080fd7a2 0cdb
    lsls r1,r5,#0x1    @ 080fd7a4 6900
    ldrb r2,[r4,#0x0]                        @ 080fd7a6 2278
    .hword 0x4668    @ 080fd7a8 6846
    adds r0,#0x9    @ 080fd7aa 0930
    adds r0,r0,r1    @ 080fd7ac 4018
    ldrb r3,[r0,#0x0]                        @ 080fd7ae 0378
    str r6,[sp,#0x0]                         @ 080fd7b0 0096
    str r6,[sp,#0x4]                         @ 080fd7b2 0196
    adds r0,r5,#0x0    @ 080fd7b4 281c
    movs r1,#0x1    @ 080fd7b6 0121
    rsbs r1,r1,#0    @ 080fd7b8 4942
    bl tick_title_ex_cell_anim_slot          @ 080fd7ba fff75dff
LAB_080fd7be:
    adds r4,#0x2    @ 080fd7be 0234
    adds r5,#0x1    @ 080fd7c0 0135
    cmp r5,#0x13                             @ 080fd7c2 132d
    ble LAB_080fd7a0                         @ 080fd7c4 ecdd
    add sp,#0x30                             @ 080fd7c6 0cb0
    pop {r4,r5,r6,r7}                        @ 080fd7c8 f0bc
    pop {r0}                                 @ 080fd7ca 01bc
    bx r0                                    @ 080fd7cc 0047
    .zero  0x2
DAT_080fd7d0:
    .word  0x09e50777                     @ 080fd7d0 7707e509

@ Utility function that linearly maps frame counter to BG1 scroll coordinates.
@ Input r0 = time_param (range [0..0x3c=60]); formula:
@   offset = (0x3c - r0) * 8 / 0x3c = 8*(1 - r0/60)
@   result = 8 - offset = 8 * r0/60
@ Final call set_bg1_scroll_xy(result, result): horizontal and vertical scroll set to same distance.
@ When r0=0: result=0; when r0=0x3c=60: result=8.
@ Linear animation entry effect: interpolates from (0,0) to (8,8).
@ Exit: pop{r0}; bx r0 (Pattern B void).
@ Constants:
@   FRAME_MAX = 0x3c = 60 (frame counter maximum value)
@   SCROLL_MAX = 8 (maximum pixel scroll distance)
set_bg1_scroll_from_frame_counter:
    push {lr}                                @ 080fd7d4 00b5
    adds r1,r0,#0x0    @ 080fd7d6 011c
    movs r0,#0x3c    @ 080fd7d8 3c20
    subs r0,r0,r1    @ 080fd7da 401a
    lsls r0,r0,#0x3    @ 080fd7dc c000
    movs r1,#0x3c    @ 080fd7de 3c21
    bl __divsi3                              @ 080fd7e0 10f010ff
    movs r1,#0x8    @ 080fd7e4 0821
    subs r1,r1,r0    @ 080fd7e6 091a
    adds r0,r1,#0x0    @ 080fd7e8 081c
    bl set_bg1_scroll_xy                     @ 080fd7ea fff7fbfe
    pop {r0}                                 @ 080fd7ee 01bc
    bx r0                                    @ 080fd7f0 0047
    .zero  0x2

@ title_ex scene jump trigger tick function. Reads [0x02029eb0+0xe4*4] bit31 to check jump ready flag; if set and gPrng+0xa4*2 has bits 0x30: toggles that byte's bit2, calls sync_state_and_init_sprite(0x24). Then checks gPrng+0xa4*2 bits 0x9: if set writes [0x02029eb0+0x38d]=3, calls sync_state_and_init_sprite(0x24), writes [+0x38e]=0, sets [+0xe4*4] bit3, calls set_bg1_scroll_from_frame_counter(0), init_blend_transition_params(2,0x18,8,8). Pattern B void return. Called by FUN_080fda04 (title_ex scene main driver, tags: [title_ex]) as state machine case.
@ 
@ Constants:
@ TITLE_CTX=0x02029eb0 (title_ex EWRAM context base address)
@ CTX_JUMP_FLAG=0xe4*4 (jump ready flag field offset = 0x390)
@ CTX_JUMP_READY_BIT=0x80000000 (bit31: jump ready)
@ CTX_JUMP_TRIG_BIT=0x8 (bit3: trigger bit)
@ CTX_STEP_OFF=0x38d (scene step byte offset)
@ CTX_SUBSTEP_OFF=0x38e (sub-step byte offset)
@ GPRNG_ANIM_OFF=0xa4*2 (gPrng animation state byte offset = 0x148)
@ SPRITE_ID=0x24 (sync_state_and_init_sprite sprite ID parameter)
@ BLEND_PARAMS=(2,0x18,8,8) (blend transition parameters: mode=2, target=0x18, step=8, max=8)
tick_title_ex_jump_trigger:
    push {r4,r5,lr}                          @ 080fd7f4 30b5
    ldr r5, DAT_080fd834                     @ 080fd7f6 0f4d
    movs r0,#0xe4    @ 080fd7f8 e420
    lsls r0,r0,#0x2    @ 080fd7fa 8000
    adds r4,r5,r0    @ 080fd7fc 2c18
    ldrb r2,[r4,#0x0]                        @ 080fd7fe 2278
    lsls r0,r2,#0x1e    @ 080fd800 9007
    ldr r3, PTR_gPrng_080fd838               @ 080fd802 0d4b
    cmp r0,#0x0                              @ 080fd804 0028
    bge LAB_080fd83c                         @ 080fd806 19da
    movs r0,#0xa4    @ 080fd808 a420
    lsls r0,r0,#0x1    @ 080fd80a 4000
    adds r1,r3,r0    @ 080fd80c 1918
    movs r0,#0x30    @ 080fd80e 3020
    ldrh r1,[r1,#0x0]                        @ 080fd810 0988
    ands r0,r1    @ 080fd812 0840
    cmp r0,#0x0                              @ 080fd814 0028
    beq LAB_080fd83c                         @ 080fd816 11d0
    lsls r0,r2,#0x1d    @ 080fd818 5007
    lsrs r0,r0,#0x1f    @ 080fd81a c00f
    movs r1,#0x1    @ 080fd81c 0121
    eors r0,r1    @ 080fd81e 4840
    lsls r0,r0,#0x2    @ 080fd820 8000
    subs r1,#0x6    @ 080fd822 0639
    ands r1,r2    @ 080fd824 1140
    orrs r1,r0    @ 080fd826 0143
    strb r1,[r4,#0x0]                        @ 080fd828 2170
    movs r0,#0x0    @ 080fd82a 0020
    bl sync_state_and_init_sprite            @ 080fd82c fcf742f9
    b LAB_080fd882                           @ 080fd830 27e0
    .zero  0x2
DAT_080fd834:
    .word  0x02029eb0                     @ 080fd834 b09e0202
PTR_gPrng_080fd838:
    .word  gPrng                          @ 080fd838 40000003
LAB_080fd83c:
    movs r2,#0xa4    @ 080fd83c a422
    lsls r2,r2,#0x1    @ 080fd83e 5200
    adds r1,r3,r2    @ 080fd840 9918
    movs r0,#0x9    @ 080fd842 0920
    ldrh r1,[r1,#0x0]                        @ 080fd844 0988
    ands r0,r1    @ 080fd846 0840
    cmp r0,#0x0                              @ 080fd848 0028
    beq LAB_080fd882                         @ 080fd84a 1ad0
    ldr r0, DAT_080fd888                     @ 080fd84c 0e48
    adds r1,r5,r0    @ 080fd84e 2918
    movs r4,#0x0    @ 080fd850 0024
    movs r0,#0x3    @ 080fd852 0320
    strb r0,[r1,#0x0]                        @ 080fd854 0870
    movs r0,#0x24    @ 080fd856 2420
    bl sync_state_and_init_sprite            @ 080fd858 fcf72cf9
    ldr r1, DAT_080fd88c                     @ 080fd85c 0b49
    adds r0,r5,r1    @ 080fd85e 6818
    strb r4,[r0,#0x0]                        @ 080fd860 0470
    movs r2,#0xe4    @ 080fd862 e422
    lsls r2,r2,#0x2    @ 080fd864 9200
    adds r1,r5,r2    @ 080fd866 a918
    movs r0,#0x8    @ 080fd868 0820
    ldrb r2,[r1,#0x0]                        @ 080fd86a 0a78
    orrs r0,r2    @ 080fd86c 1043
    strb r0,[r1,#0x0]                        @ 080fd86e 0870
    movs r0,#0x0    @ 080fd870 0020
    bl set_bg1_scroll_from_frame_counter     @ 080fd872 fff7afff
    movs r0,#0x2    @ 080fd876 0220
    movs r1,#0x18    @ 080fd878 1821
    movs r2,#0x8    @ 080fd87a 0822
    movs r3,#0x8    @ 080fd87c 0823
    bl init_blend_transition_params          @ 080fd87e 16f769ff
LAB_080fd882:
    pop {r4,r5}                              @ 080fd882 30bc
    pop {r0}                                 @ 080fd884 01bc
    bx r0                                    @ 080fd886 0047
DAT_080fd888:
    .word  0x0000038d                     @ 080fd888 8d030000
DAT_080fd88c:
    .word  0x0000038e                     @ 080fd88c 8e030000

@ apply_title_ex_window_fade_in_step
@ Single step of title_ex scene window fade-in animation, structurally symmetric with apply_demo_window_fade_in_step (0x08013af4). Computes cur*80/max for vertical offset r6. When cur==max (fade-in complete): configures WININ bits[5:0]=0x3b, clears WINOUT bit5, writes WIN0H/initial WIN0V, modifies BLDCNT, calls gl_set_brightness + gl_set_blend2_level. Finally always writes WIN0V=[(WIN_CENTER+r6):(WIN_CENTER-r6)]. indeg=0, invoked via runtime function pointer.
@ Constants:
@   WININ = 0x04000048
@   WINOUT = 0x0400004a
@   WIN0H = 0x04000040
@   WIN0V = 0x04000044
@   BLDCNT_MASK = 0xffff9fff (clear BLDCNT bits[13:12])
@   WININ_EFFECT_MASK = 0x3b (WININ bits[5:0]: BG0-3 + OBJ + effect enable)
@   WIN_CENTER = 0x50 (window center Y coordinate: screen 160 rows / 2 = 0x50)
apply_title_ex_window_fade_in_step:
    push {r4,r5,r6,lr}                       @ 080fd890 70b5
    adds r5,r0,#0x0    @ 080fd892 051c
    adds r4,r1,#0x0    @ 080fd894 0c1c
    lsls r0,r5,#0x2    @ 080fd896 a800
    adds r0,r0,r5    @ 080fd898 4019
    lsls r0,r0,#0x4    @ 080fd89a 0001
    bl __divsi3                              @ 080fd89c 10f0b2fe
    adds r6,r0,#0x0    @ 080fd8a0 061c
    cmp r5,r4                                @ 080fd8a2 a542
    bne LAB_080fd8f2                         @ 080fd8a4 25d1
    ldr r3, PTR_WININ_080fd910               @ 080fd8a6 1a4b
    movs r2,#0x20    @ 080fd8a8 2022
    rsbs r2,r2,#0    @ 080fd8aa 5242
    ldrh r1,[r3,#0x0]                        @ 080fd8ac 1988
    adds r0,r2,#0x0    @ 080fd8ae 101c
    ands r0,r1    @ 080fd8b0 0840
    movs r1,#0x3b    @ 080fd8b2 3b21
    orrs r0,r1    @ 080fd8b4 0843
    strh r0,[r3,#0x0]                        @ 080fd8b6 1880
    ldr r1, PTR_WINOUT_080fd914              @ 080fd8b8 1649
    ldrh r0,[r1,#0x0]                        @ 080fd8ba 0888
    ands r2,r0    @ 080fd8bc 0240
    strh r2,[r1,#0x0]                        @ 080fd8be 0a80
    subs r1,#0xa    @ 080fd8c0 0a39
    movs r0,#0xf0    @ 080fd8c2 f020
    strh r0,[r1,#0x0]                        @ 080fd8c4 0880
    adds r1,#0x4    @ 080fd8c6 0431
    movs r0,#0xa0    @ 080fd8c8 a020
    strh r0,[r1,#0x0]                        @ 080fd8ca 0880
    movs r2,#0x80    @ 080fd8cc 8022
    lsls r2,r2,#0x13    @ 080fd8ce d204
    movs r3,#0x80    @ 080fd8d0 8023
    lsls r3,r3,#0x6    @ 080fd8d2 9b01
    ldr r0, DAT_080fd918                     @ 080fd8d4 1048
    ldrh r1,[r2,#0x0]                        @ 080fd8d6 1188
    ands r0,r1    @ 080fd8d8 0840
    orrs r0,r3    @ 080fd8da 1843
    strh r0,[r2,#0x0]                        @ 080fd8dc 1080
    movs r0,#0x3f    @ 080fd8de 3f20
    movs r1,#0x0    @ 080fd8e0 0021
    bl gl_set_brightness                     @ 080fd8e2 16f70bff
    movs r1,#0x10    @ 080fd8e6 1021
    rsbs r1,r1,#0    @ 080fd8e8 4942
    movs r0,#0x3f    @ 080fd8ea 3f20
    adds r2,r5,#0x0    @ 080fd8ec 2a1c
    bl gl_set_blend2_level                   @ 080fd8ee 16f773ff
LAB_080fd8f2:
    adds r0,r6,#0x0    @ 080fd8f2 301c
    adds r0,#0x50    @ 080fd8f4 5030
    lsls r0,r0,#0x18    @ 080fd8f6 0006
    movs r1,#0x50    @ 080fd8f8 5021
    subs r1,r1,r6    @ 080fd8fa 891b
    lsls r1,r1,#0x18    @ 080fd8fc 0906
    lsrs r0,r0,#0x8    @ 080fd8fe 000a
    orrs r0,r1    @ 080fd900 0843
    lsrs r0,r0,#0x10    @ 080fd902 000c
    ldr r1, PTR_WIN0V_080fd91c               @ 080fd904 0549
    strh r0,[r1,#0x0]                        @ 080fd906 0880
    pop {r4,r5,r6}                           @ 080fd908 70bc
    pop {r0}                                 @ 080fd90a 01bc
    bx r0                                    @ 080fd90c 0047
    .zero  0x2
PTR_WININ_080fd910:
    .word  WININ                          @ 080fd910 48000004
PTR_WINOUT_080fd914:
    .word  WINOUT                         @ 080fd914 4a000004
DAT_080fd918:
    .word  0xffff9fff                     @ 080fd918 ff9fffff
PTR_WIN0V_080fd91c:
    .word  WIN0V                          @ 080fd91c 44000004

@ apply_title_ex_window_fade_out_step
@ Single step of title_ex scene window fade-out animation. Structurally symmetric with apply_demo_window_fade_out_step (0x08013b84), title_ex scene variant. Computes (max-cur)*80/max = step vertical offset -> r0, writes WIN0V=[(0x50+r0):(0x50-r0)] (as step decreases, window narrows). When cur==max (fade-out complete): calls gl_set_brightness(0x3f, -16), tick_blend_transition_step, gl_set_blend2_level(0x3f, 0, cur). Paired with apply_title_ex_window_fade_in_step (0x080fd890): fade-in uses r5*80/r4 (window opens), fade-out uses (r4-r5)*80/r4 (window closes). indeg=0, invoked via runtime function pointer.
@ Constants:
@   WIN0V = 0x04000044
@   WIN_CENTER = 0x50 (window center Y=80: screen 160 rows / 2)
@   WINDOW_SCALE_FACTOR = 80 ((max-cur)*80/max maps to pixel offset)
apply_title_ex_window_fade_out_step:
    push {r4,r5,lr}                          @ 080fd920 30b5
    adds r5,r0,#0x0    @ 080fd922 051c
    adds r4,r1,#0x0    @ 080fd924 0c1c
    subs r1,r4,r5    @ 080fd926 611b
    lsls r0,r1,#0x2    @ 080fd928 8800
    adds r0,r0,r1    @ 080fd92a 4018
    lsls r0,r0,#0x4    @ 080fd92c 0001
    adds r1,r4,#0x0    @ 080fd92e 211c
    bl __divsi3                              @ 080fd930 10f068fe
    adds r1,r0,#0x0    @ 080fd934 011c
    adds r1,#0x50    @ 080fd936 5031
    lsls r1,r1,#0x18    @ 080fd938 0906
    movs r2,#0x50    @ 080fd93a 5022
    subs r2,r2,r0    @ 080fd93c 121a
    lsls r2,r2,#0x18    @ 080fd93e 1206
    lsrs r1,r1,#0x8    @ 080fd940 090a
    orrs r1,r2    @ 080fd942 1143
    lsrs r1,r1,#0x10    @ 080fd944 090c
    ldr r0, PTR_WIN0V_080fd96c               @ 080fd946 0948
    strh r1,[r0,#0x0]                        @ 080fd948 0180
    cmp r5,r4                                @ 080fd94a a542
    bne LAB_080fd966                         @ 080fd94c 0bd1
    movs r1,#0x10    @ 080fd94e 1021
    rsbs r1,r1,#0    @ 080fd950 4942
    movs r0,#0x3f    @ 080fd952 3f20
    bl gl_set_brightness                     @ 080fd954 16f7d2fe
    bl tick_blend_transition_step            @ 080fd958 16f7dcff
    movs r0,#0x3f    @ 080fd95c 3f20
    movs r1,#0x0    @ 080fd95e 0021
    adds r2,r5,#0x0    @ 080fd960 2a1c
    bl gl_set_blend2_level                   @ 080fd962 16f739ff
LAB_080fd966:
    pop {r4,r5}                              @ 080fd966 30bc
    pop {r0}                                 @ 080fd968 01bc
    bx r0                                    @ 080fd96a 0047
PTR_WIN0V_080fd96c:
    .word  WIN0V                          @ 080fd96c 44000004

@ title_ex scene single-slot cell animation frame driver; selects animation slot index based on ctx flags.
@ Reads 1-byte control byte from TITLE_EX_CTX+0x390 ([0x02029eb0+0xe4*4]):
@   bit1 (r3 = lsls#0x1e / lsrs#0x1f) = main slot select bit; if 0, uses bit3+1 directly as slot index.
@   if bit1=1: slot_index = (bit1*2 + bit2)*2 + (bit3+1), where bit2 = lsls#0x1d / lsrs#0x1f.
@ Calls tick_title_ex_cell_anim_slot(slot_idx, -1, 0x78, 0x50) to drive corresponding slot animation.
@ Exit: pop{r0}; bx r0 (Pattern B void).
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   ANIM_CTX_OFFSET = 0x390 (ctx field: cell anim slot select byte)
@   ANIM_W = 0x78 = 120 (cell anim width parameter)
@   ANIM_H = 0x50 = 80 (cell anim height parameter)
@   R1_FIXED = -1 (tick_title_ex_cell_anim_slot second parameter fixed value)
tick_title_ex_cell_anim_by_ctx_flags:
    push {lr}                                @ 080fd970 00b5
    sub sp,#0x8                              @ 080fd972 82b0
    ldr r0, DAT_080fd998                     @ 080fd974 0848
    movs r1,#0xe4    @ 080fd976 e421
    lsls r1,r1,#0x2    @ 080fd978 8900
    adds r0,r0,r1    @ 080fd97a 4018
    ldrb r2,[r0,#0x0]                        @ 080fd97c 0278
    lsls r0,r2,#0x1e    @ 080fd97e 9007
    lsrs r3,r0,#0x1f    @ 080fd980 c30f
    lsls r0,r2,#0x1c    @ 080fd982 1007
    lsrs r1,r0,#0x1f    @ 080fd984 c10f
    cmp r3,#0x0                              @ 080fd986 002b
    beq LAB_080fd99c                         @ 080fd988 08d0
    lsls r0,r2,#0x1d    @ 080fd98a 5007
    lsrs r0,r0,#0x1f    @ 080fd98c c00f
    adds r0,r3,r0    @ 080fd98e 1818
    lsls r0,r0,#0x1    @ 080fd990 4000
    adds r1,#0x1    @ 080fd992 0131
    adds r2,r0,r1    @ 080fd994 4218
    b LAB_080fd99e                           @ 080fd996 02e0
DAT_080fd998:
    .word  0x02029eb0                     @ 080fd998 b09e0202
LAB_080fd99c:
    adds r2,r1,#0x1    @ 080fd99c 4a1c
LAB_080fd99e:
    movs r1,#0x1    @ 080fd99e 0121
    rsbs r1,r1,#0    @ 080fd9a0 4942
    movs r0,#0x0    @ 080fd9a2 0020
    str r0,[sp,#0x0]                         @ 080fd9a4 0090
    movs r0,#0x10    @ 080fd9a6 1020
    str r0,[sp,#0x4]                         @ 080fd9a8 0190
    adds r0,r2,#0x0    @ 080fd9aa 101c
    movs r2,#0x78    @ 080fd9ac 7822
    movs r3,#0x50    @ 080fd9ae 5023
    bl tick_title_ex_cell_anim_slot          @ 080fd9b0 fff762fe
    add sp,#0x8                              @ 080fd9b4 02b0
    pop {r0}                                 @ 080fd9b6 01bc
    bx r0                                    @ 080fd9b8 0047
    .zero  0x2

@ load_title_ex_pack_palette_entry
@ Loads a single pack palette entry for title_ex scene. r0=pack_idx is located via two division and modulo steps within EWRAM 0x02029eb0: first pack_idx/0xf0 -> r5 (row group), then pack_idx/0x14 mod 0xc -> r1 (column [0..11]). Computes src = EWRAM_base + r5*384 + 0x88 + r1*32 (per-pack palette area in ctx grid layout). Calls bios_cpu_set(src, 0x050001e0, 0x04000008) to copy 8 halfwords (16 bytes) palette data from EWRAM to BG palette RAM tail area (0x050001e0). Called by FUN_080fda04 (title_ex scene main driver, tags: title_ex) with pack_idx.
@ Constants:
@   TITLE_EX_CTX = 0x02029eb0
@   BG_PAL_DEST = 0x050001e0 (BG palette RAM pack entry destination)
@   BIOS_CPUSET_CTRL = 0x04000008 (copy 8 halfwords = 16 bytes)
@   PACK_ROW_STRIDE = 384 (r5*384 = row group byte stride in EWRAM)
@   PACK_COL_STRIDE = 32 (r1*32 = per-column palette byte stride)
@   PACK_COL_COUNT = 0xc (grid column count [0..11])
load_title_ex_pack_palette_entry:
    push {r4,r5,r6,lr}                       @ 080fd9bc 70b5
    adds r4,r0,#0x0    @ 080fd9be 041c
    ldr r6, DAT_080fd9f8                     @ 080fd9c0 0d4e
    movs r1,#0xf0    @ 080fd9c2 f021
    bl __divsi3                              @ 080fd9c4 10f01efe
    adds r5,r0,#0x0    @ 080fd9c8 051c
    adds r0,r4,#0x0    @ 080fd9ca 201c
    movs r1,#0x14    @ 080fd9cc 1421
    bl __divsi3                              @ 080fd9ce 10f019fe
    movs r1,#0xc    @ 080fd9d2 0c21
    bl __modsi3                              @ 080fd9d4 10f062fe
    adds r1,r0,#0x0    @ 080fd9d8 011c
    lsls r0,r5,#0x1    @ 080fd9da 6800
    adds r0,r0,r5    @ 080fd9dc 4019
    lsls r0,r0,#0x7    @ 080fd9de c001
    adds r0,#0x88    @ 080fd9e0 8830
    adds r0,r0,r6    @ 080fd9e2 8019
    lsls r1,r1,#0x5    @ 080fd9e4 4901
    adds r0,r0,r1    @ 080fd9e6 4018
    ldr r1, DAT_080fd9fc                     @ 080fd9e8 0449
    ldr r2, PTR_BG0CNT_080fda00              @ 080fd9ea 054a
    bl bios_cpu_set                          @ 080fd9ec 10f004fd
    pop {r4,r5,r6}                           @ 080fd9f0 70bc
    pop {r0}                                 @ 080fd9f2 01bc
    bx r0                                    @ 080fd9f4 0047
    .zero  0x2
DAT_080fd9f8:
    .word  0x02029eb0                     @ 080fd9f8 b09e0202
DAT_080fd9fc:
    .word  0x050001e0                     @ 080fd9fc e0010005
PTR_BG0CNT_080fda00:
    .word  BG0CNT                         @ 080fda00 08000004

@ Called by dispatch_game_text_scene_step_by_table (0x080fde9c) via indirect step table as the title_ex scene main state machine tick function.
@ Reads [0x02029eb0+0x38d] byte as current state (0..5), 6-way switch:
@ State0: loads 4 FS resources (fs_load x4), calls apply_title_ex_gfx_resource_if_slot_zero to install GFX resource, bios_cpu_set inits audio region, gl_set_blend2_level sets blend level, set_channel_if_changed(0), advances step counter;
@ State1: waits for blend transition done (check_blend_transition_done), on complete inits blend params and starts transition animation, advances counter;
@ State2: BG1 scroll tick, cell anim tick, jump trigger check;
@ State3: cell anim tick only, no jump trigger check;
@ State4: init blend params+tick, cell anim tick, advances counter;
@ State5: waits for blend transition done, on complete sets brightness/blend level, advances counter.
@ Default path: loads pack palette, copies sprite attr table to OAM, refreshes GL palette slot, checks transition-done+exit-bit -> returns 1 (scene done) or ticks transition then returns 0.
@ 
@ Constants:
@   SCENE_STATE_BASE = 0x02029eb0 (DAT_080fda28; title_ex/pack state struct base addr)
@   STATE_OFF = 0x38d (state counter byte offset)
@   BLEND_CTR_OFF = 0x38e (blend counter byte offset)
@   FS_RESULT_OFF = 0x390 (FS load result pointer offset)
@   EXIT_FLAG_OFF = 0x388 (blend exit flag byte offset)
@   DISPCNT = 0x04000000 (GBA display control register)
@   DISPCNT_ENABLE_MASK = 0x1f00 (enable WIN0/WIN1/WINOBJ/OBJ/forced-blank)
tick_title_ex_scene_state_machine:
    push {r4,r5,r6,r7,lr}                    @ 080fda04 f0b5
    .hword 0x464f    @ 080fda06 4f46
    .hword 0x4646    @ 080fda08 4646
    push {r6,r7}                             @ 080fda0a c0b4
    sub sp,#0x10                             @ 080fda0c 84b0
    ldr r7, DAT_080fda28                     @ 080fda0e 064f
    ldr r1, DAT_080fda2c                     @ 080fda10 0649
    adds r0,r7,r1    @ 080fda12 7818
    ldrb r0,[r0,#0x0]                        @ 080fda14 0078
    cmp r0,#0x5                              @ 080fda16 0528
    bls LAB_080fda1c                         @ 080fda18 00d9
    b switchD_080fda24__default              @ 080fda1a 5de1
LAB_080fda1c:
    lsls r0,r0,#0x2    @ 080fda1c 8000
    ldr r1, PTR_switchdataD_080fda34_080fda30 @ 080fda1e 0449
    adds r0,r0,r1    @ 080fda20 4018
    ldr r0,[r0,#0x0]                         @ 080fda22 0068
switchD_080fda24__switchD:
    .hword 0x4687    @ 080fda24 8746
    .zero  0x2
DAT_080fda28:
    .word  0x02029eb0                     @ 080fda28 b09e0202
DAT_080fda2c:
    .word  0x0000038d                     @ 080fda2c 8d030000
PTR_switchdataD_080fda34_080fda30:
    .word  0x080fda34                     @ 080fda30 34da0f08
switchD_080fda24__switchdataD_080fda34:
    .word  0x080fda4c                     @ 080fda34 4cda0f08
    .word  0x080fdb44                     @ 080fda38 44db0f08
    .word  0x080fdbb8                     @ 080fda3c b8db0f08
    .word  0x080fdbf0                     @ 080fda40 f0db0f08
    .word  0x080fdc2c                     @ 080fda44 2cdc0f08
    .word  0x080fdc78                     @ 080fda48 78dc0f08
switchD_080fda24__caseD_0:
    ldr r0, DAT_080fdb2c                     @ 080fda4c 3748
    movs r1,#0x0    @ 080fda4e 0021
    bl fs_load                               @ 080fda50 17f7aafa
    movs r2,#0xe2    @ 080fda54 e222
    lsls r2,r2,#0x2    @ 080fda56 9200
    adds r6,r7,r2    @ 080fda58 be18
    str r0,[r6,#0x0]                         @ 080fda5a 3060
    movs r4,#0x0    @ 080fda5c 0024
    str r4,[sp,#0x0]                         @ 080fda5e 0094
    movs r5,#0x3    @ 080fda60 0325
    str r5,[sp,#0x4]                         @ 080fda62 0195
    str r4,[sp,#0x8]                         @ 080fda64 0294
    str r4,[sp,#0xc]                         @ 080fda66 0394
    movs r0,#0x0    @ 080fda68 0020
    movs r1,#0x2    @ 080fda6a 0221
    movs r2,#0x0    @ 080fda6c 0022
    movs r3,#0x1    @ 080fda6e 0123
    bl apply_title_ex_gfx_resource_if_slot_zero @ 080fda70 fff714fd
    movs r0,#0xa0    @ 080fda74 a020
    lsls r0,r0,#0x13    @ 080fda76 c004
    .hword 0x4680    @ 080fda78 8046
    adds r1,r7,#0x0    @ 080fda7a 391c
    adds r1,#0x88    @ 080fda7c 8831
    ldr r2, PTR_SOUND1CNT_L_080fdb30         @ 080fda7e 2c4a
    .hword 0x4691    @ 080fda80 9146
    bl bios_cpu_set                          @ 080fda82 10f0b9fc
    ldr r0, DAT_080fdb34                     @ 080fda86 2b48
    movs r1,#0x0    @ 080fda88 0021
    bl fs_load                               @ 080fda8a 17f78dfa
    str r0,[r6,#0x0]                         @ 080fda8e 3060
    str r4,[sp,#0x0]                         @ 080fda90 0094
    str r5,[sp,#0x4]                         @ 080fda92 0195
    str r4,[sp,#0x8]                         @ 080fda94 0294
    str r4,[sp,#0xc]                         @ 080fda96 0394
    movs r0,#0x0    @ 080fda98 0020
    movs r1,#0x2    @ 080fda9a 0221
    movs r2,#0x0    @ 080fda9c 0022
    movs r3,#0x1    @ 080fda9e 0123
    bl apply_title_ex_gfx_resource_if_slot_zero @ 080fdaa0 fff7fcfc
    movs r0,#0x82    @ 080fdaa4 8220
    lsls r0,r0,#0x2    @ 080fdaa6 8000
    adds r1,r7,r0    @ 080fdaa8 3918
    .hword 0x4640    @ 080fdaaa 4046
    .hword 0x464a    @ 080fdaac 4a46
    bl bios_cpu_set                          @ 080fdaae 10f0a3fc
    movs r0,#0xf0    @ 080fdab2 f020
    lsls r0,r0,#0x1    @ 080fdab4 4000
    str r0,[sp,#0x0]                         @ 080fdab6 0090
    str r5,[sp,#0x4]                         @ 080fdab8 0195
    str r4,[sp,#0x8]                         @ 080fdaba 0294
    str r4,[sp,#0xc]                         @ 080fdabc 0394
    movs r0,#0x0    @ 080fdabe 0020
    movs r1,#0x3    @ 080fdac0 0321
    movs r2,#0x1    @ 080fdac2 0122
    movs r3,#0x1    @ 080fdac4 0123
    bl apply_title_ex_gfx_resource_if_slot_zero @ 080fdac6 fff7e9fc
    ldr r0, DAT_080fdb38                     @ 080fdaca 1b48
    movs r1,#0x0    @ 080fdacc 0021
    bl fs_load                               @ 080fdace 17f76bfa
    str r0,[r6,#0x0]                         @ 080fdad2 3060
    str r4,[sp,#0x0]                         @ 080fdad4 0094
    str r4,[sp,#0x4]                         @ 080fdad6 0194
    str r4,[sp,#0x8]                         @ 080fdad8 0294
    str r4,[sp,#0xc]                         @ 080fdada 0394
    movs r0,#0x0    @ 080fdadc 0020
    movs r1,#0x0    @ 080fdade 0021
    movs r2,#0x1    @ 080fdae0 0122
    movs r3,#0x1    @ 080fdae2 0123
    bl apply_title_ex_gfx_resource_if_slot_zero @ 080fdae4 fff7dafc
    ldr r0, DAT_080fdb3c                     @ 080fdae8 1448
    movs r1,#0x0    @ 080fdaea 0021
    bl fs_load                               @ 080fdaec 17f75cfa
    str r0,[r6,#0x0]                         @ 080fdaf0 3060
    str r4,[sp,#0x0]                         @ 080fdaf2 0094
    movs r0,#0x1    @ 080fdaf4 0120
    str r0,[sp,#0x4]                         @ 080fdaf6 0190
    str r4,[sp,#0x8]                         @ 080fdaf8 0294
    str r4,[sp,#0xc]                         @ 080fdafa 0394
    movs r0,#0x0    @ 080fdafc 0020
    movs r1,#0x1    @ 080fdafe 0121
    movs r2,#0x1    @ 080fdb00 0122
    movs r3,#0x0    @ 080fdb02 0023
    bl apply_title_ex_gfx_resource_if_slot_zero @ 080fdb04 fff7cafc
    movs r0,#0x3f    @ 080fdb08 3f20
    movs r1,#0x0    @ 080fdb0a 0021
    movs r2,#0x1e    @ 080fdb0c 1e22
    bl gl_set_blend2_level                   @ 080fdb0e 16f763fe
    movs r2,#0x80    @ 080fdb12 8022
    lsls r2,r2,#0x13    @ 080fdb14 d204
    movs r3,#0xc8    @ 080fdb16 c823
    lsls r3,r3,#0x5    @ 080fdb18 5b01
    ldr r0, DAT_080fdb40                     @ 080fdb1a 0948
    ldrh r1,[r2,#0x0]                        @ 080fdb1c 1188
    ands r0,r1    @ 080fdb1e 0840
    orrs r0,r3    @ 080fdb20 1843
    strh r0,[r2,#0x0]                        @ 080fdb22 1080
    movs r0,#0x0    @ 080fdb24 0020
    bl set_channel_if_changed                @ 080fdb26 fbf7d9ff
    b LAB_080fdc66                           @ 080fdb2a 9ce0
DAT_080fdb2c:
    .word  0x09e507a0                     @ 080fdb2c a007e509
PTR_SOUND1CNT_L_080fdb30:
    .word  SOUND1CNT_L                    @ 080fdb30 60000004
DAT_080fdb34:
    .word  0x09e507b4                     @ 080fdb34 b407e509
DAT_080fdb38:
    .word  0x09e507c8                     @ 080fdb38 c807e509
DAT_080fdb3c:
    .word  0x09e507dc                     @ 080fdb3c dc07e509
DAT_080fdb40:
    .word  0xffffe0ff                     @ 080fdb40 ffe0ffff
switchD_080fda24__caseD_1:
    bl check_blend_transition_done           @ 080fdb44 16f7d6fe
    adds r1,r0,#0x0    @ 080fdb48 011c
    cmp r1,#0x0                              @ 080fdb4a 0029
    bne LAB_080fdb92                         @ 080fdb4c 21d1
    ldr r2, DAT_080fdbb0                     @ 080fdb4e 184a
    adds r0,r7,r2    @ 080fdb50 b818
    movs r4,#0x3c    @ 080fdb52 3c24
    strb r4,[r0,#0x0]                        @ 080fdb54 0470
    adds r2,#0x1    @ 080fdb56 0132
    adds r0,r7,r2    @ 080fdb58 b818
    strb r1,[r0,#0x0]                        @ 080fdb5a 0170
    movs r0,#0x2    @ 080fdb5c 0220
    movs r1,#0x18    @ 080fdb5e 1821
    movs r2,#0x0    @ 080fdb60 0022
    movs r3,#0x10    @ 080fdb62 1023
    bl init_blend_transition_params          @ 080fdb64 16f7f6fd
    bl tick_blend_transition_step            @ 080fdb68 16f7d4fe
    str r4,[sp,#0x0]                         @ 080fdb6c 0094
    movs r0,#0x2    @ 080fdb6e 0220
    movs r1,#0x18    @ 080fdb70 1821
    movs r2,#0x8    @ 080fdb72 0822
    movs r3,#0x8    @ 080fdb74 0823
    bl init_blend_transition_params_ex       @ 080fdb76 16f75ffe
    movs r2,#0x80    @ 080fdb7a 8022
    lsls r2,r2,#0x13    @ 080fdb7c d204
    movs r0,#0x80    @ 080fdb7e 8020
    lsls r0,r0,#0x2    @ 080fdb80 8000
    ldrh r1,[r2,#0x0]                        @ 080fdb82 1188
    orrs r0,r1    @ 080fdb84 0843
    strh r0,[r2,#0x0]                        @ 080fdb86 1080
    ldr r0, DAT_080fdbb4                     @ 080fdb88 0a48
    adds r1,r7,r0    @ 080fdb8a 3918
    ldrb r0,[r1,#0x0]                        @ 080fdb8c 0878
    adds r0,#0x1    @ 080fdb8e 0130
    strb r0,[r1,#0x0]                        @ 080fdb90 0870
LAB_080fdb92:
    movs r1,#0x1    @ 080fdb92 0121
    rsbs r1,r1,#0    @ 080fdb94 4942
    movs r0,#0x2    @ 080fdb96 0220
    str r0,[sp,#0x0]                         @ 080fdb98 0090
    movs r0,#0x10    @ 080fdb9a 1020
    str r0,[sp,#0x4]                         @ 080fdb9c 0190
    movs r0,#0x0    @ 080fdb9e 0020
    movs r2,#0x78    @ 080fdba0 7822
    movs r3,#0x50    @ 080fdba2 5023
    bl tick_title_ex_cell_anim_slot          @ 080fdba4 fff768fd
    bl tick_title_ex_cell_anim_by_ctx_flags  @ 080fdba8 fff7e2fe
    b switchD_080fda24__default              @ 080fdbac 94e0
    .zero  0x2
DAT_080fdbb0:
    .word  0x0000038e                     @ 080fdbb0 8e030000
DAT_080fdbb4:
    .word  0x0000038d                     @ 080fdbb4 8d030000
switchD_080fda24__caseD_2:
    ldr r1, DAT_080fdbec                     @ 080fdbb8 0c49
    adds r4,r7,r1    @ 080fdbba 7c18
    ldrb r0,[r4,#0x0]                        @ 080fdbbc 2078
    bl set_bg1_scroll_from_frame_counter     @ 080fdbbe fff709fe
    ldrb r0,[r4,#0x0]                        @ 080fdbc2 2078
    cmp r0,#0x0                              @ 080fdbc4 0028
    beq LAB_080fdbcc                         @ 080fdbc6 01d0
    subs r0,#0x1    @ 080fdbc8 0138
    strb r0,[r4,#0x0]                        @ 080fdbca 2070
LAB_080fdbcc:
    movs r1,#0x1    @ 080fdbcc 0121
    rsbs r1,r1,#0    @ 080fdbce 4942
    movs r0,#0x2    @ 080fdbd0 0220
    str r0,[sp,#0x0]                         @ 080fdbd2 0090
    movs r0,#0x10    @ 080fdbd4 1020
    str r0,[sp,#0x4]                         @ 080fdbd6 0190
    movs r0,#0x0    @ 080fdbd8 0020
    movs r2,#0x78    @ 080fdbda 7822
    movs r3,#0x50    @ 080fdbdc 5023
    bl tick_title_ex_cell_anim_slot          @ 080fdbde fff74bfd
    bl tick_title_ex_cell_anim_by_ctx_flags  @ 080fdbe2 fff7c5fe
    bl tick_title_ex_jump_trigger            @ 080fdbe6 fff705fe
    b switchD_080fda24__default              @ 080fdbea 75e0
DAT_080fdbec:
    .word  0x0000038e                     @ 080fdbec 8e030000
switchD_080fda24__caseD_3:
    ldr r0, DAT_080fdc28                     @ 080fdbf0 0d48
    adds r2,r7,r0    @ 080fdbf2 3a18
    ldrb r1,[r2,#0x0]                        @ 080fdbf4 1178
    cmp r1,#0x1e                             @ 080fdbf6 1e29
    bne LAB_080fdc04                         @ 080fdbf8 04d1
    subs r0,#0x1    @ 080fdbfa 0138
    adds r1,r7,r0    @ 080fdbfc 3918
    ldrb r0,[r1,#0x0]                        @ 080fdbfe 0878
    adds r0,#0x1    @ 080fdc00 0130
    strb r0,[r1,#0x0]                        @ 080fdc02 0870
LAB_080fdc04:
    ldrb r0,[r2,#0x0]                        @ 080fdc04 1078
    adds r0,#0x1    @ 080fdc06 0130
    strb r0,[r2,#0x0]                        @ 080fdc08 1070
    bl tick_title_ex_cell_anim_by_ctx_flags  @ 080fdc0a fff7b1fe
    movs r1,#0x1    @ 080fdc0e 0121
    rsbs r1,r1,#0    @ 080fdc10 4942
    movs r0,#0x2    @ 080fdc12 0220
    str r0,[sp,#0x0]                         @ 080fdc14 0090
    movs r0,#0x10    @ 080fdc16 1020
    str r0,[sp,#0x4]                         @ 080fdc18 0190
    movs r0,#0x0    @ 080fdc1a 0020
    movs r2,#0x78    @ 080fdc1c 7822
    movs r3,#0x50    @ 080fdc1e 5023
    bl tick_title_ex_cell_anim_slot          @ 080fdc20 fff72afd
    b switchD_080fda24__default              @ 080fdc24 58e0
    .zero  0x2
DAT_080fdc28:
    .word  0x0000038e                     @ 080fdc28 8e030000
switchD_080fda24__caseD_4:
    movs r0,#0x2    @ 080fdc2c 0220
    movs r1,#0x18    @ 080fdc2e 1821
    movs r2,#0x8    @ 080fdc30 0822
    movs r3,#0x8    @ 080fdc32 0823
    bl init_blend_transition_params          @ 080fdc34 16f78efd
    bl tick_blend_transition_step            @ 080fdc38 16f76cfe
    movs r0,#0x8    @ 080fdc3c 0820
    str r0,[sp,#0x0]                         @ 080fdc3e 0090
    movs r0,#0x2    @ 080fdc40 0220
    movs r1,#0x18    @ 080fdc42 1821
    movs r2,#0x0    @ 080fdc44 0022
    movs r3,#0x10    @ 080fdc46 1023
    bl init_blend_transition_params_ex       @ 080fdc48 16f7f6fd
    bl tick_title_ex_cell_anim_by_ctx_flags  @ 080fdc4c fff790fe
    movs r1,#0x1    @ 080fdc50 0121
    rsbs r1,r1,#0    @ 080fdc52 4942
    movs r0,#0x2    @ 080fdc54 0220
    str r0,[sp,#0x0]                         @ 080fdc56 0090
    movs r0,#0x10    @ 080fdc58 1020
    str r0,[sp,#0x4]                         @ 080fdc5a 0190
    movs r0,#0x0    @ 080fdc5c 0020
    movs r2,#0x78    @ 080fdc5e 7822
    movs r3,#0x50    @ 080fdc60 5023
    bl tick_title_ex_cell_anim_slot          @ 080fdc62 fff709fd
LAB_080fdc66:
    ldr r2, DAT_080fdc74                     @ 080fdc66 034a
    adds r1,r7,r2    @ 080fdc68 b918
    ldrb r0,[r1,#0x0]                        @ 080fdc6a 0878
    adds r0,#0x1    @ 080fdc6c 0130
    strb r0,[r1,#0x0]                        @ 080fdc6e 0870
    b switchD_080fda24__default              @ 080fdc70 32e0
    .zero  0x2
DAT_080fdc74:
    .word  0x0000038d                     @ 080fdc74 8d030000
switchD_080fda24__caseD_5:
    bl check_blend_transition_done           @ 080fdc78 16f73cfe
    cmp r0,#0x0                              @ 080fdc7c 0028
    bne LAB_080fdcbe                         @ 080fdc7e 1ed1
    movs r0,#0xe4    @ 080fdc80 e420
    lsls r0,r0,#0x2    @ 080fdc82 8000
    adds r1,r7,r0    @ 080fdc84 3918
    movs r0,#0x1    @ 080fdc86 0120
    ldrb r2,[r1,#0x0]                        @ 080fdc88 0a78
    orrs r0,r2    @ 080fdc8a 1043
    strb r0,[r1,#0x0]                        @ 080fdc8c 0870
    movs r2,#0x80    @ 080fdc8e 8022
    lsls r2,r2,#0x13    @ 080fdc90 d204
    movs r3,#0xc8    @ 080fdc92 c823
    lsls r3,r3,#0x5    @ 080fdc94 5b01
    ldr r0, DAT_080fdd18                     @ 080fdc96 2048
    ldrh r1,[r2,#0x0]                        @ 080fdc98 1188
    ands r0,r1    @ 080fdc9a 0840
    orrs r0,r3    @ 080fdc9c 1843
    strh r0,[r2,#0x0]                        @ 080fdc9e 1080
    movs r0,#0x3f    @ 080fdca0 3f20
    movs r1,#0x0    @ 080fdca2 0021
    bl gl_set_brightness                     @ 080fdca4 16f72afd
    movs r1,#0x10    @ 080fdca8 1021
    rsbs r1,r1,#0    @ 080fdcaa 4942
    movs r0,#0x3f    @ 080fdcac 3f20
    movs r2,#0x10    @ 080fdcae 1022
    bl gl_set_blend2_level                   @ 080fdcb0 16f792fd
    ldr r0, DAT_080fdd1c                     @ 080fdcb4 1948
    adds r1,r7,r0    @ 080fdcb6 3918
    ldrb r0,[r1,#0x0]                        @ 080fdcb8 0878
    adds r0,#0x1    @ 080fdcba 0130
    strb r0,[r1,#0x0]                        @ 080fdcbc 0870
LAB_080fdcbe:
    bl tick_title_ex_cell_anim_by_ctx_flags  @ 080fdcbe fff757fe
    movs r1,#0x1    @ 080fdcc2 0121
    rsbs r1,r1,#0    @ 080fdcc4 4942
    movs r0,#0x2    @ 080fdcc6 0220
    str r0,[sp,#0x0]                         @ 080fdcc8 0090
    movs r0,#0x10    @ 080fdcca 1020
    str r0,[sp,#0x4]                         @ 080fdccc 0190
    movs r0,#0x0    @ 080fdcce 0020
    movs r2,#0x78    @ 080fdcd0 7822
    movs r3,#0x50    @ 080fdcd2 5023
    bl tick_title_ex_cell_anim_slot          @ 080fdcd4 fff7d0fc
switchD_080fda24__default:
    movs r1,#0xe6    @ 080fdcd8 e621
    lsls r1,r1,#0x2    @ 080fdcda 8900
    adds r4,r7,r1    @ 080fdcdc 7c18
    ldr r0,[r4,#0x0]                         @ 080fdcde 2068
    bl load_title_ex_pack_palette_entry      @ 080fdce0 fff76cfe
    ldr r2,[r4,#0x0]                         @ 080fdce4 2268
    adds r1,r2,#0x1    @ 080fdce6 511c
    str r1,[r4,#0x0]                         @ 080fdce8 2160
    ldr r0, DAT_080fdd20                     @ 080fdcea 0d48
    cmp r1,r0                                @ 080fdcec 8142
    ble LAB_080fdcf6                         @ 080fdcee 02dd
    ldr r1, DAT_080fdd24                     @ 080fdcf0 0c49
    adds r0,r2,r1    @ 080fdcf2 5018
    str r0,[r4,#0x0]                         @ 080fdcf4 2060
LAB_080fdcf6:
    bl copy_sprite_attr_table_to_oam         @ 080fdcf6 17f799fa
    bl init_gl_palette_slot_flags            @ 080fdcfa 17f731fa
    bl check_blend_transition_done           @ 080fdcfe 16f7f9fd
    cmp r0,#0x0                              @ 080fdd02 0028
    bne LAB_080fdd28                         @ 080fdd04 10d1
    movs r2,#0xe4    @ 080fdd06 e422
    lsls r2,r2,#0x2    @ 080fdd08 9200
    adds r0,r7,r2    @ 080fdd0a b818
    ldrb r0,[r0,#0x0]                        @ 080fdd0c 0078
    lsls r0,r0,#0x1f    @ 080fdd0e c007
    cmp r0,#0x0                              @ 080fdd10 0028
    beq LAB_080fdd28                         @ 080fdd12 09d0
    movs r0,#0x1    @ 080fdd14 0120
    b LAB_080fdd2e                           @ 080fdd16 0ae0
DAT_080fdd18:
    .word  0xffffe0ff                     @ 080fdd18 ffe0ffff
DAT_080fdd1c:
    .word  0x0000038d                     @ 080fdd1c 8d030000
DAT_080fdd20:
    .word  0x000001df                     @ 080fdd20 df010000
DAT_080fdd24:
    .word  0xfffffe21                     @ 080fdd24 21feffff
LAB_080fdd28:
    bl tick_blend_transition_step            @ 080fdd28 16f7f4fd
    movs r0,#0x0    @ 080fdd2c 0020
LAB_080fdd2e:
    add sp,#0x10                             @ 080fdd2e 04b0
    pop {r3,r4}                              @ 080fdd30 18bc
    .hword 0x4698    @ 080fdd32 9846
    .hword 0x46a1    @ 080fdd34 a146
    pop {r4,r5,r6,r7}                        @ 080fdd36 f0bc
    pop {r1}                                 @ 080fdd38 02bc
    bx r1                                    @ 080fdd3a 0847

