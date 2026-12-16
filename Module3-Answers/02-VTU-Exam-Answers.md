# Module 3: Extra Exam Answers (asked in VTU, missing from the notes)

---

## 3.13 Register Transfer Notation (RTN) and Assembly Language Notation (J24 Q6 a)

### Register Transfer Notation
A way of **describing a data transfer in symbols**.
1. **Square brackets [ ]** mean "the **contents of**" a location.
2. **The arrow <-** shows the **direction of the transfer** (the destination is on the left).
3. A **location** can be a **register, a memory location, or an I/O register**.

| Statement in words | RTN |
|---|---|
| Transfer the contents of memory location **AMOUNT** into register R0 | **R0 <- [AMOUNT]** |
| Add the contents of R1 and R2 and store the result in R3 | **R3 <- [R1] + [R2]** |
| Store the contents of R4 in memory location SUM | **SUM <- [R4]** |

### Assembly Language Notation
The **same transfer written as an instruction**: **opcode, source, destination**.

| Operation | RTN | Assembly language |
|---|---|---|
| Move memory to register | R0 <- [AMOUNT] | **Move AMOUNT, R0** |
| Add two registers | R3 <- [R1] + [R2] | **Add R1, R2, R3** |
| Register to memory | SUM <- [R4] | **Move R4, SUM** |
| Constant to register | R0 <- 25 | **Move #25, R0** |

### Points
1. In RTN the **destination is on the left**. In the assembly notation used here the **destination is on the right**.
2. **#** means an **immediate** value (the number itself).
3. RTN does not say **how** the transfer is done, only **what** is moved. Assembly language is closer to the machine.

*In short:* **RTN uses [ ] for contents and <- for transfer. Assembly language writes the opcode, then source, then destination.**

---

## 3.14 Instruction execution and sequencing for C <- [A] + [B] (J25 Q5 c, Model Q.05 a, D24 Q6 b)

### Meaning
Add the contents of memory location **A** to the contents of **B** and store the sum in **C**.

### Using three address, two address and one address instructions (Model Q.05 a)
| Format | Program | Number of instructions |
|---|---|---|
| **Three address** | `Add A, B, C` | **1** |
| **Two address** | `Move A, R0` then `Add B, R0` then `Move R0, C` | **3** |
| **One address** (accumulator) | `Load A` then `Add B` then `Store C` | **3** |

The **two address** form is the **3 instruction program** of the textbook: C <- [A] + [B].

### Straight line sequencing (the 3 instruction program in memory)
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

### Instruction execution in two phases
| Phase | Steps |
|---|---|
| **Fetch phase** | IR <- [[PC]] (the instruction whose address is in PC is read into IR), then PC <- [PC] + 4 |
| **Execute phase** | decode the opcode, read the operand (from memory or a register), perform the operation, store the result |

*In short:* **Fetch IR from PC, PC = PC + 4, execute. Repeat. Three address needs one instruction, two or one address need three.**

---

## 3.15 Program to add a list of N numbers using auto increment addressing (J25M Q6 b)

### Idea
Keep the **address of the next number in R2**. Use **(R2)+** which **reads the number and then increments R2 by 4** automatically. This removes the separate "increment pointer" instruction.

### Program
```
        Move   N, R1            ; R1 = number of elements (loop counter)
        Move   #NUM1, R2        ; R2 = address of the first number (pointer)
        Clear  R0               ; R0 = 0 (the running sum)
LOOP:   Add    (R2)+, R0        ; R0 = R0 + [R2], then R2 = R2 + 4
        Decrement R1            ; R1 = R1 - 1
        Branch>0 LOOP           ; repeat while R1 > 0
        Move   R0, SUM          ; store the final sum
```

### Memory diagram (data and program)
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

### Verified by running it
Data 5, 10, 15, 20, 25 with N = 5 gives **SUM = 75** (correct). The loop ran 5 times.

*In short:* **R1 counter, R2 pointer, R0 sum. Add (R2)+,R0 adds and moves the pointer. Decrement and Branch>0 make the loop.**

---

## 3.16 Branching: loop to add n numbers with block diagram (D25 Q6 a, J25 Q6 c, J24S Q6 a)

### Branch instruction
A **branch instruction loads a new address into PC**, so the next instruction comes from that address instead of the next sequential one.

### Conditional branch
`Branch>0 LOOP` : **if the result of the previous instruction is greater than zero, PC <- LOOP**. Otherwise execution **continues with the next instruction**.
The decision uses the **condition code flags** (N, Z, V, C) set by the previous instruction.

### Flow diagram of the loop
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

### Without a loop (why it is bad)
Adding n numbers with n separate Add instructions needs **n instructions** and the program grows with n. A loop of **7 instructions works for any n**.

*In short:* **Branch>0 jumps back while the counter is above zero. The loop repeats n times and then falls through.**

---

## 3.17 Program to add n numbers using indirect addressing (Model Q.06 a)

### Idea
The **register R2 contains the address of the operand**. `(R2)` means "the memory word **whose address is in R2**" (**register indirect**). The pointer is moved on by a separate Add.

### Program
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
### Points
1. **Indirect through register:** EA = [R2], the operand is at the address stored in R2.
2. The pointer is advanced by **4** because each number is a 32 bit word.
3. Auto increment `(R2)+` would combine the Add and the pointer update.

### Verified by running it
Data 5, 10, 15, 20, 25 with N = 5 gives **SUM = 75**.

---

## 3.18 Indexed addressing program: sum of Test 1, Test 2, Test 3 of N students (J24 Q6 b)

### Indexed addressing
**EA = X + [Ri]** : a **constant X** (the base address of an array) plus the **contents of an index register**. It is ideal for **arrays**.

### Data layout (one array per test, one word per student)
```
 TEST1 :  test 1 marks of student 1, student 2, ... (one word each)
 TEST2 :  test 2 marks
 TEST3 :  test 3 marks
 SUM   :  total of the three tests for each student (result)
```
### Program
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
### Working
1. The **same instructions work for every student**, only R2 changes.
2. `TEST1(R2)` means **EA = (address TEST1) + (contents of R2)**.
3. R2 steps by **4** (word size), so it moves along the array.

### Verified by running it
Three students with marks (80,70,90), (60,75,65) and (88,92,79) give totals **240, 200, 259**. This matches the hand sums.

---

## 3.19 Basic operational concepts of a computer (J24S Q5 a, D23 Q6 b, D24 Q5 a, Model Q.05 b)

The full answer with the diagram of the processor and memory connection, the function of **PC, IR, MAR, MDR, general registers and ALU**, and the **steps of instruction execution** is in **section 3.2 (basic operational concepts)** and **3.8 (instruction execution and straight line sequencing)** of file 01.

### Quick revision of the connection between processor and memory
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

## 3.20 Bus structure with how peripherals connect (J24 Q5 a)

### Bus
A **bus** is a set of **parallel wires** that carries information between the parts of a computer. Each wire carries **one bit**.

### Three buses
| Bus | Carries | Direction |
|---|---|---|
| **Address bus** | the address of a memory location or I/O device | **one way** (processor to the others) |
| **Data bus** | the data | **both ways** |
| **Control bus** | control signals (read, write, clock, interrupt, bus request) | both ways |

### Single bus structure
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

### How peripherals connect
1. Each device has a **unique address**. The processor puts the device address on the **address bus**.
2. An **interface (device controller)** sits between the bus and the device. Its **address decoder** recognises the address.
3. Data moves through the **data and status registers** (for example **DATAIN** for a keyboard and **DATAOUT** for a display).
4. Devices differ greatly in **speed** (a keyboard is very slow, a disk is fast, the processor and memory are fastest). A **buffer register** in the interface holds data temporarily so that a slow device and a fast processor can work together.
5. Memory mapped I/O lets the processor use **ordinary memory instructions** for devices.

*In short:* **Address bus one way, data bus two way, control bus signals. One bus connects everything, a buffer in each interface handles the speed difference.**
