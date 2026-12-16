# 3. Basic Structure of Computers, Machine Instructions and Addressing Modes

Covers: "Functional units, basic operational concepts, bus structure", "Performance, clock, performance equation, MIPS, SPEC", "Memory locations, byte addressability, big and little endian, word alignment", "Instruction types and formats (three, two, one, zero address)", "Branching, loops, condition codes", "Addressing modes with effective address calculations", "Assembly language programs, subroutine linkage, stack and parameter passing", "RISC versus CISC".

---

## 3.1 Functional units of a computer

Five units (write all five with one line each):

1. **Input unit** accepts data and programs from the outside world (keyboard, mouse).
2. **Memory unit** stores programs and data. It is a list of words, each with an address.
3. **Arithmetic and Logic Unit (ALU)** performs arithmetic (+ - x /) and logic (AND, OR, NOT, XOR, shift) operations.
4. **Output unit** sends results out (display, printer).
5. **Control unit** fetches instructions, decodes them, and generates the control signals that make every other unit work. It is the manager.

The **processor (CPU)** = ALU + control unit + registers. **Registers** are fast storage inside the processor: PC, IR, MAR, MDR, general purpose registers.

---

## 3.2 Basic operational concepts

A program is a list of instructions stored in memory. The processor runs them one at a time:

1. The **PC (program counter)** holds the address of the next instruction.
2. The instruction is fetched into the **IR (instruction register)**; the PC is incremented.
3. The **control unit decodes** the instruction.
4. Operands are fetched from registers or memory into the ALU.
5. The ALU computes; the result goes to a register or memory.
6. The next instruction is fetched. This is the **fetch-decode-execute cycle**.

**Interrupt:** an event that suspends the running program and transfers control to a service routine.

---

## 3.3 Bus structure

A **bus** is a group of wires shared by the units, used to transfer data, addresses and control signals.

- **Single bus:** one bus connects processor, memory and I/O. Simple and cheap, but only one transfer at a time, so it is slow.
- **Two bus / three bus:** separate buses for addresses and data, or several internal buses, so transfers can overlap. Faster, more expensive.
- **Synchronous bus:** all transfers happen in step with a clock.
- **Asynchronous bus:** uses handshake signals, so fast and slow devices can share it.

---

## 3.4 Performance

**Clock rate R** (cycles per second, Hz). **Clock period P = 1/R**.

**Performance equation (memorize):**

```
        T = N x S / R
```
where N = number of instructions, S = average number of basic steps (clock cycles) per instruction, R = clock rate.

**MIPS** (million instructions per second) = N / (T x 10^6) = R / (S x 10^6).

**SPEC rating** = (running time on reference machine) / (running time on the machine under test). A higher SPEC means a faster machine.

### Worked example (Dec 2025 paper, verified)

A program has **5000 instructions**, average **3 basic steps** per instruction, clock rate **500 kHz**. Find the execution time, MIPS and the clock period.

- **T = N x S / R = 5000 x 3 / 500000 = 0.03 s = 30 ms**
- **Clock period P = 1/R = 1/500000 = 2 microseconds**
- **MIPS = N / (T x 10^6) = 5000 / (0.03 x 10^6) = 0.1667 MIPS**
- Instructions per second = 5000 / 0.03 = **166,667**

---

## 3.5 Memory locations and addresses

Memory is a sequence of **cells**, each holding one word, each with a unique **address**. If memory has 2^k words, the address needs k bits.

**Byte addressability:** each byte has its own address. A word of 4 bytes occupies four addresses. Most modern machines are byte addressable.

**Word alignment:** a word must start at an address that is a multiple of its size.

| Word size | Consecutive aligned word addresses starting at 5000 |
|---|---|
| 16-bit (2 bytes) | 5000, 5002, 5004, 5006, 5008 |
| 32-bit (4 bytes) | 5000, 5004, 5008, 5012, 5016 |
| 64-bit (8 bytes) | 5000, 5008, 5016, 5024, 5032 |

An unaligned access needs two memory reads, so hardware usually forces alignment.

### Big endian and little endian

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

## 3.6 Instruction types

| Type | Work | Example |
|---|---|---|
| Data transfer | move data between memory and registers | LOAD, STORE, MOVE |
| Arithmetic | add, subtract, multiply, divide | ADD, SUB, MUL |
| Logic | bit operations | AND, OR, NOT, XOR, SHIFT |
| Control transfer | change the sequence | BRANCH, JUMP, CALL, RETURN |
| Input/output | talk to devices | IN, OUT |

---

## 3.7 Instruction formats (three, two, one, zero address)

**Three-address:** `ADD R1, R2, R3` means R1 = R2 + R3. One instruction does the whole job, but the instruction is long.

**Two-address:** `ADD R1, R2` means R1 = R1 + R2. Shorter, but it destroys one operand.

**One-address:** an implicit **accumulator**. `LOAD A`, `ADD B`, `STORE C`.

**Zero-address:** a **stack** machine. `PUSH`, `ADD` (pops two, pushes the sum), `POP`.

### Worked comparison: X = (A x B) + (C x D)

- **Three-address:** `MUL A, B, R1` ; `MUL C, D, R2` ; `ADD R1, R2, X`  (3 instructions)
- **Two-address:** `MOVE R1, A` ; `MUL R1, B` ; `MOVE R2, C` ; `MUL R2, D` ; `ADD R1, R2` ; `MOVE X, R1`  (6)
- **One-address:** `LOAD A` ; `MUL B` ; `STORE T` ; `LOAD C` ; `MUL D` ; `ADD T` ; `STORE X`  (7)
- **Zero-address:** `PUSH A` ; `PUSH B` ; `MUL` ; `PUSH C` ; `PUSH D` ; `MUL` ; `ADD` ; `POP X`  (8)

**Conclusion:** three-address needs the fewest instructions but the longest instructions. Zero-address needs the most instructions but the shortest. This is a favourite 6-mark comparison.

---

## 3.8 Instruction execution and straight-line sequencing

The processor repeats: fetch the instruction at the address in PC, increment PC by the instruction length, execute, repeat. Instructions stored one after another run in order; this is **straight-line sequencing**.

**Branching:** a branch instruction loads a new value into the PC, so execution jumps.

**Condition codes (flags):** after an arithmetic or logic instruction the ALU sets flags: **Z (zero), N (negative), C (carry), V (overflow)**. A conditional branch tests a flag, for example `Branch_if_ZERO` or `Branch_if_NEGATIVE`. Using flags means the comparison and the branch are two separate instructions, but the flags cost nothing extra.

### Loop example (add N numbers)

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

## 3.9 Addressing modes (with effective address)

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

### Worked example (June/July 2025 paper, verified)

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

## 3.10 Assembly language programming

**Assembly language** uses mnemonics instead of binary codes. An **assembler** translates it to machine code. **Assembler directives** are not instructions: `ORG` (set location), `DATAWORD` (reserve a word), `RESERVE` (reserve space), `END`.

### Example: Y = (A + B) x (C + D)

```
        LOAD   R1, A
        ADD    R1, B        ; R1 = A + B
        LOAD   R2, C
        ADD    R2, D        ; R2 = C + D
        MUL    R3, R1, R2
        STORE  R3, Y
```

### Subroutine linkage

A **subroutine** is a reusable block of code. The **call** instruction saves the return address (the PC value) in a link register or on the stack, and jumps. The **return** instruction loads that address back into the PC.

### Stack and parameter passing

The **stack** is a last-in-first-out area of memory with a **stack pointer (SP)**. On most machines the stack grows **downward**, so a push does **SP = SP - 4** and then stores, and a pop reads and then does **SP = SP + 4**.

**Parameters** are passed by:
1. **Registers** (fast, but few registers),
2. **Stack** (any number of parameters; the caller pushes them, the callee reads them),
3. **Memory** (a parameter block, whose address is passed).

---

## 3.11 RISC versus CISC (your notes leave this out)

| Point | RISC | CISC |
|---|---|---|
| Instruction set | small, simple | large, complex |
| Instruction length | fixed | variable |
| Addressing modes | few | many |
| Memory access | only LOAD and STORE | many instructions can access memory |
| Registers | many | fewer |
| Cycles per instruction | mostly 1 | many |
| Control unit | hardwired | often microprogrammed |
| Pipelining | easy | difficult |
| Examples | ARM, MIPS, RISC-V | x86, VAX |

*In short:* **RISC = few simple fast instructions. CISC = many complex instructions that each do more.**

---

## 3.12 Quick revision lines

- **Five functional units:** input, memory, ALU, output, control.
- **Fetch-decode-execute:** PC gives the address, IR holds the instruction, PC increments.
- **Performance:** T = N x S / R, and MIPS = R / (S x 10^6).
- **Byte addressable** means every byte has an address; **aligned** words start at multiples of their size.
- **Big endian** puts the MSB first; **little endian** puts the LSB first.
- **Addressing modes** give the EA; autoincrement changes the register after use, autodecrement before.
- **Condition codes** Z, N, C, V make conditional branches possible.
- **Stack** is LIFO, grows downward, SP points to the top.
