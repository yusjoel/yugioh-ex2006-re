# Refine Proposal: F24-Seg-11a  [0x081143a0..0x08114b20)

模块 `asm/24_libc_runtime.s` L7646..7694。路线图 `doc/dev/refine/24_libc_runtime.md` §5。落地计划在 `output/ghidra-runs/F24-Seg-11a/plan.json`。

## 段测绘

区间共 1,920 B，0 函数、41 个原有 `.word`、4 个 `DWORD_` 槽、2 个原始块共 1,756 B。两个已命名数据首址为 `0x081143a0 sound_wave_pattern_bank_alt` 和 `0x08114a90 sound_sample_pointer_table_alt`。`0x08114b20` 是下段首个样本头。

| 区间 | 大小 | 原位结构 |
|---|---:|---|
| `[0x081143a0,0x0811491c)` | 1,404 B | 39 个 0x24 B 声效描述记录，共 351 个 u32。每个记录的 8 个通道流指针槽恰有 1 个非零。+0x20 是末尾设置 word。首址也是备用波表分支选择的基址。 |
| `[0x0811491c,0x08114a87)` | 363 B | 39 个由描述记录引用的字节命令流。按实际指针和结束命令逐个保留 ROM 原切片。 |
| `[0x08114a87,0x08114a90)` | 9 B | 源 ROM 全零，原位用 `.zero 0x9` 表达。 |
| `[0x08114a90,0x08114b20)` | 144 B | 36 个原有 u32 备用采样头指针。 |

## 数据块分类 (Rule 2/3)

| 继承块 | 扫描判定 | 归宿与边界理由 |
|---|---|---|
| `[0x081143b0,0x081143c0)` 16 B `.byte` L7654 | `ZERO 0x81143b0 +0x10`。独立每 2 B 对齐扫描也无入边。 | R7 原位结构化。这是以 `0x081143a0` 为根的首个记录内部范围，由 `base + 0x24*id + 4*slot` 间接访问。首 word `0x081149a0` 是真实 byte-stream 指针，随后的三 word 为零。完整对象有代码路径引用。 |
| `[0x081143c4,0x08114a90)` 1,740 B `ROM_INCBIN` L7657 | `NEEDS_REVIEW 0x81143c4 +0x6cc`。标准扫描为 31 个 word 命中，补充每 2 B 对齐扫描为 51 个。 | R7 原位结构化。内含描述记录 1..38、39 个有入边的原址流对象和 9 B 尾零。真实入边 `0x081143b0 -> 0x081149a0` 位于第 0 记录，所有流指针见下表。 |

模块范围扫描检查 `ROM_INCBIN`，`.byte` 块另跑 `--block 0x081143b0:0x10`。完整描述区 `--block 0x081143a0:0x57c` 为 `REFERENCED`，代码池入边 `0x0810b014`、`0x0810cc68`、`0x0810d29c` 都取表首。流区 `--block 0x0811491c:0x174` 为 `NEEDS_REVIEW`，实际 39 个描述记录字段给出独立入边。目录 `--block 0x08114a90:0x90` 为 `REFERENCED`，`0x0810c9c4`、`0x0810d6c8`、`0x0810e3e4` 全部取表首。各块无真实 BL/B，真实奇数 word 值均为数据字节指针。尾零 `--block 0x08114a87:0x9 --expect-zero` 返回 `ZERO`。

独立扫全 ROM 的 4 B 和 2 B 源对齐，共找到 6 条外部表首引用、39 条流入边及 51 个卡图 tile 字形匹配。其中 4 B 对齐已有 31 个 tile 匹配，2 B 对齐再发现 20 个。tile 字形落点按地址为描述区 42 个、流区 8 个、采样目录 1 个。它们都处于 `data/card-image-tiles.s` 定义的 80×80 6bpp 卡图中，48 个完整 `tbNNNN.bin` 已逐个与对应的 4,800 B ROM 切片比较。分类保持扫描的原始位形，原位结构化仍覆盖所有被指向地址。

### 补充全 ROM 字形匹配

| ROM 源 | 原 word / 目的 | 源对象 | 对象偏移 |
|---|---|---|---|
| `0x08f450ba` | `0x08114404` | `tb2229.bin` | `0x8ba` |
| `0x086938d6` | `0x08114425` | `tb0330.bin` | `0x716` |
| `0x08f0402e` | `0x081144c6` | `tb2173.bin` | `0x122e` |
| `0x086909f0` | `0x08114508` | `tb0327.bin` | `0x1070` |
| `0x086909f6` | `0x08114508` | `tb0327.bin` | `0x1076` |
| `0x08a8aa94` | `0x0811450c` | `tb1196.bin` | `0xb54` |
| `0x08bbece4` | `0x08114510` | `tb1459.bin` | `0xa64` |
| `0x08c49f5c` | `0x08114510` | `tb1578.bin` | `0x59c` |
| `0x086525cc` | `0x08114514` | `tb0274.bin` | `0xe0c` |
| `0x08914d24` | `0x08114514` | `tb0877.bin` | `0xb24` |
| `0x08b4e60a` | `0x08114514` | `tb1363.bin` | `0xb8a` |
| `0x08be7f1c` | `0x08114514` | `tb1494.bin` | `0xc5c` |
| `0x08de398a` | `0x08114514` | `tb1927.bin` | `0x100a` |
| `0x08ee19fa` | `0x08114514` | `tb2144.bin` | `0xbba` |
| `0x08f27ec4` | `0x08114514` | `tb2204.bin` | `0xb84` |
| `0x086f4ec0` | `0x08114515` | `tb0413.bin` | `0x8c0` |
| `0x0895bfd4` | `0x08114516` | `tb0938.bin` | `0x614` |
| `0x08bf3bbc` | `0x08114518` | `tb1504.bin` | `0xd7c` |
| `0x085f7ad4` | `0x0811451c` | `tb0197.bin` | `0x6d4` |
| `0x088e4dea` | `0x08114520` | `tb0836.bin` | `0xcaa` |
| `0x08e2f590` | `0x08114524` | `tb1992.bin` | `0x950` |
| `0x0868f790` | `0x08114528` | `tb0326.bin` | `0x10d0` |
| `0x08ce3610` | `0x0811452a` | `tb1709.bin` | `0x410` |
| `0x0877437e` | `0x0811452f` | `tb0522.bin` | `0x1be` |
| `0x08930bd0` | `0x08114532` | `tb0901.bin` | `0x7d0` |
| `0x086a9abe` | `0x08114614` | `tb0349.bin` | `0x4be` |
| `0x08a4e3fc` | `0x0811464c` | `tb1145.bin` | `0xfc` |
| `0x086278e8` | `0x08114708` | `tb0238.bin` | `0x428` |
| `0x086fd7c4` | `0x08114714` | `tb0420.bin` | `0xe84` |
| `0x08754a46` | `0x08114714` | `tb0495.bin` | `0x2c6` |
| `0x08887778` | `0x08114714` | `tb0756.bin` | `0x1238` |
| `0x08888a38` | `0x08114714` | `tb0757.bin` | `0x1238` |
| `0x0891a8c2` | `0x08114714` | `tb0882.bin` | `0x902` |
| `0x08d4e57e` | `0x08114728` | `tb1800.bin` | `0x93e` |
| `0x08da8404` | `0x0811473c` | `tb1877.bin` | `0x404` |
| `0x086909fc` | `0x08114808` | `tb0327.bin` | `0x107c` |
| `0x08ec41e6` | `0x08114808` | `tb2119.bin` | `0x866` |
| `0x088e4df6` | `0x08114820` | `tb0836.bin` | `0xcb6` |
| `0x0871ed1c` | `0x08114829` | `tb0449.bin` | `0x41c` |
| `0x0857795c` | `0x08114842` | `tb0088.bin` | `0x11c` |
| `0x08ab3324` | `0x08114846` | `tb1231.bin` | `0x3a4` |
| `0x08cf852c` | `0x0811484a` | `tb1727.bin` | `0x1ac` |
| `0x08555402` | `0x08114925` | `tb0058.bin` | `0xe42` |
| `0x087f3f02` | `0x08114949` | `tb0631.bin` | `0x182` |
| `0x0887321a` | `0x081149ca` | `tb0739.bin` | `0xb9a` |
| `0x08ca7936` | `0x081149e7` | `tb1658.bin` | `0x376` |
| `0x08d31490` | `0x08114a14` | `tb1775.bin` | `0xd10` |
| `0x08e1fe04` | `0x08114a20` | `tb1979.bin` | `0x584` |
| `0x08d54cf8` | `0x08114a29` | `tb1806.bin` | `0x38` |
| `0x089f148e` | `0x08114a41` | `tb1065.bin` | `0xd8e` |
| `0x087e0408` | `0x08114b15` | `tb0614.bin` | `0x548` |

## 符号化计划 (R1/R2/R3)

4 个已有自动名按下表纯改名并加 ASCII EOL。描述记录 0 使用现有共享根 `sound_wave_pattern_bank_alt`，记录 1..38 使用 `sound_effect_alt_record_NN`。每条记录逐 word 布局，非空流字段加原值 DATA 引用及同值符号表达式。参数 word 保留原值。

| 槽址 | 原名 | 原值 | 新名 | ASCII EOL |
|---|---|---|---|---|
| `0x081143a4` | `DWORD_081143a4` | `0x00000000` | `sound_effect_alt_record_00_stream_slot_1` | Null byte-stream pointer for descriptor 00 slot 1. |
| `0x081143a8` | `DWORD_081143a8` | `0x00000000` | `sound_effect_alt_record_00_stream_slot_2` | Null byte-stream pointer for descriptor 00 slot 2. |
| `0x081143ac` | `DWORD_081143ac` | `0x00000000` | `sound_effect_alt_record_00_stream_slot_3` | Null byte-stream pointer for descriptor 00 slot 3. |
| `0x081143c0` | `DWORD_081143c0` | `0x0b010808` | `sound_effect_alt_record_00_settings` | Packed descriptor settings. The low byte is used for channel priority. |

### 描述记录与流引用

| 记录 ID | 记录首址 | 数据指针槽 | 原值 / 流首 | 流大小 | 引用符号 | +0x20 原设置 word |
|---:|---|---|---|---:|---|---|
| 0 | `0x081143a0` | `0x081143b0` | `0x081149a0` | 7 B | `sound_effect_alt_stream_00` | `0x0b010808` |
| 1 | `0x081143c4` | `0x081143d4` | `0x081149a7` | 7 B | `sound_effect_alt_stream_01` | `0x0b010808` |
| 2 | `0x081143e8` | `0x081143f8` | `0x081149ae` | 7 B | `sound_effect_alt_stream_02` | `0x0b010808` |
| 3 | `0x0811440c` | `0x0811441c` | `0x081149b5` | 7 B | `sound_effect_alt_stream_03` | `0x0b010808` |
| 4 | `0x08114430` | `0x08114440` | `0x081149bc` | 7 B | `sound_effect_alt_stream_04` | `0x0b010808` |
| 5 | `0x08114454` | `0x08114464` | `0x081149c3` | 7 B | `sound_effect_alt_stream_05` | `0x0b010808` |
| 6 | `0x08114478` | `0x08114488` | `0x081149ca` | 7 B | `sound_effect_alt_stream_06` | `0x0b010808` |
| 7 | `0x0811449c` | `0x081144ac` | `0x081149d1` | 7 B | `sound_effect_alt_stream_07` | `0x0b010808` |
| 8 | `0x081144c0` | `0x081144d0` | `0x081149d8` | 7 B | `sound_effect_alt_stream_08` | `0x0b010808` |
| 9 | `0x081144e4` | `0x081144f4` | `0x081149df` | 7 B | `sound_effect_alt_stream_09` | `0x0b010808` |
| 10 | `0x08114508` | `0x08114518` | `0x081149e6` | 7 B | `sound_effect_alt_stream_10` | `0x0b010808` |
| 11 | `0x0811452c` | `0x0811453c` | `0x081149ed` | 7 B | `sound_effect_alt_stream_11` | `0x0b010808` |
| 12 | `0x08114550` | `0x08114560` | `0x081149f4` | 7 B | `sound_effect_alt_stream_12` | `0x0b010808` |
| 13 | `0x08114574` | `0x08114584` | `0x081149fb` | 7 B | `sound_effect_alt_stream_13` | `0x0b010808` |
| 14 | `0x08114598` | `0x081145a8` | `0x08114a02` | 7 B | `sound_effect_alt_stream_14` | `0x0b010808` |
| 15 | `0x081145bc` | `0x081145cc` | `0x08114a09` | 7 B | `sound_effect_alt_stream_15` | `0x0b010808` |
| 16 | `0x081145e0` | `0x081145f0` | `0x08114a10` | 7 B | `sound_effect_alt_stream_16` | `0x0b010808` |
| 17 | `0x08114604` | `0x08114614` | `0x08114a17` | 7 B | `sound_effect_alt_stream_17` | `0x0b010808` |
| 18 | `0x08114628` | `0x08114638` | `0x08114a1e` | 7 B | `sound_effect_alt_stream_18` | `0x0b010808` |
| 19 | `0x0811464c` | `0x0811465c` | `0x08114a25` | 7 B | `sound_effect_alt_stream_19` | `0x0b010808` |
| 20 | `0x08114670` | `0x08114680` | `0x08114a2c` | 7 B | `sound_effect_alt_stream_20` | `0x0b010808` |
| 21 | `0x08114694` | `0x081146a4` | `0x08114a33` | 7 B | `sound_effect_alt_stream_21` | `0x0b010808` |
| 22 | `0x081146b8` | `0x081146c8` | `0x08114a3a` | 7 B | `sound_effect_alt_stream_22` | `0x0b010808` |
| 23 | `0x081146dc` | `0x081146ec` | `0x08114a41` | 7 B | `sound_effect_alt_stream_23` | `0x0b010808` |
| 24 | `0x08114700` | `0x08114710` | `0x08114a48` | 7 B | `sound_effect_alt_stream_24` | `0x0b010808` |
| 25 | `0x08114724` | `0x08114734` | `0x08114a4f` | 7 B | `sound_effect_alt_stream_25` | `0x0b010808` |
| 26 | `0x08114748` | `0x08114758` | `0x08114a56` | 7 B | `sound_effect_alt_stream_26` | `0x0b010808` |
| 27 | `0x0811476c` | `0x0811477c` | `0x08114a5d` | 7 B | `sound_effect_alt_stream_27` | `0x0b020808` |
| 28 | `0x08114790` | `0x081147a0` | `0x08114a64` | 7 B | `sound_effect_alt_stream_28` | `0x0b010808` |
| 29 | `0x081147b4` | `0x081147c4` | `0x08114a6b` | 7 B | `sound_effect_alt_stream_29` | `0x0b020808` |
| 30 | `0x081147d8` | `0x081147e8` | `0x08114a72` | 7 B | `sound_effect_alt_stream_30` | `0x0b010808` |
| 31 | `0x081147fc` | `0x0811480c` | `0x08114a79` | 7 B | `sound_effect_alt_stream_31` | `0x0b010808` |
| 32 | `0x08114820` | `0x08114830` | `0x08114a80` | 7 B | `sound_effect_alt_stream_32` | `0x0b010808` |
| 33 | `0x08114844` | `0x08114858` | `0x08114923` | 7 B | `sound_effect_alt_stream_33` | `0x0b010408` |
| 34 | `0x08114868` | `0x08114878` | `0x0811492a` | 7 B | `sound_effect_alt_stream_34` | `0x0b010808` |
| 35 | `0x0811488c` | `0x0811489c` | `0x08114931` | 9 B | `sound_effect_alt_stream_35` | `0x0b010808` |
| 36 | `0x081148b0` | `0x081148c4` | `0x0811491c` | 7 B | `sound_effect_alt_stream_36` | `0x0b010408` |
| 37 | `0x081148d4` | `0x081148e0` | `0x0811493a` | 44 B | `sound_effect_alt_stream_37` | `0x10011008` |
| 38 | `0x081148f8` | `0x081148fc` | `0x08114966` | 58 B | `sound_effect_alt_stream_38` | `0x10014008` |

39 个目标全唯一，21 个偶数位址和 18 个奇数位址。奇数表示 byte stream 首字节恰未对齐，Ghidra DATA 目标与 GAS 符号保存原值。每条流的最后一字节是序列解释器终止命令 `0xff`。最后一个流到 `0x08114a87` 前结束，目录前另有 9 B 零对齐。

### 备用采样头指针

| 目录索引 | 指针槽 | 原 ROM 目标 | 等值 GAS 表达式 |
|---:|---|---|---|
| 0 | `0x08114a90` | `0x08114b20` | `sound_sample_bank_alt` |
| 1 | `0x08114a94` | `0x081176bc` | `sound_sample_bank_alt + 0x2b9c` |
| 2 | `0x08114a98` | `0x0811c8b8` | `sound_sample_bank_alt + 0x7d98` |
| 3 | `0x08114a9c` | `0x08120774` | `sound_sample_bank_alt + 0xbc54` |
| 4 | `0x08114aa0` | `0x08122dc4` | `sound_sample_bank_alt + 0xe2a4` |
| 5 | `0x08114aa4` | `0x081266d8` | `sound_sample_bank_alt + 0x11bb8` |
| 6 | `0x08114aa8` | `0x08129360` | `sound_sample_bank_alt + 0x14840` |
| 7 | `0x08114aac` | `0x0812b14c` | `sound_sample_bank_alt + 0x1662c` |
| 8 | `0x08114ab0` | `0x0812bdec` | `sound_sample_bank_alt + 0x172cc` |
| 9 | `0x08114ab4` | `0x0812ebd0` | `sound_sample_bank_alt + 0x1a0b0` |
| 10 | `0x08114ab8` | `0x08130d84` | `sound_sample_bank_alt + 0x1c264` |
| 11 | `0x08114abc` | `0x081341a8` | `sound_sample_bank_alt + 0x1f688` |
| 12 | `0x08114ac0` | `0x08137924` | `sound_sample_bank_alt + 0x22e04` |
| 13 | `0x08114ac4` | `0x0813abf0` | `sound_sample_bank_alt + 0x260d0` |
| 14 | `0x08114ac8` | `0x0813e98c` | `sound_sample_bank_alt + 0x29e6c` |
| 15 | `0x08114acc` | `0x081407c8` | `sound_sample_bank_alt + 0x2bca8` |
| 16 | `0x08114ad0` | `0x08146a90` | `sound_sample_bank_alt + 0x31f70` |
| 17 | `0x08114ad4` | `0x0814bbb0` | `sound_sample_bank_alt + 0x37090` |
| 18 | `0x08114ad8` | `0x0814d340` | `sound_sample_bank_alt + 0x38820` |
| 19 | `0x08114adc` | `0x08150524` | `sound_sample_bank_alt + 0x3ba04` |
| 20 | `0x08114ae0` | `0x081547d4` | `sound_sample_bank_alt + 0x3fcb4` |
| 21 | `0x08114ae4` | `0x08155ad0` | `sound_sample_bank_alt + 0x40fb0` |
| 22 | `0x08114ae8` | `0x08157c0c` | `sound_sample_bank_alt + 0x430ec` |
| 23 | `0x08114aec` | `0x08161a8c` | `sound_sample_bank_alt + 0x4cf6c` |
| 24 | `0x08114af0` | `0x0816a21c` | `sound_sample_bank_alt + 0x556fc` |
| 25 | `0x08114af4` | `0x0816a720` | `sound_sample_bank_alt + 0x55c00` |
| 26 | `0x08114af8` | `0x0816be64` | `sound_sample_bank_alt + 0x57344` |
| 27 | `0x08114afc` | `0x0816ef20` | `sound_sample_bank_alt + 0x5a400` |
| 28 | `0x08114b00` | `0x081771a0` | `sound_sample_bank_alt + 0x62680` |
| 29 | `0x08114b04` | `0x0817ea50` | `sound_sample_bank_alt + 0x69f30` |
| 30 | `0x08114b08` | `0x08180604` | `sound_sample_bank_alt + 0x6bae4` |
| 31 | `0x08114b0c` | `0x081849c4` | `sound_sample_bank_alt + 0x6fea4` |
| 32 | `0x08114b10` | `0x0818bb70` | `sound_sample_bank_alt + 0x77050` |
| 33 | `0x08114b14` | `0x0818e9a8` | `sound_sample_bank_alt + 0x79e88` |
| 34 | `0x08114b18` | `0x0818ecec` | `sound_sample_bank_alt + 0x7a1cc` |
| 35 | `0x08114b1c` | `0x08190f24` | `sound_sample_bank_alt + 0x7c404` |

36 个 Ghidra DATA 目标使用各自的完整原地址。`sound_sample_bank_alt` 仅在第一项指向的 `0x08114b20` 取代自动名 `DAT_08114b20`。其余等值 GAS 表达式使用表头基址与偏移，后续样本头及载荷保持原布局。

### 注释 (R5)

| 数据地址 | ASCII 前置注释 |
|---|---|
| `0x081143a0` | Alternate channel-3 wave-data base and 39 sound-effect descriptors of 0x24 bytes. Each descriptor has eight stream pointer slots and one packed settings word. |
| `0x0811491c` | Start of the alternate sound-effect byte streams. Pointer values address individual bytes. |
| `0x08114a90` | Thirty-six alternate ROM sample header pointers. Entries address the sample header ahead of its local ROM payload. |

## 原位 carve (R7)

`inline_data` 在 Ghidra 为 `[0x081143a0,0x0811491c)` 建立 351 个原址 u32 数据，原值由 ROM 全段核对。39 个 `inline_blobs` 是跨度经原 ROM 与对应流引用同时核验的定长字节数组。源文件按对象名及原偏移输出 `.incbin "roms/2343.gba", <offset>, <length>`，字节始终来自用户本地原 ROM。记录内部和目录的数据指针以等值 `.word` 表达。9 B 原零段单独输出 `.zero 0x9`。段内数据原位结构化，另在右端样本库首址接通共享基址标签。

## 函数改名、disasm、新增常量与 §5.1 登记

均无。

## 消费者证据 (R6)

- high。`asm/23_sound_cardlist_libc.s` L7400..7438 的 `write_wave_pattern_to_ch3` 在 instrument bit 7 置位时选 `0x081143a0`，以 `16*(16*(instrument & 0x7f)+slot)` 作为源偏移，向 WAVE_RAM 复制四个 32 位 word。根符号继续支持该消费者。证据说明同址也用于 16 B 波形读取，段内记录结构来自另一条使用同根的有证据路径。
- high。`allocate_sound_request_channels` 在 `0x0810cb14..0x0810cb26` 取 ID 低 12 位后乘 36，再读记录 +0x20。`0x0810ccf0..0x0810ccfa` 对数据流选槽字节乘四，取记录前 8 个 word 中的相应指针，并存到声道流指针。`stage_sound_request_if_priority_at_least_pending` 在 `0x0810d260..0x0810d284` 从同址同跨度的 +0x20 取低字节比较优先级。`tick_sound_channel_sequence` 对当前位置按字节解释，并在 `0x0810bb72..0x0810bb7c` 比较 `0xff`、检查返回流指针，或继续结束声道路径。因此描述记录字段为数据流指针和末尾参数，其中末尾低字节有优先级语义，其他位继续保留原值。
- high。`0x0810c9c0..0x0810c9d4` 的输出设置、`init_sound_channel_playback_slot` 在 `0x0810d6c2..0x0810d6d4` 的初始化，以及混音 ARM 段 `0x0810e1d0..0x0810e1e4` 的回绕都按四字节索引备用采样目录。初始化从样本头 +0 读频率量，+4 读长度，数据自 +0xc 起；回绕同时用到 +8。目录目标严格递增且 4 B 对齐，前 35 对符合 `align4(header+12+length)`，最后一项首址 `0x08190f24`、原长度 `0x3246`、载荷止于 `0x08194176`。本段结束在第一个样本头开始处 `0x08114b20`，采样负载后段另行核对。

## 求助

无。
