---
name: R7 caller field must not contain the function's own address (self-reference笔误)
description: When executor writes the function's own address as its R7 caller entry, the field is treated as empty and R7 scores 0; reviewer must assert caller_addr != self_addr on every review.
type: feedback
originSessionId: 32367008-63ad-4109-bac0-285c8fd14730
---
The R7 "caller" field must name a real upstream caller — a function that contains a `bl <this_addr>` instruction. Writing the function's own address is a mechanical copy-paste error: the executor copied the function's address from the header and pasted it into the caller line without substituting a real caller address. A function cannot call itself in a non-recursive context, so a self-reference is always logically invalid.

**How to detect**: the R7 caller entry format is `<hex_addr> <tags> — <role_description>`. Before accepting the form as valid, confirm `hex_addr != function_addr`. If equal, the entry is self-referential and R7 = 0.

**Why**: this error has appeared in four separate batches across at least five functions. Each time it costs a full R7 deduction and requires a fix iteration. Because the check is purely mechanical (addr comparison), it should be automated rather than relying on executor self-review.
- 0x0805b164: batch #17, first observed self-reference
- 0x0803b910: batch #18
- 0x080a3ae8: batch #21
- 0x08032dac + 0x080332f0: batch #22, two functions same batch

**How to apply**:
- executor: after writing the R7 caller line, compare the caller hex address to the function's own address before submitting. If they match, go back to the callgraph and find the actual upstream caller.
- reviewer: first mechanical check on R7 — does the caller address equal the function address? If yes, assign R7 = 0 immediately and request correction with the real caller address.
- fixer: read the function's cross-references in Ghidra / PROGRESS.md callgraph to identify a real bl-site caller; replace the self-reference with the real caller address + tags + one-sentence role description.

**First observed**: scope=0x0805b164, date=2026-05-08
**Re-confirmed**: scope=0x0803b910, date=2026-05-08
**Re-confirmed**: scope=0x080a3ae8, date=2026-05-08
**Re-confirmed**: scope=0x08032dac + 0x080332f0, date=2026-05-08 (batch #22, two functions same batch — highest single-batch count)
**Re-confirmed**: scope=0x080ddd5c, date=2026-05-29 (batch #162) — `dispatch_pack_page_state`: executor wrote the function's own address as the caller entry (via indirect_table 0x080e0fb8 description); root cause: when the function is dispatched via a function-pointer table, executor copied the function's own address as a placeholder instead of tracing which upstream caller populates that table slot; fix: grep the table address in asm/all.s to find the real upstream caller
