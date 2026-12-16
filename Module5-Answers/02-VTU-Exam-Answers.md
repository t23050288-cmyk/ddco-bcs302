# Module 5: Exam Answers (Textbook Version Asked in VTU)

These are the exact answers the papers ask. The control sequences were simulated step by step on the single bus datapath and give the right result.

---

## 5.9 Single bus organization of the data path

### Definition
In **single bus organization** the ALU and **all the registers** inside the processor are connected by **one common internal bus**. Only **one data word can travel on the bus in one clock cycle**.

### Block diagram
```
             Internal processor bus
   +----+----+----+----+----+----+----+----+---------+
   |    |    |    |    |    |    |    |    |         |
  [PC] [MAR] [MDR] [IR] [R0] ... [Rn-1] [Y]  [TEMP]  |
   |     |     |    |                     |           |
   |  Address  Data |                  [ MUX ]--Constant 4
   |   lines  lines |   Instruction        |
   |     \     /    +-- decoder and     +--[ ALU ]----[Z]---> bus
   |   Memory bus       control logic        ^
   |                    (control signals)    |  Add, Sub, XOR ... (ALU control lines)
```

### Parts and their work
| Part | Work |
|---|---|
| **PC** | holds address of the next instruction |
| **MAR** | holds the address sent to memory. Its input is from the internal bus, its output goes to the memory address lines |
| **MDR** | holds the data read from or written to memory. It has **two inputs and two outputs**: one pair to the **internal bus** and one pair to the **external memory bus** |
| **IR** | holds the instruction being executed. It feeds the **decoder and control logic** |
| **R0 to Rn-1** | general purpose registers |
| **Y** | temporary register that holds the **first operand** of the ALU |
| **Z** | temporary register that holds the **ALU result** |
| **TEMP** | temporary register used by the control unit |
| **MUX** | gives the ALU input A either **register Y** or the **constant 4** (used to increment PC) |
| **ALU** | does arithmetic and logic. Input **A from MUX**, input **B directly from the bus** |
| **Instruction decoder and control logic** | decodes IR and produces the control signals for every step |

### Points
1. Every register has two gating signals: **Riin** loads the register from the bus and **Riout** places it on the bus. At any time **only one register may have its out signal on**, otherwise the bus gets two values.
2. The ALU has **no storage**, so its result is kept in **Z**.
3. Because the bus carries one word at a time, an ALU operation needs **three steps**: first operand to Y, second operand on the bus and result to Z, then Z back to a register.
4. **Disadvantage:** slow, one transfer per cycle. **Cure:** use two or three buses (section 5.4).

*In short:* **One bus joins PC, MAR, MDR, IR, registers, Y, Z and ALU. One transfer per clock. Y holds operand 1, Z holds the result.**

---

## 5.10 Register transfer (gating signals)

### Transfer R1 to R4
1. Set **R1out = 1**. The contents of R1 appear on the bus.
2. Set **R4in = 1**. The data on the bus is loaded into R4 on the next clock edge.

Control signal for this single step: **R1out, R4in**

### Hardware of one register bit
- A **D flip flop** stores the bit.
- A **2 to 1 multiplexer** at its D input chooses between the **bus** and its **own output (feedback)**. When **Riin = 1** the bus value is chosen and gets loaded at the clock edge. When **Riin = 0** the old value is kept.
- The Q output goes to the bus through a **tri state gate**. When **Riout = 1** the gate drives the bus, when **Riout = 0** it is in **high impedance** (disconnected).

*In short:* **Riout puts the register on the bus. Riin copies the bus into the register.**

---

## 5.11 Performing an ALU operation (arithmetic and logic) with input gating

### Why Y and Z are needed
The ALU is a **combinational circuit with no memory**. Both its inputs must stay steady during the operation. Input B comes straight from the bus, so the other operand must be **held in Y** while the bus brings the second operand. The result is caught in **Z**.

### Example R3 = R1 + R2
| Step | Signals | Action |
|---|---|---|
| 1 | `R1out, Yin` | R1 goes through the bus into Y |
| 2 | `R2out, SelectY, Add, Zin` | R2 comes on the bus (input B), Y is chosen by the MUX (input A), ALU adds, sum is stored in Z |
| 3 | `Zout, R3in` | Z goes on the bus and into R3 |

### Input gating diagram (what is gated at each register)
```
 bus ---[Yin gate]---> [ Y ] --------------------+
                                                  v
 Constant 4 -----------------------------> [ MUX ] (Select Y / Select4)
                                                  |  A
 bus ---------------------------------------------+--> B   [ ALU ] ---[Zin gate]---> [ Z ]
                                                          ^ Add, Sub, AND, OR, XOR (ALU control lines)
 [ Z ] ---[Zout gate]---> bus
```
**Signals used:** `Yin`, `Select Y` or `Select4`, the ALU function line, `Zin`, `Zout`. A logic operation (AND, OR, XOR) uses the same three steps with a different ALU function line.

*In short:* **Operand 1 goes to Y, operand 2 is on the bus, ALU result goes to Z, Z goes to the destination. Three steps.**

---

## 5.12 Fetching a word from memory

### Memory read steps
1. The processor places the **address in MAR**.
2. The control unit sends the **Read** signal to memory.
3. The processor **waits** for the memory to finish. Memory sets **MFC (Memory Function Completed)** to 1.
4. The data is loaded into **MDR** from the memory bus.
5. From MDR it goes onto the internal bus to the required register.

### Why MFC is needed
Memory is **slower** than the processor and its **response time varies**. The processor must **wait until MFC arrives**. The signal that makes the control unit wait is **WMFC**.

### Signals for the instruction Move (R1), R2  (the memory location whose address is in R1 goes to R2)
| Step | Signals | Action |
|---|---|---|
| 1 | `R1out, MARin, Read` | address from R1 to MAR, read command issued |
| 2 | `MDRinE, WMFC` | MDR loads from the external memory bus when MFC comes |
| 3 | `MDRout, R2in` | MDR goes through the bus to R2 |

### Control signals of MDR and MAR
| Register | Signal | Meaning |
|---|---|---|
| MDR | `MDRin`, `MDRout` | connection to the **internal** bus |
| MDR | `MDRinE`, `MDRoutE` | connection to the **external** memory bus |
| MAR | `MARin` | load from internal bus |
| MAR | (output) | goes to the memory address lines |

### Timing of a memory read (write this)
```
 Clock       ‾|_|‾|_|‾|_|‾|_|‾|_|
 MARin       _|‾‾|_______________      address loaded in step 1
 Read        _|‾‾|________________     read command goes out
 MDRinE      ___|‾‾‾‾‾‾‾‾‾‾‾‾|____     MDR waiting for data
 MFC         ____________|‾‾|______    memory says done
 MDRout      _______________|‾‾|__     data to the bus in step 3
```
The read takes **several clock cycles** because of the wait for MFC.

*In short:* **Address to MAR, Read, wait for MFC, data into MDR, MDR to register. Signals R1out MARin Read, then MDRinE WMFC, then MDRout R2in.**

---

## 5.13 Storing a word in memory

### Steps
1. The **address** goes to MAR.
2. The **data** goes to MDR.
3. The control unit sends **Write**.
4. The processor **waits for MFC** so that the memory has finished storing.

### Signals for Move R2, (R1)  (the contents of R2 are stored at the address in R1)
| Step | Signals | Action |
|---|---|---|
| 1 | `R1out, MARin` | address from R1 to MAR |
| 2 | `R2out, MDRin, Write` | data from R2 to MDR, write command issued |
| 3 | `MDRoutE, WMFC` | MDR puts data on the external bus, wait for MFC |

*In short:* **Address in MAR, data in MDR, Write, wait for MFC.**

---

## 5.14 Complete execution of the instruction Add (R3), R1

### Meaning
Add the contents of the **memory location whose address is in R3** to **register R1**. Result goes to R1. So R1 = [R1] + [[R3]].

### The actions needed
1. **Fetch** the instruction.
2. **Fetch the first operand** (the memory word pointed to by R3).
3. **Perform the addition.**
4. **Load the result into R1.**

### Control sequence (7 steps)
| Step | Action | Control signals |
|---|---|---|
| 1 | Fetch: PC to MAR, read, and add 4 to PC | `PCout, MARin, Read, Select4, Add, Zin` |
| 2 | Updated PC from Z back to PC, wait for memory | `Zout, PCin, Yin, WMFC` |
| 3 | Instruction from MDR to IR | `MDRout, IRin` |
| 4 | Address in R3 to MAR, read | `R3out, MARin, Read` |
| 5 | R1 to Y, wait for the memory word | `R1out, Yin, WMFC` |
| 6 | Memory word (MDR) and Y added, result to Z | `MDRout, SelectY, Add, Zin` |
| 7 | Result to R1, end | `Zout, R1in, End` |

### Explanation of each step
- **Step 1:** PC is put on the bus and loaded into MAR. A **Read** is sent. The **MUX selects the constant 4**, the ALU adds it to the value on the bus (the PC), and the sum PC + 4 goes into Z.
- **Step 2:** Z goes back to PC, so PC now points to the next instruction. The processor **waits (WMFC)** for the instruction to arrive from memory.
- **Step 3:** The instruction is in MDR. It moves to IR. **Steps 1 to 3 are the fetch phase.**
- At the end of step 3 the **decoder reads IR** and the control unit starts the signals for steps 4 to 7. **Steps 4 to 7 are the execution phase.**
- **Step 4:** The address held in R3 is sent to MAR and a read is issued.
- **Step 5:** While memory is reading, **R1 is moved to Y** (done in parallel so that no time is lost). The processor waits for MFC.
- **Step 6:** The operand has arrived in MDR. It goes on the bus (input B), Y is chosen by the MUX (input A), the ALU adds, and the sum is stored in Z.
- **Step 7:** Z goes to R1 and the **End** signal makes the control unit begin a new fetch.

### Verified by simulation
Starting with PC = 100, R1 = 7, R3 = 2000 and memory[2000] = 35, after these 7 steps **PC = 104** and **R1 = 42** (7 + 35). The result is correct.

*In short:* **Three fetch steps, then R3 to MAR, R1 to Y and wait, MDR plus Y into Z, Z to R1.**

---

## 5.15 Execution of an unconditional branch instruction (Model Q.10 b)

### Meaning
`BR X` means **PC = (address of the next instruction) + X**. X is a signed offset stored in the instruction.

### Control sequence
| Step | Action | Control signals |
|---|---|---|
| 1 | PC to MAR, read, add 4 to PC | `PCout, MARin, Read, Select4, Add, Zin` |
| 2 | Z to PC (PC now points to the next instruction), wait for the instruction | `Zout, PCin, Yin, WMFC` |
| 3 | Instruction from MDR to IR | `MDRout, IRin` |
| 4 | **Offset field of IR to the bus, added to Y (which holds the updated PC), result to Z** | `Offset-field-of-IRout, Add, Zin` |
| 5 | **Z to PC, end** | `Zout, PCin, End` |

### Points
1. In step 2 the updated PC is also loaded into **Y**, so it is ready for step 4.
2. In step 4 the **offset in the instruction** is placed on the bus and the ALU adds it to **Y** to form the branch target address.
3. Step 5 loads this target into PC, so the next fetch comes from the target.
4. The offset is counted from the **updated PC**, not from the branch instruction itself. Example: branch at address 100, instruction size 4, offset +40, target = (100 + 4) + 40 = **144** (verified).

### Conditional branch (Branch if N = 1)
Step 4 changes to **"if N = 1, add the offset, else do nothing"**. If the condition is false, PC already holds the next instruction, so the program carries on in sequence.

*In short:* **Fetch three steps, offset of IR plus the updated PC goes to Z, Z goes to PC.**

---

## 5.16 Basic idea of instruction pipelining

### Definition
**Pipelining** is a technique in which the **execution of several instructions is overlapped**. The processor is divided into **stages**, and each stage works on a **different instruction at the same time**, like cars in an assembly line.

### Without pipelining (sequential)
An instruction does **Fetch (F)** then **Execute (E)**, and the next instruction starts only after it finishes. Time for 3 instructions is 6 cycles.
```
 Clock:   1    2    3    4    5    6
 I1      F1   E1
 I2                 F2   E2
 I3                           F3   E3
```

### With a two stage pipeline
Two units are used: a **fetch unit** and an **execution unit**, with an **interstage buffer B1** between them. While I1 executes, I2 is fetched. Time for 3 instructions is 4 cycles.
```
 Clock:   1    2    3    4
 I1      F1   E1
 I2           F2   E2
 I3                F3   E3
```
The completion rate becomes **nearly double**.

### Four stage pipeline (most asked)
| Stage | Work |
|---|---|
| **F (Fetch)** | read the instruction from memory (cache) |
| **D (Decode)** | decode the instruction and **read the source operands** |
| **E (Execute)** | perform the operation |
| **W (Write)** | store the result in the destination |

```
 Clock cycle:  1    2    3    4    5    6    7
 I1           F1   D1   E1   W1
 I2                F2   D2   E2   W2
 I3                     F3   D3   E3   W3
 I4                          F4   D4   E4   W4
```
### Hardware organization
```
 [F: Fetch] -> B1 -> [D: Decode and read operands] -> B2 -> [E: Execute] -> B3 -> [W: Write results]
```
**Interstage buffers B1, B2, B3** carry everything the next stage needs (instruction, operands, the operation, the destination). For example in clock cycle 4:
- **B1** holds I3 (fetched in cycle 3, being decoded).
- **B2** holds the source operands and the operation for I2, and also the destination information so that stage W can use it later.
- **B3** holds the result and the destination of I1.

### Points
1. In cycle 4 **four instructions are in progress**, one in each stage.
2. The **pipeline does not make one instruction faster**. It increases **throughput** (instructions completed per second).
3. Ideal: after the pipe fills, **one instruction completes every cycle**.
4. Four stages need **four independent hardware units**.

### Verified numbers
With k stages and n instructions: pipelined time = k + n - 1 cycles. For k = 4, n = 4 this gives **7 cycles** (seen in the diagram), against 16 cycles without pipelining.

*In short:* **Overlap F D E W. Buffers B1 B2 B3 between stages. Throughput goes up, a single instruction is not faster.**

---

## 5.17 Role of cache memory in pipelining

### The problem
Every stage must finish in **one clock cycle**, so the **clock period must equal the slowest stage**. A stage that finishes early sits idle.
The **fetch** stage reads an instruction from memory. **Main memory access can take about 10 times** as long as a basic stage operation such as adding two numbers. If every fetch went to main memory, the clock would have to be 10 times slower and **pipelining would give almost no gain**.

### The solution: cache
A **cache on the processor chip** can be read in about **the same time as any other basic operation inside the processor**. So:
1. The fetch stage reads from the cache in **one cycle**.
2. All stages take **about the same time**, so the clock period can be short.
3. The pipeline stays full and one instruction completes every cycle.

### When the cache misses
If the instruction is **not in the cache** (a **cache miss**), the fetch must go to main memory and takes many cycles. The pipeline **stalls**.

*Example (cache miss in F2):* I1 goes through normally. I2 starts its fetch in cycle 2 and the word arrives only at the end of cycle 5, so **F2 occupies cycles 2 to 5**. The decode unit is **idle in cycles 3 to 5**, the execute unit **idle in cycles 4 to 6** and the write unit **idle in cycles 5 to 7**. These idle periods are called **stalls or bubbles**.

### Separate caches
**Instruction cache and data cache** are kept apart so that a fetch and a data access in the same cycle do not collide (avoids a structural hazard).

*In short:* **Cache makes fetch as fast as other stages, so the clock stays fast. A cache miss stalls the pipeline.**

---

## 5.18 Pipeline performance and pipeline stalls

### Ideal performance
With a k stage pipeline, performance can improve **k times**, but only if **no stage ever waits**.

### Why the ideal is not reached (stalls)
A **stall** is a cycle in which a stage does nothing because it cannot get its input. Any condition that causes a stall is called a **hazard**.

### Example: an instruction that needs more than one execute cycle (Fig 8.3)
Suppose I2 needs **3 cycles** in the execute stage (for example a divide).
```
 Clock:   1    2    3    4    5    6    7    8    9
 I1      F1   D1   E1   W1
 I2           F2   D2   E2   E2   E2   W2
 I3                F3   D3   .    .    E3   W3
 I4                     F4   .    .    D4   E4   W4
 I5                                     F5   D5   E5
```
- E2 takes cycles 4, 5, 6. W has nothing to do in cycles 5 and 6.
- The information in buffer B2 must stay until E2 is over, so D cannot accept I3, and F cannot accept I4: **D4 and F5 are postponed**.
- The pipeline is **stalled for 2 clock cycles**. Normal operation resumes in cycle 7.
- Verified: 5 instructions that would finish in cycle 8 now finish in cycle 10, a **2 cycle loss**.

### Three types of hazards
| Hazard | Cause | Example | Cure |
|---|---|---|---|
| **Data hazard** | an operand (source or destination) is **not available when expected** | a previous instruction has not written its result, or a long execute | forwarding, stall, compiler reordering |
| **Instruction (control) hazard** | the **instruction itself is late** | cache miss on fetch, or a branch | better cache, branch prediction, delayed branch |
| **Structural hazard** | **two instructions need the same hardware** in the same cycle | one memory used for both instruction fetch and data access, or a register file with one write port | more hardware (separate caches, more ports) |

### Structural hazard example (Load instruction, Fig 8.5)
`Load X(R1), R2` computes the address X + [R1] in cycle 4, accesses memory in cycle 5 and writes R2 in cycle 6. So its execute takes **two cycles**. In cycle 6 both this load (writing R2) and the next instruction need the **register file**, which has only one write port. The pipeline **stalls for one cycle**. If the register file had **two write ports** there would be no stall.

### Effect on performance
1. A pipeline gives **higher throughput, not shorter time per instruction**.
2. **Stalls reduce throughput**: the more stalls, the lower the speedup.
3. Average cycles per instruction (CPI) = 1 + average stall cycles per instruction. Ideal CPI = 1.
4. We must **find every hazard and reduce its effect**.

*In short:* **A stall is a lost cycle. Causes are data, instruction and structural hazards. Pipeline gives throughput, and stalls reduce it.**

---

## 5.19 The three hazard types with examples (Model Q.10 a)

### 1. Data hazard
```
 ADD R1, R2, R3     ; writes R1 in cycle 5 (W stage)
 SUB R4, R1, R5     ; needs R1 in decode (cycle 3)  -> R1 is not ready
```
The SUB reads old R1. **Cure:** forward the ALU result of the ADD directly to the SUB (**operand forwarding**), or **stall** the SUB for 2 cycles, or let the **compiler** insert an independent instruction.

### 2. Instruction (control) hazard
A **branch** instruction decides the next address only after it executes. The next instructions already fetched may be wrong and must be thrown away. A **cache miss** on an instruction fetch (Fig 8.4) also stalls the pipeline. **Cure:** branch prediction, delayed branch, a good cache.

### 3. Structural hazard
Two instructions need the **same resource** in the same cycle, for example the single memory for **instruction fetch and data load** in the same cycle. **Cure:** separate instruction and data caches, more register ports.

*In short:* **Data: operand not ready. Instruction: next instruction not available or wrong. Structural: same hardware needed twice.**
