---
name: ROM 内泄露字符串命名法
description: ASCII 源文件名 / assert 信息是"免费的"函数命名指纹
type: feedback
originSessionId: b01ce551-02c6-43cd-9109-0cc4a851fdf9
---
Yu-Gi-Oh EX2006 ROM 里有大量**未 strip 的调试信息**：
- `"GL/GL_Common.c"` @ ROM `0x09E398DC`（GameLib Common 源文件名）
- `"bright >= -16 && bright <= 16"` @ `0x09E398EC`（`gl_set_brightness` 的 assert）
- `"anmID < IG2D_GetAnmSequencesCount(pThis->pAnimBank[anmID])"` @ `0x09E3B434`（NNS NITRO g2d 库）
- FS 路径内联串块（例：`0x09E3B360..0x09E3B434` 是 name_input 的 7 个 FS 路径）

**Why**: 这些字符串是**免费**的命名锚——不用反汇编函数，直接 grep ASCII 就能拿到原作者/原库名（"GL_*" 前缀确认是游戏自己的 Graphics Library；"IG2D" 确认 NITRO SDK 链接；源文件名段进一步暗示模块边界）。

**How to apply**: 开始逆向任何新模块前，先做两件事：
1. `grep -aE "[A-Za-z_/]{4,}\.c"` ROM → 提取源文件名，划模块边界
2. `grep -a "[a-zA-Z_]+ [<>=!]+ "` ROM → 提取 assert 条件，反向函数签名
3. 对已定位的函数，去其字面量池附近扫 ASCII，找 8~12 字节内紧邻的 `"xxx.c"` → 该函数大概率来自 xxx 模块

配合"内联路径字符串块"方法论（见 `doc/analysis/name-input-page-location.md` §5）：任何 FS 加载页面，其所有 fs_load 调用参数（完整路径字符串）都**集中内联**在代码 data 区的连续 block 里，grep `"pagename/"` 即可枚举该页加载的全部文件，根本不需要反推 FID 索引。

**Sub-pattern: caller assert → callee parameter names** (confirmed 2026-05-02, scope=0x08014ea0):
当 callee 是无名叶子工具函数时，直接看**调用方 (caller)** 的 assert 字面量——`assert("pSrc")` / `assert("pKey")` 直接泄露了调用方用来传入该函数的局部变量名，相当于免费的参数签名。方法：grep caller 函数体附近 ASCII；`assert("<identifier>")` 形式的字面量即为参数名锚。这比反汇编 callee 本身更快定位参数语义。
