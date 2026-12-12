"""细化流程统一引用扫描 (refine-loop 规则 2/3 的唯一判定工具)。

对 ROM_INCBIN 块做全 ROM 入引用扫描，四类来源同时检查:
  BL / B : 已反汇编 bl / b / bcc 指令的解码目标落入块内
  LABEL  : 源码中按名引用块首标签 (bl SUB_x / .word x / b x)
  WORD   : 全 ROM 4 字节对齐小端 word 取值落入块内任意 2 字节对齐地址 (raw 与 |1)
判定:
  REFERENCED   有 BL/B/LABEL、asm .word 命中，或命中已知指针表区 -> 规则 2 必须 disasm/carve
  NEEDS_REVIEW 只有数据区 word 命中 -> 默认按真引用处理; 仅当命中点落在 KNOWN_COMPRESSED
               已登记区间才可排除。新增排除区间须附证据写入下表
  ZERO         无任何命中 -> 才允许登记 §5.1

子命令:
  scan      [--module asm/NN_x.s ...] [--range LO HI] [--block ADDR:SIZE ...] [--expect-zero] [--json OUT]
  snapshot  --range LO HI -o OUT.json          落地前记录段内 ROM_INCBIN 清单
  diff      --range LO HI --snapshot OUT.json  落地后比对; 新增或起止变化的块自动扫描, 存在则退出码 1
地址均可写 0x0804becc 或 ROM 偏移 0x4becc。
"""
import argparse, json, re, struct, sys
from array import array
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BASE = 0x08000000

KNOWN_POINTER_TABLES = [
    (0x09E3F1C4, 0x09E47464, "card effect handler table (rom.s .incbin 0x1E3F1C4; CID + fn_ptr|1 entries)"),
]
KNOWN_COMPRESSED = [
    # (lo, hi, "名称 + 证据")  仅收录已确认的压缩资源区间
]

LINE = re.compile(r"^\s+([a-z.][\w.]*)\b([^@]*)@ (08[0-9a-f]{6}) ([0-9a-f]+)")
INCBIN = re.compile(r"^\s+ROM_INCBIN\s+(0x[0-9a-f]+)\s*,\s*(0x[0-9a-f]+)", re.I)
LABEL = re.compile(r"^([A-Za-z_.$][\w.$]*):")


def addr(s: str) -> int:
    v = int(s, 0)
    return v if v >= BASE else v + BASE


class Asm:
    def __init__(self):
        self.at = {}        # addr -> (mnemonic, operands, enc, module)
        self.incbins = []   # dict(start, size, module, line, label)
        self.operand_text = []  # (module, line, operands) 供按名引用扫描
        lo = hi = None
        for p in sorted((ROOT / "asm").glob("[0-9][0-9]_*.s")):
            prev = None
            for i, ln in enumerate(p.read_text(encoding="utf-8").splitlines(), 1):
                lm = LABEL.match(ln)
                if lm:
                    prev = lm.group(1)
                    continue
                code = ln.split("@", 1)[0]
                im = INCBIN.match(ln)
                if im:
                    self.incbins.append(dict(start=BASE + int(im.group(1), 16), size=int(im.group(2), 16),
                                             module=p.name, line=i, label=prev))
                    prev = None
                    continue
                m = LINE.match(ln)
                if m:
                    a = int(m.group(3), 16)
                    self.at[a] = (m.group(1), m.group(2).strip(), m.group(4), p.name)
                    lo = a if lo is None else min(lo, a)
                    hi = a if hi is None else max(hi, a)
                if code.strip():
                    self.operand_text.append((p.name, i, code))
                    prev = None if m else prev
        self.lo, self.hi = lo, hi + 4

    def branches(self):
        for a, (mn, _, enc, mod) in self.at.items():
            t = None
            if mn == "bl" and len(enc) == 8:
                h1, h2 = int(enc[2:4] + enc[0:2], 16), int(enc[6:8] + enc[4:6], 16)
                if (h1 & 0xF800) == 0xF000 and (h2 & 0xF800) in (0xF800, 0xE800):
                    off = h1 & 0x7FF
                    off -= 0x800 if off & 0x400 else 0
                    t, kind = a + 4 + (off << 12) + ((h2 & 0x7FF) << 1), "BL"
            elif mn.startswith("b") and mn not in ("bl", "bx", "bic", "bics") and len(enc) == 4:
                h = int(enc[2:4] + enc[0:2], 16)
                if (h & 0xF800) == 0xE000:
                    off = h & 0x7FF
                    off -= 0x800 if off & 0x400 else 0
                    t, kind = a + 4 + off * 2, "B"
                elif (h & 0xF000) == 0xD000 and ((h >> 8) & 0xF) < 0xE:
                    off = h & 0xFF
                    off -= 0x100 if off & 0x80 else 0
                    t, kind = a + 4 + off * 2, "B"
            if t is not None:
                yield a, t, kind, mod

    def where(self, loc):
        for lo, hi, name in KNOWN_POINTER_TABLES:
            if lo <= loc < hi:
                return "pointer-table", name
        for lo, hi, name in KNOWN_COMPRESSED:
            if lo <= loc < hi:
                return "compressed", name
        if loc in self.at:
            return ("asm.word" if self.at[loc][0] == ".word" else f"asm:{self.at[loc][0]}"), ""
        if self.lo <= loc < self.hi:
            return "asm-gap", ""
        return "data-region", ""


def word_index(rom):
    w = array("I")
    w.frombytes(rom[: len(rom) // 4 * 4])
    if sys.byteorder != "little":
        w.byteswap()
    idx = {}
    for i, v in enumerate(w):
        if 0x08000000 <= v < 0x08200000:
            idx.setdefault(v & ~1, []).append((BASE + i * 4, v & 1))
    return idx


def scan_blocks(blocks, asm, rom):
    idx = word_index(rom)
    br = list(asm.branches())
    results = []
    for b in blocks:
        s, e = b["start"], b["start"] + b["size"]
        refs = []
        for src, t, kind, mod in br:
            if s <= t < e and not (s <= src < e):
                refs.append(dict(kind=kind, src=hex(src), dst=hex(t), module=mod))
        lab = b.get("label")
        if lab:
            pat = re.compile(rf"(?<![\w.$]){re.escape(lab)}(?![\w.$])")
            for mod, ln, code in asm.operand_text:
                if pat.search(code) and not code.lstrip().startswith(lab + ":"):
                    refs.append(dict(kind="LABEL", src=f"{mod}:{ln}", dst=lab, text=code.strip()[:60]))
        for v in range(s & ~1, e, 2):
            for loc, thumb in idx.get(v, []):
                if s <= loc < e:
                    continue
                where, name = asm.where(loc)
                o = loc - BASE
                ctx = " ".join(f"{x:08x}" for x in struct.unpack_from("<2I", rom, max(0, o - 8)))
                refs.append(dict(kind="WORD", src=hex(loc), dst=hex(v | thumb), where=where, region=name, prev8=ctx))
        strong = [r for r in refs if r["kind"] in ("BL", "B", "LABEL")
                  or r.get("where") in ("asm.word", "pointer-table")]
        review = [r for r in refs if r["kind"] == "WORD" and r["where"] in ("data-region", "asm-gap")]
        verdict = "REFERENCED" if strong else "NEEDS_REVIEW" if review else "ZERO"
        results.append(dict(start=hex(s), size=hex(b["size"]), module=b.get("module"), line=b.get("line"),
                            label=lab, verdict=verdict, refs=refs))
    return results


def report(results):
    for r in results:
        print(f"{r['verdict']:<12} {r['start']} +{r['size']} {r['module'] or ''}:{r['line'] or ''} label={r['label']}")
        for x in r["refs"]:
            if x["kind"] == "WORD":
                extra = f" [{x['region']}]" if x["region"] else ""
                print(f"    WORD  {x['src']} -> {x['dst']}  {x['where']}{extra}  prev8={x['prev8']}")
            elif x["kind"] == "LABEL":
                print(f"    LABEL {x['src']}  {x['text']}")
            else:
                print(f"    {x['kind']:<5} {x['src']} -> {x['dst']}  ({x['module']})")
    n = {k: sum(r["verdict"] == k for r in results) for k in ("REFERENCED", "NEEDS_REVIEW", "ZERO")}
    print(f"blocks={len(results)} " + " ".join(f"{k}={v}" for k, v in n.items()))


def in_range(b, lo, hi):
    return lo is None or (lo <= b["start"] < hi)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("scan")
    s.add_argument("--module", action="append", default=[])
    s.add_argument("--range", nargs=2)
    s.add_argument("--block", action="append", default=[], help="ADDR:SIZE")
    s.add_argument("--expect-zero", action="store_true", help="§5.1 复核: 任一块非 ZERO 则退出码 1")
    s.add_argument("--json")
    sn = sub.add_parser("snapshot")
    sn.add_argument("--range", nargs=2, required=True)
    sn.add_argument("-o", required=True)
    df = sub.add_parser("diff")
    df.add_argument("--range", nargs=2, required=True)
    df.add_argument("--snapshot", required=True)
    df.add_argument("--json")
    a = ap.parse_args()

    asm = Asm()
    lo, hi = (addr(a.range[0]), addr(a.range[1])) if getattr(a, "range", None) else (None, None)

    if a.cmd == "snapshot":
        blocks = [b for b in asm.incbins if in_range(b, lo, hi)]
        Path(a.o).write_text(json.dumps(blocks, indent=1), encoding="utf-8")
        print(f"snapshot: {len(blocks)} ROM_INCBIN in [{lo:#x},{hi:#x}) -> {a.o}")
        return

    rom = (ROOT / "roms/2343.gba").read_bytes()
    if a.cmd == "diff":
        old = {(b["start"], b["size"]) for b in json.loads(Path(a.snapshot).read_text(encoding="utf-8"))}
        now = [b for b in asm.incbins if in_range(b, lo, hi)]
        nowk = {(b["start"], b["size"]) for b in now}
        new = [b for b in now if (b["start"], b["size"]) not in old]
        gone = sorted(old - nowk)
        for st, sz in gone:
            print(f"REMOVED {st:#x} +{sz:#x}")
        if not new:
            print(f"diff: 无新增/变化块 (落地前 {len(old)}, 落地后 {len(now)})")
            return
        print(f"diff: {len(new)} 个新增或起止变化的 ROM_INCBIN, 必须在本段补分类:")
        res = scan_blocks(new, asm, rom)
        report(res)
        if a.json:
            Path(a.json).write_text(json.dumps(res, indent=1), encoding="utf-8")
        sys.exit(1)

    blocks = []
    for spec in a.block:
        st, _, sz = spec.partition(":")
        st = addr(st)
        lab = next((b["label"] for b in asm.incbins if b["start"] == st), None)
        blocks.append(dict(start=st, size=int(sz, 0), module=None, line=None, label=lab))
    if a.module or not a.block:
        mods = {Path(m).name for m in a.module}
        blocks += [b for b in asm.incbins if (not mods or b["module"] in mods) and in_range(b, lo, hi)]
    res = scan_blocks(blocks, asm, rom)
    report(res)
    if a.json:
        Path(a.json).write_text(json.dumps(res, indent=1), encoding="utf-8")
    if a.expect_zero and any(r["verdict"] != "ZERO" for r in res):
        sys.exit(1)


if __name__ == "__main__":
    main()
