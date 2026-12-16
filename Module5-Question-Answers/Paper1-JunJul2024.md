# BCS302 - June/July 2024 Exam
## Module 5: Basic Processing Unit and Pipelining

---

## Q.9 a) Explain the process of fetching a word from memory in the processor. [10]

### 5.12 Fetching a word from memory

#### Memory read steps
1. The processor places the **address in MAR**.
2. The control unit sends the **Read** signal to memory.
3. The processor **waits** for the memory to finish. Memory sets **MFC (Memory Function Completed)** to 1.
4. The data is loaded into **MDR** from the memory bus.
5. From MDR it goes onto the internal bus to the required register.

#### Why MFC is needed
Memory is **slower** than the processor and its **response time varies**. The processor must **wait until MFC arrives**. The signal that makes the control unit wait is **WMFC**.

#### Signals for the instruction Move (R1), R2  (the memory location whose address is in R1 goes to R2)
| Step | Signals | Action |
|---|---|---|
| 1 | `R1out, MARin, Read` | address from R1 to MAR, read command issued |
| 2 | `MDRinE, WMFC` | MDR loads from the external memory bus when MFC comes |
| 3 | `MDRout, R2in` | MDR goes through the bus to R2 |

#### Control signals of MDR and MAR
| Register | Signal | Meaning |
|---|---|---|
| MDR | `MDRin`, `MDRout` | connection to the **internal** bus |
| MDR | `MDRinE`, `MDRoutE` | connection to the **external** memory bus |
| MAR | `MARin` | load from internal bus |
| MAR | (output) | goes to the memory address lines |

#### Timing of a memory read (write this)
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

## Q.9 b) With a diagram, explain the single bus organization of the data path inside a processor. [10]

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

## Q.10 a) Describe how an ALU performs arithmetic and logic operations along with input gating diagrams. [10]

### 5.11 Performing an ALU operation (arithmetic and logic) with input gating

#### Why Y and Z are needed
The ALU is a **combinational circuit with no memory**. Both its inputs must stay steady during the operation. Input B comes straight from the bus, so the other operand must be **held in Y** while the bus brings the second operand. The result is caught in **Z**.

#### Example R3 = R1 + R2
| Step | Signals | Action |
|---|---|---|
| 1 | `R1out, Yin` | R1 goes through the bus into Y |
| 2 | `R2out, SelectY, Add, Zin` | R2 comes on the bus (input B), Y is chosen by the MUX (input A), ALU adds, sum is stored in Z |
| 3 | `Zout, R3in` | Z goes on the bus and into R3 |

#### Input gating diagram (what is gated at each register)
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

## Q.10 b) Explain the complete set of operations involved in executing the instruction Add (R3), R1 along with the control sequence. [10]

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
