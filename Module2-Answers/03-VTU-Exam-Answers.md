# Module 2: Extra Exam Answers (asked in VTU, missing from the notes)

---

## 3.1 Differences between latch and flip flop (Model Q.03 a)

| Latch | Flip flop |
|---|---|
| **Level triggered**: output follows the input **all the time the enable is active** | **Edge triggered**: output changes **only at the clock edge** (rising or falling) |
| Has an **enable (gate)** input | Has a **clock** input |
| Output can **change many times** during one enable pulse (transparent) | Output changes **once per clock edge** |
| **Simple**, fewer gates | Needs more gates (two latches, master and slave) |
| Can give **race through** when feedback exists | Edge triggering **avoids** the problem |
| Used for **temporary storage** and as a building block | Used in **registers, counters, memory** and synchronous circuits |
| Example: SR latch, gated D latch | Example: D, JK, T flip flop |

**Common points:** both are **bistable** (two stable states) and store **one bit**.

*In short:* **Latch is level sensitive, flip flop is edge sensitive.**

---

## 3.2 Clocked D flip flop, positive edge triggered (J24S Q4 b, J25M Q4 b)

### Definition
A **D (delay or data) flip flop** copies the input **D to the output Q at the active clock edge**. It has **one data input**, so the invalid state of the SR flip flop **cannot occur**.

### Construction
A **gated SR latch** with an **inverter between S and R**: S = D and R = D'. So S and R are always opposite.

### Symbol and function table
```
        +-----+
   D ---| D  Q|--- Q
 CLK -->|>  Q'|--- Q'
        +-----+
```
| CLK | D | Q(next) | Action |
|---|---|---|---|
| 0, 1 or falling | X | Q | **no change** |
| rising edge | 0 | **0** | reset |
| rising edge | 1 | **1** | set |

**Characteristic equation: Q(t+1) = D**

### Operation of the positive edge triggered D flip flop
It is made of **two latches in series (master and slave)** or by three SR latches. At the **rising edge of the clock** the value of D at that moment is **sampled and stored**, and **then the input is ignored** until the next edge. So Q changes only at the rising edge.

### Timing diagram
```
 CLK  _|‾‾|__|‾‾|__|‾‾|__
 D    __|‾‾‾‾‾‾|__________
 Q    ____|‾‾‾‾‾‾‾‾|_______    Q follows D, but only at the rising edge
```

### Points
1. Setup time and hold time of D around the clock edge must be met.
2. Used in registers, counters and shift registers.

*In short:* **D flip flop: Q takes D at the clock edge. Q(t+1) = D.**

---

## 3.3 SR flip flop and characteristic tables (D25 Q4 c, J25 Q4 c)

### Clocked SR flip flop
| CLK | S | R | Q(next) | Action |
|---|---|---|---|---|
| 0 | X | X | Q | no change |
| 1 | 0 | 0 | Q | **no change** |
| 1 | 0 | 1 | 0 | **reset** |
| 1 | 1 | 0 | 1 | **set** |
| 1 | 1 | 1 | ? | **invalid (forbidden)** |

**Characteristic equation: Q(t+1) = S + R'Q  with the condition S . R = 0**

### Characteristic table (Q, inputs and next state)
| Q | S | R | Q(t+1) |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | X |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | X |

### Summary of all four flip flops (characteristic equation and excitation table)
| Flip flop | Characteristic equation | Excitation table (Q to Q+: inputs needed) |
|---|---|---|
| **SR** | Q+ = S + R'Q (SR = 0) | 0 to 0: S=0, R=X  0 to 1: S=1, R=0  1 to 0: S=0, R=1  1 to 1: S=X, R=0 |
| **JK** | Q+ = JQ' + K'Q | 0 to 0: J=0, K=X  0 to 1: J=1, K=X  1 to 0: J=X, K=1  1 to 1: J=X, K=0 |
| **D** | Q+ = D | 0 to 0: D=0  0 to 1: D=1  1 to 0: D=0  1 to 1: D=1 |
| **T** | Q+ = T xor Q | 0 to 0: T=0  0 to 1: T=1  1 to 0: T=1  1 to 1: T=0 |

**Characteristic table** gives next state from present state and inputs. **Excitation table** gives the inputs needed for a wanted state change. Excitation tables are used to **design counters**.

### FSM (state diagram) representation
**SR:** two states. State 0 goes to 1 on S = 1. State 1 goes to 0 on R = 1. Self loops: state 0 stays on S = 0, state 1 stays on R = 0.
```
        S=1                     J=1 (K=X)
   (0) -------> (1)       (0) -----------> (1)
   (0) <------- (1)       (0) <----------- (1)
        R=1                     K=1 (J=X)
```
**JK:** state 0 to 1 when J = 1, state 1 to 0 when K = 1.
**D:** state follows D. **T:** state toggles when T = 1.

### Verification
SR, JK and T characteristic equations and the JK excitation table were checked on every input row.

*In short:* **SR: S + R'Q. JK: JQ' + K'Q. D: D. T: T xor Q. Excitation table is the reverse of the characteristic table.**

---

## 3.4 Design a 9:1 multiplexer using 2:1 multiplexers (D23 Q4 b)

### Definition
A **multiplexer (MUX)** selects **one of many data inputs** and sends it to **one output**. With **n select lines** it has **2^n data inputs**.

### Number of 2:1 MUX needed
An **n:1 MUX needs (n - 1) 2:1 MUXes**. For 9:1: **9 - 1 = 8 two to one multiplexers** (verified).

### Design (select lines S3 S2 S1 S0, 4 bits because 9 > 8)
```
 Level 1 (select S0):  M1(I0,I1)  M2(I2,I3)  M3(I4,I5)  M4(I6,I7)     4 muxes
 Level 2 (select S1):  M5(M1,M2)  M6(M3,M4)                           2 muxes
 Level 3 (select S2):  M7(M5,M6)    =  8:1 multiplexer                  1 mux
 Level 4 (select S3):  M8(M7, I8)   =  9:1 multiplexer                  1 mux
```
### Truth idea
- **S3 = 1** gives I8 (the select value is 8).
- **S3 = 0** gives the 8:1 part: select lines S2 S1 S0 pick I0 to I7.

Tested on all 512 data patterns and all 9 select values: output always equals the selected input.

*In short:* **8 two to one MUXes in a tree of 4, 2, 1 and a last one for I8.**

---

## 3.5 Implement Y = Sum(0,1,6,7,8,9,10,11,12,14) using 16:1 and 8:1 MUX (Model Q.03 c)

### Using a 16:1 MUX (A B C D are the select lines)
Connect **1 to the inputs whose number is a minterm and 0 to the others**:

| Input | I0 | I1 | I2 | I3 | I4 | I5 | I6 | I7 | I8 | I9 | I10 | I11 | I12 | I13 | I14 | I15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Connect | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 | 1 | 0 |

### Using an 8:1 MUX (A B C are the select lines, D is the data)
For each pair of minterms (2k, 2k+1) look at F for D = 0 and D = 1:
| Select ABC | m(2k) | m(2k+1) | Input |
|---|---|---|---|
| 000 | 1 | 1 | **1** |
| 001 | 0 | 0 | **0** |
| 010 | 0 | 0 | **0** |
| 011 | 1 | 1 | **1** |
| 100 | 1 | 1 | **1** |
| 101 | 1 | 1 | **1** |
| 110 | 1 | 0 | **D'** |
| 111 | 1 | 0 | **D'** |

**I0 = 1, I1 = 0, I2 = 0, I3 = 1, I4 = 1, I5 = 1, I6 = D', I7 = D'** (verified on all 16 rows).
The rule: **both 1 gives 1, both 0 gives 0, (0,1) gives D, (1,0) gives D'**.

---

## 3.6 Different modeling styles in Verilog (Model Q.04 a)

Answered in full in **Module 1, file 05-Verilog-Basics.md, section 5.2** (gate level, dataflow, behavioral and switch level, with the same circuit written in each style).

---

## 3.7 Four bit adder using four full adders (J25 Q4 b, Model Q.03 b)

### Block diagram
```
  A3 B3     A2 B2     A1 B1     A0 B0
   |  |      |  |      |  |      |  |
 +-v--v-+  +-v--v-+  +-v--v-+  +-v--v-+
 | FA3  |<-| FA2  |<-| FA1  |<-| FA0  |<-- C0 = 0 (carry in)
 +--+--+C3 +--+--+C2 +--+--+C1 +--+---+
  C4 S3      S2         S1         S0
```
### Working
1. Each **full adder adds one bit of A, one bit of B and the carry from the previous stage**, giving a sum bit and a carry out.
2. **The carry out of each stage is the carry in of the next stage.** The carry **ripples** from the LSB to the MSB, so it is also called a **ripple carry adder**.
3. **C0 = 0** for plain addition. Output is **C4 S3 S2 S1 S0**.
4. **Sum:** Si = Ai xor Bi xor Ci. **Carry:** Ci+1 = AiBi + BiCi + AiCi.

### Example 0111 + 0101
| Stage | A | B | Cin | Sum | Cout |
|---|---|---|---|---|---|
| 0 | 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 0 | 1 | 0 | 1 |
| 2 | 1 | 1 | 1 | 1 | 1 |
| 3 | 0 | 0 | 1 | 1 | 0 |

Result **S3 S2 S1 S0 = 1100** with C4 = 0, which is 7 + 5 = **12**. Correct (checked by program).

### Disadvantage
The sum of a stage is valid only after the carry arrives from the previous stage. For n bits the delay is **2n gate delays**, which is slow. The **carry look ahead adder** removes this delay (Module 2 file 01, section 1.4).

*In short:* **Four full adders in a chain, carry of one is the carry in of the next. Slow because the carry ripples.**

---

## 3.8 Full adder using a 3:8 decoder (J24 Q3 b, J25M Q3 b)

### Full adder functions
**Sum S(x,y,z) = Sum m(1, 2, 4, 7)** and **Carry C(x,y,z) = Sum m(3, 5, 6, 7)**.

### Method
1. Take a **3:8 decoder**. It gives **all eight minterms** Y0 to Y7 for the inputs x, y, z.
2. Connect the outputs **Y1, Y2, Y4, Y7 to one OR gate** to get **S**.
3. Connect the outputs **Y3, Y5, Y6, Y7 to another OR gate** to get **C**.
```
 x --+
 y --+--[ 3 x 8 decoder ]--Y1,Y2,Y4,Y7--[OR]-- S (sum)
 z --+      (enable = 1)  --Y3,Y5,Y6,Y7--[OR]-- C (carry)
```
**Gate count:** one 3:8 decoder and two 4-input OR gates.

### Verified
The decoder plus OR network reproduces the full adder truth table on all 8 rows.

*In short:* **Decoder makes all minterms. OR the minterms of each output.**
