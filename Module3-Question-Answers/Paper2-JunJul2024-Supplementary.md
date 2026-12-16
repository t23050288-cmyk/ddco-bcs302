# BCS302 - June/July 2024 Supplementary Exam
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.5 a) With neat diagram, explain the basic operational concepts of computers. [10]

### 3.2 Basic operational concepts

A program is a list of instructions stored in memory. The processor runs them one at a time:

1. The **PC (program counter)** holds the address of the next instruction.
2. The instruction is fetched into the **IR (instruction register)**; the PC is incremented.
3. The **control unit decodes** the instruction.
4. Operands are fetched from registers or memory into the ALU.
5. The ALU computes; the result goes to a register or memory.
6. The next instruction is fetched. This is the **fetch-decode-execute cycle**.

**Interrupt:** an event that suspends the running program and transfers control to a service routine.

### 3.19 Basic operational concepts of a computer (J24S Q5 a, D23 Q6 b, D24 Q5 a, Model Q.05 b)

The full answer with the diagram of the processor and memory connection, the function of **PC, IR, MAR, MDR, general registers and ALU**, and the **steps of instruction execution** is in **section 3.2 (basic operational concepts)** and **3.8 (instruction execution and straight line sequencing)** of file 01.

#### Quick revision of the connection between processor and memory
```
   Processor                                  Memory
 +---------------------+    address lines   +--------+
 |  PC   IR            |------ MAR -------->|        |
 |  MAR  MDR  <--------|<----- data lines-->|        |
 |  R0 ... Rn-1        |                    |        |
 |  ALU   control unit |--- read/write ---->|        |
 +---------------------+                    +--------+
```
1. The **program is stored in memory.** The processor reads one instruction at a time.
2. **PC** gives the address, copied to **MAR**. The control unit issues a **Read**.
3. The word comes into **MDR** and then into **IR**.
4. The decoder interprets IR and the control unit sends signals to the **ALU, registers and memory**.
5. Operands are **loaded into registers**, the **ALU operates**, and the result goes to a register or is **stored back into memory** through MDR.
6. For I/O, the same buses are used with I/O registers.
7. An **interrupt** can make the processor suspend the program and run another routine.

---

## Q.5 b) Write a program to evaluate Y = (A+B)*(C+D) using 3 address, 2 address, one address and zero address instructions. [10]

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

## Q.6 a) Describe the concept of branch instruction with example. [10]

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

## Q.6 b) Explain 5 addressing modes with example. [10]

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
