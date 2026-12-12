---
name: r7-wrong-callgraph-source-complete_callgraph-used-instead-of-authoritative-ghidra-funcs-callgraph
description: "executor が R7 indeg 判定に enriched complete_callgraph.csv (3 列, indirect edges 含む) を使用し, authoritative ghidra-funcs-callgraph.csv (2 列, direct edges のみ) を無視した。step-table 経由で到達可能な関数は direct indeg=0 (authoritative) だが complete_callgraph では indirect_table 行が存在するため form(b) と誤申告される。R7 indeg 権威ファイルは常に 2 列の ghidra-funcs-callgraph.csv のみ。"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: f35abd73-33b3-40ea-b50d-320727cda4cd
---

## 規則正文

ROM 逆向環境には 2 種類の callgraph CSV が存在する：

| ファイル | 列構造 | 内容 |
|----------|--------|------|
| `temp/ghidra-funcs-callgraph.csv` | 2 列 `caller_addr,callee_addr` | **権威ファイル**：Ghidra 静的解析による直接 `bl` エッジのみ |
| `temp/complete_callgraph.csv` | 3 列 `caller_addr,callee_addr,kind` | エンリッチ版：直接 `bl` + step-table などの間接エッジ (`kind=indirect_table` 等) を含む |

**R7 indeg 判定には必ず 2 列の `ghidra-funcs-callgraph.csv` を使う。`complete_callgraph.csv` は R7 の権威 indeg ソースではない。**

### 正しいワークフロー

```bash
# Step 1: 権威 indeg を確認 (2 列ファイル)
grep ",0x<SELF_ADDR>" temp/ghidra-funcs-callgraph.csv | wc -l
# N > 0 → form(b) N 個の直接 bl caller を列挙。STOP。
# N = 0 → Step 2 へ

# Step 2: fn-ptr / step-table 参照を確認
grep ".word 0x<ADDR+1>" data/ asm/all.s
# 0 hits  → form(c) Sub-type A (dead code / runtime-ptr)
# 1+ hits → form(c) Sub-type B, または named dispatcher hub があれば form(b)
```

### complete_callgraph.csv の正しい使い方

`complete_callgraph.csv` の `indirect_table` 行は **Sub-type B の補足証拠**として使える：

```
R7 caller: form(c) Sub-type B — indeg=0 (authoritative: ghidra-funcs-callgraph.csv, 0 direct bl callers).
  grep `.word 0x<ADDR+1>` in asm/all.s -> 1 hit: step-table at ROM 0x09e495f4
  Supporting: complete_callgraph.csv indirect_table row: 0x<DISPATCHER>,0x<SELF>,indirect_table
  Dispatcher hub: dispatch_pack_card_select_substep (0x080e0fb8)
  Function is NOT dead code; reachable via step-table dispatch.
```

`complete_callgraph.csv` の行は存在する実データであり、捏造ではない。しかし indeg=0 かどうかの**判定ソース**としては使用不可。indeg 判定後の補足証拠として引用するのは合法。

### 間違いのパターン

```
# 誤り: complete_callgraph.csv で N=1 hits → form(b) indeg=1 と申告
CALLEE-COLUMN GREP: grepping callee=0x080dfcb0 -> 1 hit: 0x080e0fb8,0x080dfcb0,indirect_table
R7 caller: form(b) indeg=1 ...
```

`complete_callgraph.csv` の `kind=indirect_table` 行は直接 `bl` ではない。`ghidra-funcs-callgraph.csv` での確認なしに form(b) と申告することは **WRONG-AUTHORITATIVE-SOURCE** エラー。

正しい修正：`ghidra-funcs-callgraph.csv` を確認 → indeg=0 → form(c) Sub-type B（または dispatcher hub が命名済みなら form(b)）。

## Why

**batch#207** (2026-06-03): 0x080d7dbc..0x080dfc74 の 20 関数について executor は `complete_callgraph.csv` の `indirect_table` 行を根拠に全 20 関数を form(b) indeg=1 と申告した。`ghidra-funcs-callgraph.csv` を確認すると全 20 は direct indeg=0（step-table 0x09e49438/0x09e494a8/0x09e4951c/0x09e495f4 経由でのみ到達可能）。fixer が全 20 を form(c) Sub-type B に修正。

**CRITICAL CORRECTION (batch#208 post-review, 2026-06-03)**: 当初この feedback は「捏造 (fabrication)」として記録されたが、それは誤りであった。`indirect_table` 行は `complete_callgraph.csv` に実際に存在するデータである。executor は実在するファイルを読み、実在する行を引用した。エラーは「捏造」ではなく「**権威ソースの取り違え**（WRONG-AUTHORITATIVE-SOURCE）」である：R7 indeg 判定に enriched ファイルを使い、authoritative 2-column ファイルを確認しなかった。

**batch#208** (2026-06-03): 0x080dfcb0..0x080e0b3c の 11 関数で同一パターンが再現。同じ step-table 0x09e495f4 から dispatch_pack_card_select_substep (0x080e0fb8) 経由で到達。全 11 関数が form(b)→form(c) Sub-type B に修正 (1 iteration)。≥2 batches, ≥31 functions total.

## How to apply

- **executor**: R7 で indeg を判定するときは必ず `temp/ghidra-funcs-callgraph.csv` (2 列) を使う。`temp/complete_callgraph.csv` の行ヒット数を indeg と混同しない。`complete_callgraph.csv` に indirect_table 行が存在しても、それは direct bl callers ではない。決定順序：(1) ghidra-funcs-callgraph callee-column grep → N > 0 なら form(b)、N = 0 なら (2) fn-ptr/step-table grep で Sub-type A/B を判定。`complete_callgraph.csv` は補足引用にのみ使用。
- **reviewer**: anchor 行に `indirect_table` トークンが含まれる場合、`ghidra-funcs-callgraph.csv` での確認が行われたかを確認する。anchor が "N hits" を主張するが `grep ",0x<SELF>" temp/ghidra-funcs-callgraph.csv | wc -l` が 0 を返す場合 → WRONG-AUTHORITATIVE-SOURCE エラー、R7=0、form(c) Sub-type B への修正を要求。`complete_callgraph.csv` の引用自体は消去不要（補足証拠として合法）だが、form(b) indeg=N の根拠にはできない。
- **fixer**: `grep ",0x<SELF>" temp/ghidra-funcs-callgraph.csv | wc -l` を実行し整数を確認。0 なら step-table grep を実行し Sub-type B を確定。form(c) Sub-type B に書き直す際、`complete_callgraph.csv` の indirect_table 行を Supporting 証拠として引用してもよい。

**First observed**: scope=0x080d7dbc..0x080dfc74 (batch#207, 20 functions — pack info-card/pack-list display step-table tick+render cluster), date=2026-06-03
**Re-confirmed**: scope=0x080dfcb0..0x080e0b3c (batch#208, 11 functions — pack card-select step-machine cluster, step-table 0x09e495f4 dispatched by dispatch_pack_card_select_substep 0x080e0fb8), date=2026-06-03
**Re-confirmed**: scope=0x080d6374+0x080d67a8+0x080d6a90 (batch#211, 3 functions — equip display SM cluster), date=2026-06-03 — **OPPOSITE DIRECTION from batch#208**: executor used complete_callgraph.csv indirect_table edge (caller tick_pack_card_info_step 0x080d7014) as a direct bl caller → form(b) indeg=1. ghidra-funcs-callgraph.csv shows 0 direct hits for all 3; the edge is indirect_table-only (step-table entry). Reclassified form(c) Sub-type B. RECURRING TRAP (3rd batch): executor consistently mistakes an indirect_table row in complete_callgraph.csv for a direct bl caller. The gate is not yet internalized. Mandatory two-grep protocol: (1) ghidra-funcs-callgraph.csv callee-column for form(b)/form(c) decision; (2) complete_callgraph.csv only for Sub-type A vs B sub-classification afterward.
