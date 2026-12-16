# BCS302 - Dec 2023/Jan 2024 Exam
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.5 a) Explain four types of operation performed by computer with an example. [10]

### 3.6 Instruction types

| Type | Work | Example |
|---|---|---|
| Data transfer | move data between memory and registers | LOAD, STORE, MOVE |
| Arithmetic | add, subtract, multiply, divide | ADD, SUB, MUL |
| Logic | bit operations | AND, OR, NOT, XOR, SHIFT |
| Control transfer | change the sequence | BRANCH, JUMP, CALL, RETURN |
| Input/output | talk to devices | IN, OUT |

---

## Q.5 b) Show how the expression X = (A*B) + (C*D) will be executed in one address, two address, zero address and three address processor in an accumulator organization. [10]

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

## Q.6 a) What is addressing mode? Explain different types of addressing mode with examples. [10]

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

## Q.6 b) With a neat diagram, explain basic operational concepts of a computer. [10]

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
