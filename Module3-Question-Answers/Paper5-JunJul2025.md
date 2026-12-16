# BCS302 - June/July 2025 Exam
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.5 a) With a block diagram explain the processor and memory communication. [6]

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

## Q.5 b) With relevant examples explain the addressing modes: i) Index ii) Base with index and offset iii) Indirect. [6]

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

## Q.5 c) Demonstrate the instruction execution and sequencing for C = [A] + [B]. [8]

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

## Q.6 a) Describe the Big Endian and Little Endian address assignment with examples. [6]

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

## Q.6 b) R1 and R2 hold 1200 and 4600. Calculate the EA of the memory operand in each of the six instructions executed in sequence. [6]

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

## Q.6 c) Demonstrate the branching operations using a loop to add n numbers with block diagram. [8]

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
