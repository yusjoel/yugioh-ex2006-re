@ ==== 24_libc_runtime.s ====
@ 编译器运行时 (__muldi3/__negdi2/_sbrk 等 newlib/libgcc)
.thumb
@ Grow the FILE pushback buffer. Move the inline three-byte buffer into the end of a new 1024-byte block, or double an existing heap buffer and move its saved bytes into the second half. Return zero on success or -1 on allocation failure.
__submore:
    push {r4,r5,r6,r7,lr}                    @ 08110dc8 f0b5
    .hword 0x4647    @ 08110dca 4746
    push {r7}                                @ 08110dcc 80b4
    adds r7,r0,#0x0    @ 08110dce 071c
    adds r0,#0x40    @ 08110dd0 4030
    ldr r4,[r7,#0x30]                        @ 08110dd2 3c6b
    cmp r4,r0                                @ 08110dd4 8442
    bne LAB_08110e10                         @ 08110dd6 1bd1
    ldr r0,[r7,#0x54]                        @ 08110dd8 786d
    movs r6,#0x80    @ 08110dda 8026
    lsls r6,r6,#0x3    @ 08110ddc f600
    adds r1,r6,#0x0    @ 08110dde 311c
    bl _malloc_r                             @ 08110de0 00f016fc
    adds r5,r0,#0x0    @ 08110de4 051c
    cmp r5,#0x0                              @ 08110de6 002d
    beq LAB_08110e3e                         @ 08110de8 29d0
    str r5,[r7,#0x30]                        @ 08110dea 3d63
    str r6,[r7,#0x34]                        @ 08110dec 7e63
    ldr r0, lit_newlib_ungetc_heap_tail_offset_0e0c @ 08110dee 0748
    adds r5,r5,r0    @ 08110df0 2d18
    movs r6,#0x2    @ 08110df2 0226
    adds r2,r4,#0x0    @ 08110df4 221c
LAB_08110df6:
    adds r0,r5,r6    @ 08110df6 a819
    adds r1,r2,r6    @ 08110df8 9119
    ldrb r1,[r1,#0x0]                        @ 08110dfa 0978
    strb r1,[r0,#0x0]                        @ 08110dfc 0170
    subs r6,#0x1    @ 08110dfe 013e
    cmp r6,#0x0                              @ 08110e00 002e
    bge LAB_08110df6                         @ 08110e02 f8da
    str r5,[r7,#0x0]                         @ 08110e04 3d60
    movs r0,#0x0    @ 08110e06 0020
    b LAB_08110e42                           @ 08110e08 1be0
    .zero  0x2
lit_newlib_ungetc_heap_tail_offset_0e0c:
    .word  NEWLIB_UNGETC_HEAP_TAIL_OFFSET @ 08110e0c fd030000  Place the three local pushback bytes at offset 1024 minus 3 in the new heap buffer.
LAB_08110e10:
    ldr r6,[r7,#0x34]                        @ 08110e10 7e6b
    ldr r0,[r7,#0x54]                        @ 08110e12 786d
    lsls r1,r6,#0x1    @ 08110e14 7100
    .hword 0x4688    @ 08110e16 8846
    adds r1,r4,#0x0    @ 08110e18 211c
    .hword 0x4642    @ 08110e1a 4246
    bl _realloc_r                            @ 08110e1c 01f044fa
    adds r5,r0,#0x0    @ 08110e20 051c
    cmp r5,#0x0                              @ 08110e22 002d
    beq LAB_08110e3e                         @ 08110e24 0bd0
    adds r4,r5,r6    @ 08110e26 ac19
    adds r0,r4,#0x0    @ 08110e28 201c
    adds r1,r5,#0x0    @ 08110e2a 291c
    adds r2,r6,#0x0    @ 08110e2c 321c
    bl memcpy                                @ 08110e2e fdf795fd
    str r4,[r7,#0x0]                         @ 08110e32 3c60
    str r5,[r7,#0x30]                        @ 08110e34 3d63
    .hword 0x4640    @ 08110e36 4046
    str r0,[r7,#0x34]                        @ 08110e38 7863
    movs r0,#0x0    @ 08110e3a 0020
    b LAB_08110e42                           @ 08110e3c 01e0
LAB_08110e3e:
    movs r0,#0x1    @ 08110e3e 0120
    rsbs r0,r0,#0    @ 08110e40 4042
LAB_08110e42:
    pop {r3}                                 @ 08110e42 08bc
    .hword 0x4698    @ 08110e44 9846
    pop {r4,r5,r6,r7,pc}                     @ 08110e46 f0bd

@ Push one input byte back onto a FILE stream and return the byte. Initialize stdio or switch an update stream to reading when needed. Rewind a matching previous byte or use the pushback buffer, expanding it if full. Return -1 for EOF or failure.
ungetc:
    push {r4,r5,r6,lr}                       @ 08110e48 70b5
    adds r5,r0,#0x0    @ 08110e4a 051c
    adds r4,r1,#0x0    @ 08110e4c 0c1c
    movs r6,#0x1    @ 08110e4e 0126
    rsbs r6,r6,#0    @ 08110e50 7642
    cmp r5,r6                                @ 08110e52 b542
    beq LAB_08110f24                         @ 08110e54 66d0
    ldr r0,[r4,#0x54]                        @ 08110e56 606d
    cmp r0,#0x0                              @ 08110e58 0028
    bne LAB_08110e62                         @ 08110e5a 02d1
    ldr r0, lit_newlib_impure_ptr_0ed8       @ 08110e5c 1e48
    ldr r0,[r0,#0x0]                         @ 08110e5e 0068
    str r0,[r4,#0x54]                        @ 08110e60 6065
LAB_08110e62:
    ldr r1,[r4,#0x54]                        @ 08110e62 616d
    ldr r0,[r1,#0x38]                        @ 08110e64 886b
    cmp r0,#0x0                              @ 08110e66 0028
    bne LAB_08110e70                         @ 08110e68 02d1
    adds r0,r1,#0x0    @ 08110e6a 081c
    bl __sinit                               @ 08110e6c 00f024f9
LAB_08110e70:
    movs r1,#0x21    @ 08110e70 2121
    rsbs r1,r1,#0    @ 08110e72 4942
    ldrh r0,[r4,#0xc]                        @ 08110e74 a089
    ands r1,r0    @ 08110e76 0140
    strh r1,[r4,#0xc]                        @ 08110e78 a181
    movs r0,#0x4    @ 08110e7a 0420
    ands r0,r1    @ 08110e7c 0840
    cmp r0,#0x0                              @ 08110e7e 0028
    bne LAB_08110eb4                         @ 08110e80 18d1
    movs r0,#0x10    @ 08110e82 1020
    ands r0,r1    @ 08110e84 0840
    cmp r0,#0x0                              @ 08110e86 0028
    beq LAB_08110ed0                         @ 08110e88 22d0
    movs r0,#0x8    @ 08110e8a 0820
    ands r1,r0    @ 08110e8c 0140
    cmp r1,#0x0                              @ 08110e8e 0029
    beq LAB_08110eac                         @ 08110e90 0cd0
    adds r0,r4,#0x0    @ 08110e92 201c
    bl fflush                                @ 08110e94 00f048f8
    adds r1,r0,#0x0    @ 08110e98 011c
    cmp r1,#0x0                              @ 08110e9a 0029
    bne LAB_08110ed0                         @ 08110e9c 18d1
    movs r0,#0x9    @ 08110e9e 0920
    rsbs r0,r0,#0    @ 08110ea0 4042
    ldrh r2,[r4,#0xc]                        @ 08110ea2 a289
    ands r0,r2    @ 08110ea4 1040
    strh r0,[r4,#0xc]                        @ 08110ea6 a081
    str r1,[r4,#0x8]                         @ 08110ea8 a160
    str r1,[r4,#0x18]                        @ 08110eaa a161
LAB_08110eac:
    movs r0,#0x4    @ 08110eac 0420
    ldrh r1,[r4,#0xc]                        @ 08110eae a189
    orrs r0,r1    @ 08110eb0 0843
    strh r0,[r4,#0xc]                        @ 08110eb2 a081
LAB_08110eb4:
    lsls r0,r5,#0x18    @ 08110eb4 2806
    lsrs r5,r0,#0x18    @ 08110eb6 050e
    ldr r0,[r4,#0x30]                        @ 08110eb8 206b
    cmp r0,#0x0                              @ 08110eba 0028
    beq LAB_08110eea                         @ 08110ebc 15d0
    ldr r1,[r4,#0x4]                         @ 08110ebe 6168
    ldr r0,[r4,#0x34]                        @ 08110ec0 606b
    cmp r1,r0                                @ 08110ec2 8142
    blt LAB_08110edc                         @ 08110ec4 0adb
    adds r0,r4,#0x0    @ 08110ec6 201c
    bl __submore                             @ 08110ec8 fff77eff
    cmp r0,#0x0                              @ 08110ecc 0028
    beq LAB_08110edc                         @ 08110ece 05d0
LAB_08110ed0:
    movs r0,#0x1    @ 08110ed0 0120
    rsbs r0,r0,#0    @ 08110ed2 4042
    b LAB_08110f24                           @ 08110ed4 26e0
    .zero  0x2
lit_newlib_impure_ptr_0ed8:
    .word  newlib_impure_ptr              @ 08110ed8 944ded09  Read the default reentrancy record if the input stream has no record.
LAB_08110edc:
    ldr r0,[r4,#0x0]                         @ 08110edc 2068
    subs r0,#0x1    @ 08110ede 0138
    str r0,[r4,#0x0]                         @ 08110ee0 2060
    strb r5,[r0,#0x0]                        @ 08110ee2 0570
    ldr r0,[r4,#0x4]                         @ 08110ee4 6068
    adds r0,#0x1    @ 08110ee6 0130
    b LAB_08110f20                           @ 08110ee8 1ae0
LAB_08110eea:
    ldr r0,[r4,#0x10]                        @ 08110eea 2069
    ldr r1,[r4,#0x0]                         @ 08110eec 2168
    cmp r0,#0x0                              @ 08110eee 0028
    beq LAB_08110f06                         @ 08110ef0 09d0
    cmp r1,r0                                @ 08110ef2 8142
    bls LAB_08110f06                         @ 08110ef4 07d9
    subs r2,r1,#0x1    @ 08110ef6 4a1e
    ldrb r0,[r2,#0x0]                        @ 08110ef8 1078
    cmp r0,r5                                @ 08110efa a842
    bne LAB_08110f06                         @ 08110efc 03d1
    str r2,[r4,#0x0]                         @ 08110efe 2260
    ldr r0,[r4,#0x4]                         @ 08110f00 6068
    adds r0,#0x1    @ 08110f02 0130
    b LAB_08110f20                           @ 08110f04 0ce0
LAB_08110f06:
    ldr r0,[r4,#0x4]                         @ 08110f06 6068
    str r0,[r4,#0x3c]                        @ 08110f08 e063
    str r1,[r4,#0x38]                        @ 08110f0a a163
    adds r0,r4,#0x0    @ 08110f0c 201c
    adds r0,#0x40    @ 08110f0e 4030
    str r0,[r4,#0x30]                        @ 08110f10 2063
    movs r0,#0x3    @ 08110f12 0320
    str r0,[r4,#0x34]                        @ 08110f14 6063
    adds r0,r4,#0x0    @ 08110f16 201c
    adds r0,#0x42    @ 08110f18 4230
    strb r5,[r0,#0x0]                        @ 08110f1a 0570
    str r0,[r4,#0x0]                         @ 08110f1c 2060
    movs r0,#0x1    @ 08110f1e 0120
LAB_08110f20:
    str r0,[r4,#0x4]                         @ 08110f20 6060
    adds r0,r5,#0x0    @ 08110f22 281c
LAB_08110f24:
    pop {r4,r5,r6,pc}                        @ 08110f24 70bd
    .zero  0x2

@ Flush buffered output via the FILE write callback, repeating partial writes until complete. For a null stream, walk streams in the default reentrancy record and flush each. Return -1 and set the stream error flag when a write makes no progress.
fflush:
    push {r4,r5,r6,lr}                       @ 08110f28 70b5
    adds r4,r0,#0x0    @ 08110f2a 041c
    cmp r4,#0x0                              @ 08110f2c 002c
    bne LAB_08110f44                         @ 08110f2e 09d1
    ldr r0, lit_newlib_impure_ptr_0f3c       @ 08110f30 0248
    ldr r0,[r0,#0x0]                         @ 08110f32 0068
    ldr r1, lit_newlib_flush_all_callback_0f40 @ 08110f34 0249
    bl _fwalk                                @ 08110f36 00f02ffa
    b LAB_08110fba                           @ 08110f3a 3ee0
lit_newlib_impure_ptr_0f3c:
    .word  newlib_impure_ptr              @ 08110f3c 944ded09  Read the default reentrancy record for the all-stream flush walk.
lit_newlib_flush_all_callback_0f40:
    .word  fflush + 1                     @ 08110f40 290f1108  Pass the Thumb fflush entry to _fwalk, which supplies each FILE pointer.
LAB_08110f44:
    ldr r0,[r4,#0x54]                        @ 08110f44 606d
    cmp r0,#0x0                              @ 08110f46 0028
    bne LAB_08110f50                         @ 08110f48 02d1
    ldr r0, lit_newlib_impure_ptr_0f84       @ 08110f4a 0e48
    ldr r0,[r0,#0x0]                         @ 08110f4c 0068
    str r0,[r4,#0x54]                        @ 08110f4e 6065
LAB_08110f50:
    ldr r1,[r4,#0x54]                        @ 08110f50 616d
    ldr r0,[r1,#0x38]                        @ 08110f52 886b
    cmp r0,#0x0                              @ 08110f54 0028
    bne LAB_08110f5e                         @ 08110f56 02d1
    adds r0,r1,#0x0    @ 08110f58 081c
    bl __sinit                               @ 08110f5a 00f0adf8
LAB_08110f5e:
    movs r0,#0xc    @ 08110f5e 0c20
    ldrsh r1,[r4,r0]                         @ 08110f60 215e
    movs r0,#0x8    @ 08110f62 0820
    ands r0,r1    @ 08110f64 0840
    cmp r0,#0x0                              @ 08110f66 0028
    beq LAB_08110fb8                         @ 08110f68 26d0
    ldr r6,[r4,#0x10]                        @ 08110f6a 2669
    cmp r6,#0x0                              @ 08110f6c 002e
    beq LAB_08110fb8                         @ 08110f6e 23d0
    ldr r0,[r4,#0x0]                         @ 08110f70 2068
    subs r5,r0,r6    @ 08110f72 851b
    str r6,[r4,#0x0]                         @ 08110f74 2660
    movs r0,#0x3    @ 08110f76 0320
    ands r0,r1    @ 08110f78 0840
    cmp r0,#0x0                              @ 08110f7a 0028
    bne LAB_08110f96                         @ 08110f7c 0bd1
    ldr r0,[r4,#0x14]                        @ 08110f7e 6069
    b LAB_08110f98                           @ 08110f80 0ae0
    .zero  0x2
lit_newlib_impure_ptr_0f84:
    .word  newlib_impure_ptr              @ 08110f84 944ded09  Read the default reentrancy record if a stream to flush has no record.
LAB_08110f88:
    movs r0,#0x40    @ 08110f88 4020
    ldrh r1,[r4,#0xc]                        @ 08110f8a a189
    orrs r0,r1    @ 08110f8c 0843
    strh r0,[r4,#0xc]                        @ 08110f8e a081
    movs r0,#0x1    @ 08110f90 0120
    rsbs r0,r0,#0    @ 08110f92 4042
    b LAB_08110fba                           @ 08110f94 11e0
LAB_08110f96:
    movs r0,#0x0    @ 08110f96 0020
LAB_08110f98:
    str r0,[r4,#0x8]                         @ 08110f98 a060
    cmp r5,#0x0                              @ 08110f9a 002d
    ble LAB_08110fb8                         @ 08110f9c 0cdd
LAB_08110f9e:
    ldr r0,[r4,#0x1c]                        @ 08110f9e e069
    ldr r3,[r4,#0x24]                        @ 08110fa0 636a
    adds r1,r6,#0x0    @ 08110fa2 311c
    adds r2,r5,#0x0    @ 08110fa4 2a1c
    bl invoke_r3                             @ 08110fa6 fdf715fb
    adds r1,r0,#0x0    @ 08110faa 011c
    cmp r1,#0x0                              @ 08110fac 0029
    ble LAB_08110f88                         @ 08110fae ebdd
    adds r6,r6,r1    @ 08110fb0 7618
    subs r5,r5,r1    @ 08110fb2 6d1a
    cmp r5,#0x0                              @ 08110fb4 002d
    bgt LAB_08110f9e                         @ 08110fb6 f2dc
LAB_08110fb8:
    movs r0,#0x0    @ 08110fb8 0020
LAB_08110fba:
    pop {r4,r5,r6,pc}                        @ 08110fba 70bd

@ Initialize a standard FILE entry with the supplied flags, descriptor and reentrancy record. Set its callback cookie to the FILE pointer itself and install __sread, __swrite, __sseek and __sclose.
init_sfp_entry:
    push {r4,lr}                             @ 08110fbc 10b5
    movs r4,#0x0    @ 08110fbe 0024
    str r4,[r0,#0x0]                         @ 08110fc0 0460
    str r4,[r0,#0x4]                         @ 08110fc2 4460
    str r4,[r0,#0x8]                         @ 08110fc4 8460
    strh r1,[r0,#0xc]                        @ 08110fc6 8181
    strh r2,[r0,#0xe]                        @ 08110fc8 c281
    str r4,[r0,#0x10]                        @ 08110fca 0461
    str r4,[r0,#0x18]                        @ 08110fcc 8461
    str r0,[r0,#0x1c]                        @ 08110fce c061
    ldr r1, lit_newlib_file_read_callback_0fe4 @ 08110fd0 0449
    str r1,[r0,#0x20]                        @ 08110fd2 0162
    ldr r1, lit_newlib_file_write_callback_0fe8 @ 08110fd4 0449
    str r1,[r0,#0x24]                        @ 08110fd6 4162
    ldr r1, lit_newlib_file_seek_callback_0fec @ 08110fd8 0449
    str r1,[r0,#0x28]                        @ 08110fda 8162
    ldr r1, lit_newlib_file_close_callback_0ff0 @ 08110fdc 0449
    str r1,[r0,#0x2c]                        @ 08110fde c162
    str r3,[r0,#0x54]                        @ 08110fe0 4365
    pop {r4,pc}                              @ 08110fe2 10bd
lit_newlib_file_read_callback_0fe4:
    .word  __sread + 1                    @ 08110fe4 cd251108  Install the Thumb read callback at FILE + 0x20.
lit_newlib_file_write_callback_0fe8:
    .word  __swrite + 1                   @ 08110fe8 01261108  Install the Thumb write callback at FILE + 0x24.
lit_newlib_file_seek_callback_0fec:
    .word  __sseek + 1                    @ 08110fec 41261108  Install the Thumb seek callback at FILE + 0x28.
lit_newlib_file_close_callback_0ff0:
    .word  __sclose + 1                   @ 08110ff0 81261108  Install the Thumb close callback at FILE + 0x2c.

@ Allocate a 12-byte stream-list header followed by the requested number of 0x58-byte FILE entries. Set the next link, count and entries pointer, then zero the entries. Return the header or NULL on allocation failure.
__sfmoreglue:
    push {r4,r5,r6,lr}                       @ 08110ff4 70b5
    adds r5,r1,#0x0    @ 08110ff6 0d1c
    movs r1,#0x58    @ 08110ff8 5821
    adds r6,r5,#0x0    @ 08110ffa 2e1c
    muls r6,r1    @ 08110ffc 4e43
    adds r1,r6,#0x0    @ 08110ffe 311c
    adds r1,#0xc    @ 08111000 0c31
    bl _malloc_r                             @ 08111002 00f005fb
    adds r4,r0,#0x0    @ 08111006 041c
    cmp r4,#0x0                              @ 08111008 002c
    beq LAB_08111020                         @ 0811100a 09d0
    adds r0,#0xc    @ 0811100c 0c30
    movs r1,#0x0    @ 0811100e 0021
    str r1,[r4,#0x0]                         @ 08111010 2160
    str r5,[r4,#0x4]                         @ 08111012 6560
    str r0,[r4,#0x8]                         @ 08111014 a060
    adds r2,r6,#0x0    @ 08111016 321c
    bl memset                                @ 08111018 fdf7d0fc
    adds r0,r4,#0x0    @ 0811101c 201c
    b LAB_08111022                           @ 0811101e 00e0
LAB_08111020:
    movs r0,#0x0    @ 08111020 0020
LAB_08111022:
    pop {r4,r5,r6,pc}                        @ 08111022 70bd

@ Find an unused FILE entry in the stream-list chain. Grow the chain by four entries if needed. Reserve the entry, clear its buffer fields and set its descriptor to -1. Set error 12 in the reentrancy record and return NULL if allocation fails.
__sfp:
    push {r4,r5,lr}                          @ 08111024 30b5
    adds r5,r0,#0x0    @ 08111026 051c
    ldr r0,[r5,#0x38]                        @ 08111028 a86b
    cmp r0,#0x0                              @ 0811102a 0028
    bne LAB_08111034                         @ 0811102c 02d1
    adds r0,r5,#0x0    @ 0811102e 281c
    bl __sinit                               @ 08111030 00f042f8
LAB_08111034:
    movs r0,#0xec    @ 08111034 ec20
    lsls r0,r0,#0x1    @ 08111036 4000
    adds r4,r5,r0    @ 08111038 2c18
    b LAB_0811103e                           @ 0811103a 00e0
LAB_0811103c:
    ldr r4,[r4,#0x0]                         @ 0811103c 2468
LAB_0811103e:
    ldr r2,[r4,#0x8]                         @ 0811103e a268
    ldr r0,[r4,#0x4]                         @ 08111040 6068
    b LAB_0811104e                           @ 08111042 04e0
LAB_08111044:
    movs r3,#0xc    @ 08111044 0c23
    ldrsh r1,[r2,r3]                         @ 08111046 d15e
    cmp r1,#0x0                              @ 08111048 0029
    beq LAB_08111070                         @ 0811104a 11d0
    adds r2,#0x58    @ 0811104c 5832
LAB_0811104e:
    subs r0,#0x1    @ 0811104e 0138
    cmp r0,#0x0                              @ 08111050 0028
    bge LAB_08111044                         @ 08111052 f7da
    ldr r0,[r4,#0x0]                         @ 08111054 2068
    cmp r0,#0x0                              @ 08111056 0028
    bne LAB_0811103c                         @ 08111058 f0d1
    adds r0,r5,#0x0    @ 0811105a 281c
    movs r1,#0x4    @ 0811105c 0421
    bl __sfmoreglue                          @ 0811105e fff7c9ff
    str r0,[r4,#0x0]                         @ 08111062 2060
    cmp r0,#0x0                              @ 08111064 0028
    bne LAB_0811103c                         @ 08111066 e9d1
    movs r0,#0xc    @ 08111068 0c20
    str r0,[r5,#0x0]                         @ 0811106a 2860
    movs r0,#0x0    @ 0811106c 0020
    b LAB_08111090                           @ 0811106e 0fe0
LAB_08111070:
    movs r0,#0x1    @ 08111070 0120
    strh r0,[r2,#0xc]                        @ 08111072 9081
    str r1,[r2,#0x0]                         @ 08111074 1160
    str r1,[r2,#0x8]                         @ 08111076 9160
    str r1,[r2,#0x4]                         @ 08111078 5160
    str r1,[r2,#0x10]                        @ 0811107a 1161
    str r1,[r2,#0x14]                        @ 0811107c 5161
    str r1,[r2,#0x18]                        @ 0811107e 9161
    ldr r0, lit_newlib_file_unassigned_fd_1094 @ 08111080 0448
    strh r0,[r2,#0xe]                        @ 08111082 d081
    str r1,[r2,#0x30]                        @ 08111084 1163
    str r1,[r2,#0x34]                        @ 08111086 5163
    str r1,[r2,#0x44]                        @ 08111088 5164
    str r1,[r2,#0x48]                        @ 0811108a 9164
    str r5,[r2,#0x54]                        @ 0811108c 5565
    adds r0,r2,#0x0    @ 0811108e 101c
LAB_08111090:
    pop {r4,r5,pc}                           @ 08111090 30bd
    .zero  0x2
lit_newlib_file_unassigned_fd_1094:
    .word  NEWLIB_FILE_UNASSIGNED_FD      @ 08111094 ffff0000  Initialize the reserved FILE entry descriptor to signed halfword -1.

@ Walk the FILE entries in the supplied reentrancy record and call fflush for each active stream.
_cleanup_r:
    push {lr}                                @ 08111098 00b5
    ldr r1, lit_newlib_cleanup_flush_callback_10a4 @ 0811109a 0249
    bl _fwalk                                @ 0811109c 00f07cf9
    pop {pc}                                 @ 081110a0 00bd
    .zero  0x2
lit_newlib_cleanup_flush_callback_10a4:
    .word  fflush + 1                     @ 081110a4 290f1108  Pass the Thumb fflush entry to _fwalk during reentrant cleanup.

@ Load the default reentrancy record from newlib_impure_ptr and call _cleanup_r to flush its streams.
invoke_cleanup_r:
    push {lr}                                @ 081110a8 00b5
    ldr r0, lit_newlib_impure_ptr_10b4       @ 081110aa 0248
    ldr r0,[r0,#0x0]                         @ 081110ac 0068
    bl _cleanup_r                            @ 081110ae fff7f3ff
    pop {pc}                                 @ 081110b2 00bd
lit_newlib_impure_ptr_10b4:
    .word  newlib_impure_ptr              @ 081110b4 944ded09  Read the default reentrancy record before calling _cleanup_r.

@ Initialize stdin, stdout and stderr in the supplied reentrancy record. Install the _cleanup_r hook at offset 0x3c, mark stdio initialized at offset 0x38 and set up the first three-entry stream-list node.
__sinit:
    push {r4,r5,lr}                          @ 081110b8 30b5
    adds r5,r0,#0x0    @ 081110ba 051c
    ldr r0, lit_newlib_reent_cleanup_callback_1114 @ 081110bc 1548
    str r0,[r5,#0x3c]                        @ 081110be e863
    movs r0,#0x1    @ 081110c0 0120
    str r0,[r5,#0x38]                        @ 081110c2 a863
    movs r0,#0xf2    @ 081110c4 f220
    lsls r0,r0,#0x1    @ 081110c6 4000
    adds r4,r5,r0    @ 081110c8 2c18
    adds r0,r4,#0x0    @ 081110ca 201c
    movs r1,#0x4    @ 081110cc 0421
    movs r2,#0x0    @ 081110ce 0022
    adds r3,r5,#0x0    @ 081110d0 2b1c
    bl init_sfp_entry                        @ 081110d2 fff773ff
    movs r1,#0x8f    @ 081110d6 8f21
    lsls r1,r1,#0x2    @ 081110d8 8900
    adds r0,r5,r1    @ 081110da 6818
    movs r1,#0x9    @ 081110dc 0921
    movs r2,#0x1    @ 081110de 0122
    adds r3,r5,#0x0    @ 081110e0 2b1c
    bl init_sfp_entry                        @ 081110e2 fff76bff
    movs r1,#0xa5    @ 081110e6 a521
    lsls r1,r1,#0x2    @ 081110e8 8900
    adds r0,r5,r1    @ 081110ea 6818
    movs r1,#0xa    @ 081110ec 0a21
    movs r2,#0x2    @ 081110ee 0222
    adds r3,r5,#0x0    @ 081110f0 2b1c
    bl init_sfp_entry                        @ 081110f2 fff763ff
    movs r0,#0xec    @ 081110f6 ec20
    lsls r0,r0,#0x1    @ 081110f8 4000
    adds r1,r5,r0    @ 081110fa 2918
    movs r0,#0x0    @ 081110fc 0020
    str r0,[r1,#0x0]                         @ 081110fe 0860
    movs r0,#0xee    @ 08111100 ee20
    lsls r0,r0,#0x1    @ 08111102 4000
    adds r1,r5,r0    @ 08111104 2918
    movs r0,#0x3    @ 08111106 0320
    str r0,[r1,#0x0]                         @ 08111108 0860
    movs r1,#0xf0    @ 0811110a f021
    lsls r1,r1,#0x1    @ 0811110c 4900
    adds r0,r5,r1    @ 0811110e 6818
    str r4,[r0,#0x0]                         @ 08111110 0460
    pop {r4,r5,pc}                           @ 08111112 30bd
lit_newlib_reent_cleanup_callback_1114:
    .word  _cleanup_r + 1                 @ 08111114 99101108  Set the reentrancy record cleanup hook at offset 0x3c to Thumb _cleanup_r.

@ Release a non-null allocation using the newlib allocator state. Coalesce adjacent free chunks, merge with the top chunk when adjacent and attempt to trim it at the configured threshold. Otherwise preserve the remainder-bin link or insert the merged chunk into its size bin.
_free_r:
    push {r4,r5,r6,r7,lr}                    @ 08111118 f0b5
    .hword 0x464f    @ 0811111a 4f46
    .hword 0x4646    @ 0811111c 4646
    push {r6,r7}                             @ 0811111e c0b4
    .hword 0x4681    @ 08111120 8146
    adds r4,r1,#0x0    @ 08111122 0c1c
    cmp r4,#0x0                              @ 08111124 002c
    bne LAB_0811112a                         @ 08111126 00d1
    b LAB_081112ce                           @ 08111128 d1e0
LAB_0811112a:
    bl stub_malloc_lock                      @ 0811112a 00f051fc
    adds r5,r4,#0x0    @ 0811112e 251c
    subs r5,#0x8    @ 08111130 083d
    ldr r1,[r5,#0x4]                         @ 08111132 6968
    movs r6,#0x2    @ 08111134 0226
    rsbs r6,r6,#0    @ 08111136 7642
    ands r6,r1    @ 08111138 0e40
    adds r7,r5,r6    @ 0811113a af19
    ldr r4,[r7,#0x4]                         @ 0811113c 7c68
    movs r0,#0x4    @ 0811113e 0420
    rsbs r0,r0,#0    @ 08111140 4042
    ands r4,r0    @ 08111142 0440
    ldr r0, lit_newlib_malloc_bin_state_118c @ 08111144 1148
    .hword 0x4684    @ 08111146 8446
    ldr r0,[r0,#0x8]                         @ 08111148 8068
    cmp r7,r0                                @ 0811114a 8742
    bne LAB_08111198                         @ 0811114c 24d1
    adds r6,r6,r4    @ 0811114e 3619
    movs r4,#0x1    @ 08111150 0124
    ands r1,r4    @ 08111152 2140
    cmp r1,#0x0                              @ 08111154 0029
    bne LAB_08111166                         @ 08111156 06d1
    ldr r0,[r5,#0x0]                         @ 08111158 2868
    subs r5,r5,r0    @ 0811115a 2d1a
    adds r6,r6,r0    @ 0811115c 3618
    ldr r3,[r5,#0xc]                         @ 0811115e eb68
    ldr r2,[r5,#0x8]                         @ 08111160 aa68
    str r3,[r2,#0xc]                         @ 08111162 d360
    str r2,[r3,#0x8]                         @ 08111164 9a60
LAB_08111166:
    adds r0,r6,#0x0    @ 08111166 301c
    orrs r0,r4    @ 08111168 2043
    str r0,[r5,#0x4]                         @ 0811116a 6860
    .hword 0x4662    @ 0811116c 6246
    str r5,[r2,#0x8]                         @ 0811116e 9560
    ldr r0, lit_newlib_malloc_trim_threshold_1190 @ 08111170 0748
    ldr r0,[r0,#0x0]                         @ 08111172 0068
    cmp r6,r0                                @ 08111174 8642
    bcc LAB_08111182                         @ 08111176 04d3
    ldr r0, lit_newlib_malloc_top_pad_1194   @ 08111178 0648
    ldr r1,[r0,#0x0]                         @ 0811117a 0168
    .hword 0x4648    @ 0811117c 4846
    bl _malloc_trim_r                        @ 0811117e 00f0abf8
LAB_08111182:
    .hword 0x4648    @ 08111182 4846
    bl stub_malloc_unlock                    @ 08111184 00f026fc
    b LAB_081112ce                           @ 08111188 a1e0
    .zero  0x2
lit_newlib_malloc_bin_state_118c:
    .word  newlib_malloc_bin_state        @ 0811118c 984ded09  Read the allocator top chunk pointer from the state at offset 8.
lit_newlib_malloc_trim_threshold_1190:
    .word  newlib_malloc_trim_threshold   @ 08111190 a051ed09  Read the size threshold for attempting to trim the merged top chunk.
lit_newlib_malloc_top_pad_1194:
    .word  newlib_malloc_top_pad          @ 08111194 a451ed09  Read the padding passed to _malloc_trim_r with the reentrancy record.
LAB_08111198:
    str r4,[r7,#0x4]                         @ 08111198 7c60
    movs r0,#0x0    @ 0811119a 0020
    .hword 0x4680    @ 0811119c 8046
    movs r0,#0x1    @ 0811119e 0120
    ands r1,r0    @ 081111a0 0140
    cmp r1,#0x0                              @ 081111a2 0029
    bne LAB_081111c4                         @ 081111a4 0ed1
    ldr r0,[r5,#0x0]                         @ 081111a6 2868
    subs r5,r5,r0    @ 081111a8 2d1a
    adds r6,r6,r0    @ 081111aa 3618
    ldr r1,[r5,#0x8]                         @ 081111ac a968
    .hword 0x4660    @ 081111ae 6046
    adds r0,#0x8    @ 081111b0 0830
    cmp r1,r0                                @ 081111b2 8142
    bne LAB_081111bc                         @ 081111b4 02d1
    movs r2,#0x1    @ 081111b6 0122
    .hword 0x4690    @ 081111b8 9046
    b LAB_081111c4                           @ 081111ba 03e0
LAB_081111bc:
    ldr r3,[r5,#0xc]                         @ 081111bc eb68
    adds r2,r1,#0x0    @ 081111be 0a1c
    str r3,[r2,#0xc]                         @ 081111c0 d360
    str r2,[r3,#0x8]                         @ 081111c2 9a60
LAB_081111c4:
    adds r0,r7,r4    @ 081111c4 3819
    ldr r0,[r0,#0x4]                         @ 081111c6 4068
    movs r1,#0x1    @ 081111c8 0121
    ands r0,r1    @ 081111ca 0840
    cmp r0,#0x0                              @ 081111cc 0028
    bne LAB_081111fc                         @ 081111ce 15d1
    adds r6,r6,r4    @ 081111d0 3619
    ldr r1,[r7,#0x8]                         @ 081111d2 b968
    .hword 0x4640    @ 081111d4 4046
    cmp r0,#0x0                              @ 081111d6 0028
    bne LAB_081111f4                         @ 081111d8 0cd1
    ldr r0, lit_newlib_malloc_remainder_bin_11f0 @ 081111da 0548
    cmp r1,r0                                @ 081111dc 8142
    bne LAB_081111f4                         @ 081111de 09d1
    movs r2,#0x1    @ 081111e0 0122
    .hword 0x4690    @ 081111e2 9046
    str r5,[r1,#0xc]                         @ 081111e4 cd60
    str r5,[r1,#0x8]                         @ 081111e6 8d60
    str r1,[r5,#0xc]                         @ 081111e8 e960
    str r1,[r5,#0x8]                         @ 081111ea a960
    b LAB_081111fc                           @ 081111ec 06e0
    .zero  0x2
lit_newlib_malloc_remainder_bin_11f0:
    .word  newlib_malloc_bin_state + 8    @ 081111f0 a04ded09  Compare the next free chunk link with the last-remainder bin sentinel.
LAB_081111f4:
    ldr r3,[r7,#0xc]                         @ 081111f4 fb68
    adds r2,r1,#0x0    @ 081111f6 0a1c
    str r3,[r2,#0xc]                         @ 081111f8 d360
    str r2,[r3,#0x8]                         @ 081111fa 9a60
LAB_081111fc:
    movs r1,#0x1    @ 081111fc 0121
    adds r0,r6,#0x0    @ 081111fe 301c
    orrs r0,r1    @ 08111200 0843
    str r0,[r5,#0x4]                         @ 08111202 6860
    adds r0,r5,r6    @ 08111204 a819
    str r6,[r0,#0x0]                         @ 08111206 0660
    .hword 0x4640    @ 08111208 4046
    cmp r0,#0x0                              @ 0811120a 0028
    bne LAB_081112c8                         @ 0811120c 5cd1
    ldr r0, lit_newlib_malloc_small_bin_size_limit_122c @ 0811120e 0748
    cmp r6,r0                                @ 08111210 8642
    bhi LAB_08111234                         @ 08111212 0fd8
    lsrs r4,r6,#0x3    @ 08111214 f408
    ldr r2, lit_newlib_malloc_bin_state_1230 @ 08111216 064a
    adds r0,r4,#0x0    @ 08111218 201c
    asrs r0,r0,#0x2    @ 0811121a 8010
    lsls r1,r0    @ 0811121c 8140
    ldr r0,[r2,#0x4]                         @ 0811121e 5068
    orrs r0,r1    @ 08111220 0843
    str r0,[r2,#0x4]                         @ 08111222 5060
    lsls r0,r4,#0x3    @ 08111224 e000
    adds r3,r0,r2    @ 08111226 8318
    ldr r2,[r3,#0x8]                         @ 08111228 9a68
    b LAB_081112c0                           @ 0811122a 49e0
lit_newlib_malloc_small_bin_size_limit_122c:
    .word  NEWLIB_MALLOC_SMALL_BIN_SIZE_LIMIT @ 0811122c ff010000  Select the small-bin size calculation for chunk sizes at most 0x1ff.
lit_newlib_malloc_bin_state_1230:
    .word  newlib_malloc_bin_state        @ 08111230 984ded09  Set the small-bin group bit and select the bin from the allocator state.
LAB_08111234:
    lsrs r1,r6,#0x9    @ 08111234 710a
    cmp r1,#0x0                              @ 08111236 0029
    bne LAB_0811123e                         @ 08111238 01d1
    lsrs r4,r6,#0x3    @ 0811123a f408
    b LAB_08111286                           @ 0811123c 23e0
LAB_0811123e:
    cmp r1,#0x4                              @ 0811123e 0429
    bhi LAB_0811124a                         @ 08111240 03d8
    lsrs r0,r6,#0x6    @ 08111242 b009
    adds r4,r0,#0x0    @ 08111244 041c
    adds r4,#0x38    @ 08111246 3834
    b LAB_08111286                           @ 08111248 1de0
LAB_0811124a:
    cmp r1,#0x14                             @ 0811124a 1429
    bhi LAB_08111254                         @ 0811124c 02d8
    adds r4,r1,#0x0    @ 0811124e 0c1c
    adds r4,#0x5b    @ 08111250 5b34
    b LAB_08111286                           @ 08111252 18e0
LAB_08111254:
    cmp r1,#0x54                             @ 08111254 5429
    bhi LAB_08111260                         @ 08111256 03d8
    lsrs r0,r6,#0xc    @ 08111258 300b
    adds r4,r0,#0x0    @ 0811125a 041c
    adds r4,#0x6e    @ 0811125c 6e34
    b LAB_08111286                           @ 0811125e 12e0
LAB_08111260:
    movs r0,#0xaa    @ 08111260 aa20
    lsls r0,r0,#0x1    @ 08111262 4000
    cmp r1,r0                                @ 08111264 8142
    bhi LAB_08111270                         @ 08111266 03d8
    lsrs r0,r6,#0xf    @ 08111268 f00b
    adds r4,r0,#0x0    @ 0811126a 041c
    adds r4,#0x77    @ 0811126c 7734
    b LAB_08111286                           @ 0811126e 0ae0
LAB_08111270:
    ldr r0, lit_newlib_malloc_bin_high_bucket_limit_1280 @ 08111270 0348
    cmp r1,r0                                @ 08111272 8142
    bhi LAB_08111284                         @ 08111274 06d8
    lsrs r0,r6,#0x12    @ 08111276 b00c
    adds r4,r0,#0x0    @ 08111278 041c
    adds r4,#0x7c    @ 0811127a 7c34
    b LAB_08111286                           @ 0811127c 03e0
    .zero  0x2
lit_newlib_malloc_bin_high_bucket_limit_1280:
    .word  NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT @ 08111280 54050000  Compare chunk size shifted right by 9 with 0x554 before using the final size-dependent bin formula.
LAB_08111284:
    movs r4,#0x7e    @ 08111284 7e24
LAB_08111286:
    lsls r0,r4,#0x3    @ 08111286 e000
    ldr r7, lit_newlib_malloc_bin_state_12a4 @ 08111288 064f
    adds r3,r0,r7    @ 0811128a c319
    ldr r2,[r3,#0x8]                         @ 0811128c 9a68
    cmp r2,r3                                @ 0811128e 9a42
    bne LAB_081112a8                         @ 08111290 0ad1
    adds r0,r4,#0x0    @ 08111292 201c
    asrs r0,r0,#0x2    @ 08111294 8010
    movs r1,#0x1    @ 08111296 0121
    lsls r1,r0    @ 08111298 8140
    ldr r0,[r7,#0x4]                         @ 0811129a 7868
    orrs r0,r1    @ 0811129c 0843
    str r0,[r7,#0x4]                         @ 0811129e 7860
    b LAB_081112c0                           @ 081112a0 0ee0
    .zero  0x2
lit_newlib_malloc_bin_state_12a4:
    .word  newlib_malloc_bin_state        @ 081112a4 984ded09  Find the large-bin sentinel and update the bin group bitmap if the bin was empty.
LAB_081112a8:
    ldr r0,[r2,#0x4]                         @ 081112a8 5068
    movs r1,#0x4    @ 081112aa 0421
    rsbs r1,r1,#0    @ 081112ac 4942
    b LAB_081112b8                           @ 081112ae 03e0
LAB_081112b0:
    ldr r2,[r2,#0x8]                         @ 081112b0 9268
    cmp r2,r3                                @ 081112b2 9a42
    beq LAB_081112be                         @ 081112b4 03d0
    ldr r0,[r2,#0x4]                         @ 081112b6 5068
LAB_081112b8:
    ands r0,r1    @ 081112b8 0840
    cmp r6,r0                                @ 081112ba 8642
    bcc LAB_081112b0                         @ 081112bc f8d3
LAB_081112be:
    ldr r3,[r2,#0xc]                         @ 081112be d368
LAB_081112c0:
    str r3,[r5,#0xc]                         @ 081112c0 eb60
    str r2,[r5,#0x8]                         @ 081112c2 aa60
    str r5,[r3,#0x8]                         @ 081112c4 9d60
    str r5,[r2,#0xc]                         @ 081112c6 d560
LAB_081112c8:
    .hword 0x4648    @ 081112c8 4846
    bl stub_malloc_unlock                    @ 081112ca 00f083fb
LAB_081112ce:
    pop {r3,r4}                              @ 081112ce 18bc
    .hword 0x4698    @ 081112d0 9846
    .hword 0x46a1    @ 081112d2 a146
    pop {r4,r5,r6,r7,pc}                     @ 081112d4 f0bd
    .zero  0x2

@ Compute a page-sized release from the top chunk after accounting for the caller's pad. Require the current break to equal the top chunk end before requesting a negative sbrk increment. On success update the top header and footprint and return 1. If the release fails, requery the break, update the tracking fields when the remaining top is large enough, and return 0.
_malloc_trim_r:
    push {r4,r5,r6,r7,lr}                    @ 081112d8 f0b5
    .hword 0x4647    @ 081112da 4746
    push {r7}                                @ 081112dc 80b4
    adds r7,r0,#0x0    @ 081112de 071c
    adds r4,r1,#0x0    @ 081112e0 0c1c
    bl stub_malloc_lock                      @ 081112e2 00f075fb
    ldr r0, lit_newlib_malloc_bin_state_1360 @ 081112e6 1e48
    .hword 0x4680    @ 081112e8 8046
    ldr r0,[r0,#0x8]                         @ 081112ea 8068
    ldr r6,[r0,#0x4]                         @ 081112ec 4668
    movs r0,#0x4    @ 081112ee 0420
    rsbs r0,r0,#0    @ 081112f0 4042
    ands r6,r0    @ 081112f2 0640
    subs r4,r6,r4    @ 081112f4 341b
    movs r5,#0x80    @ 081112f6 8025
    lsls r5,r5,#0x5    @ 081112f8 6d01
    ldr r1, lit_newlib_malloc_trim_rounding_bias_1364 @ 081112fa 1a49
    adds r4,r4,r1    @ 081112fc 6418
    adds r0,r4,#0x0    @ 081112fe 201c
    adds r1,r5,#0x0    @ 08111300 291c
    bl __udivsi3                             @ 08111302 fdf76bfa
    subs r0,#0x1    @ 08111306 0138
    lsls r4,r0,#0xc    @ 08111308 0403
    cmp r4,r5                                @ 0811130a ac42
    blt LAB_08111356                         @ 0811130c 23db
    adds r0,r7,#0x0    @ 0811130e 381c
    movs r1,#0x0    @ 08111310 0021
    bl wrap_sbrk_r                           @ 08111312 01f045f9
    adds r2,r0,#0x0    @ 08111316 021c
    .hword 0x4641    @ 08111318 4146
    ldr r0,[r1,#0x8]                         @ 0811131a 8868
    adds r0,r0,r6    @ 0811131c 8019
    cmp r2,r0                                @ 0811131e 8242
    bne LAB_08111356                         @ 08111320 19d1
    rsbs r1,r4,#0    @ 08111322 6142
    adds r0,r7,#0x0    @ 08111324 381c
    bl wrap_sbrk_r                           @ 08111326 01f03bf9
    movs r1,#0x1    @ 0811132a 0121
    rsbs r1,r1,#0    @ 0811132c 4942
    cmp r0,r1                                @ 0811132e 8842
    bne LAB_08111370                         @ 08111330 1ed1
    adds r0,r7,#0x0    @ 08111332 381c
    movs r1,#0x0    @ 08111334 0021
    bl wrap_sbrk_r                           @ 08111336 01f033f9
    adds r2,r0,#0x0    @ 0811133a 021c
    .hword 0x4640    @ 0811133c 4046
    ldr r3,[r0,#0x8]                         @ 0811133e 8368
    subs r6,r2,r3    @ 08111340 d61a
    cmp r6,#0xf                              @ 08111342 0f2e
    ble LAB_08111356                         @ 08111344 07dd
    ldr r1, lit_newlib_malloc_sbrk_footprint_1368 @ 08111346 0849
    ldr r0, lit_newlib_malloc_sbrk_base_136c @ 08111348 0848
    ldr r0,[r0,#0x0]                         @ 0811134a 0068
    subs r0,r2,r0    @ 0811134c 101a
    str r0,[r1,#0x0]                         @ 0811134e 0860
    movs r0,#0x1    @ 08111350 0120
    orrs r6,r0    @ 08111352 0643
    str r6,[r3,#0x4]                         @ 08111354 5e60
LAB_08111356:
    adds r0,r7,#0x0    @ 08111356 381c
    bl stub_malloc_unlock                    @ 08111358 00f03cfb
    movs r0,#0x0    @ 0811135c 0020
    b LAB_0811138c                           @ 0811135e 15e0
lit_newlib_malloc_bin_state_1360:
    .word  newlib_malloc_bin_state        @ 08111360 984ded09  Read the top chunk pointer from allocator state offset 8.
lit_newlib_malloc_trim_rounding_bias_1364:
    .word  NEWLIB_MALLOC_TRIM_ROUNDING_BIAS @ 08111364 ef0f0000  Add 4096 minus 17 before computing page-sized trim bytes after subtracting top pad.
lit_newlib_malloc_sbrk_footprint_1368:
    .word  newlib_malloc_sbrk_footprint   @ 08111368 b451ed09  Recompute the tracked byte count from the current break after a failed trim.
lit_newlib_malloc_sbrk_base_136c:
    .word  newlib_malloc_sbrk_base        @ 0811136c a851ed09  Subtract the initial recorded break from the newly queried break after a failed trim.
LAB_08111370:
    .hword 0x4641    @ 08111370 4146
    ldr r2,[r1,#0x8]                         @ 08111372 8a68
    subs r0,r6,r4    @ 08111374 301b
    movs r1,#0x1    @ 08111376 0121
    orrs r0,r1    @ 08111378 0843
    str r0,[r2,#0x4]                         @ 0811137a 5060
    ldr r1, lit_newlib_malloc_sbrk_footprint_1394 @ 0811137c 0549
    ldr r0,[r1,#0x0]                         @ 0811137e 0868
    subs r0,r0,r4    @ 08111380 001b
    str r0,[r1,#0x0]                         @ 08111382 0860
    adds r0,r7,#0x0    @ 08111384 381c
    bl stub_malloc_unlock                    @ 08111386 00f025fb
    movs r0,#0x1    @ 0811138a 0120
LAB_0811138c:
    pop {r3}                                 @ 0811138c 08bc
    .hword 0x4698    @ 0811138e 9846
    pop {r4,r5,r6,r7,pc}                     @ 08111390 f0bd
    .zero  0x2
lit_newlib_malloc_sbrk_footprint_1394:
    .word  newlib_malloc_sbrk_footprint   @ 08111394 b451ed09  Subtract the released bytes from the tracked footprint after a successful trim.

@ Walk the stream-list chain at reentrancy record offset 0x1d8. Visit each 0x58-byte FILE entry whose flags are nonzero, pass its pointer to the callback, and return the bitwise OR of the callback results.
_fwalk:
    push {r4,r5,r6,r7,lr}                    @ 08111398 f0b5
    .hword 0x4647    @ 0811139a 4746
    push {r7}                                @ 0811139c 80b4
    .hword 0x4688    @ 0811139e 8846
    movs r7,#0x0    @ 081113a0 0027
    movs r1,#0xec    @ 081113a2 ec21
    lsls r1,r1,#0x1    @ 081113a4 4900
    adds r6,r0,r1    @ 081113a6 4618
    cmp r6,#0x0                              @ 081113a8 002e
    beq LAB_081113d0                         @ 081113aa 11d0
LAB_081113ac:
    ldr r5,[r6,#0x8]                         @ 081113ac b568
    ldr r4,[r6,#0x4]                         @ 081113ae 7468
    b LAB_081113c4                           @ 081113b0 08e0
LAB_081113b2:
    movs r1,#0xc    @ 081113b2 0c21
    ldrsh r0,[r5,r1]                         @ 081113b4 685e
    cmp r0,#0x0                              @ 081113b6 0028
    beq LAB_081113c2                         @ 081113b8 03d0
    adds r0,r5,#0x0    @ 081113ba 281c
    bl invoke_r8                             @ 081113bc fdf714f9
    orrs r7,r0    @ 081113c0 0743
LAB_081113c2:
    adds r5,#0x58    @ 081113c2 5835
LAB_081113c4:
    subs r4,#0x1    @ 081113c4 013c
    cmp r4,#0x0                              @ 081113c6 002c
    bge LAB_081113b2                         @ 081113c8 f3da
    ldr r6,[r6,#0x0]                         @ 081113ca 3668
    cmp r6,#0x0                              @ 081113cc 002e
    bne LAB_081113ac                         @ 081113ce edd1
LAB_081113d0:
    adds r0,r7,#0x0    @ 081113d0 381c
    pop {r3}                                 @ 081113d2 08bc
    .hword 0x4698    @ 081113d4 9846
    pop {r4,r5,r6,r7,pc}                     @ 081113d6 f0bd

@ Set up a FILE buffer with a 1024-byte allocation or the inline one-byte buffer when unbuffered mode is set or allocation fails. Query descriptor status through fstat_fd_reentrant. Use the status mode to select regular-file buffering with __sseek or terminal line buffering. Install _cleanup_r after successful allocation.
__smakebuf:
    push {r4,r5,r6,r7,lr}                    @ 081113d8 f0b5
    sub sp,#0x3c                             @ 081113da 8fb0
    adds r4,r0,#0x0    @ 081113dc 041c
    movs r0,#0x2    @ 081113de 0220
    ldrh r1,[r4,#0xc]                        @ 081113e0 a189
    ands r0,r1    @ 081113e2 0840
    cmp r0,#0x0                              @ 081113e4 0028
    bne LAB_0811146e                         @ 081113e6 42d1
    movs r2,#0xe    @ 081113e8 0e22
    ldrsh r0,[r4,r2]                         @ 081113ea a05e
    cmp r0,#0x0                              @ 081113ec 0028
    blt LAB_08111400                         @ 081113ee 07db
    ldr r0,[r4,#0x54]                        @ 081113f0 606d
    movs r2,#0xe    @ 081113f2 0e22
    ldrsh r1,[r4,r2]                         @ 081113f4 a15e
    .hword 0x466a    @ 081113f6 6a46
    bl fstat_fd_reentrant                    @ 081113f8 01f0dcfb
    cmp r0,#0x0                              @ 081113fc 0028
    bge LAB_08111412                         @ 081113fe 08da
LAB_08111400:
    movs r7,#0x0    @ 08111400 0027
    movs r6,#0x80    @ 08111402 8026
    lsls r6,r6,#0x3    @ 08111404 f600
    movs r1,#0x80    @ 08111406 8021
    lsls r1,r1,#0x4    @ 08111408 0901
    adds r0,r1,#0x0    @ 0811140a 081c
    ldrh r2,[r4,#0xc]                        @ 0811140c a289
    orrs r0,r2    @ 0811140e 1043
    b LAB_08111456                           @ 08111410 21e0
LAB_08111412:
    movs r7,#0x0    @ 08111412 0027
    ldr r1,[sp,#0x4]                         @ 08111414 0199
    movs r0,#0xf0    @ 08111416 f020
    lsls r0,r0,#0x8    @ 08111418 0002
    ands r1,r0    @ 0811141a 0140
    movs r0,#0x80    @ 0811141c 8020
    lsls r0,r0,#0x6    @ 0811141e 8001
    cmp r1,r0                                @ 08111420 8142
    bne LAB_08111426                         @ 08111422 00d1
    movs r7,#0x1    @ 08111424 0127
LAB_08111426:
    movs r6,#0x80    @ 08111426 8026
    lsls r6,r6,#0x3    @ 08111428 f600
    movs r0,#0x80    @ 0811142a 8020
    lsls r0,r0,#0x8    @ 0811142c 0002
    cmp r1,r0                                @ 0811142e 8142
    bne LAB_0811144c                         @ 08111430 0cd1
    ldr r1,[r4,#0x28]                        @ 08111432 a16a
    ldr r0, lit_newlib_file_default_seek_callback_1448 @ 08111434 0448
    cmp r1,r0                                @ 08111436 8142
    bne LAB_0811144c                         @ 08111438 08d1
    adds r0,r6,#0x0    @ 0811143a 301c
    ldrh r1,[r4,#0xc]                        @ 0811143c a189
    orrs r0,r1    @ 0811143e 0843
    strh r0,[r4,#0xc]                        @ 08111440 a081
    str r6,[r4,#0x4c]                        @ 08111442 e664
    b LAB_08111458                           @ 08111444 08e0
    .zero  0x2
lit_newlib_file_default_seek_callback_1448:
    .word  __sseek + 1                    @ 08111448 41261108  Match the Thumb __sseek callback when configuring a regular file buffer.
LAB_0811144c:
    movs r2,#0x80    @ 0811144c 8022
    lsls r2,r2,#0x4    @ 0811144e 1201
    adds r0,r2,#0x0    @ 08111450 101c
    ldrh r1,[r4,#0xc]                        @ 08111452 a189
    orrs r0,r1    @ 08111454 0843
LAB_08111456:
    strh r0,[r4,#0xc]                        @ 08111456 a081
LAB_08111458:
    ldr r0,[r4,#0x54]                        @ 08111458 606d
    adds r1,r6,#0x0    @ 0811145a 311c
    bl _malloc_r                             @ 0811145c 00f0d8f8
    adds r2,r0,#0x0    @ 08111460 021c
    cmp r2,#0x0                              @ 08111462 002a
    bne LAB_0811147c                         @ 08111464 0ad1
    movs r0,#0x2    @ 08111466 0220
    ldrh r2,[r4,#0xc]                        @ 08111468 a289
    orrs r0,r2    @ 0811146a 1043
    strh r0,[r4,#0xc]                        @ 0811146c a081
LAB_0811146e:
    adds r0,r4,#0x0    @ 0811146e 201c
    adds r0,#0x43    @ 08111470 4330
    str r0,[r4,#0x0]                         @ 08111472 2060
    str r0,[r4,#0x10]                        @ 08111474 2061
    movs r0,#0x1    @ 08111476 0120
    str r0,[r4,#0x14]                        @ 08111478 6061
    b LAB_081114aa                           @ 0811147a 16e0
LAB_0811147c:
    ldr r1,[r4,#0x54]                        @ 0811147c 616d
    ldr r0, lit_newlib_reent_cleanup_callback_14b0 @ 0811147e 0c48
    str r0,[r1,#0x3c]                        @ 08111480 c863
    movs r0,#0x80    @ 08111482 8020
    movs r5,#0x0    @ 08111484 0025
    ldrh r1,[r4,#0xc]                        @ 08111486 a189
    orrs r0,r1    @ 08111488 0843
    strh r0,[r4,#0xc]                        @ 0811148a a081
    str r2,[r4,#0x0]                         @ 0811148c 2260
    str r2,[r4,#0x10]                        @ 0811148e 2261
    str r6,[r4,#0x14]                        @ 08111490 6661
    cmp r7,#0x0                              @ 08111492 002f
    beq LAB_081114aa                         @ 08111494 09d0
    movs r2,#0xe    @ 08111496 0e22
    ldrsh r0,[r4,r2]                         @ 08111498 a05e
    bl stub_isatty_true                      @ 0811149a 01f0b1fb
    cmp r0,#0x0                              @ 0811149e 0028
    beq LAB_081114aa                         @ 081114a0 03d0
    movs r0,#0x1    @ 081114a2 0120
    ldrh r1,[r4,#0xc]                        @ 081114a4 a189
    orrs r0,r1    @ 081114a6 0843
    strh r0,[r4,#0xc]                        @ 081114a8 a081
LAB_081114aa:
    add sp,#0x3c                             @ 081114aa 0fb0
    pop {r4,r5,r6,r7,pc}                     @ 081114ac f0bd
    .zero  0x2
lit_newlib_reent_cleanup_callback_14b0:
    .word  _cleanup_r + 1                 @ 081114b0 99101108  Install Thumb _cleanup_r in the stream reentrancy record after allocating a buffer.

@ Extend the allocator heap using the reentrancy record in r0 and internal chunk size in r1. Add configured padding and request more space via wrap_sbrk_r. Extend the old top in place when contiguous. Otherwise use a second break increment for alignment, install a new top, and fence off or free the old top. Maintain the recorded break base, sbrk footprint and two high-water counters.
grow_heap_via_sbrk:
    push {r4,r5,r6,r7,lr}                    @ 081114b4 f0b5
    .hword 0x4657    @ 081114b6 5746
    .hword 0x464e    @ 081114b8 4e46
    .hword 0x4645    @ 081114ba 4546
    push {r5,r6,r7}                          @ 081114bc e0b4
    sub sp,#0x4                              @ 081114be 81b0
    str r0,[sp,#0x0]                         @ 081114c0 0090
    ldr r0, lit_newlib_malloc_bin_state_1528 @ 081114c2 1948
    ldr r0,[r0,#0x8]                         @ 081114c4 8068
    .hword 0x4680    @ 081114c6 8046
    ldr r7,[r0,#0x4]                         @ 081114c8 4768
    movs r0,#0x4    @ 081114ca 0420
    rsbs r0,r0,#0    @ 081114cc 4042
    ands r7,r0    @ 081114ce 0740
    .hword 0x4642    @ 081114d0 4246
    adds r4,r2,r7    @ 081114d2 d419
    ldr r0, lit_newlib_malloc_top_pad_152c   @ 081114d4 1548
    ldr r0,[r0,#0x0]                         @ 081114d6 0068
    adds r1,r1,r0    @ 081114d8 0918
    adds r6,r1,#0x0    @ 081114da 0e1c
    adds r6,#0x10    @ 081114dc 1036
    ldr r3, lit_newlib_malloc_sbrk_base_1530 @ 081114de 144b
    .hword 0x469a    @ 081114e0 9a46
    ldr r0,[r3,#0x0]                         @ 081114e2 1868
    movs r2,#0x1    @ 081114e4 0122
    rsbs r2,r2,#0    @ 081114e6 5242
    .hword 0x4691    @ 081114e8 9146
    cmp r0,r9                                @ 081114ea 4845
    beq LAB_081114f6                         @ 081114ec 03d0
    ldr r3, lit_newlib_malloc_grow_rounding_bias_1534 @ 081114ee 114b
    adds r6,r1,r3    @ 081114f0 ce18
    ldr r0, lit_newlib_malloc_page_align_down_mask_1538 @ 081114f2 1148
    ands r6,r0    @ 081114f4 0640
LAB_081114f6:
    ldr r0,[sp,#0x0]                         @ 081114f6 0098
    adds r1,r6,#0x0    @ 081114f8 311c
    bl wrap_sbrk_r                           @ 081114fa 01f051f8
    adds r5,r0,#0x0    @ 081114fe 051c
    cmp r5,r9                                @ 08111500 4d45
    beq LAB_081115f8                         @ 08111502 79d0
    cmp r5,r4                                @ 08111504 a542
    bcs LAB_0811150e                         @ 08111506 02d2
    ldr r0, lit_newlib_malloc_bin_state_1528 @ 08111508 0748
    cmp r8,r0                                @ 0811150a 8045
    bne LAB_081115f8                         @ 0811150c 74d1
LAB_0811150e:
    ldr r1, lit_newlib_malloc_sbrk_footprint_153c @ 0811150e 0b49
    ldr r0,[r1,#0x0]                         @ 08111510 0868
    adds r2,r0,r6    @ 08111512 8219
    str r2,[r1,#0x0]                         @ 08111514 0a60
    cmp r5,r4                                @ 08111516 a542
    bne LAB_08111540                         @ 08111518 12d1
    adds r2,r6,r7    @ 0811151a f219
    ldr r3, lit_newlib_malloc_bin_state_1528 @ 0811151c 024b
    ldr r1,[r3,#0x8]                         @ 0811151e 9968
    movs r0,#0x1    @ 08111520 0120
    orrs r2,r0    @ 08111522 0243
    str r2,[r1,#0x4]                         @ 08111524 4a60
    b LAB_081115e0                           @ 08111526 5be0
lit_newlib_malloc_bin_state_1528:
    .word  newlib_malloc_bin_state        @ 08111528 984ded09  Read the old top chunk and recognize the initial top sentinel at this base.
lit_newlib_malloc_top_pad_152c:
    .word  newlib_malloc_top_pad          @ 0811152c a451ed09  Add the configured top padding to the internal chunk-size request.
lit_newlib_malloc_sbrk_base_1530:
    .word  newlib_malloc_sbrk_base        @ 08111530 a851ed09  Use the unset value -1 to detect first growth and record the first successful break address.
lit_newlib_malloc_grow_rounding_bias_1534:
    .word  NEWLIB_MALLOC_GROW_ROUNDING_BIAS @ 08111534 0f100000  Add the minimum 16-byte top remainder and a 4095-byte rounding bias to an established heap request.
lit_newlib_malloc_page_align_down_mask_1538:
    .word  NEWLIB_MALLOC_PAGE_ALIGN_DOWN_MASK @ 08111538 00f0ffff  Clear the low 12 bits after adding the heap growth rounding bias.
lit_newlib_malloc_sbrk_footprint_153c:
    .word  newlib_malloc_sbrk_footprint   @ 0811153c b451ed09  Add the accepted growth increment and account for a gap from the previous top when present.
LAB_08111540:
    .hword 0x4653    @ 08111540 5346
    ldr r0,[r3,#0x0]                         @ 08111542 1868
    cmp r0,r9                                @ 08111544 4845
    bne LAB_0811154c                         @ 08111546 01d1
    str r5,[r3,#0x0]                         @ 08111548 1d60
    b LAB_08111552                           @ 0811154a 02e0
LAB_0811154c:
    subs r0,r5,r4    @ 0811154c 281b
    adds r0,r2,r0    @ 0811154e 1018
    str r0,[r1,#0x0]                         @ 08111550 0860
LAB_08111552:
    adds r1,r5,#0x0    @ 08111552 291c
    adds r1,#0x8    @ 08111554 0831
    movs r0,#0x7    @ 08111556 0720
    ands r1,r0    @ 08111558 0140
    cmp r1,#0x0                              @ 0811155a 0029
    beq LAB_08111566                         @ 0811155c 03d0
    movs r0,#0x8    @ 0811155e 0820
    subs r4,r0,r1    @ 08111560 441a
    adds r5,r5,r4    @ 08111562 2d19
    b LAB_08111568                           @ 08111564 00e0
LAB_08111566:
    movs r4,#0x0    @ 08111566 0024
LAB_08111568:
    adds r0,r5,r6    @ 08111568 a819
    movs r1,#0x80    @ 0811156a 8021
    lsls r1,r1,#0x5    @ 0811156c 4901
    subs r1,#0x1    @ 0811156e 0139
    ands r0,r1    @ 08111570 0840
    movs r1,#0x80    @ 08111572 8021
    lsls r1,r1,#0x5    @ 08111574 4901
    subs r0,r1,r0    @ 08111576 081a
    adds r4,r4,r0    @ 08111578 2418
    ldr r0,[sp,#0x0]                         @ 0811157a 0098
    adds r1,r4,#0x0    @ 0811157c 211c
    bl wrap_sbrk_r                           @ 0811157e 01f00ff8
    adds r2,r0,#0x0    @ 08111582 021c
    movs r0,#0x1    @ 08111584 0120
    rsbs r0,r0,#0    @ 08111586 4042
    cmp r2,r0                                @ 08111588 8242
    beq LAB_081115f8                         @ 0811158a 35d0
    ldr r1, lit_newlib_malloc_sbrk_footprint_15b0 @ 0811158c 0849
    ldr r0,[r1,#0x0]                         @ 0811158e 0868
    adds r0,r0,r4    @ 08111590 0019
    str r0,[r1,#0x0]                         @ 08111592 0860
    ldr r1, lit_newlib_malloc_bin_state_15b4 @ 08111594 0749
    str r5,[r1,#0x8]                         @ 08111596 8d60
    subs r0,r2,r5    @ 08111598 501b
    adds r2,r0,r4    @ 0811159a 0219
    movs r3,#0x1    @ 0811159c 0123
    orrs r2,r3    @ 0811159e 1a43
    str r2,[r5,#0x4]                         @ 081115a0 6a60
    cmp r8,r1                                @ 081115a2 8845
    beq LAB_081115e0                         @ 081115a4 1cd0
    cmp r7,#0xf                              @ 081115a6 0f2f
    bhi LAB_081115b8                         @ 081115a8 06d8
    str r3,[r5,#0x4]                         @ 081115aa 6b60
    b LAB_081115f8                           @ 081115ac 24e0
    .zero  0x2
lit_newlib_malloc_sbrk_footprint_15b0:
    .word  newlib_malloc_sbrk_footprint   @ 081115b0 b451ed09  Add the second break increment used to align a noncontiguous extension.
lit_newlib_malloc_bin_state_15b4:
    .word  newlib_malloc_bin_state        @ 081115b4 984ded09  Store the new top chunk pointer at allocator state offset 8.
LAB_081115b8:
    subs r7,#0xc    @ 081115b8 0c3f
    movs r0,#0x8    @ 081115ba 0820
    rsbs r0,r0,#0    @ 081115bc 4042
    ands r7,r0    @ 081115be 0740
    .hword 0x4642    @ 081115c0 4246
    ldr r0,[r2,#0x4]                         @ 081115c2 5068
    ands r0,r3    @ 081115c4 1840
    orrs r0,r7    @ 081115c6 3843
    str r0,[r2,#0x4]                         @ 081115c8 5060
    adds r1,r2,r7    @ 081115ca d119
    movs r0,#0x5    @ 081115cc 0520
    str r0,[r1,#0x4]                         @ 081115ce 4860
    str r0,[r1,#0x8]                         @ 081115d0 8860
    cmp r7,#0xf                              @ 081115d2 0f2f
    bls LAB_081115e0                         @ 081115d4 04d9
    .hword 0x4641    @ 081115d6 4146
    adds r1,#0x8    @ 081115d8 0831
    ldr r0,[sp,#0x0]                         @ 081115da 0098
    bl _free_r                               @ 081115dc fff79cfd
LAB_081115e0:
    ldr r0, lit_newlib_malloc_sbrk_footprint_1604 @ 081115e0 0848
    ldr r2, lit_newlib_malloc_peak_footprint_a_1608 @ 081115e2 094a
    ldr r1,[r0,#0x0]                         @ 081115e4 0168
    ldr r0,[r2,#0x0]                         @ 081115e6 1068
    cmp r1,r0                                @ 081115e8 8142
    bls LAB_081115ee                         @ 081115ea 00d9
    str r1,[r2,#0x0]                         @ 081115ec 1160
LAB_081115ee:
    ldr r2, lit_newlib_malloc_peak_footprint_b_160c @ 081115ee 074a
    ldr r0,[r2,#0x0]                         @ 081115f0 1068
    cmp r1,r0                                @ 081115f2 8142
    bls LAB_081115f8                         @ 081115f4 00d9
    str r1,[r2,#0x0]                         @ 081115f6 1160
LAB_081115f8:
    add sp,#0x4                              @ 081115f8 01b0
    pop {r3,r4,r5}                           @ 081115fa 38bc
    .hword 0x4698    @ 081115fc 9846
    .hword 0x46a1    @ 081115fe a146
    .hword 0x46aa    @ 08111600 aa46
    pop {r4,r5,r6,r7,pc}                     @ 08111602 f0bd
lit_newlib_malloc_sbrk_footprint_1604:
    .word  newlib_malloc_sbrk_footprint   @ 08111604 b451ed09  Read the current footprint for both high-water comparisons.
lit_newlib_malloc_peak_footprint_a_1608:
    .word  newlib_malloc_peak_footprint_a @ 08111608 ac51ed09  Update the first high-water counter when the current footprint exceeds it.
lit_newlib_malloc_peak_footprint_b_160c:
    .word  newlib_malloc_peak_footprint_b @ 0811160c b051ed09  Update the second high-water counter when the current footprint exceeds it.

@ Round the request to an aligned internal chunk size with a 16-byte minimum. Search small or size-selected bins, the last remainder, and nonempty bin groups before splitting the top chunk. Grow the heap when needed. Return the payload address after the eight-byte header, or NULL if space is still insufficient.
_malloc_r:
    push {r4,r5,r6,r7,lr}                    @ 08111610 f0b5
    .hword 0x4657    @ 08111612 5746
    .hword 0x464e    @ 08111614 4e46
    .hword 0x4645    @ 08111616 4546
    push {r5,r6,r7}                          @ 08111618 e0b4
    sub sp,#0x8                              @ 0811161a 82b0
    str r0,[sp,#0x0]                         @ 0811161c 0090
    adds r1,#0xb    @ 0811161e 0b31
    cmp r1,#0x16                             @ 08111620 1629
    ble LAB_08111632                         @ 08111622 06dd
    movs r0,#0x8    @ 08111624 0820
    rsbs r0,r0,#0    @ 08111626 4042
    .hword 0x4680    @ 08111628 8046
    .hword 0x4642    @ 0811162a 4246
    ands r2,r1    @ 0811162c 0a40
    .hword 0x4690    @ 0811162e 9046
    b LAB_08111636                           @ 08111630 01e0
LAB_08111632:
    movs r3,#0x10    @ 08111632 1023
    .hword 0x4698    @ 08111634 9846
LAB_08111636:
    ldr r0,[sp,#0x0]                         @ 08111636 0098
    bl stub_malloc_lock                      @ 08111638 00f0caf9
    ldr r0, lit_newlib_malloc_small_request_fast_path_limit_167c @ 0811163c 0f48
    cmp r8,r0                                @ 0811163e 8045
    bhi LAB_0811168a                         @ 08111640 23d8
    .hword 0x4644    @ 08111642 4446
    lsrs r4,r4,#0x3    @ 08111644 e408
    .hword 0x46a4    @ 08111646 a446
    ldr r0, lit_newlib_malloc_bin_state_1680 @ 08111648 0d48
    .hword 0x4647    @ 0811164a 4746
    adds r2,r7,r0    @ 0811164c 3a18
    ldr r5,[r2,#0xc]                         @ 0811164e d568
    cmp r5,r2                                @ 08111650 9542
    bne LAB_0811165e                         @ 08111652 04d1
    adds r2,r5,#0x0    @ 08111654 2a1c
    adds r2,#0x8    @ 08111656 0832
    ldr r5,[r2,#0xc]                         @ 08111658 d568
    cmp r5,r2                                @ 0811165a 9542
    beq LAB_08111684                         @ 0811165c 12d0
LAB_0811165e:
    ldr r2,[r5,#0x4]                         @ 0811165e 6a68
    movs r0,#0x4    @ 08111660 0420
    rsbs r0,r0,#0    @ 08111662 4042
    ands r2,r0    @ 08111664 0240
    ldr r6,[r5,#0xc]                         @ 08111666 ee68
    ldr r4,[r5,#0x8]                         @ 08111668 ac68
    str r6,[r4,#0xc]                         @ 0811166a e660
    str r4,[r6,#0x8]                         @ 0811166c b460
    adds r2,r5,r2    @ 0811166e aa18
    ldr r0,[r2,#0x4]                         @ 08111670 5068
    movs r1,#0x1    @ 08111672 0121
    orrs r0,r1    @ 08111674 0843
    str r0,[r2,#0x4]                         @ 08111676 5060
    b LAB_081119b6                           @ 08111678 9de1
    .zero  0x2
lit_newlib_malloc_small_request_fast_path_limit_167c:
    .word  NEWLIB_MALLOC_SMALL_REQUEST_FAST_PATH_LIMIT @ 0811167c f7010000  Use the two-bin fast path when the aligned internal request is at most 0x1f7.
lit_newlib_malloc_bin_state_1680:
    .word  newlib_malloc_bin_state        @ 08111680 984ded09  Find the exact and next small-bin sentinels from the allocator state.
LAB_08111684:
    movs r0,#0x2    @ 08111684 0220
    add r12,r0                               @ 08111686 8444
    b LAB_08111736                           @ 08111688 55e0
LAB_0811168a:
    .hword 0x4642    @ 0811168a 4246
    lsrs r1,r2,#0x9    @ 0811168c 510a
    cmp r1,#0x0                              @ 0811168e 0029
    bne LAB_08111696                         @ 08111690 01d1
    lsrs r2,r2,#0x3    @ 08111692 d208
    b LAB_081116e6                           @ 08111694 27e0
LAB_08111696:
    cmp r1,#0x4                              @ 08111696 0429
    bhi LAB_081116a4                         @ 08111698 04d8
    .hword 0x4643    @ 0811169a 4346
    lsrs r0,r3,#0x6    @ 0811169c 9809
    adds r0,#0x38    @ 0811169e 3830
    .hword 0x4684    @ 081116a0 8446
    b LAB_081116e8                           @ 081116a2 21e0
LAB_081116a4:
    cmp r1,#0x14                             @ 081116a4 1429
    bhi LAB_081116ae                         @ 081116a6 02d8
    adds r1,#0x5b    @ 081116a8 5b31
    .hword 0x468c    @ 081116aa 8c46
    b LAB_081116e8                           @ 081116ac 1ce0
LAB_081116ae:
    cmp r1,#0x54                             @ 081116ae 5429
    bhi LAB_081116bc                         @ 081116b0 04d8
    .hword 0x4644    @ 081116b2 4446
    lsrs r0,r4,#0xc    @ 081116b4 200b
    adds r0,#0x6e    @ 081116b6 6e30
    .hword 0x4684    @ 081116b8 8446
    b LAB_081116e8                           @ 081116ba 15e0
LAB_081116bc:
    movs r0,#0xaa    @ 081116bc aa20
    lsls r0,r0,#0x1    @ 081116be 4000
    cmp r1,r0                                @ 081116c0 8142
    bhi LAB_081116ce                         @ 081116c2 04d8
    .hword 0x4647    @ 081116c4 4746
    lsrs r0,r7,#0xf    @ 081116c6 f80b
    adds r0,#0x77    @ 081116c8 7730
    .hword 0x4684    @ 081116ca 8446
    b LAB_081116e8                           @ 081116cc 0ce0
LAB_081116ce:
    ldr r0, lit_newlib_malloc_bin_high_bucket_limit_16e0 @ 081116ce 0448
    cmp r1,r0                                @ 081116d0 8142
    bhi LAB_081116e4                         @ 081116d2 07d8
    .hword 0x4641    @ 081116d4 4146
    lsrs r0,r1,#0x12    @ 081116d6 880c
    adds r0,#0x7c    @ 081116d8 7c30
    .hword 0x4684    @ 081116da 8446
    b LAB_081116e8                           @ 081116dc 04e0
    .zero  0x2
lit_newlib_malloc_bin_high_bucket_limit_16e0:
    .word  NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT @ 081116e0 54050000  Compare internal request size shifted right 9 before choosing the final size-derived bin.
LAB_081116e4:
    movs r2,#0x7e    @ 081116e4 7e22
LAB_081116e6:
    .hword 0x4694    @ 081116e6 9446
LAB_081116e8:
    .hword 0x4663    @ 081116e8 6346
    lsls r0,r3,#0x3    @ 081116ea d800
    ldr r1, lit_newlib_malloc_bin_state_170c @ 081116ec 0749
    adds r4,r0,r1    @ 081116ee 4418
    ldr r5,[r4,#0xc]                         @ 081116f0 e568
    cmp r5,r4                                @ 081116f2 a542
    beq LAB_08111732                         @ 081116f4 1dd0
    ldr r1,[r5,#0x4]                         @ 081116f6 6968
    movs r0,#0x4    @ 081116f8 0420
    rsbs r0,r0,#0    @ 081116fa 4042
    ands r1,r0    @ 081116fc 0140
    .hword 0x4647    @ 081116fe 4746
    subs r3,r1,r7    @ 08111700 cb1b
    cmp r3,#0xf                              @ 08111702 0f2b
    ble LAB_08111710                         @ 08111704 04dd
    adds r0,#0x3    @ 08111706 0330
    add r12,r0                               @ 08111708 8444
    b LAB_08111732                           @ 0811170a 12e0
lit_newlib_malloc_bin_state_170c:
    .word  newlib_malloc_bin_state        @ 0811170c 984ded09  Find the requested size bin from the allocator base and inspect its backward links.
LAB_08111710:
    cmp r3,#0x0                              @ 08111710 002b
    blt LAB_08111716                         @ 08111712 00db
    b LAB_08111950                           @ 08111714 1ce1
LAB_08111716:
    ldr r5,[r5,#0xc]                         @ 08111716 ed68
    cmp r5,r4                                @ 08111718 a542
    beq LAB_08111732                         @ 0811171a 0ad0
    ldr r1,[r5,#0x4]                         @ 0811171c 6968
    movs r0,#0x4    @ 0811171e 0420
    rsbs r0,r0,#0    @ 08111720 4042
    ands r1,r0    @ 08111722 0140
    .hword 0x4642    @ 08111724 4246
    subs r3,r1,r2    @ 08111726 8b1a
    cmp r3,#0xf                              @ 08111728 0f2b
    ble LAB_08111710                         @ 0811172a f1dd
    movs r3,#0x1    @ 0811172c 0123
    rsbs r3,r3,#0    @ 0811172e 5b42
    add r12,r3                               @ 08111730 9c44
LAB_08111732:
    movs r4,#0x1    @ 08111732 0124
    add r12,r4                               @ 08111734 a444
LAB_08111736:
    ldr r0, lit_newlib_malloc_remainder_bin_1774 @ 08111736 0f48
    ldr r5,[r0,#0x8]                         @ 08111738 8568
    .hword 0x4682    @ 0811173a 8246
    cmp r5,r10                               @ 0811173c 5545
    bne LAB_08111742                         @ 0811173e 00d1
    b LAB_08111844                           @ 08111740 80e0
LAB_08111742:
    ldr r1,[r5,#0x4]                         @ 08111742 6968
    movs r0,#0x4    @ 08111744 0420
    rsbs r0,r0,#0    @ 08111746 4042
    ands r1,r0    @ 08111748 0140
    .hword 0x4647    @ 0811174a 4746
    subs r3,r1,r7    @ 0811174c cb1b
    cmp r3,#0xf                              @ 0811174e 0f2b
    ble LAB_08111778                         @ 08111750 12dd
    adds r2,r5,r7    @ 08111752 ea19
    movs r1,#0x1    @ 08111754 0121
    adds r0,r7,#0x0    @ 08111756 381c
    orrs r0,r1    @ 08111758 0843
    str r0,[r5,#0x4]                         @ 0811175a 6860
    .hword 0x4654    @ 0811175c 5446
    str r2,[r4,#0xc]                         @ 0811175e e260
    str r2,[r4,#0x8]                         @ 08111760 a260
    str r4,[r2,#0xc]                         @ 08111762 d460
    str r4,[r2,#0x8]                         @ 08111764 9460
    adds r0,r3,#0x0    @ 08111766 181c
    orrs r0,r1    @ 08111768 0843
    str r0,[r2,#0x4]                         @ 0811176a 5060
    adds r0,r2,r3    @ 0811176c d018
    str r3,[r0,#0x0]                         @ 0811176e 0360
    b LAB_081119b6                           @ 08111770 21e1
    .zero  0x2
lit_newlib_malloc_remainder_bin_1774:
    .word  newlib_malloc_bin_state + 8    @ 08111774 a04ded09  Access the last-remainder bin sentinel at allocator base plus 8.
LAB_08111778:
    .hword 0x4657    @ 08111778 5746
    str r7,[r7,#0xc]                         @ 0811177a ff60
    str r7,[r7,#0x8]                         @ 0811177c bf60
    cmp r3,#0x0                              @ 0811177e 002b
    blt LAB_0811178e                         @ 08111780 05db
    adds r2,r5,r1    @ 08111782 6a18
    ldr r0,[r2,#0x4]                         @ 08111784 5068
    movs r1,#0x1    @ 08111786 0121
    orrs r0,r1    @ 08111788 0843
    str r0,[r2,#0x4]                         @ 0811178a 5060
    b LAB_081119b6                           @ 0811178c 13e1
LAB_0811178e:
    ldr r0, lit_newlib_malloc_small_bin_size_limit_17b0 @ 0811178e 0848
    cmp r1,r0                                @ 08111790 8142
    bhi LAB_081117b4                         @ 08111792 0fd8
    lsrs r2,r1,#0x3    @ 08111794 ca08
    .hword 0x4653    @ 08111796 5346
    subs r3,#0x8    @ 08111798 083b
    adds r0,r2,#0x0    @ 0811179a 101c
    asrs r0,r0,#0x2    @ 0811179c 8010
    movs r1,#0x1    @ 0811179e 0121
    lsls r1,r0    @ 081117a0 8140
    ldr r0,[r3,#0x4]                         @ 081117a2 5868
    orrs r0,r1    @ 081117a4 0843
    str r0,[r3,#0x4]                         @ 081117a6 5860
    lsls r0,r2,#0x3    @ 081117a8 d000
    adds r6,r0,r3    @ 081117aa c618
    ldr r4,[r6,#0x8]                         @ 081117ac b468
    b LAB_0811183c                           @ 081117ae 45e0
lit_newlib_malloc_small_bin_size_limit_17b0:
    .word  NEWLIB_MALLOC_SMALL_BIN_SIZE_LIMIT @ 081117b0 ff010000  Choose small-bin insertion for a last remainder of size at most 0x1ff.
LAB_081117b4:
    lsrs r2,r1,#0x9    @ 081117b4 4a0a
    cmp r2,#0x0                              @ 081117b6 002a
    bne LAB_081117be                         @ 081117b8 01d1
    lsrs r2,r1,#0x3    @ 081117ba ca08
    b LAB_08111802                           @ 081117bc 21e0
LAB_081117be:
    cmp r2,#0x4                              @ 081117be 042a
    bhi LAB_081117ca                         @ 081117c0 03d8
    lsrs r0,r1,#0x6    @ 081117c2 8809
    adds r2,r0,#0x0    @ 081117c4 021c
    adds r2,#0x38    @ 081117c6 3832
    b LAB_08111802                           @ 081117c8 1be0
LAB_081117ca:
    cmp r2,#0x14                             @ 081117ca 142a
    bhi LAB_081117d2                         @ 081117cc 01d8
    adds r2,#0x5b    @ 081117ce 5b32
    b LAB_08111802                           @ 081117d0 17e0
LAB_081117d2:
    cmp r2,#0x54                             @ 081117d2 542a
    bhi LAB_081117de                         @ 081117d4 03d8
    lsrs r0,r1,#0xc    @ 081117d6 080b
    adds r2,r0,#0x0    @ 081117d8 021c
    adds r2,#0x6e    @ 081117da 6e32
    b LAB_08111802                           @ 081117dc 11e0
LAB_081117de:
    movs r0,#0xaa    @ 081117de aa20
    lsls r0,r0,#0x1    @ 081117e0 4000
    cmp r2,r0                                @ 081117e2 8242
    bhi LAB_081117ee                         @ 081117e4 03d8
    lsrs r0,r1,#0xf    @ 081117e6 c80b
    adds r2,r0,#0x0    @ 081117e8 021c
    adds r2,#0x77    @ 081117ea 7732
    b LAB_08111802                           @ 081117ec 09e0
LAB_081117ee:
    ldr r0, lit_newlib_malloc_bin_high_bucket_limit_17fc @ 081117ee 0348
    cmp r2,r0                                @ 081117f0 8242
    bhi LAB_08111800                         @ 081117f2 05d8
    lsrs r0,r1,#0x12    @ 081117f4 880c
    adds r2,r0,#0x0    @ 081117f6 021c
    adds r2,#0x7c    @ 081117f8 7c32
    b LAB_08111802                           @ 081117fa 02e0
lit_newlib_malloc_bin_high_bucket_limit_17fc:
    .word  NEWLIB_MALLOC_BIN_HIGH_BUCKET_LIMIT @ 081117fc 54050000  Compare the last-remainder size shifted right 9 before choosing its final size-derived bin.
LAB_08111800:
    movs r2,#0x7e    @ 08111800 7e22
LAB_08111802:
    lsls r0,r2,#0x3    @ 08111802 d000
    ldr r3, lit_newlib_malloc_bin_state_1820 @ 08111804 064b
    adds r6,r0,r3    @ 08111806 c618
    ldr r4,[r6,#0x8]                         @ 08111808 b468
    cmp r4,r6                                @ 0811180a b442
    bne LAB_08111824                         @ 0811180c 0ad1
    adds r0,r2,#0x0    @ 0811180e 101c
    asrs r0,r0,#0x2    @ 08111810 8010
    movs r1,#0x1    @ 08111812 0121
    lsls r1,r0    @ 08111814 8140
    ldr r7, lit_newlib_malloc_bin_state_1820 @ 08111816 024f
    ldr r0,[r7,#0x4]                         @ 08111818 7868
    orrs r0,r1    @ 0811181a 0843
    str r0,[r7,#0x4]                         @ 0811181c 7860
    b LAB_0811183c                           @ 0811181e 0de0
lit_newlib_malloc_bin_state_1820:
    .word  newlib_malloc_bin_state        @ 08111820 984ded09  Find the large-bin insertion sentinel and mark its group if it was empty.
LAB_08111824:
    ldr r0,[r4,#0x4]                         @ 08111824 6068
    movs r2,#0x4    @ 08111826 0422
    rsbs r2,r2,#0    @ 08111828 5242
    b LAB_08111834                           @ 0811182a 03e0
LAB_0811182c:
    ldr r4,[r4,#0x8]                         @ 0811182c a468
    cmp r4,r6                                @ 0811182e b442
    beq LAB_0811183a                         @ 08111830 03d0
    ldr r0,[r4,#0x4]                         @ 08111832 6068
LAB_08111834:
    ands r0,r2    @ 08111834 1040
    cmp r1,r0                                @ 08111836 8142
    bcc LAB_0811182c                         @ 08111838 f8d3
LAB_0811183a:
    ldr r6,[r4,#0xc]                         @ 0811183a e668
LAB_0811183c:
    str r6,[r5,#0xc]                         @ 0811183c ee60
    str r4,[r5,#0x8]                         @ 0811183e ac60
    str r5,[r6,#0x8]                         @ 08111840 b560
    str r5,[r4,#0xc]                         @ 08111842 e560
LAB_08111844:
    .hword 0x4660    @ 08111844 6046
    cmp r0,#0x0                              @ 08111846 0028
    bge LAB_0811184c                         @ 08111848 00da
    adds r0,#0x3    @ 0811184a 0330
LAB_0811184c:
    asrs r0,r0,#0x2    @ 0811184c 8010
    movs r6,#0x1    @ 0811184e 0126
    lsls r6,r0    @ 08111850 8640
    ldr r0, lit_newlib_malloc_bin_state_1870 @ 08111852 0748
    ldr r1,[r0,#0x4]                         @ 08111854 4168
    cmp r6,r1                                @ 08111856 8e42
    bhi LAB_0811190e                         @ 08111858 59d8
    adds r0,r6,#0x0    @ 0811185a 301c
    ands r0,r1    @ 0811185c 0840
    cmp r0,#0x0                              @ 0811185e 0028
    bne LAB_08111882                         @ 08111860 0fd1
    movs r0,#0x4    @ 08111862 0420
    rsbs r0,r0,#0    @ 08111864 4042
    .hword 0x4662    @ 08111866 6246
    ands r0,r2    @ 08111868 1040
    adds r0,#0x4    @ 0811186a 0430
    .hword 0x4684    @ 0811186c 8446
    b LAB_08111878                           @ 0811186e 03e0
lit_newlib_malloc_bin_state_1870:
    .word  newlib_malloc_bin_state        @ 08111870 984ded09  Read the bitmap of nonempty groups of four bins from allocator state offset 4.
LAB_08111874:
    movs r3,#0x4    @ 08111874 0423
    add r12,r3                               @ 08111876 9c44
LAB_08111878:
    lsls r6,r6,#0x1    @ 08111878 7600
    adds r0,r6,#0x0    @ 0811187a 301c
    ands r0,r1    @ 0811187c 0840
    cmp r0,#0x0                              @ 0811187e 0028
    beq LAB_08111874                         @ 08111880 f8d0
LAB_08111882:
    ldr r4, lit_newlib_malloc_bin_state_1900 @ 08111882 1f4c
    .hword 0x46a1    @ 08111884 a146
LAB_08111886:
    .hword 0x4667    @ 08111886 6746
    str r7,[sp,#0x4]                         @ 08111888 0197
    .hword 0x4661    @ 0811188a 6146
    lsls r0,r1,#0x3    @ 0811188c c800
    .hword 0x464b    @ 0811188e 4b46
    adds r2,r0,r3    @ 08111890 c218
    adds r4,r2,#0x0    @ 08111892 141c
LAB_08111894:
    ldr r5,[r4,#0xc]                         @ 08111894 e568
    cmp r5,r4                                @ 08111896 a542
    beq LAB_081118b4                         @ 08111898 0cd0
    movs r0,#0x4    @ 0811189a 0420
    rsbs r0,r0,#0    @ 0811189c 4042
LAB_0811189e:
    ldr r1,[r5,#0x4]                         @ 0811189e 6968
    ands r1,r0    @ 081118a0 0140
    .hword 0x4647    @ 081118a2 4746
    subs r3,r1,r7    @ 081118a4 cb1b
    cmp r3,#0xf                              @ 081118a6 0f2b
    bgt LAB_08111964                         @ 081118a8 5cdc
    cmp r3,#0x0                              @ 081118aa 002b
    bge LAB_0811198c                         @ 081118ac 6eda
    ldr r5,[r5,#0xc]                         @ 081118ae ed68
    cmp r5,r4                                @ 081118b0 a542
    bne LAB_0811189e                         @ 081118b2 f4d1
LAB_081118b4:
    adds r4,#0x8    @ 081118b4 0834
    movs r0,#0x1    @ 081118b6 0120
    add r12,r0                               @ 081118b8 8444
    .hword 0x4660    @ 081118ba 6046
    movs r1,#0x3    @ 081118bc 0321
    ands r0,r1    @ 081118be 0840
    cmp r0,#0x0                              @ 081118c0 0028
    bne LAB_08111894                         @ 081118c2 e7d1
LAB_081118c4:
    ldr r0,[sp,#0x4]                         @ 081118c4 0198
    ands r0,r1    @ 081118c6 0840
    cmp r0,#0x0                              @ 081118c8 0028
    beq LAB_08111904                         @ 081118ca 1bd0
    ldr r3,[sp,#0x4]                         @ 081118cc 019b
    subs r3,#0x1    @ 081118ce 013b
    str r3,[sp,#0x4]                         @ 081118d0 0193
    subs r2,#0x8    @ 081118d2 083a
    ldr r0,[r2,#0x8]                         @ 081118d4 9068
    cmp r0,r2                                @ 081118d6 9042
    beq LAB_081118c4                         @ 081118d8 f4d0
LAB_081118da:
    lsls r6,r6,#0x1    @ 081118da 7600
    .hword 0x464c    @ 081118dc 4c46
    ldr r1,[r4,#0x4]                         @ 081118de 6168
    cmp r6,r1                                @ 081118e0 8e42
    bhi LAB_0811190e                         @ 081118e2 14d8
    cmp r6,#0x0                              @ 081118e4 002e
    beq LAB_0811190e                         @ 081118e6 12d0
    adds r0,r6,#0x0    @ 081118e8 301c
    ands r0,r1    @ 081118ea 0840
    cmp r0,#0x0                              @ 081118ec 0028
    bne LAB_08111886                         @ 081118ee cad1
LAB_081118f0:
    movs r7,#0x4    @ 081118f0 0427
    add r12,r7                               @ 081118f2 bc44
    lsls r6,r6,#0x1    @ 081118f4 7600
    adds r0,r6,#0x0    @ 081118f6 301c
    ands r0,r1    @ 081118f8 0840
    cmp r0,#0x0                              @ 081118fa 0028
    beq LAB_081118f0                         @ 081118fc f8d0
    b LAB_08111886                           @ 081118fe c2e7
lit_newlib_malloc_bin_state_1900:
    .word  newlib_malloc_bin_state        @ 08111900 984ded09  Walk bin groups from this base and clear stale bits for fully empty groups.
LAB_08111904:
    .hword 0x4649    @ 08111904 4946
    ldr r0,[r1,#0x4]                         @ 08111906 4868
    bics r0,r6    @ 08111908 b043
    str r0,[r1,#0x4]                         @ 0811190a 4860
    b LAB_081118da                           @ 0811190c e5e7
LAB_0811190e:
    ldr r2, lit_newlib_malloc_bin_state_194c @ 0811190e 0f4a
    ldr r0,[r2,#0x8]                         @ 08111910 9068
    ldr r0,[r0,#0x4]                         @ 08111912 4068
    movs r4,#0x4    @ 08111914 0424
    rsbs r4,r4,#0    @ 08111916 6442
    ands r0,r4    @ 08111918 2040
    .hword 0x4647    @ 0811191a 4746
    subs r3,r0,r7    @ 0811191c c31b
    cmp r0,r8                                @ 0811191e 4045
    bcc LAB_08111926                         @ 08111920 01d3
    cmp r3,#0xf                              @ 08111922 0f2b
    bgt LAB_081119a0                         @ 08111924 3cdc
LAB_08111926:
    ldr r0,[sp,#0x0]                         @ 08111926 0098
    .hword 0x4641    @ 08111928 4146
    bl grow_heap_via_sbrk                    @ 0811192a fff7c3fd
    ldr r1, lit_newlib_malloc_bin_state_194c @ 0811192e 0749
    ldr r0,[r1,#0x8]                         @ 08111930 8868
    ldr r0,[r0,#0x4]                         @ 08111932 4068
    ands r0,r4    @ 08111934 2040
    .hword 0x4642    @ 08111936 4246
    subs r3,r0,r2    @ 08111938 831a
    cmp r0,r8                                @ 0811193a 4045
    bcc LAB_08111942                         @ 0811193c 01d3
    cmp r3,#0xf                              @ 0811193e 0f2b
    bgt LAB_081119a0                         @ 08111940 2edc
LAB_08111942:
    ldr r0,[sp,#0x0]                         @ 08111942 0098
    bl stub_malloc_unlock                    @ 08111944 00f046f8
    movs r0,#0x0    @ 08111948 0020
    b LAB_081119c0                           @ 0811194a 39e0
lit_newlib_malloc_bin_state_194c:
    .word  newlib_malloc_bin_state        @ 0811194c 984ded09  Read top chunk size before and after requesting more heap space.
LAB_08111950:
    ldr r6,[r5,#0xc]                         @ 08111950 ee68
    ldr r4,[r5,#0x8]                         @ 08111952 ac68
    str r6,[r4,#0xc]                         @ 08111954 e660
    str r4,[r6,#0x8]                         @ 08111956 b460
    adds r2,r5,r1    @ 08111958 6a18
    ldr r0,[r2,#0x4]                         @ 0811195a 5068
    movs r1,#0x1    @ 0811195c 0121
    orrs r0,r1    @ 0811195e 0843
    str r0,[r2,#0x4]                         @ 08111960 5060
    b LAB_081119b6                           @ 08111962 28e0
LAB_08111964:
    .hword 0x4644    @ 08111964 4446
    adds r2,r5,r4    @ 08111966 2a19
    movs r1,#0x1    @ 08111968 0121
    orrs r4,r1    @ 0811196a 0c43
    str r4,[r5,#0x4]                         @ 0811196c 6c60
    ldr r6,[r5,#0xc]                         @ 0811196e ee68
    ldr r4,[r5,#0x8]                         @ 08111970 ac68
    str r6,[r4,#0xc]                         @ 08111972 e660
    str r4,[r6,#0x8]                         @ 08111974 b460
    .hword 0x4657    @ 08111976 5746
    str r2,[r7,#0xc]                         @ 08111978 fa60
    str r2,[r7,#0x8]                         @ 0811197a ba60
    str r7,[r2,#0xc]                         @ 0811197c d760
    str r7,[r2,#0x8]                         @ 0811197e 9760
    adds r0,r3,#0x0    @ 08111980 181c
    orrs r0,r1    @ 08111982 0843
    str r0,[r2,#0x4]                         @ 08111984 5060
    adds r0,r2,r3    @ 08111986 d018
    str r3,[r0,#0x0]                         @ 08111988 0360
    b LAB_081119b6                           @ 0811198a 14e0
LAB_0811198c:
    adds r2,r5,r1    @ 0811198c 6a18
    ldr r0,[r2,#0x4]                         @ 0811198e 5068
    movs r1,#0x1    @ 08111990 0121
    orrs r0,r1    @ 08111992 0843
    str r0,[r2,#0x4]                         @ 08111994 5060
    ldr r6,[r5,#0xc]                         @ 08111996 ee68
    ldr r4,[r5,#0x8]                         @ 08111998 ac68
    str r6,[r4,#0xc]                         @ 0811199a e660
    str r4,[r6,#0x8]                         @ 0811199c b460
    b LAB_081119b6                           @ 0811199e 0ae0
LAB_081119a0:
    ldr r2, lit_newlib_malloc_bin_state_19cc @ 081119a0 0a4a
    ldr r5,[r2,#0x8]                         @ 081119a2 9568
    movs r1,#0x1    @ 081119a4 0121
    .hword 0x4640    @ 081119a6 4046
    orrs r0,r1    @ 081119a8 0843
    str r0,[r5,#0x4]                         @ 081119aa 6860
    .hword 0x4644    @ 081119ac 4446
    adds r0,r5,r4    @ 081119ae 2819
    str r0,[r2,#0x8]                         @ 081119b0 9060
    orrs r3,r1    @ 081119b2 0b43
    str r3,[r0,#0x4]                         @ 081119b4 4360
LAB_081119b6:
    ldr r0,[sp,#0x0]                         @ 081119b6 0098
    bl stub_malloc_unlock                    @ 081119b8 00f00cf8
    adds r0,r5,#0x0    @ 081119bc 281c
    adds r0,#0x8    @ 081119be 0830
LAB_081119c0:
    add sp,#0x8                              @ 081119c0 02b0
    pop {r3,r4,r5}                           @ 081119c2 38bc
    .hword 0x4698    @ 081119c4 9846
    .hword 0x46a1    @ 081119c6 a146
    .hword 0x46aa    @ 081119c8 aa46
    pop {r4,r5,r6,r7,pc}                     @ 081119ca f0bd
lit_newlib_malloc_bin_state_19cc:
    .word  newlib_malloc_bin_state        @ 081119cc 984ded09  Split the selected allocation from the top chunk and update its pointer.

@ Return immediately without altering memory or acquiring a lock. Called at entry to allocator operations.
stub_malloc_lock:
    bx lr                                    @ 081119d0 7047
    .zero  0x2

@ Return immediately without altering memory or releasing a lock. Paired with stub_malloc_lock at allocator exits.
stub_malloc_unlock:
    bx lr                                    @ 081119d4 7047
    .zero  0x2

@ Get a Bigint of class k from the reentrancy record freelist, creating the freelist when needed. Reuse its first node or allocate zeroed storage for a header and 1 << k limbs. Reset the sign and used limb count. Return NULL if storage allocation fails.
_Balloc:
    push {r4,r5,r6,lr}                       @ 081119d8 70b5
    adds r4,r0,#0x0    @ 081119da 041c
    adds r6,r1,#0x0    @ 081119dc 0e1c
    ldr r0,[r4,#0x4c]                        @ 081119de e06c
    cmp r0,#0x0                              @ 081119e0 0028
    bne LAB_081119f4                         @ 081119e2 07d1
    adds r0,r4,#0x0    @ 081119e4 201c
    movs r1,#0x4    @ 081119e6 0421
    movs r2,#0x10    @ 081119e8 1022
    bl _calloc_r                             @ 081119ea 01f09bf8
    str r0,[r4,#0x4c]                        @ 081119ee e064
    cmp r0,#0x0                              @ 081119f0 0028
    beq LAB_08111a1c                         @ 081119f2 13d0
LAB_081119f4:
    ldr r1,[r4,#0x4c]                        @ 081119f4 e16c
    lsls r0,r6,#0x2    @ 081119f6 b000
    adds r2,r0,r1    @ 081119f8 4218
    ldr r1,[r2,#0x0]                         @ 081119fa 1168
    cmp r1,#0x0                              @ 081119fc 0029
    beq LAB_08111a06                         @ 081119fe 02d0
    ldr r0,[r1,#0x0]                         @ 08111a00 0868
    str r0,[r2,#0x0]                         @ 08111a02 1060
    b LAB_08111a24                           @ 08111a04 0ee0
LAB_08111a06:
    movs r5,#0x1    @ 08111a06 0125
    lsls r5,r6    @ 08111a08 b540
    lsls r2,r5,#0x2    @ 08111a0a aa00
    adds r2,#0x14    @ 08111a0c 1432
    adds r0,r4,#0x0    @ 08111a0e 201c
    movs r1,#0x1    @ 08111a10 0121
    bl _calloc_r                             @ 08111a12 01f087f8
    adds r1,r0,#0x0    @ 08111a16 011c
    cmp r1,#0x0                              @ 08111a18 0029
    bne LAB_08111a20                         @ 08111a1a 01d1
LAB_08111a1c:
    movs r0,#0x0    @ 08111a1c 0020
    b LAB_08111a2c                           @ 08111a1e 05e0
LAB_08111a20:
    str r6,[r1,#0x4]                         @ 08111a20 4e60
    str r5,[r1,#0x8]                         @ 08111a22 8d60
LAB_08111a24:
    movs r0,#0x0    @ 08111a24 0020
    str r0,[r1,#0x10]                        @ 08111a26 0861
    str r0,[r1,#0xc]                         @ 08111a28 c860
    adds r0,r1,#0x0    @ 08111a2a 081c
LAB_08111a2c:
    pop {r4,r5,r6,pc}                        @ 08111a2c 70bd
    .zero  0x2

@ Return a non-null Bigint to the head of the reentrancy record freelist indexed by its size class.
_Bfree:
    adds r3,r0,#0x0    @ 08111a30 031c
    adds r2,r1,#0x0    @ 08111a32 0a1c
    cmp r2,#0x0                              @ 08111a34 002a
    beq LAB_08111a46                         @ 08111a36 06d0
    ldr r0,[r2,#0x4]                         @ 08111a38 5068
    ldr r1,[r3,#0x4c]                        @ 08111a3a d96c
    lsls r0,r0,#0x2    @ 08111a3c 8000
    adds r0,r0,r1    @ 08111a3e 4018
    ldr r1,[r0,#0x0]                         @ 08111a40 0168
    str r1,[r2,#0x0]                         @ 08111a42 1160
    str r2,[r0,#0x0]                         @ 08111a44 0260
LAB_08111a46:
    bx lr                                    @ 08111a46 7047

@ Multiply the used Bigint limbs by the scalar in r2 and add the initial carry in r3. Append a nonzero final carry. If another limb is needed beyond capacity, move the value to the next size class and recycle the old Bigint.
_multadd:
    push {r4,r5,r6,r7,lr}                    @ 08111a48 f0b5
    .hword 0x464f    @ 08111a4a 4f46
    .hword 0x4646    @ 08111a4c 4646
    push {r6,r7}                             @ 08111a4e c0b4
    .hword 0x4681    @ 08111a50 8146
    adds r5,r1,#0x0    @ 08111a52 0d1c
    adds r4,r2,#0x0    @ 08111a54 141c
    .hword 0x4698    @ 08111a56 9846
    ldr r6,[r5,#0x10]                        @ 08111a58 2e69
    adds r3,r5,#0x0    @ 08111a5a 2b1c
    adds r3,#0x14    @ 08111a5c 1433
    movs r7,#0x0    @ 08111a5e 0027
    ldr r0, lit_newlib_multadd_low_half_mask_1adc @ 08111a60 1e48
    .hword 0x4684    @ 08111a62 8446
LAB_08111a64:
    ldr r1,[r3,#0x0]                         @ 08111a64 1968
    adds r0,r1,#0x0    @ 08111a66 081c
    .hword 0x4662    @ 08111a68 6246
    ands r0,r2    @ 08111a6a 1040
    adds r2,r0,#0x0    @ 08111a6c 021c
    muls r2,r4    @ 08111a6e 6243
    add r2,r8                                @ 08111a70 4244
    lsrs r1,r1,#0x10    @ 08111a72 090c
    adds r0,r1,#0x0    @ 08111a74 081c
    muls r0,r4    @ 08111a76 6043
    lsrs r1,r2,#0x10    @ 08111a78 110c
    adds r0,r0,r1    @ 08111a7a 4018
    lsrs r1,r0,#0x10    @ 08111a7c 010c
    .hword 0x4688    @ 08111a7e 8846
    lsls r0,r0,#0x10    @ 08111a80 0004
    .hword 0x4661    @ 08111a82 6146
    ands r2,r1    @ 08111a84 0a40
    adds r0,r0,r2    @ 08111a86 8018
    stmia r3!,{r0}                           @ 08111a88 01c3
    adds r7,#0x1    @ 08111a8a 0137
    cmp r7,r6                                @ 08111a8c b742
    blt LAB_08111a64                         @ 08111a8e e9db
    .hword 0x4642    @ 08111a90 4246
    cmp r2,#0x0                              @ 08111a92 002a
    beq LAB_08111ad2                         @ 08111a94 1dd0
    ldr r0,[r5,#0x8]                         @ 08111a96 a868
    cmp r6,r0                                @ 08111a98 8642
    blt LAB_08111ac2                         @ 08111a9a 12db
    ldr r1,[r5,#0x4]                         @ 08111a9c 6968
    adds r1,#0x1    @ 08111a9e 0131
    .hword 0x4648    @ 08111aa0 4846
    bl _Balloc                               @ 08111aa2 fff799ff
    adds r4,r0,#0x0    @ 08111aa6 041c
    adds r0,#0xc    @ 08111aa8 0c30
    adds r1,r5,#0x0    @ 08111aaa 291c
    adds r1,#0xc    @ 08111aac 0c31
    ldr r2,[r5,#0x10]                        @ 08111aae 2a69
    lsls r2,r2,#0x2    @ 08111ab0 9200
    adds r2,#0x8    @ 08111ab2 0832
    bl memcpy                                @ 08111ab4 fcf752ff
    .hword 0x4648    @ 08111ab8 4846
    adds r1,r5,#0x0    @ 08111aba 291c
    bl _Bfree                                @ 08111abc fff7b8ff
    adds r5,r4,#0x0    @ 08111ac0 251c
LAB_08111ac2:
    lsls r1,r6,#0x2    @ 08111ac2 b100
    adds r0,r5,#0x0    @ 08111ac4 281c
    adds r0,#0x14    @ 08111ac6 1430
    adds r0,r0,r1    @ 08111ac8 4018
    .hword 0x4641    @ 08111aca 4146
    str r1,[r0,#0x0]                         @ 08111acc 0160
    adds r6,#0x1    @ 08111ace 0136
    str r6,[r5,#0x10]                        @ 08111ad0 2e61
LAB_08111ad2:
    adds r0,r5,#0x0    @ 08111ad2 281c
    pop {r3,r4}                              @ 08111ad4 18bc
    .hword 0x4698    @ 08111ad6 9846
    .hword 0x46a1    @ 08111ad8 a146
    pop {r4,r5,r6,r7,pc}                     @ 08111ada f0bd
lit_newlib_multadd_low_half_mask_1adc:
    .word  LIBGCC_MULTIPLY_LOW_HALF_MASK  @ 08111adc ffff0000  Extract a limb low halfword before the scalar product and before recombining the result.

@ Build a Bigint for parsed decimal digits using the caller's initial unsigned digit accumulator. Use the counts of integer and total digits to consume the remaining digits and skip the radix point. Append each digit through _multadd with multiplier 10.
_s2b:
    push {r4,r5,r6,r7,lr}                    @ 08111ae0 f0b5
    .hword 0x4647    @ 08111ae2 4746
    push {r7}                                @ 08111ae4 80b4
    adds r7,r0,#0x0    @ 08111ae6 071c
    adds r4,r1,#0x0    @ 08111ae8 0c1c
    adds r6,r2,#0x0    @ 08111aea 161c
    .hword 0x4698    @ 08111aec 9846
    .hword 0x4640    @ 08111aee 4046
    adds r0,#0x8    @ 08111af0 0830
    movs r1,#0x9    @ 08111af2 0921
    bl __divsi3                              @ 08111af4 fcf786fd
    movs r1,#0x0    @ 08111af8 0021
    movs r2,#0x1    @ 08111afa 0122
    cmp r0,#0x1                              @ 08111afc 0128
    ble LAB_08111b08                         @ 08111afe 03dd
LAB_08111b00:
    lsls r2,r2,#0x1    @ 08111b00 5200
    adds r1,#0x1    @ 08111b02 0131
    cmp r0,r2                                @ 08111b04 9042
    bgt LAB_08111b00                         @ 08111b06 fbdc
LAB_08111b08:
    adds r0,r7,#0x0    @ 08111b08 381c
    bl _Balloc                               @ 08111b0a fff765ff
    adds r1,r0,#0x0    @ 08111b0e 011c
    ldr r0,[sp,#0x18]                        @ 08111b10 0698
    str r0,[r1,#0x14]                        @ 08111b12 4861
    movs r0,#0x1    @ 08111b14 0120
    str r0,[r1,#0x10]                        @ 08111b16 0861
    movs r5,#0x9    @ 08111b18 0925
    cmp r6,#0x9                              @ 08111b1a 092e
    ble LAB_08111b3a                         @ 08111b1c 0ddd
    adds r4,#0x9    @ 08111b1e 0934
LAB_08111b20:
    ldrb r3,[r4,#0x0]                        @ 08111b20 2378
    subs r3,#0x30    @ 08111b22 303b
    adds r4,#0x1    @ 08111b24 0134
    adds r0,r7,#0x0    @ 08111b26 381c
    movs r2,#0xa    @ 08111b28 0a22
    bl _multadd                              @ 08111b2a fff78dff
    adds r1,r0,#0x0    @ 08111b2e 011c
    adds r5,#0x1    @ 08111b30 0135
    cmp r5,r6                                @ 08111b32 b542
    blt LAB_08111b20                         @ 08111b34 f4db
    adds r4,#0x1    @ 08111b36 0134
    b LAB_08111b3c                           @ 08111b38 00e0
LAB_08111b3a:
    adds r4,#0xa    @ 08111b3a 0a34
LAB_08111b3c:
    cmp r5,r8                                @ 08111b3c 4545
    bge LAB_08111b5a                         @ 08111b3e 0cda
    .hword 0x4640    @ 08111b40 4046
    subs r5,r0,r5    @ 08111b42 451b
LAB_08111b44:
    ldrb r3,[r4,#0x0]                        @ 08111b44 2378
    subs r3,#0x30    @ 08111b46 303b
    adds r4,#0x1    @ 08111b48 0134
    adds r0,r7,#0x0    @ 08111b4a 381c
    movs r2,#0xa    @ 08111b4c 0a22
    bl _multadd                              @ 08111b4e fff77bff
    adds r1,r0,#0x0    @ 08111b52 011c
    subs r5,#0x1    @ 08111b54 013d
    cmp r5,#0x0                              @ 08111b56 002d
    bne LAB_08111b44                         @ 08111b58 f4d1
LAB_08111b5a:
    adds r0,r1,#0x0    @ 08111b5a 081c
    pop {r3}                                 @ 08111b5c 08bc
    .hword 0x4698    @ 08111b5e 9846
    pop {r4,r5,r6,r7,pc}                     @ 08111b60 f0bd
    .zero  0x2

@ Return the leading zero count of the word in r0, including 32 for zero.
_hi0bits:
    adds r1,r0,#0x0    @ 08111b64 011c
    movs r2,#0x0    @ 08111b66 0022
    ldr r0, lit_newlib_hi0bits_high_half_mask_1bb4 @ 08111b68 1248
    ands r0,r1    @ 08111b6a 0840
    cmp r0,#0x0                              @ 08111b6c 0028
    bne LAB_08111b74                         @ 08111b6e 01d1
    movs r2,#0x10    @ 08111b70 1022
    lsls r1,r1,#0x10    @ 08111b72 0904
LAB_08111b74:
    movs r0,#0xff    @ 08111b74 ff20
    lsls r0,r0,#0x18    @ 08111b76 0006
    ands r0,r1    @ 08111b78 0840
    cmp r0,#0x0                              @ 08111b7a 0028
    bne LAB_08111b82                         @ 08111b7c 01d1
    adds r2,#0x8    @ 08111b7e 0832
    lsls r1,r1,#0x8    @ 08111b80 0902
LAB_08111b82:
    movs r0,#0xf0    @ 08111b82 f020
    lsls r0,r0,#0x18    @ 08111b84 0006
    ands r0,r1    @ 08111b86 0840
    cmp r0,#0x0                              @ 08111b88 0028
    bne LAB_08111b90                         @ 08111b8a 01d1
    adds r2,#0x4    @ 08111b8c 0432
    lsls r1,r1,#0x4    @ 08111b8e 0901
LAB_08111b90:
    movs r0,#0xc0    @ 08111b90 c020
    lsls r0,r0,#0x18    @ 08111b92 0006
    ands r0,r1    @ 08111b94 0840
    cmp r0,#0x0                              @ 08111b96 0028
    bne LAB_08111b9e                         @ 08111b98 01d1
    adds r2,#0x2    @ 08111b9a 0232
    lsls r1,r1,#0x2    @ 08111b9c 8900
LAB_08111b9e:
    cmp r1,#0x0                              @ 08111b9e 0029
    blt LAB_08111bb8                         @ 08111ba0 0adb
    adds r2,#0x1    @ 08111ba2 0132
    movs r0,#0x80    @ 08111ba4 8020
    lsls r0,r0,#0x17    @ 08111ba6 c005
    ands r0,r1    @ 08111ba8 0840
    cmp r0,#0x0                              @ 08111baa 0028
    bne LAB_08111bb8                         @ 08111bac 04d1
    movs r0,#0x20    @ 08111bae 2020
    b LAB_08111bba                           @ 08111bb0 03e0
    .zero  0x2
lit_newlib_hi0bits_high_half_mask_1bb4:
    .word  NEWLIB_WORD_HIGH_HALF_MASK     @ 08111bb4 0000ffff  Test the upper 16 bits before counting a 16-bit leading zero group.
LAB_08111bb8:
    adds r0,r2,#0x0    @ 08111bb8 101c
LAB_08111bba:
    bx lr                                    @ 08111bba 7047

@ Count trailing zero bits in the word addressed by r0 and shift the nonzero word right by that count. Return 32 for zero.
_lo0bits:
    adds r3,r0,#0x0    @ 08111bbc 031c
    ldr r1,[r3,#0x0]                         @ 08111bbe 1968
    movs r0,#0x7    @ 08111bc0 0720
    ands r0,r1    @ 08111bc2 0840
    cmp r0,#0x0                              @ 08111bc4 0028
    beq LAB_08111bec                         @ 08111bc6 11d0
    movs r0,#0x1    @ 08111bc8 0120
    ands r0,r1    @ 08111bca 0840
    cmp r0,#0x0                              @ 08111bcc 0028
    beq LAB_08111bd4                         @ 08111bce 01d0
    movs r0,#0x0    @ 08111bd0 0020
    b LAB_08111c3c                           @ 08111bd2 33e0
LAB_08111bd4:
    movs r0,#0x2    @ 08111bd4 0220
    ands r0,r1    @ 08111bd6 0840
    cmp r0,#0x0                              @ 08111bd8 0028
    beq LAB_08111be4                         @ 08111bda 03d0
    lsrs r0,r1,#0x1    @ 08111bdc 4808
    str r0,[r3,#0x0]                         @ 08111bde 1860
    movs r0,#0x1    @ 08111be0 0120
    b LAB_08111c3c                           @ 08111be2 2be0
LAB_08111be4:
    lsrs r0,r1,#0x2    @ 08111be4 8808
    str r0,[r3,#0x0]                         @ 08111be6 1860
    movs r0,#0x2    @ 08111be8 0220
    b LAB_08111c3c                           @ 08111bea 27e0
LAB_08111bec:
    movs r2,#0x0    @ 08111bec 0022
    ldr r0, lit_newlib_lo0bits_low_half_mask_1c34 @ 08111bee 1148
    ands r0,r1    @ 08111bf0 0840
    cmp r0,#0x0                              @ 08111bf2 0028
    bne LAB_08111bfa                         @ 08111bf4 01d1
    movs r2,#0x10    @ 08111bf6 1022
    lsrs r1,r1,#0x10    @ 08111bf8 090c
LAB_08111bfa:
    movs r0,#0xff    @ 08111bfa ff20
    ands r0,r1    @ 08111bfc 0840
    cmp r0,#0x0                              @ 08111bfe 0028
    bne LAB_08111c06                         @ 08111c00 01d1
    adds r2,#0x8    @ 08111c02 0832
    lsrs r1,r1,#0x8    @ 08111c04 090a
LAB_08111c06:
    movs r0,#0xf    @ 08111c06 0f20
    ands r0,r1    @ 08111c08 0840
    cmp r0,#0x0                              @ 08111c0a 0028
    bne LAB_08111c12                         @ 08111c0c 01d1
    adds r2,#0x4    @ 08111c0e 0432
    lsrs r1,r1,#0x4    @ 08111c10 0909
LAB_08111c12:
    movs r0,#0x3    @ 08111c12 0320
    ands r0,r1    @ 08111c14 0840
    cmp r0,#0x0                              @ 08111c16 0028
    bne LAB_08111c1e                         @ 08111c18 01d1
    adds r2,#0x2    @ 08111c1a 0232
    lsrs r1,r1,#0x2    @ 08111c1c 8908
LAB_08111c1e:
    movs r0,#0x1    @ 08111c1e 0120
    ands r0,r1    @ 08111c20 0840
    cmp r0,#0x0                              @ 08111c22 0028
    bne LAB_08111c38                         @ 08111c24 08d1
    adds r2,#0x1    @ 08111c26 0132
    lsrs r1,r1,#0x1    @ 08111c28 4908
    cmp r1,#0x0                              @ 08111c2a 0029
    bne LAB_08111c38                         @ 08111c2c 04d1
    movs r0,#0x20    @ 08111c2e 2020
    b LAB_08111c3c                           @ 08111c30 04e0
    .zero  0x2
lit_newlib_lo0bits_low_half_mask_1c34:
    .word  NEWLIB_WORD_LOW_HALF_MASK      @ 08111c34 ffff0000  Test the lower 16 bits before advancing the trailing zero count by 16.
LAB_08111c38:
    str r1,[r3,#0x0]                         @ 08111c38 1960
    adds r0,r2,#0x0    @ 08111c3a 101c
LAB_08111c3c:
    bx lr                                    @ 08111c3c 7047
    .zero  0x2

@ Allocate a class-1 Bigint with capacity for two limbs, store the input word as its first limb, and set the used limb count to one.
_i2b:
    push {r4,lr}                             @ 08111c40 10b5
    adds r4,r1,#0x0    @ 08111c42 0c1c
    movs r1,#0x1    @ 08111c44 0121
    bl _Balloc                               @ 08111c46 fff7c7fe
    str r4,[r0,#0x14]                        @ 08111c4a 4461
    movs r1,#0x1    @ 08111c4c 0121
    str r1,[r0,#0x10]                        @ 08111c4e 0161
    pop {r4,pc}                              @ 08111c50 10bd
    .zero  0x2

@ Accumulate the two Bigint limb arrays with 16-bit partial products and carries. Allocate a separate result, process the shorter operand in the outer loop, and trim zero words from the high end of the result.
_multiply:
    push {r4,r5,r6,r7,lr}                    @ 08111c54 f0b5
    .hword 0x4657    @ 08111c56 5746
    .hword 0x464e    @ 08111c58 4e46
    .hword 0x4645    @ 08111c5a 4546
    push {r5,r6,r7}                          @ 08111c5c e0b4
    sub sp,#0x24                             @ 08111c5e 89b0
    adds r3,r0,#0x0    @ 08111c60 031c
    adds r4,r1,#0x0    @ 08111c62 0c1c
    adds r5,r2,#0x0    @ 08111c64 151c
    ldr r1,[r4,#0x10]                        @ 08111c66 2169
    ldr r0,[r5,#0x10]                        @ 08111c68 2869
    cmp r1,r0                                @ 08111c6a 8142
    bge LAB_08111c74                         @ 08111c6c 02da
    str r4,[sp,#0x0]                         @ 08111c6e 0094
    adds r4,r5,#0x0    @ 08111c70 2c1c
    ldr r5,[sp,#0x0]                         @ 08111c72 009d
LAB_08111c74:
    ldr r1,[r4,#0x4]                         @ 08111c74 6168
    ldr r6,[r4,#0x10]                        @ 08111c76 2669
    ldr r0,[r5,#0x10]                        @ 08111c78 2869
    .hword 0x4680    @ 08111c7a 8046
    .hword 0x4642    @ 08111c7c 4246
    adds r2,r6,r2    @ 08111c7e b218
    str r2,[sp,#0x4]                         @ 08111c80 0192
    ldr r0,[r4,#0x8]                         @ 08111c82 a068
    cmp r2,r0                                @ 08111c84 8242
    ble LAB_08111c8a                         @ 08111c86 00dd
    adds r1,#0x1    @ 08111c88 0131
LAB_08111c8a:
    adds r0,r3,#0x0    @ 08111c8a 181c
    bl _Balloc                               @ 08111c8c fff7a4fe
    str r0,[sp,#0x0]                         @ 08111c90 0090
    adds r7,r0,#0x0    @ 08111c92 071c
    adds r7,#0x14    @ 08111c94 1437
    ldr r1,[sp,#0x4]                         @ 08111c96 0199
    lsls r0,r1,#0x2    @ 08111c98 8800
    adds r2,r7,r0    @ 08111c9a 3a18
    str r2,[sp,#0x8]                         @ 08111c9c 0292
    str r0,[sp,#0x18]                        @ 08111c9e 0690
    adds r1,r4,#0x0    @ 08111ca0 211c
    adds r1,#0x14    @ 08111ca2 1431
    lsls r3,r6,#0x2    @ 08111ca4 b300
    adds r2,r5,#0x0    @ 08111ca6 2a1c
    adds r2,#0x14    @ 08111ca8 1432
    .hword 0x4645    @ 08111caa 4546
    lsls r4,r5,#0x2    @ 08111cac ac00
    ldr r0,[sp,#0x8]                         @ 08111cae 0298
    cmp r7,r0                                @ 08111cb0 8742
    bcs LAB_08111cbe                         @ 08111cb2 04d2
    movs r0,#0x0    @ 08111cb4 0020
LAB_08111cb6:
    stmia r7!,{r0}                           @ 08111cb6 01c7
    ldr r5,[sp,#0x8]                         @ 08111cb8 029d
    cmp r7,r5                                @ 08111cba af42
    bcc LAB_08111cb6                         @ 08111cbc fbd3
LAB_08111cbe:
    str r1,[sp,#0x8]                         @ 08111cbe 0291
    adds r3,r1,r3    @ 08111cc0 cb18
    str r3,[sp,#0xc]                         @ 08111cc2 0393
    .hword 0x4690    @ 08111cc4 9046
    add r4,r8                                @ 08111cc6 4444
    str r4,[sp,#0x10]                        @ 08111cc8 0494
    ldr r0,[sp,#0x0]                         @ 08111cca 0098
    adds r0,#0x14    @ 08111ccc 1430
    .hword 0x4681    @ 08111cce 8146
    .hword 0x4649    @ 08111cd0 4946
    str r1,[sp,#0x20]                        @ 08111cd2 0891
    cmp r8,r4                                @ 08111cd4 a045
    bcs LAB_08111d86                         @ 08111cd6 56d2
LAB_08111cd8:
    .hword 0x4642    @ 08111cd8 4246
    ldmia r2!,{r6}                           @ 08111cda 40ca
    str r2,[sp,#0x14]                        @ 08111cdc 0592
    ldr r0, lit_newlib_multiply_low_half_mask_1d94 @ 08111cde 2d48
    ands r6,r0    @ 08111ce0 0640
    .hword 0x464c    @ 08111ce2 4c46
    adds r4,#0x4    @ 08111ce4 0434
    str r4,[sp,#0x1c]                        @ 08111ce6 0794
    cmp r6,#0x0                              @ 08111ce8 002e
    beq LAB_08111d30                         @ 08111cea 21d0
    ldr r7,[sp,#0x8]                         @ 08111cec 029f
    .hword 0x464d    @ 08111cee 4d46
    movs r1,#0x0    @ 08111cf0 0021
    .hword 0x468c    @ 08111cf2 8c46
    .hword 0x4682    @ 08111cf4 8246
LAB_08111cf6:
    ldmia r7!,{r3}                           @ 08111cf6 08cf
    adds r0,r3,#0x0    @ 08111cf8 181c
    .hword 0x4652    @ 08111cfa 5246
    ands r0,r2    @ 08111cfc 1040
    adds r1,r0,#0x0    @ 08111cfe 011c
    muls r1,r6    @ 08111d00 7143
    ldr r2,[r5,#0x0]                         @ 08111d02 2a68
    adds r0,r2,#0x0    @ 08111d04 101c
    .hword 0x4654    @ 08111d06 5446
    ands r0,r4    @ 08111d08 2040
    adds r1,r1,r0    @ 08111d0a 0918
    .hword 0x4660    @ 08111d0c 6046
    adds r4,r1,r0    @ 08111d0e 0c18
    lsrs r1,r4,#0x10    @ 08111d10 210c
    lsrs r3,r3,#0x10    @ 08111d12 1b0c
    adds r0,r3,#0x0    @ 08111d14 181c
    muls r0,r6    @ 08111d16 7043
    lsrs r2,r2,#0x10    @ 08111d18 120c
    adds r0,r0,r2    @ 08111d1a 8018
    adds r2,r0,r1    @ 08111d1c 4218
    lsrs r0,r2,#0x10    @ 08111d1e 100c
    .hword 0x4684    @ 08111d20 8446
    strh r2,[r5,#0x0]                        @ 08111d22 2a80
    strh r4,[r5,#0x2]                        @ 08111d24 6c80
    adds r5,#0x4    @ 08111d26 0435
    ldr r1,[sp,#0xc]                         @ 08111d28 0399
    cmp r7,r1                                @ 08111d2a 8f42
    bcc LAB_08111cf6                         @ 08111d2c e3d3
    str r0,[r5,#0x0]                         @ 08111d2e 2860
LAB_08111d30:
    .hword 0x4642    @ 08111d30 4246
    ldrh r6,[r2,#0x2]                        @ 08111d32 5688
    cmp r6,#0x0                              @ 08111d34 002e
    beq LAB_08111d78                         @ 08111d36 1fd0
    ldr r7,[sp,#0x8]                         @ 08111d38 029f
    .hword 0x464d    @ 08111d3a 4d46
    movs r4,#0x0    @ 08111d3c 0024
    .hword 0x46a4    @ 08111d3e a446
    ldr r2,[r5,#0x0]                         @ 08111d40 2a68
    ldr r3, lit_newlib_multiply_low_half_mask_1d94 @ 08111d42 144b
LAB_08111d44:
    ldmia r7!,{r1}                           @ 08111d44 02cf
    adds r0,r1,#0x0    @ 08111d46 081c
    ands r0,r3    @ 08111d48 1840
    muls r0,r6    @ 08111d4a 7043
    ldrh r4,[r5,#0x2]                        @ 08111d4c 6c88
    adds r4,r4,r0    @ 08111d4e 2418
    .hword 0x46a0    @ 08111d50 a046
    add r4,r12                               @ 08111d52 6444
    lsrs r0,r4,#0x10    @ 08111d54 200c
    .hword 0x4684    @ 08111d56 8446
    strh r4,[r5,#0x0]                        @ 08111d58 2c80
    strh r2,[r5,#0x2]                        @ 08111d5a 6a80
    adds r5,#0x4    @ 08111d5c 0435
    lsrs r1,r1,#0x10    @ 08111d5e 090c
    muls r1,r6    @ 08111d60 7143
    ldr r0,[r5,#0x0]                         @ 08111d62 2868
    ands r0,r3    @ 08111d64 1840
    adds r1,r1,r0    @ 08111d66 0918
    .hword 0x4664    @ 08111d68 6446
    adds r2,r1,r4    @ 08111d6a 0a19
    lsrs r0,r2,#0x10    @ 08111d6c 100c
    .hword 0x4684    @ 08111d6e 8446
    ldr r1,[sp,#0xc]                         @ 08111d70 0399
    cmp r7,r1                                @ 08111d72 8f42
    bcc LAB_08111d44                         @ 08111d74 e6d3
    str r2,[r5,#0x0]                         @ 08111d76 2a60
LAB_08111d78:
    ldr r2,[sp,#0x14]                        @ 08111d78 059a
    .hword 0x4690    @ 08111d7a 9046
    ldr r4,[sp,#0x1c]                        @ 08111d7c 079c
    .hword 0x46a1    @ 08111d7e a146
    ldr r5,[sp,#0x10]                        @ 08111d80 049d
    cmp r8,r5                                @ 08111d82 a845
    bcc LAB_08111cd8                         @ 08111d84 a8d3
LAB_08111d86:
    ldr r0,[sp,#0x20]                        @ 08111d86 0898
    ldr r1,[sp,#0x18]                        @ 08111d88 0699
    adds r5,r0,r1    @ 08111d8a 4518
    ldr r2,[sp,#0x4]                         @ 08111d8c 019a
    cmp r2,#0x0                              @ 08111d8e 002a
    ble LAB_08111daa                         @ 08111d90 0bdd
    b LAB_08111da2                           @ 08111d92 06e0
lit_newlib_multiply_low_half_mask_1d94:
    .word  LIBGCC_MULTIPLY_LOW_HALF_MASK  @ 08111d94 ffff0000  Select the low halfword of a Bigint limb for partial products and accumulator reads.
LAB_08111d98:
    ldr r4,[sp,#0x4]                         @ 08111d98 019c
    subs r4,#0x1    @ 08111d9a 013c
    str r4,[sp,#0x4]                         @ 08111d9c 0194
    cmp r4,#0x0                              @ 08111d9e 002c
    ble LAB_08111daa                         @ 08111da0 03dd
LAB_08111da2:
    subs r5,#0x4    @ 08111da2 043d
    ldr r0,[r5,#0x0]                         @ 08111da4 2868
    cmp r0,#0x0                              @ 08111da6 0028
    beq LAB_08111d98                         @ 08111da8 f6d0
LAB_08111daa:
    ldr r5,[sp,#0x4]                         @ 08111daa 019d
    ldr r0,[sp,#0x0]                         @ 08111dac 0098
    str r5,[r0,#0x10]                        @ 08111dae 0561
    ldr r0,[sp,#0x0]                         @ 08111db0 0098
    add sp,#0x24                             @ 08111db2 09b0
    pop {r3,r4,r5}                           @ 08111db4 38bc
    .hword 0x4698    @ 08111db6 9846
    .hword 0x46a1    @ 08111db8 a146
    .hword 0x46aa    @ 08111dba aa46
    pop {r4,r5,r6,r7,pc}                     @ 08111dbc f0bd
    .zero  0x2

@ Scale a Bigint by a nonnegative power of five. Select 5, 25 or 125 for the low two exponent bits, then use the cached chain starting at 5^4 in the reentrancy record. Create missing cache entries by squaring and recycle replaced input values.
_pow5mult:
    push {r4,r5,r6,r7,lr}                    @ 08111dc0 f0b5
    .hword 0x4647    @ 08111dc2 4746
    push {r7}                                @ 08111dc4 80b4
    .hword 0x4680    @ 08111dc6 8046
    adds r7,r1,#0x0    @ 08111dc8 0f1c
    adds r6,r2,#0x0    @ 08111dca 161c
    movs r1,#0x3    @ 08111dcc 0321
    ands r1,r6    @ 08111dce 3140
    cmp r1,#0x0                              @ 08111dd0 0029
    beq LAB_08111dea                         @ 08111dd2 0ad0
    ldr r0, lit_newlib_small_powers_of_five_1e0c @ 08111dd4 0d48
    subs r1,#0x1    @ 08111dd6 0139
    lsls r1,r1,#0x2    @ 08111dd8 8900
    adds r1,r1,r0    @ 08111dda 0918
    ldr r2,[r1,#0x0]                         @ 08111ddc 0a68
    .hword 0x4640    @ 08111dde 4046
    adds r1,r7,#0x0    @ 08111de0 391c
    movs r3,#0x0    @ 08111de2 0023
    bl _multadd                              @ 08111de4 fff730fe
    adds r7,r0,#0x0    @ 08111de8 071c
LAB_08111dea:
    asrs r6,r6,#0x2    @ 08111dea b610
    cmp r6,#0x0                              @ 08111dec 002e
    beq LAB_08111e50                         @ 08111dee 2fd0
    .hword 0x4640    @ 08111df0 4046
    ldr r5,[r0,#0x48]                        @ 08111df2 856c
    adds r4,r5,#0x0    @ 08111df4 2c1c
    cmp r5,#0x0                              @ 08111df6 002d
    bne LAB_08111e2c                         @ 08111df8 18d1
    ldr r1, lit_newlib_pow5_cache_seed_1e10  @ 08111dfa 0549
    bl _i2b                                  @ 08111dfc fff720ff
    .hword 0x4641    @ 08111e00 4146
    str r0,[r1,#0x48]                        @ 08111e02 8864
    adds r5,r0,#0x0    @ 08111e04 051c
    str r4,[r5,#0x0]                         @ 08111e06 2c60
    b LAB_08111e2c                           @ 08111e08 10e0
    .zero  0x2
lit_newlib_small_powers_of_five_1e0c:
    .word  newlib_small_powers_of_five    @ 08111e0c 8086e509  Load 5, 25 or 125 from the nonzero low two exponent bits minus one.
lit_newlib_pow5_cache_seed_1e10:
    .word  NEWLIB_POW5_CACHE_SEED         @ 08111e10 71020000  Seed the cached power chain with 625, which is 5 raised to the fourth power.
LAB_08111e14:
    ldr r0,[r5,#0x0]                         @ 08111e14 2868
    adds r4,r0,#0x0    @ 08111e16 041c
    cmp r0,#0x0                              @ 08111e18 0028
    bne LAB_08111e2a                         @ 08111e1a 06d1
    .hword 0x4640    @ 08111e1c 4046
    adds r1,r5,#0x0    @ 08111e1e 291c
    adds r2,r5,#0x0    @ 08111e20 2a1c
    bl _multiply                             @ 08111e22 fff717ff
    str r0,[r5,#0x0]                         @ 08111e26 2860
    str r4,[r0,#0x0]                         @ 08111e28 0460
LAB_08111e2a:
    adds r5,r0,#0x0    @ 08111e2a 051c
LAB_08111e2c:
    movs r0,#0x1    @ 08111e2c 0120
    ands r0,r6    @ 08111e2e 3040
    cmp r0,#0x0                              @ 08111e30 0028
    beq LAB_08111e4a                         @ 08111e32 0ad0
    .hword 0x4640    @ 08111e34 4046
    adds r1,r7,#0x0    @ 08111e36 391c
    adds r2,r5,#0x0    @ 08111e38 2a1c
    bl _multiply                             @ 08111e3a fff70bff
    adds r4,r0,#0x0    @ 08111e3e 041c
    .hword 0x4640    @ 08111e40 4046
    adds r1,r7,#0x0    @ 08111e42 391c
    bl _Bfree                                @ 08111e44 fff7f4fd
    adds r7,r4,#0x0    @ 08111e48 271c
LAB_08111e4a:
    asrs r6,r6,#0x1    @ 08111e4a 7610
    cmp r6,#0x0                              @ 08111e4c 002e
    bne LAB_08111e14                         @ 08111e4e e1d1
LAB_08111e50:
    adds r0,r7,#0x0    @ 08111e50 381c
    pop {r3}                                 @ 08111e52 08bc
    .hword 0x4698    @ 08111e54 9846
    pop {r4,r5,r6,r7,pc}                     @ 08111e56 f0bd

@ Left-shift a Bigint magnitude into a new allocation. Insert zero whole limbs, shift the remaining bits with carry, and append a nonzero final carry. Recycle the input and return the new value.
_lshift:
    push {r4,r5,r6,r7,lr}                    @ 08111e58 f0b5
    .hword 0x4657    @ 08111e5a 5746
    .hword 0x464e    @ 08111e5c 4e46
    .hword 0x4645    @ 08111e5e 4546
    push {r5,r6,r7}                          @ 08111e60 e0b4
    .hword 0x4682    @ 08111e62 8246
    .hword 0x4688    @ 08111e64 8846
    adds r5,r2,#0x0    @ 08111e66 151c
    asrs r6,r5,#0x5    @ 08111e68 6e11
    ldr r1,[r1,#0x4]                         @ 08111e6a 4968
    .hword 0x4642    @ 08111e6c 4246
    ldr r0,[r2,#0x10]                        @ 08111e6e 1069
    adds r0,r6,r0    @ 08111e70 3018
    adds r7,r0,#0x1    @ 08111e72 471c
    ldr r2,[r2,#0x8]                         @ 08111e74 9268
    cmp r7,r2                                @ 08111e76 9742
    ble LAB_08111e82                         @ 08111e78 03dd
LAB_08111e7a:
    adds r1,#0x1    @ 08111e7a 0131
    lsls r2,r2,#0x1    @ 08111e7c 5200
    cmp r7,r2                                @ 08111e7e 9742
    bgt LAB_08111e7a                         @ 08111e80 fbdc
LAB_08111e82:
    .hword 0x4650    @ 08111e82 5046
    bl _Balloc                               @ 08111e84 fff7a8fd
    .hword 0x4681    @ 08111e88 8146
    .hword 0x464c    @ 08111e8a 4c46
    adds r4,#0x14    @ 08111e8c 1434
    .hword 0x4640    @ 08111e8e 4046
    adds r0,#0x14    @ 08111e90 1430
    cmp r6,#0x0                              @ 08111e92 002e
    ble LAB_08111ea2                         @ 08111e94 05dd
    movs r1,#0x0    @ 08111e96 0021
    adds r2,r6,#0x0    @ 08111e98 321c
LAB_08111e9a:
    stmia r4!,{r1}                           @ 08111e9a 02c4
    subs r2,#0x1    @ 08111e9c 013a
    cmp r2,#0x0                              @ 08111e9e 002a
    bne LAB_08111e9a                         @ 08111ea0 fbd1
LAB_08111ea2:
    adds r3,r0,#0x0    @ 08111ea2 031c
    .hword 0x4641    @ 08111ea4 4146
    ldr r0,[r1,#0x10]                        @ 08111ea6 0869
    lsls r0,r0,#0x2    @ 08111ea8 8000
    adds r6,r3,r0    @ 08111eaa 1e18
    movs r0,#0x1f    @ 08111eac 1f20
    ands r5,r0    @ 08111eae 0540
    cmp r5,#0x0                              @ 08111eb0 002d
    beq LAB_08111ed4                         @ 08111eb2 0fd0
    movs r0,#0x20    @ 08111eb4 2020
    subs r1,r0,r5    @ 08111eb6 411b
    movs r2,#0x0    @ 08111eb8 0022
LAB_08111eba:
    ldr r0,[r3,#0x0]                         @ 08111eba 1868
    lsls r0,r5    @ 08111ebc a840
    orrs r0,r2    @ 08111ebe 1043
    stmia r4!,{r0}                           @ 08111ec0 01c4
    ldmia r3!,{r2}                           @ 08111ec2 04cb
    lsrs r2,r1    @ 08111ec4 ca40
    cmp r3,r6                                @ 08111ec6 b342
    bcc LAB_08111eba                         @ 08111ec8 f7d3
    str r2,[r4,#0x0]                         @ 08111eca 2260
    cmp r2,#0x0                              @ 08111ecc 002a
    beq LAB_08111edc                         @ 08111ece 05d0
    adds r7,#0x1    @ 08111ed0 0137
    b LAB_08111edc                           @ 08111ed2 03e0
LAB_08111ed4:
    ldmia r3!,{r0}                           @ 08111ed4 01cb
    stmia r4!,{r0}                           @ 08111ed6 01c4
    cmp r3,r6                                @ 08111ed8 b342
    bcc LAB_08111ed4                         @ 08111eda fbd3
LAB_08111edc:
    subs r0,r7,#0x1    @ 08111edc 781e
    .hword 0x464a    @ 08111ede 4a46
    str r0,[r2,#0x10]                        @ 08111ee0 1061
    .hword 0x4650    @ 08111ee2 5046
    .hword 0x4641    @ 08111ee4 4146
    bl _Bfree                                @ 08111ee6 fff7a3fd
    .hword 0x4648    @ 08111eea 4846
    pop {r3,r4,r5}                           @ 08111eec 38bc
    .hword 0x4698    @ 08111eee 9846
    .hword 0x46a1    @ 08111ef0 a146
    .hword 0x46aa    @ 08111ef2 aa46
    pop {r4,r5,r6,r7,pc}                     @ 08111ef4 f0bd
    .zero  0x2

@ Compare two Bigint magnitudes. Return their used-word-count difference if the counts differ. Otherwise compare unsigned words from most significant to least and return -1, 0 or 1.
__mcmp:
    push {r4,r5,lr}                          @ 08111ef8 30b5
    adds r2,r0,#0x0    @ 08111efa 021c
    adds r5,r1,#0x0    @ 08111efc 0d1c
    ldr r0,[r2,#0x10]                        @ 08111efe 1069
    ldr r1,[r5,#0x10]                        @ 08111f00 2969
    subs r0,r0,r1    @ 08111f02 401a
    cmp r0,#0x0                              @ 08111f04 0028
    bne LAB_08111f34                         @ 08111f06 15d1
    adds r4,r2,#0x0    @ 08111f08 141c
    adds r4,#0x14    @ 08111f0a 1434
    lsls r1,r1,#0x2    @ 08111f0c 8900
    adds r3,r4,r1    @ 08111f0e 6318
    adds r0,r5,#0x0    @ 08111f10 281c
    adds r0,#0x14    @ 08111f12 1430
    adds r1,r0,r1    @ 08111f14 4118
LAB_08111f16:
    subs r3,#0x4    @ 08111f16 043b
    subs r1,#0x4    @ 08111f18 0439
    ldr r0,[r3,#0x0]                         @ 08111f1a 1868
    ldr r2,[r1,#0x0]                         @ 08111f1c 0a68
    cmp r0,r2                                @ 08111f1e 9042
    beq LAB_08111f2e                         @ 08111f20 05d0
    movs r1,#0x1    @ 08111f22 0121
    cmp r0,r2                                @ 08111f24 9042
    bcs LAB_08111f2a                         @ 08111f26 00d2
    subs r1,#0x2    @ 08111f28 0239
LAB_08111f2a:
    adds r0,r1,#0x0    @ 08111f2a 081c
    b LAB_08111f34                           @ 08111f2c 02e0
LAB_08111f2e:
    cmp r3,r4                                @ 08111f2e a342
    bhi LAB_08111f16                         @ 08111f30 f1d8
    movs r0,#0x0    @ 08111f32 0020
LAB_08111f34:
    pop {r4,r5,pc}                           @ 08111f34 30bd
    .zero  0x2

@ Compare the operand magnitudes, allocate a Bigint and subtract the smaller from the larger with halfword borrow propagation. Store the ordering sign and trim high zero words. Return a one-word zero when the inputs compare equal.
__mdiff:
    push {r4,r5,r6,r7,lr}                    @ 08111f38 f0b5
    .hword 0x4657    @ 08111f3a 5746
    .hword 0x464e    @ 08111f3c 4e46
    .hword 0x4645    @ 08111f3e 4546
    push {r5,r6,r7}                          @ 08111f40 e0b4
    sub sp,#0x8                              @ 08111f42 82b0
    adds r6,r0,#0x0    @ 08111f44 061c
    adds r5,r1,#0x0    @ 08111f46 0d1c
    .hword 0x4690    @ 08111f48 9046
    adds r0,r5,#0x0    @ 08111f4a 281c
    .hword 0x4641    @ 08111f4c 4146
    bl __mcmp                                @ 08111f4e fff7d3ff
    adds r4,r0,#0x0    @ 08111f52 041c
    cmp r4,#0x0                              @ 08111f54 002c
    bne LAB_08111f6a                         @ 08111f56 08d1
    adds r0,r6,#0x0    @ 08111f58 301c
    movs r1,#0x0    @ 08111f5a 0021
    bl _Balloc                               @ 08111f5c fff73cfd
    adds r7,r0,#0x0    @ 08111f60 071c
    movs r0,#0x1    @ 08111f62 0120
    str r0,[r7,#0x10]                        @ 08111f64 3861
    str r4,[r7,#0x14]                        @ 08111f66 7c61
    b LAB_0811201a                           @ 08111f68 57e0
LAB_08111f6a:
    cmp r4,#0x0                              @ 08111f6a 002c
    bge LAB_08111f78                         @ 08111f6c 04da
    adds r7,r5,#0x0    @ 08111f6e 2f1c
    .hword 0x4645    @ 08111f70 4546
    .hword 0x46b8    @ 08111f72 b846
    movs r4,#0x1    @ 08111f74 0124
    b LAB_08111f7a                           @ 08111f76 00e0
LAB_08111f78:
    movs r4,#0x0    @ 08111f78 0024
LAB_08111f7a:
    ldr r1,[r5,#0x4]                         @ 08111f7a 6968
    adds r0,r6,#0x0    @ 08111f7c 301c
    bl _Balloc                               @ 08111f7e fff72bfd
    adds r7,r0,#0x0    @ 08111f82 071c
    str r4,[r7,#0xc]                         @ 08111f84 fc60
    ldr r0,[r5,#0x10]                        @ 08111f86 2869
    .hword 0x4681    @ 08111f88 8146
    adds r6,r5,#0x0    @ 08111f8a 2e1c
    adds r6,#0x14    @ 08111f8c 1436
    lsls r0,r0,#0x2    @ 08111f8e 8000
    adds r0,r0,r6    @ 08111f90 8019
    .hword 0x4682    @ 08111f92 8246
    .hword 0x4641    @ 08111f94 4146
    ldr r0,[r1,#0x10]                        @ 08111f96 0869
    movs r3,#0x14    @ 08111f98 1423
    add r3,r8                                @ 08111f9a 4344
    .hword 0x469c    @ 08111f9c 9c46
    lsls r0,r0,#0x2    @ 08111f9e 8000
    add r0,r12                               @ 08111fa0 6044
    str r0,[sp,#0x0]                         @ 08111fa2 0090
    adds r4,r7,#0x0    @ 08111fa4 3c1c
    adds r4,#0x14    @ 08111fa6 1434
    movs r5,#0x0    @ 08111fa8 0025
    ldr r0, lit_newlib_mdiff_low_half_mask_2004 @ 08111faa 1648
    .hword 0x4680    @ 08111fac 8046
LAB_08111fae:
    ldmia r6!,{r1}                           @ 08111fae 02ce
    str r1,[sp,#0x4]                         @ 08111fb0 0191
    .hword 0x4643    @ 08111fb2 4346
    ands r1,r3    @ 08111fb4 1940
    .hword 0x4660    @ 08111fb6 6046
    adds r0,#0x4    @ 08111fb8 0430
    .hword 0x4684    @ 08111fba 8446
    subs r0,#0x4    @ 08111fbc 0438
    ldmia r0!,{r2}                           @ 08111fbe 04c8
    adds r0,r2,#0x0    @ 08111fc0 101c
    ands r0,r3    @ 08111fc2 1840
    subs r1,r1,r0    @ 08111fc4 091a
    adds r0,r1,r5    @ 08111fc6 4819
    asrs r5,r0,#0x10    @ 08111fc8 0514
    ldr r1,[sp,#0x4]                         @ 08111fca 0199
    lsrs r3,r1,#0x10    @ 08111fcc 0b0c
    lsrs r2,r2,#0x10    @ 08111fce 120c
    subs r3,r3,r2    @ 08111fd0 9b1a
    adds r1,r3,r5    @ 08111fd2 5919
    asrs r5,r1,#0x10    @ 08111fd4 0d14
    strh r1,[r4,#0x0]                        @ 08111fd6 2180
    strh r0,[r4,#0x2]                        @ 08111fd8 6080
    adds r4,#0x4    @ 08111fda 0434
    ldr r3,[sp,#0x0]                         @ 08111fdc 009b
    cmp r12,r3                               @ 08111fde 9c45
    bcc LAB_08111fae                         @ 08111fe0 e5d3
    cmp r6,r10                               @ 08111fe2 5645
    bcs LAB_0811200e                         @ 08111fe4 13d2
    ldr r2, lit_newlib_mdiff_low_half_mask_2004 @ 08111fe6 074a
LAB_08111fe8:
    ldmia r6!,{r1}                           @ 08111fe8 02ce
    adds r0,r1,#0x0    @ 08111fea 081c
    ands r0,r2    @ 08111fec 1040
    adds r0,r0,r5    @ 08111fee 4019
    asrs r5,r0,#0x10    @ 08111ff0 0514
    lsrs r1,r1,#0x10    @ 08111ff2 090c
    adds r1,r1,r5    @ 08111ff4 4919
    asrs r5,r1,#0x10    @ 08111ff6 0d14
    strh r1,[r4,#0x0]                        @ 08111ff8 2180
    strh r0,[r4,#0x2]                        @ 08111ffa 6080
    adds r4,#0x4    @ 08111ffc 0434
    cmp r6,r10                               @ 08111ffe 5645
    bcc LAB_08111fe8                         @ 08112000 f2d3
    b LAB_0811200e                           @ 08112002 04e0
lit_newlib_mdiff_low_half_mask_2004:
    .word  NEWLIB_WORD_LOW_HALF_MASK      @ 08112004 ffff0000  Extract low halfwords for subtracting limbs and propagating borrow.
LAB_08112008:
    movs r0,#0x1    @ 08112008 0120
    rsbs r0,r0,#0    @ 0811200a 4042
    add r9,r0                                @ 0811200c 8144
LAB_0811200e:
    subs r4,#0x4    @ 0811200e 043c
    ldr r0,[r4,#0x0]                         @ 08112010 2068
    cmp r0,#0x0                              @ 08112012 0028
    beq LAB_08112008                         @ 08112014 f8d0
    .hword 0x4649    @ 08112016 4946
    str r1,[r7,#0x10]                        @ 08112018 3961
LAB_0811201a:
    adds r0,r7,#0x0    @ 0811201a 381c
    add sp,#0x8                              @ 0811201c 02b0
    pop {r3,r4,r5}                           @ 0811201e 38bc
    .hword 0x4698    @ 08112020 9846
    .hword 0x46a1    @ 08112022 a146
    .hword 0x46aa    @ 08112024 aa46
    pop {r4,r5,r6,r7,pc}                     @ 08112026 f0bd

@ Build a positive binary64 spacing from the input exponent field. Subtract 52 exponent steps and encode the result as normal or subnormal, with a minimum of one least subnormal unit. Return the high word in r0 and low word in r1.
_ulp:
    push {r4,lr}                             @ 08112028 10b5
    ldr r2, lit_binary64_high_exponent_mask_203c @ 0811202a 044a
    ands r2,r0    @ 0811202c 0240
    ldr r0, lit_binary64_exponent_minus_52_delta_2040 @ 0811202e 0448
    adds r2,r2,r0    @ 08112030 1218
    cmp r2,#0x0                              @ 08112032 002a
    ble LAB_08112044                         @ 08112034 06dd
    adds r3,r2,#0x0    @ 08112036 131c
    movs r4,#0x0    @ 08112038 0024
    b LAB_0811206e                           @ 0811203a 18e0
lit_binary64_high_exponent_mask_203c:
    .word  BINARY64_HIGH_EXPONENT_MASK    @ 0811203c 0000f07f  Extract the biased exponent field from the binary64 high word.
lit_binary64_exponent_minus_52_delta_2040:
    .word  BINARY64_EXPONENT_MINUS_52_DELTA @ 08112040 0000c0fc  Subtract 52 encoded exponent steps to compute the binary64 spacing.
LAB_08112044:
    rsbs r0,r2,#0    @ 08112044 5042
    asrs r2,r0,#0x14    @ 08112046 0215
    cmp r2,#0x13                             @ 08112048 132a
    bgt LAB_08112058                         @ 0811204a 05dc
    movs r0,#0x80    @ 0811204c 8020
    lsls r0,r0,#0xc    @ 0811204e 0003
    adds r3,r0,#0x0    @ 08112050 031c
    asrs r3,r2    @ 08112052 1341
    movs r4,#0x0    @ 08112054 0024
    b LAB_0811206e                           @ 08112056 0ae0
LAB_08112058:
    movs r3,#0x0    @ 08112058 0023
    subs r2,#0x14    @ 0811205a 143a
    cmp r2,#0x1e                             @ 0811205c 1e2a
    bgt LAB_0811206a                         @ 0811205e 04dc
    movs r0,#0x1f    @ 08112060 1f20
    subs r0,r0,r2    @ 08112062 801a
    movs r1,#0x1    @ 08112064 0121
    lsls r1,r0    @ 08112066 8140
    b LAB_0811206c                           @ 08112068 00e0
LAB_0811206a:
    movs r1,#0x1    @ 0811206a 0121
LAB_0811206c:
    adds r4,r1,#0x0    @ 0811206c 0c1c
LAB_0811206e:
    adds r1,r4,#0x0    @ 0811206e 211c
    adds r0,r3,#0x0    @ 08112070 181c
    pop {r4,pc}                              @ 08112072 10bd

@ Normalize the most significant words of a Bigint magnitude into the fraction of a binary64 result with exponent bias 1023. Store the significant-bit count of the highest limb through the output pointer. Return the high word in r0 and low word in r1.
_b2d:
    push {r4,r5,r6,r7,lr}                    @ 08112074 f0b5
    .hword 0x4647    @ 08112076 4746
    push {r7}                                @ 08112078 80b4
    sub sp,#0x4                              @ 0811207a 81b0
    adds r4,r1,#0x0    @ 0811207c 0c1c
    movs r1,#0x14    @ 0811207e 1421
    adds r1,r1,r0    @ 08112080 0918
    .hword 0x4688    @ 08112082 8846
    ldr r0,[r0,#0x10]                        @ 08112084 0069
    lsls r0,r0,#0x2    @ 08112086 8000
    adds r5,r1,r0    @ 08112088 0d18
    subs r5,#0x4    @ 0811208a 043d
    ldr r2,[r5,#0x0]                         @ 0811208c 2a68
    adds r0,r2,#0x0    @ 0811208e 101c
    str r2,[sp,#0x0]                         @ 08112090 0092
    bl _hi0bits                              @ 08112092 fff767fd
    adds r3,r0,#0x0    @ 08112096 031c
    movs r0,#0x20    @ 08112098 2020
    subs r0,r0,r3    @ 0811209a c01a
    str r0,[r4,#0x0]                         @ 0811209c 2060
    ldr r2,[sp,#0x0]                         @ 0811209e 009a
    cmp r3,#0xa                              @ 081120a0 0a2b
    bgt LAB_081120d4                         @ 081120a2 17dc
    movs r0,#0xb    @ 081120a4 0b20
    subs r0,r0,r3    @ 081120a6 c01a
    adds r1,r2,#0x0    @ 081120a8 111c
    lsrs r1,r0    @ 081120aa c140
    ldr r0, lit_binary64_one_high_word_20bc  @ 081120ac 0348
    adds r6,r1,#0x0    @ 081120ae 0e1c
    orrs r6,r0    @ 081120b0 0643
    cmp r5,r8                                @ 081120b2 4545
    bls LAB_081120c0                         @ 081120b4 04d9
    subs r5,#0x4    @ 081120b6 043d
    ldr r1,[r5,#0x0]                         @ 081120b8 2968
    b LAB_081120c2                           @ 081120ba 02e0
lit_binary64_one_high_word_20bc:
    .word  BINARY64_ONE_HIGH_WORD         @ 081120bc 0000f03f  Set the exponent bias in the normalized double when right-shifting the high limb.
LAB_081120c0:
    movs r1,#0x0    @ 081120c0 0021
LAB_081120c2:
    adds r0,r3,#0x0    @ 081120c2 181c
    adds r0,#0x15    @ 081120c4 1530
    lsls r2,r0    @ 081120c6 8240
    movs r0,#0xb    @ 081120c8 0b20
    subs r0,r0,r3    @ 081120ca c01a
    lsrs r1,r0    @ 081120cc c140
    adds r7,r2,#0x0    @ 081120ce 171c
    orrs r7,r1    @ 081120d0 0f43
    b LAB_08112120                           @ 081120d2 25e0
LAB_081120d4:
    cmp r5,r8                                @ 081120d4 4545
    bls LAB_081120de                         @ 081120d6 02d9
    subs r5,#0x4    @ 081120d8 043d
    ldr r4,[r5,#0x0]                         @ 081120da 2c68
    b LAB_081120e0                           @ 081120dc 00e0
LAB_081120de:
    movs r4,#0x0    @ 081120de 0024
LAB_081120e0:
    subs r3,#0xb    @ 081120e0 0b3b
    cmp r3,#0x0                              @ 081120e2 002b
    beq LAB_08112118                         @ 081120e4 18d0
    lsls r2,r3    @ 081120e6 9a40
    movs r0,#0x20    @ 081120e8 2020
    subs r0,r0,r3    @ 081120ea c01a
    adds r1,r4,#0x0    @ 081120ec 211c
    lsrs r1,r0    @ 081120ee c140
    ldr r0, lit_binary64_one_high_word_2104  @ 081120f0 0448
    orrs r1,r0    @ 081120f2 0143
    adds r6,r2,#0x0    @ 081120f4 161c
    orrs r6,r1    @ 081120f6 0e43
    cmp r5,r8                                @ 081120f8 4545
    bls LAB_08112108                         @ 081120fa 05d9
    subs r5,#0x4    @ 081120fc 043d
    ldr r2,[r5,#0x0]                         @ 081120fe 2a68
    b LAB_0811210a                           @ 08112100 03e0
    .zero  0x2
lit_binary64_one_high_word_2104:
    .word  BINARY64_ONE_HIGH_WORD         @ 08112104 0000f03f  Set the exponent bias when the normalized fraction spans the two upper limbs.
LAB_08112108:
    movs r2,#0x0    @ 08112108 0022
LAB_0811210a:
    lsls r4,r3    @ 0811210a 9c40
    movs r0,#0x20    @ 0811210c 2020
    subs r0,r0,r3    @ 0811210e c01a
    lsrs r2,r0    @ 08112110 c240
    adds r7,r4,#0x0    @ 08112112 271c
    orrs r7,r2    @ 08112114 1743
    b LAB_08112120                           @ 08112116 03e0
LAB_08112118:
    ldr r0, lit_binary64_one_high_word_212c  @ 08112118 0448
    adds r6,r2,#0x0    @ 0811211a 161c
    orrs r6,r0    @ 0811211c 0643
    adds r7,r4,#0x0    @ 0811211e 271c
LAB_08112120:
    adds r1,r7,#0x0    @ 08112120 391c
    adds r0,r6,#0x0    @ 08112122 301c
    add sp,#0x4                              @ 08112124 01b0
    pop {r3}                                 @ 08112126 08bc
    .hword 0x4698    @ 08112128 9846
    pop {r4,r5,r6,r7,pc}                     @ 0811212a f0bd
lit_binary64_one_high_word_212c:
    .word  BINARY64_ONE_HIGH_WORD         @ 0811212c 0000f03f  Set the exponent bias for the already aligned high limb.

@ Convert a binary64 magnitude into a Bigint significand and output a binary exponent and bit count. Restore the implicit leading bit for a nonzero exponent field and remove trailing zero bits across the fraction words. The input high and low words are in r1 and r2.
_d2b:
    push {r4,r5,r6,r7,lr}                    @ 08112130 f0b5
    .hword 0x4657    @ 08112132 5746
    .hword 0x464e    @ 08112134 4e46
    .hword 0x4645    @ 08112136 4546
    push {r5,r6,r7}                          @ 08112138 e0b4
    sub sp,#0x8                              @ 0811213a 82b0
    .hword 0x4699    @ 0811213c 9946
    ldr r3,[sp,#0x28]                        @ 0811213e 0a9b
    .hword 0x469a    @ 08112140 9a46
    adds r5,r2,#0x0    @ 08112142 151c
    adds r4,r1,#0x0    @ 08112144 0c1c
    movs r1,#0x1    @ 08112146 0121
    bl _Balloc                               @ 08112148 fff746fc
    adds r6,r0,#0x0    @ 0811214c 061c
    movs r0,#0x14    @ 0811214e 1420
    adds r0,r0,r6    @ 08112150 8019
    .hword 0x4680    @ 08112152 8046
    ldr r2, lit_binary64_high_fraction_mask_2198 @ 08112154 104a
    adds r1,r4,#0x0    @ 08112156 211c
    ands r2,r1    @ 08112158 0a40
    str r2,[sp,#0x4]                         @ 0811215a 0192
    ldr r0, lit_binary64_high_magnitude_mask_219c @ 0811215c 0f48
    ands r4,r0    @ 0811215e 0440
    lsrs r7,r4,#0x14    @ 08112160 270d
    cmp r7,#0x0                              @ 08112162 002f
    beq LAB_0811216e                         @ 08112164 03d0
    movs r0,#0x80    @ 08112166 8020
    lsls r0,r0,#0xd    @ 08112168 4003
    orrs r0,r2    @ 0811216a 1043
    str r0,[sp,#0x4]                         @ 0811216c 0190
LAB_0811216e:
    str r5,[sp,#0x0]                         @ 0811216e 0095
    cmp r5,#0x0                              @ 08112170 002d
    beq LAB_081121b8                         @ 08112172 21d0
    .hword 0x4668    @ 08112174 6846
    bl _lo0bits                              @ 08112176 fff721fd
    adds r2,r0,#0x0    @ 0811217a 021c
    cmp r2,#0x0                              @ 0811217c 002a
    beq LAB_081121a0                         @ 0811217e 0fd0
    movs r0,#0x20    @ 08112180 2020
    subs r0,r0,r2    @ 08112182 801a
    ldr r1,[sp,#0x4]                         @ 08112184 0199
    lsls r1,r0    @ 08112186 8140
    ldr r0,[sp,#0x0]                         @ 08112188 0098
    orrs r0,r1    @ 0811218a 0843
    str r0,[r6,#0x14]                        @ 0811218c 7061
    ldr r0,[sp,#0x4]                         @ 0811218e 0198
    lsrs r0,r2    @ 08112190 d040
    str r0,[sp,#0x4]                         @ 08112192 0190
    b LAB_081121a4                           @ 08112194 06e0
    .zero  0x2
lit_binary64_high_fraction_mask_2198:
    .word  BINARY64_HIGH_FRACTION_MASK    @ 08112198 ffff0f00  Extract the upper 20 fraction bits of the binary64 magnitude.
lit_binary64_high_magnitude_mask_219c:
    .word  BINARY64_HIGH_MAGNITUDE_MASK   @ 0811219c ffffff7f  Clear the sign in the high word before reading its encoded exponent.
LAB_081121a0:
    ldr r0,[sp,#0x0]                         @ 081121a0 0098
    str r0,[r6,#0x14]                        @ 081121a2 7061
LAB_081121a4:
    ldr r0,[sp,#0x4]                         @ 081121a4 0198
    .hword 0x4641    @ 081121a6 4146
    str r0,[r1,#0x4]                         @ 081121a8 4860
    movs r1,#0x1    @ 081121aa 0121
    cmp r0,#0x0                              @ 081121ac 0028
    beq LAB_081121b2                         @ 081121ae 00d0
    movs r1,#0x2    @ 081121b0 0221
LAB_081121b2:
    str r1,[r6,#0x10]                        @ 081121b2 3161
    adds r4,r1,#0x0    @ 081121b4 0c1c
    b LAB_081121cc                           @ 081121b6 09e0
LAB_081121b8:
    add r0,sp,#0x4                           @ 081121b8 01a8
    bl _lo0bits                              @ 081121ba fff7fffc
    adds r2,r0,#0x0    @ 081121be 021c
    ldr r0,[sp,#0x4]                         @ 081121c0 0198
    str r0,[r6,#0x14]                        @ 081121c2 7061
    movs r0,#0x1    @ 081121c4 0120
    str r0,[r6,#0x10]                        @ 081121c6 3061
    movs r4,#0x1    @ 081121c8 0124
    adds r2,#0x20    @ 081121ca 2032
LAB_081121cc:
    cmp r7,#0x0                              @ 081121cc 002f
    beq LAB_081121e8                         @ 081121ce 0bd0
    ldr r3, lit_binary64_normal_integer_exponent_delta_21e4 @ 081121d0 044b
    adds r0,r2,r3    @ 081121d2 d018
    adds r0,r7,r0    @ 081121d4 3818
    .hword 0x4649    @ 081121d6 4946
    str r0,[r1,#0x0]                         @ 081121d8 0860
    movs r0,#0x35    @ 081121da 3520
    subs r0,r0,r2    @ 081121dc 801a
    .hword 0x4653    @ 081121de 5346
    str r0,[r3,#0x0]                         @ 081121e0 1860
    b LAB_08112204                           @ 081121e2 0fe0
lit_binary64_normal_integer_exponent_delta_21e4:
    .word  BINARY64_NORMAL_INTEGER_EXPONENT_DELTA @ 081121e4 cdfbffff  Add encoded exponent and removed trailing-bit count to -1075 for a normal input.
LAB_081121e8:
    ldr r1, lit_binary64_subnormal_integer_exponent_base_2214 @ 081121e8 0a49
    adds r0,r2,r1    @ 081121ea 5018
    .hword 0x464b    @ 081121ec 4b46
    str r0,[r3,#0x0]                         @ 081121ee 1860
    lsls r0,r4,#0x2    @ 081121f0 a000
    add r0,r8                                @ 081121f2 4044
    subs r0,#0x4    @ 081121f4 0438
    ldr r0,[r0,#0x0]                         @ 081121f6 0068
    bl _hi0bits                              @ 081121f8 fff7b4fc
    lsls r1,r4,#0x5    @ 081121fc 6101
    subs r1,r1,r0    @ 081121fe 091a
    .hword 0x4650    @ 08112200 5046
    str r1,[r0,#0x0]                         @ 08112202 0160
LAB_08112204:
    adds r0,r6,#0x0    @ 08112204 301c
    add sp,#0x8                              @ 08112206 02b0
    pop {r3,r4,r5}                           @ 08112208 38bc
    .hword 0x4698    @ 0811220a 9846
    .hword 0x46a1    @ 0811220c a146
    .hword 0x46aa    @ 0811220e aa46
    pop {r4,r5,r6,r7,pc}                     @ 08112210 f0bd
    .zero  0x2
lit_binary64_subnormal_integer_exponent_base_2214:
    .word  BINARY64_SUBNORMAL_INTEGER_EXPONENT_BASE @ 08112214 cefbffff  Add the removed trailing-bit count to -1074 for exponent-field-zero input.

@ Approximate a ratio of two Bigint magnitudes. Convert both with _b2d, adjust for the difference in their top-limb bit counts and whole limb counts, then divide the normalized binary64 values. Return the high word in r0 and low word in r1.
_ratio:
    push {r4,r5,r6,r7,lr}                    @ 08112218 f0b5
    sub sp,#0x10                             @ 0811221a 84b0
    adds r4,r0,#0x0    @ 0811221c 041c
    adds r5,r1,#0x0    @ 0811221e 0d1c
    .hword 0x4669    @ 08112220 6946
    bl _b2d                                  @ 08112222 fff727ff
    str r0,[sp,#0x8]                         @ 08112226 0290
    str r1,[sp,#0xc]                         @ 08112228 0391
    add r1,sp,#0x4                           @ 0811222a 01a9
    adds r0,r5,#0x0    @ 0811222c 281c
    bl _b2d                                  @ 0811222e fff721ff
    adds r7,r1,#0x0    @ 08112232 0f1c
    adds r6,r0,#0x0    @ 08112234 061c
    ldr r2,[sp,#0x0]                         @ 08112236 009a
    ldr r0,[sp,#0x4]                         @ 08112238 0198
    subs r2,r2,r0    @ 0811223a 121a
    ldr r0,[r4,#0x10]                        @ 0811223c 2069
    ldr r1,[r5,#0x10]                        @ 0811223e 2969
    subs r0,r0,r1    @ 08112240 401a
    lsls r0,r0,#0x5    @ 08112242 4001
    adds r0,r2,r0    @ 08112244 1018
    cmp r0,#0x0                              @ 08112246 0028
    ble LAB_08112254                         @ 08112248 04dd
    lsls r0,r0,#0x14    @ 0811224a 0005
    ldr r1,[sp,#0x8]                         @ 0811224c 0299
    adds r0,r1,r0    @ 0811224e 0818
    str r0,[sp,#0x8]                         @ 08112250 0290
    b LAB_08112258                           @ 08112252 01e0
LAB_08112254:
    lsls r0,r0,#0x14    @ 08112254 0005
    subs r6,r6,r0    @ 08112256 361a
LAB_08112258:
    ldr r0,[sp,#0x8]                         @ 08112258 0298
    ldr r1,[sp,#0xc]                         @ 0811225a 0399
    adds r3,r7,#0x0    @ 0811225c 3b1c
    adds r2,r6,#0x0    @ 0811225e 321c
    bl __divdf3                              @ 08112260 01f0d0f8
    add sp,#0x10                             @ 08112264 04b0
    pop {r4,r5,r6,r7,pc}                     @ 08112266 f0bd

@ Return 10 raised to a nonnegative integer exponent as binary64. Read the shared table through exponent 23, or start at 1.0 and multiply repeatedly by 10.0. Return the high word in r0 and low word in r1.
_mprec_log10:
    push {r4,lr}                             @ 08112268 10b5
    adds r4,r0,#0x0    @ 0811226a 041c
    ldr r1, lit_binary64_zero_word_2284      @ 0811226c 0549
    ldr r0, lit_binary64_one_high_word_2280  @ 0811226e 0448
    cmp r4,#0x17                             @ 08112270 172c
    bgt LAB_0811228c                         @ 08112272 0bdc
    ldr r0, lit_newlib_decimal_powers_of_ten_2288 @ 08112274 0448
    lsls r1,r4,#0x3    @ 08112276 e100
    adds r1,r1,r0    @ 08112278 0918
    ldr r0,[r1,#0x0]                         @ 0811227a 0868
    ldr r1,[r1,#0x4]                         @ 0811227c 4968
    b LAB_0811229e                           @ 0811227e 0ee0
lit_binary64_one_high_word_2280:
    .word  BINARY64_ONE_HIGH_WORD         @ 08112280 0000f03f  High word of the initial 1.0 for repeated decimal scaling.
lit_binary64_zero_word_2284:
    .word  BINARY64_ZERO_WORD             @ 08112284 00000000  Low word of the initial 1.0 for repeated decimal scaling.
lit_newlib_decimal_powers_of_ten_2288:
    .word  newlib_decimal_powers_of_ten   @ 08112288 8c86e509  Use the shared decimal power table for nonnegative exponents through 23.
LAB_0811228c:
    cmp r4,#0x0                              @ 0811228c 002c
    ble LAB_0811229e                         @ 0811228e 06dd
LAB_08112290:
    ldr r3, lit_binary64_zero_word_22a4      @ 08112290 044b
    ldr r2, lit_binary64_ten_high_word_22a0  @ 08112292 034a
    bl __muldf3                              @ 08112294 00f062ff
    subs r4,#0x1    @ 08112298 013c
    cmp r4,#0x0                              @ 0811229a 002c
    bgt LAB_08112290                         @ 0811229c f8dc
LAB_0811229e:
    pop {r4,pc}                              @ 0811229e 10bd
lit_binary64_ten_high_word_22a0:
    .word  BINARY64_TEN_HIGH_WORD         @ 081122a0 00002440  High word of the 10.0 multiplier for repeated decimal scaling.
lit_binary64_zero_word_22a4:
    .word  BINARY64_ZERO_WORD             @ 081122a4 00000000  Low word of the 10.0 multiplier for repeated decimal scaling.

@ Resize an allocation using the supplied reentrancy record. Try the top chunk and adjacent free chunks before allocating a replacement. When moving data, copy the old chunk size minus four bytes. Free a usable split remainder or the old allocation as appropriate. A null input delegates to _malloc_r, and allocation failure returns NULL.
_realloc_r:
    push {r4,r5,r6,r7,lr}                    @ 081122a8 f0b5
    .hword 0x4657    @ 081122aa 5746
    .hword 0x464e    @ 081122ac 4e46
    .hword 0x4645    @ 081122ae 4546
    push {r5,r6,r7}                          @ 081122b0 e0b4
    sub sp,#0x8                              @ 081122b2 82b0
    str r0,[sp,#0x0]                         @ 081122b4 0090
    adds r5,r1,#0x0    @ 081122b6 0d1c
    str r2,[sp,#0x4]                         @ 081122b8 0192
    cmp r5,#0x0                              @ 081122ba 002d
    bne LAB_081122c6                         @ 081122bc 03d1
    adds r1,r2,#0x0    @ 081122be 111c
    bl _malloc_r                             @ 081122c0 fff7a6f9
    b LAB_08112592                           @ 081122c4 65e1
LAB_081122c6:
    ldr r0,[sp,#0x0]                         @ 081122c6 0098
    bl stub_malloc_lock                      @ 081122c8 fff782fb
    adds r4,r5,#0x0    @ 081122cc 2c1c
    subs r4,#0x8    @ 081122ce 083c
    adds r7,r4,#0x0    @ 081122d0 271c
    ldr r0,[r4,#0x4]                         @ 081122d2 6068
    .hword 0x4681    @ 081122d4 8146
    movs r0,#0x4    @ 081122d6 0420
    rsbs r0,r0,#0    @ 081122d8 4042
    .hword 0x4649    @ 081122da 4946
    ands r1,r0    @ 081122dc 0140
    .hword 0x4689    @ 081122de 8946
    .hword 0x46c8    @ 081122e0 c846
    ldr r0,[sp,#0x4]                         @ 081122e2 0198
    adds r0,#0xb    @ 081122e4 0b30
    cmp r0,#0x16                             @ 081122e6 1628
    ble LAB_081122f8                         @ 081122e8 06dd
    movs r3,#0x8    @ 081122ea 0823
    rsbs r3,r3,#0    @ 081122ec 5b42
    .hword 0x469a    @ 081122ee 9a46
    .hword 0x4651    @ 081122f0 5146
    ands r1,r0    @ 081122f2 0140
    .hword 0x468a    @ 081122f4 8a46
    b LAB_081122fc                           @ 081122f6 01e0
LAB_081122f8:
    movs r3,#0x10    @ 081122f8 1023
    .hword 0x469a    @ 081122fa 9a46
LAB_081122fc:
    cmp r8,r10                               @ 081122fc d045
    blt LAB_08112302                         @ 081122fe 00db
    b LAB_08112544                           @ 08112300 20e1
LAB_08112302:
    .hword 0x4640    @ 08112302 4046
    adds r6,r7,r0    @ 08112304 3e18
    ldr r0, lit_newlib_malloc_bin_state_2360 @ 08112306 1648
    ldr r2,[r0,#0x8]                         @ 08112308 8268
    .hword 0x4684    @ 0811230a 8446
    cmp r6,r2                                @ 0811230c 9642
    beq LAB_08112324                         @ 0811230e 09d0
    ldr r0,[r6,#0x4]                         @ 08112310 7068
    movs r1,#0x2    @ 08112312 0221
    rsbs r1,r1,#0    @ 08112314 4942
    ands r0,r1    @ 08112316 0840
    adds r0,r6,r0    @ 08112318 3018
    ldr r0,[r0,#0x4]                         @ 0811231a 4068
    movs r1,#0x1    @ 0811231c 0121
    ands r0,r1    @ 0811231e 0840
    cmp r0,#0x0                              @ 08112320 0028
    bne LAB_08112378                         @ 08112322 29d1
LAB_08112324:
    ldr r3,[r6,#0x4]                         @ 08112324 7368
    movs r0,#0x4    @ 08112326 0420
    rsbs r0,r0,#0    @ 08112328 4042
    ands r3,r0    @ 0811232a 0340
    cmp r6,r2                                @ 0811232c 9642
    bne LAB_08112364                         @ 0811232e 19d1
    .hword 0x464c    @ 08112330 4c46
    adds r1,r3,r4    @ 08112332 1919
    .hword 0x4650    @ 08112334 5046
    adds r0,#0x10    @ 08112336 1030
    cmp r1,r0                                @ 08112338 8142
    blt LAB_0811237c                         @ 0811233a 1fdb
    .hword 0x4655    @ 0811233c 5546
    adds r2,r7,r5    @ 0811233e 7a19
    .hword 0x4660    @ 08112340 6046
    str r2,[r0,#0x8]                         @ 08112342 8260
    subs r0,r1,r5    @ 08112344 481b
    movs r1,#0x1    @ 08112346 0121
    orrs r0,r1    @ 08112348 0843
    str r0,[r2,#0x4]                         @ 0811234a 5060
    ldr r0,[r7,#0x4]                         @ 0811234c 7868
    ands r0,r1    @ 0811234e 0840
    orrs r0,r5    @ 08112350 2843
    str r0,[r7,#0x4]                         @ 08112352 7860
    ldr r0,[sp,#0x0]                         @ 08112354 0098
    bl stub_malloc_unlock                    @ 08112356 fff73dfb
    adds r0,r7,#0x0    @ 0811235a 381c
    b LAB_08112590                           @ 0811235c 18e1
    .zero  0x2
lit_newlib_malloc_bin_state_2360:
    .word  newlib_malloc_bin_state        @ 08112360 984ded09  Read the top chunk at state offset 8 before checking forward growth.
LAB_08112364:
    .hword 0x4649    @ 08112364 4946
    adds r2,r3,r1    @ 08112366 5a18
    cmp r2,r10                               @ 08112368 5245
    blt LAB_0811237c                         @ 0811236a 07db
    ldr r1,[r6,#0xc]                         @ 0811236c f168
    ldr r0,[r6,#0x8]                         @ 0811236e b068
    str r1,[r0,#0xc]                         @ 08112370 c160
    str r0,[r1,#0x8]                         @ 08112372 8860
    .hword 0x4691    @ 08112374 9146
    b LAB_08112544                           @ 08112376 e5e0
LAB_08112378:
    movs r6,#0x0    @ 08112378 0026
    movs r3,#0x0    @ 0811237a 0023
LAB_0811237c:
    ldr r0,[r7,#0x4]                         @ 0811237c 7868
    movs r1,#0x1    @ 0811237e 0121
    ands r0,r1    @ 08112380 0840
    cmp r0,#0x0                              @ 08112382 0028
    beq LAB_08112388                         @ 08112384 00d0
    b LAB_081124b2                           @ 08112386 94e0
LAB_08112388:
    ldr r0,[r7,#0x0]                         @ 08112388 3868
    subs r2,r7,r0    @ 0811238a 3a1a
    ldr r1,[r2,#0x4]                         @ 0811238c 5168
    movs r0,#0x4    @ 0811238e 0420
    rsbs r0,r0,#0    @ 08112390 4042
    ands r1,r0    @ 08112392 0140
    cmp r6,#0x0                              @ 08112394 002e
    beq LAB_08112444                         @ 08112396 55d0
    .hword 0x4664    @ 08112398 6446
    ldr r0,[r4,#0x8]                         @ 0811239a a068
    cmp r6,r0                                @ 0811239c 8642
    bne LAB_08112430                         @ 0811239e 47d1
    adds r0,r3,r1    @ 081123a0 5818
    .hword 0x464c    @ 081123a2 4c46
    adds r3,r0,r4    @ 081123a4 0319
    .hword 0x4650    @ 081123a6 5046
    adds r0,#0x10    @ 081123a8 1030
    cmp r3,r0                                @ 081123aa 8342
    blt LAB_08112444                         @ 081123ac 4adb
    ldr r1,[r2,#0xc]                         @ 081123ae d168
    ldr r0,[r2,#0x8]                         @ 081123b0 9068
    str r1,[r0,#0xc]                         @ 081123b2 c160
    str r0,[r1,#0x8]                         @ 081123b4 8860
    adds r4,r2,#0x0    @ 081123b6 141c
    .hword 0x4699    @ 081123b8 9946
    adds r6,r4,#0x0    @ 081123ba 261c
    adds r6,#0x8    @ 081123bc 0836
    .hword 0x4642    @ 081123be 4246
    subs r2,#0x4    @ 081123c0 043a
    cmp r2,#0x24                             @ 081123c2 242a
    bhi LAB_08112406                         @ 081123c4 1fd8
    adds r1,r5,#0x0    @ 081123c6 291c
    adds r3,r6,#0x0    @ 081123c8 331c
    cmp r2,#0x13                             @ 081123ca 132a
    bls LAB_081123f8                         @ 081123cc 14d9
    ldmia r1!,{r0}                           @ 081123ce 01c9
    str r0,[r4,#0x8]                         @ 081123d0 a060
    ldr r0,[r5,#0x4]                         @ 081123d2 6868
    str r0,[r4,#0xc]                         @ 081123d4 e060
    adds r1,#0x4    @ 081123d6 0431
    adds r3,r4,#0x0    @ 081123d8 231c
    adds r3,#0x10    @ 081123da 1033
    cmp r2,#0x1b                             @ 081123dc 1b2a
    bls LAB_081123f8                         @ 081123de 0bd9
    ldmia r1!,{r0}                           @ 081123e0 01c9
    str r0,[r4,#0x10]                        @ 081123e2 2061
    ldmia r1!,{r0}                           @ 081123e4 01c9
    str r0,[r4,#0x14]                        @ 081123e6 6061
    adds r3,#0x8    @ 081123e8 0833
    cmp r2,#0x23                             @ 081123ea 232a
    bls LAB_081123f8                         @ 081123ec 04d9
    ldmia r1!,{r0}                           @ 081123ee 01c9
    str r0,[r4,#0x18]                        @ 081123f0 a061
    ldmia r1!,{r0}                           @ 081123f2 01c9
    str r0,[r4,#0x1c]                        @ 081123f4 e061
    adds r3,#0x8    @ 081123f6 0833
LAB_081123f8:
    ldmia r1!,{r0}                           @ 081123f8 01c9
    stmia r3!,{r0}                           @ 081123fa 01c3
    ldmia r1!,{r0}                           @ 081123fc 01c9
    stmia r3!,{r0}                           @ 081123fe 01c3
    ldr r0,[r1,#0x0]                         @ 08112400 0868
    str r0,[r3,#0x0]                         @ 08112402 1860
    b LAB_0811240e                           @ 08112404 03e0
LAB_08112406:
    adds r0,r6,#0x0    @ 08112406 301c
    adds r1,r5,#0x0    @ 08112408 291c
    bl memcpy                                @ 0811240a fcf7a7fa
LAB_0811240e:
    ldr r0, lit_newlib_malloc_bin_state_242c @ 0811240e 0748
    .hword 0x4655    @ 08112410 5546
    adds r2,r4,r5    @ 08112412 6219
    str r2,[r0,#0x8]                         @ 08112414 8260
    .hword 0x4649    @ 08112416 4946
    subs r0,r1,r5    @ 08112418 481b
    movs r1,#0x1    @ 0811241a 0121
    orrs r0,r1    @ 0811241c 0843
    str r0,[r2,#0x4]                         @ 0811241e 5060
    ldr r0,[r4,#0x4]                         @ 08112420 6068
    ands r0,r1    @ 08112422 0840
    orrs r0,r5    @ 08112424 2843
    str r0,[r4,#0x4]                         @ 08112426 6060
    b LAB_0811253a                           @ 08112428 87e0
    .zero  0x2
lit_newlib_malloc_bin_state_242c:
    .word  newlib_malloc_bin_state        @ 0811242c 984ded09  Replace the top chunk at state offset 8 after relocating into the preceding free chunk.
LAB_08112430:
    adds r0,r3,r1    @ 08112430 5818
    .hword 0x464c    @ 08112432 4c46
    adds r3,r0,r4    @ 08112434 0319
    cmp r3,r10                               @ 08112436 5345
    blt LAB_08112444                         @ 08112438 04db
    ldr r1,[r6,#0xc]                         @ 0811243a f168
    ldr r0,[r6,#0x8]                         @ 0811243c b068
    str r1,[r0,#0xc]                         @ 0811243e c160
    str r0,[r1,#0x8]                         @ 08112440 8860
    b LAB_08112450                           @ 08112442 05e0
LAB_08112444:
    cmp r2,#0x0                              @ 08112444 002a
    beq LAB_081124b2                         @ 08112446 34d0
    .hword 0x4648    @ 08112448 4846
    adds r3,r1,r0    @ 0811244a 0b18
    cmp r3,r10                               @ 0811244c 5345
    blt LAB_081124b2                         @ 0811244e 30db
LAB_08112450:
    ldr r1,[r2,#0xc]                         @ 08112450 d168
    ldr r0,[r2,#0x8]                         @ 08112452 9068
    str r1,[r0,#0xc]                         @ 08112454 c160
    str r0,[r1,#0x8]                         @ 08112456 8860
    adds r4,r2,#0x0    @ 08112458 141c
    .hword 0x4699    @ 0811245a 9946
    adds r6,r4,#0x0    @ 0811245c 261c
    adds r6,#0x8    @ 0811245e 0836
    .hword 0x4642    @ 08112460 4246
    subs r2,#0x4    @ 08112462 043a
    cmp r2,#0x24                             @ 08112464 242a
    bhi LAB_081124a8                         @ 08112466 1fd8
    adds r1,r5,#0x0    @ 08112468 291c
    adds r3,r6,#0x0    @ 0811246a 331c
    cmp r2,#0x13                             @ 0811246c 132a
    bls LAB_0811249a                         @ 0811246e 14d9
    ldmia r1!,{r0}                           @ 08112470 01c9
    str r0,[r4,#0x8]                         @ 08112472 a060
    ldr r0,[r5,#0x4]                         @ 08112474 6868
    str r0,[r4,#0xc]                         @ 08112476 e060
    adds r1,#0x4    @ 08112478 0431
    adds r3,r4,#0x0    @ 0811247a 231c
    adds r3,#0x10    @ 0811247c 1033
    cmp r2,#0x1b                             @ 0811247e 1b2a
    bls LAB_0811249a                         @ 08112480 0bd9
    ldmia r1!,{r0}                           @ 08112482 01c9
    str r0,[r4,#0x10]                        @ 08112484 2061
    ldmia r1!,{r0}                           @ 08112486 01c9
    str r0,[r4,#0x14]                        @ 08112488 6061
    adds r3,#0x8    @ 0811248a 0833
    cmp r2,#0x23                             @ 0811248c 232a
    bls LAB_0811249a                         @ 0811248e 04d9
    ldmia r1!,{r0}                           @ 08112490 01c9
    str r0,[r4,#0x18]                        @ 08112492 a061
    ldmia r1!,{r0}                           @ 08112494 01c9
    str r0,[r4,#0x1c]                        @ 08112496 e061
    adds r3,#0x8    @ 08112498 0833
LAB_0811249a:
    ldmia r1!,{r0}                           @ 0811249a 01c9
    stmia r3!,{r0}                           @ 0811249c 01c3
    ldmia r1!,{r0}                           @ 0811249e 01c9
    stmia r3!,{r0}                           @ 081124a0 01c3
    ldr r0,[r1,#0x0]                         @ 081124a2 0868
    str r0,[r3,#0x0]                         @ 081124a4 1860
    b LAB_08112544                           @ 081124a6 4de0
LAB_081124a8:
    adds r0,r6,#0x0    @ 081124a8 301c
    adds r1,r5,#0x0    @ 081124aa 291c
    bl memcpy                                @ 081124ac fcf756fa
    b LAB_08112544                           @ 081124b0 48e0
LAB_081124b2:
    ldr r0,[sp,#0x0]                         @ 081124b2 0098
    ldr r1,[sp,#0x4]                         @ 081124b4 0199
    bl _malloc_r                             @ 081124b6 fff7abf8
    adds r6,r0,#0x0    @ 081124ba 061c
    cmp r6,#0x0                              @ 081124bc 002e
    bne LAB_081124ca                         @ 081124be 04d1
    ldr r0,[sp,#0x0]                         @ 081124c0 0098
    bl stub_malloc_unlock                    @ 081124c2 fff787fa
    movs r0,#0x0    @ 081124c6 0020
    b LAB_08112592                           @ 081124c8 63e0
LAB_081124ca:
    adds r4,r6,#0x0    @ 081124ca 341c
    subs r4,#0x8    @ 081124cc 083c
    ldr r0,[r7,#0x4]                         @ 081124ce 7868
    movs r1,#0x2    @ 081124d0 0221
    rsbs r1,r1,#0    @ 081124d2 4942
    ands r0,r1    @ 081124d4 0840
    adds r0,r7,r0    @ 081124d6 3818
    cmp r4,r0                                @ 081124d8 8442
    bne LAB_081124e8                         @ 081124da 05d1
    ldr r0,[r4,#0x4]                         @ 081124dc 6068
    subs r1,#0x2    @ 081124de 0239
    ands r0,r1    @ 081124e0 0840
    add r9,r0                                @ 081124e2 8144
    adds r4,r7,#0x0    @ 081124e4 3c1c
    b LAB_08112544                           @ 081124e6 2de0
LAB_081124e8:
    .hword 0x4642    @ 081124e8 4246
    subs r2,#0x4    @ 081124ea 043a
    cmp r2,#0x24                             @ 081124ec 242a
    bhi LAB_0811252a                         @ 081124ee 1cd8
    adds r1,r5,#0x0    @ 081124f0 291c
    adds r3,r6,#0x0    @ 081124f2 331c
    cmp r2,#0x13                             @ 081124f4 132a
    bls LAB_0811251c                         @ 081124f6 11d9
    ldmia r1!,{r0}                           @ 081124f8 01c9
    stmia r3!,{r0}                           @ 081124fa 01c3
    ldr r0,[r5,#0x4]                         @ 081124fc 6868
    str r0,[r6,#0x4]                         @ 081124fe 7060
    adds r1,#0x4    @ 08112500 0431
    adds r3,#0x4    @ 08112502 0433
    cmp r2,#0x1b                             @ 08112504 1b2a
    bls LAB_0811251c                         @ 08112506 09d9
    ldmia r1!,{r0}                           @ 08112508 01c9
    stmia r3!,{r0}                           @ 0811250a 01c3
    ldmia r1!,{r0}                           @ 0811250c 01c9
    stmia r3!,{r0}                           @ 0811250e 01c3
    cmp r2,#0x23                             @ 08112510 232a
    bls LAB_0811251c                         @ 08112512 03d9
    ldmia r1!,{r0}                           @ 08112514 01c9
    stmia r3!,{r0}                           @ 08112516 01c3
    ldmia r1!,{r0}                           @ 08112518 01c9
    stmia r3!,{r0}                           @ 0811251a 01c3
LAB_0811251c:
    ldmia r1!,{r0}                           @ 0811251c 01c9
    stmia r3!,{r0}                           @ 0811251e 01c3
    ldmia r1!,{r0}                           @ 08112520 01c9
    stmia r3!,{r0}                           @ 08112522 01c3
    ldr r0,[r1,#0x0]                         @ 08112524 0868
    str r0,[r3,#0x0]                         @ 08112526 1860
    b LAB_08112532                           @ 08112528 03e0
LAB_0811252a:
    adds r0,r6,#0x0    @ 0811252a 301c
    adds r1,r5,#0x0    @ 0811252c 291c
    bl memcpy                                @ 0811252e fcf715fa
LAB_08112532:
    ldr r0,[sp,#0x0]                         @ 08112532 0098
    adds r1,r5,#0x0    @ 08112534 291c
    bl _free_r                               @ 08112536 fef7effd
LAB_0811253a:
    ldr r0,[sp,#0x0]                         @ 0811253a 0098
    bl stub_malloc_unlock                    @ 0811253c fff74afa
    adds r0,r6,#0x0    @ 08112540 301c
    b LAB_08112592                           @ 08112542 26e0
LAB_08112544:
    .hword 0x4649    @ 08112544 4946
    .hword 0x4653    @ 08112546 5346
    subs r2,r1,r3    @ 08112548 ca1a
    cmp r2,#0xf                              @ 0811254a 0f2a
    bls LAB_08112574                         @ 0811254c 12d9
    adds r1,r4,r3    @ 0811254e e118
    ldr r0,[r4,#0x4]                         @ 08112550 6068
    movs r3,#0x1    @ 08112552 0123
    ands r0,r3    @ 08112554 1840
    .hword 0x4655    @ 08112556 5546
    orrs r0,r5    @ 08112558 2843
    str r0,[r4,#0x4]                         @ 0811255a 6060
    adds r0,r2,#0x0    @ 0811255c 101c
    orrs r0,r3    @ 0811255e 1843
    str r0,[r1,#0x4]                         @ 08112560 4860
    adds r2,r1,r2    @ 08112562 8a18
    ldr r0,[r2,#0x4]                         @ 08112564 5068
    orrs r0,r3    @ 08112566 1843
    str r0,[r2,#0x4]                         @ 08112568 5060
    adds r1,#0x8    @ 0811256a 0831
    ldr r0,[sp,#0x0]                         @ 0811256c 0098
    bl _free_r                               @ 0811256e fef7d3fd
    b LAB_08112588                           @ 08112572 09e0
LAB_08112574:
    ldr r0,[r4,#0x4]                         @ 08112574 6068
    movs r2,#0x1    @ 08112576 0122
    ands r0,r2    @ 08112578 1040
    .hword 0x4649    @ 0811257a 4946
    orrs r0,r1    @ 0811257c 0843
    str r0,[r4,#0x4]                         @ 0811257e 6060
    adds r1,r4,r1    @ 08112580 6118
    ldr r0,[r1,#0x4]                         @ 08112582 4868
    orrs r0,r2    @ 08112584 1043
    str r0,[r1,#0x4]                         @ 08112586 4860
LAB_08112588:
    ldr r0,[sp,#0x0]                         @ 08112588 0098
    bl stub_malloc_unlock                    @ 0811258a fff723fa
    adds r0,r4,#0x0    @ 0811258e 201c
LAB_08112590:
    adds r0,#0x8    @ 08112590 0830
LAB_08112592:
    add sp,#0x8                              @ 08112592 02b0
    pop {r3,r4,r5}                           @ 08112594 38bc
    .hword 0x4698    @ 08112596 9846
    .hword 0x46a1    @ 08112598 a146
    .hword 0x46aa    @ 0811259a aa46
    pop {r4,r5,r6,r7,pc}                     @ 0811259c f0bd
    .zero  0x2

@ Clear the staged syscall errno, call _sbrk with the signed increment, and copy a nonzero staged errno to the supplied reentrancy record if _sbrk returns -1. Return the original _sbrk result.
wrap_sbrk_r:
    push {r4,r5,lr}                          @ 081125a0 30b5
    adds r5,r0,#0x0    @ 081125a2 051c
    adds r0,r1,#0x0    @ 081125a4 081c
    ldr r4, lit_newlib_syscall_errno_25c8    @ 081125a6 084c
    movs r1,#0x0    @ 081125a8 0021
    str r1,[r4,#0x0]                         @ 081125aa 2160
    bl _sbrk                                 @ 081125ac 00f050fa
    adds r1,r0,#0x0    @ 081125b0 011c
    movs r0,#0x1    @ 081125b2 0120
    rsbs r0,r0,#0    @ 081125b4 4042
    cmp r1,r0                                @ 081125b6 8142
    bne LAB_081125c2                         @ 081125b8 03d1
    ldr r0,[r4,#0x0]                         @ 081125ba 2068
    cmp r0,#0x0                              @ 081125bc 0028
    beq LAB_081125c2                         @ 081125be 00d0
    str r0,[r5,#0x0]                         @ 081125c0 2860
LAB_081125c2:
    adds r0,r1,#0x0    @ 081125c2 081c
    pop {r4,r5,pc}                           @ 081125c4 30bd
    .zero  0x2
lit_newlib_syscall_errno_25c8:
    .word  gNewlibSyscallErrno            @ 081125c8 a89e0202  Clear the staged errno before calling _sbrk and read it back after a failure.

@ Read from the FILE descriptor using its reentrancy record. Add the nonnegative byte count to the cached offset, or clear the offset-valid flag after a read failure. Return the underlying read result.
__sread:
    push {r4,r5,lr}                          @ 081125cc 30b5
    adds r5,r0,#0x0    @ 081125ce 051c
    adds r4,r1,#0x0    @ 081125d0 0c1c
    adds r3,r2,#0x0    @ 081125d2 131c
    ldr r0,[r5,#0x54]                        @ 081125d4 686d
    movs r2,#0xe    @ 081125d6 0e22
    ldrsh r1,[r5,r2]                         @ 081125d8 a95e
    adds r2,r4,#0x0    @ 081125da 221c
    bl wrap_read_r                           @ 081125dc 00f02cfb
    adds r1,r0,#0x0    @ 081125e0 011c
    cmp r1,#0x0                              @ 081125e2 0029
    blt LAB_081125ee                         @ 081125e4 03db
    ldr r0,[r5,#0x50]                        @ 081125e6 286d
    adds r0,r0,r1    @ 081125e8 4018
    str r0,[r5,#0x50]                        @ 081125ea 2865
    b LAB_081125f6                           @ 081125ec 03e0
LAB_081125ee:
    ldr r0, lit_newlib_file_clear_offset_valid_25fc @ 081125ee 0348
    ldrh r2,[r5,#0xc]                        @ 081125f0 aa89
    ands r0,r2    @ 081125f2 1040
    strh r0,[r5,#0xc]                        @ 081125f4 a881
LAB_081125f6:
    adds r0,r1,#0x0    @ 081125f6 081c
    pop {r4,r5,pc}                           @ 081125f8 30bd
    .zero  0x2
lit_newlib_file_clear_offset_valid_25fc:
    .word  NEWLIB_FILE_CLEAR_OFFSET_VALID @ 081125fc ffefffff  Clear FILE flag bit 12 when the read callback fails.

@ Seek to end of file when the append flag is set, clear the cached offset-valid flag, then write through the reentrant wrapper using this FILE descriptor and record.
__swrite:
    push {r4,r5,r6,lr}                       @ 08112600 70b5
    adds r4,r0,#0x0    @ 08112602 041c
    adds r5,r1,#0x0    @ 08112604 0d1c
    adds r6,r2,#0x0    @ 08112606 161c
    movs r0,#0x80    @ 08112608 8020
    lsls r0,r0,#0x1    @ 0811260a 4000
    ldrh r1,[r4,#0xc]                        @ 0811260c a189
    ands r0,r1    @ 0811260e 0840
    cmp r0,#0x0                              @ 08112610 0028
    beq LAB_08112622                         @ 08112612 06d0
    ldr r0,[r4,#0x54]                        @ 08112614 606d
    movs r2,#0xe    @ 08112616 0e22
    ldrsh r1,[r4,r2]                         @ 08112618 a15e
    movs r2,#0x0    @ 0811261a 0022
    movs r3,#0x2    @ 0811261c 0223
    bl lseek_fd_reentrant                    @ 0811261e 00f0f3fa
LAB_08112622:
    ldr r0, lit_newlib_file_clear_offset_valid_263c @ 08112622 0648
    ldrh r1,[r4,#0xc]                        @ 08112624 a189
    ands r0,r1    @ 08112626 0840
    strh r0,[r4,#0xc]                        @ 08112628 a081
    ldr r0,[r4,#0x54]                        @ 0811262a 606d
    movs r2,#0xe    @ 0811262c 0e22
    ldrsh r1,[r4,r2]                         @ 0811262e a15e
    adds r2,r5,#0x0    @ 08112630 2a1c
    adds r3,r6,#0x0    @ 08112632 331c
    bl wrap_write_r                          @ 08112634 00f05efa
    pop {r4,r5,r6,pc}                        @ 08112638 70bd
    .zero  0x2
lit_newlib_file_clear_offset_valid_263c:
    .word  NEWLIB_FILE_CLEAR_OFFSET_VALID @ 0811263c ffefffff  Invalidate the FILE cached offset before writing.

@ Seek through the reentrant wrapper using this FILE descriptor and record. Store the returned position and set the offset-valid flag on success. Clear the flag when the result is -1.
__sseek:
    push {r4,r5,lr}                          @ 08112640 30b5
    adds r5,r0,#0x0    @ 08112642 051c
    adds r4,r1,#0x0    @ 08112644 0c1c
    adds r3,r2,#0x0    @ 08112646 131c
    ldr r0,[r5,#0x54]                        @ 08112648 686d
    movs r2,#0xe    @ 0811264a 0e22
    ldrsh r1,[r5,r2]                         @ 0811264c a95e
    adds r2,r4,#0x0    @ 0811264e 221c
    bl lseek_fd_reentrant                    @ 08112650 00f0dafa
    adds r1,r0,#0x0    @ 08112654 011c
    movs r0,#0x1    @ 08112656 0120
    rsbs r0,r0,#0    @ 08112658 4042
    cmp r1,r0                                @ 0811265a 8142
    bne LAB_0811266c                         @ 0811265c 06d1
    ldr r0, lit_newlib_file_clear_offset_valid_2668 @ 0811265e 0248
    ldrh r2,[r5,#0xc]                        @ 08112660 aa89
    ands r0,r2    @ 08112662 1040
    strh r0,[r5,#0xc]                        @ 08112664 a881
    b LAB_0811267a                           @ 08112666 08e0
lit_newlib_file_clear_offset_valid_2668:
    .word  NEWLIB_FILE_CLEAR_OFFSET_VALID @ 08112668 ffefffff  Invalidate the FILE cached offset when seek returns -1.
LAB_0811266c:
    movs r2,#0x80    @ 0811266c 8022
    lsls r2,r2,#0x5    @ 0811266e 5201
    adds r0,r2,#0x0    @ 08112670 101c
    ldrh r2,[r5,#0xc]                        @ 08112672 aa89
    orrs r0,r2    @ 08112674 1043
    strh r0,[r5,#0xc]                        @ 08112676 a881
    str r1,[r5,#0x50]                        @ 08112678 2965
LAB_0811267a:
    adds r0,r1,#0x0    @ 0811267a 081c
    pop {r4,r5,pc}                           @ 0811267c 30bd
    .zero  0x2

@ Close the FILE descriptor through the reentrant close wrapper using the FILE reentrancy record.
__sclose:
    push {lr}                                @ 08112680 00b5
    ldr r2,[r0,#0x54]                        @ 08112682 426d
    movs r3,#0xe    @ 08112684 0e23
    ldrsh r1,[r0,r3]                         @ 08112686 c15e
    adds r0,r2,#0x0    @ 08112688 101c
    bl close_fd_reentrant                    @ 0811268a 00f077fa
    pop {pc}                                 @ 0811268e 00bd

@ Return the first index of a matching host handle in the 20-entry tracking table, or 20 when no entry matches.
find_semihost_handle_slot:
    adds r3,r0,#0x0    @ 08112690 031c
    movs r1,#0x0    @ 08112692 0021
    ldr r2, lit_semihost_handle_slots_2698   @ 08112694 004a
    b LAB_081126a4                           @ 08112696 05e0
lit_semihost_handle_slots_2698:
    .word  gSemihostHandleSlots           @ 08112698 88570003  Scan 20 eight-byte entries by their host-handle word at offset 0.
LAB_0811269c:
    adds r2,#0x8    @ 0811269c 0832
    adds r1,#0x1    @ 0811269e 0131
    cmp r1,#0x13                             @ 081126a0 1329
    bgt LAB_081126aa                         @ 081126a2 02dc
LAB_081126a4:
    ldr r0,[r2,#0x0]                         @ 081126a4 1068
    cmp r0,r3                                @ 081126a6 9842
    bne LAB_0811269c                         @ 081126a8 f8d1
LAB_081126aa:
    adds r0,r1,#0x0    @ 081126aa 081c
    bx lr                                    @ 081126ac 7047
    .zero  0x2

@ Map a target-side file descriptor to a host handle. Compare it with the three FILE descriptors in the default reentrancy record and return their stored handles on a match. Return the descriptor minus 0x20 for other descriptors.
map_fd_to_semihost_handle:
    adds r2,r0,#0x0    @ 081126b0 021c
    ldr r0, lit_newlib_impure_ptr_26c4       @ 081126b2 0448
    ldr r1,[r0,#0x0]                         @ 081126b4 0168
    ldr r0,[r1,#0x4]                         @ 081126b6 4868
    movs r3,#0xe    @ 081126b8 0e23
    ldrsh r0,[r0,r3]                         @ 081126ba c05e
    cmp r2,r0                                @ 081126bc 8242
    bne LAB_081126cc                         @ 081126be 05d1
    ldr r0, lit_semihost_stdin_handle_26c8   @ 081126c0 0148
    b LAB_081126f2                           @ 081126c2 16e0
lit_newlib_impure_ptr_26c4:
    .word  newlib_impure_ptr              @ 081126c4 944ded09  Read the default reentrancy record to compare its standard stream descriptors.
lit_semihost_stdin_handle_26c8:
    .word  gSemihostStdinHandle           @ 081126c8 7c570003  Read the host handle for the standard input descriptor.
LAB_081126cc:
    ldr r0,[r1,#0x8]                         @ 081126cc 8868
    movs r3,#0xe    @ 081126ce 0e23
    ldrsh r0,[r0,r3]                         @ 081126d0 c05e
    cmp r2,r0                                @ 081126d2 8242
    bne LAB_081126e0                         @ 081126d4 04d1
    ldr r0, lit_semihost_stdout_handle_26dc  @ 081126d6 0148
    b LAB_081126f2                           @ 081126d8 0be0
    .zero  0x2
lit_semihost_stdout_handle_26dc:
    .word  gSemihostStdoutHandle          @ 081126dc 80570003  Read the host handle for the standard output descriptor.
LAB_081126e0:
    ldr r0,[r1,#0xc]                         @ 081126e0 c868
    movs r1,#0xe    @ 081126e2 0e21
    ldrsh r0,[r0,r1]                         @ 081126e4 405e
    cmp r2,r0                                @ 081126e6 8242
    beq LAB_081126f0                         @ 081126e8 02d0
    adds r0,r2,#0x0    @ 081126ea 101c
    subs r0,#0x20    @ 081126ec 2038
    b LAB_081126f4                           @ 081126ee 01e0
LAB_081126f0:
    ldr r0, lit_semihost_stderr_handle_26f8  @ 081126f0 0148
LAB_081126f2:
    ldr r0,[r0,#0x0]                         @ 081126f2 0068
LAB_081126f4:
    bx lr                                    @ 081126f4 7047
    .zero  0x2
lit_semihost_stderr_handle_26f8:
    .word  gSemihostStderrHandle          @ 081126f8 84570003  Read the host handle for the standard error descriptor.

@ Open the semihost terminal :tt with SYS_OPEN in modes 0 and 4. Record the input handle and share the output handle between stdout and stderr. Set the 20 tracking entries' handle words to -1, then seed the first two handles and their zero positions.
initialise_monitor_handles:
    push {r4,r5,lr}                          @ 081126fc 30b5
    sub sp,#0xc                              @ 081126fe 83b0
    ldr r4, lit_newlib_semihost_terminal_path_2758 @ 08112700 154c
    str r4,[sp,#0x0]                         @ 08112702 0094
    movs r3,#0x3    @ 08112704 0323
    str r3,[sp,#0x8]                         @ 08112706 0293
    movs r0,#0x0    @ 08112708 0020
    str r0,[sp,#0x4]                         @ 0811270a 0190
    movs r5,#0x1    @ 0811270c 0125
    adds r0,r5,#0x0    @ 0811270e 281c
    .hword 0x4669    @ 08112710 6946
    svc 0xab                                 @ 08112712 abdf
    adds r2,r0,#0x0    @ 08112714 021c
    ldr r5, lit_semihost_stdin_handle_275c   @ 08112716 114d
    str r2,[r5,#0x0]                         @ 08112718 2a60
    str r4,[sp,#0x0]                         @ 0811271a 0094
    str r3,[sp,#0x8]                         @ 0811271c 0293
    movs r0,#0x4    @ 0811271e 0420
    str r0,[sp,#0x4]                         @ 08112720 0190
    ldr r3, lit_semihost_stdout_handle_2760  @ 08112722 0f4b
    movs r4,#0x1    @ 08112724 0124
    adds r0,r4,#0x0    @ 08112726 201c
    .hword 0x4669    @ 08112728 6946
    svc 0xab                                 @ 0811272a abdf
    adds r2,r0,#0x0    @ 0811272c 021c
    ldr r0, lit_semihost_stderr_handle_2764  @ 0811272e 0d48
    str r2,[r0,#0x0]                         @ 08112730 0260
    str r2,[r3,#0x0]                         @ 08112732 1a60
    ldr r2, lit_semihost_handle_slots_2768   @ 08112734 0c4a
    adds r1,r2,#0x0    @ 08112736 111c
    subs r4,#0x2    @ 08112738 023c
    adds r0,r2,#0x0    @ 0811273a 101c
    adds r0,#0x98    @ 0811273c 9830
LAB_0811273e:
    str r4,[r0,#0x0]                         @ 0811273e 0460
    subs r0,#0x8    @ 08112740 0838
    cmp r0,r1                                @ 08112742 8842
    bge LAB_0811273e                         @ 08112744 fbda
    movs r0,#0x0    @ 08112746 0020
    ldr r1,[r5,#0x0]                         @ 08112748 2968
    str r1,[r2,#0x0]                         @ 0811274a 1160
    str r0,[r2,#0x4]                         @ 0811274c 5060
    ldr r1,[r3,#0x0]                         @ 0811274e 1968
    str r1,[r2,#0x8]                         @ 08112750 9160
    str r0,[r2,#0xc]                         @ 08112752 d060
    add sp,#0xc                              @ 08112754 03b0
    pop {r4,r5,pc}                           @ 08112756 30bd
lit_newlib_semihost_terminal_path_2758:
    .word  newlib_semihost_terminal_path  @ 08112758 ac87e509  Pass the three-byte :tt pathname to SYS_OPEN for the monitor terminal.
lit_semihost_stdin_handle_275c:
    .word  gSemihostStdinHandle           @ 0811275c 7c570003  Store the mode-0 SYS_OPEN result and use it for handle table entry 0.
lit_semihost_stdout_handle_2760:
    .word  gSemihostStdoutHandle          @ 08112760 80570003  Store the mode-4 SYS_OPEN result and use it for handle table entry 1.
lit_semihost_stderr_handle_2764:
    .word  gSemihostStderrHandle          @ 08112764 84570003  Store the same output host handle for standard error.
lit_semihost_handle_slots_2768:
    .word  gSemihostHandleSlots           @ 08112768 88570003  Initialize all handle words to -1 and seed the first two handles and their zero positions.

@ Return the host errno from Arm semihosting SYS_ERRNO (operation 0x13, parameter r1 equal to zero).
read_semihost_errno:
    push {r4,lr}                             @ 0811276c 10b5
    movs r3,#0x13    @ 0811276e 1323
    movs r4,#0x0    @ 08112770 0024
    adds r0,r3,#0x0    @ 08112772 181c
    adds r1,r4,#0x0    @ 08112774 211c
    svc 0xab                                 @ 08112776 abdf
    adds r2,r0,#0x0    @ 08112778 021c
    adds r0,r2,#0x0    @ 0811277a 101c
    pop {r4,pc}                              @ 0811277c 10bd
    .zero  0x2

@ Read the host errno and write it to offset 0 of the default newlib reentrancy record. Preserve the incoming return value in r0 across this update.
store_semihost_errno_in_default_reent:
    push {r4,r5,lr}                          @ 08112780 30b5
    adds r5,r0,#0x0    @ 08112782 051c
    bl get_global_reent                      @ 08112784 00f010fa
    adds r4,r0,#0x0    @ 08112788 041c
    bl read_semihost_errno                   @ 0811278a fff7efff
    str r0,[r4,#0x0]                         @ 0811278e 2060
    adds r0,r5,#0x0    @ 08112790 281c
    pop {r4,r5,pc}                           @ 08112792 30bd

@ Return the original semihost I/O result. When the result is -1, fetch the host errno and store it in the default newlib reentrancy record.
handle_semihost_io_result:
    push {lr}                                @ 08112794 00b5
    adds r1,r0,#0x0    @ 08112796 011c
    movs r0,#0x1    @ 08112798 0120
    rsbs r0,r0,#0    @ 0811279a 4042
    cmp r1,r0                                @ 0811279c 8142
    beq LAB_081127a4                         @ 0811279e 01d0
    adds r0,r1,#0x0    @ 081127a0 081c
    b LAB_081127aa                           @ 081127a2 02e0
LAB_081127a4:
    adds r0,r1,#0x0    @ 081127a4 081c
    bl store_semihost_errno_in_default_reent @ 081127a6 fff7ebff
LAB_081127aa:
    pop {pc}                                 @ 081127aa 00bd

@ Map the target descriptor to a host handle and pass the handle, buffer and byte count in a three-word SYS_READ argument block. Return the host result, which gives the unread byte count on success.
_swiread:
    push {r4,r5,lr}                          @ 081127ac 30b5
    sub sp,#0xc                              @ 081127ae 83b0
    adds r4,r1,#0x0    @ 081127b0 0c1c
    adds r5,r2,#0x0    @ 081127b2 151c
    bl map_fd_to_semihost_handle             @ 081127b4 fff77cff
    str r0,[sp,#0x0]                         @ 081127b8 0090
    str r4,[sp,#0x4]                         @ 081127ba 0194
    str r5,[sp,#0x8]                         @ 081127bc 0295
    movs r3,#0x6    @ 081127be 0623
    adds r0,r3,#0x0    @ 081127c0 181c
    .hword 0x4669    @ 081127c2 6946
    svc 0xab                                 @ 081127c4 abdf
    adds r2,r0,#0x0    @ 081127c6 021c
    adds r0,r2,#0x0    @ 081127c8 101c
    add sp,#0xc                              @ 081127ca 03b0
    pop {r4,r5,pc}                           @ 081127cc 30bd
    .zero  0x2

@ Read through _swiread and convert the host unread count to bytes transferred. Advance the tracked host-handle position for a known slot. If the host read result is negative, record host errno and return -1.
_read:
    push {r4,r5,r6,r7,lr}                    @ 081127d0 f0b5
    adds r4,r0,#0x0    @ 081127d2 041c
    adds r5,r1,#0x0    @ 081127d4 0d1c
    adds r7,r2,#0x0    @ 081127d6 171c
    bl map_fd_to_semihost_handle             @ 081127d8 fff76aff
    bl find_semihost_handle_slot             @ 081127dc fff758ff
    adds r6,r0,#0x0    @ 081127e0 061c
    adds r0,r4,#0x0    @ 081127e2 201c
    adds r1,r5,#0x0    @ 081127e4 291c
    adds r2,r7,#0x0    @ 081127e6 3a1c
    bl _swiread                              @ 081127e8 fff7e0ff
    cmp r0,#0x0                              @ 081127ec 0028
    bge LAB_081127fa                         @ 081127ee 04da
    movs r0,#0x1    @ 081127f0 0120
    rsbs r0,r0,#0    @ 081127f2 4042
    bl store_semihost_errno_in_default_reent @ 081127f4 fff7c4ff
    b LAB_08112810                           @ 081127f8 0ae0
LAB_081127fa:
    subs r2,r7,r0    @ 081127fa 3a1a
    cmp r6,#0x14                             @ 081127fc 142e
    beq LAB_0811280e                         @ 081127fe 06d0
    ldr r0, lit_semihost_handle_slots_2814   @ 08112800 0448
    lsls r1,r6,#0x3    @ 08112802 f100
    adds r0,#0x4    @ 08112804 0430
    adds r1,r1,r0    @ 08112806 0918
    ldr r0,[r1,#0x0]                         @ 08112808 0868
    adds r0,r0,r2    @ 0811280a 8018
    str r0,[r1,#0x0]                         @ 0811280c 0860
LAB_0811280e:
    adds r0,r2,#0x0    @ 0811280e 101c
LAB_08112810:
    pop {r4,r5,r6,r7,pc}                     @ 08112810 f0bd
    .zero  0x2
lit_semihost_handle_slots_2814:
    .word  gSemihostHandleSlots           @ 08112814 88570003  Advance the entry position at offset 4 by the byte count read.

@ Translate a target descriptor and seek position for SYS_SEEK. Add the tracked offset for SEEK_CUR, or the SYS_FLEN result for SEEK_END. Update the tracked slot position after a successful seek and return that absolute position. Return -1 when SEEK_CUR lacks a tracked slot or SYS_SEEK fails.
_swilseek:
    push {r4,r5,r6,r7,lr}                    @ 08112818 f0b5
    .hword 0x4647    @ 0811281a 4746
    push {r7}                                @ 0811281c 80b4
    sub sp,#0x8                              @ 0811281e 82b0
    .hword 0x4680    @ 08112820 8046
    adds r5,r1,#0x0    @ 08112822 0d1c
    adds r4,r2,#0x0    @ 08112824 141c
    bl map_fd_to_semihost_handle             @ 08112826 fff743ff
    adds r7,r0,#0x0    @ 0811282a 071c
    bl find_semihost_handle_slot             @ 0811282c fff730ff
    adds r6,r0,#0x0    @ 08112830 061c
    cmp r4,#0x1                              @ 08112832 012c
    bne LAB_0811284e                         @ 08112834 0bd1
    cmp r6,#0x14                             @ 08112836 142e
    bne LAB_08112840                         @ 08112838 02d1
    movs r0,#0x1    @ 0811283a 0120
    rsbs r0,r0,#0    @ 0811283c 4042
    b LAB_08112890                           @ 0811283e 27e0
LAB_08112840:
    ldr r0, lit_semihost_handle_slots_2898   @ 08112840 1548
    lsls r1,r6,#0x3    @ 08112842 f100
    adds r0,#0x4    @ 08112844 0430
    adds r1,r1,r0    @ 08112846 0918
    ldr r0,[r1,#0x0]                         @ 08112848 0868
    adds r5,r5,r0    @ 0811284a 2d18
    movs r4,#0x0    @ 0811284c 0024
LAB_0811284e:
    cmp r4,#0x2                              @ 0811284e 022c
    bne LAB_08112860                         @ 08112850 06d1
    str r7,[sp,#0x0]                         @ 08112852 0097
    movs r3,#0xc    @ 08112854 0c23
    adds r0,r3,#0x0    @ 08112856 181c
    .hword 0x4669    @ 08112858 6946
    svc 0xab                                 @ 0811285a abdf
    adds r2,r0,#0x0    @ 0811285c 021c
    adds r5,r5,r2    @ 0811285e ad18
LAB_08112860:
    .hword 0x4640    @ 08112860 4046
    bl map_fd_to_semihost_handle             @ 08112862 fff725ff
    str r0,[sp,#0x0]                         @ 08112866 0090
    str r5,[sp,#0x4]                         @ 08112868 0195
    movs r3,#0xa    @ 0811286a 0a23
    adds r0,r3,#0x0    @ 0811286c 181c
    .hword 0x4669    @ 0811286e 6946
    svc 0xab                                 @ 08112870 abdf
    adds r2,r0,#0x0    @ 08112872 021c
    cmp r6,#0x14                             @ 08112874 142e
    beq LAB_08112886                         @ 08112876 06d0
    cmp r2,#0x0                              @ 08112878 002a
    bne LAB_08112886                         @ 0811287a 04d1
    ldr r0, lit_semihost_handle_slots_2898   @ 0811287c 0648
    lsls r1,r6,#0x3    @ 0811287e f100
    adds r0,#0x4    @ 08112880 0430
    adds r1,r1,r0    @ 08112882 0918
    str r5,[r1,#0x0]                         @ 08112884 0d60
LAB_08112886:
    movs r0,#0x1    @ 08112886 0120
    rsbs r0,r0,#0    @ 08112888 4042
    cmp r2,#0x0                              @ 0811288a 002a
    bne LAB_08112890                         @ 0811288c 00d1
    adds r0,r5,#0x0    @ 0811288e 281c
LAB_08112890:
    add sp,#0x8                              @ 08112890 02b0
    pop {r3}                                 @ 08112892 08bc
    .hword 0x4698    @ 08112894 9846
    pop {r4,r5,r6,r7,pc}                     @ 08112896 f0bd
lit_semihost_handle_slots_2898:
    .word  gSemihostHandleSlots           @ 08112898 88570003  Read the tracked position for SEEK_CUR and replace it after a successful SYS_SEEK.

@ Pass the descriptor, offset and whence to _swilseek. Return its result through handle_semihost_io_result, which records host errno in the default reentrancy record on failure.
seek_with_semihost_errno:
    push {lr}                                @ 0811289c 00b5
    bl _swilseek                             @ 0811289e fff7bbff
    bl handle_semihost_io_result             @ 081128a2 fff777ff
    pop {pc}                                 @ 081128a6 00bd

@ Map the target file descriptor to a host handle and pass it with the buffer and byte count in a SYS_WRITE argument block. Return the raw semihost result.
_swiwrite:
    push {r4,r5,lr}                          @ 081128a8 30b5
    sub sp,#0xc                              @ 081128aa 83b0
    adds r4,r1,#0x0    @ 081128ac 0c1c
    adds r5,r2,#0x0    @ 081128ae 151c
    bl map_fd_to_semihost_handle             @ 081128b0 fff7fefe
    str r0,[sp,#0x0]                         @ 081128b4 0090
    str r4,[sp,#0x4]                         @ 081128b6 0194
    str r5,[sp,#0x8]                         @ 081128b8 0295
    movs r3,#0x5    @ 081128ba 0523
    adds r0,r3,#0x0    @ 081128bc 181c
    .hword 0x4669    @ 081128be 6946
    svc 0xab                                 @ 081128c0 abdf
    adds r2,r0,#0x0    @ 081128c2 021c
    adds r0,r2,#0x0    @ 081128c4 101c
    add sp,#0xc                              @ 081128c6 03b0
    pop {r4,r5,pc}                           @ 081128c8 30bd
    .zero  0x2

@ Write through _swiwrite and subtract the host unwritten count from the request. Advance the position for a tracked host handle. If the host returns -1 or leaves all requested bytes unwritten, record host errno in the default reentrancy record and return -1.
_write:
    push {r4,r5,r6,r7,lr}                    @ 081128cc f0b5
    adds r4,r0,#0x0    @ 081128ce 041c
    adds r5,r1,#0x0    @ 081128d0 0d1c
    adds r6,r2,#0x0    @ 081128d2 161c
    bl map_fd_to_semihost_handle             @ 081128d4 fff7ecfe
    bl find_semihost_handle_slot             @ 081128d8 fff7dafe
    adds r7,r0,#0x0    @ 081128dc 071c
    adds r0,r4,#0x0    @ 081128de 201c
    adds r1,r5,#0x0    @ 081128e0 291c
    adds r2,r6,#0x0    @ 081128e2 321c
    bl _swiwrite                             @ 081128e4 fff7e0ff
    movs r1,#0x1    @ 081128e8 0121
    rsbs r1,r1,#0    @ 081128ea 4942
    cmp r0,r1                                @ 081128ec 8842
    beq LAB_081128f4                         @ 081128ee 01d0
    cmp r0,r6                                @ 081128f0 b042
    bne LAB_081128fc                         @ 081128f2 03d1
LAB_081128f4:
    adds r0,r1,#0x0    @ 081128f4 081c
    bl store_semihost_errno_in_default_reent @ 081128f6 fff743ff
    b LAB_08112912                           @ 081128fa 0ae0
LAB_081128fc:
    subs r2,r6,r0    @ 081128fc 321a
    cmp r7,#0x14                             @ 081128fe 142f
    beq LAB_08112910                         @ 08112900 06d0
    ldr r0, lit_semihost_handle_slots_2914   @ 08112902 0448
    lsls r1,r7,#0x3    @ 08112904 f900
    adds r0,#0x4    @ 08112906 0430
    adds r1,r1,r0    @ 08112908 0918
    ldr r0,[r1,#0x0]                         @ 0811290a 0868
    adds r0,r0,r2    @ 0811290c 8018
    str r0,[r1,#0x0]                         @ 0811290e 0860
LAB_08112910:
    adds r0,r2,#0x0    @ 08112910 101c
LAB_08112912:
    pop {r4,r5,r6,r7,pc}                     @ 08112912 f0bd
lit_semihost_handle_slots_2914:
    .word  gSemihostHandleSlots           @ 08112914 88570003  Advance the position for a tracked handle by the byte count written.

@ Find an unused handle slot, translate target open flags to a semihost mode, and call SYS_OPEN with the pathname and its length. Record the returned host handle and zero position. Return the handle plus 0x20 on success, or the failure value if the slot search or open fails.
_swiopen:
    push {r4,r5,r6,r7,lr}                    @ 08112918 f0b5
    .hword 0x4647    @ 0811291a 4746
    push {r7}                                @ 0811291c 80b4
    sub sp,#0xc                              @ 0811291e 83b0
    adds r7,r0,#0x0    @ 08112920 071c
    adds r4,r1,#0x0    @ 08112922 0c1c
    movs r5,#0x0    @ 08112924 0025
    movs r6,#0x1    @ 08112926 0126
    rsbs r6,r6,#0    @ 08112928 7642
    adds r0,r6,#0x0    @ 0811292a 301c
    bl find_semihost_handle_slot             @ 0811292c fff7b0fe
    .hword 0x4680    @ 08112930 8046
    cmp r0,#0x14                             @ 08112932 1428
    bne LAB_0811293a                         @ 08112934 01d1
    adds r0,r6,#0x0    @ 08112936 301c
    b LAB_081129ae                           @ 08112938 39e0
LAB_0811293a:
    movs r0,#0x2    @ 0811293a 0220
    ands r0,r4    @ 0811293c 2040
    cmp r0,#0x0                              @ 0811293e 0028
    beq LAB_08112944                         @ 08112940 00d0
    movs r5,#0x2    @ 08112942 0225
LAB_08112944:
    movs r0,#0x80    @ 08112944 8020
    lsls r0,r0,#0x2    @ 08112946 8000
    ands r0,r4    @ 08112948 2040
    cmp r0,#0x0                              @ 0811294a 0028
    beq LAB_08112952                         @ 0811294c 01d0
    movs r0,#0x4    @ 0811294e 0420
    orrs r5,r0    @ 08112950 0543
LAB_08112952:
    movs r0,#0x80    @ 08112952 8020
    lsls r0,r0,#0x3    @ 08112954 c000
    ands r0,r4    @ 08112956 2040
    cmp r0,#0x0                              @ 08112958 0028
    beq LAB_08112960                         @ 0811295a 01d0
    movs r0,#0x4    @ 0811295c 0420
    orrs r5,r0    @ 0811295e 0543
LAB_08112960:
    movs r1,#0x8    @ 08112960 0821
    ands r4,r1    @ 08112962 0c40
    cmp r4,#0x0                              @ 08112964 002c
    beq LAB_08112970                         @ 08112966 03d0
    movs r0,#0x5    @ 08112968 0520
    rsbs r0,r0,#0    @ 0811296a 4042
    ands r5,r0    @ 0811296c 0540
    orrs r5,r1    @ 0811296e 0d43
LAB_08112970:
    str r7,[sp,#0x0]                         @ 08112970 0097
    adds r0,r7,#0x0    @ 08112972 381c
    bl strlen                                @ 08112974 fcf7b2fb
    str r0,[sp,#0x8]                         @ 08112978 0290
    str r5,[sp,#0x4]                         @ 0811297a 0195
    movs r2,#0x1    @ 0811297c 0122
    adds r0,r2,#0x0    @ 0811297e 101c
    .hword 0x4669    @ 08112980 6946
    svc 0xab                                 @ 08112982 abdf
    adds r3,r0,#0x0    @ 08112984 031c
    cmp r3,#0x0                              @ 08112986 002b
    blt LAB_081129a8                         @ 08112988 0edb
    ldr r0, lit_semihost_handle_slots_29a4   @ 0811298a 0648
    .hword 0x4641    @ 0811298c 4146
    lsls r2,r1,#0x3    @ 0811298e ca00
    adds r1,r2,r0    @ 08112990 1118
    str r3,[r1,#0x0]                         @ 08112992 0b60
    adds r0,#0x4    @ 08112994 0430
    adds r2,r2,r0    @ 08112996 1218
    movs r0,#0x0    @ 08112998 0020
    str r0,[r2,#0x0]                         @ 0811299a 1060
    adds r0,r3,#0x0    @ 0811299c 181c
    adds r0,#0x20    @ 0811299e 2030
    b LAB_081129ae                           @ 081129a0 05e0
    .zero  0x2
lit_semihost_handle_slots_29a4:
    .word  gSemihostHandleSlots           @ 081129a4 88570003  Store the newly opened host handle and initialize its tracked position to zero.
LAB_081129a8:
    adds r0,r3,#0x0    @ 081129a8 181c
    bl store_semihost_errno_in_default_reent @ 081129aa fff7e9fe
LAB_081129ae:
    add sp,#0xc                              @ 081129ae 03b0
    pop {r3}                                 @ 081129b0 08bc
    .hword 0x4698    @ 081129b2 9846
    pop {r4,r5,r6,r7,pc}                     @ 081129b4 f0bd
    ROM_INCBIN 0x1129b6, 0x16

@ Map the target descriptor to a host handle, mark its tracked slot unused if present, and return the raw SYS_CLOSE result.
_swiclose:
    push {lr}                                @ 081129cc 00b5
    sub sp,#0x4                              @ 081129ce 81b0
    bl map_fd_to_semihost_handle             @ 081129d0 fff76efe
    str r0,[sp,#0x0]                         @ 081129d4 0090
    bl find_semihost_handle_slot             @ 081129d6 fff75bfe
    adds r1,r0,#0x0    @ 081129da 011c
    cmp r1,#0x14                             @ 081129dc 1429
    beq LAB_081129ec                         @ 081129de 05d0
    ldr r0, lit_semihost_handle_slots_29fc   @ 081129e0 0648
    lsls r1,r1,#0x3    @ 081129e2 c900
    adds r1,r1,r0    @ 081129e4 0918
    movs r0,#0x1    @ 081129e6 0120
    rsbs r0,r0,#0    @ 081129e8 4042
    str r0,[r1,#0x0]                         @ 081129ea 0860
LAB_081129ec:
    movs r3,#0x2    @ 081129ec 0223
    adds r0,r3,#0x0    @ 081129ee 181c
    .hword 0x4669    @ 081129f0 6946
    svc 0xab                                 @ 081129f2 abdf
    adds r2,r0,#0x0    @ 081129f4 021c
    adds r0,r2,#0x0    @ 081129f6 101c
    add sp,#0x4                              @ 081129f8 01b0
    pop {pc}                                 @ 081129fa 00bd
lit_semihost_handle_slots_29fc:
    .word  gSemihostHandleSlots           @ 081129fc 88570003  Mark a matching host handle slot unused before calling SYS_CLOSE.

@ Pass the descriptor to _swiclose and return its result through handle_semihost_io_result, which stores the host errno in the default reentrancy record on failure.
close_with_semihost_errno:
    push {lr}                                @ 08112a00 00b5
    bl _swiclose                             @ 08112a02 fff7e3ff
    bl handle_semihost_io_result             @ 08112a06 fff7c5fe
    pop {pc}                                 @ 08112a0a 00bd
    ROM_INCBIN 0x112a0c, 0x44

@ Initialize the IWRAM break on first use. If the candidate break exceeds the current stack pointer, write the 32-byte diagnostic to descriptor 1 and call abort. The update path stores the incremented break and returns its previous address.
_sbrk:
    push {r4,r5,r6,lr}                       @ 08112a50 70b5
    adds r6,r0,#0x0    @ 08112a52 061c
    ldr r4, lit_newlib_heap_break_2a80       @ 08112a54 0a4c
    ldr r0,[r4,#0x0]                         @ 08112a56 2068
    cmp r0,#0x0                              @ 08112a58 0028
    bne LAB_08112a60                         @ 08112a5a 01d1
    ldr r0, lit_newlib_heap_start_2a84       @ 08112a5c 0948
    str r0,[r4,#0x0]                         @ 08112a5e 2060
LAB_08112a60:
    ldr r5,[r4,#0x0]                         @ 08112a60 2568
    adds r0,r5,r6    @ 08112a62 a819
    cmp r0,sp                                @ 08112a64 6845
    bls LAB_08112a76                         @ 08112a66 06d9
    ldr r1, lit_newlib_sbrk_collision_message_2a88 @ 08112a68 0749
    movs r0,#0x1    @ 08112a6a 0120
    movs r2,#0x20    @ 08112a6c 2022
    bl _write                                @ 08112a6e fff72dff
    bl abort                                 @ 08112a72 00f0b5f8
LAB_08112a76:
    ldr r0,[r4,#0x0]                         @ 08112a76 2068
    adds r0,r0,r6    @ 08112a78 8019
    str r0,[r4,#0x0]                         @ 08112a7a 2060
    adds r0,r5,#0x0    @ 08112a7c 281c
    pop {r4,r5,r6,pc}                        @ 08112a7e 70bd
lit_newlib_heap_break_2a80:
    .word  gNewlibHeapBreak               @ 08112a80 78570003  Read, initialize and update the current break in IWRAM.
lit_newlib_heap_start_2a84:
    .word  gNewlibHeapStart               @ 08112a84 785f0003  Initialize the break to this IWRAM address when the stored break is zero.
lit_newlib_sbrk_collision_message_2a88:
    .word  newlib_sbrk_collision_message  @ 08112a88 b087e509  Pass the 32-byte diagnostic text to _write before calling abort.

@ Accept a descriptor in r0 and a status buffer in r1. Write the character-device mode 0x2000 to the word at buffer offset 4 and return zero.
stub_fstat_character_device:
    movs r0,#0x80    @ 08112a8c 8020
    lsls r0,r0,#0x6    @ 08112a8e 8001
    str r0,[r1,#0x4]                         @ 08112a90 4860
    movs r0,#0x0    @ 08112a92 0020
    bx lr                                    @ 08112a94 7047
    .byte  0x00, 0x00, 0x01, 0x20, 0x40, 0x42, 0x70, 0x47, 0x00, 0x00, 0x70, 0x47, 0x00, 0x00

@ When a timeval pointer is present, store SYS_TIME seconds and zero microseconds. Clear the two output timezone words when their pointer is present and return zero.
_gettimeofday:
    push {r4,r5,lr}                          @ 08112aa4 30b5
    adds r2,r0,#0x0    @ 08112aa6 021c
    adds r3,r1,#0x0    @ 08112aa8 0b1c
    cmp r2,#0x0                              @ 08112aaa 002a
    beq LAB_08112ac2                         @ 08112aac 09d0
    movs r4,#0x11    @ 08112aae 1124
    movs r5,#0x0    @ 08112ab0 0025
    adds r0,r4,#0x0    @ 08112ab2 201c
    adds r1,r5,#0x0    @ 08112ab4 291c
    svc 0xab                                 @ 08112ab6 abdf
    adds r5,r0,#0x0    @ 08112ab8 051c
    adds r4,r5,#0x0    @ 08112aba 2c1c
    str r4,[r2,#0x0]                         @ 08112abc 1460
    movs r0,#0x0    @ 08112abe 0020
    str r0,[r2,#0x4]                         @ 08112ac0 5060
LAB_08112ac2:
    cmp r3,#0x0                              @ 08112ac2 002b
    beq LAB_08112acc                         @ 08112ac4 02d0
    movs r0,#0x0    @ 08112ac6 0020
    str r0,[r3,#0x0]                         @ 08112ac8 1860
    str r0,[r3,#0x4]                         @ 08112aca 5860
LAB_08112acc:
    movs r0,#0x0    @ 08112acc 0020
    pop {r4,r5,pc}                           @ 08112ace 30bd

@ Return the SYS_CLOCK centisecond count. When an output pointer is present, put the count in its first word and clear the remaining three words.
_times:
    push {r4,r5,lr}                          @ 08112ad0 30b5
    adds r2,r0,#0x0    @ 08112ad2 021c
    movs r4,#0x10    @ 08112ad4 1024
    movs r5,#0x0    @ 08112ad6 0025
    adds r0,r4,#0x0    @ 08112ad8 201c
    adds r1,r5,#0x0    @ 08112ada 291c
    svc 0xab                                 @ 08112adc abdf
    adds r3,r0,#0x0    @ 08112ade 031c
    cmp r2,#0x0                              @ 08112ae0 002a
    beq LAB_08112aee                         @ 08112ae2 04d0
    str r3,[r2,#0x0]                         @ 08112ae4 1360
    movs r0,#0x0    @ 08112ae6 0020
    str r0,[r2,#0x4]                         @ 08112ae8 5060
    str r0,[r2,#0x8]                         @ 08112aea 9060
    str r0,[r2,#0xc]                         @ 08112aec d060
LAB_08112aee:
    adds r0,r3,#0x0    @ 08112aee 181c
    pop {r4,r5,pc}                           @ 08112af0 30bd
    .zero  0x2

@ Clear the staged syscall errno and call _write with descriptor, buffer and length. If it returns -1, copy a nonzero staged errno to the supplied reentrancy record. Return the original write result.
wrap_write_r:
    push {r4,r5,lr}                          @ 08112af4 30b5
    adds r5,r0,#0x0    @ 08112af6 051c
    adds r0,r1,#0x0    @ 08112af8 081c
    adds r1,r2,#0x0    @ 08112afa 111c
    adds r2,r3,#0x0    @ 08112afc 1a1c
    ldr r4, lit_newlib_syscall_errno_2b20    @ 08112afe 084c
    movs r3,#0x0    @ 08112b00 0023
    str r3,[r4,#0x0]                         @ 08112b02 2360
    bl _write                                @ 08112b04 fff7e2fe
    adds r1,r0,#0x0    @ 08112b08 011c
    movs r0,#0x1    @ 08112b0a 0120
    rsbs r0,r0,#0    @ 08112b0c 4042
    cmp r1,r0                                @ 08112b0e 8142
    bne LAB_08112b1a                         @ 08112b10 03d1
    ldr r0,[r4,#0x0]                         @ 08112b12 2068
    cmp r0,#0x0                              @ 08112b14 0028
    beq LAB_08112b1a                         @ 08112b16 00d0
    str r0,[r5,#0x0]                         @ 08112b18 2860
LAB_08112b1a:
    adds r0,r1,#0x0    @ 08112b1a 081c
    pop {r4,r5,pc}                           @ 08112b1c 30bd
    .zero  0x2
lit_newlib_syscall_errno_2b20:
    .word  gNewlibSyscallErrno            @ 08112b20 a89e0202  Clear the staged errno before _write and conditionally copy it to the caller's record.

@ Multiply the count and element size and request that many bytes from _malloc_r. On success clear the aligned chunk size minus four bytes, using inline word stores for small payloads or memset for larger ones. Return the allocated pointer or NULL.
_calloc_r:
    push {r4,lr}                             @ 08112b24 10b5
    muls r1,r2    @ 08112b26 5143
    bl _malloc_r                             @ 08112b28 fef772fd
    adds r4,r0,#0x0    @ 08112b2c 041c
    cmp r4,#0x0                              @ 08112b2e 002c
    bne LAB_08112b36                         @ 08112b30 01d1
    movs r0,#0x0    @ 08112b32 0020
    b LAB_08112b7a                           @ 08112b34 21e0
LAB_08112b36:
    adds r0,r4,#0x0    @ 08112b36 201c
    subs r0,#0x8    @ 08112b38 0838
    ldr r0,[r0,#0x4]                         @ 08112b3a 4068
    movs r1,#0x4    @ 08112b3c 0421
    rsbs r1,r1,#0    @ 08112b3e 4942
    ands r0,r1    @ 08112b40 0840
    subs r2,r0,#0x4    @ 08112b42 021f
    cmp r2,#0x24                             @ 08112b44 242a
    bhi LAB_08112b70                         @ 08112b46 13d8
    adds r1,r4,#0x0    @ 08112b48 211c
    cmp r2,#0x13                             @ 08112b4a 132a
    bls LAB_08112b66                         @ 08112b4c 0bd9
    movs r0,#0x0    @ 08112b4e 0020
    stmia r1!,{r0}                           @ 08112b50 01c1
    str r0,[r4,#0x4]                         @ 08112b52 6060
    adds r1,#0x4    @ 08112b54 0431
    cmp r2,#0x1b                             @ 08112b56 1b2a
    bls LAB_08112b66                         @ 08112b58 05d9
    stmia r1!,{r0}                           @ 08112b5a 01c1
    stmia r1!,{r0}                           @ 08112b5c 01c1
    cmp r2,#0x23                             @ 08112b5e 232a
    bls LAB_08112b66                         @ 08112b60 01d9
    stmia r1!,{r0}                           @ 08112b62 01c1
    stmia r1!,{r0}                           @ 08112b64 01c1
LAB_08112b66:
    movs r0,#0x0    @ 08112b66 0020
    stmia r1!,{r0}                           @ 08112b68 01c1
    stmia r1!,{r0}                           @ 08112b6a 01c1
    str r0,[r1,#0x0]                         @ 08112b6c 0860
    b LAB_08112b78                           @ 08112b6e 03e0
LAB_08112b70:
    adds r0,r4,#0x0    @ 08112b70 201c
    movs r1,#0x0    @ 08112b72 0021
    bl memset                                @ 08112b74 fbf722ff
LAB_08112b78:
    adds r0,r4,#0x0    @ 08112b78 201c
LAB_08112b7a:
    pop {r4,pc}                              @ 08112b7a 10bd

@ Clear the staged syscall errno, call close_with_semihost_errno for the descriptor, and copy a nonzero staged errno to the supplied reentrancy record if the result is -1. Return the close result.
close_fd_reentrant:
    push {r4,r5,lr}                          @ 08112b7c 30b5
    adds r5,r0,#0x0    @ 08112b7e 051c
    adds r0,r1,#0x0    @ 08112b80 081c
    ldr r4, lit_newlib_syscall_errno_2ba4    @ 08112b82 084c
    movs r1,#0x0    @ 08112b84 0021
    str r1,[r4,#0x0]                         @ 08112b86 2160
    bl close_with_semihost_errno             @ 08112b88 fff73aff
    adds r1,r0,#0x0    @ 08112b8c 011c
    movs r0,#0x1    @ 08112b8e 0120
    rsbs r0,r0,#0    @ 08112b90 4042
    cmp r1,r0                                @ 08112b92 8142
    bne LAB_08112b9e                         @ 08112b94 03d1
    ldr r0,[r4,#0x0]                         @ 08112b96 2068
    cmp r0,#0x0                              @ 08112b98 0028
    beq LAB_08112b9e                         @ 08112b9a 00d0
    str r0,[r5,#0x0]                         @ 08112b9c 2860
LAB_08112b9e:
    adds r0,r1,#0x0    @ 08112b9e 081c
    pop {r4,r5,pc}                           @ 08112ba0 30bd
    .zero  0x2
lit_newlib_syscall_errno_2ba4:
    .word  gNewlibSyscallErrno            @ 08112ba4 a89e0202  Clear the staged errno before close and conditionally copy it to the caller's record.

@ Read and return the default newlib reentrancy record via newlib_impure_ptr.
get_global_reent:
    ldr r0, lit_newlib_impure_ptr_2bb0       @ 08112ba8 0148
    ldr r0,[r0,#0x0]                         @ 08112baa 0068
    bx lr                                    @ 08112bac 7047
    .zero  0x2
lit_newlib_impure_ptr_2bb0:
    .word  newlib_impure_ptr              @ 08112bb0 944ded09  Read the default reentrancy record pointer.

@ Call stub_fstat_character_device with the descriptor and stat output buffer after clearing staged syscall errno. If the result is -1, copy a nonzero staged errno to the supplied reentrancy record. The FILE buffer setup uses the returned character-device mode.
fstat_fd_reentrant:
    push {r4,r5,lr}                          @ 08112bb4 30b5
    adds r5,r0,#0x0    @ 08112bb6 051c
    adds r0,r1,#0x0    @ 08112bb8 081c
    adds r1,r2,#0x0    @ 08112bba 111c
    ldr r4, lit_newlib_syscall_errno_2bdc    @ 08112bbc 074c
    movs r2,#0x0    @ 08112bbe 0022
    str r2,[r4,#0x0]                         @ 08112bc0 2260
    bl stub_fstat_character_device           @ 08112bc2 fff763ff
    adds r1,r0,#0x0    @ 08112bc6 011c
    movs r0,#0x1    @ 08112bc8 0120
    rsbs r0,r0,#0    @ 08112bca 4042
    cmp r1,r0                                @ 08112bcc 8142
    bne LAB_08112bd8                         @ 08112bce 03d1
    ldr r0,[r4,#0x0]                         @ 08112bd0 2068
    cmp r0,#0x0                              @ 08112bd2 0028
    beq LAB_08112bd8                         @ 08112bd4 00d0
    str r0,[r5,#0x0]                         @ 08112bd6 2860
LAB_08112bd8:
    adds r0,r1,#0x0    @ 08112bd8 081c
    pop {r4,r5,pc}                           @ 08112bda 30bd
lit_newlib_syscall_errno_2bdc:
    .word  gNewlibSyscallErrno            @ 08112bdc a89e0202  Clear the staged errno before the descriptor status stub and conditionally copy it after failure.

@ Issue Arm semihosting SYS_EXIT with reason 0x20022 (ADP_Stopped_StepComplete). The epilogue restores r8 and returns to the caller if the trap returns.
abort:
    .hword 0x469c    @ 08112be0 9c46
    .hword 0x4643    @ 08112be2 4346
    push {r3}                                @ 08112be4 08b4
    .hword 0x4663    @ 08112be6 6346
    movs r2,#0x18    @ 08112be8 1822
    ldr r3, lit_semihost_exit_reason_step_complete_2bfc @ 08112bea 044b
    adds r0,r2,#0x0    @ 08112bec 101c
    adds r1,r3,#0x0    @ 08112bee 191c
    svc 0xab                                 @ 08112bf0 abdf
    .hword 0x4680    @ 08112bf2 8046
    pop {r3}                                 @ 08112bf4 08bc
    .hword 0x4698    @ 08112bf6 9846
    bx lr                                    @ 08112bf8 7047
    .zero  0x2
lit_semihost_exit_reason_step_complete_2bfc:
    .word  SEMIHOST_EXIT_REASON_STEP_COMPLETE @ 08112bfc 22000200  Pass the raw SYS_EXIT reason 0x20022 from the abort entry.

@ Return 1 for the descriptor passed by FILE buffer setup.
stub_isatty_true:
    movs r0,#0x1    @ 08112c00 0120
    bx lr                                    @ 08112c02 7047
    .byte  0x70, 0x47, 0x00, 0x00

@ Clear staged syscall errno, call seek_with_semihost_errno with descriptor, offset and whence, and propagate a nonzero staged errno to the supplied record if the result is -1. Return the seek result.
lseek_fd_reentrant:
    push {r4,r5,lr}                          @ 08112c08 30b5
    adds r5,r0,#0x0    @ 08112c0a 051c
    adds r0,r1,#0x0    @ 08112c0c 081c
    adds r1,r2,#0x0    @ 08112c0e 111c
    adds r2,r3,#0x0    @ 08112c10 1a1c
    ldr r4, lit_newlib_syscall_errno_2c34    @ 08112c12 084c
    movs r3,#0x0    @ 08112c14 0023
    str r3,[r4,#0x0]                         @ 08112c16 2360
    bl seek_with_semihost_errno              @ 08112c18 fff740fe
    adds r1,r0,#0x0    @ 08112c1c 011c
    movs r0,#0x1    @ 08112c1e 0120
    rsbs r0,r0,#0    @ 08112c20 4042
    cmp r1,r0                                @ 08112c22 8142
    bne LAB_08112c2e                         @ 08112c24 03d1
    ldr r0,[r4,#0x0]                         @ 08112c26 2068
    cmp r0,#0x0                              @ 08112c28 0028
    beq LAB_08112c2e                         @ 08112c2a 00d0
    str r0,[r5,#0x0]                         @ 08112c2c 2860
LAB_08112c2e:
    adds r0,r1,#0x0    @ 08112c2e 081c
    pop {r4,r5,pc}                           @ 08112c30 30bd
    .zero  0x2
lit_newlib_syscall_errno_2c34:
    .word  gNewlibSyscallErrno            @ 08112c34 a89e0202  Clear the staged errno before seeking and conditionally copy it to the caller's record.

@ Clear staged syscall errno and call _read with descriptor, buffer and length. If it returns -1, copy a nonzero staged errno to the supplied reentrancy record. Return the original read result.
wrap_read_r:
    push {r4,r5,lr}                          @ 08112c38 30b5
    adds r5,r0,#0x0    @ 08112c3a 051c
    adds r0,r1,#0x0    @ 08112c3c 081c
    adds r1,r2,#0x0    @ 08112c3e 111c
    adds r2,r3,#0x0    @ 08112c40 1a1c
    ldr r4, lit_newlib_syscall_errno_2c64    @ 08112c42 084c
    movs r3,#0x0    @ 08112c44 0023
    str r3,[r4,#0x0]                         @ 08112c46 2360
    bl _read                                 @ 08112c48 fff7c2fd
    adds r1,r0,#0x0    @ 08112c4c 011c
    movs r0,#0x1    @ 08112c4e 0120
    rsbs r0,r0,#0    @ 08112c50 4042
    cmp r1,r0                                @ 08112c52 8142
    bne LAB_08112c5e                         @ 08112c54 03d1
    ldr r0,[r4,#0x0]                         @ 08112c56 2068
    cmp r0,#0x0                              @ 08112c58 0028
    beq LAB_08112c5e                         @ 08112c5a 00d0
    str r0,[r5,#0x0]                         @ 08112c5c 2860
LAB_08112c5e:
    adds r0,r1,#0x0    @ 08112c5e 081c
    pop {r4,r5,pc}                           @ 08112c60 30bd
    .zero  0x2
lit_newlib_syscall_errno_2c64:
    .word  gNewlibSyscallErrno            @ 08112c64 a89e0202  Clear the staged errno before _read and conditionally copy it to the caller's record.

@ Pack an internal floating-point record into binary64, handling NaN, infinity, zero, normal and subnormal cases. Round the normal significand from its guard bits and shift the subnormal path directly before field assembly. Return the high word in r0 and low word in r1.
__pack_d:
    push {r4,r5,r6,r7,lr}                    @ 08112c68 f0b5
    sub sp,#0x8                              @ 08112c6a 82b0
    adds r1,r0,#0x0    @ 08112c6c 011c
    ldr r4,[r1,#0xc]                         @ 08112c6e cc68
    ldr r5,[r1,#0x10]                        @ 08112c70 0d69
    ldr r7,[r1,#0x4]                         @ 08112c72 4f68
    movs r6,#0x0    @ 08112c74 0026
    movs r2,#0x0    @ 08112c76 0022
    ldr r0,[r1,#0x0]                         @ 08112c78 0868
    cmp r0,#0x1                              @ 08112c7a 0128
    bhi LAB_08112c80                         @ 08112c7c 00d8
    movs r2,#0x1    @ 08112c7e 0122
LAB_08112c80:
    cmp r2,#0x0                              @ 08112c80 002a
    beq LAB_08112ca0                         @ 08112c82 0dd0
    ldr r6, lit_binary64_exponent_field_mask_2c94 @ 08112c84 034e
    ldr r2, lit_binary64_zero_word_2c98      @ 08112c86 044a
    ldr r3, lit_binary64_high_quiet_nan_bit_2c9c @ 08112c88 044b
    adds r0,r4,#0x0    @ 08112c8a 201c
    adds r1,r5,#0x0    @ 08112c8c 291c
    orrs r1,r3    @ 08112c8e 1943
    b LAB_08112d58                           @ 08112c90 62e0
    .zero  0x2
lit_binary64_exponent_field_mask_2c94:
    .word  BINARY64_EXPONENT_FIELD_MASK   @ 08112c94 ff070000  Use an all-ones exponent field when packing a NaN.
lit_binary64_zero_word_2c98:
    .word  BINARY64_ZERO_WORD             @ 08112c98 00000000  Load a zero word in the NaN branch before assembling the result fields.
lit_binary64_high_quiet_nan_bit_2c9c:
    .word  BINARY64_HIGH_QUIET_NAN_BIT    @ 08112c9c 00000800  Set the quiet NaN bit in the high fraction word.
LAB_08112ca0:
    movs r2,#0x0    @ 08112ca0 0022
    cmp r0,#0x4                              @ 08112ca2 0428
    bne LAB_08112ca8                         @ 08112ca4 00d1
    movs r2,#0x1    @ 08112ca6 0122
LAB_08112ca8:
    cmp r2,#0x0                              @ 08112ca8 002a
    bne LAB_08112cf4                         @ 08112caa 23d1
    movs r2,#0x0    @ 08112cac 0022
    cmp r0,#0x2                              @ 08112cae 0228
    bne LAB_08112cb4                         @ 08112cb0 00d1
    movs r2,#0x1    @ 08112cb2 0122
LAB_08112cb4:
    cmp r2,#0x0                              @ 08112cb4 002a
    beq LAB_08112cbe                         @ 08112cb6 02d0
    movs r4,#0x0    @ 08112cb8 0024
    movs r5,#0x0    @ 08112cba 0025
    b LAB_08112d5c                           @ 08112cbc 4ee0
LAB_08112cbe:
    adds r0,r5,#0x0    @ 08112cbe 281c
    orrs r0,r4    @ 08112cc0 2043
    cmp r0,#0x0                              @ 08112cc2 0028
    beq LAB_08112d5c                         @ 08112cc4 4ad0
    ldr r2,[r1,#0x8]                         @ 08112cc6 8a68
    ldr r0, lit_binary64_min_normal_exponent_2cdc @ 08112cc8 0448
    cmp r2,r0                                @ 08112cca 8242
    bge LAB_08112cee                         @ 08112ccc 0fda
    subs r2,r0,r2    @ 08112cce 821a
    cmp r2,#0x38                             @ 08112cd0 382a
    ble LAB_08112ce0                         @ 08112cd2 05dd
    movs r4,#0x0    @ 08112cd4 0024
    movs r5,#0x0    @ 08112cd6 0025
    b LAB_08112d4e                           @ 08112cd8 39e0
    .zero  0x2
lit_binary64_min_normal_exponent_2cdc:
    .word  BINARY64_MIN_NORMAL_EXPONENT   @ 08112cdc 02fcffff  Select the subnormal path below exponent -1022 and compute its right shift.
LAB_08112ce0:
    adds r1,r5,#0x0    @ 08112ce0 291c
    adds r0,r4,#0x0    @ 08112ce2 201c
    bl __lshrdi3                             @ 08112ce4 01f034fb
    adds r5,r1,#0x0    @ 08112ce8 0d1c
    adds r4,r0,#0x0    @ 08112cea 041c
    b LAB_08112d4e                           @ 08112cec 2fe0
LAB_08112cee:
    ldr r0, lit_binary64_exponent_bias_2cfc  @ 08112cee 0348
    cmp r2,r0                                @ 08112cf0 8242
    ble LAB_08112d04                         @ 08112cf2 07dd
LAB_08112cf4:
    ldr r6, lit_binary64_exponent_field_mask_2d00 @ 08112cf4 024e
    movs r4,#0x0    @ 08112cf6 0024
    movs r5,#0x0    @ 08112cf8 0025
    b LAB_08112d5c                           @ 08112cfa 2fe0
lit_binary64_exponent_bias_2cfc:
    .word  BINARY64_EXPONENT_BIAS         @ 08112cfc ff030000  Compare against 1023, the largest finite unbiased binary64 exponent.
lit_binary64_exponent_field_mask_2d00:
    .word  BINARY64_EXPONENT_FIELD_MASK   @ 08112d00 ff070000  Use the all-ones biased exponent for infinity or exponent overflow.
LAB_08112d04:
    ldr r0, lit_binary64_exponent_bias_2d2c  @ 08112d04 0948
    adds r6,r2,r0    @ 08112d06 1618
    movs r0,#0xff    @ 08112d08 ff20
    adds r1,r4,#0x0    @ 08112d0a 211c
    ands r1,r0    @ 08112d0c 0140
    movs r2,#0x0    @ 08112d0e 0022
    cmp r1,#0x80                             @ 08112d10 8029
    bne LAB_08112d30                         @ 08112d12 0dd1
    cmp r2,#0x0                              @ 08112d14 002a
    bne LAB_08112d30                         @ 08112d16 0bd1
    adds r0,#0x1    @ 08112d18 0130
    adds r1,r4,#0x0    @ 08112d1a 211c
    ands r1,r0    @ 08112d1c 0140
    adds r0,r2,#0x0    @ 08112d1e 101c
    orrs r0,r1    @ 08112d20 0843
    cmp r0,#0x0                              @ 08112d22 0028
    beq LAB_08112d38                         @ 08112d24 08d0
    movs r0,#0x80    @ 08112d26 8020
    movs r1,#0x0    @ 08112d28 0021
    b LAB_08112d34                           @ 08112d2a 03e0
lit_binary64_exponent_bias_2d2c:
    .word  BINARY64_EXPONENT_BIAS         @ 08112d2c ff030000  Add 1023 to bias the normal binary64 exponent.
LAB_08112d30:
    movs r0,#0x7f    @ 08112d30 7f20
    movs r1,#0x0    @ 08112d32 0021
LAB_08112d34:
    adds r4,r4,r0    @ 08112d34 2418
    adcs r5,r1    @ 08112d36 4d41
LAB_08112d38:
    ldr r0, lit_binary64_pack_fraction_high_limit_2d9c @ 08112d38 1848
    cmp r5,r0                                @ 08112d3a 8542
    bls LAB_08112d4e                         @ 08112d3c 07d9
    lsls r3,r5,#0x1f    @ 08112d3e eb07
    lsrs r2,r4,#0x1    @ 08112d40 6208
    adds r0,r3,#0x0    @ 08112d42 181c
    orrs r0,r2    @ 08112d44 1043
    lsrs r1,r5,#0x1    @ 08112d46 6908
    adds r5,r1,#0x0    @ 08112d48 0d1c
    adds r4,r0,#0x0    @ 08112d4a 041c
    adds r6,#0x1    @ 08112d4c 0136
LAB_08112d4e:
    lsls r3,r5,#0x18    @ 08112d4e 2b06
    lsrs r2,r4,#0x8    @ 08112d50 220a
    adds r0,r3,#0x0    @ 08112d52 181c
    orrs r0,r2    @ 08112d54 1043
    lsrs r1,r5,#0x8    @ 08112d56 290a
LAB_08112d58:
    adds r5,r1,#0x0    @ 08112d58 0d1c
    adds r4,r0,#0x0    @ 08112d5a 041c
LAB_08112d5c:
    str r4,[sp,#0x0]                         @ 08112d5c 0094
    ldr r2, lit_binary64_high_fraction_mask_2da0 @ 08112d5e 104a
    ands r2,r5    @ 08112d60 2a40
    ldr r0,[sp,#0x4]                         @ 08112d62 0198
    ldr r1, lit_binary64_high_sign_exponent_mask_2da4 @ 08112d64 0f49
    ands r0,r1    @ 08112d66 0840
    orrs r0,r2    @ 08112d68 1043
    str r0,[sp,#0x4]                         @ 08112d6a 0190
    .hword 0x466a    @ 08112d6c 6a46
    ldr r1, lit_binary64_exponent_field_mask_2da8 @ 08112d6e 0e49
    adds r0,r1,#0x0    @ 08112d70 081c
    ands r6,r0    @ 08112d72 0640
    lsls r1,r6,#0x4    @ 08112d74 3101
    ldr r0, lit_binary64_high_half_clear_exponent_mask_2dac @ 08112d76 0d48
    ldrh r3,[r2,#0x6]                        @ 08112d78 d388
    ands r0,r3    @ 08112d7a 1840
    orrs r0,r1    @ 08112d7c 0843
    strh r0,[r2,#0x6]                        @ 08112d7e d080
    lsls r1,r7,#0x7    @ 08112d80 f901
    movs r0,#0x7f    @ 08112d82 7f20
    ldrb r3,[r2,#0x7]                        @ 08112d84 d379
    ands r0,r3    @ 08112d86 1840
    orrs r0,r1    @ 08112d88 0843
    strb r0,[r2,#0x7]                        @ 08112d8a d071
    ldr r1,[sp,#0x0]                         @ 08112d8c 0099
    ldr r0,[sp,#0x4]                         @ 08112d8e 0198
    str r0,[sp,#0x0]                         @ 08112d90 0090
    str r1,[sp,#0x4]                         @ 08112d92 0191
    ldr r0,[sp,#0x0]                         @ 08112d94 0098
    ldr r1,[sp,#0x4]                         @ 08112d96 0199
    add sp,#0x8                              @ 08112d98 02b0
    pop {r4,r5,r6,r7,pc}                     @ 08112d9a f0bd
lit_binary64_pack_fraction_high_limit_2d9c:
    .word  BINARY64_PACK_FRACTION_HIGH_LIMIT @ 08112d9c ffffff1f  Check for a carry past the internal fraction limit before discarding eight guard bits.
lit_binary64_high_fraction_mask_2da0:
    .word  BINARY64_HIGH_FRACTION_MASK    @ 08112da0 ffff0f00  Keep the low 20 fraction bits of the output high word.
lit_binary64_high_sign_exponent_mask_2da4:
    .word  BINARY64_HIGH_SIGN_EXPONENT_MASK @ 08112da4 0000f0ff  Preserve the sign and exponent fields in the temporary high word before inserting the fraction.
lit_binary64_exponent_field_mask_2da8:
    .word  BINARY64_EXPONENT_FIELD_MASK   @ 08112da8 ff070000  Keep the low 11 bits of the encoded exponent before inserting it.
lit_binary64_high_half_clear_exponent_mask_2dac:
    .word  BINARY64_HIGH_HALF_CLEAR_EXPONENT_MASK @ 08112dac 0f80ffff  Clear exponent bits 4 through 14 of the upper halfword before inserting the exponent.

@ Unpack a binary64 source at r0 into the parts record at r1.
@ Copy the source high and low words from +0 and +4 to a low-first stack pair, then extract the exponent and sign from the stack high word.
@ Parts fields are kind, sign, exponent, and the low and high significand words at +0, +4, +8, +0xc, and +0x10. Preserve the NaN payload. On nonzero finite paths, shift the fraction left by eight guard bits, then normalize subnormals or insert the implicit leading bit for normal inputs.
__unpack_d:
    push {r4,r5,r6,r7,lr}                    @ 08112db0 f0b5
    sub sp,#0x8                              @ 08112db2 82b0
    adds r2,r0,#0x0    @ 08112db4 021c
    adds r6,r1,#0x0    @ 08112db6 0e1c
    ldr r1,[r2,#0x4]                         @ 08112db8 5168
    str r1,[sp,#0x0]                         @ 08112dba 0091
    ldr r0,[r2,#0x0]                         @ 08112dbc 1068
    str r0,[sp,#0x4]                         @ 08112dbe 0190
    .hword 0x466a    @ 08112dc0 6a46
    adds r4,r1,#0x0    @ 08112dc2 0c1c
    lsls r0,r0,#0xc    @ 08112dc4 0003
    lsrs r5,r0,#0xc    @ 08112dc6 050b
    ldrh r3,[r2,#0x6]                        @ 08112dc8 d388
    lsls r0,r3,#0x11    @ 08112dca 5804
    lsrs r3,r0,#0x15    @ 08112dcc 430d
    ldrb r2,[r2,#0x7]                        @ 08112dce d279
    lsrs r0,r2,#0x7    @ 08112dd0 d009
    str r0,[r6,#0x4]                         @ 08112dd2 7060
    cmp r3,#0x0                              @ 08112dd4 002b
    bne LAB_08112e24                         @ 08112dd6 25d1
    orrs r1,r5    @ 08112dd8 2943
    cmp r1,#0x0                              @ 08112dda 0029
    bne LAB_08112de4                         @ 08112ddc 02d1
    movs r0,#0x2    @ 08112dde 0220
    str r0,[r6,#0x0]                         @ 08112de0 3060
    b LAB_08112e78                           @ 08112de2 49e0
LAB_08112de4:
    ldr r0, lit_binary64_min_normal_exponent_2e1c @ 08112de4 0d48
    str r0,[r6,#0x8]                         @ 08112de6 b060
    lsrs r3,r4,#0x18    @ 08112de8 230e
    lsls r2,r5,#0x8    @ 08112dea 2a02
    adds r1,r3,#0x0    @ 08112dec 191c
    orrs r1,r2    @ 08112dee 1143
    lsls r0,r4,#0x8    @ 08112df0 2002
    adds r5,r1,#0x0    @ 08112df2 0d1c
    adds r4,r0,#0x0    @ 08112df4 041c
    movs r0,#0x3    @ 08112df6 0320
    str r0,[r6,#0x0]                         @ 08112df8 3060
    ldr r0, lit_binary64_internal_high_unnormalized_limit_2e20 @ 08112dfa 0948
    cmp r5,r0                                @ 08112dfc 8542
    bhi LAB_08112e54                         @ 08112dfe 29d8
    adds r7,r0,#0x0    @ 08112e00 071c
LAB_08112e02:
    lsrs r3,r4,#0x1f    @ 08112e02 e30f
    lsls r2,r5,#0x1    @ 08112e04 6a00
    adds r1,r3,#0x0    @ 08112e06 191c
    orrs r1,r2    @ 08112e08 1143
    lsls r0,r4,#0x1    @ 08112e0a 6000
    adds r5,r1,#0x0    @ 08112e0c 0d1c
    adds r4,r0,#0x0    @ 08112e0e 041c
    ldr r0,[r6,#0x8]                         @ 08112e10 b068
    subs r0,#0x1    @ 08112e12 0138
    str r0,[r6,#0x8]                         @ 08112e14 b060
    cmp r5,r7                                @ 08112e16 bd42
    bls LAB_08112e02                         @ 08112e18 f3d9
    b LAB_08112e54                           @ 08112e1a 1be0
lit_binary64_min_normal_exponent_2e1c:
    .word  BINARY64_MIN_NORMAL_EXPONENT   @ 08112e1c 02fcffff  Start subnormal normalization at the minimum normal exponent.
lit_binary64_internal_high_unnormalized_limit_2e20:
    .word  BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT @ 08112e20 ffffff0f  Shift the subnormal significand left while its high word is at or below this limit.
LAB_08112e24:
    ldr r0, lit_binary64_exponent_field_mask_2e38 @ 08112e24 0448
    cmp r3,r0                                @ 08112e26 8342
    bne LAB_08112e5a                         @ 08112e28 17d1
    orrs r1,r5    @ 08112e2a 2943
    cmp r1,#0x0                              @ 08112e2c 0029
    bne LAB_08112e3c                         @ 08112e2e 05d1
    movs r0,#0x4    @ 08112e30 0420
    str r0,[r6,#0x0]                         @ 08112e32 3060
    b LAB_08112e78                           @ 08112e34 20e0
    .zero  0x2
lit_binary64_exponent_field_mask_2e38:
    .word  BINARY64_EXPONENT_FIELD_MASK   @ 08112e38 ff070000  Recognize the all-ones biased exponent for infinities and NaNs.
LAB_08112e3c:
    movs r2,#0x80    @ 08112e3c 8022
    lsls r2,r2,#0xc    @ 08112e3e 1203
    movs r0,#0x0    @ 08112e40 0020
    adds r1,r5,#0x0    @ 08112e42 291c
    ands r1,r2    @ 08112e44 1140
    orrs r1,r0    @ 08112e46 0143
    cmp r1,#0x0                              @ 08112e48 0029
    beq LAB_08112e52                         @ 08112e4a 02d0
    movs r0,#0x1    @ 08112e4c 0120
    str r0,[r6,#0x0]                         @ 08112e4e 3060
    b LAB_08112e54                           @ 08112e50 00e0
LAB_08112e52:
    str r1,[r6,#0x0]                         @ 08112e52 3160
LAB_08112e54:
    str r4,[r6,#0xc]                         @ 08112e54 f460
    str r5,[r6,#0x10]                        @ 08112e56 3561
    b LAB_08112e78                           @ 08112e58 0ee0
LAB_08112e5a:
    ldr r1, lit_binary64_exponent_unbias_delta_2e7c @ 08112e5a 0849
    adds r0,r3,r1    @ 08112e5c 5818
    str r0,[r6,#0x8]                         @ 08112e5e b060
    movs r0,#0x3    @ 08112e60 0320
    str r0,[r6,#0x0]                         @ 08112e62 3060
    lsrs r3,r4,#0x18    @ 08112e64 230e
    lsls r2,r5,#0x8    @ 08112e66 2a02
    adds r1,r3,#0x0    @ 08112e68 191c
    orrs r1,r2    @ 08112e6a 1143
    lsls r0,r4,#0x8    @ 08112e6c 2002
    ldr r2, lit_binary64_zero_word_2e80      @ 08112e6e 044a
    ldr r3, lit_binary64_internal_normal_high_bit_2e84 @ 08112e70 044b
    orrs r1,r3    @ 08112e72 1943
    str r0,[r6,#0xc]                         @ 08112e74 f060
    str r1,[r6,#0x10]                        @ 08112e76 3161
LAB_08112e78:
    add sp,#0x8                              @ 08112e78 02b0
    pop {r4,r5,r6,r7,pc}                     @ 08112e7a f0bd
lit_binary64_exponent_unbias_delta_2e7c:
    .word  BINARY64_EXPONENT_UNBIAS_DELTA @ 08112e7c 01fcffff  Add minus 1023 to convert the normal biased exponent.
lit_binary64_zero_word_2e80:
    .word  BINARY64_ZERO_WORD             @ 08112e80 00000000  Load a zero word into r2 on the normal unpack path.
lit_binary64_internal_normal_high_bit_2e84:
    .word  BINARY64_INTERNAL_NORMAL_HIGH_BIT @ 08112e84 00000010  Insert the implicit leading bit at bit 28 of the internal high word.

@ Combine two unpacked binary64 parts records at r0 and r1 with result storage at r2.
@ Special-value paths can return an operand, the supplied result storage, or the shared invalid-result record. For finite operands, align the significands with sticky bits in the shift loops, add or subtract according to the signs, and normalize as needed. Return the selected result-parts pointer in r0.
exec_addsubdf3_core:
    push {r4,r5,r6,r7,lr}                    @ 08112e88 f0b5
    .hword 0x4657    @ 08112e8a 5746
    .hword 0x464e    @ 08112e8c 4e46
    .hword 0x4645    @ 08112e8e 4546
    push {r5,r6,r7}                          @ 08112e90 e0b4
    sub sp,#0xc                              @ 08112e92 83b0
    adds r3,r0,#0x0    @ 08112e94 031c
    adds r4,r1,#0x0    @ 08112e96 0c1c
    .hword 0x4692    @ 08112e98 9246
    movs r0,#0x0    @ 08112e9a 0020
    ldr r2,[r3,#0x0]                         @ 08112e9c 1a68
    cmp r2,#0x1                              @ 08112e9e 012a
    bhi LAB_08112ea4                         @ 08112ea0 00d8
    movs r0,#0x1    @ 08112ea2 0120
LAB_08112ea4:
    cmp r0,#0x0                              @ 08112ea4 0028
    beq LAB_08112eac                         @ 08112ea6 01d0
LAB_08112ea8:
    adds r0,r3,#0x0    @ 08112ea8 181c
    b LAB_081130e4                           @ 08112eaa 1be1
LAB_08112eac:
    movs r1,#0x0    @ 08112eac 0021
    ldr r0,[r4,#0x0]                         @ 08112eae 2068
    cmp r0,#0x1                              @ 08112eb0 0128
    bhi LAB_08112eb6                         @ 08112eb2 00d8
    movs r1,#0x1    @ 08112eb4 0121
LAB_08112eb6:
    cmp r1,#0x0                              @ 08112eb6 0029
    bne LAB_08112f2e                         @ 08112eb8 39d1
    movs r1,#0x0    @ 08112eba 0021
    cmp r2,#0x4                              @ 08112ebc 042a
    bne LAB_08112ec2                         @ 08112ebe 00d1
    movs r1,#0x1    @ 08112ec0 0121
LAB_08112ec2:
    cmp r1,#0x0                              @ 08112ec2 0029
    beq LAB_08112ee4                         @ 08112ec4 0ed0
    movs r1,#0x0    @ 08112ec6 0021
    cmp r0,#0x4                              @ 08112ec8 0428
    bne LAB_08112ece                         @ 08112eca 00d1
    movs r1,#0x1    @ 08112ecc 0121
LAB_08112ece:
    cmp r1,#0x0                              @ 08112ece 0029
    beq LAB_08112ea8                         @ 08112ed0 ead0
    ldr r1,[r3,#0x4]                         @ 08112ed2 5968
    ldr r0,[r4,#0x4]                         @ 08112ed4 6068
    cmp r1,r0                                @ 08112ed6 8142
    beq LAB_08112ea8                         @ 08112ed8 e6d0
    ldr r0, lit_libgcc_invalid_double_parts_2ee0 @ 08112eda 0148
    b LAB_081130e4                           @ 08112edc 02e1
    .zero  0x2
lit_libgcc_invalid_double_parts_2ee0:
    .word  gLibgccInvalidDoubleParts      @ 08112ee0 28580003  Return the shared result-parts record for opposite-signed infinities.
LAB_08112ee4:
    movs r1,#0x0    @ 08112ee4 0021
    cmp r0,#0x4                              @ 08112ee6 0428
    bne LAB_08112eec                         @ 08112ee8 00d1
    movs r1,#0x1    @ 08112eea 0121
LAB_08112eec:
    cmp r1,#0x0                              @ 08112eec 0029
    bne LAB_08112f2e                         @ 08112eee 1ed1
    movs r1,#0x0    @ 08112ef0 0021
    cmp r0,#0x2                              @ 08112ef2 0228
    bne LAB_08112ef8                         @ 08112ef4 00d1
    movs r1,#0x1    @ 08112ef6 0121
LAB_08112ef8:
    cmp r1,#0x0                              @ 08112ef8 0029
    beq LAB_08112f20                         @ 08112efa 11d0
    movs r0,#0x0    @ 08112efc 0020
    cmp r2,#0x2                              @ 08112efe 022a
    bne LAB_08112f04                         @ 08112f00 00d1
    movs r0,#0x1    @ 08112f02 0120
LAB_08112f04:
    cmp r0,#0x0                              @ 08112f04 0028
    beq LAB_08112ea8                         @ 08112f06 cfd0
    .hword 0x4651    @ 08112f08 5146
    adds r0,r3,#0x0    @ 08112f0a 181c
    ldmia r0!,{r2,r5,r6}                     @ 08112f0c 64c8
    stmia r1!,{r2,r5,r6}                     @ 08112f0e 64c1
    ldmia r0!,{r2,r5}                        @ 08112f10 24c8
    stmia r1!,{r2,r5}                        @ 08112f12 24c1
    ldr r0,[r3,#0x4]                         @ 08112f14 5868
    ldr r1,[r4,#0x4]                         @ 08112f16 6168
    ands r0,r1    @ 08112f18 0840
    .hword 0x4656    @ 08112f1a 5646
    str r0,[r6,#0x4]                         @ 08112f1c 7060
    b LAB_081130e2                           @ 08112f1e e0e0
LAB_08112f20:
    movs r1,#0x0    @ 08112f20 0021
    ldr r0,[r3,#0x0]                         @ 08112f22 1868
    cmp r0,#0x2                              @ 08112f24 0228
    bne LAB_08112f2a                         @ 08112f26 00d1
    movs r1,#0x1    @ 08112f28 0121
LAB_08112f2a:
    cmp r1,#0x0                              @ 08112f2a 0029
    beq LAB_08112f32                         @ 08112f2c 01d0
LAB_08112f2e:
    adds r0,r4,#0x0    @ 08112f2e 201c
    b LAB_081130e4                           @ 08112f30 d8e0
LAB_08112f32:
    ldr r0,[r3,#0x8]                         @ 08112f32 9868
    .hword 0x4681    @ 08112f34 8146
    ldr r1,[r4,#0x8]                         @ 08112f36 a168
    .hword 0x4688    @ 08112f38 8846
    ldr r6,[r3,#0xc]                         @ 08112f3a de68
    ldr r7,[r3,#0x10]                        @ 08112f3c 1f69
    ldr r0,[r4,#0xc]                         @ 08112f3e e068
    ldr r1,[r4,#0x10]                        @ 08112f40 2169
    str r0,[sp,#0x0]                         @ 08112f42 0090
    str r1,[sp,#0x4]                         @ 08112f44 0191
    .hword 0x4649    @ 08112f46 4946
    .hword 0x4642    @ 08112f48 4246
    subs r0,r1,r2    @ 08112f4a 881a
    cmp r0,#0x0                              @ 08112f4c 0028
    bge LAB_08112f52                         @ 08112f4e 00da
    rsbs r0,r0,#0    @ 08112f50 4042
LAB_08112f52:
    cmp r0,#0x3f                             @ 08112f52 3f28
    bgt LAB_08112fd0                         @ 08112f54 3cdc
    ldr r3,[r3,#0x4]                         @ 08112f56 5b68
    .hword 0x469c    @ 08112f58 9c46
    ldr r4,[r4,#0x4]                         @ 08112f5a 6468
    str r4,[sp,#0x8]                         @ 08112f5c 0294
    cmp r9,r8                                @ 08112f5e c145
    ble LAB_08112f9c                         @ 08112f60 1cdd
    .hword 0x464b    @ 08112f62 4b46
    .hword 0x4644    @ 08112f64 4446
    subs r3,r3,r4    @ 08112f66 1b1b
    .hword 0x4698    @ 08112f68 9846
LAB_08112f6a:
    movs r5,#0x1    @ 08112f6a 0125
    rsbs r5,r5,#0    @ 08112f6c 6d42
    add r8,r5                                @ 08112f6e a844
    ldr r2,[sp,#0x0]                         @ 08112f70 009a
    movs r0,#0x1    @ 08112f72 0120
    ands r2,r0    @ 08112f74 0240
    movs r3,#0x0    @ 08112f76 0023
    ldr r1,[sp,#0x4]                         @ 08112f78 0199
    lsls r5,r1,#0x1f    @ 08112f7a cd07
    ldr r0,[sp,#0x0]                         @ 08112f7c 0098
    lsrs r4,r0,#0x1    @ 08112f7e 4408
    adds r0,r5,#0x0    @ 08112f80 281c
    orrs r0,r4    @ 08112f82 2043
    adds r4,r1,#0x0    @ 08112f84 0c1c
    lsrs r1,r4,#0x1    @ 08112f86 6108
    adds r5,r2,#0x0    @ 08112f88 151c
    orrs r5,r0    @ 08112f8a 0543
    str r5,[sp,#0x0]                         @ 08112f8c 0095
    adds r4,r3,#0x0    @ 08112f8e 1c1c
    orrs r4,r1    @ 08112f90 0c43
    str r4,[sp,#0x4]                         @ 08112f92 0194
    .hword 0x4645    @ 08112f94 4546
    cmp r5,#0x0                              @ 08112f96 002d
    bne LAB_08112f6a                         @ 08112f98 e7d1
    .hword 0x46c8    @ 08112f9a c846
LAB_08112f9c:
    cmp r8,r9                                @ 08112f9c c845
    ble LAB_08112fec                         @ 08112f9e 25dd
    .hword 0x4640    @ 08112fa0 4046
    .hword 0x4649    @ 08112fa2 4946
    subs r0,r0,r1    @ 08112fa4 401a
    .hword 0x4681    @ 08112fa6 8146
LAB_08112fa8:
    movs r2,#0x1    @ 08112fa8 0122
    rsbs r2,r2,#0    @ 08112faa 5242
    add r9,r2                                @ 08112fac 9144
    movs r2,#0x1    @ 08112fae 0122
    ands r2,r6    @ 08112fb0 3240
    movs r3,#0x0    @ 08112fb2 0023
    lsls r5,r7,#0x1f    @ 08112fb4 fd07
    lsrs r4,r6,#0x1    @ 08112fb6 7408
    adds r0,r5,#0x0    @ 08112fb8 281c
    orrs r0,r4    @ 08112fba 2043
    lsrs r1,r7,#0x1    @ 08112fbc 7908
    adds r6,r2,#0x0    @ 08112fbe 161c
    orrs r6,r0    @ 08112fc0 0643
    adds r7,r3,#0x0    @ 08112fc2 1f1c
    orrs r7,r1    @ 08112fc4 0f43
    .hword 0x464b    @ 08112fc6 4b46
    cmp r3,#0x0                              @ 08112fc8 002b
    bne LAB_08112fa8                         @ 08112fca edd1
    .hword 0x46c1    @ 08112fcc c146
    b LAB_08112fec                           @ 08112fce 0de0
LAB_08112fd0:
    cmp r9,r8                                @ 08112fd0 c145
    ble LAB_08112fde                         @ 08112fd2 04dd
    movs r0,#0x0    @ 08112fd4 0020
    movs r1,#0x0    @ 08112fd6 0021
    str r0,[sp,#0x0]                         @ 08112fd8 0090
    str r1,[sp,#0x4]                         @ 08112fda 0191
    b LAB_08112fe4                           @ 08112fdc 02e0
LAB_08112fde:
    .hword 0x46c1    @ 08112fde c146
    movs r6,#0x0    @ 08112fe0 0026
    movs r7,#0x0    @ 08112fe2 0027
LAB_08112fe4:
    ldr r3,[r3,#0x4]                         @ 08112fe4 5b68
    .hword 0x469c    @ 08112fe6 9c46
    ldr r4,[r4,#0x4]                         @ 08112fe8 6468
    str r4,[sp,#0x8]                         @ 08112fea 0294
LAB_08112fec:
    ldr r1,[sp,#0x8]                         @ 08112fec 0299
    cmp r12,r1                               @ 08112fee 8c45
    beq LAB_08113094                         @ 08112ff0 50d0
    .hword 0x4662    @ 08112ff2 6246
    cmp r2,#0x0                              @ 08112ff4 002a
    beq LAB_0811300e                         @ 08112ff6 0ad0
    adds r1,r7,#0x0    @ 08112ff8 391c
    adds r0,r6,#0x0    @ 08112ffa 301c
    bl __negdi2                              @ 08112ffc 01f0c2f9
    adds r3,r1,#0x0    @ 08113000 0b1c
    adds r2,r0,#0x0    @ 08113002 021c
    ldr r4,[sp,#0x0]                         @ 08113004 009c
    ldr r5,[sp,#0x4]                         @ 08113006 019d
    adds r2,r2,r4    @ 08113008 1219
    adcs r3,r5    @ 0811300a 6b41
    b LAB_0811301a                           @ 0811300c 05e0
LAB_0811300e:
    adds r3,r7,#0x0    @ 0811300e 3b1c
    adds r2,r6,#0x0    @ 08113010 321c
    ldr r0,[sp,#0x0]                         @ 08113012 0098
    ldr r1,[sp,#0x4]                         @ 08113014 0199
    subs r2,r2,r0    @ 08113016 121a
    sbcs r3,r1    @ 08113018 8b41
LAB_0811301a:
    cmp r3,#0x0                              @ 0811301a 002b
    blt LAB_08113030                         @ 0811301c 08db
    movs r0,#0x0    @ 0811301e 0020
    .hword 0x4651    @ 08113020 5146
    str r0,[r1,#0x4]                         @ 08113022 4860
    .hword 0x464c    @ 08113024 4c46
    str r4,[r1,#0x8]                         @ 08113026 8c60
    .hword 0x4655    @ 08113028 5546
    str r2,[r5,#0xc]                         @ 0811302a ea60
    str r3,[r5,#0x10]                        @ 0811302c 2b61
    b LAB_08113048                           @ 0811302e 0be0
LAB_08113030:
    movs r0,#0x1    @ 08113030 0120
    .hword 0x4656    @ 08113032 5646
    str r0,[r6,#0x4]                         @ 08113034 7060
    .hword 0x4648    @ 08113036 4846
    str r0,[r6,#0x8]                         @ 08113038 b060
    adds r1,r3,#0x0    @ 0811303a 191c
    adds r0,r2,#0x0    @ 0811303c 101c
    bl __negdi2                              @ 0811303e 01f0a1f9
    .hword 0x4652    @ 08113042 5246
    str r0,[r2,#0xc]                         @ 08113044 d060
    str r1,[r2,#0x10]                        @ 08113046 1161
LAB_08113048:
    .hword 0x4654    @ 08113048 5446
    ldr r2,[r4,#0xc]                         @ 0811304a e268
    ldr r3,[r4,#0x10]                        @ 0811304c 2369
    movs r0,#0x1    @ 0811304e 0120
    rsbs r0,r0,#0    @ 08113050 4042
    asrs r1,r0,#0x1f    @ 08113052 c117
LAB_08113054:
    adds r2,r2,r0    @ 08113054 1218
    adcs r3,r1    @ 08113056 4b41
    ldr r0, lit_binary64_internal_high_unnormalized_limit_3090 @ 08113058 0d48
    cmp r3,r0                                @ 0811305a 8342
    bhi LAB_081130ac                         @ 0811305c 26d8
    cmp r3,r0                                @ 0811305e 8342
    bne LAB_0811306a                         @ 08113060 03d1
    movs r0,#0x2    @ 08113062 0220
    rsbs r0,r0,#0    @ 08113064 4042
    cmp r2,r0                                @ 08113066 8242
    bhi LAB_081130ac                         @ 08113068 20d8
LAB_0811306a:
    .hword 0x4655    @ 0811306a 5546
    ldr r0,[r5,#0xc]                         @ 0811306c e868
    ldr r1,[r5,#0x10]                        @ 0811306e 2969
    lsrs r3,r0,#0x1f    @ 08113070 c30f
    lsls r2,r1,#0x1    @ 08113072 4a00
    adds r1,r3,#0x0    @ 08113074 191c
    orrs r1,r2    @ 08113076 1143
    lsls r0,r0,#0x1    @ 08113078 4000
    .hword 0x4656    @ 0811307a 5646
    str r0,[r6,#0xc]                         @ 0811307c f060
    str r1,[r6,#0x10]                        @ 0811307e 3161
    ldr r2,[r6,#0x8]                         @ 08113080 b268
    subs r2,#0x1    @ 08113082 013a
    str r2,[r6,#0x8]                         @ 08113084 b260
    movs r2,#0x1    @ 08113086 0122
    rsbs r2,r2,#0    @ 08113088 5242
    asrs r3,r2,#0x1f    @ 0811308a d317
    b LAB_08113054                           @ 0811308c e2e7
    .zero  0x2
lit_binary64_internal_high_unnormalized_limit_3090:
    .word  BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT @ 08113090 ffffff0f  Compare the high word of the difference significand minus one before a left shift.
LAB_08113094:
    .hword 0x4660    @ 08113094 6046
    .hword 0x4651    @ 08113096 5146
    str r0,[r1,#0x4]                         @ 08113098 4860
    .hword 0x464a    @ 0811309a 4a46
    str r2,[r1,#0x8]                         @ 0811309c 8a60
    ldr r3,[sp,#0x0]                         @ 0811309e 009b
    ldr r4,[sp,#0x4]                         @ 081130a0 019c
    adds r6,r6,r3    @ 081130a2 f618
    adcs r7,r4    @ 081130a4 6741
    .hword 0x4654    @ 081130a6 5446
    str r6,[r4,#0xc]                         @ 081130a8 e660
    str r7,[r4,#0x10]                        @ 081130aa 2761
LAB_081130ac:
    movs r0,#0x3    @ 081130ac 0320
    .hword 0x4655    @ 081130ae 5546
    str r0,[r5,#0x0]                         @ 081130b0 2860
    ldr r1,[r5,#0x10]                        @ 081130b2 2969
    ldr r0, lit_binary64_pack_fraction_high_limit_30f0 @ 081130b4 0e48
    cmp r1,r0                                @ 081130b6 8142
    bls LAB_081130e2                         @ 081130b8 13d9
    ldr r4,[r5,#0xc]                         @ 081130ba ec68
    ldr r5,[r5,#0x10]                        @ 081130bc 2d69
    movs r2,#0x1    @ 081130be 0122
    adds r0,r4,#0x0    @ 081130c0 201c
    ands r0,r2    @ 081130c2 1040
    movs r1,#0x0    @ 081130c4 0021
    lsls r6,r5,#0x1f    @ 081130c6 ee07
    .hword 0x46b0    @ 081130c8 b046
    lsrs r6,r4,#0x1    @ 081130ca 6608
    .hword 0x4642    @ 081130cc 4246
    orrs r2,r6    @ 081130ce 3243
    lsrs r3,r5,#0x1    @ 081130d0 6b08
    orrs r0,r2    @ 081130d2 1043
    orrs r1,r3    @ 081130d4 1943
    .hword 0x4652    @ 081130d6 5246
    str r0,[r2,#0xc]                         @ 081130d8 d060
    str r1,[r2,#0x10]                        @ 081130da 1161
    ldr r0,[r2,#0x8]                         @ 081130dc 9068
    adds r0,#0x1    @ 081130de 0130
    str r0,[r2,#0x8]                         @ 081130e0 9060
LAB_081130e2:
    .hword 0x4650    @ 081130e2 5046
LAB_081130e4:
    add sp,#0xc                              @ 081130e4 03b0
    pop {r3,r4,r5}                           @ 081130e6 38bc
    .hword 0x4698    @ 081130e8 9846
    .hword 0x46a1    @ 081130ea a146
    .hword 0x46aa    @ 081130ec aa46
    pop {r4,r5,r6,r7,pc}                     @ 081130ee f0bd
lit_binary64_pack_fraction_high_limit_30f0:
    .word  BINARY64_PACK_FRACTION_HIGH_LIMIT @ 081130f0 ffffff1f  Check the internal sum high word for a carry requiring a right shift.

@ Add two binary64 operands passed as high/low word pairs in r0/r1 and r2/r3.
@ Unpack both operands, call exec_addsubdf3_core, and pass the selected result-parts pointer to __pack_d. Return the high word in r0 and low word in r1.
__adddf3:
    push {r4,lr}                             @ 081130f4 10b5
    sub sp,#0x4c                             @ 081130f6 93b0
    str r0,[sp,#0x3c]                        @ 081130f8 0f90
    str r1,[sp,#0x40]                        @ 081130fa 1091
    str r2,[sp,#0x44]                        @ 081130fc 1192
    str r3,[sp,#0x48]                        @ 081130fe 1293
    add r0,sp,#0x3c                          @ 08113100 0fa8
    .hword 0x4669    @ 08113102 6946
    bl __unpack_d                            @ 08113104 fff754fe
    add r0,sp,#0x44                          @ 08113108 11a8
    add r4,sp,#0x14                          @ 0811310a 05ac
    adds r1,r4,#0x0    @ 0811310c 211c
    bl __unpack_d                            @ 0811310e fff74ffe
    add r2,sp,#0x28                          @ 08113112 0aaa
    .hword 0x4668    @ 08113114 6846
    adds r1,r4,#0x0    @ 08113116 211c
    bl exec_addsubdf3_core                   @ 08113118 fff7b6fe
    bl __pack_d                              @ 0811311c fff7a4fd
    add sp,#0x4c                             @ 08113120 13b0
    pop {r4,pc}                              @ 08113122 10bd

@ Subtract the second binary64 operand from the first. The operands arrive as high/low word pairs in r0/r1 and r2/r3.
@ Unpack both operands, toggle the second parts record's sign, and call exec_addsubdf3_core. Return the packed high word in r0 and low word in r1.
__subdf3:
    push {r4,lr}                             @ 08113124 10b5
    sub sp,#0x4c                             @ 08113126 93b0
    str r0,[sp,#0x3c]                        @ 08113128 0f90
    str r1,[sp,#0x40]                        @ 0811312a 1091
    str r2,[sp,#0x44]                        @ 0811312c 1192
    str r3,[sp,#0x48]                        @ 0811312e 1293
    add r0,sp,#0x3c                          @ 08113130 0fa8
    .hword 0x4669    @ 08113132 6946
    bl __unpack_d                            @ 08113134 fff73cfe
    add r0,sp,#0x44                          @ 08113138 11a8
    add r4,sp,#0x14                          @ 0811313a 05ac
    adds r1,r4,#0x0    @ 0811313c 211c
    bl __unpack_d                            @ 0811313e fff737fe
    ldr r0,[r4,#0x4]                         @ 08113142 6068
    movs r1,#0x1    @ 08113144 0121
    eors r0,r1    @ 08113146 4840
    str r0,[r4,#0x4]                         @ 08113148 6060
    add r2,sp,#0x28                          @ 0811314a 0aaa
    .hword 0x4668    @ 0811314c 6846
    adds r1,r4,#0x0    @ 0811314e 211c
    bl exec_addsubdf3_core                   @ 08113150 fff79afe
    bl __pack_d                              @ 08113154 fff788fd
    add sp,#0x4c                             @ 08113158 13b0
    pop {r4,pc}                              @ 0811315a 10bd

@ Multiply binary64 operands passed as high/low word pairs in r0/r1 and r2/r3.
@ Unpack both operands and select special-value results before finite multiplication. Use the shared invalid-result record for zero times infinity. Combine four integer partial products, propagate carries and sticky bits, normalize, and pack the result with its high word in r0 and low word in r1.
__muldf3:
    push {r4,r5,r6,r7,lr}                    @ 0811315c f0b5
    .hword 0x4657    @ 0811315e 5746
    .hword 0x464e    @ 08113160 4e46
    .hword 0x4645    @ 08113162 4546
    push {r5,r6,r7}                          @ 08113164 e0b4
    sub sp,#0x74                             @ 08113166 9db0
    str r0,[sp,#0x3c]                        @ 08113168 0f90
    str r1,[sp,#0x40]                        @ 0811316a 1091
    str r2,[sp,#0x44]                        @ 0811316c 1192
    str r3,[sp,#0x48]                        @ 0811316e 1293
    add r0,sp,#0x3c                          @ 08113170 0fa8
    .hword 0x4669    @ 08113172 6946
    bl __unpack_d                            @ 08113174 fff71cfe
    add r0,sp,#0x44                          @ 08113178 11a8
    add r4,sp,#0x14                          @ 0811317a 05ac
    adds r1,r4,#0x0    @ 0811317c 211c
    bl __unpack_d                            @ 0811317e fff717fe
    .hword 0x46e8    @ 08113182 e846
    add r0,sp,#0x28                          @ 08113184 0aa8
    .hword 0x4682    @ 08113186 8246
    movs r0,#0x0    @ 08113188 0020
    ldr r1,[sp,#0x0]                         @ 0811318a 0099
    cmp r1,#0x1                              @ 0811318c 0129
    bhi LAB_08113192                         @ 0811318e 00d8
    movs r0,#0x1    @ 08113190 0120
LAB_08113192:
    cmp r0,#0x0                              @ 08113192 0028
    bne LAB_081131f6                         @ 08113194 2fd1
    movs r2,#0x0    @ 08113196 0022
    ldr r0,[sp,#0x14]                        @ 08113198 0598
    cmp r0,#0x1                              @ 0811319a 0128
    bhi LAB_081131a0                         @ 0811319c 00d8
    movs r2,#0x1    @ 0811319e 0122
LAB_081131a0:
    cmp r2,#0x0                              @ 081131a0 002a
    beq LAB_081131a8                         @ 081131a2 01d0
    ldr r0,[sp,#0x4]                         @ 081131a4 0198
    b LAB_08113218                           @ 081131a6 37e0
LAB_081131a8:
    movs r2,#0x0    @ 081131a8 0022
    cmp r1,#0x4                              @ 081131aa 0429
    bne LAB_081131b0                         @ 081131ac 00d1
    movs r2,#0x1    @ 081131ae 0122
LAB_081131b0:
    cmp r2,#0x0                              @ 081131b0 002a
    beq LAB_081131c2                         @ 081131b2 06d0
    movs r1,#0x0    @ 081131b4 0021
    cmp r0,#0x2                              @ 081131b6 0228
    bne LAB_081131bc                         @ 081131b8 00d1
    movs r1,#0x1    @ 081131ba 0121
LAB_081131bc:
    cmp r1,#0x0                              @ 081131bc 0029
    bne LAB_081131da                         @ 081131be 0cd1
    b LAB_081131f6                           @ 081131c0 19e0
LAB_081131c2:
    movs r2,#0x0    @ 081131c2 0022
    cmp r0,#0x4                              @ 081131c4 0428
    bne LAB_081131ca                         @ 081131c6 00d1
    movs r2,#0x1    @ 081131c8 0122
LAB_081131ca:
    cmp r2,#0x0                              @ 081131ca 002a
    beq LAB_081131ea                         @ 081131cc 0dd0
    movs r0,#0x0    @ 081131ce 0020
    cmp r1,#0x2                              @ 081131d0 0229
    bne LAB_081131d6                         @ 081131d2 00d1
    movs r0,#0x1    @ 081131d4 0120
LAB_081131d6:
    cmp r0,#0x0                              @ 081131d6 0028
    beq LAB_081131e4                         @ 081131d8 04d0
LAB_081131da:
    ldr r0, lit_libgcc_invalid_double_parts_31e0 @ 081131da 0148
    b LAB_081133e2                           @ 081131dc 01e1
    .zero  0x2
lit_libgcc_invalid_double_parts_31e0:
    .word  gLibgccInvalidDoubleParts      @ 081131e0 28580003  Select the same shared result-parts record for zero times infinity.
LAB_081131e4:
    .hword 0x4641    @ 081131e4 4146
    ldr r0,[r1,#0x4]                         @ 081131e6 4868
    b LAB_08113218                           @ 081131e8 16e0
LAB_081131ea:
    movs r2,#0x0    @ 081131ea 0022
    cmp r1,#0x2                              @ 081131ec 0229
    bne LAB_081131f2                         @ 081131ee 00d1
    movs r2,#0x1    @ 081131f0 0122
LAB_081131f2:
    cmp r2,#0x0                              @ 081131f2 002a
    beq LAB_08113208                         @ 081131f4 08d0
LAB_081131f6:
    ldr r0,[sp,#0x4]                         @ 081131f6 0198
    ldr r1,[sp,#0x18]                        @ 081131f8 0699
    eors r0,r1    @ 081131fa 4840
    rsbs r1,r0,#0    @ 081131fc 4142
    orrs r1,r0    @ 081131fe 0143
    lsrs r1,r1,#0x1f    @ 08113200 c90f
    str r1,[sp,#0x4]                         @ 08113202 0191
    .hword 0x4668    @ 08113204 6846
    b LAB_081133e2                           @ 08113206 ece0
LAB_08113208:
    movs r1,#0x0    @ 08113208 0021
    cmp r0,#0x2                              @ 0811320a 0228
    bne LAB_08113210                         @ 0811320c 00d1
    movs r1,#0x1    @ 0811320e 0121
LAB_08113210:
    cmp r1,#0x0                              @ 08113210 0029
    beq LAB_08113228                         @ 08113212 09d0
    .hword 0x4642    @ 08113214 4246
    ldr r0,[r2,#0x4]                         @ 08113216 5068
LAB_08113218:
    ldr r1,[sp,#0x18]                        @ 08113218 0699
    eors r0,r1    @ 0811321a 4840
    rsbs r1,r0,#0    @ 0811321c 4142
    orrs r1,r0    @ 0811321e 0143
    lsrs r1,r1,#0x1f    @ 08113220 c90f
    str r1,[sp,#0x18]                        @ 08113222 0691
    adds r0,r4,#0x0    @ 08113224 201c
    b LAB_081133e2                           @ 08113226 dce0
LAB_08113228:
    .hword 0x4644    @ 08113228 4446
    ldr r0,[r4,#0xc]                         @ 0811322a e068
    ldr r1,[r4,#0x10]                        @ 0811322c 2169
    adds r6,r0,#0x0    @ 0811322e 061c
    movs r7,#0x0    @ 08113230 0027
    str r1,[sp,#0x4c]                        @ 08113232 1391
    movs r5,#0x0    @ 08113234 0025
    str r5,[sp,#0x50]                        @ 08113236 1495
    ldr r0,[sp,#0x20]                        @ 08113238 0898
    ldr r1,[sp,#0x24]                        @ 0811323a 0999
    adds r4,r0,#0x0    @ 0811323c 041c
    str r1,[sp,#0x54]                        @ 0811323e 1591
    movs r0,#0x0    @ 08113240 0020
    str r0,[sp,#0x58]                        @ 08113242 1690
    adds r1,r5,#0x0    @ 08113244 291c
    adds r0,r4,#0x0    @ 08113246 201c
    adds r3,r7,#0x0    @ 08113248 3b1c
    adds r2,r6,#0x0    @ 0811324a 321c
    bl __muldi3                              @ 0811324c fbf78efa
    str r0,[sp,#0x5c]                        @ 08113250 1790
    str r1,[sp,#0x60]                        @ 08113252 1891
    ldr r0,[sp,#0x54]                        @ 08113254 1598
    ldr r1,[sp,#0x58]                        @ 08113256 1699
    adds r3,r7,#0x0    @ 08113258 3b1c
    adds r2,r6,#0x0    @ 0811325a 321c
    bl __muldi3                              @ 0811325c fbf786fa
    adds r7,r1,#0x0    @ 08113260 0f1c
    adds r6,r0,#0x0    @ 08113262 061c
    adds r1,r5,#0x0    @ 08113264 291c
    adds r0,r4,#0x0    @ 08113266 201c
    ldr r2,[sp,#0x4c]                        @ 08113268 139a
    ldr r3,[sp,#0x50]                        @ 0811326a 149b
    bl __muldi3                              @ 0811326c fbf77efa
    adds r5,r1,#0x0    @ 08113270 0d1c
    adds r4,r0,#0x0    @ 08113272 041c
    ldr r0,[sp,#0x54]                        @ 08113274 1598
    ldr r1,[sp,#0x58]                        @ 08113276 1699
    ldr r2,[sp,#0x4c]                        @ 08113278 139a
    ldr r3,[sp,#0x50]                        @ 0811327a 149b
    bl __muldi3                              @ 0811327c fbf776fa
    str r0,[sp,#0x64]                        @ 08113280 1990
    str r1,[sp,#0x68]                        @ 08113282 1a91
    movs r1,#0x0    @ 08113284 0021
    movs r2,#0x0    @ 08113286 0022
    str r1,[sp,#0x6c]                        @ 08113288 1b91
    str r2,[sp,#0x70]                        @ 0811328a 1c92
    adds r3,r7,#0x0    @ 0811328c 3b1c
    adds r2,r6,#0x0    @ 0811328e 321c
    adds r2,r2,r4    @ 08113290 1219
    adcs r3,r5    @ 08113292 6b41
    cmp r7,r3                                @ 08113294 9f42
    bhi LAB_081132a0                         @ 08113296 03d8
    cmp r7,r3                                @ 08113298 9f42
    bne LAB_081132a8                         @ 0811329a 05d1
    cmp r6,r2                                @ 0811329c 9642
    bls LAB_081132a8                         @ 0811329e 03d9
LAB_081132a0:
    ldr r5, lit_binary64_mul_cross_carry_high_word_33f8 @ 081132a0 554d
    ldr r4, lit_binary64_zero_word_33f4      @ 081132a2 544c
    str r4,[sp,#0x6c]                        @ 081132a4 1b94
    str r5,[sp,#0x70]                        @ 081132a6 1c95
LAB_081132a8:
    adds r1,r2,#0x0    @ 081132a8 111c
    movs r6,#0x0    @ 081132aa 0026
    adds r7,r1,#0x0    @ 081132ac 0f1c
    ldr r0,[sp,#0x5c]                        @ 081132ae 1798
    ldr r1,[sp,#0x60]                        @ 081132b0 1899
    adds r6,r6,r0    @ 081132b2 3618
    adcs r7,r1    @ 081132b4 4f41
    cmp r1,r7                                @ 081132b6 b942
    bhi LAB_081132c4                         @ 081132b8 04d8
    ldr r1,[sp,#0x60]                        @ 081132ba 1899
    cmp r1,r7                                @ 081132bc b942
    bne LAB_081132d4                         @ 081132be 09d1
    cmp r0,r6                                @ 081132c0 b042
    bls LAB_081132d4                         @ 081132c2 07d9
LAB_081132c4:
    movs r0,#0x1    @ 081132c4 0120
    movs r1,#0x0    @ 081132c6 0021
    ldr r4,[sp,#0x6c]                        @ 081132c8 1b9c
    ldr r5,[sp,#0x70]                        @ 081132ca 1c9d
    adds r4,r4,r0    @ 081132cc 2418
    adcs r5,r1    @ 081132ce 4d41
    str r4,[sp,#0x6c]                        @ 081132d0 1b94
    str r5,[sp,#0x70]                        @ 081132d2 1c95
LAB_081132d4:
    adds r0,r3,#0x0    @ 081132d4 181c
    adds r2,r0,#0x0    @ 081132d6 021c
    movs r3,#0x0    @ 081132d8 0023
    adds r5,r3,#0x0    @ 081132da 1d1c
    adds r4,r2,#0x0    @ 081132dc 141c
    ldr r0,[sp,#0x64]                        @ 081132de 1998
    ldr r1,[sp,#0x68]                        @ 081132e0 1a99
    adds r4,r4,r0    @ 081132e2 2418
    adcs r5,r1    @ 081132e4 4d41
    ldr r1,[sp,#0x6c]                        @ 081132e6 1b99
    ldr r2,[sp,#0x70]                        @ 081132e8 1c9a
    adds r4,r4,r1    @ 081132ea 6418
    adcs r5,r2    @ 081132ec 5541
    .hword 0x4640    @ 081132ee 4046
    ldr r2,[r0,#0x8]                         @ 081132f0 8268
    ldr r0,[sp,#0x1c]                        @ 081132f2 0798
    adds r2,r2,r0    @ 081132f4 1218
    str r2,[sp,#0x30]                        @ 081132f6 0c92
    .hword 0x4640    @ 081132f8 4046
    ldr r1,[r0,#0x4]                         @ 081132fa 4168
    ldr r0,[sp,#0x18]                        @ 081132fc 0698
    eors r1,r0    @ 081132fe 4140
    rsbs r0,r1,#0    @ 08113300 4842
    orrs r0,r1    @ 08113302 0843
    lsrs r0,r0,#0x1f    @ 08113304 c00f
    str r0,[sp,#0x2c]                        @ 08113306 0b90
    adds r2,#0x4    @ 08113308 0432
    str r2,[sp,#0x30]                        @ 0811330a 0c92
    ldr r0, lit_binary64_pack_fraction_high_limit_33fc @ 0811330c 3b48
    cmp r5,r0                                @ 0811330e 8542
    bls LAB_08113356                         @ 08113310 21d9
    movs r1,#0x1    @ 08113312 0121
    .hword 0x4689    @ 08113314 8946
    .hword 0x4680    @ 08113316 8046
    .hword 0x4694    @ 08113318 9446
LAB_0811331a:
    movs r2,#0x1    @ 0811331a 0122
    add r12,r2                               @ 0811331c 9444
    .hword 0x4648    @ 0811331e 4846
    ands r0,r4    @ 08113320 2040
    cmp r0,#0x0                              @ 08113322 0028
    beq LAB_08113340                         @ 08113324 0cd0
    lsls r3,r7,#0x1f    @ 08113326 fb07
    lsrs r2,r6,#0x1    @ 08113328 7208
    adds r0,r3,#0x0    @ 0811332a 181c
    orrs r0,r2    @ 0811332c 1043
    lsrs r1,r7,#0x1    @ 0811332e 7908
    adds r7,r1,#0x0    @ 08113330 0f1c
    adds r6,r0,#0x0    @ 08113332 061c
    adds r0,r6,#0x0    @ 08113334 301c
    movs r1,#0x80    @ 08113336 8021
    lsls r1,r1,#0x18    @ 08113338 0906
    orrs r1,r7    @ 0811333a 3943
    adds r7,r1,#0x0    @ 0811333c 0f1c
    adds r6,r0,#0x0    @ 0811333e 061c
LAB_08113340:
    lsls r3,r5,#0x1f    @ 08113340 eb07
    lsrs r2,r4,#0x1    @ 08113342 6208
    adds r0,r3,#0x0    @ 08113344 181c
    orrs r0,r2    @ 08113346 1043
    lsrs r1,r5,#0x1    @ 08113348 6908
    adds r5,r1,#0x0    @ 0811334a 0d1c
    adds r4,r0,#0x0    @ 0811334c 041c
    cmp r5,r8                                @ 0811334e 4545
    bhi LAB_0811331a                         @ 08113350 e3d8
    .hword 0x4660    @ 08113352 6046
    str r0,[sp,#0x30]                        @ 08113354 0c90
LAB_08113356:
    ldr r0, lit_binary64_internal_high_unnormalized_limit_3400 @ 08113356 2a48
    cmp r5,r0                                @ 08113358 8542
    bhi LAB_081133a8                         @ 0811335a 25d8
    movs r1,#0x80    @ 0811335c 8021
    lsls r1,r1,#0x18    @ 0811335e 0906
    .hword 0x4689    @ 08113360 8946
    .hword 0x4680    @ 08113362 8046
    ldr r2,[sp,#0x30]                        @ 08113364 0c9a
    .hword 0x4694    @ 08113366 9446
LAB_08113368:
    movs r0,#0x1    @ 08113368 0120
    rsbs r0,r0,#0    @ 0811336a 4042
    add r12,r0                               @ 0811336c 8444
    lsrs r3,r4,#0x1f    @ 0811336e e30f
    lsls r2,r5,#0x1    @ 08113370 6a00
    adds r1,r3,#0x0    @ 08113372 191c
    orrs r1,r2    @ 08113374 1143
    lsls r0,r4,#0x1    @ 08113376 6000
    adds r5,r1,#0x0    @ 08113378 0d1c
    adds r4,r0,#0x0    @ 0811337a 041c
    movs r0,#0x0    @ 0811337c 0020
    .hword 0x4649    @ 0811337e 4946
    ands r1,r7    @ 08113380 3940
    orrs r0,r1    @ 08113382 0843
    cmp r0,#0x0                              @ 08113384 0028
    beq LAB_08113392                         @ 08113386 04d0
    movs r0,#0x1    @ 08113388 0120
    orrs r0,r4    @ 0811338a 2043
    adds r1,r5,#0x0    @ 0811338c 291c
    adds r5,r1,#0x0    @ 0811338e 0d1c
    adds r4,r0,#0x0    @ 08113390 041c
LAB_08113392:
    lsrs r3,r6,#0x1f    @ 08113392 f30f
    lsls r2,r7,#0x1    @ 08113394 7a00
    adds r1,r3,#0x0    @ 08113396 191c
    orrs r1,r2    @ 08113398 1143
    lsls r0,r6,#0x1    @ 0811339a 7000
    adds r7,r1,#0x0    @ 0811339c 0f1c
    adds r6,r0,#0x0    @ 0811339e 061c
    cmp r5,r8                                @ 081133a0 4545
    bls LAB_08113368                         @ 081133a2 e1d9
    .hword 0x4661    @ 081133a4 6146
    str r1,[sp,#0x30]                        @ 081133a6 0c91
LAB_081133a8:
    movs r0,#0xff    @ 081133a8 ff20
    adds r1,r4,#0x0    @ 081133aa 211c
    ands r1,r0    @ 081133ac 0140
    movs r2,#0x0    @ 081133ae 0022
    cmp r1,#0x80                             @ 081133b0 8029
    bne LAB_081133d6                         @ 081133b2 10d1
    cmp r2,#0x0                              @ 081133b4 002a
    bne LAB_081133d6                         @ 081133b6 0ed1
    adds r0,#0x1    @ 081133b8 0130
    adds r1,r4,#0x0    @ 081133ba 211c
    ands r1,r0    @ 081133bc 0140
    adds r0,r2,#0x0    @ 081133be 101c
    orrs r0,r1    @ 081133c0 0843
    cmp r0,#0x0                              @ 081133c2 0028
    bne LAB_081133ce                         @ 081133c4 03d1
    adds r0,r7,#0x0    @ 081133c6 381c
    orrs r0,r6    @ 081133c8 3043
    cmp r0,#0x0                              @ 081133ca 0028
    beq LAB_081133d6                         @ 081133cc 03d0
LAB_081133ce:
    movs r0,#0x80    @ 081133ce 8020
    movs r1,#0x0    @ 081133d0 0021
    adds r4,r4,r0    @ 081133d2 2418
    adcs r5,r1    @ 081133d4 4d41
LAB_081133d6:
    str r4,[sp,#0x34]                        @ 081133d6 0d94
    str r5,[sp,#0x38]                        @ 081133d8 0e95
    movs r0,#0x3    @ 081133da 0320
    .hword 0x4652    @ 081133dc 5246
    str r0,[r2,#0x0]                         @ 081133de 1060
    add r0,sp,#0x28                          @ 081133e0 0aa8
LAB_081133e2:
    bl __pack_d                              @ 081133e2 fff741fc
    add sp,#0x74                             @ 081133e6 1db0
    pop {r3,r4,r5}                           @ 081133e8 38bc
    .hword 0x4698    @ 081133ea 9846
    .hword 0x46a1    @ 081133ec a146
    .hword 0x46aa    @ 081133ee aa46
    pop {r4,r5,r6,r7,pc}                     @ 081133f0 f0bd
    .zero  0x2
lit_binary64_zero_word_33f4:
    .word  BINARY64_ZERO_WORD             @ 081133f4 00000000  Set the low word of the cross-product carry pair to zero.
lit_binary64_mul_cross_carry_high_word_33f8:
    .word  BINARY64_MUL_CROSS_CARRY_HIGH_WORD @ 081133f8 01000000  Set the high word of the cross-product carry pair to one.
lit_binary64_pack_fraction_high_limit_33fc:
    .word  BINARY64_PACK_FRACTION_HIGH_LIMIT @ 081133fc ffffff1f  Test the high product word for a carry requiring a right shift.
lit_binary64_internal_high_unnormalized_limit_3400:
    .word  BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT @ 08113400 ffffff0f  Shift the product significand left while its high word is at or below this limit.

@ Divide binary64 operands passed as high/low word pairs in r0/r1 and r2/r3.
@ Unpack both operands and select the special-value paths. Use the shared invalid-result record for zero divided by zero or infinity divided by infinity. For two finite nonzero operands, adjust the exponent and build the quotient with a descending bit selector and a shifting remainder. Adjust the halfway guard-bit case using the remainder and pass the selected record to __pack_d. Return the high word in r0 and low word in r1.
__divdf3:
    push {r4,r5,r6,r7,lr}                    @ 08113404 f0b5
    sub sp,#0x48                             @ 08113406 92b0
    str r0,[sp,#0x28]                        @ 08113408 0a90
    str r1,[sp,#0x2c]                        @ 0811340a 0b91
    str r2,[sp,#0x30]                        @ 0811340c 0c92
    str r3,[sp,#0x34]                        @ 0811340e 0d93
    add r0,sp,#0x28                          @ 08113410 0aa8
    .hword 0x4669    @ 08113412 6946
    bl __unpack_d                            @ 08113414 fff7ccfc
    add r0,sp,#0x30                          @ 08113418 0ca8
    add r4,sp,#0x14                          @ 0811341a 05ac
    adds r1,r4,#0x0    @ 0811341c 211c
    bl __unpack_d                            @ 0811341e fff7c7fc
    .hword 0x46ec    @ 08113422 ec46
    movs r0,#0x0    @ 08113424 0020
    ldr r3,[sp,#0x0]                         @ 08113426 009b
    cmp r3,#0x1                              @ 08113428 012b
    bhi LAB_0811342e                         @ 0811342a 00d8
    movs r0,#0x1    @ 0811342c 0120
LAB_0811342e:
    cmp r0,#0x0                              @ 0811342e 0028
    beq LAB_08113436                         @ 08113430 01d0
    .hword 0x4669    @ 08113432 6946
    b LAB_08113578                           @ 08113434 a0e0
LAB_08113436:
    movs r0,#0x0    @ 08113436 0020
    ldr r2,[sp,#0x14]                        @ 08113438 059a
    adds r5,r2,#0x0    @ 0811343a 151c
    cmp r2,#0x1                              @ 0811343c 012a
    bhi LAB_08113442                         @ 0811343e 00d8
    movs r0,#0x1    @ 08113440 0120
LAB_08113442:
    cmp r0,#0x0                              @ 08113442 0028
    beq LAB_0811344a                         @ 08113444 01d0
    adds r1,r4,#0x0    @ 08113446 211c
    b LAB_08113578                           @ 08113448 96e0
LAB_0811344a:
    ldr r0,[sp,#0x4]                         @ 0811344a 0198
    ldr r1,[sp,#0x18]                        @ 0811344c 0699
    eors r0,r1    @ 0811344e 4840
    str r0,[sp,#0x4]                         @ 08113450 0190
    movs r0,#0x0    @ 08113452 0020
    cmp r3,#0x4                              @ 08113454 042b
    bne LAB_0811345a                         @ 08113456 00d1
    movs r0,#0x1    @ 08113458 0120
LAB_0811345a:
    cmp r0,#0x0                              @ 0811345a 0028
    bne LAB_0811346a                         @ 0811345c 05d1
    movs r4,#0x0    @ 0811345e 0024
    cmp r3,#0x2                              @ 08113460 022b
    bne LAB_08113466                         @ 08113462 00d1
    movs r4,#0x1    @ 08113464 0124
LAB_08113466:
    cmp r4,#0x0                              @ 08113466 002c
    beq LAB_0811347c                         @ 08113468 08d0
LAB_0811346a:
    .hword 0x4661    @ 0811346a 6146
    ldr r0,[r1,#0x0]                         @ 0811346c 0868
    cmp r0,r5                                @ 0811346e a842
    beq LAB_08113474                         @ 08113470 00d0
    b LAB_08113578                           @ 08113472 81e0
LAB_08113474:
    ldr r1, lit_libgcc_invalid_double_parts_3478 @ 08113474 0049
    b LAB_08113578                           @ 08113476 7fe0
lit_libgcc_invalid_double_parts_3478:
    .word  gLibgccInvalidDoubleParts      @ 08113478 28580003  Select the shared result-parts record when both operands are zero or both are infinity.
LAB_0811347c:
    movs r0,#0x0    @ 0811347c 0020
    cmp r2,#0x4                              @ 0811347e 042a
    bne LAB_08113484                         @ 08113480 00d1
    movs r0,#0x1    @ 08113482 0120
LAB_08113484:
    cmp r0,#0x0                              @ 08113484 0028
    beq LAB_08113496                         @ 08113486 06d0
    movs r0,#0x0    @ 08113488 0020
    movs r1,#0x0    @ 0811348a 0021
    str r0,[sp,#0xc]                         @ 0811348c 0390
    str r1,[sp,#0x10]                        @ 0811348e 0491
    str r4,[sp,#0x8]                         @ 08113490 0294
    .hword 0x4669    @ 08113492 6946
    b LAB_08113578                           @ 08113494 70e0
LAB_08113496:
    movs r0,#0x0    @ 08113496 0020
    cmp r2,#0x2                              @ 08113498 022a
    bne LAB_0811349e                         @ 0811349a 00d1
    movs r0,#0x1    @ 0811349c 0120
LAB_0811349e:
    cmp r0,#0x0                              @ 0811349e 0028
    beq LAB_081134aa                         @ 081134a0 03d0
    movs r0,#0x4    @ 081134a2 0420
    .hword 0x4662    @ 081134a4 6246
    str r0,[r2,#0x0]                         @ 081134a6 1060
    b LAB_08113576                           @ 081134a8 65e0
LAB_081134aa:
    .hword 0x4663    @ 081134aa 6346
    ldr r1,[r3,#0x8]                         @ 081134ac 9968
    ldr r0,[sp,#0x1c]                        @ 081134ae 0798
    subs r6,r1,r0    @ 081134b0 0e1a
    str r6,[r3,#0x8]                         @ 081134b2 9e60
    ldr r4,[r3,#0xc]                         @ 081134b4 dc68
    ldr r5,[r3,#0x10]                        @ 081134b6 1d69
    ldr r0,[sp,#0x20]                        @ 081134b8 0898
    ldr r1,[sp,#0x24]                        @ 081134ba 0999
    str r0,[sp,#0x38]                        @ 081134bc 0e90
    str r1,[sp,#0x3c]                        @ 081134be 0f91
    cmp r1,r5                                @ 081134c0 a942
    bhi LAB_081134ce                         @ 081134c2 04d8
    ldr r1,[sp,#0x3c]                        @ 081134c4 0f99
    cmp r1,r5                                @ 081134c6 a942
    bne LAB_081134e2                         @ 081134c8 0bd1
    cmp r0,r4                                @ 081134ca a042
    bls LAB_081134e2                         @ 081134cc 09d9
LAB_081134ce:
    lsrs r3,r4,#0x1f    @ 081134ce e30f
    lsls r2,r5,#0x1    @ 081134d0 6a00
    adds r1,r3,#0x0    @ 081134d2 191c
    orrs r1,r2    @ 081134d4 1143
    lsls r0,r4,#0x1    @ 081134d6 6000
    adds r5,r1,#0x0    @ 081134d8 0d1c
    adds r4,r0,#0x0    @ 081134da 041c
    subs r0,r6,#0x1    @ 081134dc 701e
    .hword 0x4662    @ 081134de 6246
    str r0,[r2,#0x8]                         @ 081134e0 9060
LAB_081134e2:
    ldr r7, lit_binary64_internal_normal_high_bit_3588 @ 081134e2 294f
    ldr r6, lit_binary64_zero_word_3584      @ 081134e4 274e
    movs r0,#0x0    @ 081134e6 0020
    movs r1,#0x0    @ 081134e8 0021
    str r0,[sp,#0x40]                        @ 081134ea 1090
    str r1,[sp,#0x44]                        @ 081134ec 1191
LAB_081134ee:
    ldr r1,[sp,#0x3c]                        @ 081134ee 0f99
    cmp r1,r5                                @ 081134f0 a942
    bhi LAB_08113512                         @ 081134f2 0ed8
    cmp r1,r5                                @ 081134f4 a942
    bne LAB_081134fe                         @ 081134f6 02d1
    ldr r2,[sp,#0x38]                        @ 081134f8 0e9a
    cmp r2,r4                                @ 081134fa a242
    bhi LAB_08113512                         @ 081134fc 09d8
LAB_081134fe:
    ldr r0,[sp,#0x40]                        @ 081134fe 1098
    orrs r0,r6    @ 08113500 3043
    ldr r1,[sp,#0x44]                        @ 08113502 1199
    orrs r1,r7    @ 08113504 3943
    str r0,[sp,#0x40]                        @ 08113506 1090
    str r1,[sp,#0x44]                        @ 08113508 1191
    ldr r0,[sp,#0x38]                        @ 0811350a 0e98
    ldr r1,[sp,#0x3c]                        @ 0811350c 0f99
    subs r4,r4,r0    @ 0811350e 241a
    sbcs r5,r1    @ 08113510 8d41
LAB_08113512:
    lsls r3,r7,#0x1f    @ 08113512 fb07
    lsrs r2,r6,#0x1    @ 08113514 7208
    adds r0,r3,#0x0    @ 08113516 181c
    orrs r0,r2    @ 08113518 1043
    lsrs r1,r7,#0x1    @ 0811351a 7908
    adds r7,r1,#0x0    @ 0811351c 0f1c
    adds r6,r0,#0x0    @ 0811351e 061c
    lsrs r3,r4,#0x1f    @ 08113520 e30f
    lsls r2,r5,#0x1    @ 08113522 6a00
    adds r1,r3,#0x0    @ 08113524 191c
    orrs r1,r2    @ 08113526 1143
    lsls r0,r4,#0x1    @ 08113528 6000
    adds r5,r1,#0x0    @ 0811352a 0d1c
    adds r4,r0,#0x0    @ 0811352c 041c
    adds r0,r7,#0x0    @ 0811352e 381c
    orrs r0,r6    @ 08113530 3043
    cmp r0,#0x0                              @ 08113532 0028
    bne LAB_081134ee                         @ 08113534 dbd1
    movs r0,#0xff    @ 08113536 ff20
    ldr r1,[sp,#0x40]                        @ 08113538 1099
    ands r1,r0    @ 0811353a 0140
    movs r2,#0x0    @ 0811353c 0022
    cmp r1,#0x80                             @ 0811353e 8029
    bne LAB_0811356c                         @ 08113540 14d1
    cmp r2,#0x0                              @ 08113542 002a
    bne LAB_0811356c                         @ 08113544 12d1
    adds r0,#0x1    @ 08113546 0130
    ldr r1,[sp,#0x40]                        @ 08113548 1099
    ands r1,r0    @ 0811354a 0140
    adds r0,r2,#0x0    @ 0811354c 101c
    orrs r0,r1    @ 0811354e 0843
    cmp r0,#0x0                              @ 08113550 0028
    bne LAB_0811355c                         @ 08113552 03d1
    adds r0,r5,#0x0    @ 08113554 281c
    orrs r0,r4    @ 08113556 2043
    cmp r0,#0x0                              @ 08113558 0028
    beq LAB_0811356c                         @ 0811355a 07d0
LAB_0811355c:
    movs r0,#0x80    @ 0811355c 8020
    movs r1,#0x0    @ 0811355e 0021
    ldr r2,[sp,#0x40]                        @ 08113560 109a
    ldr r3,[sp,#0x44]                        @ 08113562 119b
    adds r2,r2,r0    @ 08113564 1218
    adcs r3,r1    @ 08113566 4b41
    str r2,[sp,#0x40]                        @ 08113568 1092
    str r3,[sp,#0x44]                        @ 0811356a 1193
LAB_0811356c:
    ldr r0,[sp,#0x40]                        @ 0811356c 1098
    ldr r1,[sp,#0x44]                        @ 0811356e 1199
    .hword 0x4662    @ 08113570 6246
    str r0,[r2,#0xc]                         @ 08113572 d060
    str r1,[r2,#0x10]                        @ 08113574 1161
LAB_08113576:
    .hword 0x4661    @ 08113576 6146
LAB_08113578:
    adds r0,r1,#0x0    @ 08113578 081c
    bl __pack_d                              @ 0811357a fff775fb
    add sp,#0x48                             @ 0811357e 12b0
    pop {r4,r5,r6,r7,pc}                     @ 08113580 f0bd
    .zero  0x2
lit_binary64_zero_word_3584:
    .word  BINARY64_ZERO_WORD             @ 08113584 00000000  Initialize the low word of the quotient bit selector to zero.
lit_binary64_internal_normal_high_bit_3588:
    .word  BINARY64_INTERNAL_NORMAL_HIGH_BIT @ 08113588 00000010  Start the quotient bit selector at bit 28 of the high word.

@ Compare the two unpacked binary64 parts records at r0 and r1. Return -1, 0, or +1 for ordered operands and +1 when either operand is NaN.
@ Resolve infinity and signed zero before comparing finite signs, exponents, and unsigned significand words. Reverse magnitude ordering for equal negative signs.
__fpcmp_parts_d:
    push {r4,r5,r6,lr}                       @ 0811358c 70b5
    adds r5,r0,#0x0    @ 0811358e 051c
    adds r6,r1,#0x0    @ 08113590 0e1c
    movs r0,#0x0    @ 08113592 0020
    ldr r1,[r5,#0x0]                         @ 08113594 2968
    cmp r1,#0x1                              @ 08113596 0129
    bhi LAB_0811359c                         @ 08113598 00d8
    movs r0,#0x1    @ 0811359a 0120
LAB_0811359c:
    cmp r0,#0x0                              @ 0811359c 0028
    bne LAB_081135ae                         @ 0811359e 06d1
    movs r0,#0x0    @ 081135a0 0020
    ldr r2,[r6,#0x0]                         @ 081135a2 3268
    cmp r2,#0x1                              @ 081135a4 012a
    bhi LAB_081135aa                         @ 081135a6 00d8
    movs r0,#0x1    @ 081135a8 0120
LAB_081135aa:
    cmp r0,#0x0                              @ 081135aa 0028
    beq LAB_081135b2                         @ 081135ac 01d0
LAB_081135ae:
    movs r0,#0x1    @ 081135ae 0120
    b LAB_08113688                           @ 081135b0 6ae0
LAB_081135b2:
    movs r0,#0x0    @ 081135b2 0020
    cmp r1,#0x4                              @ 081135b4 0429
    bne LAB_081135ba                         @ 081135b6 00d1
    movs r0,#0x1    @ 081135b8 0120
LAB_081135ba:
    cmp r0,#0x0                              @ 081135ba 0028
    beq LAB_081135d2                         @ 081135bc 09d0
    movs r0,#0x0    @ 081135be 0020
    cmp r2,#0x4                              @ 081135c0 042a
    bne LAB_081135c6                         @ 081135c2 00d1
    movs r0,#0x1    @ 081135c4 0120
LAB_081135c6:
    cmp r0,#0x0                              @ 081135c6 0028
    beq LAB_081135d2                         @ 081135c8 03d0
    ldr r0,[r6,#0x4]                         @ 081135ca 7068
    ldr r1,[r5,#0x4]                         @ 081135cc 6968
    subs r0,r0,r1    @ 081135ce 401a
    b LAB_08113688                           @ 081135d0 5ae0
LAB_081135d2:
    movs r1,#0x0    @ 081135d2 0021
    ldr r0,[r5,#0x0]                         @ 081135d4 2868
    cmp r0,#0x4                              @ 081135d6 0428
    bne LAB_081135dc                         @ 081135d8 00d1
    movs r1,#0x1    @ 081135da 0121
LAB_081135dc:
    cmp r1,#0x0                              @ 081135dc 0029
    bne LAB_0811362a                         @ 081135de 24d1
    movs r1,#0x0    @ 081135e0 0021
    cmp r2,#0x4                              @ 081135e2 042a
    bne LAB_081135e8                         @ 081135e4 00d1
    movs r1,#0x1    @ 081135e6 0121
LAB_081135e8:
    cmp r1,#0x0                              @ 081135e8 0029
    beq LAB_081135fa                         @ 081135ea 06d0
LAB_081135ec:
    ldr r0,[r6,#0x4]                         @ 081135ec 7068
    movs r1,#0x1    @ 081135ee 0121
    rsbs r1,r1,#0    @ 081135f0 4942
    cmp r0,#0x0                              @ 081135f2 0028
    beq LAB_08113634                         @ 081135f4 1ed0
    movs r1,#0x1    @ 081135f6 0121
    b LAB_08113634                           @ 081135f8 1ce0
LAB_081135fa:
    movs r1,#0x0    @ 081135fa 0021
    cmp r0,#0x2                              @ 081135fc 0228
    bne LAB_08113602                         @ 081135fe 00d1
    movs r1,#0x1    @ 08113600 0121
LAB_08113602:
    cmp r1,#0x0                              @ 08113602 0029
    beq LAB_08113612                         @ 08113604 05d0
    movs r1,#0x0    @ 08113606 0021
    cmp r2,#0x2                              @ 08113608 022a
    bne LAB_0811360e                         @ 0811360a 00d1
    movs r1,#0x1    @ 0811360c 0121
LAB_0811360e:
    cmp r1,#0x0                              @ 0811360e 0029
    bne LAB_08113686                         @ 08113610 39d1
LAB_08113612:
    movs r1,#0x0    @ 08113612 0021
    cmp r0,#0x2                              @ 08113614 0228
    bne LAB_0811361a                         @ 08113616 00d1
    movs r1,#0x1    @ 08113618 0121
LAB_0811361a:
    cmp r1,#0x0                              @ 0811361a 0029
    bne LAB_081135ec                         @ 0811361c e6d1
    movs r0,#0x0    @ 0811361e 0020
    cmp r2,#0x2                              @ 08113620 022a
    bne LAB_08113626                         @ 08113622 00d1
    movs r0,#0x1    @ 08113624 0120
LAB_08113626:
    cmp r0,#0x0                              @ 08113626 0028
    beq LAB_08113638                         @ 08113628 06d0
LAB_0811362a:
    ldr r0,[r5,#0x4]                         @ 0811362a 6868
    movs r1,#0x1    @ 0811362c 0121
    cmp r0,#0x0                              @ 0811362e 0028
    beq LAB_08113634                         @ 08113630 00d0
    subs r1,#0x2    @ 08113632 0239
LAB_08113634:
    adds r0,r1,#0x0    @ 08113634 081c
    b LAB_08113688                           @ 08113636 27e0
LAB_08113638:
    ldr r0,[r6,#0x4]                         @ 08113638 7068
    ldr r4,[r5,#0x4]                         @ 0811363a 6c68
    cmp r4,r0                                @ 0811363c 8442
    beq LAB_0811364a                         @ 0811363e 04d0
LAB_08113640:
    movs r0,#0x1    @ 08113640 0120
    cmp r4,#0x0                              @ 08113642 002c
    beq LAB_08113688                         @ 08113644 20d0
    subs r0,#0x2    @ 08113646 0238
    b LAB_08113688                           @ 08113648 1ee0
LAB_0811364a:
    ldr r1,[r5,#0x8]                         @ 0811364a a968
    ldr r0,[r6,#0x8]                         @ 0811364c b068
    cmp r1,r0                                @ 0811364e 8142
    bgt LAB_08113640                         @ 08113650 f6dc
    cmp r1,r0                                @ 08113652 8142
    bge LAB_08113662                         @ 08113654 05da
LAB_08113656:
    movs r0,#0x1    @ 08113656 0120
    rsbs r0,r0,#0    @ 08113658 4042
    cmp r4,#0x0                              @ 0811365a 002c
    beq LAB_08113688                         @ 0811365c 14d0
    movs r0,#0x1    @ 0811365e 0120
    b LAB_08113688                           @ 08113660 12e0
LAB_08113662:
    ldr r3,[r5,#0x10]                        @ 08113662 2b69
    ldr r2,[r6,#0x10]                        @ 08113664 3269
    cmp r3,r2                                @ 08113666 9342
    bhi LAB_08113640                         @ 08113668 ead8
    cmp r3,r2                                @ 0811366a 9342
    bne LAB_08113676                         @ 0811366c 03d1
    ldr r1,[r5,#0xc]                         @ 0811366e e968
    ldr r0,[r6,#0xc]                         @ 08113670 f068
    cmp r1,r0                                @ 08113672 8142
    bhi LAB_08113640                         @ 08113674 e4d8
LAB_08113676:
    cmp r2,r3                                @ 08113676 9a42
    bhi LAB_08113656                         @ 08113678 edd8
    cmp r2,r3                                @ 0811367a 9a42
    bne LAB_08113686                         @ 0811367c 03d1
    ldr r1,[r6,#0xc]                         @ 0811367e f168
    ldr r0,[r5,#0xc]                         @ 08113680 e868
    cmp r1,r0                                @ 08113682 8142
    bhi LAB_08113656                         @ 08113684 e7d8
LAB_08113686:
    movs r0,#0x0    @ 08113686 0020
LAB_08113688:
    pop {r4,r5,r6,pc}                        @ 08113688 70bd
    .zero  0x2

@ Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return the signed ordering code from __fpcmp_parts_d, which returns +1 if either operand is NaN.
__cmpdf2:
    push {r4,lr}                             @ 0811368c 10b5
    sub sp,#0x38                             @ 0811368e 8eb0
    str r0,[sp,#0x28]                        @ 08113690 0a90
    str r1,[sp,#0x2c]                        @ 08113692 0b91
    str r2,[sp,#0x30]                        @ 08113694 0c92
    str r3,[sp,#0x34]                        @ 08113696 0d93
    add r0,sp,#0x28                          @ 08113698 0aa8
    .hword 0x4669    @ 0811369a 6946
    bl __unpack_d                            @ 0811369c fff788fb
    add r0,sp,#0x30                          @ 081136a0 0ca8
    add r4,sp,#0x14                          @ 081136a2 05ac
    adds r1,r4,#0x0    @ 081136a4 211c
    bl __unpack_d                            @ 081136a6 fff783fb
    .hword 0x4668    @ 081136aa 6846
    adds r1,r4,#0x0    @ 081136ac 211c
    bl __fpcmp_parts_d                       @ 081136ae fff76dff
    add sp,#0x38                             @ 081136b2 0eb0
    pop {r4,pc}                              @ 081136b4 10bd
    .zero  0x2

@ Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A zero result satisfies the equality test.
compare_double_eq:
    push {r4,lr}                             @ 081136b8 10b5
    sub sp,#0x38                             @ 081136ba 8eb0
    str r0,[sp,#0x28]                        @ 081136bc 0a90
    str r1,[sp,#0x2c]                        @ 081136be 0b91
    str r2,[sp,#0x30]                        @ 081136c0 0c92
    str r3,[sp,#0x34]                        @ 081136c2 0d93
    add r0,sp,#0x28                          @ 081136c4 0aa8
    .hword 0x4669    @ 081136c6 6946
    bl __unpack_d                            @ 081136c8 fff772fb
    add r0,sp,#0x30                          @ 081136cc 0ca8
    add r4,sp,#0x14                          @ 081136ce 05ac
    adds r1,r4,#0x0    @ 081136d0 211c
    bl __unpack_d                            @ 081136d2 fff76dfb
    movs r1,#0x0    @ 081136d6 0021
    ldr r0,[sp,#0x0]                         @ 081136d8 0098
    cmp r0,#0x1                              @ 081136da 0128
    bhi LAB_081136e0                         @ 081136dc 00d8
    movs r1,#0x1    @ 081136de 0121
LAB_081136e0:
    cmp r1,#0x0                              @ 081136e0 0029
    bne LAB_081136f2                         @ 081136e2 06d1
    movs r1,#0x0    @ 081136e4 0021
    ldr r0,[sp,#0x14]                        @ 081136e6 0598
    cmp r0,#0x1                              @ 081136e8 0128
    bhi LAB_081136ee                         @ 081136ea 00d8
    movs r1,#0x1    @ 081136ec 0121
LAB_081136ee:
    cmp r1,#0x0                              @ 081136ee 0029
    beq LAB_081136f6                         @ 081136f0 01d0
LAB_081136f2:
    movs r0,#0x1    @ 081136f2 0120
    b LAB_081136fe                           @ 081136f4 03e0
LAB_081136f6:
    .hword 0x4668    @ 081136f6 6846
    adds r1,r4,#0x0    @ 081136f8 211c
    bl __fpcmp_parts_d                       @ 081136fa fff747ff
LAB_081136fe:
    add sp,#0x38                             @ 081136fe 0eb0
    pop {r4,pc}                              @ 08113700 10bd
    .zero  0x2

@ Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A nonzero result satisfies the inequality test.
compare_double_ne:
    push {r4,lr}                             @ 08113704 10b5
    sub sp,#0x38                             @ 08113706 8eb0
    str r0,[sp,#0x28]                        @ 08113708 0a90
    str r1,[sp,#0x2c]                        @ 0811370a 0b91
    str r2,[sp,#0x30]                        @ 0811370c 0c92
    str r3,[sp,#0x34]                        @ 0811370e 0d93
    add r0,sp,#0x28                          @ 08113710 0aa8
    .hword 0x4669    @ 08113712 6946
    bl __unpack_d                            @ 08113714 fff74cfb
    add r0,sp,#0x30                          @ 08113718 0ca8
    add r4,sp,#0x14                          @ 0811371a 05ac
    adds r1,r4,#0x0    @ 0811371c 211c
    bl __unpack_d                            @ 0811371e fff747fb
    movs r1,#0x0    @ 08113722 0021
    ldr r0,[sp,#0x0]                         @ 08113724 0098
    cmp r0,#0x1                              @ 08113726 0128
    bhi LAB_0811372c                         @ 08113728 00d8
    movs r1,#0x1    @ 0811372a 0121
LAB_0811372c:
    cmp r1,#0x0                              @ 0811372c 0029
    bne LAB_0811373e                         @ 0811372e 06d1
    movs r1,#0x0    @ 08113730 0021
    ldr r0,[sp,#0x14]                        @ 08113732 0598
    cmp r0,#0x1                              @ 08113734 0128
    bhi LAB_0811373a                         @ 08113736 00d8
    movs r1,#0x1    @ 08113738 0121
LAB_0811373a:
    cmp r1,#0x0                              @ 0811373a 0029
    beq LAB_08113742                         @ 0811373c 01d0
LAB_0811373e:
    movs r0,#0x1    @ 0811373e 0120
    b LAB_0811374a                           @ 08113740 03e0
LAB_08113742:
    .hword 0x4668    @ 08113742 6846
    adds r1,r4,#0x0    @ 08113744 211c
    bl __fpcmp_parts_d                       @ 08113746 fff721ff
LAB_0811374a:
    add sp,#0x38                             @ 0811374a 0eb0
    pop {r4,pc}                              @ 0811374c 10bd
    .zero  0x2

@ Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return -1 for NaN or the ordering code from __fpcmp_parts_d. A positive result satisfies the greater-than test.
compare_double_gt:
    push {r4,lr}                             @ 08113750 10b5
    sub sp,#0x38                             @ 08113752 8eb0
    str r0,[sp,#0x28]                        @ 08113754 0a90
    str r1,[sp,#0x2c]                        @ 08113756 0b91
    str r2,[sp,#0x30]                        @ 08113758 0c92
    str r3,[sp,#0x34]                        @ 0811375a 0d93
    add r0,sp,#0x28                          @ 0811375c 0aa8
    .hword 0x4669    @ 0811375e 6946
    bl __unpack_d                            @ 08113760 fff726fb
    add r0,sp,#0x30                          @ 08113764 0ca8
    add r4,sp,#0x14                          @ 08113766 05ac
    adds r1,r4,#0x0    @ 08113768 211c
    bl __unpack_d                            @ 0811376a fff721fb
    movs r1,#0x0    @ 0811376e 0021
    ldr r0,[sp,#0x0]                         @ 08113770 0098
    cmp r0,#0x1                              @ 08113772 0128
    bhi LAB_08113778                         @ 08113774 00d8
    movs r1,#0x1    @ 08113776 0121
LAB_08113778:
    cmp r1,#0x0                              @ 08113778 0029
    bne LAB_0811378a                         @ 0811377a 06d1
    movs r1,#0x0    @ 0811377c 0021
    ldr r0,[sp,#0x14]                        @ 0811377e 0598
    cmp r0,#0x1                              @ 08113780 0128
    bhi LAB_08113786                         @ 08113782 00d8
    movs r1,#0x1    @ 08113784 0121
LAB_08113786:
    cmp r1,#0x0                              @ 08113786 0029
    beq LAB_08113790                         @ 08113788 02d0
LAB_0811378a:
    movs r0,#0x1    @ 0811378a 0120
    rsbs r0,r0,#0    @ 0811378c 4042
    b LAB_08113798                           @ 0811378e 03e0
LAB_08113790:
    .hword 0x4668    @ 08113790 6846
    adds r1,r4,#0x0    @ 08113792 211c
    bl __fpcmp_parts_d                       @ 08113794 fff7fafe
LAB_08113798:
    add sp,#0x38                             @ 08113798 0eb0
    pop {r4,pc}                              @ 0811379a 10bd

@ Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return -1 for NaN or the ordering code from __fpcmp_parts_d. A nonnegative result satisfies the greater-than-or-equal test.
compare_double_ge:
    push {r4,lr}                             @ 0811379c 10b5
    sub sp,#0x38                             @ 0811379e 8eb0
    str r0,[sp,#0x28]                        @ 081137a0 0a90
    str r1,[sp,#0x2c]                        @ 081137a2 0b91
    str r2,[sp,#0x30]                        @ 081137a4 0c92
    str r3,[sp,#0x34]                        @ 081137a6 0d93
    add r0,sp,#0x28                          @ 081137a8 0aa8
    .hword 0x4669    @ 081137aa 6946
    bl __unpack_d                            @ 081137ac fff700fb
    add r0,sp,#0x30                          @ 081137b0 0ca8
    add r4,sp,#0x14                          @ 081137b2 05ac
    adds r1,r4,#0x0    @ 081137b4 211c
    bl __unpack_d                            @ 081137b6 fff7fbfa
    movs r1,#0x0    @ 081137ba 0021
    ldr r0,[sp,#0x0]                         @ 081137bc 0098
    cmp r0,#0x1                              @ 081137be 0128
    bhi LAB_081137c4                         @ 081137c0 00d8
    movs r1,#0x1    @ 081137c2 0121
LAB_081137c4:
    cmp r1,#0x0                              @ 081137c4 0029
    bne LAB_081137d6                         @ 081137c6 06d1
    movs r1,#0x0    @ 081137c8 0021
    ldr r0,[sp,#0x14]                        @ 081137ca 0598
    cmp r0,#0x1                              @ 081137cc 0128
    bhi LAB_081137d2                         @ 081137ce 00d8
    movs r1,#0x1    @ 081137d0 0121
LAB_081137d2:
    cmp r1,#0x0                              @ 081137d2 0029
    beq LAB_081137dc                         @ 081137d4 02d0
LAB_081137d6:
    movs r0,#0x1    @ 081137d6 0120
    rsbs r0,r0,#0    @ 081137d8 4042
    b LAB_081137e4                           @ 081137da 03e0
LAB_081137dc:
    .hword 0x4668    @ 081137dc 6846
    adds r1,r4,#0x0    @ 081137de 211c
    bl __fpcmp_parts_d                       @ 081137e0 fff7d4fe
LAB_081137e4:
    add sp,#0x38                             @ 081137e4 0eb0
    pop {r4,pc}                              @ 081137e6 10bd

@ Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A negative result satisfies the less-than test.
compare_double_lt:
    push {r4,lr}                             @ 081137e8 10b5
    sub sp,#0x38                             @ 081137ea 8eb0
    str r0,[sp,#0x28]                        @ 081137ec 0a90
    str r1,[sp,#0x2c]                        @ 081137ee 0b91
    str r2,[sp,#0x30]                        @ 081137f0 0c92
    str r3,[sp,#0x34]                        @ 081137f2 0d93
    add r0,sp,#0x28                          @ 081137f4 0aa8
    .hword 0x4669    @ 081137f6 6946
    bl __unpack_d                            @ 081137f8 fff7dafa
    add r0,sp,#0x30                          @ 081137fc 0ca8
    add r4,sp,#0x14                          @ 081137fe 05ac
    adds r1,r4,#0x0    @ 08113800 211c
    bl __unpack_d                            @ 08113802 fff7d5fa
    movs r1,#0x0    @ 08113806 0021
    ldr r0,[sp,#0x0]                         @ 08113808 0098
    cmp r0,#0x1                              @ 0811380a 0128
    bhi LAB_08113810                         @ 0811380c 00d8
    movs r1,#0x1    @ 0811380e 0121
LAB_08113810:
    cmp r1,#0x0                              @ 08113810 0029
    bne LAB_08113822                         @ 08113812 06d1
    movs r1,#0x0    @ 08113814 0021
    ldr r0,[sp,#0x14]                        @ 08113816 0598
    cmp r0,#0x1                              @ 08113818 0128
    bhi LAB_0811381e                         @ 0811381a 00d8
    movs r1,#0x1    @ 0811381c 0121
LAB_0811381e:
    cmp r1,#0x0                              @ 0811381e 0029
    beq LAB_08113826                         @ 08113820 01d0
LAB_08113822:
    movs r0,#0x1    @ 08113822 0120
    b LAB_0811382e                           @ 08113824 03e0
LAB_08113826:
    .hword 0x4668    @ 08113826 6846
    adds r1,r4,#0x0    @ 08113828 211c
    bl __fpcmp_parts_d                       @ 0811382a fff7affe
LAB_0811382e:
    add sp,#0x38                             @ 0811382e 0eb0
    pop {r4,pc}                              @ 08113830 10bd
    .zero  0x2

@ Unpack the binary64 operands from high/low word pairs in r0/r1 and r2/r3. Return +1 for NaN or the ordering code from __fpcmp_parts_d. A nonpositive result satisfies the less-than-or-equal test.
compare_double_le:
    push {r4,lr}                             @ 08113834 10b5
    sub sp,#0x38                             @ 08113836 8eb0
    str r0,[sp,#0x28]                        @ 08113838 0a90
    str r1,[sp,#0x2c]                        @ 0811383a 0b91
    str r2,[sp,#0x30]                        @ 0811383c 0c92
    str r3,[sp,#0x34]                        @ 0811383e 0d93
    add r0,sp,#0x28                          @ 08113840 0aa8
    .hword 0x4669    @ 08113842 6946
    bl __unpack_d                            @ 08113844 fff7b4fa
    add r0,sp,#0x30                          @ 08113848 0ca8
    add r4,sp,#0x14                          @ 0811384a 05ac
    adds r1,r4,#0x0    @ 0811384c 211c
    bl __unpack_d                            @ 0811384e fff7affa
    movs r1,#0x0    @ 08113852 0021
    ldr r0,[sp,#0x0]                         @ 08113854 0098
    cmp r0,#0x1                              @ 08113856 0128
    bhi LAB_0811385c                         @ 08113858 00d8
    movs r1,#0x1    @ 0811385a 0121
LAB_0811385c:
    cmp r1,#0x0                              @ 0811385c 0029
    bne LAB_0811386e                         @ 0811385e 06d1
    movs r1,#0x0    @ 08113860 0021
    ldr r0,[sp,#0x14]                        @ 08113862 0598
    cmp r0,#0x1                              @ 08113864 0128
    bhi LAB_0811386a                         @ 08113866 00d8
    movs r1,#0x1    @ 08113868 0121
LAB_0811386a:
    cmp r1,#0x0                              @ 0811386a 0029
    beq LAB_08113872                         @ 0811386c 01d0
LAB_0811386e:
    movs r0,#0x1    @ 0811386e 0120
    b LAB_0811387a                           @ 08113870 03e0
LAB_08113872:
    .hword 0x4668    @ 08113872 6846
    adds r1,r4,#0x0    @ 08113874 211c
    bl __fpcmp_parts_d                       @ 08113876 fff789fe
LAB_0811387a:
    add sp,#0x38                             @ 0811387a 0eb0
    pop {r4,pc}                              @ 0811387c 10bd
    .zero  0x2

@ Convert the signed 32-bit input in r0 to binary64, returning the high word in r0 and low word in r1.
@ Return the exact word pair for the signed minimum directly. For other inputs, mark zero or normalize the absolute magnitude from exponent 60 and pass the parts record to __pack_d.
__floatsidf:
    push {r4,r5,lr}                          @ 08113880 30b5
    sub sp,#0x14                             @ 08113882 85b0
    adds r2,r0,#0x0    @ 08113884 021c
    movs r0,#0x3    @ 08113886 0320
    str r0,[sp,#0x0]                         @ 08113888 0090
    lsrs r1,r2,#0x1f    @ 0811388a d10f
    str r1,[sp,#0x4]                         @ 0811388c 0191
    cmp r2,#0x0                              @ 0811388e 002a
    bne LAB_08113898                         @ 08113890 02d1
    movs r0,#0x2    @ 08113892 0220
    str r0,[sp,#0x0]                         @ 08113894 0090
    b LAB_081138ee                           @ 08113896 2ae0
LAB_08113898:
    movs r0,#0x3c    @ 08113898 3c20
    str r0,[sp,#0x8]                         @ 0811389a 0290
    cmp r1,#0x0                              @ 0811389c 0029
    beq LAB_081138be                         @ 0811389e 0ed0
    movs r0,#0x80    @ 081138a0 8020
    lsls r0,r0,#0x18    @ 081138a2 0006
    cmp r2,r0                                @ 081138a4 8242
    bne LAB_081138b8                         @ 081138a6 07d1
    ldr r1, lit_binary64_zero_word_38b4      @ 081138a8 0249
    ldr r0, lit_binary64_int32_min_high_word_38b0 @ 081138aa 0148
    b LAB_081138f4                           @ 081138ac 22e0
    .zero  0x2
lit_binary64_int32_min_high_word_38b0:
    .word  BINARY64_INT32_MIN_HIGH_WORD   @ 081138b0 0000e0c1  Return the binary64 high word for the exact signed 32-bit minimum.
lit_binary64_zero_word_38b4:
    .word  BINARY64_ZERO_WORD             @ 081138b4 00000000  Return the zero low word for the exact signed 32-bit minimum.
LAB_081138b8:
    rsbs r0,r2,#0    @ 081138b8 5042
    asrs r1,r0,#0x1f    @ 081138ba c117
    b LAB_081138c2                           @ 081138bc 01e0
LAB_081138be:
    adds r0,r2,#0x0    @ 081138be 101c
    asrs r1,r2,#0x1f    @ 081138c0 d117
LAB_081138c2:
    str r0,[sp,#0xc]                         @ 081138c2 0390
    str r1,[sp,#0x10]                        @ 081138c4 0491
    ldr r0,[sp,#0x10]                        @ 081138c6 0498
    ldr r1, lit_binary64_internal_high_unnormalized_limit_38f8 @ 081138c8 0b49
    cmp r0,r1                                @ 081138ca 8842
    bhi LAB_081138ee                         @ 081138cc 0fd8
    adds r5,r1,#0x0    @ 081138ce 0d1c
    ldr r4,[sp,#0x8]                         @ 081138d0 029c
LAB_081138d2:
    ldr r0,[sp,#0xc]                         @ 081138d2 0398
    ldr r1,[sp,#0x10]                        @ 081138d4 0499
    lsrs r3,r0,#0x1f    @ 081138d6 c30f
    lsls r2,r1,#0x1    @ 081138d8 4a00
    adds r1,r3,#0x0    @ 081138da 191c
    orrs r1,r2    @ 081138dc 1143
    lsls r0,r0,#0x1    @ 081138de 4000
    str r0,[sp,#0xc]                         @ 081138e0 0390
    str r1,[sp,#0x10]                        @ 081138e2 0491
    subs r4,#0x1    @ 081138e4 013c
    ldr r0,[sp,#0x10]                        @ 081138e6 0498
    cmp r0,r5                                @ 081138e8 a842
    bls LAB_081138d2                         @ 081138ea f2d9
    str r4,[sp,#0x8]                         @ 081138ec 0294
LAB_081138ee:
    .hword 0x4668    @ 081138ee 6846
    bl __pack_d                              @ 081138f0 fff7baf9
LAB_081138f4:
    add sp,#0x14                             @ 081138f4 05b0
    pop {r4,r5,pc}                           @ 081138f6 30bd
lit_binary64_internal_high_unnormalized_limit_38f8:
    .word  BINARY64_INTERNAL_HIGH_UNNORMALIZED_LIMIT @ 081138f8 ffffff0f  Shift the integer magnitude left until its high word exceeds this limit.

@ Convert the binary64 high/low word pair in r0/r1 to a signed 32-bit integer in r0, truncating finite in-range values toward zero.
@ Return zero for NaN, zero, or a finite exponent below zero. For infinity or an exponent above 30, select the corresponding signed 32-bit bound. Otherwise right-shift the internal significand by 60 minus the unbiased exponent and apply the input sign.
__fixdfsi:
    push {lr}                                @ 081138fc 00b5
    sub sp,#0x1c                             @ 081138fe 87b0
    str r0,[sp,#0x14]                        @ 08113900 0590
    str r1,[sp,#0x18]                        @ 08113902 0691
    add r0,sp,#0x14                          @ 08113904 05a8
    .hword 0x4669    @ 08113906 6946
    bl __unpack_d                            @ 08113908 fff752fa
    movs r1,#0x0    @ 0811390c 0021
    ldr r0,[sp,#0x0]                         @ 0811390e 0098
    cmp r0,#0x2                              @ 08113910 0228
    bne LAB_08113916                         @ 08113912 00d1
    movs r1,#0x1    @ 08113914 0121
LAB_08113916:
    cmp r1,#0x0                              @ 08113916 0029
    bne LAB_0811394a                         @ 08113918 17d1
    movs r1,#0x0    @ 0811391a 0021
    cmp r0,#0x1                              @ 0811391c 0128
    bhi LAB_08113922                         @ 0811391e 00d8
    movs r1,#0x1    @ 08113920 0121
LAB_08113922:
    cmp r1,#0x0                              @ 08113922 0029
    bne LAB_0811394a                         @ 08113924 11d1
    movs r1,#0x0    @ 08113926 0021
    cmp r0,#0x4                              @ 08113928 0428
    bne LAB_0811392e                         @ 0811392a 00d1
    movs r1,#0x1    @ 0811392c 0121
LAB_0811392e:
    cmp r1,#0x0                              @ 0811392e 0029
    beq LAB_08113944                         @ 08113930 08d0
LAB_08113932:
    ldr r0,[sp,#0x4]                         @ 08113932 0198
    ldr r1, lit_newlib_signed_long_max_3940  @ 08113934 0249
    cmp r0,#0x0                              @ 08113936 0028
    beq LAB_08113968                         @ 08113938 16d0
    adds r1,#0x1    @ 0811393a 0131
    b LAB_08113968                           @ 0811393c 14e0
    .zero  0x2
lit_newlib_signed_long_max_3940:
    .word  NEWLIB_SIGNED_LONG_MAX         @ 08113940 ffffff7f  Return this positive signed 32-bit bound directly, or add one for the negative bound.
LAB_08113944:
    ldr r0,[sp,#0x8]                         @ 08113944 0298
    cmp r0,#0x0                              @ 08113946 0028
    bge LAB_0811394e                         @ 08113948 01da
LAB_0811394a:
    movs r0,#0x0    @ 0811394a 0020
    b LAB_0811396a                           @ 0811394c 0de0
LAB_0811394e:
    cmp r0,#0x1e                             @ 0811394e 1e28
    bgt LAB_08113932                         @ 08113950 efdc
    movs r2,#0x3c    @ 08113952 3c22
    subs r2,r2,r0    @ 08113954 121a
    ldr r0,[sp,#0xc]                         @ 08113956 0398
    ldr r1,[sp,#0x10]                        @ 08113958 0499
    bl __lshrdi3                             @ 0811395a 00f0f9fc
    adds r1,r0,#0x0    @ 0811395e 011c
    ldr r0,[sp,#0x4]                         @ 08113960 0198
    cmp r0,#0x0                              @ 08113962 0028
    beq LAB_08113968                         @ 08113964 00d0
    rsbs r1,r1,#0    @ 08113966 4942
LAB_08113968:
    adds r0,r1,#0x0    @ 08113968 081c
LAB_0811396a:
    add sp,#0x1c                             @ 0811396a 07b0
    pop {pc}                                 @ 0811396c 00bd
    .zero  0x2

@ Unpack the binary64 high/low word pair in r0/r1, toggle the parts sign, and repack with __pack_d. Return high and low words in r0 and r1.
__negdf2:
    push {lr}                                @ 08113970 00b5
    sub sp,#0x1c                             @ 08113972 87b0
    str r0,[sp,#0x14]                        @ 08113974 0590
    str r1,[sp,#0x18]                        @ 08113976 0691
    add r0,sp,#0x14                          @ 08113978 05a8
    .hword 0x4669    @ 0811397a 6946
    bl __unpack_d                            @ 0811397c fff718fa
    movs r1,#0x0    @ 08113980 0021
    ldr r0,[sp,#0x4]                         @ 08113982 0198
    cmp r0,#0x0                              @ 08113984 0028
    bne LAB_0811398a                         @ 08113986 00d1
    movs r1,#0x1    @ 08113988 0121
LAB_0811398a:
    str r1,[sp,#0x4]                         @ 0811398a 0191
    .hword 0x4668    @ 0811398c 6846
    bl __pack_d                              @ 0811398e fff76bf9
    add sp,#0x1c                             @ 08113992 07b0
    pop {pc}                                 @ 08113994 00bd
    .zero  0x2

@ Build a binary64 parts record from kind in r0, sign in r1, exponent in r2, low significand word in r3, and high significand word on the incoming stack. Pack the record with __pack_d and return the high/low word pair in r0/r1.
__make_dp:
    sub sp,#0x4                              @ 08113998 81b0
    push {r4,lr}                             @ 0811399a 10b5
    sub sp,#0x14                             @ 0811399c 85b0
    str r3,[sp,#0x1c]                        @ 0811399e 0793
    ldr r3,[sp,#0x1c]                        @ 081139a0 079b
    ldr r4,[sp,#0x20]                        @ 081139a2 089c
    str r0,[sp,#0x0]                         @ 081139a4 0090
    str r1,[sp,#0x4]                         @ 081139a6 0191
    str r2,[sp,#0x8]                         @ 081139a8 0292
    str r3,[sp,#0xc]                         @ 081139aa 0393
    str r4,[sp,#0x10]                        @ 081139ac 0494
    .hword 0x4668    @ 081139ae 6846
    bl __pack_d                              @ 081139b0 fff75af9
    add sp,#0x14                             @ 081139b4 05b0
    pop {r4}                                 @ 081139b6 10bc
    pop {r3}                                 @ 081139b8 08bc
    add sp,#0x4                              @ 081139ba 01b0
    bx r3                                    @ 081139bc 1847
    .zero  0x2

@ Narrow the binary64 high/low word pair in r0/r1 to a packed binary32 value in r0.
@ Unpack the input and form the binary32 significand by shifting the internal double significand right by 30. Fold the discarded low bits into a sticky bit and pass kind, sign, exponent, and significand to __make_fp.
__truncdfsf2:
    push {r4,r5,lr}                          @ 081139c0 30b5
    sub sp,#0x1c                             @ 081139c2 87b0
    str r0,[sp,#0x14]                        @ 081139c4 0590
    str r1,[sp,#0x18]                        @ 081139c6 0691
    add r0,sp,#0x14                          @ 081139c8 05a8
    .hword 0x4669    @ 081139ca 6946
    bl __unpack_d                            @ 081139cc fff7f0f9
    ldr r2,[sp,#0xc]                         @ 081139d0 039a
    ldr r3,[sp,#0x10]                        @ 081139d2 049b
    lsls r5,r3,#0x2    @ 081139d4 9d00
    lsrs r4,r2,#0x1e    @ 081139d6 940f
    adds r0,r5,#0x0    @ 081139d8 281c
    orrs r0,r4    @ 081139da 2043
    adds r5,r0,#0x0    @ 081139dc 051c
    ldr r4, lit_binary64_to_binary32_discarded_low_bits_mask_3a00 @ 081139de 084c
    adds r0,r2,#0x0    @ 081139e0 101c
    ands r0,r4    @ 081139e2 2040
    movs r1,#0x0    @ 081139e4 0021
    orrs r0,r1    @ 081139e6 0843
    cmp r0,#0x0                              @ 081139e8 0028
    beq LAB_081139f0                         @ 081139ea 01d0
    movs r0,#0x1    @ 081139ec 0120
    orrs r5,r0    @ 081139ee 0543
LAB_081139f0:
    ldr r0,[sp,#0x0]                         @ 081139f0 0098
    ldr r1,[sp,#0x4]                         @ 081139f2 0199
    ldr r2,[sp,#0x8]                         @ 081139f4 029a
    adds r3,r5,#0x0    @ 081139f6 2b1c
    bl __make_fp                             @ 081139f8 00f088fc
    add sp,#0x1c                             @ 081139fc 07b0
    pop {r4,r5,pc}                           @ 081139fe 30bd
lit_binary64_to_binary32_discarded_low_bits_mask_3a00:
    .word  BINARY64_TO_BINARY32_DISCARDED_LOW_BITS_MASK @ 08113a00 ffffff3f  Check the 30 discarded low bits for a sticky bit before packing binary32.

@ Pack the binary32 parts record at r0 into a word in r0. The parts fields are kind at +0, sign at +4, exponent at +8, and significand at +0xc.
@ Handle NaN, infinity, and signed zero. For finite values, branch on the exponent to pack a subnormal, zero, a normal value, or infinity. On the normal path, round the seven guard bits with a tie-to-even test. Pack fraction, exponent, and sign into their binary32 fields.
__pack_f:
    push {r4,r5,r6,lr}                       @ 08113a04 70b5
    ldr r2,[r0,#0xc]                         @ 08113a06 c268
    ldr r6,[r0,#0x4]                         @ 08113a08 4668
    movs r5,#0x0    @ 08113a0a 0025
    movs r1,#0x0    @ 08113a0c 0021
    ldr r3,[r0,#0x0]                         @ 08113a0e 0368
    cmp r3,#0x1                              @ 08113a10 012b
    bhi LAB_08113a16                         @ 08113a12 00d8
    movs r1,#0x1    @ 08113a14 0121
LAB_08113a16:
    cmp r1,#0x0                              @ 08113a16 0029
    beq LAB_08113a24                         @ 08113a18 04d0
    movs r5,#0xff    @ 08113a1a ff25
    movs r0,#0x80    @ 08113a1c 8020
    lsls r0,r0,#0xd    @ 08113a1e 4003
    orrs r2,r0    @ 08113a20 0243
    b LAB_08113a8a                           @ 08113a22 32e0
LAB_08113a24:
    movs r1,#0x0    @ 08113a24 0021
    cmp r3,#0x4                              @ 08113a26 042b
    bne LAB_08113a2c                         @ 08113a28 00d1
    movs r1,#0x1    @ 08113a2a 0121
LAB_08113a2c:
    cmp r1,#0x0                              @ 08113a2c 0029
    bne LAB_08113a60                         @ 08113a2e 17d1
    movs r1,#0x0    @ 08113a30 0021
    cmp r3,#0x2                              @ 08113a32 022b
    bne LAB_08113a38                         @ 08113a34 00d1
    movs r1,#0x1    @ 08113a36 0121
LAB_08113a38:
    cmp r1,#0x0                              @ 08113a38 0029
    beq LAB_08113a40                         @ 08113a3a 01d0
    movs r2,#0x0    @ 08113a3c 0022
    b LAB_08113a8a                           @ 08113a3e 24e0
LAB_08113a40:
    cmp r2,#0x0                              @ 08113a40 002a
    beq LAB_08113a8a                         @ 08113a42 22d0
    ldr r0,[r0,#0x8]                         @ 08113a44 8068
    movs r3,#0x7e    @ 08113a46 7e23
    rsbs r3,r3,#0    @ 08113a48 5b42
    cmp r0,r3                                @ 08113a4a 9842
    bge LAB_08113a5c                         @ 08113a4c 06da
    subs r0,r3,r0    @ 08113a4e 181a
    cmp r0,#0x19                             @ 08113a50 1928
    ble LAB_08113a58                         @ 08113a52 01dd
    movs r2,#0x0    @ 08113a54 0022
    b LAB_08113a88                           @ 08113a56 17e0
LAB_08113a58:
    lsrs r2,r0    @ 08113a58 c240
    b LAB_08113a88                           @ 08113a5a 15e0
LAB_08113a5c:
    cmp r0,#0x7f                             @ 08113a5c 7f28
    ble LAB_08113a66                         @ 08113a5e 02dd
LAB_08113a60:
    movs r5,#0xff    @ 08113a60 ff25
    movs r2,#0x0    @ 08113a62 0022
    b LAB_08113a8a                           @ 08113a64 11e0
LAB_08113a66:
    adds r5,r0,#0x0    @ 08113a66 051c
    adds r5,#0x7f    @ 08113a68 7f35
    movs r0,#0x7f    @ 08113a6a 7f20
    ands r0,r2    @ 08113a6c 1040
    cmp r0,#0x40                             @ 08113a6e 4028
    bne LAB_08113a7e                         @ 08113a70 05d1
    movs r0,#0x80    @ 08113a72 8020
    ands r0,r2    @ 08113a74 1040
    cmp r0,#0x0                              @ 08113a76 0028
    beq LAB_08113a80                         @ 08113a78 02d0
    adds r2,#0x40    @ 08113a7a 4032
    b LAB_08113a80                           @ 08113a7c 00e0
LAB_08113a7e:
    adds r2,#0x3f    @ 08113a7e 3f32
LAB_08113a80:
    cmp r2,#0x0                              @ 08113a80 002a
    bge LAB_08113a88                         @ 08113a82 01da
    lsrs r2,r2,#0x1    @ 08113a84 5208
    adds r5,#0x1    @ 08113a86 0135
LAB_08113a88:
    lsrs r2,r2,#0x7    @ 08113a88 d209
LAB_08113a8a:
    ldr r0, lit_binary32_fraction_mask_3aac  @ 08113a8a 0848
    ands r2,r0    @ 08113a8c 0240
    ldr r0, lit_binary32_sign_exponent_mask_3ab0 @ 08113a8e 0848
    ands r4,r0    @ 08113a90 0440
    orrs r4,r2    @ 08113a92 1443
    movs r0,#0xff    @ 08113a94 ff20
    ands r5,r0    @ 08113a96 0540
    lsls r1,r5,#0x17    @ 08113a98 e905
    ldr r0, lit_binary32_sign_fraction_mask_3ab4 @ 08113a9a 0648
    ands r4,r0    @ 08113a9c 0440
    orrs r4,r1    @ 08113a9e 0c43
    lsls r1,r6,#0x1f    @ 08113aa0 f107
    ldr r0, lit_binary32_magnitude_mask_3ab8 @ 08113aa2 0548
    ands r4,r0    @ 08113aa4 0440
    orrs r4,r1    @ 08113aa6 0c43
    adds r0,r4,#0x0    @ 08113aa8 201c
    pop {r4,r5,r6,pc}                        @ 08113aaa 70bd
lit_binary32_fraction_mask_3aac:
    .word  BINARY32_FRACTION_MASK         @ 08113aac ffff7f00  Keep bits 0 through 22 of the packed fraction.
lit_binary32_sign_exponent_mask_3ab0:
    .word  BINARY32_SIGN_EXPONENT_MASK    @ 08113ab0 000080ff  Clear the destination fraction field before inserting the fraction.
lit_binary32_sign_fraction_mask_3ab4:
    .word  BINARY32_SIGN_FRACTION_MASK    @ 08113ab4 ffff7f80  Clear the destination exponent field before inserting the encoded exponent.
lit_binary32_magnitude_mask_3ab8:
    .word  BINARY32_MAGNITUDE_MASK        @ 08113ab8 ffffff7f  Clear the destination sign bit before inserting the parts sign.

@ Read the binary32 word at r0 and unpack it into the parts record at r1. The fields are kind, sign, exponent, and significand at +0, +4, +8, and +0xc.
@ Classify zeros, infinities, and NaNs. Preserve the NaN payload, left-normalize subnormals, and add the implicit leading bit to the normal significand after its seven-bit shift.
__unpack_f:
    push {r4,lr}                             @ 08113abc 10b5
    adds r3,r1,#0x0    @ 08113abe 0b1c
    ldr r0,[r0,#0x0]                         @ 08113ac0 0068
    lsls r1,r0,#0x9    @ 08113ac2 4102
    lsrs r2,r1,#0x9    @ 08113ac4 4a0a
    lsls r1,r0,#0x1    @ 08113ac6 4100
    lsrs r1,r1,#0x18    @ 08113ac8 090e
    lsrs r0,r0,#0x1f    @ 08113aca c00f
    str r0,[r3,#0x4]                         @ 08113acc 5860
    cmp r1,#0x0                              @ 08113ace 0029
    bne LAB_08113b00                         @ 08113ad0 16d1
    cmp r2,#0x0                              @ 08113ad2 002a
    bne LAB_08113adc                         @ 08113ad4 02d1
    movs r0,#0x2    @ 08113ad6 0220
    str r0,[r3,#0x0]                         @ 08113ad8 1860
    b LAB_08113b34                           @ 08113ada 2be0
LAB_08113adc:
    adds r4,r1,#0x0    @ 08113adc 0c1c
    subs r4,#0x7e    @ 08113ade 7e3c
    str r4,[r3,#0x8]                         @ 08113ae0 9c60
    lsls r2,r2,#0x7    @ 08113ae2 d201
    movs r0,#0x3    @ 08113ae4 0320
    str r0,[r3,#0x0]                         @ 08113ae6 1860
    ldr r1, lit_binary32_internal_unnormalized_limit_3afc @ 08113ae8 0449
    cmp r2,r1                                @ 08113aea 8a42
    bhi LAB_08113b1c                         @ 08113aec 16d8
    adds r0,r4,#0x0    @ 08113aee 201c
LAB_08113af0:
    lsls r2,r2,#0x1    @ 08113af0 5200
    subs r0,#0x1    @ 08113af2 0138
    cmp r2,r1                                @ 08113af4 8a42
    bls LAB_08113af0                         @ 08113af6 fbd9
    str r0,[r3,#0x8]                         @ 08113af8 9860
    b LAB_08113b1c                           @ 08113afa 0fe0
lit_binary32_internal_unnormalized_limit_3afc:
    .word  BINARY32_INTERNAL_UNNORMALIZED_LIMIT @ 08113afc ffffff3f  Left-shift the internal subnormal significand while it is at or below this limit.
LAB_08113b00:
    cmp r1,#0xff                             @ 08113b00 ff29
    bne LAB_08113b20                         @ 08113b02 0dd1
    cmp r2,#0x0                              @ 08113b04 002a
    bne LAB_08113b0e                         @ 08113b06 02d1
    movs r0,#0x4    @ 08113b08 0420
    str r0,[r3,#0x0]                         @ 08113b0a 1860
    b LAB_08113b34                           @ 08113b0c 12e0
LAB_08113b0e:
    movs r0,#0x80    @ 08113b0e 8020
    lsls r0,r0,#0xd    @ 08113b10 4003
    ands r0,r2    @ 08113b12 1040
    cmp r0,#0x0                              @ 08113b14 0028
    beq LAB_08113b1a                         @ 08113b16 00d0
    movs r0,#0x1    @ 08113b18 0120
LAB_08113b1a:
    str r0,[r3,#0x0]                         @ 08113b1a 1860
LAB_08113b1c:
    str r2,[r3,#0xc]                         @ 08113b1c da60
    b LAB_08113b34                           @ 08113b1e 09e0
LAB_08113b20:
    adds r0,r1,#0x0    @ 08113b20 081c
    subs r0,#0x7f    @ 08113b22 7f38
    str r0,[r3,#0x8]                         @ 08113b24 9860
    movs r0,#0x3    @ 08113b26 0320
    str r0,[r3,#0x0]                         @ 08113b28 1860
    lsls r0,r2,#0x7    @ 08113b2a d001
    movs r1,#0x80    @ 08113b2c 8021
    lsls r1,r1,#0x17    @ 08113b2e c905
    orrs r0,r1    @ 08113b30 0843
    str r0,[r3,#0xc]                         @ 08113b32 d860
LAB_08113b34:
    pop {r4,pc}                              @ 08113b34 10bd
    .zero  0x2

@ Combine binary32 parts records at r0 and r1 using result storage at r2. Return the selected parts-record pointer.
@ Handle NaNs, infinities, and signed zeros before finite arithmetic. Align significands with sticky bits for exponent gaps up to 31. Add equal-sign significands or subtract opposite-sign ones, then normalize as needed.
exec_addsubsf3_core:
    push {r4,r5,r6,r7,lr}                    @ 08113b38 f0b5
    .hword 0x4647    @ 08113b3a 4746
    push {r7}                                @ 08113b3c 80b4
    adds r6,r0,#0x0    @ 08113b3e 061c
    adds r7,r1,#0x0    @ 08113b40 0f1c
    adds r5,r2,#0x0    @ 08113b42 151c
    movs r0,#0x0    @ 08113b44 0020
    ldr r2,[r6,#0x0]                         @ 08113b46 3268
    cmp r2,#0x1                              @ 08113b48 012a
    bhi LAB_08113b4e                         @ 08113b4a 00d8
    movs r0,#0x1    @ 08113b4c 0120
LAB_08113b4e:
    cmp r0,#0x0                              @ 08113b4e 0028
    beq LAB_08113b56                         @ 08113b50 01d0
LAB_08113b52:
    adds r0,r6,#0x0    @ 08113b52 301c
    b LAB_08113cac                           @ 08113b54 aae0
LAB_08113b56:
    movs r1,#0x0    @ 08113b56 0021
    ldr r0,[r7,#0x0]                         @ 08113b58 3868
    cmp r0,#0x1                              @ 08113b5a 0128
    bhi LAB_08113b60                         @ 08113b5c 00d8
    movs r1,#0x1    @ 08113b5e 0121
LAB_08113b60:
    cmp r1,#0x0                              @ 08113b60 0029
    bne LAB_08113bd4                         @ 08113b62 37d1
    movs r1,#0x0    @ 08113b64 0021
    cmp r2,#0x4                              @ 08113b66 042a
    bne LAB_08113b6c                         @ 08113b68 00d1
    movs r1,#0x1    @ 08113b6a 0121
LAB_08113b6c:
    cmp r1,#0x0                              @ 08113b6c 0029
    beq LAB_08113b8c                         @ 08113b6e 0dd0
    movs r1,#0x0    @ 08113b70 0021
    cmp r0,#0x4                              @ 08113b72 0428
    bne LAB_08113b78                         @ 08113b74 00d1
    movs r1,#0x1    @ 08113b76 0121
LAB_08113b78:
    cmp r1,#0x0                              @ 08113b78 0029
    beq LAB_08113b52                         @ 08113b7a ead0
    ldr r1,[r6,#0x4]                         @ 08113b7c 7168
    ldr r0,[r7,#0x4]                         @ 08113b7e 7868
    cmp r1,r0                                @ 08113b80 8142
    beq LAB_08113b52                         @ 08113b82 e6d0
    ldr r0, lit_libgcc_invalid_float_parts_3b88 @ 08113b84 0048
    b LAB_08113cac                           @ 08113b86 91e0
lit_libgcc_invalid_float_parts_3b88:
    .word  gLibgccInvalidFloatParts       @ 08113b88 40580003  Use the shared binary32 result-parts record for opposite-signed infinities.
LAB_08113b8c:
    movs r1,#0x0    @ 08113b8c 0021
    cmp r0,#0x4                              @ 08113b8e 0428
    bne LAB_08113b94                         @ 08113b90 00d1
    movs r1,#0x1    @ 08113b92 0121
LAB_08113b94:
    cmp r1,#0x0                              @ 08113b94 0029
    bne LAB_08113bd4                         @ 08113b96 1dd1
    movs r1,#0x0    @ 08113b98 0021
    cmp r0,#0x2                              @ 08113b9a 0228
    bne LAB_08113ba0                         @ 08113b9c 00d1
    movs r1,#0x1    @ 08113b9e 0121
LAB_08113ba0:
    cmp r1,#0x0                              @ 08113ba0 0029
    beq LAB_08113bc6                         @ 08113ba2 10d0
    movs r0,#0x0    @ 08113ba4 0020
    cmp r2,#0x2                              @ 08113ba6 022a
    bne LAB_08113bac                         @ 08113ba8 00d1
    movs r0,#0x1    @ 08113baa 0120
LAB_08113bac:
    cmp r0,#0x0                              @ 08113bac 0028
    beq LAB_08113b52                         @ 08113bae d0d0
    adds r1,r5,#0x0    @ 08113bb0 291c
    adds r0,r6,#0x0    @ 08113bb2 301c
    ldmia r0!,{r2,r3,r4}                     @ 08113bb4 1cc8
    stmia r1!,{r2,r3,r4}                     @ 08113bb6 1cc1
    ldr r0,[r0,#0x0]                         @ 08113bb8 0068
    str r0,[r1,#0x0]                         @ 08113bba 0860
    ldr r0,[r6,#0x4]                         @ 08113bbc 7068
    ldr r1,[r7,#0x4]                         @ 08113bbe 7968
    ands r0,r1    @ 08113bc0 0840
    str r0,[r5,#0x4]                         @ 08113bc2 6860
    b LAB_08113caa                           @ 08113bc4 71e0
LAB_08113bc6:
    movs r1,#0x0    @ 08113bc6 0021
    ldr r0,[r6,#0x0]                         @ 08113bc8 3068
    cmp r0,#0x2                              @ 08113bca 0228
    bne LAB_08113bd0                         @ 08113bcc 00d1
    movs r1,#0x1    @ 08113bce 0121
LAB_08113bd0:
    cmp r1,#0x0                              @ 08113bd0 0029
    beq LAB_08113bd8                         @ 08113bd2 01d0
LAB_08113bd4:
    adds r0,r7,#0x0    @ 08113bd4 381c
    b LAB_08113cac                           @ 08113bd6 69e0
LAB_08113bd8:
    ldr r1,[r6,#0x8]                         @ 08113bd8 b168
    ldr r3,[r7,#0x8]                         @ 08113bda bb68
    ldr r2,[r6,#0xc]                         @ 08113bdc f268
    ldr r4,[r7,#0xc]                         @ 08113bde fc68
    subs r0,r1,r3    @ 08113be0 c81a
    cmp r0,#0x0                              @ 08113be2 0028
    bge LAB_08113be8                         @ 08113be4 00da
    rsbs r0,r0,#0    @ 08113be6 4042
LAB_08113be8:
    cmp r0,#0x1f                             @ 08113be8 1f28
    bgt LAB_08113c2c                         @ 08113bea 1fdc
    ldr r6,[r6,#0x4]                         @ 08113bec 7668
    ldr r7,[r7,#0x4]                         @ 08113bee 7f68
    .hword 0x46b8    @ 08113bf0 b846
    cmp r1,r3                                @ 08113bf2 9942
    ble LAB_08113c0e                         @ 08113bf4 0bdd
    movs r7,#0x1    @ 08113bf6 0127
    .hword 0x46bc    @ 08113bf8 bc46
    subs r3,r1,r3    @ 08113bfa cb1a
LAB_08113bfc:
    subs r3,#0x1    @ 08113bfc 013b
    adds r0,r4,#0x0    @ 08113bfe 201c
    .hword 0x4667    @ 08113c00 6746
    ands r0,r7    @ 08113c02 3840
    lsrs r4,r4,#0x1    @ 08113c04 6408
    orrs r4,r0    @ 08113c06 0443
    cmp r3,#0x0                              @ 08113c08 002b
    bne LAB_08113bfc                         @ 08113c0a f7d1
    adds r3,r1,#0x0    @ 08113c0c 0b1c
LAB_08113c0e:
    cmp r3,r1                                @ 08113c0e 8b42
    ble LAB_08113c3e                         @ 08113c10 15dd
    movs r0,#0x1    @ 08113c12 0120
    .hword 0x4684    @ 08113c14 8446
    subs r1,r3,r1    @ 08113c16 591a
LAB_08113c18:
    subs r1,#0x1    @ 08113c18 0139
    adds r0,r2,#0x0    @ 08113c1a 101c
    .hword 0x4667    @ 08113c1c 6746
    ands r0,r7    @ 08113c1e 3840
    lsrs r2,r2,#0x1    @ 08113c20 5208
    orrs r2,r0    @ 08113c22 0243
    cmp r1,#0x0                              @ 08113c24 0029
    bne LAB_08113c18                         @ 08113c26 f7d1
    adds r1,r3,#0x0    @ 08113c28 191c
    b LAB_08113c3e                           @ 08113c2a 08e0
LAB_08113c2c:
    cmp r1,r3                                @ 08113c2c 9942
    ble LAB_08113c34                         @ 08113c2e 01dd
    movs r4,#0x0    @ 08113c30 0024
    b LAB_08113c38                           @ 08113c32 01e0
LAB_08113c34:
    adds r1,r3,#0x0    @ 08113c34 191c
    movs r2,#0x0    @ 08113c36 0022
LAB_08113c38:
    ldr r6,[r6,#0x4]                         @ 08113c38 7668
    ldr r7,[r7,#0x4]                         @ 08113c3a 7f68
    .hword 0x46b8    @ 08113c3c b846
LAB_08113c3e:
    cmp r6,r8                                @ 08113c3e 4645
    beq LAB_08113c88                         @ 08113c40 22d0
    cmp r6,#0x0                              @ 08113c42 002e
    beq LAB_08113c4a                         @ 08113c44 01d0
    subs r3,r4,r2    @ 08113c46 a31a
    b LAB_08113c4c                           @ 08113c48 00e0
LAB_08113c4a:
    subs r3,r2,r4    @ 08113c4a 131b
LAB_08113c4c:
    cmp r3,#0x0                              @ 08113c4c 002b
    blt LAB_08113c5a                         @ 08113c4e 04db
    movs r0,#0x0    @ 08113c50 0020
    str r0,[r5,#0x4]                         @ 08113c52 6860
    str r1,[r5,#0x8]                         @ 08113c54 a960
    str r3,[r5,#0xc]                         @ 08113c56 eb60
    b LAB_08113c64                           @ 08113c58 04e0
LAB_08113c5a:
    movs r0,#0x1    @ 08113c5a 0120
    str r0,[r5,#0x4]                         @ 08113c5c 6860
    str r1,[r5,#0x8]                         @ 08113c5e a960
    rsbs r0,r3,#0    @ 08113c60 5842
    str r0,[r5,#0xc]                         @ 08113c62 e860
LAB_08113c64:
    ldr r1,[r5,#0xc]                         @ 08113c64 e968
    subs r0,r1,#0x1    @ 08113c66 481e
    ldr r2, lit_binary32_internal_difference_minus_one_limit_3c84 @ 08113c68 064a
    cmp r0,r2                                @ 08113c6a 9042
    bhi LAB_08113c90                         @ 08113c6c 10d8
LAB_08113c6e:
    lsls r0,r1,#0x1    @ 08113c6e 4800
    str r0,[r5,#0xc]                         @ 08113c70 e860
    ldr r1,[r5,#0x8]                         @ 08113c72 a968
    subs r1,#0x1    @ 08113c74 0139
    str r1,[r5,#0x8]                         @ 08113c76 a960
    adds r1,r0,#0x0    @ 08113c78 011c
    subs r0,r1,#0x1    @ 08113c7a 481e
    cmp r0,r2                                @ 08113c7c 9042
    bls LAB_08113c6e                         @ 08113c7e f6d9
    b LAB_08113c90                           @ 08113c80 06e0
    .zero  0x2
lit_binary32_internal_difference_minus_one_limit_3c84:
    .word  BINARY32_INTERNAL_DIFFERENCE_MINUS_ONE_LIMIT @ 08113c84 feffff3f  Compare the difference magnitude minus one before a left normalization shift.
LAB_08113c88:
    str r6,[r5,#0x4]                         @ 08113c88 6e60
    str r1,[r5,#0x8]                         @ 08113c8a a960
    adds r0,r2,r4    @ 08113c8c 1019
    str r0,[r5,#0xc]                         @ 08113c8e e860
LAB_08113c90:
    movs r0,#0x3    @ 08113c90 0320
    str r0,[r5,#0x0]                         @ 08113c92 2860
    ldr r1,[r5,#0xc]                         @ 08113c94 e968
    cmp r1,#0x0                              @ 08113c96 0029
    bge LAB_08113caa                         @ 08113c98 07da
    movs r0,#0x1    @ 08113c9a 0120
    ands r0,r1    @ 08113c9c 0840
    lsrs r1,r1,#0x1    @ 08113c9e 4908
    orrs r0,r1    @ 08113ca0 0843
    str r0,[r5,#0xc]                         @ 08113ca2 e860
    ldr r0,[r5,#0x8]                         @ 08113ca4 a868
    adds r0,#0x1    @ 08113ca6 0130
    str r0,[r5,#0x8]                         @ 08113ca8 a860
LAB_08113caa:
    adds r0,r5,#0x0    @ 08113caa 281c
LAB_08113cac:
    pop {r3}                                 @ 08113cac 08bc
    .hword 0x4698    @ 08113cae 9846
    pop {r4,r5,r6,r7,pc}                     @ 08113cb0 f0bd
    .zero  0x2

@ Add packed binary32 operands in r0 and r1. Unpack both, call exec_addsubsf3_core, and return the packed binary32 result from __pack_f in r0.
__addsf3:
    push {r4,lr}                             @ 08113cb4 10b5
    sub sp,#0x38                             @ 08113cb6 8eb0
    str r0,[sp,#0x30]                        @ 08113cb8 0c90
    str r1,[sp,#0x34]                        @ 08113cba 0d91
    add r0,sp,#0x30                          @ 08113cbc 0ca8
    .hword 0x4669    @ 08113cbe 6946
    bl __unpack_f                            @ 08113cc0 fff7fcfe
    add r0,sp,#0x34                          @ 08113cc4 0da8
    add r4,sp,#0x10                          @ 08113cc6 04ac
    adds r1,r4,#0x0    @ 08113cc8 211c
    bl __unpack_f                            @ 08113cca fff7f7fe
    add r2,sp,#0x20                          @ 08113cce 08aa
    .hword 0x4668    @ 08113cd0 6846
    adds r1,r4,#0x0    @ 08113cd2 211c
    bl exec_addsubsf3_core                   @ 08113cd4 fff730ff
    bl __pack_f                              @ 08113cd8 fff794fe
    add sp,#0x38                             @ 08113cdc 0eb0
    pop {r4,pc}                              @ 08113cde 10bd

@ Subtract packed binary32 r1 from packed binary32 r0. Unpack both operands, toggle the sign of the second parts record, and call exec_addsubsf3_core. Return the packed binary32 result from __pack_f in r0.
__subsf3:
    push {r4,lr}                             @ 08113ce0 10b5
    sub sp,#0x38                             @ 08113ce2 8eb0
    str r0,[sp,#0x30]                        @ 08113ce4 0c90
    str r1,[sp,#0x34]                        @ 08113ce6 0d91
    add r0,sp,#0x30                          @ 08113ce8 0ca8
    .hword 0x4669    @ 08113cea 6946
    bl __unpack_f                            @ 08113cec fff7e6fe
    add r0,sp,#0x34                          @ 08113cf0 0da8
    add r4,sp,#0x10                          @ 08113cf2 04ac
    adds r1,r4,#0x0    @ 08113cf4 211c
    bl __unpack_f                            @ 08113cf6 fff7e1fe
    ldr r0,[r4,#0x4]                         @ 08113cfa 6068
    movs r1,#0x1    @ 08113cfc 0121
    eors r0,r1    @ 08113cfe 4840
    str r0,[r4,#0x4]                         @ 08113d00 6060
    add r2,sp,#0x20                          @ 08113d02 08aa
    .hword 0x4668    @ 08113d04 6846
    adds r1,r4,#0x0    @ 08113d06 211c
    bl exec_addsubsf3_core                   @ 08113d08 fff716ff
    bl __pack_f                              @ 08113d0c fff77afe
    add sp,#0x38                             @ 08113d10 0eb0
    pop {r4,pc}                              @ 08113d12 10bd

@ Multiply packed binary32 operands in r0 and r1, returning the packed result in r0.
@ Unpack both operands and handle NaNs, infinities, and zeros. Use the shared invalid-result record for zero times infinity. Multiply the finite significands with __muldi3, normalize the product, and adjust the halfway case using the low product word before calling __pack_f.
__mulsf3:
    push {r4,r5,r6,r7,lr}                    @ 08113d14 f0b5
    .hword 0x464f    @ 08113d16 4f46
    .hword 0x4646    @ 08113d18 4646
    push {r6,r7}                             @ 08113d1a c0b4
    sub sp,#0x38                             @ 08113d1c 8eb0
    str r0,[sp,#0x30]                        @ 08113d1e 0c90
    str r1,[sp,#0x34]                        @ 08113d20 0d91
    add r0,sp,#0x30                          @ 08113d22 0ca8
    .hword 0x4669    @ 08113d24 6946
    bl __unpack_f                            @ 08113d26 fff7c9fe
    add r0,sp,#0x34                          @ 08113d2a 0da8
    add r4,sp,#0x10                          @ 08113d2c 04ac
    adds r1,r4,#0x0    @ 08113d2e 211c
    bl __unpack_f                            @ 08113d30 fff7c4fe
    .hword 0x466f    @ 08113d34 6f46
    add r0,sp,#0x20                          @ 08113d36 08a8
    .hword 0x4680    @ 08113d38 8046
    movs r0,#0x0    @ 08113d3a 0020
    ldr r1,[sp,#0x0]                         @ 08113d3c 0099
    .hword 0x46c1    @ 08113d3e c146
    cmp r1,#0x1                              @ 08113d40 0129
    bhi LAB_08113d46                         @ 08113d42 00d8
    movs r0,#0x1    @ 08113d44 0120
LAB_08113d46:
    cmp r0,#0x0                              @ 08113d46 0028
    bne LAB_08113da4                         @ 08113d48 2cd1
    movs r2,#0x0    @ 08113d4a 0022
    ldr r0,[sp,#0x10]                        @ 08113d4c 0498
    cmp r0,#0x1                              @ 08113d4e 0128
    bhi LAB_08113d54                         @ 08113d50 00d8
    movs r2,#0x1    @ 08113d52 0122
LAB_08113d54:
    cmp r2,#0x0                              @ 08113d54 002a
    beq LAB_08113d5c                         @ 08113d56 01d0
    ldr r0,[sp,#0x4]                         @ 08113d58 0198
    b LAB_08113dc4                           @ 08113d5a 33e0
LAB_08113d5c:
    movs r2,#0x0    @ 08113d5c 0022
    cmp r1,#0x4                              @ 08113d5e 0429
    bne LAB_08113d64                         @ 08113d60 00d1
    movs r2,#0x1    @ 08113d62 0122
LAB_08113d64:
    cmp r2,#0x0                              @ 08113d64 002a
    beq LAB_08113d76                         @ 08113d66 06d0
    movs r1,#0x0    @ 08113d68 0021
    cmp r0,#0x2                              @ 08113d6a 0228
    bne LAB_08113d70                         @ 08113d6c 00d1
    movs r1,#0x1    @ 08113d6e 0121
LAB_08113d70:
    cmp r1,#0x0                              @ 08113d70 0029
    bne LAB_08113d8e                         @ 08113d72 0cd1
    b LAB_08113da4                           @ 08113d74 16e0
LAB_08113d76:
    movs r2,#0x0    @ 08113d76 0022
    cmp r0,#0x4                              @ 08113d78 0428
    bne LAB_08113d7e                         @ 08113d7a 00d1
    movs r2,#0x1    @ 08113d7c 0122
LAB_08113d7e:
    cmp r2,#0x0                              @ 08113d7e 002a
    beq LAB_08113d98                         @ 08113d80 0ad0
    movs r0,#0x0    @ 08113d82 0020
    cmp r1,#0x2                              @ 08113d84 0229
    bne LAB_08113d8a                         @ 08113d86 00d1
    movs r0,#0x1    @ 08113d88 0120
LAB_08113d8a:
    cmp r0,#0x0                              @ 08113d8a 0028
    beq LAB_08113dc2                         @ 08113d8c 19d0
LAB_08113d8e:
    ldr r0, lit_libgcc_invalid_float_parts_3d94 @ 08113d8e 0148
    b LAB_08113e66                           @ 08113d90 69e0
    .zero  0x2
lit_libgcc_invalid_float_parts_3d94:
    .word  gLibgccInvalidFloatParts       @ 08113d94 40580003  Pass the shared binary32 result-parts record to __pack_f for zero times infinity.
LAB_08113d98:
    movs r2,#0x0    @ 08113d98 0022
    cmp r1,#0x2                              @ 08113d9a 0229
    bne LAB_08113da0                         @ 08113d9c 00d1
    movs r2,#0x1    @ 08113d9e 0122
LAB_08113da0:
    cmp r2,#0x0                              @ 08113da0 002a
    beq LAB_08113db6                         @ 08113da2 08d0
LAB_08113da4:
    ldr r0,[sp,#0x4]                         @ 08113da4 0198
    ldr r1,[sp,#0x14]                        @ 08113da6 0599
    eors r0,r1    @ 08113da8 4840
    rsbs r1,r0,#0    @ 08113daa 4142
    orrs r1,r0    @ 08113dac 0143
    lsrs r1,r1,#0x1f    @ 08113dae c90f
    str r1,[sp,#0x4]                         @ 08113db0 0191
    .hword 0x4668    @ 08113db2 6846
    b LAB_08113e66                           @ 08113db4 57e0
LAB_08113db6:
    movs r1,#0x0    @ 08113db6 0021
    cmp r0,#0x2                              @ 08113db8 0228
    bne LAB_08113dbe                         @ 08113dba 00d1
    movs r1,#0x1    @ 08113dbc 0121
LAB_08113dbe:
    cmp r1,#0x0                              @ 08113dbe 0029
    beq LAB_08113dd4                         @ 08113dc0 08d0
LAB_08113dc2:
    ldr r0,[r7,#0x4]                         @ 08113dc2 7868
LAB_08113dc4:
    ldr r1,[sp,#0x14]                        @ 08113dc4 0599
    eors r0,r1    @ 08113dc6 4840
    rsbs r1,r0,#0    @ 08113dc8 4142
    orrs r1,r0    @ 08113dca 0143
    lsrs r1,r1,#0x1f    @ 08113dcc c90f
    str r1,[sp,#0x14]                        @ 08113dce 0591
    adds r0,r4,#0x0    @ 08113dd0 201c
    b LAB_08113e66                           @ 08113dd2 48e0
LAB_08113dd4:
    ldr r0,[r7,#0xc]                         @ 08113dd4 f868
    movs r1,#0x0    @ 08113dd6 0021
    ldr r2,[sp,#0x1c]                        @ 08113dd8 079a
    movs r3,#0x0    @ 08113dda 0023
    bl __muldi3                              @ 08113ddc faf7c6fc
    adds r2,r1,#0x0    @ 08113de0 0a1c
    adds r5,r2,#0x0    @ 08113de2 151c
    adds r6,r0,#0x0    @ 08113de4 061c
    ldr r4,[r7,#0x8]                         @ 08113de6 bc68
    ldr r0,[sp,#0x18]                        @ 08113de8 0698
    adds r4,r4,r0    @ 08113dea 2418
    str r4,[sp,#0x28]                        @ 08113dec 0a94
    ldr r1,[r7,#0x4]                         @ 08113dee 7968
    ldr r0,[sp,#0x14]                        @ 08113df0 0598
    eors r1,r0    @ 08113df2 4140
    rsbs r0,r1,#0    @ 08113df4 4842
    orrs r0,r1    @ 08113df6 0843
    lsrs r0,r0,#0x1f    @ 08113df8 c00f
    str r0,[sp,#0x24]                        @ 08113dfa 0990
    adds r4,#0x2    @ 08113dfc 0234
    str r4,[sp,#0x28]                        @ 08113dfe 0a94
    cmp r2,#0x0                              @ 08113e00 002a
    bge LAB_08113e20                         @ 08113e02 0dda
    movs r2,#0x1    @ 08113e04 0122
    movs r1,#0x80    @ 08113e06 8021
    lsls r1,r1,#0x18    @ 08113e08 0906
LAB_08113e0a:
    adds r4,#0x1    @ 08113e0a 0134
    adds r0,r5,#0x0    @ 08113e0c 281c
    ands r0,r2    @ 08113e0e 1040
    cmp r0,#0x0                              @ 08113e10 0028
    beq LAB_08113e18                         @ 08113e12 01d0
    lsrs r6,r6,#0x1    @ 08113e14 7608
    orrs r6,r1    @ 08113e16 0e43
LAB_08113e18:
    lsrs r5,r5,#0x1    @ 08113e18 6d08
    cmp r5,#0x0                              @ 08113e1a 002d
    blt LAB_08113e0a                         @ 08113e1c f5db
    str r4,[sp,#0x28]                        @ 08113e1e 0a94
LAB_08113e20:
    ldr r0, lit_binary32_internal_unnormalized_limit_3e74 @ 08113e20 1448
    cmp r5,r0                                @ 08113e22 8542
    bhi LAB_08113e46                         @ 08113e24 0fd8
    movs r4,#0x80    @ 08113e26 8024
    lsls r4,r4,#0x18    @ 08113e28 2406
    movs r3,#0x1    @ 08113e2a 0123
    adds r2,r0,#0x0    @ 08113e2c 021c
    ldr r1,[sp,#0x28]                        @ 08113e2e 0a99
LAB_08113e30:
    subs r1,#0x1    @ 08113e30 0139
    lsls r5,r5,#0x1    @ 08113e32 6d00
    adds r0,r6,#0x0    @ 08113e34 301c
    ands r0,r4    @ 08113e36 2040
    cmp r0,#0x0                              @ 08113e38 0028
    beq LAB_08113e3e                         @ 08113e3a 00d0
    orrs r5,r3    @ 08113e3c 1d43
LAB_08113e3e:
    lsls r6,r6,#0x1    @ 08113e3e 7600
    cmp r5,r2                                @ 08113e40 9542
    bls LAB_08113e30                         @ 08113e42 f5d9
    str r1,[sp,#0x28]                        @ 08113e44 0a91
LAB_08113e46:
    movs r0,#0x7f    @ 08113e46 7f20
    ands r0,r5    @ 08113e48 2840
    cmp r0,#0x40                             @ 08113e4a 4028
    bne LAB_08113e5c                         @ 08113e4c 06d1
    movs r0,#0x80    @ 08113e4e 8020
    ands r0,r5    @ 08113e50 2840
    cmp r0,#0x0                              @ 08113e52 0028
    bne LAB_08113e5a                         @ 08113e54 01d1
    cmp r6,#0x0                              @ 08113e56 002e
    beq LAB_08113e5c                         @ 08113e58 00d0
LAB_08113e5a:
    adds r5,#0x40    @ 08113e5a 4035
LAB_08113e5c:
    str r5,[sp,#0x2c]                        @ 08113e5c 0b95
    movs r0,#0x3    @ 08113e5e 0320
    .hword 0x4641    @ 08113e60 4146
    str r0,[r1,#0x0]                         @ 08113e62 0860
    .hword 0x4648    @ 08113e64 4846
LAB_08113e66:
    bl __pack_f                              @ 08113e66 fff7cdfd
    add sp,#0x38                             @ 08113e6a 0eb0
    pop {r3,r4}                              @ 08113e6c 18bc
    .hword 0x4698    @ 08113e6e 9846
    .hword 0x46a1    @ 08113e70 a146
    pop {r4,r5,r6,r7,pc}                     @ 08113e72 f0bd
lit_binary32_internal_unnormalized_limit_3e74:
    .word  BINARY32_INTERNAL_UNNORMALIZED_LIMIT @ 08113e74 ffffff3f  Left-shift the product while its upper word is at or below this limit.

@ Divide packed binary32 operands in r0 and r1 and return the packed result in r0.
@ Unpack both operands and handle NaNs, zeros, and infinities. Use the shared invalid-result record for zero over zero or infinity over infinity. For finite nonzero operands, adjust the exponent and form quotient bits from bit 30 down, shifting the remainder left after each test. Adjust the halfway case using the remainder, then call __pack_f.
__divsf3:
    push {r4,r5,r6,lr}                       @ 08113e78 70b5
    sub sp,#0x28                             @ 08113e7a 8ab0
    str r0,[sp,#0x20]                        @ 08113e7c 0890
    str r1,[sp,#0x24]                        @ 08113e7e 0991
    add r0,sp,#0x20                          @ 08113e80 08a8
    .hword 0x4669    @ 08113e82 6946
    bl __unpack_f                            @ 08113e84 fff71afe
    add r0,sp,#0x24                          @ 08113e88 09a8
    add r5,sp,#0x10                          @ 08113e8a 04ad
    adds r1,r5,#0x0    @ 08113e8c 291c
    bl __unpack_f                            @ 08113e8e fff715fe
    .hword 0x466c    @ 08113e92 6c46
    movs r0,#0x0    @ 08113e94 0020
    ldr r3,[sp,#0x0]                         @ 08113e96 009b
    cmp r3,#0x1                              @ 08113e98 012b
    bhi LAB_08113e9e                         @ 08113e9a 00d8
    movs r0,#0x1    @ 08113e9c 0120
LAB_08113e9e:
    cmp r0,#0x0                              @ 08113e9e 0028
    beq LAB_08113ea6                         @ 08113ea0 01d0
    .hword 0x4669    @ 08113ea2 6946
    b LAB_08113f58                           @ 08113ea4 58e0
LAB_08113ea6:
    movs r0,#0x0    @ 08113ea6 0020
    ldr r2,[sp,#0x10]                        @ 08113ea8 049a
    adds r6,r2,#0x0    @ 08113eaa 161c
    cmp r2,#0x1                              @ 08113eac 012a
    bhi LAB_08113eb2                         @ 08113eae 00d8
    movs r0,#0x1    @ 08113eb0 0120
LAB_08113eb2:
    cmp r0,#0x0                              @ 08113eb2 0028
    beq LAB_08113eba                         @ 08113eb4 01d0
    adds r1,r5,#0x0    @ 08113eb6 291c
    b LAB_08113f58                           @ 08113eb8 4ee0
LAB_08113eba:
    ldr r0,[sp,#0x4]                         @ 08113eba 0198
    ldr r1,[sp,#0x14]                        @ 08113ebc 0599
    eors r0,r1    @ 08113ebe 4840
    str r0,[sp,#0x4]                         @ 08113ec0 0190
    movs r0,#0x0    @ 08113ec2 0020
    cmp r3,#0x4                              @ 08113ec4 042b
    bne LAB_08113eca                         @ 08113ec6 00d1
    movs r0,#0x1    @ 08113ec8 0120
LAB_08113eca:
    cmp r0,#0x0                              @ 08113eca 0028
    bne LAB_08113eda                         @ 08113ecc 05d1
    movs r0,#0x0    @ 08113ece 0020
    cmp r3,#0x2                              @ 08113ed0 022b
    bne LAB_08113ed6                         @ 08113ed2 00d1
    movs r0,#0x1    @ 08113ed4 0120
LAB_08113ed6:
    cmp r0,#0x0                              @ 08113ed6 0028
    beq LAB_08113eec                         @ 08113ed8 08d0
LAB_08113eda:
    ldr r0,[r4,#0x0]                         @ 08113eda 2068
    adds r1,r4,#0x0    @ 08113edc 211c
    cmp r0,r6                                @ 08113ede b042
    bne LAB_08113f58                         @ 08113ee0 3ad1
    ldr r1, lit_libgcc_invalid_float_parts_3ee8 @ 08113ee2 0149
    b LAB_08113f58                           @ 08113ee4 38e0
    .zero  0x2
lit_libgcc_invalid_float_parts_3ee8:
    .word  gLibgccInvalidFloatParts       @ 08113ee8 40580003  Select the shared binary32 result-parts record for zero over zero or infinity over infinity.
LAB_08113eec:
    movs r1,#0x0    @ 08113eec 0021
    cmp r2,#0x4                              @ 08113eee 042a
    bne LAB_08113ef4                         @ 08113ef0 00d1
    movs r1,#0x1    @ 08113ef2 0121
LAB_08113ef4:
    cmp r1,#0x0                              @ 08113ef4 0029
    beq LAB_08113f00                         @ 08113ef6 03d0
    str r0,[sp,#0xc]                         @ 08113ef8 0390
    str r0,[sp,#0x8]                         @ 08113efa 0290
    .hword 0x4669    @ 08113efc 6946
    b LAB_08113f58                           @ 08113efe 2be0
LAB_08113f00:
    movs r0,#0x0    @ 08113f00 0020
    cmp r2,#0x2                              @ 08113f02 022a
    bne LAB_08113f08                         @ 08113f04 00d1
    movs r0,#0x1    @ 08113f06 0120
LAB_08113f08:
    cmp r0,#0x0                              @ 08113f08 0028
    beq LAB_08113f12                         @ 08113f0a 02d0
    movs r0,#0x4    @ 08113f0c 0420
    str r0,[r4,#0x0]                         @ 08113f0e 2060
    b LAB_08113f56                           @ 08113f10 21e0
LAB_08113f12:
    ldr r1,[r4,#0x8]                         @ 08113f12 a168
    ldr r0,[sp,#0x18]                        @ 08113f14 0698
    subs r0,r1,r0    @ 08113f16 081a
    str r0,[r4,#0x8]                         @ 08113f18 a060
    ldr r2,[r4,#0xc]                         @ 08113f1a e268
    ldr r3,[sp,#0x1c]                        @ 08113f1c 079b
    cmp r2,r3                                @ 08113f1e 9a42
    bcs LAB_08113f28                         @ 08113f20 02d2
    lsls r2,r2,#0x1    @ 08113f22 5200
    subs r0,#0x1    @ 08113f24 0138
    str r0,[r4,#0x8]                         @ 08113f26 a060
LAB_08113f28:
    movs r0,#0x80    @ 08113f28 8020
    lsls r0,r0,#0x17    @ 08113f2a c005
    movs r1,#0x0    @ 08113f2c 0021
LAB_08113f2e:
    cmp r2,r3                                @ 08113f2e 9a42
    bcc LAB_08113f36                         @ 08113f30 01d3
    orrs r1,r0    @ 08113f32 0143
    subs r2,r2,r3    @ 08113f34 d21a
LAB_08113f36:
    lsrs r0,r0,#0x1    @ 08113f36 4008
    lsls r2,r2,#0x1    @ 08113f38 5200
    cmp r0,#0x0                              @ 08113f3a 0028
    bne LAB_08113f2e                         @ 08113f3c f7d1
    movs r0,#0x7f    @ 08113f3e 7f20
    ands r0,r1    @ 08113f40 0840
    cmp r0,#0x40                             @ 08113f42 4028
    bne LAB_08113f54                         @ 08113f44 06d1
    movs r0,#0x80    @ 08113f46 8020
    ands r0,r1    @ 08113f48 0840
    cmp r0,#0x0                              @ 08113f4a 0028
    bne LAB_08113f52                         @ 08113f4c 01d1
    cmp r2,#0x0                              @ 08113f4e 002a
    beq LAB_08113f54                         @ 08113f50 00d0
LAB_08113f52:
    adds r1,#0x40    @ 08113f52 4031
LAB_08113f54:
    str r1,[r4,#0xc]                         @ 08113f54 e160
LAB_08113f56:
    adds r1,r4,#0x0    @ 08113f56 211c
LAB_08113f58:
    adds r0,r1,#0x0    @ 08113f58 081c
    bl __pack_f                              @ 08113f5a fff753fd
    add sp,#0x28                             @ 08113f5e 0ab0
    pop {r4,r5,r6,pc}                        @ 08113f60 70bd
    .zero  0x2

@ Compare the unpacked binary32 parts records at r0 and r1. Return -1, 0, or +1 for ordered operands. Return +1 when either operand is NaN.
@ Handle infinities and signed zeros before comparing finite sign, exponent, and unsigned significand. Reverse magnitude ordering for two negative values.
__fpcmp_parts_f:
    push {r4,lr}                             @ 08113f64 10b5
    adds r4,r0,#0x0    @ 08113f66 041c
    movs r0,#0x0    @ 08113f68 0020
    ldr r2,[r4,#0x0]                         @ 08113f6a 2268
    cmp r2,#0x1                              @ 08113f6c 012a
    bhi LAB_08113f72                         @ 08113f6e 00d8
    movs r0,#0x1    @ 08113f70 0120
LAB_08113f72:
    cmp r0,#0x0                              @ 08113f72 0028
    bne LAB_08113f84                         @ 08113f74 06d1
    movs r0,#0x0    @ 08113f76 0020
    ldr r3,[r1,#0x0]                         @ 08113f78 0b68
    cmp r3,#0x1                              @ 08113f7a 012b
    bhi LAB_08113f80                         @ 08113f7c 00d8
    movs r0,#0x1    @ 08113f7e 0120
LAB_08113f80:
    cmp r0,#0x0                              @ 08113f80 0028
    beq LAB_08113f88                         @ 08113f82 01d0
LAB_08113f84:
    movs r0,#0x1    @ 08113f84 0120
    b LAB_08114046                           @ 08113f86 5ee0
LAB_08113f88:
    movs r0,#0x0    @ 08113f88 0020
    cmp r2,#0x4                              @ 08113f8a 042a
    bne LAB_08113f90                         @ 08113f8c 00d1
    movs r0,#0x1    @ 08113f8e 0120
LAB_08113f90:
    cmp r0,#0x0                              @ 08113f90 0028
    beq LAB_08113fa8                         @ 08113f92 09d0
    movs r0,#0x0    @ 08113f94 0020
    cmp r3,#0x4                              @ 08113f96 042b
    bne LAB_08113f9c                         @ 08113f98 00d1
    movs r0,#0x1    @ 08113f9a 0120
LAB_08113f9c:
    cmp r0,#0x0                              @ 08113f9c 0028
    beq LAB_08113fa8                         @ 08113f9e 03d0
    ldr r0,[r1,#0x4]                         @ 08113fa0 4868
    ldr r1,[r4,#0x4]                         @ 08113fa2 6168
    subs r0,r0,r1    @ 08113fa4 401a
    b LAB_08114046                           @ 08113fa6 4ee0
LAB_08113fa8:
    movs r2,#0x0    @ 08113fa8 0022
    ldr r0,[r4,#0x0]                         @ 08113faa 2068
    cmp r0,#0x4                              @ 08113fac 0428
    bne LAB_08113fb2                         @ 08113fae 00d1
    movs r2,#0x1    @ 08113fb0 0122
LAB_08113fb2:
    cmp r2,#0x0                              @ 08113fb2 002a
    bne LAB_08114000                         @ 08113fb4 24d1
    movs r2,#0x0    @ 08113fb6 0022
    cmp r3,#0x4                              @ 08113fb8 042b
    bne LAB_08113fbe                         @ 08113fba 00d1
    movs r2,#0x1    @ 08113fbc 0122
LAB_08113fbe:
    cmp r2,#0x0                              @ 08113fbe 002a
    beq LAB_08113fd0                         @ 08113fc0 06d0
LAB_08113fc2:
    ldr r0,[r1,#0x4]                         @ 08113fc2 4868
    movs r1,#0x1    @ 08113fc4 0121
    rsbs r1,r1,#0    @ 08113fc6 4942
    cmp r0,#0x0                              @ 08113fc8 0028
    beq LAB_0811400a                         @ 08113fca 1ed0
    movs r1,#0x1    @ 08113fcc 0121
    b LAB_0811400a                           @ 08113fce 1ce0
LAB_08113fd0:
    movs r2,#0x0    @ 08113fd0 0022
    cmp r0,#0x2                              @ 08113fd2 0228
    bne LAB_08113fd8                         @ 08113fd4 00d1
    movs r2,#0x1    @ 08113fd6 0122
LAB_08113fd8:
    cmp r2,#0x0                              @ 08113fd8 002a
    beq LAB_08113fe8                         @ 08113fda 05d0
    movs r2,#0x0    @ 08113fdc 0022
    cmp r3,#0x2                              @ 08113fde 022b
    bne LAB_08113fe4                         @ 08113fe0 00d1
    movs r2,#0x1    @ 08113fe2 0122
LAB_08113fe4:
    cmp r2,#0x0                              @ 08113fe4 002a
    bne LAB_08114044                         @ 08113fe6 2dd1
LAB_08113fe8:
    movs r2,#0x0    @ 08113fe8 0022
    cmp r0,#0x2                              @ 08113fea 0228
    bne LAB_08113ff0                         @ 08113fec 00d1
    movs r2,#0x1    @ 08113fee 0122
LAB_08113ff0:
    cmp r2,#0x0                              @ 08113ff0 002a
    bne LAB_08113fc2                         @ 08113ff2 e6d1
    movs r0,#0x0    @ 08113ff4 0020
    cmp r3,#0x2                              @ 08113ff6 022b
    bne LAB_08113ffc                         @ 08113ff8 00d1
    movs r0,#0x1    @ 08113ffa 0120
LAB_08113ffc:
    cmp r0,#0x0                              @ 08113ffc 0028
    beq LAB_0811400e                         @ 08113ffe 06d0
LAB_08114000:
    ldr r0,[r4,#0x4]                         @ 08114000 6068
    movs r1,#0x1    @ 08114002 0121
    cmp r0,#0x0                              @ 08114004 0028
    beq LAB_0811400a                         @ 08114006 00d0
    subs r1,#0x2    @ 08114008 0239
LAB_0811400a:
    adds r0,r1,#0x0    @ 0811400a 081c
    b LAB_08114046                           @ 0811400c 1be0
LAB_0811400e:
    ldr r3,[r4,#0x4]                         @ 0811400e 6368
    ldr r0,[r1,#0x4]                         @ 08114010 4868
    cmp r3,r0                                @ 08114012 8342
    beq LAB_08114020                         @ 08114014 04d0
LAB_08114016:
    movs r0,#0x1    @ 08114016 0120
    cmp r3,#0x0                              @ 08114018 002b
    beq LAB_08114046                         @ 0811401a 14d0
    subs r0,#0x2    @ 0811401c 0238
    b LAB_08114046                           @ 0811401e 12e0
LAB_08114020:
    ldr r2,[r4,#0x8]                         @ 08114020 a268
    ldr r0,[r1,#0x8]                         @ 08114022 8868
    cmp r2,r0                                @ 08114024 8242
    bgt LAB_08114016                         @ 08114026 f6dc
    cmp r2,r0                                @ 08114028 8242
    bge LAB_08114038                         @ 0811402a 05da
LAB_0811402c:
    movs r0,#0x1    @ 0811402c 0120
    rsbs r0,r0,#0    @ 0811402e 4042
    cmp r3,#0x0                              @ 08114030 002b
    beq LAB_08114046                         @ 08114032 08d0
    movs r0,#0x1    @ 08114034 0120
    b LAB_08114046                           @ 08114036 06e0
LAB_08114038:
    ldr r0,[r4,#0xc]                         @ 08114038 e068
    ldr r1,[r1,#0xc]                         @ 0811403a c968
    cmp r0,r1                                @ 0811403c 8842
    bhi LAB_08114016                         @ 0811403e ead8
    cmp r0,r1                                @ 08114040 8842
    bcc LAB_0811402c                         @ 08114042 f3d3
LAB_08114044:
    movs r0,#0x0    @ 08114044 0020
LAB_08114046:
    pop {r4,pc}                              @ 08114046 10bd

@ Unpack the binary32 operands in r0 and r1 and return the ordering code from __fpcmp_parts_f in r0. The core returns +1 for NaN.
__cmpsf2:
    push {r4,lr}                             @ 08114048 10b5
    sub sp,#0x28                             @ 0811404a 8ab0
    str r0,[sp,#0x20]                        @ 0811404c 0890
    str r1,[sp,#0x24]                        @ 0811404e 0991
    add r0,sp,#0x20                          @ 08114050 08a8
    .hword 0x4669    @ 08114052 6946
    bl __unpack_f                            @ 08114054 fff732fd
    add r0,sp,#0x24                          @ 08114058 09a8
    add r4,sp,#0x10                          @ 0811405a 04ac
    adds r1,r4,#0x0    @ 0811405c 211c
    bl __unpack_f                            @ 0811405e fff72dfd
    .hword 0x4668    @ 08114062 6846
    adds r1,r4,#0x0    @ 08114064 211c
    bl __fpcmp_parts_f                       @ 08114066 fff77dff
    add sp,#0x28                             @ 0811406a 0ab0
    pop {r4,pc}                              @ 0811406c 10bd
    .zero  0x2

@ Unpack the binary32 operands in r0 and r1. Return +1 for NaN or the ordering code from __fpcmp_parts_f. A zero result satisfies the equality test.
compare_float_eq:
    push {r4,lr}                             @ 08114070 10b5
    sub sp,#0x28                             @ 08114072 8ab0
    str r0,[sp,#0x20]                        @ 08114074 0890
    str r1,[sp,#0x24]                        @ 08114076 0991
    add r0,sp,#0x20                          @ 08114078 08a8
    .hword 0x4669    @ 0811407a 6946
    bl __unpack_f                            @ 0811407c fff71efd
    add r0,sp,#0x24                          @ 08114080 09a8
    add r4,sp,#0x10                          @ 08114082 04ac
    adds r1,r4,#0x0    @ 08114084 211c
    bl __unpack_f                            @ 08114086 fff719fd
    movs r1,#0x0    @ 0811408a 0021
    ldr r0,[sp,#0x0]                         @ 0811408c 0098
    cmp r0,#0x1                              @ 0811408e 0128
    bhi LAB_08114094                         @ 08114090 00d8
    movs r1,#0x1    @ 08114092 0121
LAB_08114094:
    cmp r1,#0x0                              @ 08114094 0029
    bne LAB_081140a6                         @ 08114096 06d1
    movs r1,#0x0    @ 08114098 0021
    ldr r0,[sp,#0x10]                        @ 0811409a 0498
    cmp r0,#0x1                              @ 0811409c 0128
    bhi LAB_081140a2                         @ 0811409e 00d8
    movs r1,#0x1    @ 081140a0 0121
LAB_081140a2:
    cmp r1,#0x0                              @ 081140a2 0029
    beq LAB_081140aa                         @ 081140a4 01d0
LAB_081140a6:
    movs r0,#0x1    @ 081140a6 0120
    b LAB_081140b2                           @ 081140a8 03e0
LAB_081140aa:
    .hword 0x4668    @ 081140aa 6846
    adds r1,r4,#0x0    @ 081140ac 211c
    bl __fpcmp_parts_f                       @ 081140ae fff759ff
LAB_081140b2:
    add sp,#0x28                             @ 081140b2 0ab0
    pop {r4,pc}                              @ 081140b4 10bd
    .zero  0x2

@ Unpack the binary32 operands in r0 and r1. Return +1 for NaN or the ordering code from __fpcmp_parts_f. A nonzero result satisfies the inequality test.
compare_float_ne:
    push {r4,lr}                             @ 081140b8 10b5
    sub sp,#0x28                             @ 081140ba 8ab0
    str r0,[sp,#0x20]                        @ 081140bc 0890
    str r1,[sp,#0x24]                        @ 081140be 0991
    add r0,sp,#0x20                          @ 081140c0 08a8
    .hword 0x4669    @ 081140c2 6946
    bl __unpack_f                            @ 081140c4 fff7fafc
    add r0,sp,#0x24                          @ 081140c8 09a8
    add r4,sp,#0x10                          @ 081140ca 04ac
    adds r1,r4,#0x0    @ 081140cc 211c
    bl __unpack_f                            @ 081140ce fff7f5fc
    movs r1,#0x0    @ 081140d2 0021
    ldr r0,[sp,#0x0]                         @ 081140d4 0098
    cmp r0,#0x1                              @ 081140d6 0128
    bhi LAB_081140dc                         @ 081140d8 00d8
    movs r1,#0x1    @ 081140da 0121
LAB_081140dc:
    cmp r1,#0x0                              @ 081140dc 0029
    bne LAB_081140ee                         @ 081140de 06d1
    movs r1,#0x0    @ 081140e0 0021
    ldr r0,[sp,#0x10]                        @ 081140e2 0498
    cmp r0,#0x1                              @ 081140e4 0128
    bhi LAB_081140ea                         @ 081140e6 00d8
    movs r1,#0x1    @ 081140e8 0121
LAB_081140ea:
    cmp r1,#0x0                              @ 081140ea 0029
    beq LAB_081140f2                         @ 081140ec 01d0
LAB_081140ee:
    movs r0,#0x1    @ 081140ee 0120
    b LAB_081140fa                           @ 081140f0 03e0
LAB_081140f2:
    .hword 0x4668    @ 081140f2 6846
    adds r1,r4,#0x0    @ 081140f4 211c
    bl __fpcmp_parts_f                       @ 081140f6 fff735ff
LAB_081140fa:
    add sp,#0x28                             @ 081140fa 0ab0
    pop {r4,pc}                              @ 081140fc 10bd
    .zero  0x2

@ Unpack the binary32 operands in r0 and r1. Return -1 for NaN or the ordering code from __fpcmp_parts_f. A positive result satisfies the greater-than test.
compare_float_gt:
    push {r4,lr}                             @ 08114100 10b5
    sub sp,#0x28                             @ 08114102 8ab0
    str r0,[sp,#0x20]                        @ 08114104 0890
    str r1,[sp,#0x24]                        @ 08114106 0991
    add r0,sp,#0x20                          @ 08114108 08a8
    .hword 0x4669    @ 0811410a 6946
    bl __unpack_f                            @ 0811410c fff7d6fc
    add r0,sp,#0x24                          @ 08114110 09a8
    add r4,sp,#0x10                          @ 08114112 04ac
    adds r1,r4,#0x0    @ 08114114 211c
    bl __unpack_f                            @ 08114116 fff7d1fc
    movs r1,#0x0    @ 0811411a 0021
    ldr r0,[sp,#0x0]                         @ 0811411c 0098
    cmp r0,#0x1                              @ 0811411e 0128
    bhi LAB_08114124                         @ 08114120 00d8
    movs r1,#0x1    @ 08114122 0121
LAB_08114124:
    cmp r1,#0x0                              @ 08114124 0029
    bne LAB_08114136                         @ 08114126 06d1
    movs r1,#0x0    @ 08114128 0021
    ldr r0,[sp,#0x10]                        @ 0811412a 0498
    cmp r0,#0x1                              @ 0811412c 0128
    bhi LAB_08114132                         @ 0811412e 00d8
    movs r1,#0x1    @ 08114130 0121
LAB_08114132:
    cmp r1,#0x0                              @ 08114132 0029
    beq LAB_0811413c                         @ 08114134 02d0
LAB_08114136:
    movs r0,#0x1    @ 08114136 0120
    rsbs r0,r0,#0    @ 08114138 4042
    b LAB_08114144                           @ 0811413a 03e0
LAB_0811413c:
    .hword 0x4668    @ 0811413c 6846
    adds r1,r4,#0x0    @ 0811413e 211c
    bl __fpcmp_parts_f                       @ 08114140 fff710ff
LAB_08114144:
    add sp,#0x28                             @ 08114144 0ab0
    pop {r4,pc}                              @ 08114146 10bd

@ Unpack the binary32 operands in r0 and r1. Return -1 for NaN or the ordering code from __fpcmp_parts_f. A nonnegative result satisfies the greater-than-or-equal test.
compare_float_ge:
    push {r4,lr}                             @ 08114148 10b5
    sub sp,#0x28                             @ 0811414a 8ab0
    str r0,[sp,#0x20]                        @ 0811414c 0890
    str r1,[sp,#0x24]                        @ 0811414e 0991
    add r0,sp,#0x20                          @ 08114150 08a8
    .hword 0x4669    @ 08114152 6946
    bl __unpack_f                            @ 08114154 fff7b2fc
    add r0,sp,#0x24                          @ 08114158 09a8
    add r4,sp,#0x10                          @ 0811415a 04ac
    adds r1,r4,#0x0    @ 0811415c 211c
    bl __unpack_f                            @ 0811415e fff7adfc
    movs r1,#0x0    @ 08114162 0021
    ldr r0,[sp,#0x0]                         @ 08114164 0098
    cmp r0,#0x1                              @ 08114166 0128
    bhi LAB_0811416c                         @ 08114168 00d8
    movs r1,#0x1    @ 0811416a 0121
LAB_0811416c:
    cmp r1,#0x0                              @ 0811416c 0029
    bne LAB_0811417e                         @ 0811416e 06d1
    movs r1,#0x0    @ 08114170 0021
    ldr r0,[sp,#0x10]                        @ 08114172 0498
    cmp r0,#0x1                              @ 08114174 0128
    bhi LAB_0811417a                         @ 08114176 00d8
    movs r1,#0x1    @ 08114178 0121
LAB_0811417a:
    cmp r1,#0x0                              @ 0811417a 0029
    beq LAB_08114184                         @ 0811417c 02d0
LAB_0811417e:
    movs r0,#0x1    @ 0811417e 0120
    rsbs r0,r0,#0    @ 08114180 4042
    b LAB_0811418c                           @ 08114182 03e0
LAB_08114184:
    .hword 0x4668    @ 08114184 6846
    adds r1,r4,#0x0    @ 08114186 211c
    bl __fpcmp_parts_f                       @ 08114188 fff7ecfe
LAB_0811418c:
    add sp,#0x28                             @ 0811418c 0ab0
    pop {r4,pc}                              @ 0811418e 10bd

@ Unpack the binary32 operands in r0 and r1. Return +1 for NaN or the ordering code from __fpcmp_parts_f. A negative result satisfies the less-than test.
compare_float_lt:
    push {r4,lr}                             @ 08114190 10b5
    sub sp,#0x28                             @ 08114192 8ab0
    str r0,[sp,#0x20]                        @ 08114194 0890
    str r1,[sp,#0x24]                        @ 08114196 0991
    add r0,sp,#0x20                          @ 08114198 08a8
    .hword 0x4669    @ 0811419a 6946
    bl __unpack_f                            @ 0811419c fff78efc
    add r0,sp,#0x24                          @ 081141a0 09a8
    add r4,sp,#0x10                          @ 081141a2 04ac
    adds r1,r4,#0x0    @ 081141a4 211c
    bl __unpack_f                            @ 081141a6 fff789fc
    movs r1,#0x0    @ 081141aa 0021
    ldr r0,[sp,#0x0]                         @ 081141ac 0098
    cmp r0,#0x1                              @ 081141ae 0128
    bhi LAB_081141b4                         @ 081141b0 00d8
    movs r1,#0x1    @ 081141b2 0121
LAB_081141b4:
    cmp r1,#0x0                              @ 081141b4 0029
    bne LAB_081141c6                         @ 081141b6 06d1
    movs r1,#0x0    @ 081141b8 0021
    ldr r0,[sp,#0x10]                        @ 081141ba 0498
    cmp r0,#0x1                              @ 081141bc 0128
    bhi LAB_081141c2                         @ 081141be 00d8
    movs r1,#0x1    @ 081141c0 0121
LAB_081141c2:
    cmp r1,#0x0                              @ 081141c2 0029
    beq LAB_081141ca                         @ 081141c4 01d0
LAB_081141c6:
    movs r0,#0x1    @ 081141c6 0120
    b LAB_081141d2                           @ 081141c8 03e0
LAB_081141ca:
    .hword 0x4668    @ 081141ca 6846
    adds r1,r4,#0x0    @ 081141cc 211c
    bl __fpcmp_parts_f                       @ 081141ce fff7c9fe
LAB_081141d2:
    add sp,#0x28                             @ 081141d2 0ab0
    pop {r4,pc}                              @ 081141d4 10bd
    .zero  0x2

@ Unpack the binary32 operands in r0 and r1. Return +1 for NaN or the ordering code from __fpcmp_parts_f. A nonpositive result satisfies the less-than-or-equal test.
compare_float_le:
    push {r4,lr}                             @ 081141d8 10b5
    sub sp,#0x28                             @ 081141da 8ab0
    str r0,[sp,#0x20]                        @ 081141dc 0890
    str r1,[sp,#0x24]                        @ 081141de 0991
    add r0,sp,#0x20                          @ 081141e0 08a8
    .hword 0x4669    @ 081141e2 6946
    bl __unpack_f                            @ 081141e4 fff76afc
    add r0,sp,#0x24                          @ 081141e8 09a8
    add r4,sp,#0x10                          @ 081141ea 04ac
    adds r1,r4,#0x0    @ 081141ec 211c
    bl __unpack_f                            @ 081141ee fff765fc
    movs r1,#0x0    @ 081141f2 0021
    ldr r0,[sp,#0x0]                         @ 081141f4 0098
    cmp r0,#0x1                              @ 081141f6 0128
    bhi LAB_081141fc                         @ 081141f8 00d8
    movs r1,#0x1    @ 081141fa 0121
LAB_081141fc:
    cmp r1,#0x0                              @ 081141fc 0029
    bne LAB_0811420e                         @ 081141fe 06d1
    movs r1,#0x0    @ 08114200 0021
    ldr r0,[sp,#0x10]                        @ 08114202 0498
    cmp r0,#0x1                              @ 08114204 0128
    bhi LAB_0811420a                         @ 08114206 00d8
    movs r1,#0x1    @ 08114208 0121
LAB_0811420a:
    cmp r1,#0x0                              @ 0811420a 0029
    beq LAB_08114212                         @ 0811420c 01d0
LAB_0811420e:
    movs r0,#0x1    @ 0811420e 0120
    b LAB_0811421a                           @ 08114210 03e0
LAB_08114212:
    .hword 0x4668    @ 08114212 6846
    adds r1,r4,#0x0    @ 08114214 211c
    bl __fpcmp_parts_f                       @ 08114216 fff7a5fe
LAB_0811421a:
    add sp,#0x28                             @ 0811421a 0ab0
    pop {r4,pc}                              @ 0811421c 10bd
    .zero  0x2

@ Convert the signed 32-bit integer in r0 to packed binary32 in r0. Return the exact encoding of the signed minimum directly. For other inputs, mark zero or normalize the magnitude from exponent 30, then call __pack_f.
__floatsisf:
    push {lr}                                @ 08114220 00b5
    sub sp,#0x10                             @ 08114222 84b0
    adds r1,r0,#0x0    @ 08114224 011c
    movs r0,#0x3    @ 08114226 0320
    str r0,[sp,#0x0]                         @ 08114228 0090
    lsrs r2,r1,#0x1f    @ 0811422a ca0f
    str r2,[sp,#0x4]                         @ 0811422c 0192
    cmp r1,#0x0                              @ 0811422e 0029
    bne LAB_08114238                         @ 08114230 02d1
    movs r0,#0x2    @ 08114232 0220
    str r0,[sp,#0x0]                         @ 08114234 0090
    b LAB_08114270                           @ 08114236 1be0
LAB_08114238:
    movs r0,#0x1e    @ 08114238 1e20
    str r0,[sp,#0x8]                         @ 0811423a 0290
    cmp r2,#0x0                              @ 0811423c 002a
    beq LAB_08114256                         @ 0811423e 0ad0
    movs r0,#0x80    @ 08114240 8020
    lsls r0,r0,#0x18    @ 08114242 0006
    cmp r1,r0                                @ 08114244 8142
    bne LAB_08114250                         @ 08114246 03d1
    ldr r0, lit_binary32_int32_min_word_424c @ 08114248 0048
    b LAB_08114276                           @ 0811424a 14e0
lit_binary32_int32_min_word_424c:
    .word  BINARY32_INT32_MIN_WORD        @ 0811424c 000000cf  Return the exact binary32 encoding of the signed 32-bit minimum.
LAB_08114250:
    rsbs r0,r1,#0    @ 08114250 4842
    str r0,[sp,#0xc]                         @ 08114252 0390
    b LAB_08114258                           @ 08114254 00e0
LAB_08114256:
    str r1,[sp,#0xc]                         @ 08114256 0391
LAB_08114258:
    ldr r2,[sp,#0xc]                         @ 08114258 039a
    ldr r3, lit_binary32_internal_unnormalized_limit_427c @ 0811425a 084b
    cmp r2,r3                                @ 0811425c 9a42
    bhi LAB_08114270                         @ 0811425e 07d8
    ldr r1,[sp,#0x8]                         @ 08114260 0299
LAB_08114262:
    lsls r0,r2,#0x1    @ 08114262 5000
    subs r1,#0x1    @ 08114264 0139
    adds r2,r0,#0x0    @ 08114266 021c
    cmp r0,r3                                @ 08114268 9842
    bls LAB_08114262                         @ 0811426a fad9
    str r1,[sp,#0x8]                         @ 0811426c 0291
    str r0,[sp,#0xc]                         @ 0811426e 0390
LAB_08114270:
    .hword 0x4668    @ 08114270 6846
    bl __pack_f                              @ 08114272 fff7c7fb
LAB_08114276:
    add sp,#0x10                             @ 08114276 04b0
    pop {pc}                                 @ 08114278 00bd
    .zero  0x2
lit_binary32_internal_unnormalized_limit_427c:
    .word  BINARY32_INTERNAL_UNNORMALIZED_LIMIT @ 0811427c ffffff3f  Shift the integer magnitude left until it exceeds the internal normalization limit.

@ Convert the packed binary32 word in r0 to a signed 32-bit integer in r0, truncating finite in-range values toward zero.
@ Return zero for NaN, zero, or a finite exponent below zero. Select a signed bound for infinity or an exponent above 30. For the remaining exponents, right-shift the significand by 30 minus the exponent and apply the input sign.
__fixsfsi:
    push {lr}                                @ 08114280 00b5
    sub sp,#0x14                             @ 08114282 85b0
    str r0,[sp,#0x10]                        @ 08114284 0490
    add r0,sp,#0x10                          @ 08114286 04a8
    .hword 0x4669    @ 08114288 6946
    bl __unpack_f                            @ 0811428a fff717fc
    movs r1,#0x0    @ 0811428e 0021
    ldr r0,[sp,#0x0]                         @ 08114290 0098
    cmp r0,#0x2                              @ 08114292 0228
    bne LAB_08114298                         @ 08114294 00d1
    movs r1,#0x1    @ 08114296 0121
LAB_08114298:
    cmp r1,#0x0                              @ 08114298 0029
    bne LAB_081142ca                         @ 0811429a 16d1
    movs r1,#0x0    @ 0811429c 0021
    cmp r0,#0x1                              @ 0811429e 0128
    bhi LAB_081142a4                         @ 081142a0 00d8
    movs r1,#0x1    @ 081142a2 0121
LAB_081142a4:
    cmp r1,#0x0                              @ 081142a4 0029
    bne LAB_081142ca                         @ 081142a6 10d1
    movs r1,#0x0    @ 081142a8 0021
    cmp r0,#0x4                              @ 081142aa 0428
    bne LAB_081142b0                         @ 081142ac 00d1
    movs r1,#0x1    @ 081142ae 0121
LAB_081142b0:
    cmp r1,#0x0                              @ 081142b0 0029
    beq LAB_081142c4                         @ 081142b2 07d0
LAB_081142b4:
    ldr r0,[sp,#0x4]                         @ 081142b4 0198
    ldr r1, lit_newlib_signed_long_max_42c0  @ 081142b6 0249
    cmp r0,#0x0                              @ 081142b8 0028
    beq LAB_081142e2                         @ 081142ba 12d0
    adds r1,#0x1    @ 081142bc 0131
    b LAB_081142e2                           @ 081142be 10e0
lit_newlib_signed_long_max_42c0:
    .word  NEWLIB_SIGNED_LONG_MAX         @ 081142c0 ffffff7f  Return this positive signed 32-bit bound directly, or add one for the negative bound.
LAB_081142c4:
    ldr r1,[sp,#0x8]                         @ 081142c4 0299
    cmp r1,#0x0                              @ 081142c6 0029
    bge LAB_081142ce                         @ 081142c8 01da
LAB_081142ca:
    movs r0,#0x0    @ 081142ca 0020
    b LAB_081142e4                           @ 081142cc 0ae0
LAB_081142ce:
    cmp r1,#0x1e                             @ 081142ce 1e29
    bgt LAB_081142b4                         @ 081142d0 f0dc
    movs r0,#0x1e    @ 081142d2 1e20
    subs r0,r0,r1    @ 081142d4 401a
    ldr r1,[sp,#0xc]                         @ 081142d6 0399
    lsrs r1,r0    @ 081142d8 c140
    ldr r0,[sp,#0x4]                         @ 081142da 0198
    cmp r0,#0x0                              @ 081142dc 0028
    beq LAB_081142e2                         @ 081142de 00d0
    rsbs r1,r1,#0    @ 081142e0 4942
LAB_081142e2:
    adds r0,r1,#0x0    @ 081142e2 081c
LAB_081142e4:
    add sp,#0x14                             @ 081142e4 05b0
    pop {pc}                                 @ 081142e6 00bd

@ Negate the packed binary32 word in r0 by unpacking it, toggling the parts sign, and packing the result with __pack_f.
__negsf2:
    push {lr}                                @ 081142e8 00b5
    sub sp,#0x14                             @ 081142ea 85b0
    str r0,[sp,#0x10]                        @ 081142ec 0490
    add r0,sp,#0x10                          @ 081142ee 04a8
    .hword 0x4669    @ 081142f0 6946
    bl __unpack_f                            @ 081142f2 fff7e3fb
    movs r1,#0x0    @ 081142f6 0021
    ldr r0,[sp,#0x4]                         @ 081142f8 0198
    cmp r0,#0x0                              @ 081142fa 0028
    bne LAB_08114300                         @ 081142fc 00d1
    movs r1,#0x1    @ 081142fe 0121
LAB_08114300:
    str r1,[sp,#0x4]                         @ 08114300 0191
    .hword 0x4668    @ 08114302 6846
    bl __pack_f                              @ 08114304 fff77efb
    add sp,#0x14                             @ 08114308 05b0
    pop {pc}                                 @ 0811430a 00bd

@ Build a binary32 parts record from kind in r0, sign in r1, exponent in r2, and significand in r3. Return the packed word from __pack_f in r0.
__make_fp:
    push {lr}                                @ 0811430c 00b5
    sub sp,#0x10                             @ 0811430e 84b0
    str r0,[sp,#0x0]                         @ 08114310 0090
    str r1,[sp,#0x4]                         @ 08114312 0191
    str r2,[sp,#0x8]                         @ 08114314 0292
    str r3,[sp,#0xc]                         @ 08114316 0393
    .hword 0x4668    @ 08114318 6846
    bl __pack_f                              @ 0811431a fff773fb
    add sp,#0x10                             @ 0811431e 04b0
    pop {pc}                                 @ 08114320 00bd
    .zero  0x2

@ Widen the packed binary32 operand in r0 to binary64. Unpack it and shift the internal significand left by 30 bits. Pass the resulting low word in r3 and high word on the stack to __make_dp with the kind, sign, and exponent. Return the packed high word in r0 and low word in r1.
__extendsfdf2:
    push {r4,r5,r6,lr}                       @ 08114324 70b5
    sub sp,#0x18                             @ 08114326 86b0
    str r0,[sp,#0x14]                        @ 08114328 0590
    add r0,sp,#0x14                          @ 0811432a 05a8
    add r1,sp,#0x4                           @ 0811432c 01a9
    bl __unpack_f                            @ 0811432e fff7c5fb
    ldr r0,[sp,#0x4]                         @ 08114332 0198
    ldr r1,[sp,#0x8]                         @ 08114334 0299
    ldr r2,[sp,#0xc]                         @ 08114336 039a
    ldr r3,[sp,#0x10]                        @ 08114338 049b
    movs r4,#0x0    @ 0811433a 0024
    lsrs r6,r3,#0x2    @ 0811433c 9e08
    lsls r5,r4,#0x1e    @ 0811433e a507
    adds r4,r6,#0x0    @ 08114340 341c
    orrs r4,r5    @ 08114342 2c43
    lsls r3,r3,#0x1e    @ 08114344 9b07
    str r4,[sp,#0x0]                         @ 08114346 0094
    bl __make_dp                             @ 08114348 fff726fb
    add sp,#0x18                             @ 0811434c 06b0
    pop {r4,r5,r6,pc}                        @ 0811434e 70bd

@ Logically shift the 64-bit integer in low/high word order in r0/r1 right by the count in r2. A zero count returns the pair as supplied. For counts 1 through 31, move the required bits across the word boundary. For counts 32 through 63, derive the low word from the former high word and clear the high word. Return the low word in r0 and high word in r1.
__lshrdi3:
    push {r4,r5,r6,lr}                       @ 08114350 70b5
    adds r6,r1,#0x0    @ 08114352 0e1c
    adds r5,r0,#0x0    @ 08114354 051c
    cmp r2,#0x0                              @ 08114356 002a
    beq LAB_08114380                         @ 08114358 12d0
    movs r0,#0x20    @ 0811435a 2020
    subs r0,r0,r2    @ 0811435c 801a
    cmp r0,#0x0                              @ 0811435e 0028
    bgt LAB_0811436c                         @ 08114360 04dc
    movs r4,#0x0    @ 08114362 0024
    rsbs r0,r0,#0    @ 08114364 4042
    adds r3,r6,#0x0    @ 08114366 331c
    lsrs r3,r0    @ 08114368 c340
    b LAB_0811437c                           @ 0811436a 07e0
LAB_0811436c:
    adds r1,r6,#0x0    @ 0811436c 311c
    lsls r1,r0    @ 0811436e 8140
    adds r4,r6,#0x0    @ 08114370 341c
    lsrs r4,r2    @ 08114372 d440
    adds r0,r5,#0x0    @ 08114374 281c
    lsrs r0,r2    @ 08114376 d040
    adds r3,r0,#0x0    @ 08114378 031c
    orrs r3,r1    @ 0811437a 0b43
LAB_0811437c:
    adds r1,r4,#0x0    @ 0811437c 211c
    adds r0,r3,#0x0    @ 0811437e 181c
LAB_08114380:
    pop {r4,r5,r6,pc}                        @ 08114380 70bd
    .zero  0x2

@ Negate the 64-bit integer in low/high word order in r0/r1. Negate both words and subtract one from the high word when the low word is nonzero. Return the low word in r0 and high word in r1.
__negdi2:
    push {r4,lr}                             @ 08114384 10b5
    rsbs r2,r0,#0    @ 08114386 4242
    adds r3,r2,#0x0    @ 08114388 131c
    rsbs r1,r1,#0    @ 0811438a 4942
    cmp r2,#0x0                              @ 0811438c 002a
    beq LAB_08114392                         @ 0811438e 00d0
    subs r1,#0x1    @ 08114390 0139
LAB_08114392:
    adds r4,r1,#0x0    @ 08114392 0c1c
    adds r1,r4,#0x0    @ 08114394 211c
    adds r0,r3,#0x0    @ 08114396 181c
    pop {r4,pc}                              @ 08114398 10bd
    .zero  0x6
sound_wave_pattern_bank_alt:
    @ Alternate channel-3 wave-data base and 39 sound-effect descriptors of 0x24 bytes. Each descriptor has eight stream pointer slots and one packed settings word.
    .word  0x00000000                     @ 081143a0 00000000
sound_effect_alt_record_00_stream_slot_1:
    .word  0x00000000                     @ 081143a4 00000000  Null byte-stream pointer for descriptor 00 slot 1.
sound_effect_alt_record_00_stream_slot_2:
    .word  0x00000000                     @ 081143a8 00000000  Null byte-stream pointer for descriptor 00 slot 2.
sound_effect_alt_record_00_stream_slot_3:
    .word  0x00000000                     @ 081143ac 00000000  Null byte-stream pointer for descriptor 00 slot 3.
    .word  sound_effect_alt_stream_00     @ 081143b0 a0491108
    .word  0x00000000                     @ 081143b4 00000000
    .word  0x00000000                     @ 081143b8 00000000
    .word  0x00000000                     @ 081143bc 00000000
sound_effect_alt_record_00_settings:
    .word  0x0b010808                     @ 081143c0 0808010b  Packed descriptor settings. The low byte is used for channel priority.
sound_effect_alt_record_01:
    .word  0x00000000                     @ 081143c4 00000000
    .word  0x00000000                     @ 081143c8 00000000
    .word  0x00000000                     @ 081143cc 00000000
    .word  0x00000000                     @ 081143d0 00000000
    .word  sound_effect_alt_stream_01     @ 081143d4 a7491108
    .word  0x00000000                     @ 081143d8 00000000
    .word  0x00000000                     @ 081143dc 00000000
    .word  0x00000000                     @ 081143e0 00000000
    .word  0x0b010808                     @ 081143e4 0808010b
sound_effect_alt_record_02:
    .word  0x00000000                     @ 081143e8 00000000
    .word  0x00000000                     @ 081143ec 00000000
    .word  0x00000000                     @ 081143f0 00000000
    .word  0x00000000                     @ 081143f4 00000000
    .word  sound_effect_alt_stream_02     @ 081143f8 ae491108
    .word  0x00000000                     @ 081143fc 00000000
    .word  0x00000000                     @ 08114400 00000000
    .word  0x00000000                     @ 08114404 00000000
    .word  0x0b010808                     @ 08114408 0808010b
sound_effect_alt_record_03:
    .word  0x00000000                     @ 0811440c 00000000
    .word  0x00000000                     @ 08114410 00000000
    .word  0x00000000                     @ 08114414 00000000
    .word  0x00000000                     @ 08114418 00000000
    .word  sound_effect_alt_stream_03     @ 0811441c b5491108
    .word  0x00000000                     @ 08114420 00000000
    .word  0x00000000                     @ 08114424 00000000
    .word  0x00000000                     @ 08114428 00000000
    .word  0x0b010808                     @ 0811442c 0808010b
sound_effect_alt_record_04:
    .word  0x00000000                     @ 08114430 00000000
    .word  0x00000000                     @ 08114434 00000000
    .word  0x00000000                     @ 08114438 00000000
    .word  0x00000000                     @ 0811443c 00000000
    .word  sound_effect_alt_stream_04     @ 08114440 bc491108
    .word  0x00000000                     @ 08114444 00000000
    .word  0x00000000                     @ 08114448 00000000
    .word  0x00000000                     @ 0811444c 00000000
    .word  0x0b010808                     @ 08114450 0808010b
sound_effect_alt_record_05:
    .word  0x00000000                     @ 08114454 00000000
    .word  0x00000000                     @ 08114458 00000000
    .word  0x00000000                     @ 0811445c 00000000
    .word  0x00000000                     @ 08114460 00000000
    .word  sound_effect_alt_stream_05     @ 08114464 c3491108
    .word  0x00000000                     @ 08114468 00000000
    .word  0x00000000                     @ 0811446c 00000000
    .word  0x00000000                     @ 08114470 00000000
    .word  0x0b010808                     @ 08114474 0808010b
sound_effect_alt_record_06:
    .word  0x00000000                     @ 08114478 00000000
    .word  0x00000000                     @ 0811447c 00000000
    .word  0x00000000                     @ 08114480 00000000
    .word  0x00000000                     @ 08114484 00000000
    .word  sound_effect_alt_stream_06     @ 08114488 ca491108
    .word  0x00000000                     @ 0811448c 00000000
    .word  0x00000000                     @ 08114490 00000000
    .word  0x00000000                     @ 08114494 00000000
    .word  0x0b010808                     @ 08114498 0808010b
sound_effect_alt_record_07:
    .word  0x00000000                     @ 0811449c 00000000
    .word  0x00000000                     @ 081144a0 00000000
    .word  0x00000000                     @ 081144a4 00000000
    .word  0x00000000                     @ 081144a8 00000000
    .word  sound_effect_alt_stream_07     @ 081144ac d1491108
    .word  0x00000000                     @ 081144b0 00000000
    .word  0x00000000                     @ 081144b4 00000000
    .word  0x00000000                     @ 081144b8 00000000
    .word  0x0b010808                     @ 081144bc 0808010b
sound_effect_alt_record_08:
    .word  0x00000000                     @ 081144c0 00000000
    .word  0x00000000                     @ 081144c4 00000000
    .word  0x00000000                     @ 081144c8 00000000
    .word  0x00000000                     @ 081144cc 00000000
    .word  sound_effect_alt_stream_08     @ 081144d0 d8491108
    .word  0x00000000                     @ 081144d4 00000000
    .word  0x00000000                     @ 081144d8 00000000
    .word  0x00000000                     @ 081144dc 00000000
    .word  0x0b010808                     @ 081144e0 0808010b
sound_effect_alt_record_09:
    .word  0x00000000                     @ 081144e4 00000000
    .word  0x00000000                     @ 081144e8 00000000
    .word  0x00000000                     @ 081144ec 00000000
    .word  0x00000000                     @ 081144f0 00000000
    .word  sound_effect_alt_stream_09     @ 081144f4 df491108
    .word  0x00000000                     @ 081144f8 00000000
    .word  0x00000000                     @ 081144fc 00000000
    .word  0x00000000                     @ 08114500 00000000
    .word  0x0b010808                     @ 08114504 0808010b
sound_effect_alt_record_10:
    .word  0x00000000                     @ 08114508 00000000
    .word  0x00000000                     @ 0811450c 00000000
    .word  0x00000000                     @ 08114510 00000000
    .word  0x00000000                     @ 08114514 00000000
    .word  sound_effect_alt_stream_10     @ 08114518 e6491108
    .word  0x00000000                     @ 0811451c 00000000
    .word  0x00000000                     @ 08114520 00000000
    .word  0x00000000                     @ 08114524 00000000
    .word  0x0b010808                     @ 08114528 0808010b
sound_effect_alt_record_11:
    .word  0x00000000                     @ 0811452c 00000000
    .word  0x00000000                     @ 08114530 00000000
    .word  0x00000000                     @ 08114534 00000000
    .word  0x00000000                     @ 08114538 00000000
    .word  sound_effect_alt_stream_11     @ 0811453c ed491108
    .word  0x00000000                     @ 08114540 00000000
    .word  0x00000000                     @ 08114544 00000000
    .word  0x00000000                     @ 08114548 00000000
    .word  0x0b010808                     @ 0811454c 0808010b
sound_effect_alt_record_12:
    .word  0x00000000                     @ 08114550 00000000
    .word  0x00000000                     @ 08114554 00000000
    .word  0x00000000                     @ 08114558 00000000
    .word  0x00000000                     @ 0811455c 00000000
    .word  sound_effect_alt_stream_12     @ 08114560 f4491108
    .word  0x00000000                     @ 08114564 00000000
    .word  0x00000000                     @ 08114568 00000000
    .word  0x00000000                     @ 0811456c 00000000
    .word  0x0b010808                     @ 08114570 0808010b
sound_effect_alt_record_13:
    .word  0x00000000                     @ 08114574 00000000
    .word  0x00000000                     @ 08114578 00000000
    .word  0x00000000                     @ 0811457c 00000000
    .word  0x00000000                     @ 08114580 00000000
    .word  sound_effect_alt_stream_13     @ 08114584 fb491108
    .word  0x00000000                     @ 08114588 00000000
    .word  0x00000000                     @ 0811458c 00000000
    .word  0x00000000                     @ 08114590 00000000
    .word  0x0b010808                     @ 08114594 0808010b
sound_effect_alt_record_14:
    .word  0x00000000                     @ 08114598 00000000
    .word  0x00000000                     @ 0811459c 00000000
    .word  0x00000000                     @ 081145a0 00000000
    .word  0x00000000                     @ 081145a4 00000000
    .word  sound_effect_alt_stream_14     @ 081145a8 024a1108
    .word  0x00000000                     @ 081145ac 00000000
    .word  0x00000000                     @ 081145b0 00000000
    .word  0x00000000                     @ 081145b4 00000000
    .word  0x0b010808                     @ 081145b8 0808010b
sound_effect_alt_record_15:
    .word  0x00000000                     @ 081145bc 00000000
    .word  0x00000000                     @ 081145c0 00000000
    .word  0x00000000                     @ 081145c4 00000000
    .word  0x00000000                     @ 081145c8 00000000
    .word  sound_effect_alt_stream_15     @ 081145cc 094a1108
    .word  0x00000000                     @ 081145d0 00000000
    .word  0x00000000                     @ 081145d4 00000000
    .word  0x00000000                     @ 081145d8 00000000
    .word  0x0b010808                     @ 081145dc 0808010b
sound_effect_alt_record_16:
    .word  0x00000000                     @ 081145e0 00000000
    .word  0x00000000                     @ 081145e4 00000000
    .word  0x00000000                     @ 081145e8 00000000
    .word  0x00000000                     @ 081145ec 00000000
    .word  sound_effect_alt_stream_16     @ 081145f0 104a1108
    .word  0x00000000                     @ 081145f4 00000000
    .word  0x00000000                     @ 081145f8 00000000
    .word  0x00000000                     @ 081145fc 00000000
    .word  0x0b010808                     @ 08114600 0808010b
sound_effect_alt_record_17:
    .word  0x00000000                     @ 08114604 00000000
    .word  0x00000000                     @ 08114608 00000000
    .word  0x00000000                     @ 0811460c 00000000
    .word  0x00000000                     @ 08114610 00000000
    .word  sound_effect_alt_stream_17     @ 08114614 174a1108
    .word  0x00000000                     @ 08114618 00000000
    .word  0x00000000                     @ 0811461c 00000000
    .word  0x00000000                     @ 08114620 00000000
    .word  0x0b010808                     @ 08114624 0808010b
sound_effect_alt_record_18:
    .word  0x00000000                     @ 08114628 00000000
    .word  0x00000000                     @ 0811462c 00000000
    .word  0x00000000                     @ 08114630 00000000
    .word  0x00000000                     @ 08114634 00000000
    .word  sound_effect_alt_stream_18     @ 08114638 1e4a1108
    .word  0x00000000                     @ 0811463c 00000000
    .word  0x00000000                     @ 08114640 00000000
    .word  0x00000000                     @ 08114644 00000000
    .word  0x0b010808                     @ 08114648 0808010b
sound_effect_alt_record_19:
    .word  0x00000000                     @ 0811464c 00000000
    .word  0x00000000                     @ 08114650 00000000
    .word  0x00000000                     @ 08114654 00000000
    .word  0x00000000                     @ 08114658 00000000
    .word  sound_effect_alt_stream_19     @ 0811465c 254a1108
    .word  0x00000000                     @ 08114660 00000000
    .word  0x00000000                     @ 08114664 00000000
    .word  0x00000000                     @ 08114668 00000000
    .word  0x0b010808                     @ 0811466c 0808010b
sound_effect_alt_record_20:
    .word  0x00000000                     @ 08114670 00000000
    .word  0x00000000                     @ 08114674 00000000
    .word  0x00000000                     @ 08114678 00000000
    .word  0x00000000                     @ 0811467c 00000000
    .word  sound_effect_alt_stream_20     @ 08114680 2c4a1108
    .word  0x00000000                     @ 08114684 00000000
    .word  0x00000000                     @ 08114688 00000000
    .word  0x00000000                     @ 0811468c 00000000
    .word  0x0b010808                     @ 08114690 0808010b
sound_effect_alt_record_21:
    .word  0x00000000                     @ 08114694 00000000
    .word  0x00000000                     @ 08114698 00000000
    .word  0x00000000                     @ 0811469c 00000000
    .word  0x00000000                     @ 081146a0 00000000
    .word  sound_effect_alt_stream_21     @ 081146a4 334a1108
    .word  0x00000000                     @ 081146a8 00000000
    .word  0x00000000                     @ 081146ac 00000000
    .word  0x00000000                     @ 081146b0 00000000
    .word  0x0b010808                     @ 081146b4 0808010b
sound_effect_alt_record_22:
    .word  0x00000000                     @ 081146b8 00000000
    .word  0x00000000                     @ 081146bc 00000000
    .word  0x00000000                     @ 081146c0 00000000
    .word  0x00000000                     @ 081146c4 00000000
    .word  sound_effect_alt_stream_22     @ 081146c8 3a4a1108
    .word  0x00000000                     @ 081146cc 00000000
    .word  0x00000000                     @ 081146d0 00000000
    .word  0x00000000                     @ 081146d4 00000000
    .word  0x0b010808                     @ 081146d8 0808010b
sound_effect_alt_record_23:
    .word  0x00000000                     @ 081146dc 00000000
    .word  0x00000000                     @ 081146e0 00000000
    .word  0x00000000                     @ 081146e4 00000000
    .word  0x00000000                     @ 081146e8 00000000
    .word  sound_effect_alt_stream_23     @ 081146ec 414a1108
    .word  0x00000000                     @ 081146f0 00000000
    .word  0x00000000                     @ 081146f4 00000000
    .word  0x00000000                     @ 081146f8 00000000
    .word  0x0b010808                     @ 081146fc 0808010b
sound_effect_alt_record_24:
    .word  0x00000000                     @ 08114700 00000000
    .word  0x00000000                     @ 08114704 00000000
    .word  0x00000000                     @ 08114708 00000000
    .word  0x00000000                     @ 0811470c 00000000
    .word  sound_effect_alt_stream_24     @ 08114710 484a1108
    .word  0x00000000                     @ 08114714 00000000
    .word  0x00000000                     @ 08114718 00000000
    .word  0x00000000                     @ 0811471c 00000000
    .word  0x0b010808                     @ 08114720 0808010b
sound_effect_alt_record_25:
    .word  0x00000000                     @ 08114724 00000000
    .word  0x00000000                     @ 08114728 00000000
    .word  0x00000000                     @ 0811472c 00000000
    .word  0x00000000                     @ 08114730 00000000
    .word  sound_effect_alt_stream_25     @ 08114734 4f4a1108
    .word  0x00000000                     @ 08114738 00000000
    .word  0x00000000                     @ 0811473c 00000000
    .word  0x00000000                     @ 08114740 00000000
    .word  0x0b010808                     @ 08114744 0808010b
sound_effect_alt_record_26:
    .word  0x00000000                     @ 08114748 00000000
    .word  0x00000000                     @ 0811474c 00000000
    .word  0x00000000                     @ 08114750 00000000
    .word  0x00000000                     @ 08114754 00000000
    .word  sound_effect_alt_stream_26     @ 08114758 564a1108
    .word  0x00000000                     @ 0811475c 00000000
    .word  0x00000000                     @ 08114760 00000000
    .word  0x00000000                     @ 08114764 00000000
    .word  0x0b010808                     @ 08114768 0808010b
sound_effect_alt_record_27:
    .word  0x00000000                     @ 0811476c 00000000
    .word  0x00000000                     @ 08114770 00000000
    .word  0x00000000                     @ 08114774 00000000
    .word  0x00000000                     @ 08114778 00000000
    .word  sound_effect_alt_stream_27     @ 0811477c 5d4a1108
    .word  0x00000000                     @ 08114780 00000000
    .word  0x00000000                     @ 08114784 00000000
    .word  0x00000000                     @ 08114788 00000000
    .word  0x0b020808                     @ 0811478c 0808020b
sound_effect_alt_record_28:
    .word  0x00000000                     @ 08114790 00000000
    .word  0x00000000                     @ 08114794 00000000
    .word  0x00000000                     @ 08114798 00000000
    .word  0x00000000                     @ 0811479c 00000000
    .word  sound_effect_alt_stream_28     @ 081147a0 644a1108
    .word  0x00000000                     @ 081147a4 00000000
    .word  0x00000000                     @ 081147a8 00000000
    .word  0x00000000                     @ 081147ac 00000000
    .word  0x0b010808                     @ 081147b0 0808010b
sound_effect_alt_record_29:
    .word  0x00000000                     @ 081147b4 00000000
    .word  0x00000000                     @ 081147b8 00000000
    .word  0x00000000                     @ 081147bc 00000000
    .word  0x00000000                     @ 081147c0 00000000
    .word  sound_effect_alt_stream_29     @ 081147c4 6b4a1108
    .word  0x00000000                     @ 081147c8 00000000
    .word  0x00000000                     @ 081147cc 00000000
    .word  0x00000000                     @ 081147d0 00000000
    .word  0x0b020808                     @ 081147d4 0808020b
sound_effect_alt_record_30:
    .word  0x00000000                     @ 081147d8 00000000
    .word  0x00000000                     @ 081147dc 00000000
    .word  0x00000000                     @ 081147e0 00000000
    .word  0x00000000                     @ 081147e4 00000000
    .word  sound_effect_alt_stream_30     @ 081147e8 724a1108
    .word  0x00000000                     @ 081147ec 00000000
    .word  0x00000000                     @ 081147f0 00000000
    .word  0x00000000                     @ 081147f4 00000000
    .word  0x0b010808                     @ 081147f8 0808010b
sound_effect_alt_record_31:
    .word  0x00000000                     @ 081147fc 00000000
    .word  0x00000000                     @ 08114800 00000000
    .word  0x00000000                     @ 08114804 00000000
    .word  0x00000000                     @ 08114808 00000000
    .word  sound_effect_alt_stream_31     @ 0811480c 794a1108
    .word  0x00000000                     @ 08114810 00000000
    .word  0x00000000                     @ 08114814 00000000
    .word  0x00000000                     @ 08114818 00000000
    .word  0x0b010808                     @ 0811481c 0808010b
sound_effect_alt_record_32:
    .word  0x00000000                     @ 08114820 00000000
    .word  0x00000000                     @ 08114824 00000000
    .word  0x00000000                     @ 08114828 00000000
    .word  0x00000000                     @ 0811482c 00000000
    .word  sound_effect_alt_stream_32     @ 08114830 804a1108
    .word  0x00000000                     @ 08114834 00000000
    .word  0x00000000                     @ 08114838 00000000
    .word  0x00000000                     @ 0811483c 00000000
    .word  0x0b010808                     @ 08114840 0808010b
sound_effect_alt_record_33:
    .word  0x00000000                     @ 08114844 00000000
    .word  0x00000000                     @ 08114848 00000000
    .word  0x00000000                     @ 0811484c 00000000
    .word  0x00000000                     @ 08114850 00000000
    .word  0x00000000                     @ 08114854 00000000
    .word  sound_effect_alt_stream_33     @ 08114858 23491108
    .word  0x00000000                     @ 0811485c 00000000
    .word  0x00000000                     @ 08114860 00000000
    .word  0x0b010408                     @ 08114864 0804010b
sound_effect_alt_record_34:
    .word  0x00000000                     @ 08114868 00000000
    .word  0x00000000                     @ 0811486c 00000000
    .word  0x00000000                     @ 08114870 00000000
    .word  0x00000000                     @ 08114874 00000000
    .word  sound_effect_alt_stream_34     @ 08114878 2a491108
    .word  0x00000000                     @ 0811487c 00000000
    .word  0x00000000                     @ 08114880 00000000
    .word  0x00000000                     @ 08114884 00000000
    .word  0x0b010808                     @ 08114888 0808010b
sound_effect_alt_record_35:
    .word  0x00000000                     @ 0811488c 00000000
    .word  0x00000000                     @ 08114890 00000000
    .word  0x00000000                     @ 08114894 00000000
    .word  0x00000000                     @ 08114898 00000000
    .word  sound_effect_alt_stream_35     @ 0811489c 31491108
    .word  0x00000000                     @ 081148a0 00000000
    .word  0x00000000                     @ 081148a4 00000000
    .word  0x00000000                     @ 081148a8 00000000
    .word  0x0b010808                     @ 081148ac 0808010b
sound_effect_alt_record_36:
    .word  0x00000000                     @ 081148b0 00000000
    .word  0x00000000                     @ 081148b4 00000000
    .word  0x00000000                     @ 081148b8 00000000
    .word  0x00000000                     @ 081148bc 00000000
    .word  0x00000000                     @ 081148c0 00000000
    .word  sound_effect_alt_stream_36     @ 081148c4 1c491108
    .word  0x00000000                     @ 081148c8 00000000
    .word  0x00000000                     @ 081148cc 00000000
    .word  0x0b010408                     @ 081148d0 0804010b
sound_effect_alt_record_37:
    .word  0x00000000                     @ 081148d4 00000000
    .word  0x00000000                     @ 081148d8 00000000
    .word  0x00000000                     @ 081148dc 00000000
    .word  sound_effect_alt_stream_37     @ 081148e0 3a491108
    .word  0x00000000                     @ 081148e4 00000000
    .word  0x00000000                     @ 081148e8 00000000
    .word  0x00000000                     @ 081148ec 00000000
    .word  0x00000000                     @ 081148f0 00000000
    .word  0x10011008                     @ 081148f4 08100110
sound_effect_alt_record_38:
    .word  0x00000000                     @ 081148f8 00000000
    .word  sound_effect_alt_stream_38     @ 081148fc 66491108
    .word  0x00000000                     @ 08114900 00000000
    .word  0x00000000                     @ 08114904 00000000
    .word  0x00000000                     @ 08114908 00000000
    .word  0x00000000                     @ 0811490c 00000000
    .word  0x00000000                     @ 08114910 00000000
    .word  0x00000000                     @ 08114914 00000000
    .word  0x10014008                     @ 08114918 08400110
sound_effect_alt_stream_36:
    @ Start of the alternate sound-effect byte streams. Pointer values address individual bytes.
    .incbin "roms/2343.gba", 0x11491c, 0x7  @ 0811491c
sound_effect_alt_stream_33:
    .incbin "roms/2343.gba", 0x114923, 0x7  @ 08114923
sound_effect_alt_stream_34:
    .incbin "roms/2343.gba", 0x11492a, 0x7  @ 0811492a
sound_effect_alt_stream_35:
    .incbin "roms/2343.gba", 0x114931, 0x9  @ 08114931
sound_effect_alt_stream_37:
    .incbin "roms/2343.gba", 0x11493a, 0x2c  @ 0811493a
sound_effect_alt_stream_38:
    .incbin "roms/2343.gba", 0x114966, 0x3a  @ 08114966
sound_effect_alt_stream_00:
    .incbin "roms/2343.gba", 0x1149a0, 0x7  @ 081149a0
sound_effect_alt_stream_01:
    .incbin "roms/2343.gba", 0x1149a7, 0x7  @ 081149a7
sound_effect_alt_stream_02:
    .incbin "roms/2343.gba", 0x1149ae, 0x7  @ 081149ae
sound_effect_alt_stream_03:
    .incbin "roms/2343.gba", 0x1149b5, 0x7  @ 081149b5
sound_effect_alt_stream_04:
    .incbin "roms/2343.gba", 0x1149bc, 0x7  @ 081149bc
sound_effect_alt_stream_05:
    .incbin "roms/2343.gba", 0x1149c3, 0x7  @ 081149c3
sound_effect_alt_stream_06:
    .incbin "roms/2343.gba", 0x1149ca, 0x7  @ 081149ca
sound_effect_alt_stream_07:
    .incbin "roms/2343.gba", 0x1149d1, 0x7  @ 081149d1
sound_effect_alt_stream_08:
    .incbin "roms/2343.gba", 0x1149d8, 0x7  @ 081149d8
sound_effect_alt_stream_09:
    .incbin "roms/2343.gba", 0x1149df, 0x7  @ 081149df
sound_effect_alt_stream_10:
    .incbin "roms/2343.gba", 0x1149e6, 0x7  @ 081149e6
sound_effect_alt_stream_11:
    .incbin "roms/2343.gba", 0x1149ed, 0x7  @ 081149ed
sound_effect_alt_stream_12:
    .incbin "roms/2343.gba", 0x1149f4, 0x7  @ 081149f4
sound_effect_alt_stream_13:
    .incbin "roms/2343.gba", 0x1149fb, 0x7  @ 081149fb
sound_effect_alt_stream_14:
    .incbin "roms/2343.gba", 0x114a02, 0x7  @ 08114a02
sound_effect_alt_stream_15:
    .incbin "roms/2343.gba", 0x114a09, 0x7  @ 08114a09
sound_effect_alt_stream_16:
    .incbin "roms/2343.gba", 0x114a10, 0x7  @ 08114a10
sound_effect_alt_stream_17:
    .incbin "roms/2343.gba", 0x114a17, 0x7  @ 08114a17
sound_effect_alt_stream_18:
    .incbin "roms/2343.gba", 0x114a1e, 0x7  @ 08114a1e
sound_effect_alt_stream_19:
    .incbin "roms/2343.gba", 0x114a25, 0x7  @ 08114a25
sound_effect_alt_stream_20:
    .incbin "roms/2343.gba", 0x114a2c, 0x7  @ 08114a2c
sound_effect_alt_stream_21:
    .incbin "roms/2343.gba", 0x114a33, 0x7  @ 08114a33
sound_effect_alt_stream_22:
    .incbin "roms/2343.gba", 0x114a3a, 0x7  @ 08114a3a
sound_effect_alt_stream_23:
    .incbin "roms/2343.gba", 0x114a41, 0x7  @ 08114a41
sound_effect_alt_stream_24:
    .incbin "roms/2343.gba", 0x114a48, 0x7  @ 08114a48
sound_effect_alt_stream_25:
    .incbin "roms/2343.gba", 0x114a4f, 0x7  @ 08114a4f
sound_effect_alt_stream_26:
    .incbin "roms/2343.gba", 0x114a56, 0x7  @ 08114a56
sound_effect_alt_stream_27:
    .incbin "roms/2343.gba", 0x114a5d, 0x7  @ 08114a5d
sound_effect_alt_stream_28:
    .incbin "roms/2343.gba", 0x114a64, 0x7  @ 08114a64
sound_effect_alt_stream_29:
    .incbin "roms/2343.gba", 0x114a6b, 0x7  @ 08114a6b
sound_effect_alt_stream_30:
    .incbin "roms/2343.gba", 0x114a72, 0x7  @ 08114a72
sound_effect_alt_stream_31:
    .incbin "roms/2343.gba", 0x114a79, 0x7  @ 08114a79
sound_effect_alt_stream_32:
    .incbin "roms/2343.gba", 0x114a80, 0x7  @ 08114a80
    .zero  0x9
sound_sample_pointer_table_alt:
    @ Thirty-six alternate ROM sample header pointers. Entries address the sample header ahead of its local ROM payload.
    .word  sound_sample_bank_alt          @ 08114a90 204b1108
    .word  sound_sample_bank_alt + 0x2b9c @ 08114a94 bc761108
    .word  sound_sample_bank_alt + 0x7d98 @ 08114a98 b8c81108
    .word  sound_sample_bank_alt + 0xbc54 @ 08114a9c 74071208
    .word  sound_sample_bank_alt + 0xe2a4 @ 08114aa0 c42d1208
    .word  sound_sample_bank_alt + 0x11bb8 @ 08114aa4 d8661208
    .word  sound_sample_bank_alt + 0x14840 @ 08114aa8 60931208
    .word  sound_sample_bank_alt + 0x1662c @ 08114aac 4cb11208
    .word  sound_sample_bank_alt + 0x172cc @ 08114ab0 ecbd1208
    .word  sound_sample_bank_alt + 0x1a0b0 @ 08114ab4 d0eb1208
    .word  sound_sample_bank_alt + 0x1c264 @ 08114ab8 840d1308
    .word  sound_sample_bank_alt + 0x1f688 @ 08114abc a8411308
    .word  sound_sample_bank_alt + 0x22e04 @ 08114ac0 24791308
    .word  sound_sample_bank_alt + 0x260d0 @ 08114ac4 f0ab1308
    .word  sound_sample_bank_alt + 0x29e6c @ 08114ac8 8ce91308
    .word  sound_sample_bank_alt + 0x2bca8 @ 08114acc c8071408
    .word  sound_sample_bank_alt + 0x31f70 @ 08114ad0 906a1408
    .word  sound_sample_bank_alt + 0x37090 @ 08114ad4 b0bb1408
    .word  sound_sample_bank_alt + 0x38820 @ 08114ad8 40d31408
    .word  sound_sample_bank_alt + 0x3ba04 @ 08114adc 24051508
    .word  sound_sample_bank_alt + 0x3fcb4 @ 08114ae0 d4471508
    .word  sound_sample_bank_alt + 0x40fb0 @ 08114ae4 d05a1508
    .word  sound_sample_bank_alt + 0x430ec @ 08114ae8 0c7c1508
    .word  sound_sample_bank_alt + 0x4cf6c @ 08114aec 8c1a1608
    .word  sound_sample_bank_alt + 0x556fc @ 08114af0 1ca21608
    .word  sound_sample_bank_alt + 0x55c00 @ 08114af4 20a71608
    .word  sound_sample_bank_alt + 0x57344 @ 08114af8 64be1608
    .word  sound_sample_bank_alt + 0x5a400 @ 08114afc 20ef1608
    .word  sound_sample_bank_alt + 0x62680 @ 08114b00 a0711708
    .word  sound_sample_bank_alt + 0x69f30 @ 08114b04 50ea1708
    .word  sound_sample_bank_alt + 0x6bae4 @ 08114b08 04061808
    .word  sound_sample_bank_alt + 0x6fea4 @ 08114b0c c4491808
    .word  sound_sample_bank_alt + 0x77050 @ 08114b10 70bb1808
    .word  sound_sample_bank_alt + 0x79e88 @ 08114b14 a8e91808
    .word  sound_sample_bank_alt + 0x7a1cc @ 08114b18 ecec1808
    .word  sound_sample_bank_alt + 0x7c404 @ 08114b1c 240f1908
sound_sample_bank_alt:
    @ Alternate PCM sample bank. Each header contains a base playback step, byte length, and signed loop offset. Here every loop offset is -1.
    .word  0x00000800                     @ 08114b20 00080000  Base playback step before engine rate and pitch scaling.
    .word  0x00002b8e                     @ 08114b24 8e2b0000  Byte count of the signed PCM payload. The count excludes the header and any alignment bytes.
    .word  0xffffffff                     @ 08114b28 ffffffff  Signed loop offset. A negative value disables the forward loop.
sound_sample_alt_00_pcm:
    .incbin "roms/2343.gba", 0x114b2c, 0x2b8e  @ 08114b2c sha256=2b2071a55c67f2ab5e699194d1dc7abe4dcf5a3ff78eb66d2eb6eb6d4e562f07
    .zero  0x2
sound_sample_alt_01_header:
    .word  0x00000800                     @ 081176bc 00080000
    .word  0x000051ee                     @ 081176c0 ee510000
    .word  0xffffffff                     @ 081176c4 ffffffff
sound_sample_alt_01_pcm:
    .incbin "roms/2343.gba", 0x1176c8, 0x51ee  @ 081176c8 sha256=e7d7df01f4d652a76cedc8917f59cc65f52b04c97ddf1182cb08ee3691b38953
    .zero  0x2
sound_sample_alt_02_header:
    .word  0x00000800                     @ 0811c8b8 00080000
    .word  0x00003ead                     @ 0811c8bc ad3e0000
    .word  0xffffffff                     @ 0811c8c0 ffffffff
sound_sample_alt_02_pcm:
    .incbin "roms/2343.gba", 0x11c8c4, 0x3ead  @ 0811c8c4 sha256=b97f9f506cacb610580a6aa846c8570342198d6242d40c00c722f8f958823bbb
    .zero  0x3
sound_sample_alt_03_header:
    .word  0x00000800                     @ 08120774 00080000
    .word  0x00002644                     @ 08120778 44260000
    .word  0xffffffff                     @ 0812077c ffffffff
sound_sample_alt_03_pcm:
    .incbin "roms/2343.gba", 0x120780, 0x2644  @ 08120780 sha256=b144e45776ba5bb7583f35e9856cb18caa759519a2a7e9a4875cc729dcb0351b
sound_sample_alt_04_header:
    .word  0x00000800                     @ 08122dc4 00080000
    .word  0x00003907                     @ 08122dc8 07390000
    .word  0xffffffff                     @ 08122dcc ffffffff
sound_sample_alt_04_pcm:
    .incbin "roms/2343.gba", 0x122dd0, 0x3907  @ 08122dd0 sha256=5fe3b1bd3a75b96167a67539a06e21f147fa833f0eae91f465f5ad8014582b9b
    .zero  0x1
sound_sample_alt_05_header:
    .word  0x00000800                     @ 081266d8 00080000
    .word  0x00002c7b                     @ 081266dc 7b2c0000
    .word  0xffffffff                     @ 081266e0 ffffffff
sound_sample_alt_05_pcm:
    .incbin "roms/2343.gba", 0x1266e4, 0x2c7b  @ 081266e4 sha256=78752cdd51700bfb439cb42335221965b5bd58d714e4f7af5d9ac1904c19ec3c
    .zero  0x1
sound_sample_alt_06_header:
    .word  0x00000800                     @ 08129360 00080000
    .word  0x00001de0                     @ 08129364 e01d0000
    .word  0xffffffff                     @ 08129368 ffffffff
sound_sample_alt_06_pcm:
    .incbin "roms/2343.gba", 0x12936c, 0x1de0  @ 0812936c sha256=98fc70163a26d2c93e94f8a778e4a8c8381cce3d72f4c77189e401c0da60c48a
sound_sample_alt_07_header:
    .word  0x00000800                     @ 0812b14c 00080000
    .word  0x00000c91                     @ 0812b150 910c0000
    .word  0xffffffff                     @ 0812b154 ffffffff
sound_sample_alt_07_pcm:
    .incbin "roms/2343.gba", 0x12b158, 0xc91  @ 0812b158 sha256=1b6dfc65d3cda6820a812081e78ed49059843c76a30a3693bae286e96348b95d
    .zero  0x3
sound_sample_alt_08_header:
    .word  0x00000800                     @ 0812bdec 00080000
    .word  0x00002dd7                     @ 0812bdf0 d72d0000
    .word  0xffffffff                     @ 0812bdf4 ffffffff
sound_sample_alt_08_pcm:
    .incbin "roms/2343.gba", 0x12bdf8, 0x2dd7  @ 0812bdf8 sha256=7e21c7ba06af4eef858c9a5d40ffd0ff28958aaa6dadea7bb4be746612bd7904
    .zero  0x1
sound_sample_alt_09_header:
    .word  0x00000800                     @ 0812ebd0 00080000
    .word  0x000021a8                     @ 0812ebd4 a8210000
    .word  0xffffffff                     @ 0812ebd8 ffffffff
sound_sample_alt_09_pcm:
    .incbin "roms/2343.gba", 0x12ebdc, 0x21a8  @ 0812ebdc sha256=42a2add4af9e60c87c7ed0e20de39272728b84fc9bc72d27961620198f42436c
sound_sample_alt_10_header:
    .word  0x00000800                     @ 08130d84 00080000
    .word  0x00003417                     @ 08130d88 17340000
    .word  0xffffffff                     @ 08130d8c ffffffff
sound_sample_alt_10_pcm:
    .incbin "roms/2343.gba", 0x130d90, 0x3417  @ 08130d90 sha256=f26e411b6c950d8adb04939ab904020651650bdb2cdd6bd210dc845ddef75efc
    .zero  0x1
sound_sample_alt_11_header:
    .word  0x00000800                     @ 081341a8 00080000
    .word  0x0000376f                     @ 081341ac 6f370000
    .word  0xffffffff                     @ 081341b0 ffffffff
sound_sample_alt_11_pcm:
    .incbin "roms/2343.gba", 0x1341b4, 0x376f  @ 081341b4 sha256=acb8690daa6bce63ab2a7411baa6e8f8038e5134f128a42c21b8783ce3f4d80e
    .zero  0x1
sound_sample_alt_12_header:
    .word  0x00000800                     @ 08137924 00080000
    .word  0x000032bf                     @ 08137928 bf320000
    .word  0xffffffff                     @ 0813792c ffffffff
sound_sample_alt_12_pcm:
    .incbin "roms/2343.gba", 0x137930, 0x32bf  @ 08137930 sha256=098d274a011dcf20ae50427a71b5b3feb773177bbb513f2f41041a1519372d48
    .zero  0x1
sound_sample_alt_13_header:
    .word  0x00000800                     @ 0813abf0 00080000
    .word  0x00003d8e                     @ 0813abf4 8e3d0000
    .word  0xffffffff                     @ 0813abf8 ffffffff
sound_sample_alt_13_pcm:
    .incbin "roms/2343.gba", 0x13abfc, 0x3d8e  @ 0813abfc sha256=ec919a84d868370516ec0a19e89a7acb44f5f2d2f987cee55f1f24480d85e3b6
    .zero  0x2
sound_sample_alt_14_header:
    .word  0x00000800                     @ 0813e98c 00080000
    .word  0x00001e2f                     @ 0813e990 2f1e0000
    .word  0xffffffff                     @ 0813e994 ffffffff
sound_sample_alt_14_pcm:
    .incbin "roms/2343.gba", 0x13e998, 0x1e2f  @ 0813e998 sha256=c395cfa9e67e88ded96e0cb2fd0b4784f605c344b85cb9a18d8e3602d1162af9
    .zero  0x1
sound_sample_alt_15_header:
    .word  0x00000800                     @ 081407c8 00080000
    .word  0x000062b9                     @ 081407cc b9620000
    .word  0xffffffff                     @ 081407d0 ffffffff
sound_sample_alt_15_pcm:
    .incbin "roms/2343.gba", 0x1407d4, 0x62b9  @ 081407d4 sha256=4d3456a01c5139f36c45324cb021d4962166419bb492b8d186ed52cf3bbccfec
    .zero  0x3
sound_sample_alt_16_header:
    .word  0x00000800                     @ 08146a90 00080000
    .word  0x00005113                     @ 08146a94 13510000
    .word  0xffffffff                     @ 08146a98 ffffffff
sound_sample_alt_16_pcm:
    .incbin "roms/2343.gba", 0x146a9c, 0x5113  @ 08146a9c sha256=26b7ed59e19459d6857fb02155d02abd6ff42dcfd59e1c9f889f6a5f05e5d717
    .zero  0x1
sound_sample_alt_17_header:
    .word  0x00000800                     @ 0814bbb0 00080000
    .word  0x00001781                     @ 0814bbb4 81170000
    .word  0xffffffff                     @ 0814bbb8 ffffffff
sound_sample_alt_17_pcm:
    .incbin "roms/2343.gba", 0x14bbbc, 0x1781  @ 0814bbbc sha256=1eb20bc1bf8201669f235c21cb3f2ff5a400620f7664ce1b53a805618c45d67c
    .zero  0x3
sound_sample_alt_18_header:
    .word  0x00000800                     @ 0814d340 00080000
    .word  0x000031d8                     @ 0814d344 d8310000
    .word  0xffffffff                     @ 0814d348 ffffffff
sound_sample_alt_18_pcm:
    .incbin "roms/2343.gba", 0x14d34c, 0x31d8  @ 0814d34c sha256=fe8219dcc393ffc4f941b1fb9478ca8de727f1b1e3a8192bb47dc2e1ab7ea939
sound_sample_alt_19_header:
    .word  0x00000800                     @ 08150524 00080000
    .word  0x000042a3                     @ 08150528 a3420000
    .word  0xffffffff                     @ 0815052c ffffffff
sound_sample_alt_19_pcm:
    .incbin "roms/2343.gba", 0x150530, 0x42a3  @ 08150530 sha256=e8f434cdeef6037978f88740d15dcac451b5dfd7db8cc988df48e69c6cdd24a3
    .zero  0x1
sound_sample_alt_20_header:
    .word  0x00000800                     @ 081547d4 00080000
    .word  0x000012f0                     @ 081547d8 f0120000
    .word  0xffffffff                     @ 081547dc ffffffff
sound_sample_alt_20_pcm:
    .incbin "roms/2343.gba", 0x1547e0, 0x12f0  @ 081547e0 sha256=1d271d6248b15490aa992b58ad7256584ad86996ee4889fb4480c784d8f7d0c3
sound_sample_alt_21_header:
    .word  0x00000800                     @ 08155ad0 00080000
    .word  0x0000212e                     @ 08155ad4 2e210000
    .word  0xffffffff                     @ 08155ad8 ffffffff
sound_sample_alt_21_pcm:
    .incbin "roms/2343.gba", 0x155adc, 0x212e  @ 08155adc sha256=7afa49a4b2dca3cd895097db2806d5800e08d4c9e2f71c2fcf8c0a003b7e00a3
    .zero  0x2
sound_sample_alt_22_header:
    .word  0x00000863                     @ 08157c0c 63080000
    .word  0x00009e74                     @ 08157c10 749e0000
    .word  0xffffffff                     @ 08157c14 ffffffff
sound_sample_alt_22_pcm:
    .incbin "roms/2343.gba", 0x157c18, 0x9e74  @ 08157c18 sha256=2eb67e0eddf6795eefb104de8bf1a6d58f18db3083b677216bb616e2e2e3f273
sound_sample_alt_23_header:
    .word  0x00000863                     @ 08161a8c 63080000
    .word  0x00008784                     @ 08161a90 84870000
    .word  0xffffffff                     @ 08161a94 ffffffff
sound_sample_alt_23_pcm:
    .incbin "roms/2343.gba", 0x161a98, 0x8784  @ 08161a98 sha256=060e6da9d709b81351c5dedf61669b5ec62ab8f2980b7d2c444e5552cbf9a761
sound_sample_alt_24_header:
    .word  0x00000863                     @ 0816a21c 63080000
    .word  0x000004f6                     @ 0816a220 f6040000
    .word  0xffffffff                     @ 0816a224 ffffffff
sound_sample_alt_24_pcm:
    .incbin "roms/2343.gba", 0x16a228, 0x4f6  @ 0816a228 sha256=cac368373e84a94497ec9143959a66d096c5be0223fbefe044bf68a0faf9ea1d
    .zero  0x2
sound_sample_alt_25_header:
    .word  0x00000863                     @ 0816a720 63080000
    .word  0x00001735                     @ 0816a724 35170000
    .word  0xffffffff                     @ 0816a728 ffffffff
sound_sample_alt_25_pcm:
    .incbin "roms/2343.gba", 0x16a72c, 0x1735  @ 0816a72c sha256=268b9865dd8f3b80865a0d91eb6ca539459516ab6a0cb24c77c2d8dc8cc33e2a
    .zero  0x3
sound_sample_alt_26_header:
    .word  0x00000863                     @ 0816be64 63080000
    .word  0x000030af                     @ 0816be68 af300000
    .word  0xffffffff                     @ 0816be6c ffffffff
sound_sample_alt_26_pcm:
    .incbin "roms/2343.gba", 0x16be70, 0x30af  @ 0816be70 sha256=11d5beeb9fbe86bb3c762f8eb4f18c25b40e4fb6f026976e4b5c0f3c28dd9367
    .zero  0x1
sound_sample_alt_27_header:
    .word  0x00000863                     @ 0816ef20 63080000
    .word  0x00008272                     @ 0816ef24 72820000
    .word  0xffffffff                     @ 0816ef28 ffffffff
sound_sample_alt_27_pcm:
    .incbin "roms/2343.gba", 0x16ef2c, 0x8272  @ 0816ef2c sha256=c70e6a3a54634511f34d4dcbdd7d2540969e963dfa3cd4781459dba1c7a1a883
    .zero  0x2
sound_sample_alt_28_header:
    .word  0x00000863                     @ 081771a0 63080000
    .word  0x000078a2                     @ 081771a4 a2780000
    .word  0xffffffff                     @ 081771a8 ffffffff
sound_sample_alt_28_pcm:
    .incbin "roms/2343.gba", 0x1771ac, 0x78a2  @ 081771ac sha256=cbbeb85e721d18c387af1bb90dc6869c4f1a90dd3fc8efc054a7fe1e44ed956e
    .zero  0x2
sound_sample_alt_29_header:
    .word  0x00000863                     @ 0817ea50 63080000
    .word  0x00001ba5                     @ 0817ea54 a51b0000
    .word  0xffffffff                     @ 0817ea58 ffffffff
sound_sample_alt_29_pcm:
    .incbin "roms/2343.gba", 0x17ea5c, 0x1ba5  @ 0817ea5c sha256=956b88e2176b4796ddb126cf7e5270d6fa98910bc76d0a182b68b6e72d83e39f
    .zero  0x3
sound_sample_alt_30_header:
    .word  0x00000863                     @ 08180604 63080000
    .word  0x000043b3                     @ 08180608 b3430000
    .word  0xffffffff                     @ 0818060c ffffffff
sound_sample_alt_30_pcm:
    .incbin "roms/2343.gba", 0x180610, 0x43b3  @ 08180610 sha256=d2d86fa911b4147248c128ff2eda772b9cb2cf2455006c4511bd31f4aaa17b00
    .zero  0x1
sound_sample_alt_31_header:
    .word  0x00000c00                     @ 081849c4 000c0000
    .word  0x0000719f                     @ 081849c8 9f710000
    .word  0xffffffff                     @ 081849cc ffffffff
sound_sample_alt_31_pcm:
    .incbin "roms/2343.gba", 0x1849d0, 0x719f  @ 081849d0 sha256=fa9946e66fde0f7e85adaf9be5cbf8fa66025c55e7b0feec0b0481f631f8afdf
    .zero  0x1
sound_sample_alt_32_header:
    .word  0x00000863                     @ 0818bb70 63080000
    .word  0x00002e29                     @ 0818bb74 292e0000
    .word  0xffffffff                     @ 0818bb78 ffffffff
sound_sample_alt_32_pcm:
    .incbin "roms/2343.gba", 0x18bb7c, 0x2e29  @ 0818bb7c sha256=f9801e5bc3018e93c1514b627f7a6f706064beccea6640fa719337e2f67eae5a
    .zero  0x3
sound_sample_alt_33_header:
    .word  0x00000800                     @ 0818e9a8 00080000
    .word  0x00000337                     @ 0818e9ac 37030000
    .word  0xffffffff                     @ 0818e9b0 ffffffff
sound_sample_alt_33_pcm:
    .incbin "roms/2343.gba", 0x18e9b4, 0x337  @ 0818e9b4 sha256=27d5c276858964e275771edbb0f0726988077d80f589a23161cb8c92a1166dd7
    .zero  0x1
sound_sample_alt_34_header:
    .word  0x00000800                     @ 0818ecec 00080000
    .word  0x00002229                     @ 0818ecf0 29220000
    .word  0xffffffff                     @ 0818ecf4 ffffffff
sound_sample_alt_34_pcm:
    .incbin "roms/2343.gba", 0x18ecf8, 0x2229  @ 0818ecf8 sha256=04e537fac745e25767b5ed83f75b72558533044746c5defb31fb80c0da520cf6
    .zero  0x3
sound_sample_alt_35_header:
    .word  0x00000800                     @ 08190f24 00080000
    .word  0x00003246                     @ 08190f28 46320000
    .word  0xffffffff                     @ 08190f2c ffffffff
sound_sample_alt_35_pcm:
    .incbin "roms/2343.gba", 0x190f30, 0x3246  @ 08190f30 sha256=f48791a3594833ab0707956d5da73dbeda1374537c5c2524ecfd4763e1cd00ed
    .zero  0xa
sound_sequence_set_records:
    @ Primary sound sequence sets. Each 0x24-byte record stores a byte-stream pointer followed by 16 unsigned channel start offsets relative to that stream.
    .word  sound_sequence_set_00_stream   @ 08194180 e0441908
sound_sequence_set_00_channel_offsets:
    .hword 0x0000                         @ 08194184 0000
sound_sequence_set_00_channel_1_offset:
    .hword 0x000e                         @ 08194186 0e00
    .hword 0x0014                         @ 08194188 1400
    .hword 0x001a                         @ 0819418a 1a00
    .hword 0x0020                         @ 0819418c 2000
    .hword 0x00db                         @ 0819418e db00
    .hword 0x0325                         @ 08194190 2503
    .hword 0x0831                         @ 08194192 3108
    .hword 0x09fb                         @ 08194194 fb09
    .hword 0x0f07                         @ 08194196 070f
    .hword 0x1193                         @ 08194198 9311
    .hword 0x1199                         @ 0819419a 9911
    .hword 0x119f                         @ 0819419c 9f11
    .hword 0x11a5                         @ 0819419e a511
    .hword 0x11ab                         @ 081941a0 ab11
    .hword 0x11ab                         @ 081941a2 ab11
sound_sequence_set_01_record:
    .word  sound_sequence_set_01_stream   @ 081941a4 8d561908
    .hword 0x0000                         @ 081941a8 0000
    .hword 0x0007                         @ 081941aa 0700
    .hword 0x000e                         @ 081941ac 0e00
    .hword 0x003f                         @ 081941ae 3f00
    .hword 0x0015                         @ 081941b0 1500
    .hword 0x0031                         @ 081941b2 3100
    .hword 0x003f                         @ 081941b4 3f00
    .hword 0x003f                         @ 081941b6 3f00
    .hword 0x003f                         @ 081941b8 3f00
    .hword 0x003f                         @ 081941ba 3f00
    .hword 0x003f                         @ 081941bc 3f00
    .hword 0x003f                         @ 081941be 3f00
    .hword 0x003f                         @ 081941c0 3f00
    .hword 0x003f                         @ 081941c2 3f00
    .hword 0x003f                         @ 081941c4 3f00
    .hword 0x003f                         @ 081941c6 3f00
sound_sequence_set_02_record:
    .word  sound_sequence_set_02_stream   @ 081941c8 ce561908
    .hword 0x0000                         @ 081941cc 0000
    .hword 0x0007                         @ 081941ce 0700
    .hword 0x000e                         @ 081941d0 0e00
    .hword 0x003b                         @ 081941d2 3b00
    .hword 0x0015                         @ 081941d4 1500
    .hword 0x002d                         @ 081941d6 2d00
    .hword 0x003b                         @ 081941d8 3b00
    .hword 0x003b                         @ 081941da 3b00
    .hword 0x003b                         @ 081941dc 3b00
    .hword 0x003b                         @ 081941de 3b00
    .hword 0x003b                         @ 081941e0 3b00
    .hword 0x003b                         @ 081941e2 3b00
    .hword 0x003b                         @ 081941e4 3b00
    .hword 0x003b                         @ 081941e6 3b00
    .hword 0x003b                         @ 081941e8 3b00
    .hword 0x003b                         @ 081941ea 3b00
sound_sequence_set_03_record:
    .word  sound_sequence_set_03_stream   @ 081941ec 0b571908
    .hword 0x0000                         @ 081941f0 0000
    .hword 0x0007                         @ 081941f2 0700
    .hword 0x000e                         @ 081941f4 0e00
    .hword 0x003b                         @ 081941f6 3b00
    .hword 0x0015                         @ 081941f8 1500
    .hword 0x002d                         @ 081941fa 2d00
    .hword 0x003b                         @ 081941fc 3b00
    .hword 0x003b                         @ 081941fe 3b00
    .hword 0x003b                         @ 08194200 3b00
    .hword 0x003b                         @ 08194202 3b00
    .hword 0x003b                         @ 08194204 3b00
    .hword 0x003b                         @ 08194206 3b00
    .hword 0x003b                         @ 08194208 3b00
    .hword 0x003b                         @ 0819420a 3b00
    .hword 0x003b                         @ 0819420c 3b00
    .hword 0x003b                         @ 0819420e 3b00
sound_sequence_set_04_record:
    .word  sound_sequence_set_04_stream   @ 08194210 48571908
    .hword 0x0000                         @ 08194214 0000
    .hword 0x0008                         @ 08194216 0800
    .hword 0x000e                         @ 08194218 0e00
    .hword 0x014c                         @ 0819421a 4c01
    .hword 0x0690                         @ 0819421c 9006
    .hword 0x0c38                         @ 0819421e 380c
    .hword 0x0ddc                         @ 08194220 dc0d
    .hword 0x0f64                         @ 08194222 640f
    .hword 0x124d                         @ 08194224 4d12
    .hword 0x1436                         @ 08194226 3614
    .hword 0x153f                         @ 08194228 3f15
    .hword 0x16c7                         @ 0819422a c716
    .hword 0x18a0                         @ 0819422c a018
    .hword 0x19b0                         @ 0819422e b019
    .hword 0x19b0                         @ 08194230 b019
    .hword 0x19b0                         @ 08194232 b019
sound_sequence_set_05_record:
    .word  sound_sequence_set_05_stream   @ 08194234 fa701908
    .hword 0x0000                         @ 08194238 0000
    .hword 0x2ab7                         @ 0819423a b72a
    .hword 0x2ab7                         @ 0819423c b72a
    .hword 0x0009                         @ 0819423e 0900
    .hword 0x04b1                         @ 08194240 b104
    .hword 0x0c96                         @ 08194242 960c
    .hword 0x1104                         @ 08194244 0411
    .hword 0x17e7                         @ 08194246 e717
    .hword 0x1cbf                         @ 08194248 bf1c
    .hword 0x1f04                         @ 0819424a 041f
    .hword 0x20d9                         @ 0819424c d920
    .hword 0x2554                         @ 0819424e 5425
    .hword 0x261f                         @ 08194250 1f26
    .hword 0x2679                         @ 08194252 7926
    .hword 0x2ab7                         @ 08194254 b72a
    .hword 0x2ab7                         @ 08194256 b72a
sound_sequence_set_06_record:
    .word  sound_sequence_set_06_stream   @ 08194258 b39b1908
    .hword 0x0000                         @ 0819425c 0000
    .hword 0x000e                         @ 0819425e 0e00
    .hword 0x0014                         @ 08194260 1400
    .hword 0x0280                         @ 08194262 8002
    .hword 0x0468                         @ 08194264 6804
    .hword 0x0834                         @ 08194266 3408
    .hword 0x0c30                         @ 08194268 300c
    .hword 0x0f4e                         @ 0819426a 4e0f
    .hword 0x12e2                         @ 0819426c e212
    .hword 0x16b1                         @ 0819426e b116
    .hword 0x1cb8                         @ 08194270 b81c
    .hword 0x1e04                         @ 08194272 041e
    .hword 0x1eb9                         @ 08194274 b91e
    .hword 0x1ebf                         @ 08194276 bf1e
    .hword 0x20c3                         @ 08194278 c320
    .hword 0x20c3                         @ 0819427a c320
sound_sequence_set_07_record:
    .word  sound_sequence_set_07_stream   @ 0819427c 78bc1908
    .hword 0x0000                         @ 08194280 0000
    .hword 0x0151                         @ 08194282 5101
    .hword 0x02a0                         @ 08194284 a002
    .hword 0x03a5                         @ 08194286 a503
    .hword 0x0794                         @ 08194288 9407
    .hword 0x0c2c                         @ 0819428a 2c0c
    .hword 0x0d9c                         @ 0819428c 9c0d
    .hword 0x0dfe                         @ 0819428e fe0d
    .hword 0x0f74                         @ 08194290 740f
    .hword 0x1298                         @ 08194292 9812
    .hword 0x13f2                         @ 08194294 f213
    .hword 0x1486                         @ 08194296 8614
    .hword 0x1486                         @ 08194298 8614
    .hword 0x1486                         @ 0819429a 8614
    .hword 0x1486                         @ 0819429c 8614
    .hword 0x1486                         @ 0819429e 8614
sound_sequence_set_08_record:
    .word  sound_sequence_set_08_stream   @ 081942a0 00d11908
    .hword 0x0000                         @ 081942a4 0000
    .hword 0x0bee                         @ 081942a6 ee0b
    .hword 0x17fc                         @ 081942a8 fc17
    .hword 0x23de                         @ 081942aa de23
    .hword 0x2b64                         @ 081942ac 642b
    .hword 0x34d8                         @ 081942ae d834
    .hword 0x3c20                         @ 081942b0 203c
    .hword 0x3d7c                         @ 081942b2 7c3d
    .hword 0x47aa                         @ 081942b4 aa47
    .hword 0x4ce1                         @ 081942b6 e14c
    .hword 0x4fb0                         @ 081942b8 b04f
    .hword 0x5100                         @ 081942ba 0051
    .hword 0x5106                         @ 081942bc 0651
    .hword 0x510c                         @ 081942be 0c51
    .hword 0x5112                         @ 081942c0 1251
    .hword 0x5112                         @ 081942c2 1251
sound_sequence_set_09_record:
    .word  sound_sequence_set_09_stream   @ 081942c4 14221a08
    .hword 0x0000                         @ 081942c8 0000
    .hword 0x0290                         @ 081942ca 9002
    .hword 0x047e                         @ 081942cc 7e04
    .hword 0x093b                         @ 081942ce 3b09
    .hword 0x13e4                         @ 081942d0 e413
    .hword 0x147c                         @ 081942d2 7c14
    .hword 0x1e36                         @ 081942d4 361e
    .hword 0x25c3                         @ 081942d6 c325
    .hword 0x2a8e                         @ 081942d8 8e2a
    .hword 0x2ce2                         @ 081942da e22c
    .hword 0x2f0c                         @ 081942dc 0c2f
    .hword 0x33b7                         @ 081942de b733
    .hword 0x36e4                         @ 081942e0 e436
    .hword 0x38a7                         @ 081942e2 a738
    .hword 0x38a7                         @ 081942e4 a738
    .hword 0x38a7                         @ 081942e6 a738
sound_sequence_set_10_record:
    .word  sound_sequence_set_10_stream   @ 081942e8 bd5a1a08
    .hword 0x0000                         @ 081942ec 0000
    .hword 0x0b9a                         @ 081942ee 9a0b
    .hword 0x11eb                         @ 081942f0 eb11
    .hword 0x17ab                         @ 081942f2 ab17
    .hword 0x21b3                         @ 081942f4 b321
    .hword 0x2561                         @ 081942f6 6125
    .hword 0x2eed                         @ 081942f8 ed2e
    .hword 0x375e                         @ 081942fa 5e37
    .hword 0x42ca                         @ 081942fc ca42
    .hword 0x481b                         @ 081942fe 1b48
    .hword 0x5032                         @ 08194300 3250
    .hword 0x5266                         @ 08194302 6652
    .hword 0x5809                         @ 08194304 0958
    .hword 0x5a2b                         @ 08194306 2b5a
    .hword 0x5dcb                         @ 08194308 cb5d
    .hword 0x5dcb                         @ 0819430a cb5d
sound_sequence_set_11_record:
    .word  sound_sequence_set_11_stream   @ 0819430c 8ab81a08
    .hword 0x0000                         @ 08194310 0000
    .hword 0x0692                         @ 08194312 9206
    .hword 0x0d20                         @ 08194314 200d
    .hword 0x408e                         @ 08194316 8e40
    .hword 0x1178                         @ 08194318 7811
    .hword 0x1ec6                         @ 0819431a c61e
    .hword 0x28df                         @ 0819431c df28
    .hword 0x2f9b                         @ 0819431e 9b2f
    .hword 0x3297                         @ 08194320 9732
    .hword 0x3c2a                         @ 08194322 2a3c
    .hword 0x3dc6                         @ 08194324 c63d
    .hword 0x3e3b                         @ 08194326 3b3e
    .hword 0x3fc6                         @ 08194328 c63f
    .hword 0x408e                         @ 0819432a 8e40
    .hword 0x408e                         @ 0819432c 8e40
    .hword 0x408e                         @ 0819432e 8e40
sound_sequence_set_12_record:
    .word  sound_sequence_set_12_stream   @ 08194330 1af91a08
    .hword 0x0000                         @ 08194334 0000
    .hword 0x06a0                         @ 08194336 a006
    .hword 0x0d3d                         @ 08194338 3d0d
    .hword 0x11f1                         @ 0819433a f111
    .hword 0x1dbc                         @ 0819433c bc1d
    .hword 0x2a54                         @ 0819433e 542a
    .hword 0x3194                         @ 08194340 9431
    .hword 0x34a6                         @ 08194342 a634
    .hword 0x3dae                         @ 08194344 ae3d
    .hword 0x4020                         @ 08194346 2040
    .hword 0x4315                         @ 08194348 1543
    .hword 0x460b                         @ 0819434a 0b46
    .hword 0x46ff                         @ 0819434c ff46
    .hword 0x479a                         @ 0819434e 9a47
    .hword 0x480e                         @ 08194350 0e48
    .hword 0x496a                         @ 08194352 6a49
sound_sequence_set_13_record:
    .word  sound_sequence_set_13_stream   @ 08194354 86421b08
    .hword 0x0000                         @ 08194358 0000
    .hword 0x045c                         @ 0819435a 5c04
    .hword 0x08b0                         @ 0819435c b008
    .hword 0x0d4b                         @ 0819435e 4b0d
    .hword 0x183c                         @ 08194360 3c18
    .hword 0x2472                         @ 08194362 7224
    .hword 0x2b64                         @ 08194364 642b
    .hword 0x2efa                         @ 08194366 fa2e
    .hword 0x3111                         @ 08194368 1131
    .hword 0x382b                         @ 0819436a 2b38
    .hword 0x3d51                         @ 0819436c 513d
    .hword 0x3ea8                         @ 0819436e a83e
    .hword 0x4417                         @ 08194370 1744
    .hword 0x4484                         @ 08194372 8444
    .hword 0x4484                         @ 08194374 8444
    .hword 0x4484                         @ 08194376 8444
sound_sequence_set_14_record:
    .word  sound_sequence_set_14_stream   @ 08194378 0c871b08
    .hword 0x0000                         @ 0819437c 0000
    .hword 0x0a12                         @ 0819437e 120a
    .hword 0x141b                         @ 08194380 1b14
    .hword 0x1898                         @ 08194382 9818
    .hword 0x1ca0                         @ 08194384 a01c
    .hword 0x2454                         @ 08194386 5424
    .hword 0x245a                         @ 08194388 5a24
    .hword 0x2b34                         @ 0819438a 342b
    .hword 0x2c1b                         @ 0819438c 1b2c
    .hword 0x2d7e                         @ 0819438e 7e2d
    .hword 0x2e17                         @ 08194390 172e
    .hword 0x300d                         @ 08194392 0d30
    .hword 0x37ef                         @ 08194394 ef37
    .hword 0x3a90                         @ 08194396 903a
    .hword 0x3a96                         @ 08194398 963a
    .hword 0x3a96                         @ 0819439a 963a
sound_sequence_set_15_record:
    .word  sound_sequence_set_15_stream   @ 0819439c a4c11b08
    .hword 0x0000                         @ 081943a0 0000
    .hword 0x075a                         @ 081943a2 5a07
    .hword 0x0eab                         @ 081943a4 ab0e
    .hword 0x1503                         @ 081943a6 0315
    .hword 0x1509                         @ 081943a8 0915
    .hword 0x1f5d                         @ 081943aa 5d1f
    .hword 0x202a                         @ 081943ac 2a20
    .hword 0x2b51                         @ 081943ae 512b
    .hword 0x2fd2                         @ 081943b0 d22f
    .hword 0x3117                         @ 081943b2 1731
    .hword 0x3201                         @ 081943b4 0132
    .hword 0x3233                         @ 081943b6 3332
    .hword 0x3452                         @ 081943b8 5234
    .hword 0x37e3                         @ 081943ba e337
    .hword 0x3a7f                         @ 081943bc 7f3a
    .hword 0x3a7f                         @ 081943be 7f3a
sound_sequence_set_16_record:
    .word  sound_sequence_set_16_stream   @ 081943c0 25fc1b08
    .hword 0x0000                         @ 081943c4 0000
    .hword 0x00ad                         @ 081943c6 ad00
    .hword 0x00b3                         @ 081943c8 b300
    .hword 0x060d                         @ 081943ca 0d06
    .hword 0x1031                         @ 081943cc 3110
    .hword 0x1af6                         @ 081943ce f61a
    .hword 0x21b7                         @ 081943d0 b721
    .hword 0x2260                         @ 081943d2 6022
    .hword 0x2805                         @ 081943d4 0528
    .hword 0x2aed                         @ 081943d6 ed2a
    .hword 0x2c27                         @ 081943d8 272c
    .hword 0x2e5b                         @ 081943da 5b2e
    .hword 0x2ebd                         @ 081943dc bd2e
    .hword 0x2fe6                         @ 081943de e62f
    .hword 0x3121                         @ 081943e0 2131
    .hword 0x320c                         @ 081943e2 0c32
sound_sequence_set_17_record:
    .word  sound_sequence_set_17_stream   @ 081943e4 332e1c08
    .hword 0x0000                         @ 081943e8 0000
    .hword 0x082a                         @ 081943ea 2a08
    .hword 0x104b                         @ 081943ec 4b10
    .hword 0x1602                         @ 081943ee 0216
    .hword 0x1cea                         @ 081943f0 ea1c
    .hword 0x2690                         @ 081943f2 9026
    .hword 0x27f8                         @ 081943f4 f827
    .hword 0x2eee                         @ 081943f6 ee2e
    .hword 0x3130                         @ 081943f8 3031
    .hword 0x3540                         @ 081943fa 4035
    .hword 0x370b                         @ 081943fc 0b37
    .hword 0x381e                         @ 081943fe 1e38
    .hword 0x3cef                         @ 08194400 ef3c
    .hword 0x3df9                         @ 08194402 f93d
    .hword 0x3f0e                         @ 08194404 0e3f
    .hword 0x3f0e                         @ 08194406 0e3f
sound_sequence_set_18_record:
    .word  sound_sequence_set_18_stream   @ 08194408 436d1c08
    .hword 0x0000                         @ 0819440c 0000
    .hword 0x01bd                         @ 0819440e bd01
    .hword 0x02eb                         @ 08194410 eb02
    .hword 0x073f                         @ 08194412 3f07
    .hword 0x116b                         @ 08194414 6b11
    .hword 0x1d24                         @ 08194416 241d
    .hword 0x2236                         @ 08194418 3622
    .hword 0x2539                         @ 0819441a 3925
    .hword 0x2767                         @ 0819441c 6727
    .hword 0x2beb                         @ 0819441e eb2b
    .hword 0x2f6a                         @ 08194420 6a2f
    .hword 0x3027                         @ 08194422 2730
    .hword 0x3177                         @ 08194424 7731
    .hword 0x31a7                         @ 08194426 a731
    .hword 0x3369                         @ 08194428 6933
    .hword 0x3369                         @ 0819442a 6933
sound_sequence_set_19_record:
    .word  sound_sequence_set_19_stream   @ 0819442c aea01c08
    .hword 0x0000                         @ 08194430 0000
    .hword 0x0963                         @ 08194432 6309
    .hword 0x12c0                         @ 08194434 c012
    .hword 0x12c7                         @ 08194436 c712
    .hword 0x1844                         @ 08194438 4418
    .hword 0x2126                         @ 0819443a 2621
    .hword 0x26fc                         @ 0819443c fc26
    .hword 0x2da8                         @ 0819443e a82d
    .hword 0x2ece                         @ 08194440 ce2e
    .hword 0x2f64                         @ 08194442 642f
    .hword 0x3459                         @ 08194444 5934
    .hword 0x3e38                         @ 08194446 383e
    .hword 0x4058                         @ 08194448 5840
    .hword 0x41e4                         @ 0819444a e441
    .hword 0x41ee                         @ 0819444c ee41
    .hword 0x41ee                         @ 0819444e ee41
sound_sequence_set_20_record:
    .word  sound_sequence_set_20_stream   @ 08194450 9ee21c08
    .hword 0x0000                         @ 08194454 0000
    .hword 0x014f                         @ 08194456 4f01
    .hword 0x0155                         @ 08194458 5501
    .hword 0x044e                         @ 0819445a 4e04
    .hword 0x0c8f                         @ 0819445c 8f0c
    .hword 0x15ad                         @ 0819445e ad15
    .hword 0x1a4d                         @ 08194460 4d1a
    .hword 0x1e81                         @ 08194462 811e
    .hword 0x220a                         @ 08194464 0a22
    .hword 0x24c4                         @ 08194466 c424
    .hword 0x2782                         @ 08194468 8227
    .hword 0x281f                         @ 0819446a 1f28
    .hword 0x2984                         @ 0819446c 8429
    .hword 0x2af7                         @ 0819446e f72a
    .hword 0x2c84                         @ 08194470 842c
    .hword 0x2c84                         @ 08194472 842c
sound_sequence_set_21_record:
    .word  sound_sequence_set_21_stream   @ 08194474 240f1d08
    .hword 0x0000                         @ 08194478 0000
    .hword 0x06a5                         @ 0819447a a506
    .hword 0x0d47                         @ 0819447c 470d
    .hword 0x105c                         @ 0819447e 5c10
    .hword 0x148c                         @ 08194480 8c14
    .hword 0x1cbb                         @ 08194482 bb1c
    .hword 0x1fb9                         @ 08194484 b91f
    .hword 0x23c7                         @ 08194486 c723
    .hword 0x26d8                         @ 08194488 d826
    .hword 0x3152                         @ 0819448a 5231
    .hword 0x34fa                         @ 0819448c fa34
    .hword 0x3750                         @ 0819448e 5037
    .hword 0x380f                         @ 08194490 0f38
    .hword 0x380f                         @ 08194492 0f38
    .hword 0x380f                         @ 08194494 0f38
    .hword 0x380f                         @ 08194496 0f38
sound_sequence_set_22_record:
    .word  sound_sequence_set_22_stream   @ 08194498 35471d08
    .hword 0x0000                         @ 0819449c 0000
    .hword 0x033e                         @ 0819449e 3e03
    .hword 0x0673                         @ 081944a0 7306
    .hword 0x0e60                         @ 081944a2 600e
    .hword 0x12f0                         @ 081944a4 f012
    .hword 0x1b33                         @ 081944a6 331b
    .hword 0x1dfb                         @ 081944a8 fb1d
    .hword 0x2905                         @ 081944aa 0529
    .hword 0x2bad                         @ 081944ac ad2b
    .hword 0x30b5                         @ 081944ae b530
    .hword 0x3438                         @ 081944b0 3834
    .hword 0x3536                         @ 081944b2 3635
    .hword 0x371d                         @ 081944b4 1d37
    .hword 0x3723                         @ 081944b6 2337
    .hword 0x3729                         @ 081944b8 2937
    .hword 0x3729                         @ 081944ba 2937
sound_sequence_set_23_record:
    .word  sound_sequence_set_23_stream   @ 081944bc 607e1d08
    .hword 0x0000                         @ 081944c0 0000
    .hword 0x0007                         @ 081944c2 0700
    .hword 0x000d                         @ 081944c4 0d00
    .hword 0x0037                         @ 081944c6 3700
    .hword 0x0013                         @ 081944c8 1300
    .hword 0x0019                         @ 081944ca 1900
    .hword 0x001f                         @ 081944cc 1f00
    .hword 0x0025                         @ 081944ce 2500
    .hword 0x002b                         @ 081944d0 2b00
    .hword 0x0031                         @ 081944d2 3100
    .hword 0x0037                         @ 081944d4 3700
    .hword 0x0037                         @ 081944d6 3700
    .hword 0x0037                         @ 081944d8 3700
    .hword 0x0037                         @ 081944da 3700
    .hword 0x0037                         @ 081944dc 3700
    .hword 0x0037                         @ 081944de 3700
sound_sequence_set_00_stream:
    .incbin "roms/2343.gba", 0x1944e0, 0x11ad  @ 081944e0 sha256=d18f83c1e4243062b0b8cf3ffc24beff0d8a0e3cc3072e8c2a163640aa67c2b7
sound_sequence_set_01_stream:
    .incbin "roms/2343.gba", 0x19568d, 0x41  @ 0819568d sha256=d5a13cfd9907f44248575503ae13dc0ef39673051be7a4ea34f4ff732bff49f3
sound_sequence_set_02_stream:
    .incbin "roms/2343.gba", 0x1956ce, 0x3d  @ 081956ce sha256=5f64d39738ad4a1a4e2b685cb279c246376e8a899b037800a8693ea927bd0394
sound_sequence_set_03_stream:
    .incbin "roms/2343.gba", 0x19570b, 0x3d  @ 0819570b sha256=d693ee19c23a40ebd393103c8fffb9e9b9afc4e188d041af176e2cf1f37bf928
sound_sequence_set_04_stream:
    .incbin "roms/2343.gba", 0x195748, 0x19b2  @ 08195748 sha256=3847e8dd4c8f040c95fa0f2e5470ef08373ca6aba8182f351e75b2db638cf1d3
sound_sequence_set_05_stream:
    .incbin "roms/2343.gba", 0x1970fa, 0x2ab9  @ 081970fa sha256=bf3fd3466a4a8e06b922a66f3824ab828d439b44c07504de34f70d4043aed21c
sound_sequence_set_06_stream:
    .incbin "roms/2343.gba", 0x199bb3, 0x20c5  @ 08199bb3 sha256=5ca12bb2ee956ac682dbbb7d4b7fd548a7c6da55fa339a7a8a53ddf09279eee9
sound_sequence_set_07_stream:
    .incbin "roms/2343.gba", 0x19bc78, 0x1488  @ 0819bc78 sha256=d9ae07a936cf77b865f858964a0a407cfe6e33ccb368ae630c5f116b0ab7095a
sound_sequence_set_08_stream:
    .incbin "roms/2343.gba", 0x19d100, 0x5114  @ 0819d100 sha256=72eaf5c61d93ad4790f23c055cb23a3fecd5970d2b4e476e5bd89a7cd1386f65
sound_sequence_set_09_stream:
    .incbin "roms/2343.gba", 0x1a2214, 0x38a9  @ 081a2214 sha256=5d67dfbabf91646f27071a581a9b1fc2e3db5467f25b2edc5fc08b56bbf8797d
sound_sequence_set_10_stream:
    .incbin "roms/2343.gba", 0x1a5abd, 0x5dcd  @ 081a5abd sha256=271075e1f3f9cbc82fac07b182355826bef4bc90572fda7798dbd2d7cf057508
sound_sequence_set_11_stream:
    .incbin "roms/2343.gba", 0x1ab88a, 0x4090  @ 081ab88a sha256=ed7c3023bc8d1e9685897963f42039e42893cbf0fb628e88bada8f8ce3450424
sound_sequence_set_12_stream:
    .incbin "roms/2343.gba", 0x1af91a, 0x496c  @ 081af91a sha256=2ac89b76090fb95a4bdb5ad744ac38cc556749eabf82fc54588abca25284f9cb
sound_sequence_set_13_stream:
    .incbin "roms/2343.gba", 0x1b4286, 0x4486  @ 081b4286 sha256=c277c8a58a07614e3d8f41ed222d529b766b1acdbeb492b8c2cd4339c9c8c045
sound_sequence_set_14_stream:
    .incbin "roms/2343.gba", 0x1b870c, 0x3a98  @ 081b870c sha256=1a0c68c49355f4d4d8462b3f5671beb09bb05444b110861483b48bf03e9745d8
sound_sequence_set_15_stream:
    .incbin "roms/2343.gba", 0x1bc1a4, 0x3a81  @ 081bc1a4 sha256=c5127e66190cdbea73cb18af94ee04652b704acf20673420a79c3488c6d45ee8
sound_sequence_set_16_stream:
    .incbin "roms/2343.gba", 0x1bfc25, 0x320e  @ 081bfc25 sha256=5c401cd7e810112e39a342fcb69a52d32617786eaba06f0992719604826c8481
sound_sequence_set_17_stream:
    .incbin "roms/2343.gba", 0x1c2e33, 0x3f10  @ 081c2e33 sha256=c1af354b77e7c11d41b39ecbc76d63470825a23fb704b68ce30ae6457044a43e
sound_sequence_set_18_stream:
    .incbin "roms/2343.gba", 0x1c6d43, 0x336b  @ 081c6d43 sha256=786996c397dd79aa3bf9aabd07961de53e2351cd2e7f6a0babfc09346b1abc3e
sound_sequence_set_19_stream:
    .incbin "roms/2343.gba", 0x1ca0ae, 0x41f0  @ 081ca0ae sha256=8f543c04ec782dff67f821cacdc762f0ddf7049dd3c092d9928e7fb8480b1d0c
sound_sequence_set_20_stream:
    .incbin "roms/2343.gba", 0x1ce29e, 0x2c86  @ 081ce29e sha256=ee6d79b5ac5458a137be86c8d6f5f1e49a6d71df6ddf337f5d97f6ea189afce3
sound_sequence_set_21_stream:
    .incbin "roms/2343.gba", 0x1d0f24, 0x3811  @ 081d0f24 sha256=58212231f61d874c48ed0961ac9f01fcc3256590423e14e911d384d9893ba220
sound_sequence_set_22_stream:
    .incbin "roms/2343.gba", 0x1d4735, 0x372b  @ 081d4735 sha256=015d558d21052d53da16dc339a8f203516f9a50991d3a9790efdd6b156c09be5
sound_sequence_set_23_stream:
    .incbin "roms/2343.gba", 0x1d7e60, 0x39  @ 081d7e60 sha256=6c748e8a88934cbed5d37b82ca2dad063fbe1e742e8abeeb8fee77f43344b4e5
    .zero  0x7
sound_sample_pointer_table:
    @ Default sample directory. The 233 four-byte entries point to individual sample headers in sound_sample_bank.
    .word  sound_sample_bank              @ 081d7ea0 44821d08
    .word  sound_sample_bank + 0x10c      @ 081d7ea4 50831d08
    .word  sound_sample_bank + 0x118c     @ 081d7ea8 d0931d08
    .word  sound_sample_bank + 0x1d3c     @ 081d7eac 809f1d08
    .word  sound_sample_bank + 0x2a90     @ 081d7eb0 d4ac1d08
    .word  sound_sample_bank + 0x38dc     @ 081d7eb4 20bb1d08
    .word  sound_sample_bank + 0x4958     @ 081d7eb8 9ccb1d08
    .word  sound_sample_bank + 0x5600     @ 081d7ebc 44d81d08
    .word  sound_sample_bank + 0x6388     @ 081d7ec0 cce51d08
    .word  sound_sample_bank + 0x6ff4     @ 081d7ec4 38f21d08
    .word  sound_sample_bank + 0x8070     @ 081d7ec8 b4021e08
    .word  sound_sample_bank + 0x8d40     @ 081d7ecc 840f1e08
    .word  sound_sample_bank + 0x9a98     @ 081d7ed0 dc1c1e08
    .word  sound_sample_bank + 0xa8e4     @ 081d7ed4 282b1e08
    .word  sound_sample_bank + 0xb960     @ 081d7ed8 a43b1e08
    .word  sound_sample_bank + 0xc608     @ 081d7edc 4c481e08
    .word  sound_sample_bank + 0xd394     @ 081d7ee0 d8551e08
    .word  sound_sample_bank + 0xe1e0     @ 081d7ee4 24641e08
    .word  sound_sample_bank + 0x10510    @ 081d7ee8 54871e08
    .word  sound_sample_bank + 0x10a58    @ 081d7eec 9c8c1e08
    .word  sound_sample_bank + 0x123c0    @ 081d7ef0 04a61e08
    .word  sound_sample_bank + 0x1326c    @ 081d7ef4 b0b41e08
    .word  sound_sample_bank + 0x17148    @ 081d7ef8 8cf31e08
    .word  sound_sample_bank + 0x1831c    @ 081d7efc 60051f08
    .word  sound_sample_bank + 0x19568    @ 081d7f00 ac171f08
    .word  sound_sample_bank + 0x19be4    @ 081d7f04 281e1f08
    .word  sound_sample_bank + 0x1aef4    @ 081d7f08 38311f08
    .word  sound_sample_bank + 0x1bc34    @ 081d7f0c 783e1f08
    .word  sound_sample_bank + 0x1e248    @ 081d7f10 8c641f08
    .word  sound_sample_bank + 0x1e484    @ 081d7f14 c8661f08
    .word  sound_sample_bank + 0x20420    @ 081d7f18 64861f08
    .word  sound_sample_bank + 0x21470    @ 081d7f1c b4961f08
    .word  sound_sample_bank + 0x21a14    @ 081d7f20 589c1f08
    .word  sound_sample_bank + 0x22d48    @ 081d7f24 8caf1f08
    .word  sound_sample_bank + 0x232b4    @ 081d7f28 f8b41f08
    .word  sound_sample_bank + 0x234ec    @ 081d7f2c 30b71f08
    .word  sound_sample_bank + 0x23594    @ 081d7f30 d8b71f08
    .word  sound_sample_bank + 0x2378c    @ 081d7f34 d0b91f08
    .word  sound_sample_bank + 0x271bc    @ 081d7f38 00f41f08
    .word  sound_sample_bank + 0x2a0b8    @ 081d7f3c fc222008
    .word  sound_sample_bank + 0x2bcdc    @ 081d7f40 203f2008
    .word  sound_sample_bank + 0x2d848    @ 081d7f44 8c5a2008
    .word  sound_sample_bank + 0x2ebd0    @ 081d7f48 146e2008
    .word  sound_sample_bank + 0x2f51c    @ 081d7f4c 60772008
    .word  sound_sample_bank + 0x30290    @ 081d7f50 d4842008
    .word  sound_sample_bank + 0x35b08    @ 081d7f54 4cdd2008
    .word  sound_sample_bank + 0x3af60    @ 081d7f58 a4312108
    .word  sound_sample_bank + 0x3dcc8    @ 081d7f5c 0c5f2108
    .word  sound_sample_bank + 0x40a68    @ 081d7f60 ac8c2108
    .word  sound_sample_bank + 0x42da4    @ 081d7f64 e8af2108
    .word  sound_sample_bank + 0x472e8    @ 081d7f68 2cf52108
    .word  sound_sample_bank + 0x48c28    @ 081d7f6c 6c0e2208
    .word  sound_sample_bank + 0x4aeac    @ 081d7f70 f0302208
    .word  sound_sample_bank + 0x4b894    @ 081d7f74 d83a2208
    .word  sound_sample_bank + 0x4c9ac    @ 081d7f78 f04b2208
    .word  sound_sample_bank + 0x4fb84    @ 081d7f7c c87d2208
    .word  sound_sample_bank + 0x53338    @ 081d7f80 7cb52208
    .word  sound_sample_bank + 0x56220    @ 081d7f84 64e42208
    .word  sound_sample_bank + 0x59118    @ 081d7f88 5c132308
    .word  sound_sample_bank + 0x5bfcc    @ 081d7f8c 10422308
    .word  sound_sample_bank + 0x5efcc    @ 081d7f90 10722308
    .word  sound_sample_bank + 0x60f9c    @ 081d7f94 e0912308
    .word  sound_sample_bank + 0x62ba4    @ 081d7f98 e8ad2308
    .word  sound_sample_bank + 0x69614    @ 081d7f9c 58182408
    .word  sound_sample_bank + 0x70900    @ 081d7fa0 448b2408
    .word  sound_sample_bank + 0x732e8    @ 081d7fa4 2cb52408
    .word  sound_sample_bank + 0x74fa0    @ 081d7fa8 e4d12408
    .word  sound_sample_bank + 0x76cf4    @ 081d7fac 38ef2408
    .word  sound_sample_bank + 0x79bd4    @ 081d7fb0 181e2508
    .word  sound_sample_bank + 0x7bb9c    @ 081d7fb4 e03d2508
    .word  sound_sample_bank + 0x7c120    @ 081d7fb8 64432508
    .word  sound_sample_bank + 0x7dea4    @ 081d7fbc e8602508
    .word  sound_sample_bank + 0x7ed30    @ 081d7fc0 746f2508
    .word  sound_sample_bank + 0x7ffe8    @ 081d7fc4 2c822508
    .word  sound_sample_bank + 0x81aa8    @ 081d7fc8 ec9c2508
    .word  sound_sample_bank + 0x82778    @ 081d7fcc bca92508
    .word  sound_sample_bank + 0x84228    @ 081d7fd0 6cc42508
    .word  sound_sample_bank + 0x84a70    @ 081d7fd4 b4cc2508
    .word  sound_sample_bank + 0x855b8    @ 081d7fd8 fcd72508
    .word  sound_sample_bank + 0x8699c    @ 081d7fdc e0eb2508
    .word  sound_sample_bank + 0x87224    @ 081d7fe0 68f42508
    .word  sound_sample_bank + 0x87c8c    @ 081d7fe4 d0fe2508
    .word  sound_sample_bank + 0x883a8    @ 081d7fe8 ec052608
    .word  sound_sample_bank + 0x88aa4    @ 081d7fec e80c2608
    .word  sound_sample_bank + 0x8a6f4    @ 081d7ff0 38292608
    .word  sound_sample_bank + 0x8c898    @ 081d7ff4 dc4a2608
    .word  sound_sample_bank + 0x8f690    @ 081d7ff8 d4782608
    .word  sound_sample_bank + 0x91304    @ 081d7ffc 48952608
    .word  sound_sample_bank + 0x970f0    @ 081d8000 34f32608
    .word  sound_sample_bank + 0x9cae0    @ 081d8004 244d2708
    .word  sound_sample_bank + 0xa2710    @ 081d8008 54a92708
    .word  sound_sample_bank + 0xa864c    @ 081d800c 90082808
    .word  sound_sample_bank + 0xae3a4    @ 081d8010 e8652808
    .word  sound_sample_bank + 0xb4300    @ 081d8014 44c52808
    .word  sound_sample_bank + 0xba094    @ 081d8018 d8222908
    .word  sound_sample_bank + 0xbfbf0    @ 081d801c 347e2908
    .word  sound_sample_bank + 0xc5b28    @ 081d8020 6cdd2908
    .word  sound_sample_bank + 0xc862c    @ 081d8024 70082a08
    .word  sound_sample_bank + 0xcb21c    @ 081d8028 60342a08
    .word  sound_sample_bank + 0xcdf60    @ 081d802c a4612a08
    .word  sound_sample_bank + 0xd0934    @ 081d8030 788b2a08
    .word  sound_sample_bank + 0xd33f4    @ 081d8034 38b62a08
    .word  sound_sample_bank + 0xd6014    @ 081d8038 58e22a08
    .word  sound_sample_bank + 0xd873c    @ 081d803c 80092b08
    .word  sound_sample_bank + 0xdaf84    @ 081d8040 c8312b08
    .word  sound_sample_bank + 0xdd3b4    @ 081d8044 f8552b08
    .word  sound_sample_bank + 0xdfe50    @ 081d8048 94802b08
    .word  sound_sample_bank + 0xe26c8    @ 081d804c 0ca92b08
    .word  sound_sample_bank + 0xe4bac    @ 081d8050 f0cd2b08
    .word  sound_sample_bank + 0xe6e54    @ 081d8054 98f02b08
    .word  sound_sample_bank + 0xe9654    @ 081d8058 98182c08
    .word  sound_sample_bank + 0xeb774    @ 081d805c b8392c08
    .word  sound_sample_bank + 0xed828    @ 081d8060 6c5a2c08
    .word  sound_sample_bank + 0xee1e0    @ 081d8064 24642c08
    .word  sound_sample_bank + 0xee9b0    @ 081d8068 f46b2c08
    .word  sound_sample_bank + 0xefd54    @ 081d806c 987f2c08
    .word  sound_sample_bank + 0xf010c    @ 081d8070 50832c08
    .word  sound_sample_bank + 0xf1a00    @ 081d8074 449c2c08
    .word  sound_sample_bank + 0xf4028    @ 081d8078 6cc22c08
    .word  sound_sample_bank + 0xf50b0    @ 081d807c f4d22c08
    .word  sound_sample_bank + 0xf57b4    @ 081d8080 f8d92c08
    .word  sound_sample_bank + 0xf7284    @ 081d8084 c8f42c08
    .word  sound_sample_bank + 0xf7718    @ 081d8088 5cf92c08
    .word  sound_sample_bank + 0xf7d6c    @ 081d808c b0ff2c08
    .word  sound_sample_bank + 0xf8dc0    @ 081d8090 04102d08
    .word  sound_sample_bank + 0xf8fd0    @ 081d8094 14122d08
    .word  sound_sample_bank + 0xf995c    @ 081d8098 a01b2d08
    .word  sound_sample_bank + 0xfa994    @ 081d809c d82b2d08
    .word  sound_sample_bank + 0xfaed8    @ 081d80a0 1c312d08
    .word  sound_sample_bank + 0xfb8ec    @ 081d80a4 303b2d08
    .word  sound_sample_bank + 0xfccb4    @ 081d80a8 f84e2d08
    .word  sound_sample_bank + 0xfd3a4    @ 081d80ac e8552d08
    .word  sound_sample_bank + 0xfea68    @ 081d80b0 ac6c2d08
    .word  sound_sample_bank + 0x100a18   @ 081d80b4 5c8c2d08
    .word  sound_sample_bank + 0x102260   @ 081d80b8 a4a42d08
    .word  sound_sample_bank + 0x104248   @ 081d80bc 8cc42d08
    .word  sound_sample_bank + 0x107748   @ 081d80c0 8cf92d08
    .word  sound_sample_bank + 0x10b948   @ 081d80c4 8c3b2e08
    .word  sound_sample_bank + 0x10dc94   @ 081d80c8 d85e2e08
    .word  sound_sample_bank + 0x110260   @ 081d80cc a4842e08
    .word  sound_sample_bank + 0x1127f0   @ 081d80d0 34aa2e08
    .word  sound_sample_bank + 0x115aec   @ 081d80d4 30dd2e08
    .word  sound_sample_bank + 0x11b218   @ 081d80d8 5c342f08
    .word  sound_sample_bank + 0x123950   @ 081d80dc 94bb2f08
    .word  sound_sample_bank + 0x125c80   @ 081d80e0 c4de2f08
    .word  sound_sample_bank + 0x129a70   @ 081d80e4 b41c3008
    .word  sound_sample_bank + 0x12d8a4   @ 081d80e8 e85a3008
    .word  sound_sample_bank + 0x1316c8   @ 081d80ec 0c993008
    .word  sound_sample_bank + 0x13548c   @ 081d80f0 d0d63008
    .word  sound_sample_bank + 0x136f58   @ 081d80f4 9cf13008
    .word  sound_sample_bank + 0x1381c4   @ 081d80f8 08043108
    .word  sound_sample_bank + 0x13857c   @ 081d80fc c0073108
    .word  sound_sample_bank + 0x1399c0   @ 081d8100 041c3108
    .word  sound_sample_bank + 0x13a35c   @ 081d8104 a0253108
    .word  sound_sample_bank + 0x13b7f0   @ 081d8108 343a3108
    .word  sound_sample_bank + 0x13bce4   @ 081d810c 283f3108
    .word  sound_sample_bank + 0x13ceb4   @ 081d8110 f8503108
    .word  sound_sample_bank + 0x13d330   @ 081d8114 74553108
    .word  sound_sample_bank + 0x13eb70   @ 081d8118 b46d3108
    .word  sound_sample_bank + 0x13fa78   @ 081d811c bc7c3108
    .word  sound_sample_bank + 0x140f28   @ 081d8120 6c913108
    .word  sound_sample_bank + 0x141d34   @ 081d8124 789f3108
    .word  sound_sample_bank + 0x142d0c   @ 081d8128 50af3108
    .word  sound_sample_bank + 0x143c10   @ 081d812c 54be3108
    .word  sound_sample_bank + 0x144ba8   @ 081d8130 eccd3108
    .word  sound_sample_bank + 0x1456f0   @ 081d8134 34d93108
    .word  sound_sample_bank + 0x1468b0   @ 081d8138 f4ea3108
    .word  sound_sample_bank + 0x1474a4   @ 081d813c e8f63108
    .word  sound_sample_bank + 0x14835c   @ 081d8140 a0053208
    .word  sound_sample_bank + 0x149418   @ 081d8144 5c163208
    .word  sound_sample_bank + 0x14a41c   @ 081d8148 60263208
    .word  sound_sample_bank + 0x14b2d8   @ 081d814c 1c353208
    .word  sound_sample_bank + 0x14c330   @ 081d8150 74453208
    .word  sound_sample_bank + 0x14d17c   @ 081d8154 c0533208
    .word  sound_sample_bank + 0x14df4c   @ 081d8158 90613208
    .word  sound_sample_bank + 0x14eddc   @ 081d815c 20703208
    .word  sound_sample_bank + 0x14ff04   @ 081d8160 48813208
    .word  sound_sample_bank + 0x150bbc   @ 081d8164 008e3208
    .word  sound_sample_bank + 0x151e6c   @ 081d8168 b0a03208
    .word  sound_sample_bank + 0x152e4c   @ 081d816c 90b03208
    .word  sound_sample_bank + 0x155d2c   @ 081d8170 70df3208
    .word  sound_sample_bank + 0x155fc4   @ 081d8174 08e23208
    .word  sound_sample_bank + 0x1563f8   @ 081d8178 3ce63208
    .word  sound_sample_bank + 0x156730   @ 081d817c 74e93208
    .word  sound_sample_bank + 0x1575e4   @ 081d8180 28f83208
    .word  sound_sample_bank + 0x158064   @ 081d8184 a8023308
    .word  sound_sample_bank + 0x158494   @ 081d8188 d8063308
    .word  sound_sample_bank + 0x15b0e4   @ 081d818c 28333308
    .word  sound_sample_bank + 0x15b374   @ 081d8190 b8353308
    .word  sound_sample_bank + 0x15c10c   @ 081d8194 50433308
    .word  sound_sample_bank + 0x15ed54   @ 081d8198 986f3308
    .word  sound_sample_bank + 0x15fb14   @ 081d819c 587d3308
    .word  sound_sample_bank + 0x1609bc   @ 081d81a0 008c3308
    .word  sound_sample_bank + 0x1635f4   @ 081d81a4 38b83308
    .word  sound_sample_bank + 0x164404   @ 081d81a8 48c63308
    .word  sound_sample_bank + 0x1647d4   @ 081d81ac 18ca3308
    .word  sound_sample_bank + 0x165d04   @ 081d81b0 48df3308
    .word  sound_sample_bank + 0x1666e0   @ 081d81b4 24e93308
    .word  sound_sample_bank + 0x167060   @ 081d81b8 a4f23308
    .word  sound_sample_bank + 0x167ad0   @ 081d81bc 14fd3308
    .word  sound_sample_bank + 0x168ffc   @ 081d81c0 40123408
    .word  sound_sample_bank + 0x169798   @ 081d81c4 dc193408
    .word  sound_sample_bank + 0x16a230   @ 081d81c8 74243408
    .word  sound_sample_bank + 0x16ad3c   @ 081d81cc 802f3408
    .word  sound_sample_bank + 0x16c26c   @ 081d81d0 b0443408
    .word  sound_sample_bank + 0x16ccd8   @ 081d81d4 1c4f3408
    .word  sound_sample_bank + 0x16d754   @ 081d81d8 98593408
    .word  sound_sample_bank + 0x16df3c   @ 081d81dc 80613408
    .word  sound_sample_bank + 0x16f468   @ 081d81e0 ac763408
    .word  sound_sample_bank + 0x16fd7c   @ 081d81e4 c07f3408
    .word  sound_sample_bank + 0x170440   @ 081d81e8 84863408
    .word  sound_sample_bank + 0x170c28   @ 081d81ec 6c8e3408
    .word  sound_sample_bank + 0x172e68   @ 081d81f0 acb03408
    .word  sound_sample_bank + 0x17323c   @ 081d81f4 80b43408
    .word  sound_sample_bank + 0x1794c0   @ 081d81f8 04173508
    .word  sound_sample_bank + 0x17fdc8   @ 081d81fc 0c803508
    .word  sound_sample_bank + 0x187c94   @ 081d8200 d8fe3508
    .word  sound_sample_bank + 0x18da78   @ 081d8204 bc5c3608
    .word  sound_sample_bank + 0x1938fc   @ 081d8208 40bb3608
    .word  sound_sample_bank + 0x198900   @ 081d820c 440b3708
    .word  sound_sample_bank + 0x19da04   @ 081d8210 485c3708
    .word  sound_sample_bank + 0x1a2088   @ 081d8214 cca23708
    .word  sound_sample_bank + 0x1a3f9c   @ 081d8218 e0c13708
    .word  sound_sample_bank + 0x1a6780   @ 081d821c c4e93708
    .word  sound_sample_bank + 0x1a9954   @ 081d8220 981b3808
    .word  sound_sample_bank + 0x1af514   @ 081d8224 58773808
    .word  sound_sample_bank + 0x1b3414   @ 081d8228 58b63808
    .word  sound_sample_bank + 0x1b6274   @ 081d822c b8e43808
    .word  sound_sample_bank + 0x1ecf3c   @ 081d8230 80513c08
    .word  sound_sample_bank + 0x2240f0   @ 081d8234 34c33f08
    .word  sound_sample_bank + 0x257910   @ 081d8238 54fb4208
    .word  sound_sample_bank + 0x28a9dc   @ 081d823c 202c4608
    .word  sound_sample_bank + 0x2b87cc   @ 081d8240 100a4908
sound_sample_bank:
    @ Default PCM sample bank. Each 12-byte header gives the base Q12 playback step, byte length, and signed loop offset.
    .word  0x00000c2d                     @ 081d8244 2d0c0000  Base playback step before engine-rate and pitch scaling.
    .word  0x00000100                     @ 081d8248 00010000  Byte count of the signed PCM payload. The header and alignment bytes are outside the count.
    .word  0xffffffff                     @ 081d824c ffffffff  Signed loop offset from the payload start. Negative values disable forward looping.
sound_sample_000_pcm:
    .incbin "roms/2343.gba", 0x1d8250, 0x100  @ 081d8250 sha256=43f6ed2c684aa0e65ba22f0127ed077490ee3e2f37c62737aa6d176ee9826c4a
sound_sample_001_header:
    .word  0x00000c2d                     @ 081d8350 2d0c0000
    .word  0x00001071                     @ 081d8354 71100000
    .word  0xffffffff                     @ 081d8358 ffffffff
sound_sample_001_pcm:
    .incbin "roms/2343.gba", 0x1d835c, 0x1071  @ 081d835c sha256=413a2ba5aaa9bcb30ca9624c6fb91f97b8d5e75237b5455ce0a5d8c397f18caa
    .zero  0x3
sound_sample_002_header:
    .word  0x00000c2d                     @ 081d93d0 2d0c0000
    .word  0x00000ba1                     @ 081d93d4 a10b0000
    .word  0xffffffff                     @ 081d93d8 ffffffff
sound_sample_002_pcm:
    .incbin "roms/2343.gba", 0x1d93dc, 0xba1  @ 081d93dc sha256=ac8fdba211f79bed373a690a9827fe32da251fb3f0d65c162ae627bdc203a12a
    .zero  0x3
sound_sample_003_header:
    .word  0x00000c2d                     @ 081d9f80 2d0c0000
    .word  0x00000d46                     @ 081d9f84 460d0000
    .word  0xffffffff                     @ 081d9f88 ffffffff
sound_sample_003_pcm:
    .incbin "roms/2343.gba", 0x1d9f8c, 0xd46  @ 081d9f8c sha256=5bb1de7b2248a68ad3807fadb164e24a37ba621e8f573985d435b88407337d57
    .zero  0x2
sound_sample_004_header:
    .word  0x00000c2d                     @ 081dacd4 2d0c0000
    .word  0x00000e3d                     @ 081dacd8 3d0e0000
    .word  0xffffffff                     @ 081dacdc ffffffff
sound_sample_004_pcm:
    .incbin "roms/2343.gba", 0x1dace0, 0xe3d  @ 081dace0 sha256=db9ea42d5b89c09c82125e78a450bf53b94c16d12cefdfb4bd32aa676bb32f07
    .zero  0x3
sound_sample_005_header:
    .word  0x00000c2d                     @ 081dbb20 2d0c0000
    .word  0x0000106e                     @ 081dbb24 6e100000
    .word  0xffffffff                     @ 081dbb28 ffffffff
sound_sample_005_pcm:
    .incbin "roms/2343.gba", 0x1dbb2c, 0x106e  @ 081dbb2c sha256=409d1c9b2f65c8adad7d88bbfaf02ad36610e6d209bab4034de9373cf3014dbb
    .zero  0x2
sound_sample_006_header:
    .word  0x00000c2d                     @ 081dcb9c 2d0c0000
    .word  0x00000c9a                     @ 081dcba0 9a0c0000
    .word  0xffffffff                     @ 081dcba4 ffffffff
sound_sample_006_pcm:
    .incbin "roms/2343.gba", 0x1dcba8, 0xc9a  @ 081dcba8 sha256=bf83d16b87148fbd402c7364e37637faec67c2da3e1782a47ca7e80e3c5ef548
    .zero  0x2
sound_sample_007_header:
    .word  0x00000c2d                     @ 081dd844 2d0c0000
    .word  0x00000d7c                     @ 081dd848 7c0d0000
    .word  0xffffffff                     @ 081dd84c ffffffff
sound_sample_007_pcm:
    .incbin "roms/2343.gba", 0x1dd850, 0xd7c  @ 081dd850 sha256=58c5e93bc9ff1636567291e6a5359ddf719cc4438f3718a178f3cce24451c225
sound_sample_008_header:
    .word  0x00000c2d                     @ 081de5cc 2d0c0000
    .word  0x00000c5f                     @ 081de5d0 5f0c0000
    .word  0xffffffff                     @ 081de5d4 ffffffff
sound_sample_008_pcm:
    .incbin "roms/2343.gba", 0x1de5d8, 0xc5f  @ 081de5d8 sha256=96009b24c1ec92e178dbd08e30ef3eceda44551c364ddcd7b381a286ebfe3c2e
    .zero  0x1
sound_sample_009_header:
    .word  0x00000c2d                     @ 081df238 2d0c0000
    .word  0x0000106f                     @ 081df23c 6f100000
    .word  0xffffffff                     @ 081df240 ffffffff
sound_sample_009_pcm:
    .incbin "roms/2343.gba", 0x1df244, 0x106f  @ 081df244 sha256=7d96d63888ca4473bbd8400df9418fcec90901158b8ab05624bb7e4f25fd7463
    .zero  0x1
sound_sample_010_header:
    .word  0x00000c2d                     @ 081e02b4 2d0c0000
    .word  0x00000cc1                     @ 081e02b8 c10c0000
    .word  0xffffffff                     @ 081e02bc ffffffff
sound_sample_010_pcm:
    .incbin "roms/2343.gba", 0x1e02c0, 0xcc1  @ 081e02c0 sha256=2a398c29d5098d3a2cebb44d87a7c8e6ea5e3c80cc1e479186a23d26e39676e3
    .zero  0x3
sound_sample_011_header:
    .word  0x00000c2d                     @ 081e0f84 2d0c0000
    .word  0x00000d49                     @ 081e0f88 490d0000
    .word  0xffffffff                     @ 081e0f8c ffffffff
sound_sample_011_pcm:
    .incbin "roms/2343.gba", 0x1e0f90, 0xd49  @ 081e0f90 sha256=7a17f976392f2507eefca59c25314687843afbc29387df4deabe0de41f0d3cba
    .zero  0x3
sound_sample_012_header:
    .word  0x00000c2d                     @ 081e1cdc 2d0c0000
    .word  0x00000e3d                     @ 081e1ce0 3d0e0000
    .word  0xffffffff                     @ 081e1ce4 ffffffff
sound_sample_012_pcm:
    .incbin "roms/2343.gba", 0x1e1ce8, 0xe3d  @ 081e1ce8 sha256=db9ea42d5b89c09c82125e78a450bf53b94c16d12cefdfb4bd32aa676bb32f07
    .zero  0x3
sound_sample_013_header:
    .word  0x00000c2d                     @ 081e2b28 2d0c0000
    .word  0x0000106e                     @ 081e2b2c 6e100000
    .word  0xffffffff                     @ 081e2b30 ffffffff
sound_sample_013_pcm:
    .incbin "roms/2343.gba", 0x1e2b34, 0x106e  @ 081e2b34 sha256=409d1c9b2f65c8adad7d88bbfaf02ad36610e6d209bab4034de9373cf3014dbb
    .zero  0x2
sound_sample_014_header:
    .word  0x00000c2d                     @ 081e3ba4 2d0c0000
    .word  0x00000c9c                     @ 081e3ba8 9c0c0000
    .word  0xffffffff                     @ 081e3bac ffffffff
sound_sample_014_pcm:
    .incbin "roms/2343.gba", 0x1e3bb0, 0xc9c  @ 081e3bb0 sha256=2c5dbfb2e376310e9e3cf44512074201f3a39fc6dadccc00e9ad20482653ee7d
sound_sample_015_header:
    .word  0x00000c2d                     @ 081e484c 2d0c0000
    .word  0x00000d7e                     @ 081e4850 7e0d0000
    .word  0xffffffff                     @ 081e4854 ffffffff
sound_sample_015_pcm:
    .incbin "roms/2343.gba", 0x1e4858, 0xd7e  @ 081e4858 sha256=db54fd6a5e18fad559d5eb34a846c4ad9b60f3c53539d1abf7e6b0f8d1948a81
    .zero  0x2
sound_sample_016_header:
    .word  0x00000c2d                     @ 081e55d8 2d0c0000
    .word  0x00000e3d                     @ 081e55dc 3d0e0000
    .word  0xffffffff                     @ 081e55e0 ffffffff
sound_sample_016_pcm:
    .incbin "roms/2343.gba", 0x1e55e4, 0xe3d  @ 081e55e4 sha256=db9ea42d5b89c09c82125e78a450bf53b94c16d12cefdfb4bd32aa676bb32f07
    .zero  0x3
sound_sample_017_header:
    .word  0x00000c2d                     @ 081e6424 2d0c0000
    .word  0x00002324                     @ 081e6428 24230000
    .word  0xffffffff                     @ 081e642c ffffffff
sound_sample_017_pcm:
    .incbin "roms/2343.gba", 0x1e6430, 0x2324  @ 081e6430 sha256=7202b29299d207eabfbfb696905bd7f726e682f3d95aeaa82903d8e3a961319e
sound_sample_018_header:
    .word  0x00000c2d                     @ 081e8754 2d0c0000
    .word  0x00000539                     @ 081e8758 39050000
    .word  0xffffffff                     @ 081e875c ffffffff
sound_sample_018_pcm:
    .incbin "roms/2343.gba", 0x1e8760, 0x539  @ 081e8760 sha256=3eea793e1e3afb6ea23645f691b11cef6885d926a845165a515f78c32964a34d
    .zero  0x3
sound_sample_019_header:
    .word  0x00000c2d                     @ 081e8c9c 2d0c0000
    .word  0x0000195c                     @ 081e8ca0 5c190000
    .word  0xffffffff                     @ 081e8ca4 ffffffff
sound_sample_019_pcm:
    .incbin "roms/2343.gba", 0x1e8ca8, 0x195c  @ 081e8ca8 sha256=cf331c7c335e8c63ab98c084fe3041f64813ba9701d4087b3ec9d5e65d736b80
sound_sample_020_header:
    .word  0x00000c2d                     @ 081ea604 2d0c0000
    .word  0x00000e9f                     @ 081ea608 9f0e0000
    .word  0xffffffff                     @ 081ea60c ffffffff
sound_sample_020_pcm:
    .incbin "roms/2343.gba", 0x1ea610, 0xe9f  @ 081ea610 sha256=45b4042c35cca428579ff2ceb92ec02be9c546e7f46df122bef76874c4f40513
    .zero  0x1
sound_sample_021_header:
    .word  0x00000c2d                     @ 081eb4b0 2d0c0000
    .word  0x00003ece                     @ 081eb4b4 ce3e0000
    .word  0xffffffff                     @ 081eb4b8 ffffffff
sound_sample_021_pcm:
    .incbin "roms/2343.gba", 0x1eb4bc, 0x3ece  @ 081eb4bc sha256=94fdac89f3d7728c9b5cc763f91f2ef2748f60f9e9ac5f231cdfc6882538dc63
    .zero  0x2
sound_sample_022_header:
    .word  0x00000c2d                     @ 081ef38c 2d0c0000
    .word  0x000011c7                     @ 081ef390 c7110000
    .word  0xffffffff                     @ 081ef394 ffffffff
sound_sample_022_pcm:
    .incbin "roms/2343.gba", 0x1ef398, 0x11c7  @ 081ef398 sha256=889ffbeef541466dde07c3bd62a68c7a173fefc61ece0c29714af5d0e2f38d52
    .zero  0x1
sound_sample_023_header:
    .word  0x00000c2d                     @ 081f0560 2d0c0000
    .word  0x0000123e                     @ 081f0564 3e120000
    .word  0xffffffff                     @ 081f0568 ffffffff
sound_sample_023_pcm:
    .incbin "roms/2343.gba", 0x1f056c, 0x123e  @ 081f056c sha256=b9101f5424386dbc6f50ae9b792d8811949c231c793dcbd0d6a2c0381bcd4465
    .zero  0x2
sound_sample_024_header:
    .word  0x00000c2d                     @ 081f17ac 2d0c0000
    .word  0x0000066f                     @ 081f17b0 6f060000
    .word  0xffffffff                     @ 081f17b4 ffffffff
sound_sample_024_pcm:
    .incbin "roms/2343.gba", 0x1f17b8, 0x66f  @ 081f17b8 sha256=d19af29dde590c7f048db8cef29157a0f98a02c39fc50911e012b5ce7bd8751d
    .zero  0x1
sound_sample_025_header:
    .word  0x00000c2d                     @ 081f1e28 2d0c0000
    .word  0x00001302                     @ 081f1e2c 02130000
    .word  0xffffffff                     @ 081f1e30 ffffffff
sound_sample_025_pcm:
    .incbin "roms/2343.gba", 0x1f1e34, 0x1302  @ 081f1e34 sha256=d4b0c1d8051745759b2d26a0f0bcda6885d7664391b712b34f5cd9b665bcc967
    .zero  0x2
sound_sample_026_header:
    .word  0x00000c2d                     @ 081f3138 2d0c0000
    .word  0x00000d34                     @ 081f313c 340d0000
    .word  0xffffffff                     @ 081f3140 ffffffff
sound_sample_026_pcm:
    .incbin "roms/2343.gba", 0x1f3144, 0xd34  @ 081f3144 sha256=96141e0a35b7e248fd6440a191787e8562e5b665ad712eec4024efb2ead2ba24
sound_sample_027_header:
    .word  0x00000c2d                     @ 081f3e78 2d0c0000
    .word  0x00002607                     @ 081f3e7c 07260000
    .word  0xffffffff                     @ 081f3e80 ffffffff
sound_sample_027_pcm:
    .incbin "roms/2343.gba", 0x1f3e84, 0x2607  @ 081f3e84 sha256=e7669ce3bf021ac2a82c4c1e195f77300e87702c0576da68435f1a0576ef7124
    .zero  0x1
sound_sample_028_header:
    .word  0x00000c2d                     @ 081f648c 2d0c0000
    .word  0x0000022e                     @ 081f6490 2e020000
    .word  0xffffffff                     @ 081f6494 ffffffff
sound_sample_028_pcm:
    .incbin "roms/2343.gba", 0x1f6498, 0x22e  @ 081f6498 sha256=53d4903e0809322b7acf1ee1458e09c9f66272a925e9d2a15f879fae69784163
    .zero  0x2
sound_sample_029_header:
    .word  0x00000c2d                     @ 081f66c8 2d0c0000
    .word  0x00001f8e                     @ 081f66cc 8e1f0000
    .word  0xffffffff                     @ 081f66d0 ffffffff
sound_sample_029_pcm:
    .incbin "roms/2343.gba", 0x1f66d4, 0x1f8e  @ 081f66d4 sha256=8db62022387e27a9c08e5b00147c94cb562dac8de5049d92c99573b2ee8077b3
    .zero  0x2
sound_sample_030_header:
    .word  0x00000c2d                     @ 081f8664 2d0c0000
    .word  0x00001044                     @ 081f8668 44100000
    .word  0xffffffff                     @ 081f866c ffffffff
sound_sample_030_pcm:
    .incbin "roms/2343.gba", 0x1f8670, 0x1044  @ 081f8670 sha256=823b7ff4e8b1b966c11b42363dd50fb2959023a1ddefccf85de8e7b020a3e1b8
sound_sample_031_header:
    .word  0x00000c2d                     @ 081f96b4 2d0c0000
    .word  0x00000597                     @ 081f96b8 97050000
    .word  0xffffffff                     @ 081f96bc ffffffff
sound_sample_031_pcm:
    .incbin "roms/2343.gba", 0x1f96c0, 0x597  @ 081f96c0 sha256=e19d4aeda34dc9bcb3c16746bbce9caba8836bce7322586525530a528603cbbd
    .zero  0x1
sound_sample_032_header:
    .word  0x00000c2d                     @ 081f9c58 2d0c0000
    .word  0x00001326                     @ 081f9c5c 26130000
    .word  0xffffffff                     @ 081f9c60 ffffffff
sound_sample_032_pcm:
    .incbin "roms/2343.gba", 0x1f9c64, 0x1326  @ 081f9c64 sha256=0f0238323b40ca1f28ac8f096701814cba588a85f1467d93c7ec43148b144e4d
    .zero  0x2
sound_sample_033_header:
    .word  0x00000c2d                     @ 081faf8c 2d0c0000
    .word  0x00000560                     @ 081faf90 60050000
    .word  0xffffffff                     @ 081faf94 ffffffff
sound_sample_033_pcm:
    .incbin "roms/2343.gba", 0x1faf98, 0x560  @ 081faf98 sha256=130971f0f409c6254883de17365a14e37e4e02e8c416c47fd7a2120a0709abb8
sound_sample_034_header:
    .word  0x00000c2d                     @ 081fb4f8 2d0c0000
    .word  0x0000022a                     @ 081fb4fc 2a020000
    .word  0xffffffff                     @ 081fb500 ffffffff
sound_sample_034_pcm:
    .incbin "roms/2343.gba", 0x1fb504, 0x22a  @ 081fb504 sha256=6d5fec3492c7a57a16ca771fd0794f283ba4046537ba415d0cd8ce86b73ce4cb
    .zero  0x2
sound_sample_035_header:
    .word  0x00000c2d                     @ 081fb730 2d0c0000
    .word  0x00000099                     @ 081fb734 99000000
    .word  0xffffffff                     @ 081fb738 ffffffff
sound_sample_035_pcm:
    .incbin "roms/2343.gba", 0x1fb73c, 0x99  @ 081fb73c sha256=e70669b6b8a477d09f6fc11abd09346ad2d20c9391abd1a3c2097c09da5b365e
    .zero  0x3
sound_sample_036_header:
    .word  0x00000c2d                     @ 081fb7d8 2d0c0000
    .word  0x000001eb                     @ 081fb7dc eb010000
    .word  0xffffffff                     @ 081fb7e0 ffffffff
sound_sample_036_pcm:
    .incbin "roms/2343.gba", 0x1fb7e4, 0x1eb  @ 081fb7e4 sha256=1277b3589f90db34e056554bfa8a3b4c4c390f775ba4170f51fb02b5e677f7af
    .zero  0x1
sound_sample_037_header:
    .word  0x00000c2d                     @ 081fb9d0 2d0c0000
    .word  0x00003a24                     @ 081fb9d4 243a0000
    .word  0xffffffff                     @ 081fb9d8 ffffffff
sound_sample_037_pcm:
    .incbin "roms/2343.gba", 0x1fb9dc, 0x3a24  @ 081fb9dc sha256=c3aed69a5a7b61ebb9dcd587d93db18a22795d16402bdb4d2de4793f724c1ad7
sound_sample_038_header:
    .word  0x00000c2d                     @ 081ff400 2d0c0000
    .word  0x00002eef                     @ 081ff404 ef2e0000
    .word  0xffffffff                     @ 081ff408 ffffffff
sound_sample_038_pcm:
    .incbin "roms/2343.gba", 0x1ff40c, 0x2eef  @ 081ff40c sha256=4230bb85bb1afe9296cbf972283d1b6c54cd7c96f0602c1b3a99f00f11343ec5
    .zero  0x1
sound_sample_039_header:
    .word  0x00000c2d                     @ 082022fc 2d0c0000
    .word  0x00001c15                     @ 08202300 151c0000
    .word  0xffffffff                     @ 08202304 ffffffff
sound_sample_039_pcm:
    .incbin "roms/2343.gba", 0x202308, 0x1c15  @ 08202308 sha256=7828ef5f088f08e8af1ff6c7889ab81b3cd4c4a5edaaf2de9d88869917f895df
    .zero  0x3
sound_sample_040_header:
    .word  0x00000c2d                     @ 08203f20 2d0c0000
    .word  0x00001b5d                     @ 08203f24 5d1b0000
    .word  0x000003f2                     @ 08203f28 f2030000
sound_sample_040_pcm:
    .incbin "roms/2343.gba", 0x203f2c, 0x1b5d  @ 08203f2c sha256=1bf5296093bde9b4e2955b39825d7087a34437fea8e9d660e9e81a9613ed20f6
    .zero  0x3
sound_sample_041_header:
    .word  0x00000c2d                     @ 08205a8c 2d0c0000
    .word  0x00001379                     @ 08205a90 79130000
    .word  0xffffffff                     @ 08205a94 ffffffff
sound_sample_041_pcm:
    .incbin "roms/2343.gba", 0x205a98, 0x1379  @ 08205a98 sha256=7a5ae912a8b748c8fac7b6e086eaab8b1eddb50d0389f5f61637454f83111727
    .zero  0x3
sound_sample_042_header:
    .word  0x00000c2d                     @ 08206e14 2d0c0000
    .word  0x0000093d                     @ 08206e18 3d090000
    .word  0x000004f9                     @ 08206e1c f9040000
sound_sample_042_pcm:
    .incbin "roms/2343.gba", 0x206e20, 0x93d  @ 08206e20 sha256=444bd25b7e5eed2d6c59671c90f9d33a8f6b0d92a19f1a68d44d44712d7bc59b
    .zero  0x3
sound_sample_043_header:
    .word  0x00000c2d                     @ 08207760 2d0c0000
    .word  0x00000d65                     @ 08207764 650d0000
    .word  0xffffffff                     @ 08207768 ffffffff
sound_sample_043_pcm:
    .incbin "roms/2343.gba", 0x20776c, 0xd65  @ 0820776c sha256=e7cf6277f6d994113177205ee88654603853cc6d08fc52c90967ae0584cafdf4
    .zero  0x3
sound_sample_044_header:
    .word  0x00000c2d                     @ 082084d4 2d0c0000
    .word  0x00005869                     @ 082084d8 69580000
    .word  0x00002c69                     @ 082084dc 692c0000
sound_sample_044_pcm:
    .incbin "roms/2343.gba", 0x2084e0, 0x5869  @ 082084e0 sha256=d24c5fe73d9ae4cdf4e6ebb32dca0b82cd48fd7d37e2d7cde1f4833ac5bd47e9
    .zero  0x3
sound_sample_045_header:
    .word  0x00000c2d                     @ 0820dd4c 2d0c0000
    .word  0x0000544b                     @ 0820dd50 4b540000
    .word  0x000020c7                     @ 0820dd54 c7200000
sound_sample_045_pcm:
    .incbin "roms/2343.gba", 0x20dd58, 0x544b  @ 0820dd58 sha256=aeef1c39157e0e3adf0f712b3232e96acdfe601f7b9bdd17c521125367548770
    .zero  0x1
sound_sample_046_header:
    .word  0x00000c2d                     @ 082131a4 2d0c0000
    .word  0x00002d5a                     @ 082131a8 5a2d0000
    .word  0xffffffff                     @ 082131ac ffffffff
sound_sample_046_pcm:
    .incbin "roms/2343.gba", 0x2131b0, 0x2d5a  @ 082131b0 sha256=e97c3efd42fad7da115b16f84b27d80bbc47629d7b254ada8ed5e111b44460ad
    .zero  0x2
sound_sample_047_header:
    .word  0x00000c2d                     @ 08215f0c 2d0c0000
    .word  0x00002d91                     @ 08215f10 912d0000
    .word  0xffffffff                     @ 08215f14 ffffffff
sound_sample_047_pcm:
    .incbin "roms/2343.gba", 0x215f18, 0x2d91  @ 08215f18 sha256=cb41db49017507f4ad8d24dd6d67bd071d2d1a69b7c3abddf4dcc0bd73eab83e
    .zero  0x3
sound_sample_048_header:
    .word  0x00000c2d                     @ 08218cac 2d0c0000
    .word  0x00002330                     @ 08218cb0 30230000
    .word  0xffffffff                     @ 08218cb4 ffffffff
sound_sample_048_pcm:
    .incbin "roms/2343.gba", 0x218cb8, 0x2330  @ 08218cb8 sha256=b7cf2d943030a7bbb6d3cf97fade7c276630a48512894339f37d52ce02447f8f
sound_sample_049_header:
    .word  0x00000c2d                     @ 0821afe8 2d0c0000
    .word  0x00004535                     @ 0821afec 35450000
    .word  0x000019f5                     @ 0821aff0 f5190000
sound_sample_049_pcm:
    .incbin "roms/2343.gba", 0x21aff4, 0x4535  @ 0821aff4 sha256=916c5fa3fbc1f20cb8d88b110f375893fe84338b28df5cafc981bf84413b6da1
    .zero  0x3
sound_sample_050_header:
    .word  0x00000c2d                     @ 0821f52c 2d0c0000
    .word  0x00001931                     @ 0821f530 31190000
    .word  0xffffffff                     @ 0821f534 ffffffff
sound_sample_050_pcm:
    .incbin "roms/2343.gba", 0x21f538, 0x1931  @ 0821f538 sha256=87cbffde1d1b69db3c85d04493cac72dc23c53af260b9c2548440d222f47ed73
    .zero  0x3
sound_sample_051_header:
    .word  0x00000c2d                     @ 08220e6c 2d0c0000
    .word  0x00002278                     @ 08220e70 78220000
    .word  0x00001c13                     @ 08220e74 131c0000
sound_sample_051_pcm:
    .incbin "roms/2343.gba", 0x220e78, 0x2278  @ 08220e78 sha256=76d53ad3a1d2e3b29a58a70c1e3ead755c88225bbf768deb85ad753cf9030c05
sound_sample_052_header:
    .word  0x00000c2d                     @ 082230f0 2d0c0000
    .word  0x000009da                     @ 082230f4 da090000
    .word  0x000008b6                     @ 082230f8 b6080000
sound_sample_052_pcm:
    .incbin "roms/2343.gba", 0x2230fc, 0x9da  @ 082230fc sha256=21b302c49cffe6d87f5bf769bec025394ade783de4f5224043af61298e575dd0
    .zero  0x2
sound_sample_053_header:
    .word  0x00000c2d                     @ 08223ad8 2d0c0000
    .word  0x0000110a                     @ 08223adc 0a110000
    .word  0x00000f86                     @ 08223ae0 860f0000
sound_sample_053_pcm:
    .incbin "roms/2343.gba", 0x223ae4, 0x110a  @ 08223ae4 sha256=a679517245ceaa873d82dea4ed6d07f98696fec5cd885ccee6004c2e55e547c1
    .zero  0x2
sound_sample_054_header:
    .word  0x00000c2d                     @ 08224bf0 2d0c0000
    .word  0x000031cb                     @ 08224bf4 cb310000
    .word  0xffffffff                     @ 08224bf8 ffffffff
sound_sample_054_pcm:
    .incbin "roms/2343.gba", 0x224bfc, 0x31cb  @ 08224bfc sha256=46af4943f25f3ebc5c85096d1a403935bb93b42c51aa792df5befd88cec0eb01
    .zero  0x1
sound_sample_055_header:
    .word  0x00000c2d                     @ 08227dc8 2d0c0000
    .word  0x000037a5                     @ 08227dcc a5370000
    .word  0xffffffff                     @ 08227dd0 ffffffff
sound_sample_055_pcm:
    .incbin "roms/2343.gba", 0x227dd4, 0x37a5  @ 08227dd4 sha256=f8aba12b19ee5fbebf89bdbf84c158c5acb2fb7577c8575f639e5c6d60b0204f
    .zero  0x3
sound_sample_056_header:
    .word  0x00000c2d                     @ 0822b57c 2d0c0000
    .word  0x00002eda                     @ 0822b580 da2e0000
    .word  0xffffffff                     @ 0822b584 ffffffff
sound_sample_056_pcm:
    .incbin "roms/2343.gba", 0x22b588, 0x2eda  @ 0822b588 sha256=89070d5b8ea7a9b77717375fbf7966564a06e144efc4448a35e7bcb61ae5a4bb
    .zero  0x2
sound_sample_057_header:
    .word  0x00000c2d                     @ 0822e464 2d0c0000
    .word  0x00002eec                     @ 0822e468 ec2e0000
    .word  0xffffffff                     @ 0822e46c ffffffff
sound_sample_057_pcm:
    .incbin "roms/2343.gba", 0x22e470, 0x2eec  @ 0822e470 sha256=952b109f17a4cf510acaaf89e5209b1b4e60af88be0b54dbcd880c5debf89b94
sound_sample_058_header:
    .word  0x00000aa7                     @ 0823135c a70a0000
    .word  0x00002ea7                     @ 08231360 a72e0000
    .word  0xffffffff                     @ 08231364 ffffffff
sound_sample_058_pcm:
    .incbin "roms/2343.gba", 0x231368, 0x2ea7  @ 08231368 sha256=cfe884749e08733c60210a0c68380e67461220efdfa5553d41acd583ed446f2e
    .zero  0x1
sound_sample_059_header:
    .word  0x00000aa7                     @ 08234210 a70a0000
    .word  0x00002ff3                     @ 08234214 f32f0000
    .word  0xffffffff                     @ 08234218 ffffffff
sound_sample_059_pcm:
    .incbin "roms/2343.gba", 0x23421c, 0x2ff3  @ 0823421c sha256=116fc4a837941515b37d5add80fbd55df03fd427b87710f2c2821b58d6a34ed7
    .zero  0x1
sound_sample_060_header:
    .word  0x00000c2d                     @ 08237210 2d0c0000
    .word  0x00001fc1                     @ 08237214 c11f0000
    .word  0xffffffff                     @ 08237218 ffffffff
sound_sample_060_pcm:
    .incbin "roms/2343.gba", 0x23721c, 0x1fc1  @ 0823721c sha256=83fcfaf9911f647a224d374566fde05228d0a0834f63a3321fba35889bedc930
    .zero  0x3
sound_sample_061_header:
    .word  0x00000aa7                     @ 082391e0 a70a0000
    .word  0x00001bfb                     @ 082391e4 fb1b0000
    .word  0xffffffff                     @ 082391e8 ffffffff
sound_sample_061_pcm:
    .incbin "roms/2343.gba", 0x2391ec, 0x1bfb  @ 082391ec sha256=83161c6dcbf7732054d7ed8687801f912cb7d922a6b48e2af2719bdee93a3b02
    .zero  0x1
sound_sample_062_header:
    .word  0x00000f38                     @ 0823ade8 380f0000
    .word  0x00006a64                     @ 0823adec 646a0000
    .word  0x000023e4                     @ 0823adf0 e4230000
sound_sample_062_pcm:
    .incbin "roms/2343.gba", 0x23adf4, 0x6a64  @ 0823adf4 sha256=bb8cab0f202b5d0f21f2bc4faa2f73c612c3a17acb6a12de0729dd547e8ceaaa
sound_sample_063_header:
    .word  0x00000f38                     @ 08241858 380f0000
    .word  0x000072dd                     @ 0824185c dd720000
    .word  0x00002a5d                     @ 08241860 5d2a0000
sound_sample_063_pcm:
    .incbin "roms/2343.gba", 0x241864, 0x72dd  @ 08241864 sha256=a03dd4ce59d07eaa6274bf6ea176c2a7ec5434c72b662aaafa0063b04e36deaf
    .zero  0x3
sound_sample_064_header:
    .word  0x00000c2d                     @ 08248b44 2d0c0000
    .word  0x000029d9                     @ 08248b48 d9290000
    .word  0x00000e18                     @ 08248b4c 180e0000
sound_sample_064_pcm:
    .incbin "roms/2343.gba", 0x248b50, 0x29d9  @ 08248b50 sha256=eb5b788cf42cbbb7cfdd4f39c51758b2015eb2acb6721afe5106c0241efd1209
    .zero  0x3
sound_sample_065_header:
    .word  0x00000aa7                     @ 0824b52c a70a0000
    .word  0x00001ca9                     @ 0824b530 a91c0000
    .word  0x000012d8                     @ 0824b534 d8120000
sound_sample_065_pcm:
    .incbin "roms/2343.gba", 0x24b538, 0x1ca9  @ 0824b538 sha256=cc0b1ce474959efbff2596d56d0ee4b601ea56dc51e96f387d5fb5901f482ea0
    .zero  0x3
sound_sample_066_header:
    .word  0x00000c2d                     @ 0824d1e4 2d0c0000
    .word  0x00001d47                     @ 0824d1e8 471d0000
    .word  0x00000bf6                     @ 0824d1ec f60b0000
sound_sample_066_pcm:
    .incbin "roms/2343.gba", 0x24d1f0, 0x1d47  @ 0824d1f0 sha256=b5554c914b8b6e33babac4358354bcf2760ea8c3e3bd7a8adb97a47df3adf0f6
    .zero  0x1
sound_sample_067_header:
    .word  0x00000c2d                     @ 0824ef38 2d0c0000
    .word  0x00002ed2                     @ 0824ef3c d22e0000
    .word  0xffffffff                     @ 0824ef40 ffffffff
sound_sample_067_pcm:
    .incbin "roms/2343.gba", 0x24ef44, 0x2ed2  @ 0824ef44 sha256=838664342acc6e34d18f9f2f4e5e9f8c38a892068304724bed000157e159920c
    .zero  0x2
sound_sample_068_header:
    .word  0x00000c2d                     @ 08251e18 2d0c0000
    .word  0x00001fb9                     @ 08251e1c b91f0000
    .word  0xffffffff                     @ 08251e20 ffffffff
sound_sample_068_pcm:
    .incbin "roms/2343.gba", 0x251e24, 0x1fb9  @ 08251e24 sha256=5c6c598e5979c301bdc54b45ce8330344ca3cb78267a4952dee98bc1262174d1
    .zero  0x3
sound_sample_069_header:
    .word  0x00000c2d                     @ 08253de0 2d0c0000
    .word  0x00000578                     @ 08253de4 78050000
    .word  0xffffffff                     @ 08253de8 ffffffff
sound_sample_069_pcm:
    .incbin "roms/2343.gba", 0x253dec, 0x578  @ 08253dec sha256=8756cacfc2ac2e1a25500c7ab9b2e9a2cbd0a6a6854ddf875bfab06095e33479
sound_sample_070_header:
    .word  0x00000c2d                     @ 08254364 2d0c0000
    .word  0x00001d78                     @ 08254368 781d0000
    .word  0x00000ab7                     @ 0825436c b70a0000
sound_sample_070_pcm:
    .incbin "roms/2343.gba", 0x254370, 0x1d78  @ 08254370 sha256=03ec555431eee2a2641ecb341f317324a5913edbb7b7faf09495868d8f2d9b3b
sound_sample_071_header:
    .word  0x00000c2d                     @ 082560e8 2d0c0000
    .word  0x00000e7d                     @ 082560ec 7d0e0000
    .word  0xffffffff                     @ 082560f0 ffffffff
sound_sample_071_pcm:
    .incbin "roms/2343.gba", 0x2560f4, 0xe7d  @ 082560f4 sha256=e081f4fb8eb09946840c3e4eabc5bd3bb106aa39c27f5e48af3583762462b609
    .zero  0x3
sound_sample_072_header:
    .word  0x00000c2d                     @ 08256f74 2d0c0000
    .word  0x000012a9                     @ 08256f78 a9120000
    .word  0xffffffff                     @ 08256f7c ffffffff
sound_sample_072_pcm:
    .incbin "roms/2343.gba", 0x256f80, 0x12a9  @ 08256f80 sha256=5af7bcac20a96169566592eda505476f4cd74838fd5c1d64b132a6cb05de1675
    .zero  0x3
sound_sample_073_header:
    .word  0x00000c2d                     @ 0825822c 2d0c0000
    .word  0x00001ab3                     @ 08258230 b31a0000
    .word  0xffffffff                     @ 08258234 ffffffff
sound_sample_073_pcm:
    .incbin "roms/2343.gba", 0x258238, 0x1ab3  @ 08258238 sha256=9ab304989fcf60b4957348a07d6d79c75c53216f2fcbdba51db3ee90a66cc3cd
    .zero  0x1
sound_sample_074_header:
    .word  0x00000c2d                     @ 08259cec 2d0c0000
    .word  0x00000cc1                     @ 08259cf0 c10c0000
    .word  0xffffffff                     @ 08259cf4 ffffffff
sound_sample_074_pcm:
    .incbin "roms/2343.gba", 0x259cf8, 0xcc1  @ 08259cf8 sha256=dedc822df940a0fec612d36629841f44e8cfeb8f9845d9c28a4a06ea38e5e758
    .zero  0x3
sound_sample_075_header:
    .word  0x00000c2d                     @ 0825a9bc 2d0c0000
    .word  0x00001aa1                     @ 0825a9c0 a11a0000
    .word  0xffffffff                     @ 0825a9c4 ffffffff
sound_sample_075_pcm:
    .incbin "roms/2343.gba", 0x25a9c8, 0x1aa1  @ 0825a9c8 sha256=a82c94db66626bbcff53f5c3ddda5c2f7142d22f438cf348cf8c38e9c78db60f
    .zero  0x3
sound_sample_076_header:
    .word  0x00000c2d                     @ 0825c46c 2d0c0000
    .word  0x0000083a                     @ 0825c470 3a080000
    .word  0xffffffff                     @ 0825c474 ffffffff
sound_sample_076_pcm:
    .incbin "roms/2343.gba", 0x25c478, 0x83a  @ 0825c478 sha256=7c16de67d376869986a8d69824e5dfe0306b389afd0f2d468e93878f775a2bef
    .zero  0x2
sound_sample_077_header:
    .word  0x00000c2d                     @ 0825ccb4 2d0c0000
    .word  0x00000b3c                     @ 0825ccb8 3c0b0000
    .word  0xffffffff                     @ 0825ccbc ffffffff
sound_sample_077_pcm:
    .incbin "roms/2343.gba", 0x25ccc0, 0xb3c  @ 0825ccc0 sha256=017cd32a6957d177911cafec3f1c541e9f5141e1909ed082ccd594e397eea2cb
sound_sample_078_header:
    .word  0x00000c2d                     @ 0825d7fc 2d0c0000
    .word  0x000013d7                     @ 0825d800 d7130000
    .word  0xffffffff                     @ 0825d804 ffffffff
sound_sample_078_pcm:
    .incbin "roms/2343.gba", 0x25d808, 0x13d7  @ 0825d808 sha256=e71efafc355cf55c50304f997a6f0dea6f099f873529eef929b5f6fbdac3949f
    .zero  0x1
sound_sample_079_header:
    .word  0x00000c2d                     @ 0825ebe0 2d0c0000
    .word  0x0000087a                     @ 0825ebe4 7a080000
    .word  0xffffffff                     @ 0825ebe8 ffffffff
sound_sample_079_pcm:
    .incbin "roms/2343.gba", 0x25ebec, 0x87a  @ 0825ebec sha256=ecef1a95faa978c8ad2016f7df0ebf3418a45d34fc61ad247216c096ba7c8e1c
    .zero  0x2
sound_sample_080_header:
    .word  0x00000c2d                     @ 0825f468 2d0c0000
    .word  0x00000a5a                     @ 0825f46c 5a0a0000
    .word  0xffffffff                     @ 0825f470 ffffffff
sound_sample_080_pcm:
    .incbin "roms/2343.gba", 0x25f474, 0xa5a  @ 0825f474 sha256=70b05f399274de735b04688e7c829e85cd2d925a85a986cfdf293181118de1ae
    .zero  0x2
sound_sample_081_header:
    .word  0x00000c2d                     @ 0825fed0 2d0c0000
    .word  0x00000710                     @ 0825fed4 10070000
    .word  0xffffffff                     @ 0825fed8 ffffffff
sound_sample_081_pcm:
    .incbin "roms/2343.gba", 0x25fedc, 0x710  @ 0825fedc sha256=5ee5ab43fdd7d7a1ae7e18d6c185a6e49069686bbd05a790f56df77ae372b56c
sound_sample_082_header:
    .word  0x00000c2d                     @ 082605ec 2d0c0000
    .word  0x000006ee                     @ 082605f0 ee060000
    .word  0xffffffff                     @ 082605f4 ffffffff
sound_sample_082_pcm:
    .incbin "roms/2343.gba", 0x2605f8, 0x6ee  @ 082605f8 sha256=28f21adbd32f8ca8d99db083dfb6d946b4478c7eaa00ed29d698b2b11edd15ab
    .zero  0x2
sound_sample_083_header:
    .word  0x00000c2d                     @ 08260ce8 2d0c0000
    .word  0x00001c44                     @ 08260cec 441c0000
    .word  0xffffffff                     @ 08260cf0 ffffffff
sound_sample_083_pcm:
    .incbin "roms/2343.gba", 0x260cf4, 0x1c44  @ 08260cf4 sha256=524797fdd92bc4c4a4fa91f44d75352fbef5980702c86855d9bb9446822b53fc
sound_sample_084_header:
    .word  0x00000c2d                     @ 08262938 2d0c0000
    .word  0x00002197                     @ 0826293c 97210000
    .word  0xffffffff                     @ 08262940 ffffffff
sound_sample_084_pcm:
    .incbin "roms/2343.gba", 0x262944, 0x2197  @ 08262944 sha256=98038a63b3caf86f67fe34b85644e28df5a7dc35d1258385dd9bb50b9e066e65
    .zero  0x1
sound_sample_085_header:
    .word  0x00000c2d                     @ 08264adc 2d0c0000
    .word  0x00002dec                     @ 08264ae0 ec2d0000
    .word  0xffffffff                     @ 08264ae4 ffffffff
sound_sample_085_pcm:
    .incbin "roms/2343.gba", 0x264ae8, 0x2dec  @ 08264ae8 sha256=c41be1af69d7b011a3100a5ccf6653321f96334ada89e8f87261980ff72863d4
sound_sample_086_header:
    .word  0x00000c2d                     @ 082678d4 2d0c0000
    .word  0x00001c67                     @ 082678d8 671c0000
    .word  0xffffffff                     @ 082678dc ffffffff
sound_sample_086_pcm:
    .incbin "roms/2343.gba", 0x2678e0, 0x1c67  @ 082678e0 sha256=24f4e0e289b2d9a021f050dc8558c0e6cd5f9be28312e10047ef75b055e1ddf6
    .zero  0x1
sound_sample_087_header:
    .word  0x00000c2d                     @ 08269548 2d0c0000
    .word  0x00005dde                     @ 0826954c de5d0000
    .word  0x0000216d                     @ 08269550 6d210000
sound_sample_087_pcm:
    .incbin "roms/2343.gba", 0x269554, 0x5dde  @ 08269554 sha256=861d390e99e099a396da8b06e30379b288afb8b65c703063c82021ccf23357ac
    .zero  0x2
sound_sample_088_header:
    .word  0x00000c2d                     @ 0826f334 2d0c0000
    .word  0x000059e1                     @ 0826f338 e1590000
    .word  0x000020d8                     @ 0826f33c d8200000
sound_sample_088_pcm:
    .incbin "roms/2343.gba", 0x26f340, 0x59e1  @ 0826f340 sha256=2dfee6c7c9e546c2709fb06e5251a5852cab9366561a0452c0539bac7f532864
    .zero  0x3
sound_sample_089_header:
    .word  0x00000c2d                     @ 08274d24 2d0c0000
    .word  0x00005c23                     @ 08274d28 235c0000
    .word  0x00001e85                     @ 08274d2c 851e0000
sound_sample_089_pcm:
    .incbin "roms/2343.gba", 0x274d30, 0x5c23  @ 08274d30 sha256=173dce04f6bc803e7fc9e32ab31cbfdc025d08d41ce8e1f30b1fdeda373359ee
    .zero  0x1
sound_sample_090_header:
    .word  0x00000c2d                     @ 0827a954 2d0c0000
    .word  0x00005f2f                     @ 0827a958 2f5f0000
    .word  0x00002218                     @ 0827a95c 18220000
sound_sample_090_pcm:
    .incbin "roms/2343.gba", 0x27a960, 0x5f2f  @ 0827a960 sha256=2ab26cb0802507b9bff3605e971412a162d7e1b32e7eb6952e2c6a034df9a522
    .zero  0x1
sound_sample_091_header:
    .word  0x00000c2d                     @ 08280890 2d0c0000
    .word  0x00005d4b                     @ 08280894 4b5d0000
    .word  0x000020bd                     @ 08280898 bd200000
sound_sample_091_pcm:
    .incbin "roms/2343.gba", 0x28089c, 0x5d4b  @ 0828089c sha256=29d700c05b4531f1e4d5a9cec7834ddb7236ee79b3ec47d73b676c99dbcfd9ab
    .zero  0x1
sound_sample_092_header:
    .word  0x00000c2d                     @ 082865e8 2d0c0000
    .word  0x00005f4e                     @ 082865ec 4e5f0000
    .word  0x00001fe4                     @ 082865f0 e41f0000
sound_sample_092_pcm:
    .incbin "roms/2343.gba", 0x2865f4, 0x5f4e  @ 082865f4 sha256=0118fbc57c882ef897f31977cd125e40661f5face78d25f79473a54500459a7a
    .zero  0x2
sound_sample_093_header:
    .word  0x00000c2d                     @ 0828c544 2d0c0000
    .word  0x00005d88                     @ 0828c548 885d0000
    .word  0x00002025                     @ 0828c54c 25200000
sound_sample_093_pcm:
    .incbin "roms/2343.gba", 0x28c550, 0x5d88  @ 0828c550 sha256=0d548b710afce2dfd2dc111b3401c7955349912e472ef79ad631c396b2602816
sound_sample_094_header:
    .word  0x00000c2d                     @ 082922d8 2d0c0000
    .word  0x00005b4d                     @ 082922dc 4d5b0000
    .word  0x00001fb5                     @ 082922e0 b51f0000
sound_sample_094_pcm:
    .incbin "roms/2343.gba", 0x2922e4, 0x5b4d  @ 082922e4 sha256=f258615ca799738b366db591fa51a588393049b36762e90dc8ec1ac7052a7c9f
    .zero  0x3
sound_sample_095_header:
    .word  0x00000c2d                     @ 08297e34 2d0c0000
    .word  0x00005f2c                     @ 08297e38 2c5f0000
    .word  0x00002045                     @ 08297e3c 45200000
sound_sample_095_pcm:
    .incbin "roms/2343.gba", 0x297e40, 0x5f2c  @ 08297e40 sha256=bedf4f58581a0e7e03a014fc3badde72ad69955228c2b779c801ef860e6039da
sound_sample_096_header:
    .word  0x00000c2d                     @ 0829dd6c 2d0c0000
    .word  0x00002af6                     @ 0829dd70 f62a0000
    .word  0xffffffff                     @ 0829dd74 ffffffff
sound_sample_096_pcm:
    .incbin "roms/2343.gba", 0x29dd78, 0x2af6  @ 0829dd78 sha256=3ba8485b182852a9c2f8fffb71c8c3e844f508ef61212ce56fc42449ca40ec73
    .zero  0x2
sound_sample_097_header:
    .word  0x00000c2d                     @ 082a0870 2d0c0000
    .word  0x00002be1                     @ 082a0874 e12b0000
    .word  0xffffffff                     @ 082a0878 ffffffff
sound_sample_097_pcm:
    .incbin "roms/2343.gba", 0x2a087c, 0x2be1  @ 082a087c sha256=017d4067cc4cde2c977c49628d6b6ba027069177301f555b3f2ffa29b975eaa3
    .zero  0x3
sound_sample_098_header:
    .word  0x00000c2d                     @ 082a3460 2d0c0000
    .word  0x00002d38                     @ 082a3464 382d0000
    .word  0xffffffff                     @ 082a3468 ffffffff
sound_sample_098_pcm:
    .incbin "roms/2343.gba", 0x2a346c, 0x2d38  @ 082a346c sha256=249a8f90a8b2c577d443c43f2389283076c5e58b1699e55858511ac4124d4c8a
sound_sample_099_header:
    .word  0x00000c2d                     @ 082a61a4 2d0c0000
    .word  0x000029c8                     @ 082a61a8 c8290000
    .word  0xffffffff                     @ 082a61ac ffffffff
sound_sample_099_pcm:
    .incbin "roms/2343.gba", 0x2a61b0, 0x29c8  @ 082a61b0 sha256=31cb233dd5b4148d52355784f6f3327bc8844e9fb3ccc4b18e155106d28ac467
sound_sample_100_header:
    .word  0x00000c2d                     @ 082a8b78 2d0c0000
    .word  0x00002ab3                     @ 082a8b7c b32a0000
    .word  0xffffffff                     @ 082a8b80 ffffffff
sound_sample_100_pcm:
    .incbin "roms/2343.gba", 0x2a8b84, 0x2ab3  @ 082a8b84 sha256=e76e76708b98e3cd728e9bf375592425dbdaf91cd2891748f58d047b5a97c52f
    .zero  0x1
sound_sample_101_header:
    .word  0x00000c2d                     @ 082ab638 2d0c0000
    .word  0x00002c11                     @ 082ab63c 112c0000
    .word  0xffffffff                     @ 082ab640 ffffffff
sound_sample_101_pcm:
    .incbin "roms/2343.gba", 0x2ab644, 0x2c11  @ 082ab644 sha256=263d5678279841bde306f3b9d7fe97aa3ab8213fb7392d1f56594833aff83d29
    .zero  0x3
sound_sample_102_header:
    .word  0x00000c2d                     @ 082ae258 2d0c0000
    .word  0x0000271a                     @ 082ae25c 1a270000
    .word  0xffffffff                     @ 082ae260 ffffffff
sound_sample_102_pcm:
    .incbin "roms/2343.gba", 0x2ae264, 0x271a  @ 082ae264 sha256=bb4836a69e85427e6f518a2742619f95fe303feea607061ff655d844a75937dc
    .zero  0x2
sound_sample_103_header:
    .word  0x00000c2d                     @ 082b0980 2d0c0000
    .word  0x0000283b                     @ 082b0984 3b280000
    .word  0xffffffff                     @ 082b0988 ffffffff
sound_sample_103_pcm:
    .incbin "roms/2343.gba", 0x2b098c, 0x283b  @ 082b098c sha256=e9bf1c532166649195d567ac3a22f2e628fd435a4494add263e14a032570636d
    .zero  0x1
sound_sample_104_header:
    .word  0x00000c2d                     @ 082b31c8 2d0c0000
    .word  0x00002421                     @ 082b31cc 21240000
    .word  0xffffffff                     @ 082b31d0 ffffffff
sound_sample_104_pcm:
    .incbin "roms/2343.gba", 0x2b31d4, 0x2421  @ 082b31d4 sha256=f0969a2729fff133b197be1d8e4e4e548ccc98ca4837fee5a81d73550b439822
    .zero  0x3
sound_sample_105_header:
    .word  0x00000c2d                     @ 082b55f8 2d0c0000
    .word  0x00002a90                     @ 082b55fc 902a0000
    .word  0xffffffff                     @ 082b5600 ffffffff
sound_sample_105_pcm:
    .incbin "roms/2343.gba", 0x2b5604, 0x2a90  @ 082b5604 sha256=71ec4c823c3f14f58f06312a6e240df7d9889675096823436305072a44ba1208
sound_sample_106_header:
    .word  0x00000c2d                     @ 082b8094 2d0c0000
    .word  0x0000286b                     @ 082b8098 6b280000
    .word  0xffffffff                     @ 082b809c ffffffff
sound_sample_106_pcm:
    .incbin "roms/2343.gba", 0x2b80a0, 0x286b  @ 082b80a0 sha256=af0f00b850480619597b051c589185ad7c802d68d5fa4a7378313c740d99afdd
    .zero  0x1
sound_sample_107_header:
    .word  0x00000c2d                     @ 082ba90c 2d0c0000
    .word  0x000024d5                     @ 082ba910 d5240000
    .word  0xffffffff                     @ 082ba914 ffffffff
sound_sample_107_pcm:
    .incbin "roms/2343.gba", 0x2ba918, 0x24d5  @ 082ba918 sha256=158c39f48c5956118155dee630192ac2afe2595b150557d5e651f3811964919b
    .zero  0x3
sound_sample_108_header:
    .word  0x00000c2d                     @ 082bcdf0 2d0c0000
    .word  0x00002299                     @ 082bcdf4 99220000
    .word  0xffffffff                     @ 082bcdf8 ffffffff
sound_sample_108_pcm:
    .incbin "roms/2343.gba", 0x2bcdfc, 0x2299  @ 082bcdfc sha256=3595ffc1c977ff1a267a236abb11bba56bae83aca439930b617f1bdf63727425
    .zero  0x3
sound_sample_109_header:
    .word  0x00000c2d                     @ 082bf098 2d0c0000
    .word  0x000027f1                     @ 082bf09c f1270000
    .word  0xffffffff                     @ 082bf0a0 ffffffff
sound_sample_109_pcm:
    .incbin "roms/2343.gba", 0x2bf0a4, 0x27f1  @ 082bf0a4 sha256=998bc53af4760ce2efca5b1aa03c003821fe87583beb35392ae2aad908eedb27
    .zero  0x3
sound_sample_110_header:
    .word  0x00000c2d                     @ 082c1898 2d0c0000
    .word  0x00002113                     @ 082c189c 13210000
    .word  0xffffffff                     @ 082c18a0 ffffffff
sound_sample_110_pcm:
    .incbin "roms/2343.gba", 0x2c18a4, 0x2113  @ 082c18a4 sha256=38ad07b9f7b125fc740b49f54ef3c7fa36257c4e816d656f75c156e6df545c7d
    .zero  0x1
sound_sample_111_header:
    .word  0x00000c2d                     @ 082c39b8 2d0c0000
    .word  0x000020a7                     @ 082c39bc a7200000
    .word  0xffffffff                     @ 082c39c0 ffffffff
sound_sample_111_pcm:
    .incbin "roms/2343.gba", 0x2c39c4, 0x20a7  @ 082c39c4 sha256=e2bbd15afd188ff24511a1cbb76fabe3e83ede207f88ac5f4af5aa07e3ec73ac
    .zero  0x1
sound_sample_112_header:
    .word  0x00000c2d                     @ 082c5a6c 2d0c0000
    .word  0x000009ab                     @ 082c5a70 ab090000
    .word  0xffffffff                     @ 082c5a74 ffffffff
sound_sample_112_pcm:
    .incbin "roms/2343.gba", 0x2c5a78, 0x9ab  @ 082c5a78 sha256=ac1e3d5ca78d4f54f6384ec8c2f964be867111ffb7f8493488395ec7e355df20
    .zero  0x1
sound_sample_113_header:
    .word  0x00000c2d                     @ 082c6424 2d0c0000
    .word  0x000007c2                     @ 082c6428 c2070000
    .word  0xffffffff                     @ 082c642c ffffffff
sound_sample_113_pcm:
    .incbin "roms/2343.gba", 0x2c6430, 0x7c2  @ 082c6430 sha256=40a43b40ae47ad89af1c712df1373d3014e41b114f3b35a53f464ebe8510dabd
    .zero  0x2
sound_sample_114_header:
    .word  0x00000c2d                     @ 082c6bf4 2d0c0000
    .word  0x00001397                     @ 082c6bf8 97130000
    .word  0xffffffff                     @ 082c6bfc ffffffff
sound_sample_114_pcm:
    .incbin "roms/2343.gba", 0x2c6c00, 0x1397  @ 082c6c00 sha256=9d0e2885c9a280c81b45d24d8810715932116f4fe1a38f15232b04cee220fc80
    .zero  0x1
sound_sample_115_header:
    .word  0x00000c2d                     @ 082c7f98 2d0c0000
    .word  0x000003ac                     @ 082c7f9c ac030000
    .word  0xffffffff                     @ 082c7fa0 ffffffff
sound_sample_115_pcm:
    .incbin "roms/2343.gba", 0x2c7fa4, 0x3ac  @ 082c7fa4 sha256=3639e61b387a895f04d09e1ad8274b07dbf80a37faf2db76c610acac52ed6afd
sound_sample_116_header:
    .word  0x00000c2d                     @ 082c8350 2d0c0000
    .word  0x000018e7                     @ 082c8354 e7180000
    .word  0xffffffff                     @ 082c8358 ffffffff
sound_sample_116_pcm:
    .incbin "roms/2343.gba", 0x2c835c, 0x18e7  @ 082c835c sha256=4e309991153edec1ee5aa1c0fbcd1ebdc5e1b1d46d9d61b96994b826d916c7ae
    .zero  0x1
sound_sample_117_header:
    .word  0x00000c2d                     @ 082c9c44 2d0c0000
    .word  0x0000261a                     @ 082c9c48 1a260000
    .word  0xffffffff                     @ 082c9c4c ffffffff
sound_sample_117_pcm:
    .incbin "roms/2343.gba", 0x2c9c50, 0x261a  @ 082c9c50 sha256=1c1153efa252a7757add87f0c427748aa25bb4571f5a3d8c35acd5c19d7d1e45
    .zero  0x2
sound_sample_118_header:
    .word  0x00000c2d                     @ 082cc26c 2d0c0000
    .word  0x0000107c                     @ 082cc270 7c100000
    .word  0xffffffff                     @ 082cc274 ffffffff
sound_sample_118_pcm:
    .incbin "roms/2343.gba", 0x2cc278, 0x107c  @ 082cc278 sha256=507589c308566509fa6435b95bde43ea26dbb50511305bc4def2526716be9463
sound_sample_119_header:
    .word  0x00000c2d                     @ 082cd2f4 2d0c0000
    .word  0x000006f7                     @ 082cd2f8 f7060000
    .word  0xffffffff                     @ 082cd2fc ffffffff
sound_sample_119_pcm:
    .incbin "roms/2343.gba", 0x2cd300, 0x6f7  @ 082cd300 sha256=b0db4dac6740c2e97e08b5eca30f0b73235ae7213032760d6a4e793520e3dd9f
    .zero  0x1
sound_sample_120_header:
    .word  0x00000c2d                     @ 082cd9f8 2d0c0000
    .word  0x00001ac3                     @ 082cd9fc c31a0000
    .word  0xffffffff                     @ 082cda00 ffffffff
sound_sample_120_pcm:
    .incbin "roms/2343.gba", 0x2cda04, 0x1ac3  @ 082cda04 sha256=0b84506e4990f11a6a13933b1c9499f8e6382fcac0663c2d55531d86bacd03f1
    .zero  0x1
sound_sample_121_header:
    .word  0x00000c2d                     @ 082cf4c8 2d0c0000
    .word  0x00000488                     @ 082cf4cc 88040000
    .word  0xffffffff                     @ 082cf4d0 ffffffff
sound_sample_121_pcm:
    .incbin "roms/2343.gba", 0x2cf4d4, 0x488  @ 082cf4d4 sha256=0ecd2d6a079bee75db4adf814a69b8dff5a5437028877cb05b5db83925527a18
sound_sample_122_header:
    .word  0x00000c2d                     @ 082cf95c 2d0c0000
    .word  0x00000647                     @ 082cf960 47060000
    .word  0xffffffff                     @ 082cf964 ffffffff
sound_sample_122_pcm:
    .incbin "roms/2343.gba", 0x2cf968, 0x647  @ 082cf968 sha256=925038fea3844a2a3ea60222fb50e0f4966384be374d8f096f293d765a8c0825
    .zero  0x1
sound_sample_123_header:
    .word  0x00000c2d                     @ 082cffb0 2d0c0000
    .word  0x00001046                     @ 082cffb4 46100000
    .word  0xffffffff                     @ 082cffb8 ffffffff
sound_sample_123_pcm:
    .incbin "roms/2343.gba", 0x2cffbc, 0x1046  @ 082cffbc sha256=d84e309806f9e34a865105f9041c14a57197886ebc85f71fe58b8ec052b808b8
    .zero  0x2
sound_sample_124_header:
    .word  0x00000c2d                     @ 082d1004 2d0c0000
    .word  0x00000201                     @ 082d1008 01020000
    .word  0xffffffff                     @ 082d100c ffffffff
sound_sample_124_pcm:
    .incbin "roms/2343.gba", 0x2d1010, 0x201  @ 082d1010 sha256=9ebab2145e0dca1c731d43c4e165e7d47fb87aeb386814a2232ba01f3a567f0d
    .zero  0x3
sound_sample_125_header:
    .word  0x00000c2d                     @ 082d1214 2d0c0000
    .word  0x0000097f                     @ 082d1218 7f090000
    .word  0xffffffff                     @ 082d121c ffffffff
sound_sample_125_pcm:
    .incbin "roms/2343.gba", 0x2d1220, 0x97f  @ 082d1220 sha256=fed0157e85f3e36628913364114bbc74f0389194edb7d0d1878bc283c0e9ab81
    .zero  0x1
sound_sample_126_header:
    .word  0x00000c2d                     @ 082d1ba0 2d0c0000
    .word  0x00001029                     @ 082d1ba4 29100000
    .word  0xffffffff                     @ 082d1ba8 ffffffff
sound_sample_126_pcm:
    .incbin "roms/2343.gba", 0x2d1bac, 0x1029  @ 082d1bac sha256=9dc1f496bd7444209feb9c82879be887f759535ec59502e6a7ba3fc204487921
    .zero  0x3
sound_sample_127_header:
    .word  0x00000c2d                     @ 082d2bd8 2d0c0000
    .word  0x00000537                     @ 082d2bdc 37050000
    .word  0xffffffff                     @ 082d2be0 ffffffff
sound_sample_127_pcm:
    .incbin "roms/2343.gba", 0x2d2be4, 0x537  @ 082d2be4 sha256=0e1f1a9abf7a179a710a6231a97f1062c4e82a2c69777266cb815fcd9a3128a1
    .zero  0x1
sound_sample_128_header:
    .word  0x00000c2d                     @ 082d311c 2d0c0000
    .word  0x00000a08                     @ 082d3120 080a0000
    .word  0xffffffff                     @ 082d3124 ffffffff
sound_sample_128_pcm:
    .incbin "roms/2343.gba", 0x2d3128, 0xa08  @ 082d3128 sha256=269d4bc27029ba00c966d8fdcf6c329038ef77fa52d3e4e5d49c0ad0fd8271c7
sound_sample_129_header:
    .word  0x00000c2d                     @ 082d3b30 2d0c0000
    .word  0x000013b9                     @ 082d3b34 b9130000
    .word  0xffffffff                     @ 082d3b38 ffffffff
sound_sample_129_pcm:
    .incbin "roms/2343.gba", 0x2d3b3c, 0x13b9  @ 082d3b3c sha256=d93fcd79c67c03ccac20fd7258ce7e388a499935b5cae2d0283556ca8c6f9a75
    .zero  0x3
sound_sample_130_header:
    .word  0x00000c2d                     @ 082d4ef8 2d0c0000
    .word  0x000006e3                     @ 082d4efc e3060000
    .word  0xffffffff                     @ 082d4f00 ffffffff
sound_sample_130_pcm:
    .incbin "roms/2343.gba", 0x2d4f04, 0x6e3  @ 082d4f04 sha256=d2de9c6cd46811db8ed939bf6dc271c92e2ec8c854613d66d0314ad4ca58b498
    .zero  0x1
sound_sample_131_header:
    .word  0x00000c2d                     @ 082d55e8 2d0c0000
    .word  0x000016b7                     @ 082d55ec b7160000
    .word  0xffffffff                     @ 082d55f0 ffffffff
sound_sample_131_pcm:
    .incbin "roms/2343.gba", 0x2d55f4, 0x16b7  @ 082d55f4 sha256=bc00b01b336c68697e4737adb035376ce39d4f59532db679a38ed426a94d801d
    .zero  0x1
sound_sample_132_header:
    .word  0x00000c2d                     @ 082d6cac 2d0c0000
    .word  0x00001fa2                     @ 082d6cb0 a21f0000
    .word  0xffffffff                     @ 082d6cb4 ffffffff
sound_sample_132_pcm:
    .incbin "roms/2343.gba", 0x2d6cb8, 0x1fa2  @ 082d6cb8 sha256=ff2122bdee3b19689e95912f60066166bede28950e3afe3d83d1cc4fc05d0038
    .zero  0x2
sound_sample_133_header:
    .word  0x00000c2d                     @ 082d8c5c 2d0c0000
    .word  0x0000183b                     @ 082d8c60 3b180000
    .word  0xffffffff                     @ 082d8c64 ffffffff
sound_sample_133_pcm:
    .incbin "roms/2343.gba", 0x2d8c68, 0x183b  @ 082d8c68 sha256=fa1b2a758ce12902be5af7e35eb01991f432b943d77d1484bf1208c442b49843
    .zero  0x1
sound_sample_134_header:
    .word  0x00000c2d                     @ 082da4a4 2d0c0000
    .word  0x00001fd9                     @ 082da4a8 d91f0000
    .word  0xffffffff                     @ 082da4ac ffffffff
sound_sample_134_pcm:
    .incbin "roms/2343.gba", 0x2da4b0, 0x1fd9  @ 082da4b0 sha256=eb6c60cf7cbe285f380e47446fa1589430dcf543e39d51287bf9e26e1153dfd1
    .zero  0x3
sound_sample_135_header:
    .word  0x00000f38                     @ 082dc48c 380f0000
    .word  0x000034f4                     @ 082dc490 f4340000
    .word  0x000025bc                     @ 082dc494 bc250000
sound_sample_135_pcm:
    .incbin "roms/2343.gba", 0x2dc498, 0x34f4  @ 082dc498 sha256=bcc856dd9af0ba5dc2ee16f670cabe043839483f7639feeeea11d587ec4034c8
sound_sample_136_header:
    .word  0x00000f38                     @ 082df98c 380f0000
    .word  0x000041f4                     @ 082df990 f4410000
    .word  0x00003373                     @ 082df994 73330000
sound_sample_136_pcm:
    .incbin "roms/2343.gba", 0x2df998, 0x41f4  @ 082df998 sha256=fb03fdfc060f61d9138e31fd08756f703fd1edbc06283e1896191020e7ac71ce
sound_sample_137_header:
    .word  0x00000f38                     @ 082e3b8c 380f0000
    .word  0x0000233d                     @ 082e3b90 3d230000
    .word  0x0000143c                     @ 082e3b94 3c140000
sound_sample_137_pcm:
    .incbin "roms/2343.gba", 0x2e3b98, 0x233d  @ 082e3b98 sha256=5a50361035b1594309996c5536897fee9c68a801f6c19395ae07c7f2a6b17c77
    .zero  0x3
sound_sample_138_header:
    .word  0x00000c2d                     @ 082e5ed8 2d0c0000
    .word  0x000025c0                     @ 082e5edc c0250000
    .word  0xffffffff                     @ 082e5ee0 ffffffff
sound_sample_138_pcm:
    .incbin "roms/2343.gba", 0x2e5ee4, 0x25c0  @ 082e5ee4 sha256=9667b93306651040baf2262cdea031e059174c0131750d8b9b11b7220bdecaab
sound_sample_139_header:
    .word  0x00000c2d                     @ 082e84a4 2d0c0000
    .word  0x00002581                     @ 082e84a8 81250000
    .word  0x00000bc0                     @ 082e84ac c00b0000
sound_sample_139_pcm:
    .incbin "roms/2343.gba", 0x2e84b0, 0x2581  @ 082e84b0 sha256=f564441f7e11bf93706e443e43d80193eec82f97c29557317efbd41e8f3c2a18
    .zero  0x3
sound_sample_140_header:
    .word  0x00000c2d                     @ 082eaa34 2d0c0000
    .word  0x000032ee                     @ 082eaa38 ee320000
    .word  0x00000f6c                     @ 082eaa3c 6c0f0000
sound_sample_140_pcm:
    .incbin "roms/2343.gba", 0x2eaa40, 0x32ee  @ 082eaa40 sha256=99cfacc4e21b695bb8933206f81054c6419d0f7c6688fb45fc85fc20ddbee430
    .zero  0x2
sound_sample_141_header:
    .word  0x00000aa7                     @ 082edd30 a70a0000
    .word  0x0000571f                     @ 082edd34 1f570000
    .word  0x00002020                     @ 082edd38 20200000
sound_sample_141_pcm:
    .incbin "roms/2343.gba", 0x2edd3c, 0x571f  @ 082edd3c sha256=c315a7d91286e63656d5564be9e2b812e5d5c744e7a8395954ccdb5ab5cc8b2e
    .zero  0x1
sound_sample_142_header:
    .word  0x00000aa7                     @ 082f345c a70a0000
    .word  0x0000872a                     @ 082f3460 2a870000
    .word  0x000041ab                     @ 082f3464 ab410000
sound_sample_142_pcm:
    .incbin "roms/2343.gba", 0x2f3468, 0x872a  @ 082f3468 sha256=3a9d8e3d3af5d1a90f3502e06c6973a21d86eac84ae7ef5770ca4079b4485c31
    .zero  0x2
sound_sample_143_header:
    .word  0x00000aa7                     @ 082fbb94 a70a0000
    .word  0x00002323                     @ 082fbb98 23230000
    .word  0xffffffff                     @ 082fbb9c ffffffff
sound_sample_143_pcm:
    .incbin "roms/2343.gba", 0x2fbba0, 0x2323  @ 082fbba0 sha256=6e002544a75bdf2fb7570054fc2ddbe63b86221f404cf8eebe6f6ff3661d0155
    .zero  0x1
sound_sample_144_header:
    .word  0x00000c2d                     @ 082fdec4 2d0c0000
    .word  0x00003de4                     @ 082fdec8 e43d0000
    .word  0x00001f44                     @ 082fdecc 441f0000
sound_sample_144_pcm:
    .incbin "roms/2343.gba", 0x2fded0, 0x3de4  @ 082fded0 sha256=01f6365775b3d728712e959b4e62528d7eb33949b1c97cdffd6f83d8d0f1eb68
sound_sample_145_header:
    .word  0x00000c2d                     @ 08301cb4 2d0c0000
    .word  0x00003e27                     @ 08301cb8 273e0000
    .word  0x00001f47                     @ 08301cbc 471f0000
sound_sample_145_pcm:
    .incbin "roms/2343.gba", 0x301cc0, 0x3e27  @ 08301cc0 sha256=217c2750c28c7b529f7b13a3fb7bca4469e49e771347efdb56d2296a2a3307f3
    .zero  0x1
sound_sample_146_header:
    .word  0x00000c2d                     @ 08305ae8 2d0c0000
    .word  0x00003e17                     @ 08305aec 173e0000
    .word  0x00001f47                     @ 08305af0 471f0000
sound_sample_146_pcm:
    .incbin "roms/2343.gba", 0x305af4, 0x3e17  @ 08305af4 sha256=c58a174289e6a2c061640389c16759ac8e75a8c2ada15fbccd5c02189a7fa6b1
    .zero  0x1
sound_sample_147_header:
    .word  0x00000c2d                     @ 0830990c 2d0c0000
    .word  0x00003db5                     @ 08309910 b53d0000
    .word  0x00001f45                     @ 08309914 451f0000
sound_sample_147_pcm:
    .incbin "roms/2343.gba", 0x309918, 0x3db5  @ 08309918 sha256=77582098b80a8197756241cd99bc47ee557b6dd8a2137643d1bb79c11d82ef33
    .zero  0x3
sound_sample_148_header:
    .word  0x00000c2d                     @ 0830d6d0 2d0c0000
    .word  0x00001ac0                     @ 0830d6d4 c01a0000
    .word  0xffffffff                     @ 0830d6d8 ffffffff
sound_sample_148_pcm:
    .incbin "roms/2343.gba", 0x30d6dc, 0x1ac0  @ 0830d6dc sha256=12699c056c17a69d1f0f62e77eeacfe69e8b88b05172220417d07bcf084c1016
sound_sample_149_header:
    .word  0x00000c2d                     @ 0830f19c 2d0c0000
    .word  0x0000125f                     @ 0830f1a0 5f120000
    .word  0xffffffff                     @ 0830f1a4 ffffffff
sound_sample_149_pcm:
    .incbin "roms/2343.gba", 0x30f1a8, 0x125f  @ 0830f1a8 sha256=dc023d6ee714597d5324365289da9ff3de36597fab2eedf4f1a52d0765b2d5e4
    .zero  0x1
sound_sample_150_header:
    .word  0x00000c2d                     @ 08310408 2d0c0000
    .word  0x000003aa                     @ 0831040c aa030000
    .word  0xffffffff                     @ 08310410 ffffffff
sound_sample_150_pcm:
    .incbin "roms/2343.gba", 0x310414, 0x3aa  @ 08310414 sha256=d7c069f2f1c550ac02f26f5c35d9d4eb51eee7c8c44ee2c0ed51a9b4c41c8528
    .zero  0x2
sound_sample_151_header:
    .word  0x00000c2d                     @ 083107c0 2d0c0000
    .word  0x00001436                     @ 083107c4 36140000
    .word  0xffffffff                     @ 083107c8 ffffffff
sound_sample_151_pcm:
    .incbin "roms/2343.gba", 0x3107cc, 0x1436  @ 083107cc sha256=fc031f08c46024ccc42e0824164d08459342ca39056e9d8aafae621704bc749f
    .zero  0x2
sound_sample_152_header:
    .word  0x00000c2d                     @ 08311c04 2d0c0000
    .word  0x0000098e                     @ 08311c08 8e090000
    .word  0xffffffff                     @ 08311c0c ffffffff
sound_sample_152_pcm:
    .incbin "roms/2343.gba", 0x311c10, 0x98e  @ 08311c10 sha256=ebf0926bc9fd075083074f01c8892bb555b403f914b050c8fd3e78dde43f27d3
    .zero  0x2
sound_sample_153_header:
    .word  0x00000c2d                     @ 083125a0 2d0c0000
    .word  0x00001488                     @ 083125a4 88140000
    .word  0xffffffff                     @ 083125a8 ffffffff
sound_sample_153_pcm:
    .incbin "roms/2343.gba", 0x3125ac, 0x1488  @ 083125ac sha256=018e918a7a735067feb1fef472e841b3513b2186192da0f58c0898f0593608bc
sound_sample_154_header:
    .word  0x00000c2d                     @ 08313a34 2d0c0000
    .word  0x000004e5                     @ 08313a38 e5040000
    .word  0xffffffff                     @ 08313a3c ffffffff
sound_sample_154_pcm:
    .incbin "roms/2343.gba", 0x313a40, 0x4e5  @ 08313a40 sha256=116247f011836530154362a5e452b899473dda9b9fd96a3d2336d79d002d8c7e
    .zero  0x3
sound_sample_155_header:
    .word  0x00000c2d                     @ 08313f28 2d0c0000
    .word  0x000011c2                     @ 08313f2c c2110000
    .word  0xffffffff                     @ 08313f30 ffffffff
sound_sample_155_pcm:
    .incbin "roms/2343.gba", 0x313f34, 0x11c2  @ 08313f34 sha256=00424957d3e58456d007d26b4dafd95c2c42275acd24a660be31aca4edd0d512
    .zero  0x2
sound_sample_156_header:
    .word  0x00000c2d                     @ 083150f8 2d0c0000
    .word  0x0000046e                     @ 083150fc 6e040000
    .word  0xffffffff                     @ 08315100 ffffffff
sound_sample_156_pcm:
    .incbin "roms/2343.gba", 0x315104, 0x46e  @ 08315104 sha256=e3b5e42a1187ebb02e61981d95160d51975a46f57008413dd79d315a4fd5c634
    .zero  0x2
sound_sample_157_header:
    .word  0x00000c2d                     @ 08315574 2d0c0000
    .word  0x00001833                     @ 08315578 33180000
    .word  0xffffffff                     @ 0831557c ffffffff
sound_sample_157_pcm:
    .incbin "roms/2343.gba", 0x315580, 0x1833  @ 08315580 sha256=8b2e11fb0c5e92f360938efb7211ca9533ed47474f3f504a2d7e916a2113d965
    .zero  0x1
sound_sample_158_header:
    .word  0x00000c2d                     @ 08316db4 2d0c0000
    .word  0x00000ef9                     @ 08316db8 f90e0000
    .word  0xffffffff                     @ 08316dbc ffffffff
sound_sample_158_pcm:
    .incbin "roms/2343.gba", 0x316dc0, 0xef9  @ 08316dc0 sha256=5b7e069f041342abe08a81b0a0da160f67fa1f23a174381c6aa7e71e9819282e
    .zero  0x3
sound_sample_159_header:
    .word  0x00000c2d                     @ 08317cbc 2d0c0000
    .word  0x000014a2                     @ 08317cc0 a2140000
    .word  0xffffffff                     @ 08317cc4 ffffffff
sound_sample_159_pcm:
    .incbin "roms/2343.gba", 0x317cc8, 0x14a2  @ 08317cc8 sha256=fae526dbb12da7cd23b7676a222b056aa68a7177a41d934d0d840cbd3fa8f424
    .zero  0x2
sound_sample_160_header:
    .word  0x00000c2d                     @ 0831916c 2d0c0000
    .word  0x00000dfe                     @ 08319170 fe0d0000
    .word  0xffffffff                     @ 08319174 ffffffff
sound_sample_160_pcm:
    .incbin "roms/2343.gba", 0x319178, 0xdfe  @ 08319178 sha256=03303038a1655b7db4d79b4a2aa41d38e76d9a2f2c9e07fd28432c6eb48663f5
    .zero  0x2
sound_sample_161_header:
    .word  0x00000c2d                     @ 08319f78 2d0c0000
    .word  0x00000fcb                     @ 08319f7c cb0f0000
    .word  0xffffffff                     @ 08319f80 ffffffff
sound_sample_161_pcm:
    .incbin "roms/2343.gba", 0x319f84, 0xfcb  @ 08319f84 sha256=b6e22cb686e508dd95cff4e4a9e8231465e3b0fb21bcca28a6d1f40a6a55fe40
    .zero  0x1
sound_sample_162_header:
    .word  0x00000c2d                     @ 0831af50 2d0c0000
    .word  0x00000ef5                     @ 0831af54 f50e0000
    .word  0xffffffff                     @ 0831af58 ffffffff
sound_sample_162_pcm:
    .incbin "roms/2343.gba", 0x31af5c, 0xef5  @ 0831af5c sha256=7d59bba98f7e04265250a0fe1ded6ff90dc20278932a403bb29990360957c924
    .zero  0x3
sound_sample_163_header:
    .word  0x00000c2d                     @ 0831be54 2d0c0000
    .word  0x00000f8b                     @ 0831be58 8b0f0000
    .word  0xffffffff                     @ 0831be5c ffffffff
sound_sample_163_pcm:
    .incbin "roms/2343.gba", 0x31be60, 0xf8b  @ 0831be60 sha256=78dbde27afd88c1c42212f2d360ecfaa63e8f0793962c68313fab4bc384cd2bf
    .zero  0x1
sound_sample_164_header:
    .word  0x00000c2d                     @ 0831cdec 2d0c0000
    .word  0x00000b3b                     @ 0831cdf0 3b0b0000
    .word  0xffffffff                     @ 0831cdf4 ffffffff
sound_sample_164_pcm:
    .incbin "roms/2343.gba", 0x31cdf8, 0xb3b  @ 0831cdf8 sha256=a5b72d45c124f52b1f749ded32d20d3405977418eed967f018a3117a37497ca2
    .zero  0x1
sound_sample_165_header:
    .word  0x00000c2d                     @ 0831d934 2d0c0000
    .word  0x000011b3                     @ 0831d938 b3110000
    .word  0xffffffff                     @ 0831d93c ffffffff
sound_sample_165_pcm:
    .incbin "roms/2343.gba", 0x31d940, 0x11b3  @ 0831d940 sha256=f0ac7b3e28593012e38c211e9c4a8919ab07562c20bbf2065a051575e56c2097
    .zero  0x1
sound_sample_166_header:
    .word  0x00000c2d                     @ 0831eaf4 2d0c0000
    .word  0x00000be8                     @ 0831eaf8 e80b0000
    .word  0xffffffff                     @ 0831eafc ffffffff
sound_sample_166_pcm:
    .incbin "roms/2343.gba", 0x31eb00, 0xbe8  @ 0831eb00 sha256=d5722851e4f86963cc0f7c3ac12a3ceb65962b41e1cf159bb619428e2d452479
sound_sample_167_header:
    .word  0x00000c2d                     @ 0831f6e8 2d0c0000
    .word  0x00000eaa                     @ 0831f6ec aa0e0000
    .word  0xffffffff                     @ 0831f6f0 ffffffff
sound_sample_167_pcm:
    .incbin "roms/2343.gba", 0x31f6f4, 0xeaa  @ 0831f6f4 sha256=b2f7109e66a009c53240620da370474bd63685d2ebac0eb5f3704448a667e5bd
    .zero  0x2
sound_sample_168_header:
    .word  0x00000c2d                     @ 083205a0 2d0c0000
    .word  0x000010af                     @ 083205a4 af100000
    .word  0xffffffff                     @ 083205a8 ffffffff
sound_sample_168_pcm:
    .incbin "roms/2343.gba", 0x3205ac, 0x10af  @ 083205ac sha256=024e21130d44fa16f2860e909867274d8dd7cda8d8ba7ae51c79260239588188
    .zero  0x1
sound_sample_169_header:
    .word  0x00000c2d                     @ 0832165c 2d0c0000
    .word  0x00000ff5                     @ 08321660 f50f0000
    .word  0xffffffff                     @ 08321664 ffffffff
sound_sample_169_pcm:
    .incbin "roms/2343.gba", 0x321668, 0xff5  @ 08321668 sha256=2ae7dbfe76789cc8af715fdfd826bfac6f56047eb1c8d21bb0be44ac25e547da
    .zero  0x3
sound_sample_170_header:
    .word  0x00000c2d                     @ 08322660 2d0c0000
    .word  0x00000eae                     @ 08322664 ae0e0000
    .word  0xffffffff                     @ 08322668 ffffffff
sound_sample_170_pcm:
    .incbin "roms/2343.gba", 0x32266c, 0xeae  @ 0832266c sha256=a8efb2bb786bad1937908e04049ff4172ebbe6e67c5be2f3549507983b1ced20
    .zero  0x2
sound_sample_171_header:
    .word  0x00000c2d                     @ 0832351c 2d0c0000
    .word  0x0000104a                     @ 08323520 4a100000
    .word  0xffffffff                     @ 08323524 ffffffff
sound_sample_171_pcm:
    .incbin "roms/2343.gba", 0x323528, 0x104a  @ 08323528 sha256=f5f48882eb725ce72bfb873ce15288ee2a631d705a3c62da596c02ded29dff60
    .zero  0x2
sound_sample_172_header:
    .word  0x00000c2d                     @ 08324574 2d0c0000
    .word  0x00000e40                     @ 08324578 400e0000
    .word  0xffffffff                     @ 0832457c ffffffff
sound_sample_172_pcm:
    .incbin "roms/2343.gba", 0x324580, 0xe40  @ 08324580 sha256=87986df0569c84edd8f12a1f1e449c8da6c0be526ab820aba7caeb1787269f20
sound_sample_173_header:
    .word  0x00000c2d                     @ 083253c0 2d0c0000
    .word  0x00000dc1                     @ 083253c4 c10d0000
    .word  0xffffffff                     @ 083253c8 ffffffff
sound_sample_173_pcm:
    .incbin "roms/2343.gba", 0x3253cc, 0xdc1  @ 083253cc sha256=2fd84f30096c8a31662f2217b87234407c030b25d3936d3ea1aebfc2459bf42f
    .zero  0x3
sound_sample_174_header:
    .word  0x00000c2d                     @ 08326190 2d0c0000
    .word  0x00000e83                     @ 08326194 830e0000
    .word  0xffffffff                     @ 08326198 ffffffff
sound_sample_174_pcm:
    .incbin "roms/2343.gba", 0x32619c, 0xe83  @ 0832619c sha256=b7d675ad90bbd07d3dfb82f135b6014b550f5923ee60ff79397155a7b48dc16e
    .zero  0x1
sound_sample_175_header:
    .word  0x00000c2d                     @ 08327020 2d0c0000
    .word  0x0000111b                     @ 08327024 1b110000
    .word  0xffffffff                     @ 08327028 ffffffff
sound_sample_175_pcm:
    .incbin "roms/2343.gba", 0x32702c, 0x111b  @ 0832702c sha256=e0d3f403a3e8c5b1ebfb56bca1a96a4c21e1e624b3042462e557bd34c04be116
    .zero  0x1
sound_sample_176_header:
    .word  0x00000c2d                     @ 08328148 2d0c0000
    .word  0x00000ca9                     @ 0832814c a90c0000
    .word  0xffffffff                     @ 08328150 ffffffff
sound_sample_176_pcm:
    .incbin "roms/2343.gba", 0x328154, 0xca9  @ 08328154 sha256=e898c51fe06aa11769220e2e6944f824552e73e70d0b5043e1a6eb1f20d8191c
    .zero  0x3
sound_sample_177_header:
    .word  0x00000c2d                     @ 08328e00 2d0c0000
    .word  0x000012a2                     @ 08328e04 a2120000
    .word  0xffffffff                     @ 08328e08 ffffffff
sound_sample_177_pcm:
    .incbin "roms/2343.gba", 0x328e0c, 0x12a2  @ 08328e0c sha256=01f9385d382dfbf36226a313c6423fbf244a8f81435615e19193dbee41f1d91b
    .zero  0x2
sound_sample_178_header:
    .word  0x00000c2d                     @ 0832a0b0 2d0c0000
    .word  0x00000fd1                     @ 0832a0b4 d10f0000
    .word  0xffffffff                     @ 0832a0b8 ffffffff
sound_sample_178_pcm:
    .incbin "roms/2343.gba", 0x32a0bc, 0xfd1  @ 0832a0bc sha256=d5f26c25c72686f3a5611812f86ab0803c45b1f1539b88d42b88744226bd9009
    .zero  0x3
sound_sample_179_header:
    .word  0x00000c2d                     @ 0832b090 2d0c0000
    .word  0x00002ed2                     @ 0832b094 d22e0000
    .word  0xffffffff                     @ 0832b098 ffffffff
sound_sample_179_pcm:
    .incbin "roms/2343.gba", 0x32b09c, 0x2ed2  @ 0832b09c sha256=a41674dfb3c974e86db26435f948f513cbcab8e677f0916396439a39883c0aca
    .zero  0x2
sound_sample_180_header:
    .word  0x00000c2d                     @ 0832df70 2d0c0000
    .word  0x00000289                     @ 0832df74 89020000
    .word  0xffffffff                     @ 0832df78 ffffffff
sound_sample_180_pcm:
    .incbin "roms/2343.gba", 0x32df7c, 0x289  @ 0832df7c sha256=0f7ec3f50606d9e47245415827600982c9552c5cadcd1fefd9e28b998599fd6e
    .zero  0x3
sound_sample_181_header:
    .word  0x00000c2d                     @ 0832e208 2d0c0000
    .word  0x00000428                     @ 0832e20c 28040000
    .word  0xffffffff                     @ 0832e210 ffffffff
sound_sample_181_pcm:
    .incbin "roms/2343.gba", 0x32e214, 0x428  @ 0832e214 sha256=6830d2139713c725a1b384ee59bf540f164720fc60ee87aa7b34afa148c3f6f2
sound_sample_182_header:
    .word  0x00000c2d                     @ 0832e63c 2d0c0000
    .word  0x0000032c                     @ 0832e640 2c030000
    .word  0xffffffff                     @ 0832e644 ffffffff
sound_sample_182_pcm:
    .incbin "roms/2343.gba", 0x32e648, 0x32c  @ 0832e648 sha256=265ad612aa9ee9e894a1d9a543d7592fba8597ae475c49296241e7582eb5cb1e
sound_sample_183_header:
    .word  0x00000c2d                     @ 0832e974 2d0c0000
    .word  0x00000ea5                     @ 0832e978 a50e0000
    .word  0xffffffff                     @ 0832e97c ffffffff
sound_sample_183_pcm:
    .incbin "roms/2343.gba", 0x32e980, 0xea5  @ 0832e980 sha256=8ad95c4c8fb2fddc2aa1b598f86732e7609082a1bced24bc04e8f2cfbd1c64a8
    .zero  0x3
sound_sample_184_header:
    .word  0x00000c2d                     @ 0832f828 2d0c0000
    .word  0x00000a71                     @ 0832f82c 710a0000
    .word  0xffffffff                     @ 0832f830 ffffffff
sound_sample_184_pcm:
    .incbin "roms/2343.gba", 0x32f834, 0xa71  @ 0832f834 sha256=6744ac6f09d1ef2475b228e21b3b706fa6ae03e95ea2d264a389728e672705fd
    .zero  0x3
sound_sample_185_header:
    .word  0x00000c2d                     @ 083302a8 2d0c0000
    .word  0x00000423                     @ 083302ac 23040000
    .word  0xffffffff                     @ 083302b0 ffffffff
sound_sample_185_pcm:
    .incbin "roms/2343.gba", 0x3302b4, 0x423  @ 083302b4 sha256=a25cb098f569ae4090404bb7fd95de09438f84edb76f6cf23737d2b2b32552fe
    .zero  0x1
sound_sample_186_header:
    .word  0x00000c2d                     @ 083306d8 2d0c0000
    .word  0x00002c43                     @ 083306dc 432c0000
    .word  0xffffffff                     @ 083306e0 ffffffff
sound_sample_186_pcm:
    .incbin "roms/2343.gba", 0x3306e4, 0x2c43  @ 083306e4 sha256=f42766500af9d3f316f01311107fa3c0c9d6566532e74b888210b345d3b43839
    .zero  0x1
sound_sample_187_header:
    .word  0x00000c2d                     @ 08333328 2d0c0000
    .word  0x00000284                     @ 0833332c 84020000
    .word  0xffffffff                     @ 08333330 ffffffff
sound_sample_187_pcm:
    .incbin "roms/2343.gba", 0x333334, 0x284  @ 08333334 sha256=d13f7ba75c37e9c3b351869e43244f68d160c2476aa3084b8e201579aae963c4
sound_sample_188_header:
    .word  0x00000c2d                     @ 083335b8 2d0c0000
    .word  0x00000d8b                     @ 083335bc 8b0d0000
    .word  0xffffffff                     @ 083335c0 ffffffff
sound_sample_188_pcm:
    .incbin "roms/2343.gba", 0x3335c4, 0xd8b  @ 083335c4 sha256=bade1befef52ef8044a8ff455907e7ee9ba3c09433a6c7f6b4c6ab81985d2f67
    .zero  0x1
sound_sample_189_header:
    .word  0x00000c2d                     @ 08334350 2d0c0000
    .word  0x00002c39                     @ 08334354 392c0000
    .word  0xffffffff                     @ 08334358 ffffffff
sound_sample_189_pcm:
    .incbin "roms/2343.gba", 0x33435c, 0x2c39  @ 0833435c sha256=ac90f4639d164e5b84ee4ba147b96fe607badb09b0884563bbef645b1b961228
    .zero  0x3
sound_sample_190_header:
    .word  0x00000c2d                     @ 08336f98 2d0c0000
    .word  0x00000db1                     @ 08336f9c b10d0000
    .word  0xffffffff                     @ 08336fa0 ffffffff
sound_sample_190_pcm:
    .incbin "roms/2343.gba", 0x336fa4, 0xdb1  @ 08336fa4 sha256=9b2a6647642f115ccfd3578f69e08e418dd461b1da761b339d07310a098eb4de
    .zero  0x3
sound_sample_191_header:
    .word  0x00000c2d                     @ 08337d58 2d0c0000
    .word  0x00000e9a                     @ 08337d5c 9a0e0000
    .word  0xffffffff                     @ 08337d60 ffffffff
sound_sample_191_pcm:
    .incbin "roms/2343.gba", 0x337d64, 0xe9a  @ 08337d64 sha256=38fd3ce4600fdb40087f627ea861bff07cfb1e6da30adccb7489ace7ef21c5c9
    .zero  0x2
sound_sample_192_header:
    .word  0x00000c2d                     @ 08338c00 2d0c0000
    .word  0x00002c2c                     @ 08338c04 2c2c0000
    .word  0xffffffff                     @ 08338c08 ffffffff
sound_sample_192_pcm:
    .incbin "roms/2343.gba", 0x338c0c, 0x2c2c  @ 08338c0c sha256=e60eacaded63553259703fd5c10feb7f2e7ad542e555f4f49628e8cb08dfa982
sound_sample_193_header:
    .word  0x00000c2d                     @ 0833b838 2d0c0000
    .word  0x00000e01                     @ 0833b83c 010e0000
    .word  0xffffffff                     @ 0833b840 ffffffff
sound_sample_193_pcm:
    .incbin "roms/2343.gba", 0x33b844, 0xe01  @ 0833b844 sha256=c21332af759b4a42e3d1e1d2e47a3a613d5683b2b6b1ecb17cdbf10ad2eaedf5
    .zero  0x3
sound_sample_194_header:
    .word  0x00000c2d                     @ 0833c648 2d0c0000
    .word  0x000003c2                     @ 0833c64c c2030000
    .word  0xffffffff                     @ 0833c650 ffffffff
sound_sample_194_pcm:
    .incbin "roms/2343.gba", 0x33c654, 0x3c2  @ 0833c654 sha256=3f45e691c8ff1dd16ded33789a3763c38b817684a2d15713c133bf079d4c6df0
    .zero  0x2
sound_sample_195_header:
    .word  0x00000c2d                     @ 0833ca18 2d0c0000
    .word  0x00001523                     @ 0833ca1c 23150000
    .word  0xffffffff                     @ 0833ca20 ffffffff
sound_sample_195_pcm:
    .incbin "roms/2343.gba", 0x33ca24, 0x1523  @ 0833ca24 sha256=f283df9aa045a6251ebbf5bab610248aa3546327d156ae9b312399c4afb6343b
    .zero  0x1
sound_sample_196_header:
    .word  0x00000c2d                     @ 0833df48 2d0c0000
    .word  0x000009cf                     @ 0833df4c cf090000
    .word  0xffffffff                     @ 0833df50 ffffffff
sound_sample_196_pcm:
    .incbin "roms/2343.gba", 0x33df54, 0x9cf  @ 0833df54 sha256=840734e0a6557df13119e53c14306c1fd23d07150cff98d8b72bb1950ed91a08
    .zero  0x1
sound_sample_197_header:
    .word  0x00000c2d                     @ 0833e924 2d0c0000
    .word  0x00000971                     @ 0833e928 71090000
    .word  0xffffffff                     @ 0833e92c ffffffff
sound_sample_197_pcm:
    .incbin "roms/2343.gba", 0x33e930, 0x971  @ 0833e930 sha256=13546d86a2476d7011c72be52bba3b6e5a629ca6e2cfecd4b5ba246b2bc2f62a
    .zero  0x3
sound_sample_198_header:
    .word  0x00000c2d                     @ 0833f2a4 2d0c0000
    .word  0x00000a62                     @ 0833f2a8 620a0000
    .word  0xffffffff                     @ 0833f2ac ffffffff
sound_sample_198_pcm:
    .incbin "roms/2343.gba", 0x33f2b0, 0xa62  @ 0833f2b0 sha256=abad736eb0ffc201aae63b35b14454f5c69547dff753262ef01cf323e3b9039d
    .zero  0x2
sound_sample_199_header:
    .word  0x00000c2d                     @ 0833fd14 2d0c0000
    .word  0x0000151f                     @ 0833fd18 1f150000
    .word  0xffffffff                     @ 0833fd1c ffffffff
sound_sample_199_pcm:
    .incbin "roms/2343.gba", 0x33fd20, 0x151f  @ 0833fd20 sha256=5b2dc44ad200e81f97a6ec70f6fe90754819247805897b41d5e639718f6a4c2e
    .zero  0x1
sound_sample_200_header:
    .word  0x00000c2d                     @ 08341240 2d0c0000
    .word  0x0000078f                     @ 08341244 8f070000
    .word  0xffffffff                     @ 08341248 ffffffff
sound_sample_200_pcm:
    .incbin "roms/2343.gba", 0x34124c, 0x78f  @ 0834124c sha256=32a8d8485c484f977821a18e82ab8d969aa942b2b1dba7d04b5e6952dd67ffab
    .zero  0x1
sound_sample_201_header:
    .word  0x00000c2d                     @ 083419dc 2d0c0000
    .word  0x00000a8c                     @ 083419e0 8c0a0000
    .word  0xffffffff                     @ 083419e4 ffffffff
sound_sample_201_pcm:
    .incbin "roms/2343.gba", 0x3419e8, 0xa8c  @ 083419e8 sha256=9b63cf8382ddb7de971a0d57c8ee599afde95e3f5e5a4529186b12d17c20726e
sound_sample_202_header:
    .word  0x00000c2d                     @ 08342474 2d0c0000
    .word  0x00000afe                     @ 08342478 fe0a0000
    .word  0xffffffff                     @ 0834247c ffffffff
sound_sample_202_pcm:
    .incbin "roms/2343.gba", 0x342480, 0xafe  @ 08342480 sha256=e21801ed1c287c53ed2d7192a48c27ca41ed717898ae3de5650c6810075cba65
    .zero  0x2
sound_sample_203_header:
    .word  0x00000c2d                     @ 08342f80 2d0c0000
    .word  0x00001521                     @ 08342f84 21150000
    .word  0xffffffff                     @ 08342f88 ffffffff
sound_sample_203_pcm:
    .incbin "roms/2343.gba", 0x342f8c, 0x1521  @ 08342f8c sha256=04f752887ef1e08ea24243f0c10e7388fca228fb3a518ce053167c9a5543c892
    .zero  0x3
sound_sample_204_header:
    .word  0x00000c2d                     @ 083444b0 2d0c0000
    .word  0x00000a5f                     @ 083444b4 5f0a0000
    .word  0xffffffff                     @ 083444b8 ffffffff
sound_sample_204_pcm:
    .incbin "roms/2343.gba", 0x3444bc, 0xa5f  @ 083444bc sha256=e4ba6e49443f7d1037db65184fbef96d27b3a3919158e002a680caa8f062f52c
    .zero  0x1
sound_sample_205_header:
    .word  0x00000c2d                     @ 08344f1c 2d0c0000
    .word  0x00000a6e                     @ 08344f20 6e0a0000
    .word  0xffffffff                     @ 08344f24 ffffffff
sound_sample_205_pcm:
    .incbin "roms/2343.gba", 0x344f28, 0xa6e  @ 08344f28 sha256=5ac9c278f0ee2e9bb606e6c03620daa034b29779761c82112b17f2a2392f011f
    .zero  0x2
sound_sample_206_header:
    .word  0x00000c2d                     @ 08345998 2d0c0000
    .word  0x000007db                     @ 0834599c db070000
    .word  0xffffffff                     @ 083459a0 ffffffff
sound_sample_206_pcm:
    .incbin "roms/2343.gba", 0x3459a4, 0x7db  @ 083459a4 sha256=96dc6f853967dc72f8b1236611b52eeb39ab0a7d3a729361920dfb78a8a91787
    .zero  0x1
sound_sample_207_header:
    .word  0x00000c2d                     @ 08346180 2d0c0000
    .word  0x0000151f                     @ 08346184 1f150000
    .word  0xffffffff                     @ 08346188 ffffffff
sound_sample_207_pcm:
    .incbin "roms/2343.gba", 0x34618c, 0x151f  @ 0834618c sha256=62565acbb5e6e7075fde6392bbf1868b01a5b1644fb52d2525e169c7ba7b64b4
    .zero  0x1
sound_sample_208_header:
    .word  0x00000c2d                     @ 083476ac 2d0c0000
    .word  0x00000905                     @ 083476b0 05090000
    .word  0xffffffff                     @ 083476b4 ffffffff
sound_sample_208_pcm:
    .incbin "roms/2343.gba", 0x3476b8, 0x905  @ 083476b8 sha256=f23b3f880230c27f98c40871ebfdaa2d87de4afc00dd7aa26e45f6051c581b31
    .zero  0x3
sound_sample_209_header:
    .word  0x00000c2d                     @ 08347fc0 2d0c0000
    .word  0x000006b8                     @ 08347fc4 b8060000
    .word  0xffffffff                     @ 08347fc8 ffffffff
sound_sample_209_pcm:
    .incbin "roms/2343.gba", 0x347fcc, 0x6b8  @ 08347fcc sha256=4a26ecf3c7f6baeef348371d329f6d096c12c76cb4b2b5ed11b5dbfa3ba284bd
sound_sample_210_header:
    .word  0x00000c2d                     @ 08348684 2d0c0000
    .word  0x000007db                     @ 08348688 db070000
    .word  0xffffffff                     @ 0834868c ffffffff
sound_sample_210_pcm:
    .incbin "roms/2343.gba", 0x348690, 0x7db  @ 08348690 sha256=96dc6f853967dc72f8b1236611b52eeb39ab0a7d3a729361920dfb78a8a91787
    .zero  0x1
sound_sample_211_header:
    .word  0x00000c2d                     @ 08348e6c 2d0c0000
    .word  0x00002234                     @ 08348e70 34220000
    .word  0xffffffff                     @ 08348e74 ffffffff
sound_sample_211_pcm:
    .incbin "roms/2343.gba", 0x348e78, 0x2234  @ 08348e78 sha256=f3659bc9aa84e4c7aac426f0d9ffe854116feb188187b17ce141c8387e12a201
sound_sample_212_header:
    .word  0x00000c2d                     @ 0834b0ac 2d0c0000
    .word  0x000003c8                     @ 0834b0b0 c8030000
    .word  0xffffffff                     @ 0834b0b4 ffffffff
sound_sample_212_pcm:
    .incbin "roms/2343.gba", 0x34b0b8, 0x3c8  @ 0834b0b8 sha256=2a0342447717f62f1a84eac75c0e526ec056f148dc2b439755eee8b57dea4518
sound_sample_213_header:
    .word  0x00000c2d                     @ 0834b480 2d0c0000
    .word  0x00006277                     @ 0834b484 77620000
    .word  0x00001977                     @ 0834b488 77190000
sound_sample_213_pcm:
    .incbin "roms/2343.gba", 0x34b48c, 0x6277  @ 0834b48c sha256=d32091f7e6e125552f2bb22ef3a6a1230c394eabe63776cea27a5ee5364a1227
    .zero  0x1
sound_sample_214_header:
    .word  0x00000c2d                     @ 08351704 2d0c0000
    .word  0x000068f9                     @ 08351708 f9680000
    .word  0x00003138                     @ 0835170c 38310000
sound_sample_214_pcm:
    .incbin "roms/2343.gba", 0x351710, 0x68f9  @ 08351710 sha256=fca0121903d4d1574ddbcd9860af41e0de1d3723bd9157846635fbce36412079
    .zero  0x3
sound_sample_215_header:
    .word  0x00000c2d                     @ 0835800c 2d0c0000
    .word  0x00007ebf                     @ 08358010 bf7e0000
    .word  0x00003cbf                     @ 08358014 bf3c0000
sound_sample_215_pcm:
    .incbin "roms/2343.gba", 0x358018, 0x7ebf  @ 08358018 sha256=e1dd9cc6823f1c781ccee58d7d839ed744db152f02c5506c626b1df1b2cdf963
    .zero  0x1
sound_sample_216_header:
    .word  0x00000c2d                     @ 0835fed8 2d0c0000
    .word  0x00005dd5                     @ 0835fedc d55d0000
    .word  0x00003eb5                     @ 0835fee0 b53e0000
sound_sample_216_pcm:
    .incbin "roms/2343.gba", 0x35fee4, 0x5dd5  @ 0835fee4 sha256=34be90e8975aba32358e63d6be9ebc6870090b5d7a635c5f3c5d0ee8b1972685
    .zero  0x3
sound_sample_217_header:
    .word  0x00000c2d                     @ 08365cbc 2d0c0000
    .word  0x00005e77                     @ 08365cc0 775e0000
    .word  0x00003e77                     @ 08365cc4 773e0000
sound_sample_217_pcm:
    .incbin "roms/2343.gba", 0x365cc8, 0x5e77  @ 08365cc8 sha256=ac2e9597ae650f635c98131349295331e5e1c6bdc77d3afac0e606a5e7d65c4d
    .zero  0x1
sound_sample_218_header:
    .word  0x00000c2d                     @ 0836bb40 2d0c0000
    .word  0x00004ff5                     @ 0836bb44 f54f0000
    .word  0x00002f75                     @ 0836bb48 752f0000
sound_sample_218_pcm:
    .incbin "roms/2343.gba", 0x36bb4c, 0x4ff5  @ 0836bb4c sha256=ed8176a1b8890b03286562a9b741cb35fa92d8fca99e21a5cbb35a0c891c9771
    .zero  0x3
sound_sample_219_header:
    .word  0x00000c2d                     @ 08370b44 2d0c0000
    .word  0x000050f6                     @ 08370b48 f6500000
    .word  0x00002ef5                     @ 08370b4c f52e0000
sound_sample_219_pcm:
    .incbin "roms/2343.gba", 0x370b50, 0x50f6  @ 08370b50 sha256=6e8b334e2eaa2224a9ec192e10471c9c6df2125a71f549593e2790fe195799ca
    .zero  0x2
sound_sample_220_header:
    .word  0x00000c2d                     @ 08375c48 2d0c0000
    .word  0x00004675                     @ 08375c4c 75460000
    .word  0x000027d5                     @ 08375c50 d5270000
sound_sample_220_pcm:
    .incbin "roms/2343.gba", 0x375c54, 0x4675  @ 08375c54 sha256=88da50236cea3d479cbcad10a62c4dc82a927abd77c3ffc101a1a2dcac3ea2cc
    .zero  0x3
sound_sample_221_header:
    .word  0x00000c2d                     @ 0837a2cc 2d0c0000
    .word  0x00001f06                     @ 0837a2d0 061f0000
    .word  0x00000e85                     @ 0837a2d4 850e0000
sound_sample_221_pcm:
    .incbin "roms/2343.gba", 0x37a2d8, 0x1f06  @ 0837a2d8 sha256=54fe4ffa6702d80f6361ba74fa4e029b608da764a6cb24974c569f99dfc38f5c
    .zero  0x2
sound_sample_222_header:
    .word  0x00000c2d                     @ 0837c1e0 2d0c0000
    .word  0x000027d6                     @ 0837c1e4 d6270000
    .word  0x00001655                     @ 0837c1e8 55160000
sound_sample_222_pcm:
    .incbin "roms/2343.gba", 0x37c1ec, 0x27d6  @ 0837c1ec sha256=f35f011de73619f87fa2ccd4444b75dfcd95819d58062fa8183f545b6f8a4f8a
    .zero  0x2
sound_sample_223_header:
    .word  0x00000c2d                     @ 0837e9c4 2d0c0000
    .word  0x000031c6                     @ 0837e9c8 c6310000
    .word  0xffffffff                     @ 0837e9cc ffffffff
sound_sample_223_pcm:
    .incbin "roms/2343.gba", 0x37e9d0, 0x31c6  @ 0837e9d0 sha256=01c6f0060fcad1b903c58c60f12f13af568f412b261abe719e60e366155d75fd
    .zero  0x2
sound_sample_224_header:
    .word  0x00000c2d                     @ 08381b98 2d0c0000
    .word  0x00005bb3                     @ 08381b9c b35b0000
    .word  0x000041f2                     @ 08381ba0 f2410000
sound_sample_224_pcm:
    .incbin "roms/2343.gba", 0x381ba4, 0x5bb3  @ 08381ba4 sha256=7ea4ae26c1af4b91655322892ebcf09aa6870e02639c03f26060cab1b059f60f
    .zero  0x1
sound_sample_225_header:
    .word  0x00000c2d                     @ 08387758 2d0c0000
    .word  0x00003ef4                     @ 0838775c f43e0000
    .word  0x00002fb3                     @ 08387760 b32f0000
sound_sample_225_pcm:
    .incbin "roms/2343.gba", 0x387764, 0x3ef4  @ 08387764 sha256=1ce4b929f538108cfab29ee0e2bbb107d3a8f32711585523cbfb24e2acde51c4
sound_sample_226_header:
    .word  0x00000c2d                     @ 0838b658 2d0c0000
    .word  0x00002e52                     @ 0838b65c 522e0000
    .word  0x00002271                     @ 0838b660 71220000
sound_sample_226_pcm:
    .incbin "roms/2343.gba", 0x38b664, 0x2e52  @ 0838b664 sha256=7caebcf640fa2cc69fb06d937c5ebce94ef9f223c2f4581d724fde37436029e9
    .zero  0x2
sound_sample_227_header:
    .word  0x00001000                     @ 0838e4b8 00100000
    .word  0x00036cbb                     @ 0838e4bc bb6c0300
    .word  0xffffffff                     @ 0838e4c0 ffffffff
sound_sample_227_pcm:
    .incbin "roms/2343.gba", 0x38e4c4, 0x36cbb  @ 0838e4c4 sha256=d6128b7c08b22f1e8ca0b2e4444b78681fe96b1324e64489dc9d8963938058c2
    .zero  0x1
sound_sample_228_header:
    .word  0x00001000                     @ 083c5180 00100000
    .word  0x000371a7                     @ 083c5184 a7710300
    .word  0xffffffff                     @ 083c5188 ffffffff
sound_sample_228_pcm:
    .incbin "roms/2343.gba", 0x3c518c, 0x371a7  @ 083c518c sha256=03d06ba0e0ad3851cbf27f941f4c52a6254575769855bd5591931d7cbda47cdd
    .zero  0x1
sound_sample_229_header:
    .word  0x00001000                     @ 083fc334 00100000
    .word  0x00033814                     @ 083fc338 14380300
    .word  0xffffffff                     @ 083fc33c ffffffff
sound_sample_229_pcm:
    .incbin "roms/2343.gba", 0x3fc340, 0x33814  @ 083fc340 sha256=ceccbab2d83794081c906f293d4b97584438bb13ad61aec0eb7fcbcdd5ad1baa
sound_sample_230_header:
    .word  0x00001000                     @ 0842fb54 00100000
    .word  0x000330be                     @ 0842fb58 be300300
    .word  0xffffffff                     @ 0842fb5c ffffffff
sound_sample_230_pcm:
    .incbin "roms/2343.gba", 0x42fb60, 0x330be  @ 0842fb60 sha256=4c831f7b13987e0141f4516f14c2eb5b97ff601ab23047fbbe296332bb3a92bb
    .zero  0x2
sound_sample_231_header:
    .word  0x00001000                     @ 08462c20 00100000
    .word  0x0002dde1                     @ 08462c24 e1dd0200
    .word  0xffffffff                     @ 08462c28 ffffffff
sound_sample_231_pcm:
    .incbin "roms/2343.gba", 0x462c2c, 0x2dde1  @ 08462c2c sha256=a96bae4d00a68d34cabfb5d8f8a4b19f2c5a4789c54b044d93ad3f7984307d02
    .zero  0x3
sound_sample_232_header:
    .word  0x00001000                     @ 08490a10 00100000
    .word  0x0002dcee                     @ 08490a14 eedc0200
    .word  0xffffffff                     @ 08490a18 ffffffff
sound_sample_232_pcm:
    .incbin "roms/2343.gba", 0x490a1c, 0x2dcee  @ 08490a1c sha256=a259d95af36f1d08605137e5c2eb6457753c3bcb6f03ff8e2652692d321cd1cd
    .zero  0x6
sound_wave_pattern_bank:
    @ Default channel 3 wave bank. Ten instrument groups contain sixteen 16-byte slots each. The playback helper writes zeros for slot zero.
    .incbin "roms/2343.gba", 0x4be710, 0x100  @ 084be710 sha256=3376c8f4178bbe169d1d0eeb22c68aa8d9222f37d06e03c53c2ecc0524bc70f3
sound_wave_pattern_bank_group_01:
    .incbin "roms/2343.gba", 0x4be810, 0x100  @ 084be810 sha256=7d6bcc8440f8922674b459dfccb04313d69c8fa4922a5a0e00f258e734936450
sound_wave_pattern_bank_group_02:
    .incbin "roms/2343.gba", 0x4be910, 0x100  @ 084be910 sha256=75393d9aa702a6b6e43b3ea27eddae35974ca8af3fcfa899b5ad45599edc31f1
sound_wave_pattern_bank_group_03:
    .incbin "roms/2343.gba", 0x4bea10, 0x100  @ 084bea10 sha256=a6c075f4f127b67fa67674d4319019964f0eaaad8c9bafd612a3a232dc74d288
sound_wave_pattern_bank_group_04:
    .incbin "roms/2343.gba", 0x4beb10, 0x100  @ 084beb10 sha256=a6c075f4f127b67fa67674d4319019964f0eaaad8c9bafd612a3a232dc74d288
sound_wave_pattern_bank_group_05:
    .incbin "roms/2343.gba", 0x4bec10, 0x100  @ 084bec10 sha256=a6c075f4f127b67fa67674d4319019964f0eaaad8c9bafd612a3a232dc74d288
sound_wave_pattern_bank_group_06:
    .incbin "roms/2343.gba", 0x4bed10, 0x100  @ 084bed10 sha256=a6c075f4f127b67fa67674d4319019964f0eaaad8c9bafd612a3a232dc74d288
sound_wave_pattern_bank_group_07:
    .incbin "roms/2343.gba", 0x4bee10, 0x100  @ 084bee10 sha256=a6c075f4f127b67fa67674d4319019964f0eaaad8c9bafd612a3a232dc74d288
sound_wave_pattern_bank_group_08:
    .incbin "roms/2343.gba", 0x4bef10, 0x100  @ 084bef10 sha256=a6c075f4f127b67fa67674d4319019964f0eaaad8c9bafd612a3a232dc74d288
sound_wave_pattern_bank_group_09:
    .incbin "roms/2343.gba", 0x4bf010, 0x100  @ 084bf010 sha256=5c9aade3e12620dad748a402f5633fa457a0bbd3ef7a5d4621ccc1d2fd87a68e
sound_psg_noise_parameters:
    .word  0x80208010                     @ 084bf110 10802080
    ROM_INCBIN 0x4bf114, 0xfc
    .word  0x02020201                     @ 084bf210 01020202
    .word  0x02020202                     @ 084bf214 02020202
    .word  0x02020202                     @ 084bf218 02020202
    .word  0x02020202                     @ 084bf21c 02020202
    .word  0x02020202                     @ 084bf220 02020202
    ROM_INCBIN 0x4bf224, 0x13dd
    .byte  0x20, 0x22, 0x23, 0x24, 0x26, 0x27, 0x29, 0x2a, 0x2c, 0x2d, 0x2e, 0x30, 0x31, 0x33, 0x34, 0x36 @ 084c0601 202223242627292a2c2d2e3031333436
    .byte  0x37, 0x38, 0x3a, 0x3b, 0x3d, 0x3e, 0x40, 0x41, 0x42, 0x44, 0x45, 0x47, 0x48, 0x49, 0x4b, 0x4c @ 084c0611 37383a3b3d3e40414244454748494b4c
    .byte  0x4e, 0x4f, 0x50, 0x52, 0x53, 0x53, 0x53, 0x00 @ 084c0621 4e4f505253535300
    ROM_INCBIN 0x4c0629, 0x223
    .byte  0x35, 0x37, 0x38, 0x3a, 0x3b, 0x3d, 0x3f, 0x40, 0x42, 0x43, 0x45, 0x46, 0x48, 0x4a, 0x4b, 0x4d @ 084c084c 3537383a3b3d3f4042434546484a4b4d
    .byte  0x4e, 0x50, 0x51, 0x53, 0x54, 0x56, 0x58, 0x59, 0x5b, 0x5c, 0x5c, 0x5c, 0x00 @ 084c085c 4e505153545658595b5c5c5c00
    ROM_INCBIN 0x4c0869, 0x254
    .byte  0x21, 0x23, 0x24, 0x26, 0x28, 0x29, 0x2b, 0x2d, 0x2f, 0x30, 0x32, 0x34, 0x36, 0x37, 0x39, 0x3b @ 084c0abd 2123242628292b2d2f3032343637393b
    .byte  0x3d, 0x3e, 0x40, 0x42, 0x44, 0x45, 0x47, 0x49, 0x4b, 0x4c, 0x4e, 0x50, 0x52, 0x53, 0x55, 0x57 @ 084c0acd 3d3e4042444547494b4c4e5052535557
    .byte  0x59, 0x5a, 0x5c, 0x5e, 0x5f, 0x61, 0x63, 0x65, 0x66, 0x66, 0x66, 0x00 @ 084c0add 595a5c5e5f61636566666600
    ROM_INCBIN 0x4c0ae9, 0x351
    .byte  0x20, 0x22, 0x24, 0x26, 0x27, 0x29, 0x2b, 0x2d, 0x2f, 0x31, 0x33, 0x35, 0x37, 0x39, 0x3b, 0x3d @ 084c0e3a 2022242627292b2d2f31333537393b3d
    .byte  0x3f, 0x41, 0x43, 0x45, 0x47, 0x49, 0x4b, 0x4d, 0x4f, 0x51, 0x53, 0x55, 0x57, 0x59, 0x5b, 0x5d @ 084c0e4a 3f41434547494b4d4f51535557595b5d
    .byte  0x5f, 0x61, 0x63, 0x65, 0x67, 0x69, 0x6b, 0x6d, 0x6f, 0x70, 0x72, 0x74, 0x74, 0x74, 0x00 @ 084c0e5a 5f61636567696b6d6f707274747400
    ROM_INCBIN 0x4c0e69, 0x273f
    .byte  0x20, 0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x21, 0x22, 0x22, 0x22, 0x22, 0x23, 0x23, 0x23, 0x24 @ 084c35a8 20202020212121212222222223232324
    .byte  0x20, 0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x21, 0x22, 0x22, 0x22, 0x22, 0x23, 0x23, 0x23, 0x24 @ 084c35b8 20202020212121212222222223232324
    .byte  0x20, 0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x21, 0x22, 0x22, 0x22, 0x22, 0x23, 0x23, 0x23, 0x24 @ 084c35c8 20202020212121212222222223232324
    .byte  0x20, 0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x21, 0x22, 0x22, 0x22, 0x22, 0x23, 0x23, 0x23, 0x24 @ 084c35d8 20202020212121212222222223232324
    .byte  0x30, 0x30, 0x30, 0x30, 0x31, 0x31, 0x31, 0x31, 0x32, 0x32, 0x32, 0x32, 0x33, 0x33, 0x33, 0x34 @ 084c35e8 30303030313131313232323233333334
    .byte  0x30, 0x30, 0x30, 0x30, 0x31, 0x31, 0x31, 0x31, 0x32, 0x32, 0x32, 0x32, 0x33, 0x33, 0x33, 0x34 @ 084c35f8 30303030313131313232323233333334
    .byte  0x30, 0x30, 0x30, 0x30, 0x31, 0x31, 0x31, 0x31, 0x32, 0x32, 0x32, 0x32, 0x33, 0x33, 0x33, 0x34 @ 084c3608 30303030313131313232323233333334
    .byte  0x40, 0x40, 0x40, 0x40, 0x41, 0x41, 0x41, 0x41, 0x42, 0x42, 0x42, 0x42, 0x43, 0x43, 0x43, 0x44 @ 084c3618 40404040414141414242424243434344
    .byte  0x00                           @ 084c3628 00
    ROM_INCBIN 0x4c3629, 0x5f
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x22, 0x22, 0x22, 0x23, 0x23, 0x23, 0x24, 0x24, 0x24, 0x25 @ 084c3688 20202021212122222223232324242425
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x22, 0x22, 0x22, 0x23, 0x23, 0x23, 0x24, 0x24, 0x24, 0x25 @ 084c3698 20202021212122222223232324242425
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x21, 0x22, 0x22, 0x22, 0x23, 0x23, 0x23, 0x24, 0x24, 0x24, 0x25 @ 084c36a8 20202021212122222223232324242425
    .byte  0x30, 0x30, 0x30, 0x31, 0x31, 0x31, 0x32, 0x32, 0x32, 0x33, 0x33, 0x33, 0x34, 0x34, 0x34, 0x35 @ 084c36b8 30303031313132323233333334343435
    .byte  0x30, 0x30, 0x30, 0x31, 0x31, 0x31, 0x32, 0x32, 0x32, 0x33, 0x33, 0x33, 0x34, 0x34, 0x34, 0x35 @ 084c36c8 30303031313132323233333334343435
    .byte  0x30, 0x30, 0x30, 0x31, 0x31, 0x31, 0x32, 0x32, 0x32, 0x33, 0x33, 0x33, 0x34, 0x34, 0x34, 0x35 @ 084c36d8 30303031313132323233333334343435
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x41, 0x42, 0x42, 0x42, 0x43, 0x43, 0x43, 0x44, 0x44, 0x44, 0x45 @ 084c36e8 40404041414142424243434344444445
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x41, 0x42, 0x42, 0x42, 0x43, 0x43, 0x43, 0x44, 0x44, 0x44, 0x45 @ 084c36f8 40404041414142424243434344444445
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x41, 0x42, 0x42, 0x42, 0x43, 0x43, 0x43, 0x44, 0x44, 0x44, 0x45 @ 084c3708 40404041414142424243434344444445
    .byte  0x50, 0x50, 0x50, 0x51, 0x51, 0x51, 0x52, 0x52, 0x52, 0x53, 0x53, 0x53, 0x54, 0x54, 0x54, 0x55 @ 084c3718 50505051515152525253535354545455
    .byte  0x00                           @ 084c3728 00
    ROM_INCBIN 0x4c3729, 0x4f
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x22, 0x22, 0x22, 0x23, 0x23, 0x24, 0x24, 0x24, 0x25, 0x25, 0x26 @ 084c3778 20202021212222222323242424252526
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x22, 0x22, 0x22, 0x23, 0x23, 0x24, 0x24, 0x24, 0x25, 0x25, 0x26 @ 084c3788 20202021212222222323242424252526
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x22, 0x22, 0x22, 0x23, 0x23, 0x24, 0x24, 0x24, 0x25, 0x25, 0x26 @ 084c3798 20202021212222222323242424252526
    .byte  0x30, 0x30, 0x30, 0x31, 0x31, 0x32, 0x32, 0x32, 0x33, 0x33, 0x34, 0x34, 0x34, 0x35, 0x35, 0x36 @ 084c37a8 30303031313232323333343434353536
    .byte  0x30, 0x30, 0x30, 0x31, 0x31, 0x32, 0x32, 0x32, 0x33, 0x33, 0x34, 0x34, 0x34, 0x35, 0x35, 0x36 @ 084c37b8 30303031313232323333343434353536
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x42, 0x42, 0x42, 0x43, 0x43, 0x44, 0x44, 0x44, 0x45, 0x45, 0x46 @ 084c37c8 40404041414242424343444444454546
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x42, 0x42, 0x42, 0x43, 0x43, 0x44, 0x44, 0x44, 0x45, 0x45, 0x46 @ 084c37d8 40404041414242424343444444454546
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x42, 0x42, 0x42, 0x43, 0x43, 0x44, 0x44, 0x44, 0x45, 0x45, 0x46 @ 084c37e8 40404041414242424343444444454546
    .byte  0x50, 0x50, 0x50, 0x51, 0x51, 0x52, 0x52, 0x52, 0x53, 0x53, 0x54, 0x54, 0x54, 0x55, 0x55, 0x56 @ 084c37f8 50505051515252525353545454555556
    .byte  0x50, 0x50, 0x50, 0x51, 0x51, 0x52, 0x52, 0x52, 0x53, 0x53, 0x54, 0x54, 0x54, 0x55, 0x55, 0x56 @ 084c3808 50505051515252525353545454555556
    .byte  0x60, 0x60, 0x60, 0x61, 0x61, 0x62, 0x62, 0x62, 0x63, 0x63, 0x64, 0x64, 0x64, 0x65, 0x65, 0x66 @ 084c3818 60606061616262626363646464656566
    .byte  0x00                           @ 084c3828 00
    ROM_INCBIN 0x4c3829, 0x4f
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x22, 0x22, 0x23, 0x23, 0x24, 0x24, 0x25, 0x25, 0x26, 0x26, 0x27 @ 084c3878 20202021212222232324242525262627
    .byte  0x20, 0x20, 0x20, 0x21, 0x21, 0x22, 0x22, 0x23, 0x23, 0x24, 0x24, 0x25, 0x25, 0x26, 0x26, 0x27 @ 084c3888 20202021212222232324242525262627
    .byte  0x30, 0x30, 0x30, 0x31, 0x31, 0x32, 0x32, 0x33, 0x33, 0x34, 0x34, 0x35, 0x35, 0x36, 0x36, 0x37 @ 084c3898 30303031313232333334343535363637
    .byte  0x30, 0x30, 0x30, 0x31, 0x31, 0x32, 0x32, 0x33, 0x33, 0x34, 0x34, 0x35, 0x35, 0x36, 0x36, 0x37 @ 084c38a8 30303031313232333334343535363637
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x42, 0x42, 0x43, 0x43, 0x44, 0x44, 0x45, 0x45, 0x46, 0x46, 0x47 @ 084c38b8 40404041414242434344444545464647
    .byte  0x40, 0x40, 0x40, 0x41, 0x41, 0x42, 0x42, 0x43, 0x43, 0x44, 0x44, 0x45, 0x45, 0x46, 0x46, 0x47 @ 084c38c8 40404041414242434344444545464647
    .byte  0x50, 0x50, 0x50, 0x51, 0x51, 0x52, 0x52, 0x53, 0x53, 0x54, 0x54, 0x55, 0x55, 0x56, 0x56, 0x57 @ 084c38d8 50505051515252535354545555565657
    .byte  0x50, 0x50, 0x50, 0x51, 0x51, 0x52, 0x52, 0x53, 0x53, 0x54, 0x54, 0x55, 0x55, 0x56, 0x56, 0x57 @ 084c38e8 50505051515252535354545555565657
    .byte  0x60, 0x60, 0x60, 0x61, 0x61, 0x62, 0x62, 0x63, 0x63, 0x64, 0x64, 0x65, 0x65, 0x66, 0x66, 0x67 @ 084c38f8 60606061616262636364646565666667
    .byte  0x60, 0x60, 0x60, 0x61, 0x61, 0x62, 0x62, 0x63, 0x63, 0x64, 0x64, 0x65, 0x65, 0x66, 0x66, 0x67 @ 084c3908 60606061616262636364646565666667
    .byte  0x70, 0x70, 0x70, 0x71, 0x71, 0x72, 0x72, 0x73, 0x73, 0x74, 0x74, 0x75, 0x75, 0x76, 0x76, 0x77 @ 084c3918 70707071717272737374747575767677
    .byte  0x00                           @ 084c3928 00
    ROM_INCBIN 0x4c3929, 0x1107
    .word  0x0813080f                     @ 084c4a30 0f081308
    .word  0x081a0816                     @ 084c4a34 16081a08
    .word  0x0822081e                     @ 084c4a38 1e082208
    .word  0x08290825                     @ 084c4a3c 25082908
    .word  0x0831082d                     @ 084c4a40 2d083108
    .word  0x08380834                     @ 084c4a44 34083808
    .word  0x0840083c                     @ 084c4a48 3c084008
    .word  0x08470844                     @ 084c4a4c 44084708
    .word  0x084f084b                     @ 084c4a50 4b084f08
    .word  0x08570853                     @ 084c4a54 53085708
    .word  0x085f085b                     @ 084c4a58 5b085f08
    .word  0x08660862                     @ 084c4a5c 62086608
    .word  0x086e086a                     @ 084c4a60 6a086e08
    .word  0x08760872                     @ 084c4a64 72087608
    .word  0x087e087a                     @ 084c4a68 7a087e08
    .word  0x08860882                     @ 084c4a6c 82088608
    .word  0x088d088a                     @ 084c4a70 8a088d08
    .word  0x08950891                     @ 084c4a74 91089508
    .word  0x089d0899                     @ 084c4a78 99089d08
    .word  0x08a508a1                     @ 084c4a7c a108a508
    .word  0x08ad08a9                     @ 084c4a80 a908ad08
    .word  0x08b508b1                     @ 084c4a84 b108b508
    .word  0x08bd08b9                     @ 084c4a88 b908bd08
    .word  0x08c508c1                     @ 084c4a8c c108c508
    .word  0x08ce08ca                     @ 084c4a90 ca08ce08
    .word  0x08d608d2                     @ 084c4a94 d208d608
    .word  0x08de08da                     @ 084c4a98 da08de08
    .word  0x08e608e2                     @ 084c4a9c e208e608
    .word  0x08ee08ea                     @ 084c4aa0 ea08ee08
    .word  0x08f708f3                     @ 084c4aa4 f308f708
    .word  0x08ff08fb                     @ 084c4aa8 fb08ff08
    .word  0x09070903                     @ 084c4aac 03090709
    .word  0x0910090b                     @ 084c4ab0 0b091009
    .word  0x09180914                     @ 084c4ab4 14091809
    .word  0x0920091c                     @ 084c4ab8 1c092009
    .word  0x09290925                     @ 084c4abc 25092909
    .word  0x0931092d                     @ 084c4ac0 2d093109
    .word  0x093a0936                     @ 084c4ac4 36093a09
    .word  0x0942093e                     @ 084c4ac8 3e094209
    .word  0x094b0947                     @ 084c4acc 47094b09
    .word  0x0954094f                     @ 084c4ad0 4f095409
    .word  0x095c0958                     @ 084c4ad4 58095c09
    .word  0x09650961                     @ 084c4ad8 61096509
    .word  0x096e0969                     @ 084c4adc 69096e09
    .word  0x09760972                     @ 084c4ae0 72097609
    .word  0x097f097b                     @ 084c4ae4 7b097f09
    .word  0x09880983                     @ 084c4ae8 83098809
    .word  0x0991098c                     @ 084c4aec 8c099109
    .word  0x099a0995                     @ 084c4af0 95099a09
    .word  0x09a2099e                     @ 084c4af4 9e09a209
    .word  0x09ab09a7                     @ 084c4af8 a709ab09
    .word  0x09b409b0                     @ 084c4afc b009b409
    .word  0x09bd09b9                     @ 084c4b00 b909bd09
    .word  0x09c609c2                     @ 084c4b04 c209c609
    .word  0x09cf09cb                     @ 084c4b08 cb09cf09
    .word  0x09d809d4                     @ 084c4b0c d409d809
    .word  0x09e209dd                     @ 084c4b10 dd09e209
    .word  0x09eb09e6                     @ 084c4b14 e609eb09
    .word  0x09f409ef                     @ 084c4b18 ef09f409
    .word  0x09fd09f9                     @ 084c4b1c f909fd09
    ROM_INCBIN 0x4c4b20, 0x208
sound_sample_pitch_q12_scales:
    .word  0x10071000                     @ 084c4d28 00100710
    ROM_INCBIN 0x4c4d2c, 0xbfc
sound_psg_pitch_settings:
    .word  0x802f802c                     @ 084c5928 2c802f80
    ROM_INCBIN 0x4c592c, 0x1a3c
sound_vibrato_sine_q12:
    .word  0x00640000                     @ 084c7368 00006400
    ROM_INCBIN 0x4c736c, 0x1fc
sound_timer_rate_q12_scales:
    .hword 0x1000                         @ 084c7568 0010
    .byte  0xd1, 0x0d, 0x00, 0x0c, 0x2e, 0x0a, 0x00, 0x08
sound_adpcm_step_size_table:
    .hword 0x0007                         @ 084c7572 0700
    ROM_INCBIN 0x4c7574, 0xb0
sound_dma_reset_data:
    .word  0xffffffff                     @ 084c7624 ffffffff
    .byte  0x02, 0x04, 0x06, 0x08, 0xff, 0xff, 0xff, 0xff, 0x02, 0x04, 0x06, 0x08
sound_timer0_reload_values:
    .word  0x0000fce2                     @ 084c7634 e2fc0000

/* End */
