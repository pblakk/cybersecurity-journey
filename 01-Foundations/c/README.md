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
| exercise4.c | Ch3 Exercise 4: Fahrenheit to Celsius converter | Completed | 26 Aug 2026 |
| exercise4_ch2.c | Ch2 Exercise 4: subtraction program (rewritten after filename collision) | Completed | 26 Aug 2026 |
| exercise5.c | Ch2 Exercise 5: debugging exercise | Completed | 25 Aug 2026 |
| program3_1.c | Basic data types & format specifiers | Completed | 26 Aug 2026 |
| program3_2.c | Arithmetic operators & precedence | Completed | 26 Aug 2026 |
| program3_3.c | Integer truncation & unary minus | Completed | 26 Aug 2026 |
| program3_4.c | Modulus operator | Completed | 26 Aug 2026 |
| program3_5.c | Int/float conversion & type casting | Completed | 26 Aug 2026 |
| Exercise6.c | Ch3 Exercise 6: polynomial evaluation | Completed | 26 Aug 2026 |
| exercise7.c | Ch3 Exercise 7: scientific notation expression | Completed | 26 Aug 2026 |
| exercise9.c | Ch3 Exercise 9: next-multiple rounding formula | Completed | 26 Aug 2026 |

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
- [exercise4.c](./exercise4.c) — Ch3 Fahrenheit converter
- [exercise4_ch2.c](./exercise4_ch2.c) — Ch2 subtraction program
- [exercise5.c](./exercise5.c)
- [program3_1.c](./program3_1.c)
- [program3_2.c](./program3_2.c)
- [program3_3.c](./program3_3.c)
- [program3_4.c](./program3_4.c)
- [program3_5.c](./program3_5.c)
- [Exercise6.c](./Exercise6.c)
- [exercise7.c](./exercise7.c)
- [exercise9.c](./exercise9.c)

## Key compiler note
Use MSYS2 UCRT64 terminal for compiling — not MINGW64
or MSYS. GCC is in the PATH by default in UCRT64.

## Chapter 3 notes — relevance to reverse engineering
- **Integer truncation** (`a / b * b ≠ a`): decompiled arithmetic in Ghidra often looks "off" until you account for this — a division result silently drops its remainder.
- **Format specifiers** (`%i`, `%f`, `%e`, `%g`, `%c`, `%x`, `%o`): recognizing these in source code maps directly to how printf-style calls appear in disassembled/decompiled binaries.
- **Type casting**: explicit `(float)`/`(int)` casts are a common pattern in real code and show up as visible conversion instructions in disassembly.
- Compiled `program3_5.exe` and opened it in Ghidra — observed that the compiler pre-computed all values at compile time (since inputs were hardcoded constants), stripping variable names and embedding raw hex-encoded values directly into the `printf` calls.