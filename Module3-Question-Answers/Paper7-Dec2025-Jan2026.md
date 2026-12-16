# BCS302 - Dec 2025/Jan 2026 Exam
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.5 a) What do you mean by an addressing mode? Explain any 5 addressing modes. [10]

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

## Q.5 b) Describe the Big-endian and Little-endian address assignment. [5]

### 3.5 Memory locations and addresses

Memory is a sequence of **cells**, each holding one word, each with a unique **address**. If memory has 2^k words, the address needs k bits.

**Byte addressability:** each byte has its own address. A word of 4 bytes occupies four addresses. Most modern machines are byte addressable.

**Word alignment:** a word must start at an address that is a multiple of its size.

| Word size | Consecutive aligned word addresses starting at 5000 |
|---|---|
| 16-bit (2 bytes) | 5000, 5002, 5004, 5006, 5008 |
| 32-bit (4 bytes) | 5000, 5004, 5008, 5012, 5016 |
| 64-bit (8 bytes) | 5000, 5008, 5016, 5024, 5032 |

An unaligned access needs two memory reads, so hardware usually forces alignment.

#### Big endian and little endian

Store the 32-bit word **0x12345678** at byte address 1000.

| Address | Big endian | Little endian |
|---|---|---|
| 1000 | 12 | 78 |
| 1001 | 34 | 56 |
| 1002 | 56 | 34 |
| 1003 | 78 | 12 |

- **Big endian:** the most significant byte goes to the lowest address.
- **Little endian:** the least significant byte goes to the lowest address.

**Access ordering:** bytes of a word can be accessed in any order by giving the byte address, but a word access always reads the whole aligned word.

---

## Q.5 c) A program with 5000 machine instructions needs an average of 3 basic steps to execute one instruction. Find the performance of the computer having a clock speed of 500 KHz. [5]

### 3.4 Performance

**Clock rate R** (cycles per second, Hz). **Clock period P = 1/R**.

**Performance equation (memorize):**

```
        T = N x S / R
```
where N = number of instructions, S = average number of basic steps (clock cycles) per instruction, R = clock rate.

**MIPS** (million instructions per second) = N / (T x 10^6) = R / (S x 10^6).

**SPEC rating** = (running time on reference machine) / (running time on the machine under test). A higher SPEC means a faster machine.

#### Worked example (Dec 2025 paper, verified)

A program has **5000 instructions**, average **3 basic steps** per instruction, clock rate **500 kHz**. Find the execution time, MIPS and the clock period.

- **T = N x S / R = 5000 x 3 / 500000 = 0.03 s = 30 ms**
- **Clock period P = 1/R = 1/500000 = 2 microseconds**
- **MIPS = N / (T x 10^6) = 5000 / (0.03 x 10^6) = 0.1667 MIPS**
- Instructions per second = 5000 / 0.03 = **166,667**

---

## Q.6 a) Demonstrate the branching operations using loop to add n numbers with block diagram. [8]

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

## Q.6 b) Show how X = (A*B) + (C*D) will be executed in one address and three address processor in accumulator organization. [7]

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

## Q.6 c) What are Condition Code Flags? Mention the significance of the flags N, Z, V and C. [5]

### 3.8 Instruction execution and straight-line sequencing

The processor repeats: fetch the instruction at the address in PC, increment PC by the instruction length, execute, repeat. Instructions stored one after another run in order; this is **straight-line sequencing**.

**Branching:** a branch instruction loads a new value into the PC, so execution jumps.

**Condition codes (flags):** after an arithmetic or logic instruction the ALU sets flags: **Z (zero), N (negative), C (carry), V (overflow)**. A conditional branch tests a flag, for example `Branch_if_ZERO` or `Branch_if_NEGATIVE`. Using flags means the comparison and the branch are two separate instructions, but the flags cost nothing extra.

#### Loop example (add N numbers)

```
      MOVE  R1, #N          ; counter
      MOVE  R2, #0          ; sum
      MOVE  R3, #NUM        ; address of first number
LOOP  LOAD  R4, (R3)
      ADD   R2, R2, R4
      ADD   R3, R3, #4      ; next word
      SUB   R1, R1, #1
      Branch_if_NOT_ZERO LOOP
      STORE R2, SUM
```

---
