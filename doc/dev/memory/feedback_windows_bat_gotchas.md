---
name: windows-bat-gotchas
description: Windows .bat 编辑两个坑 — Write 工具 LF 致 cmd 解析崩 + call x.bat 不搜 cwd
type: feedback
originSessionId: 76697bae-706b-4319-ba6d-af4adf785ef5
---
写或改 Windows .bat 文件时两个必看的坑。

**坑 1: Write 工具产 LF-only 行尾，cmd.exe 需要 CRLF**

写完 .bat 后必须 `unix2dos file.bat` 转 CRLF。否则 cmd 把多行当一行解析，报 cryptic 错误如 `'fs-decomp' is not recognized as an internal or external command`（其实是 `fs-decompressed` 被截断）、`'exist' is not recognized`、`'盘符' is not recognized` 等。

**Why:** Write 工具默认产 Unix 行尾。`file *.bat` 可验证（`with CRLF line terminators` 才正常）。Edit 工具会保留原行尾（不会破坏 CRLF），但新建文件必须显式转换。

**How to apply:** 任何 `Write` 创建的 .bat 文件，立即 `unix2dos file.bat`。或先用 Edit 在已有 CRLF 文件上改。验证：`file file.bat` 看是否 `with CRLF line terminators`。

---

**坑 2: `call x.bat` 不搜 cwd（Windows 默认安全策略）**

一个 .bat 调另一个同目录 .bat 时，`call clean.bat` 会报 `'clean.bat' is not recognized`，即使 cwd 就是脚本所在目录。`move data temp\` 这类相对路径还是工作的，因为它们是 builtin 命令的参数；但 `call`（和直接执行命令）会走 PATH 搜索，PATH 默认不含 `.`。

**Why:** Windows NT cmd 出于安全考虑（防 cwd 中放恶意 .exe）默认 `NoDefaultCurrentDirectoryInExePath` 行为。已存的 `build.bat` 调 `python tools\xxx.py` 没问题是因为 python 在 PATH 里。

**How to apply:** .bat 调同目录其他 .bat 用 `call "%~dp0other.bat"`（`%~dp0` = 当前脚本所在 drive+path，含尾斜杠）。不要用 `call .\other.bat`（需 cwd 正确）也不要用纯 `call other.bat`（PATH 搜索失败）。
