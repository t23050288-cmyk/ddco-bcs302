# Digital Design and Computer Organization (BCS302) — VTU

Exam-ready notes for VTU 3rd semester "Digital Design and Computer Organization" (BCS302), written in easy student language.

Sources: the college Module 1 notes PDF, the handwritten Module 1 and Module 2 note PDFs, and the Assignment 1 sheet (Oct 2026). Answers are written in simple words, enough for full marks at 3rd sem level, and not copied word-for-word from any source.

## Contents

### Assignment 1 (10 questions x 5 marks = 50)

| File | Covers |
|---|---|
| [DDCO-Assignment-1/DDCO-Assignment-1.md](DDCO-Assignment-1/DDCO-Assignment-1.md) | Q1 Boolean minimization, Q2 basic gates with truth tables, Q3 K-map simplification (2 functions), Q4 gates using NAND and NOR, Q5 4-bit carry look ahead adder, Q6 4x1 multiplexer, Q7 latch vs flip-flop, Q8 SR latch using NOR gates, Q9 basic operation concepts of a computer, Q10 functional units of a digital computer |

Every numeric answer was machine-verified before writing (see below).

### Notes

| File | Covers |
|---|---|
| [College-Notes-Module1-Checked.md](College-Notes-Module1-Checked.md) | **Start here for the college notes.** Follows the college Module 1 PDF section by section (laws, gates, canonical forms, K-map, NAND/NOR). Every worked answer was checked, and the mistakes found in the PDF are marked and corrected |
| [Module1-Notes.md](Module1-Notes.md) | Binary logic, theorems and postulates, De Morgan, Boolean functions, all gates, NAND/NOR implementation, SOP/POS, minterms and maxterms, canonical forms, K-map rules, don't cares, worked examples |
| [Module2-Notes.md](Module2-Notes.md) | Half and full adder, ripple carry adder, CLA, decoder, encoder, MUX, DEMUX, latches and flip-flops, master-slave, edge triggering, excitation tables |

### Verification scripts

| File | What it checks |
|---|---|
| [DDCO-Assignment-1/verification/q1_q3_boolean_kmap_check.py](DDCO-Assignment-1/verification/q1_q3_boolean_kmap_check.py) | Q1 truth tables, Q3 K-map answers (prime implicants and minimum cover) |
| [DDCO-Assignment-1/verification/q4_q5_q8_cla_latch_nandnor_check.py](DDCO-Assignment-1/verification/q4_q5_q8_cla_latch_nandnor_check.py) | Q4 NAND/NOR constructions, Q5 CLA expressions vs real addition (all 512 cases), Q8 SR NOR latch behaviour |

Run them with `python3 <file>`; they print OK lines and no dependencies are needed.

## Module-wise exam answers (Modules 1 to 5)

Written in the easy-VTU, memorization-first style: definition, point-wise explanation, diagram, and a one-line "In short" summary. Every truth table, K-map, equation and numerical was checked by a program. Every Verilog file was synthesized (Yosys) and compared with its truth table on all input combinations.

Each module has **topic files** (arranged by syllabus topic) and **paper-wise files** (all 8 papers: June/July 2024, June/July 2024 Supplementary, Dec 2023/Jan 2024, Dec 2024/Jan 2025, June/July 2025, June/July 2025 Makeup, Dec 2025/Jan 2026, and the Model paper). 183 questions in all, none missing.

| Module | Topic files | Paper-wise files | Questions |
|---|---|---|---|
| 1 Boolean algebra, gates, K-map, NAND/NOR, Verilog | [Module1-Answers/](Module1-Answers/) | [Module1-Question-Answers/](Module1-Question-Answers/) | 42 |
| 2 Combinational and sequential logic | [Module2-Answers/](Module2-Answers/) | [Module2-Question-Answers/](Module2-Question-Answers/) | 40 |
| 3 Basic structure, instructions, addressing | [Module3-Answers/](Module3-Answers/) | [Module3-Question-Answers/](Module3-Question-Answers/) | 38 |
| 4 I/O organization and memory system | [Module4-Answers/](Module4-Answers/) | [Module4-Question-Answers/](Module4-Question-Answers/) | 32 |
| 5 Processing unit and pipelining | [Module5-Answers/](Module5-Answers/) | [Module5-Question-Answers/](Module5-Question-Answers/) | 32 |

### What was added beyond the college notes
- **Module 1:** Verilog (all modeling styles, delays, test bench, UDP), positive and negative logic, NAND/NOR associativity, essential prime implicants, car alarm and month-31 design problems.
- **Module 2:** characteristic and excitation tables, 9:1 MUX from 2:1 MUXes, 4x1 MUX in three Verilog styles, 3:8 decoder and 8:3 encoder with generated truth tables, carry look ahead with propagate and generate, verified mod-6 counter.
- **Module 3:** register transfer notation, assembly programs for auto increment, indirect and indexed addressing (each run on an interpreter), the effective address numerical, CISC versus RISC.
- **Module 4:** centralized and distributed bus arbitration (distributed example simulated), vectored interrupts, daisy chain, DMA registers, cache mapping with the textbook 4096-block example.
- **Module 5:** the textbook control sequences for Add (R3),R1, Move, store and unconditional branch (simulated on the data path), the 4-stage pipeline, stalls and the three hazard types.

College-notes corrections found during the audit are recorded in [College-Notes-Module1-Checked.md](College-Notes-Module1-Checked.md).
