@ =============================================================================
@ NNS G2D 资源块 FourCC tag 常量 (源 GL/IG2D_Main.c; find_gfx_entry_by_tag 用)
@ 资源链表按 4 字节 tag 线性查找; tag 以内存小端读出为 u32 (字节序即 ASCII 顺序)。
@ 经 ExportRangeToGas.resolve_word_equate 导出符号; GAS 用本表 .equ 解析回值 -> byte-identical。
@ =============================================================================

.equ BGDT_TAG, 0x54444742  @ 'BGDT' BG 数据资源块 (char/tile + 尺寸 + inline blob)
.equ OBJD_TAG, 0x444a424f  @ 'OBJD' OBJ/sprite 数据资源块 (header 比 BGDT 大 4B)
.equ PALT_TAG, 0x544c4150  @ 'PALT' 调色板资源块 (条目 2B/色)

@ F20-Seg-2 动画资源签名，按 ARM 小端字节序存储
.equ G2D_ABNK_BLOCK_SIGNATURE, 0x41424e4b  @ SDK 'ABNK'，ROM 字节 'KNBA'
.equ G2D_NANR_FILE_SIGNATURE, 0x4e414e52  @ SDK 'NANR'，ROM 字节 'RNAN'
.equ G2D_NMAR_FILE_SIGNATURE, 0x4e4d4152  @ SDK 'NMAR'，ROM 字节 'RAMN'

@ F20-Seg-3 字符、调色板及 Cell 资源的文件签名和块签名
.equ G2D_CBEK_BLOCK_SIGNATURE, 0x4345424b  @ SDK 'CEBK'，ROM 字节 'KBEC'
.equ G2D_CHAR_BLOCK_SIGNATURE, 0x43484152  @ SDK 'CHAR'，ROM 字节 'RAHC'
.equ G2D_CPOS_BLOCK_SIGNATURE, 0x43504f53  @ SDK 'CPOS'，ROM 字节 'SOPC'
.equ G2D_NCER_FILE_SIGNATURE, 0x4e434552  @ SDK 'NCER'，ROM 字节 'RECN'
.equ G2D_NCGR_FILE_SIGNATURE, 0x4e434752  @ SDK 'NCGR'，ROM 字节 'RGCN'
.equ G2D_NCLR_FILE_SIGNATURE, 0x4e434c52  @ SDK 'NCLR'，ROM 字节 'RLCN'
.equ G2D_NCPR_FILE_SIGNATURE, 0x4e435052  @ SDK 'NCPR'，ROM 字节 'RPCN'
.equ G2D_PCMP_BLOCK_SIGNATURE, 0x50434d50  @ SDK 'PCMP'，ROM 字节 'PMCP'
.equ G2D_PLTT_BLOCK_SIGNATURE, 0x504c5454  @ SDK 'PLTT'，ROM 字节 'TTLP'
