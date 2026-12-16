# BCS302 - Model Question Paper I (2023-24 CBCS Scheme)
## Module 5: Basic Processing Unit and Pipelining

---

## Q.09 a) Explain the single bus organization of computers and fundamental concepts with a neat diagram. [10]

### 5.1 Fundamental concepts

The processor executes instructions by moving data between registers and by making the ALU work. A **register transfer** is written as:

```
Ri <- Rj        copy Rj into Ri
R1 <- R2 + R3   ALU adds, result into R1
```

Each step is controlled by signals from the control unit. The **control unit** decides, for every clock cycle, which registers drive the bus and which register loads from it.

#### Single bus organization

All registers connect to **one common bus** through tri-state buffers. Only **one** register can drive the bus in a cycle, so a transfer of two operands needs more than one cycle.

Registers in the processor: **PC** (program counter), **MAR** (memory address register), **MDR** (memory data register), **IR** (instruction register), **Y** and **Z** (temporary ALU registers), general registers **R0 to Rn-1**, and **SP**.

```
        +-----+  +-----+  +-----+  +-----+        +-----------+
        | PC  |  | MAR |  | MDR |  |  IR |  ...   |    ALU    |
        +--+--+  +--+--+  +--+--+  +--+--+        +-----+-----+
           |        |        |        |                 |
        ===+========+========+========+=================+====  common bus
```

**ALU inputs:** the ALU takes one operand from the bus (through **Y**) and the other directly from the bus in the next cycle; the result goes to **Z**. Two cycles are therefore needed for a two-operand operation.

### 5.9 Single bus organization of the data path

#### Definition
In **single bus organization** the ALU and **all the registers** inside the processor are connected by **one common internal bus**. Only **one data word can travel on the bus in one clock cycle**.

#### Block diagram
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

#### Parts and their work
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

#### Points
1. Every register has two gating signals: **Riin** loads the register from the bus and **Riout** places it on the bus. At any time **only one register may have its out signal on**, otherwise the bus gets two values.
2. The ALU has **no storage**, so its result is kept in **Z**.
3. Because the bus carries one word at a time, an ALU operation needs **three steps**: first operand to Y, second operand on the bus and result to Z, then Z back to a register.
4. **Disadvantage:** slow, one transfer per cycle. **Cure:** use two or three buses (section 5.4).

*In short:* **One bus joins PC, MAR, MDR, IR, registers, Y, Z and ALU. One transfer per clock. Y holds operand 1, Z holds the result.**

---

## Q.09 b) Write and explain the control sequence for execution of the instruction Add (R3), R1. [10]

### 5.14 Complete execution of the instruction Add (R3), R1

#### Meaning
Add the contents of the **memory location whose address is in R3** to **register R1**. Result goes to R1. So R1 = [R1] + [[R3]].

#### The actions needed
1. **Fetch** the instruction.
2. **Fetch the first operand** (the memory word pointed to by R3).
3. **Perform the addition.**
4. **Load the result into R1.**

#### Control sequence (7 steps)
| Step | Action | Control signals |
|---|---|---|
| 1 | Fetch: PC to MAR, read, and add 4 to PC | `PCout, MARin, Read, Select4, Add, Zin` |
| 2 | Updated PC from Z back to PC, wait for memory | `Zout, PCin, Yin, WMFC` |
| 3 | Instruction from MDR to IR | `MDRout, IRin` |
| 4 | Address in R3 to MAR, read | `R3out, MARin, Read` |
| 5 | R1 to Y, wait for the memory word | `R1out, Yin, WMFC` |
| 6 | Memory word (MDR) and Y added, result to Z | `MDRout, SelectY, Add, Zin` |
| 7 | Result to R1, end | `Zout, R1in, End` |

#### Explanation of each step
- **Step 1:** PC is put on the bus and loaded into MAR. A **Read** is sent. The **MUX selects the constant 4**, the ALU adds it to the value on the bus (the PC), and the sum PC + 4 goes into Z.
- **Step 2:** Z goes back to PC, so PC now points to the next instruction. The processor **waits (WMFC)** for the instruction to arrive from memory.
- **Step 3:** The instruction is in MDR. It moves to IR. **Steps 1 to 3 are the fetch phase.**
- At the end of step 3 the **decoder reads IR** and the control unit starts the signals for steps 4 to 7. **Steps 4 to 7 are the execution phase.**
- **Step 4:** The address held in R3 is sent to MAR and a read is issued.
- **Step 5:** While memory is reading, **R1 is moved to Y** (done in parallel so that no time is lost). The processor waits for MFC.
- **Step 6:** The operand has arrived in MDR. It goes on the bus (input B), Y is chosen by the MUX (input A), the ALU adds, and the sum is stored in Z.
- **Step 7:** Z goes to R1 and the **End** signal makes the control unit begin a new fetch.

#### Verified by simulation
Starting with PC = 100, R1 = 7, R3 = 2000 and memory[2000] = 35, after these 7 steps **PC = 104** and **R1 = 42** (7 + 35). The result is correct.

*In short:* **Three fetch steps, then R3 to MAR, R1 to Y and wait, MDR plus Y into Z, Z to R1.**

---

## Q.10 a) Explain with an example the different types of hazards that occur during pipelining. [10]

### 5.19 The three hazard types with examples (Model Q.10 a)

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

### 5.18 Pipeline performance and pipeline stalls

#### Ideal performance
With a k stage pipeline, performance can improve **k times**, but only if **no stage ever waits**.

#### Why the ideal is not reached (stalls)
A **stall** is a cycle in which a stage does nothing because it cannot get its input. Any condition that causes a stall is called a **hazard**.

#### Example: an instruction that needs more than one execute cycle (Fig 8.3)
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

#### Three types of hazards
| Hazard | Cause | Example | Cure |
|---|---|---|---|
| **Data hazard** | an operand (source or destination) is **not available when expected** | a previous instruction has not written its result, or a long execute | forwarding, stall, compiler reordering |
| **Instruction (control) hazard** | the **instruction itself is late** | cache miss on fetch, or a branch | better cache, branch prediction, delayed branch |
| **Structural hazard** | **two instructions need the same hardware** in the same cycle | one memory used for both instruction fetch and data access, or a register file with one write port | more hardware (separate caches, more ports) |

#### Structural hazard example (Load instruction, Fig 8.5)
`Load X(R1), R2` computes the address X + [R1] in cycle 4, accesses memory in cycle 5 and writes R2 in cycle 6. So its execute takes **two cycles**. In cycle 6 both this load (writing R2) and the next instruction need the **register file**, which has only one write port. The pipeline **stalls for one cycle**. If the register file had **two write ports** there would be no stall.

#### Effect on performance
1. A pipeline gives **higher throughput, not shorter time per instruction**.
2. **Stalls reduce throughput**: the more stalls, the lower the speedup.
3. Average cycles per instruction (CPI) = 1 + average stall cycles per instruction. Ideal CPI = 1.
4. We must **find every hazard and reduce its effect**.

*In short:* **A stall is a lost cycle. Causes are data, instruction and structural hazards. Pipeline gives throughput, and stalls reduce it.**

---

## Q.10 b) Write and explain the control sequence for the execution of an unconditional branch instruction. [10]

### 5.15 Execution of an unconditional branch instruction (Model Q.10 b)

#### Meaning
`BR X` means **PC = (address of the next instruction) + X**. X is a signed offset stored in the instruction.

#### Control sequence
| Step | Action | Control signals |
|---|---|---|
| 1 | PC to MAR, read, add 4 to PC | `PCout, MARin, Read, Select4, Add, Zin` |
| 2 | Z to PC (PC now points to the next instruction), wait for the instruction | `Zout, PCin, Yin, WMFC` |
| 3 | Instruction from MDR to IR | `MDRout, IRin` |
| 4 | **Offset field of IR to the bus, added to Y (which holds the updated PC), result to Z** | `Offset-field-of-IRout, Add, Zin` |
| 5 | **Z to PC, end** | `Zout, PCin, End` |

#### Points
1. In step 2 the updated PC is also loaded into **Y**, so it is ready for step 4.
2. In step 4 the **offset in the instruction** is placed on the bus and the ALU adds it to **Y** to form the branch target address.
3. Step 5 loads this target into PC, so the next fetch comes from the target.
4. The offset is counted from the **updated PC**, not from the branch instruction itself. Example: branch at address 100, instruction size 4, offset +40, target = (100 + 4) + 40 = **144** (verified).

#### Conditional branch (Branch if N = 1)
Step 4 changes to **"if N = 1, add the offset, else do nothing"**. If the condition is false, PC already holds the next instruction, so the program carries on in sequence.

*In short:* **Fetch three steps, offset of IR plus the updated PC goes to Z, Z goes to PC.**

---
