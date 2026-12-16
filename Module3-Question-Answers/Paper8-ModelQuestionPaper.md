# BCS302 - Model Question Paper I (2023-24 CBCS Scheme)
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.05 a) Write one address, two address and three address instructions to carry out C = [A] + [B]. [5]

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

## Q.05 b) Explain the basic operation concepts of the computer with a neat diagram. [8]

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

## Q.05 c) Explain a) Processor clock b) Basic performance equation c) Clock rate d) Performance measurement. [7]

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

## Q.06 a) Write an ALP of adding a list of n numbers using indirect addressing mode. [5]

### 3.17 Program to add n numbers using indirect addressing (Model Q.06 a)

#### Idea
The **register R2 contains the address of the operand**. `(R2)` means "the memory word **whose address is in R2**" (**register indirect**). The pointer is moved on by a separate Add.

#### Program
```
        Move   N, R1            ; counter
        Move   #NUM1, R2        ; R2 = address of NUM1 (pointer)
        Clear  R0               ; sum = 0
LOOP:   Add    (R2), R0         ; R0 = R0 + [[R2]]   indirect through R2
        Add    #4, R2           ; point to the next number
        Decrement R1
        Branch>0 LOOP
        Move   R0, SUM
```
#### Points
1. **Indirect through register:** EA = [R2], the operand is at the address stored in R2.
2. The pointer is advanced by **4** because each number is a 32 bit word.
3. Auto increment `(R2)+` would combine the Add and the pointer update.

#### Verified by running it
Data 5, 10, 15, 20, 25 with N = 5 gives **SUM = 75**.

---

## Q.06 b) What is an addressing mode? Explain the different addressing modes with an example for each. [8]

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

## Q.06 c) Explain the following: i) Byte addressability ii) Big endian assignment iii) Little endian assignment. [7]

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
