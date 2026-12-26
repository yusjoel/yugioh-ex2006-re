# Refine Review · F24-Seg-6

范围 `[0x081128a8,0x08112db0)`。定稿提案 SHA256 `c85687337587d3d12facdad2b8a3f8e7776cb95494bd5fb018be65f544169d17`。机器计划 SHA256 `761f8107eb8ae187f62decaa690fca655c8f7da83d11315fbb1b862b141ab319`。四块复扫清单 SHA256 `cd556352605e8d769cb3ab8aef37ecb4e33638ff537989f0eb5c7483488180aa`。

## 核验（C1–C13）

| 项 | 检查 | 结果 | 独立证据 |
|---|---|---|---|
| C1 | 地址序 | ✅ | 路线图、总进度、CSV 及连续源地址吻合。由 `081128a8 _swiwrite` 起覆盖 19 个函数，下一个入口是 `08112db0 __unpack_d`。1,288 B 源指令、数据和对齐均匹配原 ROM。 |
| C2 | 原始块归宿 | ✅ | 两处 `ROM_INCBIN` 加两处 `.byte` 共 108 B，与原始清单一致，逐块进入 §5.1。用 devkitARM 复核块中 Thumb 入口及前置函数返回边界。 |
| C3 | 引用分类 | ✅ | 四组显式 `--block --expect-zero` 退出 0。独立比对导出指令的 B/BL 分支目标、源码名引用、ROM 4 B 与 2 B 对齐的 raw 和 Thumb 位，四块均无入边。非对齐位形见下方。 |
| C4 | ROM 字面量 | ✅ | 25 个池槽的 16 种原值与原 ROM 小端字一致。提案表的源行、旧名、类别、新名、表达式逐项匹配冻结计划。 |
| C5 | 常量及表复用 | ✅ | 复用 6 个已有符号，涵盖宿主句柄表、errno 暂存槽、默认 reent 指针、binary64 零字、正规指数下限和高字小数掩码。检查了 9 个新定义的同值候选。`0xfff00000` 此处保留符号和指数位，已有等值常量用于算术指数调整。 |
| C6 | 名称碰撞 | ✅ | 25 个池槽新名和三个改名满足 `^[a-z][a-z0-9_]+$`。38 个新定义均唯一，与当前源码名称无碰撞。 |
| C7 | USER 标签与 DATA 引用 | ✅ | 12 个 REF 到计划中的 USER DATA 目标，12 个 GAS pin 逐项等值。新增两处 IWRAM 标签和一个 ROM 标签。实际工程只读检查通过 28 项标签、三项改名及 45 条注释。 |
| C8 | 现名 | ✅ | 19 份段内 plate 和一份段外 `__smakebuf` plate 与最终计划逐字一致。段外调用说明指向修正后的 `fstat_fd_reentrant`。 |
| C9 | ASCII | ✅ | 20 份 plate 和 25 条 EOL 均为 ASCII。 |
| C10 | carve 字节 | ✅ | `09e587b0..09e587d1` 的 32 B 正文加 NUL 与独立预演组装字节及原 ROM 相等。预演只替换原 incbin 行，`09e587d1..09e587d4` 的三个零字节接回原址。全 ROM 唯一入值是 `08112a88 → 09e587b0`。 |
| C11 | 函数命名 | ✅ | 三项内部改名分别有一条 BL 入边。全 ROM 核对三个入口的 raw 与 Thumb 位均无数据指针。两个 fstat 入口的实参、写入和调用者检查均闭合。 |
| C12 | 消费者 | ✅ | 核实了宿主写入与句柄位置、堆 break 和诊断、fstat 的字符设备标志、SYS_EXIT 原原因码及 binary64 正规舍入与次正规右移。提案列有源行与置信度。 |
| C13 | 自动名覆盖 | ✅ | 25 个 DAT 池槽全覆盖，EQ 13、REF 12。 |

## §5.1 复扫

| 原始范围（右端不含） | 结果 | 前置边界及块内入口 |
|---|---|---|
| `081129b6..081129cc` | ZERO | `081129b4` 已返回。两字节对齐后 `081129b8` 进入 open 包装，调用 `_swiopen` 和 `handle_semihost_io_result`，末尾 `081129ca` 以 `bx r3` 返回。 |
| `08112a0c..08112a50` | ZERO | `08112a0a` 已返回。两份 `SYS_EXIT` 桩分别入口 `08112a0c`、`08112a2c`，各取本地原因码 `0x20026`。`08112a4c` 的叶子返回 1。 |
| `08112a96..08112aa4` | ZERO | `08112a94` 已返回。`08112a98` 的叶子返回 −1，`08112aa0` 为单条 `bx lr`，其余为零对齐。 |
| `08112c04..08112c08` | ZERO | `08112c02` 已返回。块中有一条 `bx lr` 及两字节对齐。 |

逐字节复查只有图块中的非对齐位形 `08a1c39d → 08112a0c`。`data/card-image-tiles.s:1108` 的 `tb1102.bin` 与从 `08a1bcc0` 起的 4,800 B ROM 全等，这四字节位于 6bpp 像素数据的偏移 `0x6dd`。

## 消费者核对

- `081113f0..081113f8` 传入 `(reent, fd, stat*)`。`08112bb8..08112bc2` 转交 `(fd, stat*)`，`08112a90` 写 `stat+4=0x2000`。返回后 `08111414..08111424` 检查 `mode & 0xf000`，识别字符设备。实际关闭链从 `__sclose` 经 `close_fd_reentrant`、`close_with_semihost_errno` 进入 `_swiclose`，最终执行 `SYS_CLOSE`。
- `08112a54..08112a7c` 确认 break 槽及初始地址，越过栈指针时向 fd 1 写出 32 B 再调用 `abort`。`08112bea..08112bf0` 发送的实际原因码为 `ADP_Stopped_StepComplete (0x20022)`。块内两份未被引用的退出桩各用 `ADP_Stopped_ApplicationExit (0x20026)`。[Arm semihosting ABI §6.5](https://github.com/ARM-software/abi-aa/blob/main/semihosting/semihosting.rst#sys_exit-0x18)
- `08112ce0..08112cec` 的次正规路径右移后直接汇入字段组装。`08112d08..08112d36` 的正规路径根据保护位选择加数，半途情形检查奇偶，随后判断进位并移去 8 位。`08112d8c..08112d96` 将 binary64 高 word 放入 r0，低 word 放入 r1。

## 最终状态：PASS

## Reviewer Verdict: F24-Seg-6 = PASS

## 落地验收（2026-12-26）

- Ghidra 完整备份后写入并回读 25 个池槽、13 个 equate 和 12 条 USER DATA 引用。核对 3 个函数改名并同步命名 CSV。同步 19 份计划内 plate。
- 复核 33 B 诊断字符串及其余 3 B 尾部，确保结构化边界与原 ROM 一致。
- 逐块显式执行 `--expect-zero`，四处原始块共 108 B 都返回 ZERO，已登记至模块 §5.1。
- ROM 标签候选通过隔离构建，正式资源导出完成 44/44 步。`fc /b` 无差异，共 33,554,432 B，SHA1 `9689337d6aac1ce9699ab60aac73fc2cfdccad9b`。
- `ref_scan.py diff` 残留门与 Git 差异检查均通过。
