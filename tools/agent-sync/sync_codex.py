"""把 Claude 侧代理配置同步为 Codex 侧（Claude 为唯一编辑源）。

  .claude/agents/<name>.md        -> .codex/agents/<name>.toml
  .claude/skills/<name>/SKILL.md  -> .agents/skills/<name>/SKILL.md
  CLAUDE.md                       -> AGENTS.md

正文只做路径/文件名映射，规则内容保持逐字一致。Claude 前置元数据中的
tools / model 在 Codex 侧没有等价项，不输出（Codex 子代理继承父会话模型）。

用法:
  python tools/agent-sync/sync_codex.py           # 写出
  python tools/agent-sync/sync_codex.py --check   # 只比对, 有差异退出码 1
"""
import json, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MARK = "由 tools/agent-sync/sync_codex.py 从 {src} 生成，请改源文件后重新同步"


def to_codex(text: str) -> str:
    text = re.sub(r"\.claude/agents/([^\s`'\"|)]*?)\.md", r".codex/agents/\1.toml", text)
    text = text.replace(".claude/agents/", ".codex/agents/")
    text = text.replace(".claude/skills/", ".agents/skills/")
    text = text.replace("CLAUDE.md", "AGENTS.md")
    text = text.replace("Claude Code (claude.ai/code)", "Codex")
    return text


def split_front(text: str):
    m = re.match(r"^---\n(.*?)\n---\n(.*)$", text, re.S)
    if not m:
        raise ValueError("缺少前置元数据")
    front = {}
    for ln in m.group(1).splitlines():
        k, _, v = ln.partition(":")
        front[k.strip()] = v.strip()
    return front, m.group(1), m.group(2)


def toml_basic(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def build_agent(src: Path) -> str:
    front, _, body = split_front(src.read_text(encoding="utf-8"))
    body = to_codex(body).lstrip("\n")
    if "'''" in body:
        raise ValueError(f"{src} 正文含 ''' 无法写成 TOML 字面多行串")
    if not body.endswith("\n"):
        body += "\n"
    return (f"# {MARK.format(src=src.relative_to(ROOT).as_posix())}\n"
            f"name = {toml_basic(front['name'])}\n"
            f"description = {toml_basic(to_codex(front['description']))}\n"
            f"developer_instructions = '''\n{body}'''\n")


def build_skill(src: Path) -> str:
    _, front_raw, body = split_front(src.read_text(encoding="utf-8"))
    mark = f"<!-- {MARK.format(src=src.relative_to(ROOT).as_posix())} -->\n"
    return f"---\n{to_codex(front_raw)}\n---\n{mark}{to_codex(body)}"


def build_rules(src: Path) -> str:
    text = to_codex(src.read_text(encoding="utf-8"))
    head, _, rest = text.partition("\n")
    return f"{head}\n\n<!-- {MARK.format(src=src.name)} -->\n{rest}"


def plan():
    out = {}
    for src in sorted((ROOT / ".claude/agents").glob("*.md")):
        out[ROOT / ".codex/agents" / f"{src.stem}.toml"] = build_agent(src)
    for src in sorted((ROOT / ".claude/skills").glob("*/SKILL.md")):
        out[ROOT / ".agents/skills" / src.parent.name / "SKILL.md"] = build_skill(src)
    out[ROOT / "AGENTS.md"] = build_rules(ROOT / "CLAUDE.md")
    return out


def main():
    check = "--check" in sys.argv
    files = plan()
    expected = set(files)
    stale = [p for d, pat in ((".codex/agents", "*.toml"), (".agents/skills", "*/SKILL.md"))
             for p in (ROOT / d).glob(pat) if p not in expected]
    diff = [p for p, t in files.items()
            if not p.exists() or p.read_text(encoding="utf-8") != t]
    leftover = [p for p, t in files.items()
                if any(".claude" in ln for ln in t.splitlines() if "sync_codex.py" not in ln)]
    for p in leftover:
        print(f"[warn] 仍含 .claude 字样: {p.relative_to(ROOT).as_posix()}")
    for p in stale:
        print(f"[stale] 无对应 Claude 源: {p.relative_to(ROOT).as_posix()}")
    for p in diff:
        print(f"[{'diff' if check else 'write'}] {p.relative_to(ROOT).as_posix()}")
        if not check:
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(files[p], encoding="utf-8", newline="\n")
    if check and (diff or stale):
        sys.exit(1)
    print(f"共 {len(files)} 个目标, {len(diff)} 个{'不一致' if check else '已更新'}, {len(stale)} 个孤立")


if __name__ == "__main__":
    main()
