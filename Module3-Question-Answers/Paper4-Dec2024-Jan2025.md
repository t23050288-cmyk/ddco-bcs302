# BCS302 - Dec 2024/Jan 2025 Exam
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.5 a) Explain the basic operational concepts between the processor and memory. [10]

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

## Q.5 b) Describe the following: i) Processor clock ii) Basic performance equation iii) Clock rate iv) SPEC rating. [10]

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

## Q.6 a) Define addressing mode. Explain any four types of addressing mode with example. [10]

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

## Q.6 b) Mention four types of operations performed by instructions in a computer. Explain the basic types of instruction formats to carry out C = [A] + [B]. [10]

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

### 3.14 Instruction execution and sequencing for C <- [A] + [B] (J25 Q5 c, Model Q.05 a, D24 Q6 b)

#### Meaning
Add the contents of memory location **A** to the contents of **B** and store the sum in **C**.

#### Using three address, two address and one address instructions (Model Q.05 a)
| Format | Program | Number of instructions |
|---|---|---|
| **Three address** | `Add A, B, C` | **1** |
| **Two address** | `Move A, R0` then `Add B, R0` then `Move R0, C` | **3** |
| **One address** (accumulator) | `Load A` then `Add B` then `Store C` | **3** |

The **two address** form is the **3 instruction program** of the textbook: C <- [A] + [B].

#### Straight line sequencing (the 3 instruction program in memory)
```
 Address   Contents
   i       Move A, R0      <- begin execution here (PC = i)
   i+4     Add  B, R0
   i+8     Move R0, C
   ...
   A       data
   B       data
   C       result
```
1. Each instruction is **4 bytes** (one word of 32 bits).
2. The **PC holds the address of the next instruction.** At the start PC = i.
3. **Fetch:** the instruction at address PC is read into **IR**.
4. **PC is incremented by 4**, so it points to the next instruction. This is **straight line sequencing**.
5. **Execute:** the instruction in IR is decoded and carried out.
6. The cycle repeats for i+4 and i+8.

#### Instruction execution in two phases
| Phase | Steps |
|---|---|
| **Fetch phase** | IR <- [[PC]] (the instruction whose address is in PC is read into IR), then PC <- [PC] + 4 |
| **Execute phase** | decode the opcode, read the operand (from memory or a register), perform the operation, store the result |

*In short:* **Fetch IR from PC, PC = PC + 4, execute. Repeat. Three address needs one instruction, two or one address need three.**

---
