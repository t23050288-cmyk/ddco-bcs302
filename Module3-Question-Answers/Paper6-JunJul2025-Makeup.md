# BCS302 - June/July 2025 Makeup Exam
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.5 a) With a neat block diagram explain the functional units of computer. [10]

### 3.1 Functional units of a computer

Five units (write all five with one line each):

1. **Input unit** accepts data and programs from the outside world (keyboard, mouse).
2. **Memory unit** stores programs and data. It is a list of words, each with an address.
3. **Arithmetic and Logic Unit (ALU)** performs arithmetic (+ - x /) and logic (AND, OR, NOT, XOR, shift) operations.
4. **Output unit** sends results out (display, printer).
5. **Control unit** fetches instructions, decodes them, and generates the control signals that make every other unit work. It is the manager.

The **processor (CPU)** = ALU + control unit + registers. **Registers** are fast storage inside the processor: PC, IR, MAR, MDR, general purpose registers.

---

## Q.5 b) Explain the basic instruction types with examples. [10]

### 3.6 Instruction types

| Type | Work | Example |
|---|---|---|
| Data transfer | move data between memory and registers | LOAD, STORE, MOVE |
| Arithmetic | add, subtract, multiply, divide | ADD, SUB, MUL |
| Logic | bit operations | AND, OR, NOT, XOR, SHIFT |
| Control transfer | change the sequence | BRANCH, JUMP, CALL, RETURN |
| Input/output | talk to devices | IN, OUT |

### 3.7 Instruction formats (three, two, one, zero address)

**Three-address:** `ADD R1, R2, R3` means R1 = R2 + R3. One instruction does the whole job, but the instruction is long.

**Two-address:** `ADD R1, R2` means R1 = R1 + R2. Shorter, but it destroys one operand.

**One-address:** an implicit **accumulator**. `LOAD A`, `ADD B`, `STORE C`.

**Zero-address:** a **stack** machine. `PUSH`, `ADD` (pops two, pushes the sum), `POP`.

#### Worked comparison: X = (A x B) + (C x D)

- **Three-address:** `MUL A, B, R1` ; `MUL C, D, R2` ; `ADD R1, R2, X`  (3 instructions)
- **Two-address:** `MOVE R1, A` ; `MUL R1, B` ; `MOVE R2, C` ; `MUL R2, D` ; `ADD R1, R2` ; `MOVE X, R1`  (6)
- **One-address:** `LOAD A` ; `MUL B` ; `STORE T` ; `LOAD C` ; `MUL D` ; `ADD T` ; `STORE X`  (7)
- **Zero-address:** `PUSH A` ; `PUSH B` ; `MUL` ; `PUSH C` ; `PUSH D` ; `MUL` ; `ADD` ; `POP X`  (8)

**Conclusion:** three-address needs the fewest instructions but the longest instructions. Zero-address needs the most instructions but the shortest. This is a favourite 6-mark comparison.

---

## Q.6 a) Define addressing mode. Explain any four types of addressing modes with example. [10]

### 3.9 Addressing modes (with effective address)

The **effective address (EA)** is the actual memory address the instruction uses.

| Mode | Meaning | EA |
|---|---|---|
| Immediate | operand is inside the instruction | no memory access |
| Register | operand is in a register | no memory access |
| Absolute (direct) | address is given in the instruction | EA = A |
| Register indirect | a register holds the address | EA = [Ri] |
| Index | base address plus an index register | EA = A + [Ri] |
| Base with index | base register plus index plus displacement | EA = A + [Ri] + [Rj] |
| Relative | offset from the PC | EA = [PC] + A |
| Autoincrement | use the address, then increment the register | EA = [Ri], then Ri = Ri + size |
| Autodecrement | decrement first, then use | Ri = Ri - size, EA = [Ri] |
| Stack | push and pop using the stack pointer | EA = [SP] |

**Why so many modes?** They give compact code, support pointers and arrays, and make position-independent programs possible.

#### Worked example (June/July 2025 paper, verified)

Given **R1 = 1200** and **R2 = 4600**, find the effective address of each instruction in sequence. Assume a 32-bit machine, so autoincrement and autodecrement change a register by **4**.

| Instruction | Working | EA |
|---|---|---|
| i) `load 20(R1), R5` | EA = 20 + [R1] = 20 + 1200 | **1220** |
| ii) `Move #3000, R5` | immediate, the operand is in the instruction | **no memory access** |
| iii) `Store R5, 30(R1,R2)` | EA = 30 + [R1] + [R2] = 30 + 1200 + 4600 | **5830** |
| iv) `add -(R2), R5` | decrement first: R2 = 4600 - 4 = 4596 | **4596** (R2 now 4596) |
| v) `Sub (R1)+, R5` | use [R1] = 1200, then R1 = 1204 | **1200** (R1 now 1204) |
| vi) `add (R2)+, R1` | R2 is still 4596 from step iv, then R2 = 4600 | **4596** (R2 now 4600) |

**Exam tip:** in an autodecrement mode the register changes **before** the access; in autoincrement it changes **after**. That single sentence is worth the marks.

---

## Q.6 b) Develop a program to add a list of N numbers using auto increment addressing mode and develop the program for the concept of branching with relevant memory diagram for both data and program. [10]

### 3.15 Program to add a list of N numbers using auto increment addressing (J25M Q6 b)

#### Idea
Keep the **address of the next number in R2**. Use **(R2)+** which **reads the number and then increments R2 by 4** automatically. This removes the separate "increment pointer" instruction.

#### Program
```
        Move   N, R1            ; R1 = number of elements (loop counter)
        Move   #NUM1, R2        ; R2 = address of the first number (pointer)
        Clear  R0               ; R0 = 0 (the running sum)
LOOP:   Add    (R2)+, R0        ; R0 = R0 + [R2], then R2 = R2 + 4
        Decrement R1            ; R1 = R1 - 1
        Branch>0 LOOP           ; repeat while R1 > 0
        Move   R0, SUM          ; store the final sum
```

#### Memory diagram (data and program)
```
 PROGRAM MEMORY                       DATA MEMORY
 i      Move N,R1                      SUM    sum (result)
 i+4    Move #NUM1,R2                  N      n (the count)
 i+8    Clear R0                       NUM1   first number
 LOOP   Add (R2)+,R0                   NUM2   second number
        Decrement R1                   ...
        Branch>0 LOOP                  NUMn   last number
        Move R0,SUM
```
- The **branch** instruction changes PC to **LOOP** while R1 > 0, so the loop repeats n times.
- When R1 reaches 0 the branch is **not taken**, PC goes to the next instruction and the sum is stored.

#### Verified by running it
Data 5, 10, 15, 20, 25 with N = 5 gives **SUM = 75** (correct). The loop ran 5 times.

*In short:* **R1 counter, R2 pointer, R0 sum. Add (R2)+,R0 adds and moves the pointer. Decrement and Branch>0 make the loop.**

### 3.16 Branching: loop to add n numbers with block diagram (D25 Q6 a, J25 Q6 c, J24S Q6 a)

#### Branch instruction
A **branch instruction loads a new address into PC**, so the next instruction comes from that address instead of the next sequential one.

#### Conditional branch
`Branch>0 LOOP` : **if the result of the previous instruction is greater than zero, PC <- LOOP**. Otherwise execution **continues with the next instruction**.
The decision uses the **condition code flags** (N, Z, V, C) set by the previous instruction.

#### Flow diagram of the loop
```
        +----------------+
        | R1 <- N        |
        | R2 <- #NUM1    |
        | R0 <- 0        |
        +--------+-------+
                 v
        +----------------+ <---------------+
 LOOP   | R0 <- R0 + [R2]|                 |
        | R2 <- R2 + 4   |                 |
        | R1 <- R1 - 1   |                 |
        +--------+-------+                 |
                 v                          |
            < R1 > 0 ? > ---- yes ---------+
                 | no
                 v
        +----------------+
        | SUM <- R0      |
        +----------------+
```
The program listing is the same as in section 3.15.

#### Without a loop (why it is bad)
Adding n numbers with n separate Add instructions needs **n instructions** and the program grows with n. A loop of **7 instructions works for any n**.

*In short:* **Branch>0 jumps back while the counter is above zero. The loop repeats n times and then falls through.**

---
