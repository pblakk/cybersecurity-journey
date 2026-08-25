# Week of Aug 23: Kochan Chapter 2 + Ghidra Deep Dive

## Kochan C — Chapter 2 (complete)
Typed, predicted, and ran all six sample programs (2.1–2.6), covering:
- printf basics and string escape sequences (\n, \")
- Multi-line output from a single printf call
- Variable declaration, initialization, and display with %i
- Multiple variables in one statement
- Comments (// and their zero effect on execution)

Completed all six chapter exercises, including a debugging exercise where I
found and fixed seven syntax errors in a broken program (bad function
signature, wrong types, malformed comments, missing semicolons and quotes).

## Ghidra — branch.exe re-analysis
Reopened my existing `C_Reverse_Practice` project and re-ran analysis on
`branch.exe`, a program that reads user input and checks if it equals 5.

### What I did
- Renamed Ghidra's auto-generated `local_c` to `userNumber` in the decompiler
  view, and confirmed it updated everywhere the variable was used
- Reviewed why this version's `if/else` survives in the decompiled code, while
  an earlier hardcoded version (`int x = 5;`) had its `if/else` deleted
  entirely by the compiler (constant folding)
- Worked through why `scanf` requires `&userNumber` (address-of operator)
  instead of the variable's value directly
- Read the raw disassembly and matched each instruction back to the C source:

```asm
MOV  EAX, [userNumber]     ; load userNumber into a register
CMP  EAX, 0x5              ; compare it to 5
JNZ  LAB_...                ; jump to "Wrong" if not equal
...
JMP  LAB_...                ; unconditional jump, skips the "Wrong" block
```

- Added my own Pre Comment above the `if` statement in the decompiler view,
  documenting the check's purpose directly in the analysis

### What I learned
- Ghidra's auto-generated names (`local_c`) carry no meaning — inferring a
  variable's real purpose from *how it's used* (the prompt text, the
  comparison) is a core reverse-engineering skill
- Compiler optimizations like constant folding mean decompiled code doesn't
  always preserve original source structure, which matters when analyzing
  unfamiliar binaries: absence of a check doesn't guarantee the author never
  intended a check
- Every `if/else` in C ultimately compiles down to a compare instruction plus
  conditional/unconditional jumps — there's no `if` at the machine level, only
  branching
