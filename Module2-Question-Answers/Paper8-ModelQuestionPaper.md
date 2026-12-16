# BCS302 - Model Question Paper I (2023-24 CBCS Scheme)
## Module 2: Combinational and Sequential Logic

---

## Q.03 a) Differentiate latches and flip flops. [5]

### 3.1 Differences between latch and flip flop (Model Q.03 a)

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

## Q.03 b) Explain the working of four bit adders using 4 full adders. [8]

### 3.7 Four bit adder using four full adders (J25 Q4 b, Model Q.03 b)

#### Block diagram
```
  A3 B3     A2 B2     A1 B1     A0 B0
   |  |      |  |      |  |      |  |
 +-v--v-+  +-v--v-+  +-v--v-+  +-v--v-+
 | FA3  |<-| FA2  |<-| FA1  |<-| FA0  |<-- C0 = 0 (carry in)
 +--+--+C3 +--+--+C2 +--+--+C1 +--+---+
  C4 S3      S2         S1         S0
```
#### Working
1. Each **full adder adds one bit of A, one bit of B and the carry from the previous stage**, giving a sum bit and a carry out.
2. **The carry out of each stage is the carry in of the next stage.** The carry **ripples** from the LSB to the MSB, so it is also called a **ripple carry adder**.
3. **C0 = 0** for plain addition. Output is **C4 S3 S2 S1 S0**.
4. **Sum:** Si = Ai xor Bi xor Ci. **Carry:** Ci+1 = AiBi + BiCi + AiCi.

#### Example 0111 + 0101
| Stage | A | B | Cin | Sum | Cout |
|---|---|---|---|---|---|
| 0 | 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 0 | 1 | 0 | 1 |
| 2 | 1 | 1 | 1 | 1 | 1 |
| 3 | 0 | 0 | 1 | 1 | 0 |

Result **S3 S2 S1 S0 = 1100** with C4 = 0, which is 7 + 5 = **12**. Correct (checked by program).

#### Disadvantage
The sum of a stage is valid only after the carry arrives from the previous stage. For n bits the delay is **2n gate delays**, which is slow. The **carry look ahead adder** removes this delay (Module 2 file 01, section 1.4).

*In short:* **Four full adders in a chain, carry of one is the carry in of the next. Slow because the carry ripples.**

---

## Q.03 c) Implement Y(A,B,C,D) = Sum(0,1,6,7,8,9,10,11,12,14) using 16 to 1 multiplexer and 8 to 1 multiplexer. [7]

### 3.5 Implement Y = Sum(0,1,6,7,8,9,10,11,12,14) using 16:1 and 8:1 MUX (Model Q.03 c)

#### Using a 16:1 MUX (A B C D are the select lines)
Connect **1 to the inputs whose number is a minterm and 0 to the others**:

| Input | I0 | I1 | I2 | I3 | I4 | I5 | I6 | I7 | I8 | I9 | I10 | I11 | I12 | I13 | I14 | I15 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Connect | 1 | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 0 | 1 | 0 |

#### Using an 8:1 MUX (A B C are the select lines, D is the data)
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

## Q.04 a) Explain different modeling styles used to write the code in Verilog with an example. [5]

### 3.6 Different modeling styles in Verilog (Model Q.04 a)

Answered in full in **Module 1, file 05-Verilog-Basics.md, section 5.2** (gate level, dataflow, behavioral and switch level, with the same circuit written in each style).

---

## Q.04 b) Design a BCD to excess 3 code converter. [8]

### 1.11 Code converters

**BCD to excess-3** (add 3, that is 0011). For inputs 0 to 9 the outputs are w x y z; inputs 1010 to 1111 are don't cares.
- w = A + BC + BD
- x = B'C + B'D + BC'D'
- y = CD + C'D'
- z = D'

**Binary to Gray:** G3 = B3, G2 = B3 XOR B2, G1 = B2 XOR B1, G0 = B1 XOR B0
**Gray to binary:** B3 = G3, B2 = G3 XOR G2, B1 = B2 XOR G1, B0 = B1 XOR G0

---

## Q.04 c) Define decoder. Describe the working principle of a 3:8 decoder with enabled input and realize F1 = Sum(1,3,7), F2 = Sum(2,3,5). [7]

### 4.2 Decoder: 3:8 decoder with enable input (Model Q.04 c)

#### Truth table (8 outputs)
| E | A | B | C | Y0 | Y1 | Y2 | Y3 | Y4 | Y5 | Y6 | Y7 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | X | X | X | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |

#### Output equations
Y0 = E A'B'C', Y1 = E A'B'C, Y2 = E A'BC', Y3 = E A'BC, Y4 = E AB'C', Y5 = E AB'C, Y6 = E ABC', Y7 = E ABC

#### Logic diagram
```
 A, B, C and their complements A', B', C' are made with 3 NOT gates.
 Eight 4-input AND gates; gate k takes E and the three literals of minterm k.
 Y0 = AND(E, A', B', C')     Y4 = AND(E, A , B', C')
 Y1 = AND(E, A', B', C )     Y5 = AND(E, A , B', C )
 Y2 = AND(E, A', B , C')     Y6 = AND(E, A , B , C')
 Y3 = AND(E, A', B , C )     Y7 = AND(E, A , B , C )
```
Total: **3 NOT gates and 8 four input AND gates**.

#### Realize F1(A,B,C) = Sum m(1,3,7) and F2(A,B,C) = Sum m(2,3,5) using the decoder and OR gates
- **F1 = Y1 + Y3 + Y7:** connect outputs Y1, Y3, Y7 to a **3-input OR gate**.
- **F2 = Y2 + Y3 + Y5:** connect outputs Y2, Y3, Y5 to another **3-input OR gate**.
```
 A,B,C --[ 3:8 decoder (E = 1) ]--Y1,Y3,Y7--[OR]-- F1
                                  Y2,Y3,Y5--[OR]-- F2
```
Note that **Y3 is shared** by both functions.

#### Implement F1 = Sum(1,3,4,7) and F2 = Sum(0,2,3,6) (June/July 2025 Q.3 a)
- **F1 = Y1 + Y3 + Y4 + Y7:** a 4-input OR gate on those four outputs.
- **F2 = Y0 + Y2 + Y3 + Y6:** another 4-input OR gate.

*In short:* **A decoder produces every minterm. OR the minterms of each function.**

---
