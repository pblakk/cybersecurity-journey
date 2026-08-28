# program3_5.exe Decompilation — Aug 26

**Goal:** compile a known C program and compare its decompiled Ghidra output
against the original source, to build intuition for how basic data types
and arithmetic appear once compiled.

## What I did
- Compiled `program3_5.c` (int/float conversion, type casting) with GCC
- Imported `program3_5.exe` into Ghidra, ran auto-analysis
- Opened the Decompiler view for `main()`

## Observations
- **Variables disappeared.** Since all values in the source were hardcoded
  constants (no user input via `scanf`), GCC computed everything at compile
  time and inlined the results directly into the `printf` calls — no local
  variables like `f1`, `i1`, `i2` remained in the decompiled output. This
  matches the constant-folding behavior I saw earlier with `branch.exe`,
  where a hardcoded `if` condition got optimized away entirely.
- **Values appear as raw hex.** E.g. `0x7b` is hex for decimal `123` — the
  truncated int result from `i1 = f1;` where `f1 = 123.125`.
- **Negative ints use two's complement encoding** — `-150` appeared as
  `0xffffff6a`, not a plain negative literal. Haven't studied two's
  complement in depth yet; flagged as a future topic.
- **Doubles appear as raw IEEE-754 hex** (e.g. `0xc062c00000000000`) —
  Ghidra doesn't auto-decode these to decimal in the default decompiler view.
- **Call order was preserved.** Even though variables were stripped, the
  five `printf` calls appeared in the exact same order as written in the
  source — a useful reminder that control flow sequencing often survives
  compilation even when other structure doesn't.

## Follow-up
- Learn hex-to-decimal conversion and two's complement basics before the
  next Ghidra session — needed to actually read these encoded values.