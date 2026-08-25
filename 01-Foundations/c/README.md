# C Programming

Building C fundamentals for malware analysis using
Programming in C by Stephen Kochan as primary text.

## Compiler setup
- Terminal: MSYS2 UCRT64
- Compiler: GCC 15.2.0
- Command: `gcc filename.c -o filename`
- Practice folder: C:\Users\tpard\c_practice

## Goal
Recognize compiled C patterns in disassembly.
Every program written here gets compiled with GCC
in MSYS2 UCRT64 and examined in Ghidra.

## Progress tracker

| Program | Concept | Status | Date |
|---------|---------|--------|------|
| hello.c | Basic output using puts() | Completed | 4 April 2026 |
| program1.c | Basic output using printf() | Completed | 4 April 2026 |
| branch.c | If/else conditional branching | Completed | 4 April 2026 |
| program2_1.c | printf basics | Completed | 25 Aug 2026 |
| program2_2.c | Escape sequences (\n, \") | Completed | 25 Aug 2026 |
| program2_3.c | Multi-line output, single printf | Completed | 25 Aug 2026 |
| program2_4.c | Variables, %i format specifier | Completed | 25 Aug 2026 |
| program2_5.c | Multiple variables, one declaration | Completed | 25 Aug 2026 |
| program2_6.c | Comments in a program | Completed | 25 Aug 2026 |
| exercise2.c | Ch2 Exercise 2: multi-line printf | Completed | 25 Aug 2026 |
| exercise4.c | Ch2 Exercise 4: subtraction program | Completed | 25 Aug 2026 |
| exercise5.c | Ch2 Exercise 5: debugging exercise | Completed | 25 Aug 2026 |

## Program index
- [hello.c](./hello.c)
- [program1.c](./program1.c)
- [branch.c](./branch.c)
- [program2_1.c](./program2_1.c)
- [program2_2.c](./program2_2.c)
- [program2_3.c](./program2_3.c)
- [program2_4.c](./program2_4.c)
- [program2_5.c](./program2_5.c)
- [program2_6.c](./program2_6.c)
- [exercise2.c](./exercise2.c)
- [exercise4.c](./exercise4.c)
- [exercise5.c](./exercise5.c)

## Key compiler note
Use MSYS2 UCRT64 terminal for compiling — not MINGW64
or MSYS. GCC is in the PATH by default in UCRT64.
