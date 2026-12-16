# BCS302 - June/July 2024 Exam
## Module 3: Basic Structure of Computers, Instructions and Addressing

---

## Q.5 a) Explain bus structure with diagram, explain how different peripherals are connected to the bus. [10]

### 3.20 Bus structure with how peripherals connect (J24 Q5 a)

#### Bus
A **bus** is a set of **parallel wires** that carries information between the parts of a computer. Each wire carries **one bit**.

#### Three buses
| Bus | Carries | Direction |
|---|---|---|
| **Address bus** | the address of a memory location or I/O device | **one way** (processor to the others) |
| **Data bus** | the data | **both ways** |
| **Control bus** | control signals (read, write, clock, interrupt, bus request) | both ways |

#### Single bus structure
```
  +-----------+   +--------+   +--------+   +---------+
  | Processor |   | Memory |   | Input  |   | Output  |
  +-----+-----+   +----+---+   +----+---+   +----+----+
        |              |            |            |
 =======+==============+============+============+=======  common bus
```
1. **Processor, memory, input and output devices are all connected to one common bus.**
2. **Only two units can communicate at a time.**
3. **Advantages:** simple, low cost, easy to add devices.
4. **Disadvantage:** **slow**, because all transfers share one bus.

#### How peripherals connect
1. Each device has a **unique address**. The processor puts the device address on the **address bus**.
2. An **interface (device controller)** sits between the bus and the device. Its **address decoder** recognises the address.
3. Data moves through the **data and status registers** (for example **DATAIN** for a keyboard and **DATAOUT** for a display).
4. Devices differ greatly in **speed** (a keyboard is very slow, a disk is fast, the processor and memory are fastest). A **buffer register** in the interface holds data temporarily so that a slow device and a fast processor can work together.
5. Memory mapped I/O lets the processor use **ordinary memory instructions** for devices.

*In short:* **Address bus one way, data bus two way, control bus signals. One bus connects everything, a buffer in each interface handles the speed difference.**

---

## Q.5 b) Explain in detail about word alignment of a machine. What are the consecutive addresses of aligned words for 16, 32 and 64 bit word length? [10]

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

## Q.6 a) Write a note on i) Register Transfer Notation (RTN) ii) Assembly Language Notation. [10]

### 3.13 Register Transfer Notation (RTN) and Assembly Language Notation (J24 Q6 a)

#### Register Transfer Notation
A way of **describing a data transfer in symbols**.
1. **Square brackets [ ]** mean "the **contents of**" a location.
2. **The arrow <-** shows the **direction of the transfer** (the destination is on the left).
3. A **location** can be a **register, a memory location, or an I/O register**.

| Statement in words | RTN |
|---|---|
| Transfer the contents of memory location **AMOUNT** into register R0 | **R0 <- [AMOUNT]** |
| Add the contents of R1 and R2 and store the result in R3 | **R3 <- [R1] + [R2]** |
| Store the contents of R4 in memory location SUM | **SUM <- [R4]** |

#### Assembly Language Notation
The **same transfer written as an instruction**: **opcode, source, destination**.

| Operation | RTN | Assembly language |
|---|---|---|
| Move memory to register | R0 <- [AMOUNT] | **Move AMOUNT, R0** |
| Add two registers | R3 <- [R1] + [R2] | **Add R1, R2, R3** |
| Register to memory | SUM <- [R4] | **Move R4, SUM** |
| Constant to register | R0 <- 25 | **Move #25, R0** |

#### Points
1. In RTN the **destination is on the left**. In the assembly notation used here the **destination is on the right**.
2. **#** means an **immediate** value (the number itself).
3. RTN does not say **how** the transfer is done, only **what** is moved. Assembly language is closer to the machine.

*In short:* **RTN uses [ ] for contents and <- for transfer. Assembly language writes the opcode, then source, then destination.**

---

## Q.6 b) Illustrate an indexed addressing mode with an assembly language program to find the sum of Test 1, Test 2 and Test 3 scores of N students. [10]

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

### 3.18 Indexed addressing program: sum of Test 1, Test 2, Test 3 of N students (J24 Q6 b)

#### Indexed addressing
**EA = X + [Ri]** : a **constant X** (the base address of an array) plus the **contents of an index register**. It is ideal for **arrays**.

#### Data layout (one array per test, one word per student)
```
 TEST1 :  test 1 marks of student 1, student 2, ... (one word each)
 TEST2 :  test 2 marks
 TEST3 :  test 3 marks
 SUM   :  total of the three tests for each student (result)
```
#### Program
```
        Move   N, R1              ; R1 = number of students
        Clear  R2                 ; R2 = index (offset of the current student)
LOOP:   Move   TEST1(R2), R0      ; R0 = test 1 of this student   EA = TEST1 + [R2]
        Add    TEST2(R2), R0      ; add test 2
        Add    TEST3(R2), R0      ; add test 3
        Move   R0, SUM(R2)        ; store the total for this student
        Add    #4, R2             ; index moves to the next student
        Decrement R1
        Branch>0 LOOP
```
#### Working
1. The **same instructions work for every student**, only R2 changes.
2. `TEST1(R2)` means **EA = (address TEST1) + (contents of R2)**.
3. R2 steps by **4** (word size), so it moves along the array.

#### Verified by running it
Three students with marks (80,70,90), (60,75,65) and (88,92,79) give totals **240, 200, 259**. This matches the hand sums.

---
