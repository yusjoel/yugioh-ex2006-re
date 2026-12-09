# Ghidra 落地脚本编写与验收

本文件保存命名、标签、引用、常量、注释和反汇编脚本的编写方法。`tools/ghidra-labeling/` 只维护通用工具；每段、每批的执行脚本放在 `output/ghidra-runs/<任务>/`，完成后可清理。

## 保存什么

- 当前 Ghidra `.gpr`、完整 `.rep` 和最近两份完整备份保存已确认的工程状态。备份和恢复必须在所有访问该工程的 JVM 退出后进行。
- 提交结构化汇编、常量、命名 CSV、ASCII plate、proposal/review 和进度记录，记录具体地址、原始值、目标符号、证据和验收结果。
- 不再向 `tools/ghidra-labeling/` 累积 `Refine*`、`Annotate*`、固定批次 rename 等执行脚本或巨型登记表。经实际复用证明有必要的能力再提炼为通用工具。
- 2026-12-09 退役的脚本可从 Git 提交 `14b9f5eb` 查看。历史文档保留当时的路径作为追溯记录。部分旧脚本依赖已删除、未入库的 `output/` 控制器或快照，不能保证仅凭这些脚本重放整个工程；恢复以完整工程备份为准。

## 前置检查

1. 从 `LOCAL.md` 读取本机路径；`GHIDRA_HOME` 可覆盖 Ghidra 目录。Ghidra 12 需要 Java 21 或更新版本。启动前确认没有其他 JVM 正在打开同一工程。
2. 写入前备份完整 `.rep`，保留对应 `.gpr`。保存本次源码状态和原 ROM SHA1：`9689337d6aac1ce9699ab60aac73fc2cfdccad9b`，大小 `0x02000000`。
3. 将评审通过的计划转换为显式数据表，包含地址、预期原始字节、预期旧名和新值。检查所有条目后才能执行第一项写入；任何不符均终止，不能漏项后继续宣布成功。
4. `.py` 首部必须有 `#@runtime Jython`，语法兼容 Jython 2.7。Python 3 分析工具与 Jython 工程脚本分开。传给 Ghidra 的 EOL/plate 文本全部 ASCII；中文解释写在文档。

## 最小可运行模板：函数重命名

下例默认只检查。`PLAN` 必须由已通过的 proposal 填入；空计划报错。按函数入口查找，旧名和目标名均检查，不以 `getFunctionContaining` 代替入口检查。生产脚本同时绑定计划、proposal/review 和相关源码的哈希，防止执行过期计划。

<!-- ghidra-template:start -->
```python
#@runtime Jython
# -*- coding: ascii -*-
import hashlib
import os
import re
from jarray import zeros
from ghidra.program.model.symbol import SourceType

PLAN = []  # (address, expected_hex, expected_name, desired_name)
ROM_SHA1 = "9689337d6aac1ce9699ab60aac73fc2cfdccad9b"

def fail(message):
    raise RuntimeError(message)

def main():
    args = list(getScriptArgs())
    if len(args) > 1:
        fail("Expected one mode: check, dry or apply")
    mode = args[0] if args else "check"
    if mode not in ("check", "dry", "apply"):
        fail("Unknown mode: " + mode)
    if not PLAN:
        fail("Empty reviewed plan")
    root = os.environ.get("REPO_ROOT")
    if not root or currentProgram.getName() != "2343.gba":
        fail("Unexpected repository or Program")
    with open(os.path.join(root, "roms", "2343.gba"), "rb") as source:
        rom = source.read()
    if len(rom) != 0x02000000 or hashlib.sha1(rom).hexdigest() != ROM_SHA1:
        fail("Original ROM mismatch")
    ready = []
    entries, names = set(), set()
    symbols = currentProgram.getSymbolTable()
    for value, expected_hex, old_name, new_name in PLAN:
        if value in entries or new_name in names:
            fail("Duplicate plan entry or target name")
        entries.add(value)
        names.add(new_name)
        if not re.match(r"^[a-z][a-z0-9_]+$", new_name):
            fail("Invalid function name")
        expected = expected_hex.decode("hex")
        offset = value - 0x08000000
        if not expected or offset < 0 or rom[offset:offset + len(expected)] != expected:
            fail("Plan bytes differ from original ROM")
        address = toAddr(value)
        data = zeros(len(expected), "b")
        count = currentProgram.getMemory().getBytes(address, data)
        actual = "".join(chr(int(b) & 255) for b in data)
        if count != len(expected) or actual != expected:
            fail("Program bytes differ from reviewed plan")
        function = getFunctionAt(address)
        if function is None or function.getName() not in (old_name, new_name):
            fail("Function entry or old name mismatch")
        for symbol in symbols.getGlobalSymbols(new_name):
            if symbol.getAddress() != address:
                fail("Target name already exists at another address")
        ready.append((function, new_name))
    if mode != "apply":
        print("[PASS] checked=%d Program_writes=0" % len(ready))
        return
    transaction = currentProgram.startTransaction("Apply reviewed function names")
    success = False
    changed = 0
    try:
        for function, name in ready:
            if function.getName() != name:
                function.setName(name, SourceType.USER_DEFINED)
                changed += 1
            if function.getName() != name:
                fail("Readback mismatch")
        success = True
    finally:
        currentProgram.endTransaction(transaction, success)
    print("[PASS] checked=%d changed=%d" % (len(ready), changed))

main()
```
<!-- ghidra-template:end -->

脚本应输出计划数、检查数、实际改动数和回读结果。默认 `check`/`dry` 分支不得调用 setter、创建引用/类型或开启写事务。`apply` 对已达到目标的条目保持幂等；异常回滚本次事务，失败时不更新完成记录。若修改了其他 Program 属性，还需逐项检查对应旧值及回读结果。

## 扩展操作

下列 API 片段放进经过完整预检的事务内，不能作为不带前置检查的批处理循环：

| 操作 | API 与必须核对的内容 |
|---|---|
| 数据标签 | `createLabel(address, name, True, SourceType.USER_DEFINED)`；检查同名异址、旧主符号、已有别名，保留无关符号 |
| 单槽常量 | `getEquateTable().createEquate(name, value)`、`equate.addReference(slot, operand_index)`；先读指令操作数，复用现有同名同值常量，同名异值终止；不全局替换相同立即数 |
| 数据引用 | `getReferenceManager().addMemoryReference(slot, target, RefType.DATA, SourceType.USER_DEFINED, operand_index)`；检查槽原始值、引用类型和操作数索引；设置主引用前确认不会抹掉有效引用 |
| EOL/plate | `getListing().getCodeUnitAt(address).setComment(CodeUnit.EOL_COMMENT, text)`（或 `PLATE_COMMENT`）；检查 code unit 存在、旧文本、ASCII 和回读一致 |
| 参数签名 | `ParameterImpl(name, datatype, currentProgram)`、`function.replaceParameters(Function.FunctionUpdateType.DYNAMIC_STORAGE_FORMAL_PARAMS, True, SourceType.USER_DEFINED, *parameters)`；根据实际 ABI 检查返回类型、参数和存储；不要把纯标签推断当签名依据 |
| 误标代码 | 先核对精确范围、原始字节、调用/跳转消费者；清理该范围数据后设置 TMode，再逐目标应用 `DisassembleCommand`；明确函数边界和返回路径，不反汇编整个未知数据块 |

反汇编可参考仍保留的 `DisassembleHiddenFuncs.py` 实现。THUMB 地址引用须区分“ROM 原值”和“实际入口”：ROM 槽若为 `address | 1`，carve 输出 `.word function + 1`。不可对所有数据指针统一清 bit 0。`+1` 是汇编表达式，不能成为 Ghidra/GAS 符号名的一部分。

批量函数命名优先用 `RenameFromCSV.py dry` 预览、`RenameFromCSV.py` 写入；它固定读取 `doc/dev/naming-proposals.csv` 的 name 列和 `doc/dev/eval/<addr>.plate.txt`，不接受自定义 CSV/plate 路径。必须先核对将会改变的全集。CSV/plate 留作评审结果，不恢复历史 Python 巨型元组登记方式。IWRAM/EWRAM 标签需要同步 `constants/iwram.inc`、`constants/ewram.inc`，不由 ROM 标签导出器负责。

## 执行与验收

`ghidra-run-script.bat` 支持通用工具 basename、仓库相对路径和绝对路径，向脚本设置 `REPO_ROOT`。临时脚本不能按自身的三层父目录猜仓库根目录。以下命令从仓库根目录运行：

```bat
tools\asm-regen\ghidra-run-script.bat --read-only output\ghidra-runs\TASK\apply.py check
rem 检查日志和条目数，备份完整工程后再写入
tools\asm-regen\ghidra-run-script.bat output\ghidra-runs\TASK\apply.py apply
```

`--read-only` 阻止工程保存，脚本本身仍必须保证检查模式没有 setter。旧通用工具的参数各不相同，不能假设都支持 `dry`。驱动传递 headless 退出码，但 Ghidra 脚本报错未必导致进程非零退出；还必须检查脚本成功标记、执行条目数和导出/回读产物，不以 `Save succeeded` 单独判定任务通过。

写入后按以下顺序同步，具体导出参数见 [构建流水线](build-pipeline.md)：

1. 重导出 Ghidra listing，清除已有 `.arm`/`.thumb` 行，用 `python tools/asm-regen/inject_modes.py asm/all.s.raw.nomode asm/all.s` 的显式输入/输出进行 GAS 规范化，再运行 `split_all_s.py`。先让源码中的新标签生效。
2. 只读导出 ROM 标签候选，再由验证器进行隔离构建和整 ROM 检查；只有通过后才使用 `--apply` 覆盖正式常量：

```bat
tools\asm-regen\ghidra-run-script.bat --read-only ExportRomLabelsToInc.py --output output\rom-labels-candidate.inc
python tools\asm-regen\verify_rom_labels.py output\rom-labels-candidate.inc --apply
```

候选快照必须与当前源码、ROM 和工具一致。导出器过滤源码已定义标签、非法符号和同名异值，不能绕过候选准入直接写 `constants/rom_data.inc`。

3. `python tools/rom-export/export_all.py` 准备资源，`set NOPAUSE=1` 后运行 `build.bat`。对 `roms/2343.gba` 与 `output/2343.gba` 执行 `fc /b`，同时检查长度和 SHA1。完整 round-trip 用 `clean-all.bat` → `build-all.bat`，要求五目录基线完整且没有跳过步骤。
4. 命名变化时只读导出 `ExportFunctionInventory.py`，运行 `sync_ghidra_names_to_proposals.py`；按需要导出注释、调用图和标签引用。提交结构化源码与评审证据；只有当前用户已授权时才提交。
5. 验证失败立即停止；所有 JVM 退出后从完整备份恢复 `.rep`，并恢复本任务源码改动。保留失败偏移和原因供修复，不能把失败任务记作完成。

四份最终人工校对字符表仅作为输入。不得运行历史建表脚本，也不得从 OCR 结果、卡名参考 CSV 或其他候选资料重建字符表。
