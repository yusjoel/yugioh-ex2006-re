# Refine Proposal: F24-Seg-11d  [0x081d7ea0..0x081d8244)

模块 `asm/24_libc_runtime.s` L8889..9122。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-11d/plan.json`。

## 段测绘

区间共 932 B，0 函数、233 个已经定义的 `.word`、0 自动名槽、0 原始块。表首为 `0x081d7ea0 sound_sample_pointer_table`，最后一项在 `0x081d8240`，恰接下段 `0x081d8244 DAT_081d8244` 的第一个主采样头。

## 数据块分类 (Rule 2/3)

`python tools/asm-regen/ref_scan.py scan --module asm/24_libc_runtime.s --range 0x081d7ea0 0x081d8244` 输出 `blocks=0 REFERENCED=0 NEEDS_REVIEW=0 ZERO=0`。显式补查 `--block 0x081d7ea0:0x3a4` 的完整已定义指针表为 `REFERENCED`，三条明确代码池入边 `0x0810ca30`、`0x0810d6b4`、`0x0810e3e0` 均命中表首。另 9 条标准 word 字形落在已定义卡图 tile。

全 ROM 增加 2 B 对齐检查后共有 19 条 word 命中，由 3 条上述池引用与下表的 16 个图块字形组成。10 个 `tbNNNN.bin` 各 4,800 B 已逐项与原 ROM 核对。图块中的字形保留原状，本段已有明确定义的数据表。

| ROM 源 | 原 word / 目标字形 | 源对象 | 对象偏移 |
|---|---|---|---|
| `0x08562898` | `0x081d8208` | `tb0070.bin` | `0x1d8` |
| `0x085c774c` | `0x081d81a6` | `tb0156.bin` | `0x40c` |
| `0x087055fc` | `0x081d8207` | `tb0427.bin` | `0x97c` |
| `0x08705704` | `0x081d8163` | `tb0427.bin` | `0xa84` |
| `0x08705b6c` | `0x081d8208` | `tb0427.bin` | `0xeec` |
| `0x08705b72` | `0x081d8208` | `tb0427.bin` | `0xef2` |
| `0x08705b78` | `0x081d8207` | `tb0427.bin` | `0xef8` |
| `0x08705c9e` | `0x081d8208` | `tb0427.bin` | `0x101e` |
| `0x08705cc2` | `0x081d8208` | `tb0427.bin` | `0x1042` |
| `0x0875e17a` | `0x081d8208` | `tb0503.bin` | `0x3fa` |
| `0x087d9abc` | `0x081d81d8` | `tb0608.bin` | `0xc7c` |
| `0x08987866` | `0x081d820b` | `tb0975.bin` | `0x8e6` |
| `0x08b93c06` | `0x081d8209` | `tb1422.bin` | `0xf46` |
| `0x08ca97de` | `0x081d8207` | `tb1659.bin` | `0xf5e` |
| `0x08eb90f4` | `0x081d81b8` | `tb2110.bin` | `0x34` |
| `0x08ef43f8` | `0x081d81d8` | `tb2160.bin` | `0x9b8` |

## 符号化计划 (R1/R3)

保留目录首的 `sound_sample_pointer_table`。在右端 `0x081d8244` 把 `DAT_081d8244` 接通为唯一新增的 USER 数据标签 `sound_sample_bank`。233 个目录 word 在 Ghidra 设置到各自原址的 USER DATA 引用，在 GAS 写成 `sound_sample_bank` 或 `sound_sample_bank + offset`。每个引用使用真实目标，符号表达式则以同一基址与已验证偏移组装。其余 232 个样本目标保持下一段现有源码边界和持久标签状态。

对照原 ROM 验证 233 项各不相同、严格递增并四字节对齐，最小 `0x081d8244`，最大 `0x08490a10`，全部在 `[0x081d8244,0x084be710)`，即原源码的 `sound_wave_pattern_bank` 首址之前。按消费者核对每处的 12 B 样本头均落在对应范围内。样本数据对象及边界由 Seg-11e 接续。

| 索引 | 指针槽 | 原 ROM 目标及 Ghidra DATA 唯一目标 | 等值 GAS 表达式 |
|---:|---|---|---|
| 0 | `0x081d7ea0` | `0x081d8244` | `sound_sample_bank` |
| 1 | `0x081d7ea4` | `0x081d8350` | `sound_sample_bank + 0x10c` |
| 2 | `0x081d7ea8` | `0x081d93d0` | `sound_sample_bank + 0x118c` |
| 3 | `0x081d7eac` | `0x081d9f80` | `sound_sample_bank + 0x1d3c` |
| 4 | `0x081d7eb0` | `0x081dacd4` | `sound_sample_bank + 0x2a90` |
| 5 | `0x081d7eb4` | `0x081dbb20` | `sound_sample_bank + 0x38dc` |
| 6 | `0x081d7eb8` | `0x081dcb9c` | `sound_sample_bank + 0x4958` |
| 7 | `0x081d7ebc` | `0x081dd844` | `sound_sample_bank + 0x5600` |
| 8 | `0x081d7ec0` | `0x081de5cc` | `sound_sample_bank + 0x6388` |
| 9 | `0x081d7ec4` | `0x081df238` | `sound_sample_bank + 0x6ff4` |
| 10 | `0x081d7ec8` | `0x081e02b4` | `sound_sample_bank + 0x8070` |
| 11 | `0x081d7ecc` | `0x081e0f84` | `sound_sample_bank + 0x8d40` |
| 12 | `0x081d7ed0` | `0x081e1cdc` | `sound_sample_bank + 0x9a98` |
| 13 | `0x081d7ed4` | `0x081e2b28` | `sound_sample_bank + 0xa8e4` |
| 14 | `0x081d7ed8` | `0x081e3ba4` | `sound_sample_bank + 0xb960` |
| 15 | `0x081d7edc` | `0x081e484c` | `sound_sample_bank + 0xc608` |
| 16 | `0x081d7ee0` | `0x081e55d8` | `sound_sample_bank + 0xd394` |
| 17 | `0x081d7ee4` | `0x081e6424` | `sound_sample_bank + 0xe1e0` |
| 18 | `0x081d7ee8` | `0x081e8754` | `sound_sample_bank + 0x10510` |
| 19 | `0x081d7eec` | `0x081e8c9c` | `sound_sample_bank + 0x10a58` |
| 20 | `0x081d7ef0` | `0x081ea604` | `sound_sample_bank + 0x123c0` |
| 21 | `0x081d7ef4` | `0x081eb4b0` | `sound_sample_bank + 0x1326c` |
| 22 | `0x081d7ef8` | `0x081ef38c` | `sound_sample_bank + 0x17148` |
| 23 | `0x081d7efc` | `0x081f0560` | `sound_sample_bank + 0x1831c` |
| 24 | `0x081d7f00` | `0x081f17ac` | `sound_sample_bank + 0x19568` |
| 25 | `0x081d7f04` | `0x081f1e28` | `sound_sample_bank + 0x19be4` |
| 26 | `0x081d7f08` | `0x081f3138` | `sound_sample_bank + 0x1aef4` |
| 27 | `0x081d7f0c` | `0x081f3e78` | `sound_sample_bank + 0x1bc34` |
| 28 | `0x081d7f10` | `0x081f648c` | `sound_sample_bank + 0x1e248` |
| 29 | `0x081d7f14` | `0x081f66c8` | `sound_sample_bank + 0x1e484` |
| 30 | `0x081d7f18` | `0x081f8664` | `sound_sample_bank + 0x20420` |
| 31 | `0x081d7f1c` | `0x081f96b4` | `sound_sample_bank + 0x21470` |
| 32 | `0x081d7f20` | `0x081f9c58` | `sound_sample_bank + 0x21a14` |
| 33 | `0x081d7f24` | `0x081faf8c` | `sound_sample_bank + 0x22d48` |
| 34 | `0x081d7f28` | `0x081fb4f8` | `sound_sample_bank + 0x232b4` |
| 35 | `0x081d7f2c` | `0x081fb730` | `sound_sample_bank + 0x234ec` |
| 36 | `0x081d7f30` | `0x081fb7d8` | `sound_sample_bank + 0x23594` |
| 37 | `0x081d7f34` | `0x081fb9d0` | `sound_sample_bank + 0x2378c` |
| 38 | `0x081d7f38` | `0x081ff400` | `sound_sample_bank + 0x271bc` |
| 39 | `0x081d7f3c` | `0x082022fc` | `sound_sample_bank + 0x2a0b8` |
| 40 | `0x081d7f40` | `0x08203f20` | `sound_sample_bank + 0x2bcdc` |
| 41 | `0x081d7f44` | `0x08205a8c` | `sound_sample_bank + 0x2d848` |
| 42 | `0x081d7f48` | `0x08206e14` | `sound_sample_bank + 0x2ebd0` |
| 43 | `0x081d7f4c` | `0x08207760` | `sound_sample_bank + 0x2f51c` |
| 44 | `0x081d7f50` | `0x082084d4` | `sound_sample_bank + 0x30290` |
| 45 | `0x081d7f54` | `0x0820dd4c` | `sound_sample_bank + 0x35b08` |
| 46 | `0x081d7f58` | `0x082131a4` | `sound_sample_bank + 0x3af60` |
| 47 | `0x081d7f5c` | `0x08215f0c` | `sound_sample_bank + 0x3dcc8` |
| 48 | `0x081d7f60` | `0x08218cac` | `sound_sample_bank + 0x40a68` |
| 49 | `0x081d7f64` | `0x0821afe8` | `sound_sample_bank + 0x42da4` |
| 50 | `0x081d7f68` | `0x0821f52c` | `sound_sample_bank + 0x472e8` |
| 51 | `0x081d7f6c` | `0x08220e6c` | `sound_sample_bank + 0x48c28` |
| 52 | `0x081d7f70` | `0x082230f0` | `sound_sample_bank + 0x4aeac` |
| 53 | `0x081d7f74` | `0x08223ad8` | `sound_sample_bank + 0x4b894` |
| 54 | `0x081d7f78` | `0x08224bf0` | `sound_sample_bank + 0x4c9ac` |
| 55 | `0x081d7f7c` | `0x08227dc8` | `sound_sample_bank + 0x4fb84` |
| 56 | `0x081d7f80` | `0x0822b57c` | `sound_sample_bank + 0x53338` |
| 57 | `0x081d7f84` | `0x0822e464` | `sound_sample_bank + 0x56220` |
| 58 | `0x081d7f88` | `0x0823135c` | `sound_sample_bank + 0x59118` |
| 59 | `0x081d7f8c` | `0x08234210` | `sound_sample_bank + 0x5bfcc` |
| 60 | `0x081d7f90` | `0x08237210` | `sound_sample_bank + 0x5efcc` |
| 61 | `0x081d7f94` | `0x082391e0` | `sound_sample_bank + 0x60f9c` |
| 62 | `0x081d7f98` | `0x0823ade8` | `sound_sample_bank + 0x62ba4` |
| 63 | `0x081d7f9c` | `0x08241858` | `sound_sample_bank + 0x69614` |
| 64 | `0x081d7fa0` | `0x08248b44` | `sound_sample_bank + 0x70900` |
| 65 | `0x081d7fa4` | `0x0824b52c` | `sound_sample_bank + 0x732e8` |
| 66 | `0x081d7fa8` | `0x0824d1e4` | `sound_sample_bank + 0x74fa0` |
| 67 | `0x081d7fac` | `0x0824ef38` | `sound_sample_bank + 0x76cf4` |
| 68 | `0x081d7fb0` | `0x08251e18` | `sound_sample_bank + 0x79bd4` |
| 69 | `0x081d7fb4` | `0x08253de0` | `sound_sample_bank + 0x7bb9c` |
| 70 | `0x081d7fb8` | `0x08254364` | `sound_sample_bank + 0x7c120` |
| 71 | `0x081d7fbc` | `0x082560e8` | `sound_sample_bank + 0x7dea4` |
| 72 | `0x081d7fc0` | `0x08256f74` | `sound_sample_bank + 0x7ed30` |
| 73 | `0x081d7fc4` | `0x0825822c` | `sound_sample_bank + 0x7ffe8` |
| 74 | `0x081d7fc8` | `0x08259cec` | `sound_sample_bank + 0x81aa8` |
| 75 | `0x081d7fcc` | `0x0825a9bc` | `sound_sample_bank + 0x82778` |
| 76 | `0x081d7fd0` | `0x0825c46c` | `sound_sample_bank + 0x84228` |
| 77 | `0x081d7fd4` | `0x0825ccb4` | `sound_sample_bank + 0x84a70` |
| 78 | `0x081d7fd8` | `0x0825d7fc` | `sound_sample_bank + 0x855b8` |
| 79 | `0x081d7fdc` | `0x0825ebe0` | `sound_sample_bank + 0x8699c` |
| 80 | `0x081d7fe0` | `0x0825f468` | `sound_sample_bank + 0x87224` |
| 81 | `0x081d7fe4` | `0x0825fed0` | `sound_sample_bank + 0x87c8c` |
| 82 | `0x081d7fe8` | `0x082605ec` | `sound_sample_bank + 0x883a8` |
| 83 | `0x081d7fec` | `0x08260ce8` | `sound_sample_bank + 0x88aa4` |
| 84 | `0x081d7ff0` | `0x08262938` | `sound_sample_bank + 0x8a6f4` |
| 85 | `0x081d7ff4` | `0x08264adc` | `sound_sample_bank + 0x8c898` |
| 86 | `0x081d7ff8` | `0x082678d4` | `sound_sample_bank + 0x8f690` |
| 87 | `0x081d7ffc` | `0x08269548` | `sound_sample_bank + 0x91304` |
| 88 | `0x081d8000` | `0x0826f334` | `sound_sample_bank + 0x970f0` |
| 89 | `0x081d8004` | `0x08274d24` | `sound_sample_bank + 0x9cae0` |
| 90 | `0x081d8008` | `0x0827a954` | `sound_sample_bank + 0xa2710` |
| 91 | `0x081d800c` | `0x08280890` | `sound_sample_bank + 0xa864c` |
| 92 | `0x081d8010` | `0x082865e8` | `sound_sample_bank + 0xae3a4` |
| 93 | `0x081d8014` | `0x0828c544` | `sound_sample_bank + 0xb4300` |
| 94 | `0x081d8018` | `0x082922d8` | `sound_sample_bank + 0xba094` |
| 95 | `0x081d801c` | `0x08297e34` | `sound_sample_bank + 0xbfbf0` |
| 96 | `0x081d8020` | `0x0829dd6c` | `sound_sample_bank + 0xc5b28` |
| 97 | `0x081d8024` | `0x082a0870` | `sound_sample_bank + 0xc862c` |
| 98 | `0x081d8028` | `0x082a3460` | `sound_sample_bank + 0xcb21c` |
| 99 | `0x081d802c` | `0x082a61a4` | `sound_sample_bank + 0xcdf60` |
| 100 | `0x081d8030` | `0x082a8b78` | `sound_sample_bank + 0xd0934` |
| 101 | `0x081d8034` | `0x082ab638` | `sound_sample_bank + 0xd33f4` |
| 102 | `0x081d8038` | `0x082ae258` | `sound_sample_bank + 0xd6014` |
| 103 | `0x081d803c` | `0x082b0980` | `sound_sample_bank + 0xd873c` |
| 104 | `0x081d8040` | `0x082b31c8` | `sound_sample_bank + 0xdaf84` |
| 105 | `0x081d8044` | `0x082b55f8` | `sound_sample_bank + 0xdd3b4` |
| 106 | `0x081d8048` | `0x082b8094` | `sound_sample_bank + 0xdfe50` |
| 107 | `0x081d804c` | `0x082ba90c` | `sound_sample_bank + 0xe26c8` |
| 108 | `0x081d8050` | `0x082bcdf0` | `sound_sample_bank + 0xe4bac` |
| 109 | `0x081d8054` | `0x082bf098` | `sound_sample_bank + 0xe6e54` |
| 110 | `0x081d8058` | `0x082c1898` | `sound_sample_bank + 0xe9654` |
| 111 | `0x081d805c` | `0x082c39b8` | `sound_sample_bank + 0xeb774` |
| 112 | `0x081d8060` | `0x082c5a6c` | `sound_sample_bank + 0xed828` |
| 113 | `0x081d8064` | `0x082c6424` | `sound_sample_bank + 0xee1e0` |
| 114 | `0x081d8068` | `0x082c6bf4` | `sound_sample_bank + 0xee9b0` |
| 115 | `0x081d806c` | `0x082c7f98` | `sound_sample_bank + 0xefd54` |
| 116 | `0x081d8070` | `0x082c8350` | `sound_sample_bank + 0xf010c` |
| 117 | `0x081d8074` | `0x082c9c44` | `sound_sample_bank + 0xf1a00` |
| 118 | `0x081d8078` | `0x082cc26c` | `sound_sample_bank + 0xf4028` |
| 119 | `0x081d807c` | `0x082cd2f4` | `sound_sample_bank + 0xf50b0` |
| 120 | `0x081d8080` | `0x082cd9f8` | `sound_sample_bank + 0xf57b4` |
| 121 | `0x081d8084` | `0x082cf4c8` | `sound_sample_bank + 0xf7284` |
| 122 | `0x081d8088` | `0x082cf95c` | `sound_sample_bank + 0xf7718` |
| 123 | `0x081d808c` | `0x082cffb0` | `sound_sample_bank + 0xf7d6c` |
| 124 | `0x081d8090` | `0x082d1004` | `sound_sample_bank + 0xf8dc0` |
| 125 | `0x081d8094` | `0x082d1214` | `sound_sample_bank + 0xf8fd0` |
| 126 | `0x081d8098` | `0x082d1ba0` | `sound_sample_bank + 0xf995c` |
| 127 | `0x081d809c` | `0x082d2bd8` | `sound_sample_bank + 0xfa994` |
| 128 | `0x081d80a0` | `0x082d311c` | `sound_sample_bank + 0xfaed8` |
| 129 | `0x081d80a4` | `0x082d3b30` | `sound_sample_bank + 0xfb8ec` |
| 130 | `0x081d80a8` | `0x082d4ef8` | `sound_sample_bank + 0xfccb4` |
| 131 | `0x081d80ac` | `0x082d55e8` | `sound_sample_bank + 0xfd3a4` |
| 132 | `0x081d80b0` | `0x082d6cac` | `sound_sample_bank + 0xfea68` |
| 133 | `0x081d80b4` | `0x082d8c5c` | `sound_sample_bank + 0x100a18` |
| 134 | `0x081d80b8` | `0x082da4a4` | `sound_sample_bank + 0x102260` |
| 135 | `0x081d80bc` | `0x082dc48c` | `sound_sample_bank + 0x104248` |
| 136 | `0x081d80c0` | `0x082df98c` | `sound_sample_bank + 0x107748` |
| 137 | `0x081d80c4` | `0x082e3b8c` | `sound_sample_bank + 0x10b948` |
| 138 | `0x081d80c8` | `0x082e5ed8` | `sound_sample_bank + 0x10dc94` |
| 139 | `0x081d80cc` | `0x082e84a4` | `sound_sample_bank + 0x110260` |
| 140 | `0x081d80d0` | `0x082eaa34` | `sound_sample_bank + 0x1127f0` |
| 141 | `0x081d80d4` | `0x082edd30` | `sound_sample_bank + 0x115aec` |
| 142 | `0x081d80d8` | `0x082f345c` | `sound_sample_bank + 0x11b218` |
| 143 | `0x081d80dc` | `0x082fbb94` | `sound_sample_bank + 0x123950` |
| 144 | `0x081d80e0` | `0x082fdec4` | `sound_sample_bank + 0x125c80` |
| 145 | `0x081d80e4` | `0x08301cb4` | `sound_sample_bank + 0x129a70` |
| 146 | `0x081d80e8` | `0x08305ae8` | `sound_sample_bank + 0x12d8a4` |
| 147 | `0x081d80ec` | `0x0830990c` | `sound_sample_bank + 0x1316c8` |
| 148 | `0x081d80f0` | `0x0830d6d0` | `sound_sample_bank + 0x13548c` |
| 149 | `0x081d80f4` | `0x0830f19c` | `sound_sample_bank + 0x136f58` |
| 150 | `0x081d80f8` | `0x08310408` | `sound_sample_bank + 0x1381c4` |
| 151 | `0x081d80fc` | `0x083107c0` | `sound_sample_bank + 0x13857c` |
| 152 | `0x081d8100` | `0x08311c04` | `sound_sample_bank + 0x1399c0` |
| 153 | `0x081d8104` | `0x083125a0` | `sound_sample_bank + 0x13a35c` |
| 154 | `0x081d8108` | `0x08313a34` | `sound_sample_bank + 0x13b7f0` |
| 155 | `0x081d810c` | `0x08313f28` | `sound_sample_bank + 0x13bce4` |
| 156 | `0x081d8110` | `0x083150f8` | `sound_sample_bank + 0x13ceb4` |
| 157 | `0x081d8114` | `0x08315574` | `sound_sample_bank + 0x13d330` |
| 158 | `0x081d8118` | `0x08316db4` | `sound_sample_bank + 0x13eb70` |
| 159 | `0x081d811c` | `0x08317cbc` | `sound_sample_bank + 0x13fa78` |
| 160 | `0x081d8120` | `0x0831916c` | `sound_sample_bank + 0x140f28` |
| 161 | `0x081d8124` | `0x08319f78` | `sound_sample_bank + 0x141d34` |
| 162 | `0x081d8128` | `0x0831af50` | `sound_sample_bank + 0x142d0c` |
| 163 | `0x081d812c` | `0x0831be54` | `sound_sample_bank + 0x143c10` |
| 164 | `0x081d8130` | `0x0831cdec` | `sound_sample_bank + 0x144ba8` |
| 165 | `0x081d8134` | `0x0831d934` | `sound_sample_bank + 0x1456f0` |
| 166 | `0x081d8138` | `0x0831eaf4` | `sound_sample_bank + 0x1468b0` |
| 167 | `0x081d813c` | `0x0831f6e8` | `sound_sample_bank + 0x1474a4` |
| 168 | `0x081d8140` | `0x083205a0` | `sound_sample_bank + 0x14835c` |
| 169 | `0x081d8144` | `0x0832165c` | `sound_sample_bank + 0x149418` |
| 170 | `0x081d8148` | `0x08322660` | `sound_sample_bank + 0x14a41c` |
| 171 | `0x081d814c` | `0x0832351c` | `sound_sample_bank + 0x14b2d8` |
| 172 | `0x081d8150` | `0x08324574` | `sound_sample_bank + 0x14c330` |
| 173 | `0x081d8154` | `0x083253c0` | `sound_sample_bank + 0x14d17c` |
| 174 | `0x081d8158` | `0x08326190` | `sound_sample_bank + 0x14df4c` |
| 175 | `0x081d815c` | `0x08327020` | `sound_sample_bank + 0x14eddc` |
| 176 | `0x081d8160` | `0x08328148` | `sound_sample_bank + 0x14ff04` |
| 177 | `0x081d8164` | `0x08328e00` | `sound_sample_bank + 0x150bbc` |
| 178 | `0x081d8168` | `0x0832a0b0` | `sound_sample_bank + 0x151e6c` |
| 179 | `0x081d816c` | `0x0832b090` | `sound_sample_bank + 0x152e4c` |
| 180 | `0x081d8170` | `0x0832df70` | `sound_sample_bank + 0x155d2c` |
| 181 | `0x081d8174` | `0x0832e208` | `sound_sample_bank + 0x155fc4` |
| 182 | `0x081d8178` | `0x0832e63c` | `sound_sample_bank + 0x1563f8` |
| 183 | `0x081d817c` | `0x0832e974` | `sound_sample_bank + 0x156730` |
| 184 | `0x081d8180` | `0x0832f828` | `sound_sample_bank + 0x1575e4` |
| 185 | `0x081d8184` | `0x083302a8` | `sound_sample_bank + 0x158064` |
| 186 | `0x081d8188` | `0x083306d8` | `sound_sample_bank + 0x158494` |
| 187 | `0x081d818c` | `0x08333328` | `sound_sample_bank + 0x15b0e4` |
| 188 | `0x081d8190` | `0x083335b8` | `sound_sample_bank + 0x15b374` |
| 189 | `0x081d8194` | `0x08334350` | `sound_sample_bank + 0x15c10c` |
| 190 | `0x081d8198` | `0x08336f98` | `sound_sample_bank + 0x15ed54` |
| 191 | `0x081d819c` | `0x08337d58` | `sound_sample_bank + 0x15fb14` |
| 192 | `0x081d81a0` | `0x08338c00` | `sound_sample_bank + 0x1609bc` |
| 193 | `0x081d81a4` | `0x0833b838` | `sound_sample_bank + 0x1635f4` |
| 194 | `0x081d81a8` | `0x0833c648` | `sound_sample_bank + 0x164404` |
| 195 | `0x081d81ac` | `0x0833ca18` | `sound_sample_bank + 0x1647d4` |
| 196 | `0x081d81b0` | `0x0833df48` | `sound_sample_bank + 0x165d04` |
| 197 | `0x081d81b4` | `0x0833e924` | `sound_sample_bank + 0x1666e0` |
| 198 | `0x081d81b8` | `0x0833f2a4` | `sound_sample_bank + 0x167060` |
| 199 | `0x081d81bc` | `0x0833fd14` | `sound_sample_bank + 0x167ad0` |
| 200 | `0x081d81c0` | `0x08341240` | `sound_sample_bank + 0x168ffc` |
| 201 | `0x081d81c4` | `0x083419dc` | `sound_sample_bank + 0x169798` |
| 202 | `0x081d81c8` | `0x08342474` | `sound_sample_bank + 0x16a230` |
| 203 | `0x081d81cc` | `0x08342f80` | `sound_sample_bank + 0x16ad3c` |
| 204 | `0x081d81d0` | `0x083444b0` | `sound_sample_bank + 0x16c26c` |
| 205 | `0x081d81d4` | `0x08344f1c` | `sound_sample_bank + 0x16ccd8` |
| 206 | `0x081d81d8` | `0x08345998` | `sound_sample_bank + 0x16d754` |
| 207 | `0x081d81dc` | `0x08346180` | `sound_sample_bank + 0x16df3c` |
| 208 | `0x081d81e0` | `0x083476ac` | `sound_sample_bank + 0x16f468` |
| 209 | `0x081d81e4` | `0x08347fc0` | `sound_sample_bank + 0x16fd7c` |
| 210 | `0x081d81e8` | `0x08348684` | `sound_sample_bank + 0x170440` |
| 211 | `0x081d81ec` | `0x08348e6c` | `sound_sample_bank + 0x170c28` |
| 212 | `0x081d81f0` | `0x0834b0ac` | `sound_sample_bank + 0x172e68` |
| 213 | `0x081d81f4` | `0x0834b480` | `sound_sample_bank + 0x17323c` |
| 214 | `0x081d81f8` | `0x08351704` | `sound_sample_bank + 0x1794c0` |
| 215 | `0x081d81fc` | `0x0835800c` | `sound_sample_bank + 0x17fdc8` |
| 216 | `0x081d8200` | `0x0835fed8` | `sound_sample_bank + 0x187c94` |
| 217 | `0x081d8204` | `0x08365cbc` | `sound_sample_bank + 0x18da78` |
| 218 | `0x081d8208` | `0x0836bb40` | `sound_sample_bank + 0x1938fc` |
| 219 | `0x081d820c` | `0x08370b44` | `sound_sample_bank + 0x198900` |
| 220 | `0x081d8210` | `0x08375c48` | `sound_sample_bank + 0x19da04` |
| 221 | `0x081d8214` | `0x0837a2cc` | `sound_sample_bank + 0x1a2088` |
| 222 | `0x081d8218` | `0x0837c1e0` | `sound_sample_bank + 0x1a3f9c` |
| 223 | `0x081d821c` | `0x0837e9c4` | `sound_sample_bank + 0x1a6780` |
| 224 | `0x081d8220` | `0x08381b98` | `sound_sample_bank + 0x1a9954` |
| 225 | `0x081d8224` | `0x08387758` | `sound_sample_bank + 0x1af514` |
| 226 | `0x081d8228` | `0x0838b658` | `sound_sample_bank + 0x1b3414` |
| 227 | `0x081d822c` | `0x0838e4b8` | `sound_sample_bank + 0x1b6274` |
| 228 | `0x081d8230` | `0x083c5180` | `sound_sample_bank + 0x1ecf3c` |
| 229 | `0x081d8234` | `0x083fc334` | `sound_sample_bank + 0x2240f0` |
| 230 | `0x081d8238` | `0x0842fb54` | `sound_sample_bank + 0x257910` |
| 231 | `0x081d823c` | `0x08462c20` | `sound_sample_bank + 0x28a9dc` |
| 232 | `0x081d8240` | `0x08490a10` | `sound_sample_bank + 0x2b87cc` |

## 既有工程引用与 ASCII 注释 (R5)

写前只读盘点为 233 个 `/undefined *`，每项有唯一的主 `DEFAULT DATA operand 0` 引用，实际目标等于原 ROM 目录的对应 word。落地在同一槽及同一目标接为 USER DATA。以下七条段外到表首的旧入边按实际只读保存的属性逐项回读。

| 段外源 | 原目标 | 原来源及引用类型 | 操作数 | 主引用 |
|---|---|---|---:|---|
| `0x0810e1d8` | `0x081d7ea0` | `ANALYSIS DATA` | 1 | 否 |
| `0x0810d6d4` | `0x081d7ea0` | `ANALYSIS DATA` | 1 | 是 |
| `0x0810c9d2` | `0x081d7ea0` | `ANALYSIS DATA` | 1 | 否 |
| `0x0810c9c8` | `0x081d7ea0` | `ANALYSIS PARAM` | 0 | 是 |
| `0x0810ca30` | `0x081d7ea0` | `USER_DEFINED DATA` | 0 | 是 |
| `0x0810d6b4` | `0x081d7ea0` | `USER_DEFINED DATA` | 0 | 是 |
| `0x0810e3e0` | `0x081d7ea0` | `USER_DEFINED DATA` | 0 | 是 |

| 数据地址 | 类型 | ASCII 文本 |
|---|---|---|
| `0x081d7ea0` | PRE | Default sample directory. The 233 four-byte entries point to individual sample headers in sound_sample_bank. |

## 函数改名、carve、disasm、新增常量与 §5.1 登记

均无。

## 消费者证据 (R6)

- high。`asm/23_sound_cardlist_libc.s` 中声音 tick 的 `0x0810c9b4..0x0810c9d6` 按输出字段的 bit 15 选择备用或主目录，从 ID 乘四索引，解引用后将头 +0 交给 `scale_pitch_by_engine_rate`。代码池 `0x0810ca30` 固定指向本表。
- high。`init_sound_channel_playback_slot` 在 `0x0810d69e..0x0810d6b4` 取低 12 位 sample ID 并选择默认目录，随后在 `0x0810d6d0..0x0810d6d4` 按四字节索引并读头址。该路径还可以经两个标志走其他目录，主目录分支直接证明本段条目结构。`0x0810d6ee` 读取头 +0 的播放步长，`0x0810d736..0x0810d73c` 读取 +4 并把样本数据地址设为头 +0xc，`0x0810d774` 读取 +8。
- high。ARM 混音重定位由 `0x0810e1c4..0x0810e1ec` 在主/备用目录选择分支中使用主目录池 `0x0810e3e0`，并以头 +4 的长度和 +8 的循环偏移重设剩余量与采样读地址。三个消费者共同确定目录是 32 位 ROM 样本头指针表。

## 求助

无。
