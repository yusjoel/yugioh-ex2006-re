---
name: SDK/syslib struct prefix derived from assert source-path filename
description: When assert strings expose nnsys/XX/XX_Yyy.c paths, the XX_Yyy filename directly gives the struct/param naming prefix (e.g., g2d_CellAnimation* -> cell_anim, g2d_SRTControl* -> srt_ctrl); adopt SDK convention, do not invent alternate prefixes.
type: feedback
originSessionId: 20fa327a-a5e0-466d-8b05-caf014f75c9c
---
ROM assert strings of the form `"nnsys/<module>/<Module>_<Name>.c"` (e.g., `"nnsys/g2d/g2d_CellAnimation.c"`) directly expose the Nintendo NITRO SDK library source tree. The filename stem after the last `/` encodes the primary C type name for that translation unit: `g2d_CellAnimation` -> struct `NNSG2dCellAnimation` -> prefix `cell_anim`; `g2d_SRTControl` -> prefix `srt_ctrl`; `g2d_Image` -> prefix `img_proxy`; `g2d_Animation` -> prefix `anim_ctrl`.

The naming rule is: strip the leading module abbreviation (`g2d_`, `os_`, `fs_`, etc.), convert CamelCase to snake_case, and use the result as the struct/parameter prefix throughout that cluster of functions. Do **not** invent a ROM-project-local prefix when the SDK convention is available in the assert strings.

This pattern extends beyond G2D: any `nnsys/<lib>/<Lib>_<Name>.c` path yields `<name_snake>` as the prefix for its structs and parameters. The assert path is also the cluster boundary — all functions sharing the same path string belong to the same translation unit and should be named as siblings.

**Why**: executor invented alternate prefixes (e.g., `anim` instead of `anim_ctrl`, `cell` instead of `cell_anim`) when the assert path was present and sufficient, costing unnecessary R3/R6 deductions. The SDK convention is authoritative for NNS library wrapper clusters.

- Batch campaign-3: g2d_Animation.c -> `anim_ctrl`; g2d_NOBObj.c -> `nob_cell`; g2d_SRTControl.c -> `srt_ctrl` (functions 0x08013740 cluster)
- Batch campaign-4: g2d_CellAnimation.c -> `cell_anim`; g2d_Image.c -> `img_proxy`; IG2D_Main.c -> resource pool slots; g2d_Load.c -> block relocation functions

**How to apply**:
- executor: at the start of any cluster, grep the ROM assert strings for `nnsys/` paths; for each unique path, derive the snake_case prefix, then apply it consistently to ALL parameter/struct names in that translation unit's functions; cite the assert string as R3 evidence
- reviewer: if executor uses a non-SDK prefix for a parameter whose type is inferable from an assert `nnsys/` path present in the same cluster, deduct R3 and cite the assert string
- fixer: replace invented prefixes with the SDK-derived snake_case prefix; no runtime confirmation needed — the assert string is authoritative

**First observed**: scope=0x08013740-cluster (g2d_Animation/NOBObj/SRTControl), date=2026-05-05
**Re-confirmed**: scope=0x080e9de8-cluster (g2d_CellAnimation/Image/IG2D_Main/g2d_Load), date=2026-05-06
**Re-confirmed**: scope=g2d_NAN_load/NCL_load/NOB_load/Load cluster (campaign-5), date=2026-05-06
**Re-confirmed**: scope=0x0801b7e8-cluster (Shuen/SHU_main.c -> shuen) + 0x0801c5d8-cluster (Vija/VIJ_main.c -> vija), date=2026-05-07 — game-specific scene C paths follow the same convention: `<Scene>/<SCN>_main.c` assert path gives the scene prefix (snake_case of Scene directory name); executor applies the prefix to all functions in that translation unit regardless of whether the path is an SDK path or game-owned code path
**Re-confirmed**: scope=0x080f7e0c+0x080f7e48+0x080f7da4 (AOB cluster / system/s_opdobj.c), date=2026-05-09 — assert path `system/s_opdobj.c` anchors a 3-function AOB struct cluster; named fields (PtnNo, PtnNum, AnmNo, AnmNum, AOB_PTNSECT_HEADER, AOB_ANMSECT_HEADER) are directly readable from the assert strings and bounds checks, giving high-confidence struct-field prefix `aob_` without runtime trace; all three functions named with `aob_ctx` prefix as sibling translation unit
**Re-confirmed (NNS G2D multi-file cluster, batch #107)**: scope=0x080e85c0-cluster (g2d_SRTControl/Animation/CellAnimation/Image), date=2026-05-20 — 18/20 functions in the batch are callgraph indeg=0 (fn-ptr table dispatch entries); assert strings expose four distinct `nnsys/g2d/g2d_*.c` path stems in the same address band: `g2d_SRTControl.c` → prefix `srt_ctrl`, `g2d_Animation.c` → prefix `anim_ctrl`, `g2d_CellAnimation.c` → prefix `cell_anim`, `g2d_Image.c` → prefix `img_proxy`. The indeg=0 density (18/20) confirms the rule extension from batch#82: when a batch is dominated by indeg=0 functions AND assert paths expose `nnsys/` paths, the SDK prefix derivation is the primary naming anchor and R7 must use form(c) with grep evidence for every function. Additionally confirmed: **proxy getter/setter/checker sibling pattern** — functions sharing the same `nnsys/` source file and operating on the same struct field appear as get_X / set_X / check_X_valid triplets; executor should enumerate all three directions when two are visible before proposing any individual name.
