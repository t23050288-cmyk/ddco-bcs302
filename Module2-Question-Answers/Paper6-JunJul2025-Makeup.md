# BCS302 - June/July 2025 Makeup Exam
## Module 2: Combinational and Sequential Logic

---

## Q.3 a) Design a combinational circuit that converts a four bit BCD code to Excess 3 code. [10]

### 1.2 Design procedure (write these 6 steps for any design question)

1. **Understand the statement** and decide how many input and output variables are needed.
2. **Assign letters** to inputs and outputs, and fix the meaning of 0 and 1.
3. **Truth table** listing every input combination and the required output.
4. **K-map** for each output and get the minimum SOP expression.
5. **Draw the logic diagram** using AND-OR-NOT, then convert to NAND only if asked.
6. **Verify** with a truth table or a timing diagram.

### 1.11 Code converters

**BCD to excess-3** (add 3, that is 0011). For inputs 0 to 9 the outputs are w x y z; inputs 1010 to 1111 are don't cares.
- w = A + BC + BD
- x = B'C + B'D + BC'D'
- y = CD + C'D'
- z = D'

**Binary to Gray:** G3 = B3, G2 = B3 XOR B2, G1 = B2 XOR B1, G0 = B1 XOR B0
**Gray to binary:** B3 = G3, B2 = G3 XOR G2, B1 = B2 XOR G1, B0 = B1 XOR G0

---

## Q.3 b) Design 3 to 8 decoder. Also implement full adder using 3 to 8 decoder. [10]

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

### 3.8 Full adder using a 3:8 decoder (J24 Q3 b, J25M Q3 b)

#### Full adder functions
**Sum S(x,y,z) = Sum m(1, 2, 4, 7)** and **Carry C(x,y,z) = Sum m(3, 5, 6, 7)**.

#### Method
1. Take a **3:8 decoder**. It gives **all eight minterms** Y0 to Y7 for the inputs x, y, z.
2. Connect the outputs **Y1, Y2, Y4, Y7 to one OR gate** to get **S**.
3. Connect the outputs **Y3, Y5, Y6, Y7 to another OR gate** to get **C**.
```
 x --+
 y --+--[ 3 x 8 decoder ]--Y1,Y2,Y4,Y7--[OR]-- S (sum)
 z --+      (enable = 1)  --Y3,Y5,Y6,Y7--[OR]-- C (carry)
```
**Gate count:** one 3:8 decoder and two 4-input OR gates.

#### Verified
The decoder plus OR network reproduces the full adder truth table on all 8 rows.

*In short:* **Decoder makes all minterms. OR the minterms of each output.**

---

## Q.4 a) Describe 4x1 mux with block diagram and truth table. Also develop a behavioral model Verilog code for 4x1 mux. [10]

### 1.10 Multiplexer

A MUX is a data selector: **2^n data inputs, n select lines, 1 output.**

**4:1 MUX equation:** Y = S1'S0'I0 + S1'S0I1 + S1S0'I2 + S1S0I3

**8:1 MUX:** three select lines S2S1S0 choose one of eight inputs.

**16:1 MUX from five 4:1 MUXes:** four 4:1 MUXes take the 16 inputs; their four outputs go to a fifth 4:1 MUX whose select lines are the two higher bits. The lowest two bits select inside each first-level MUX.

#### Implementing a Boolean function with a MUX (favourite question)
A MUX with n select lines implements any function of **n+1 variables**: connect the n variables to the select lines and wire each data input to **0, 1, the leftover variable, or its complement**.

**Example:** F(A,B,C) = Sum(1,3,5,6) using a 4:1 MUX with select lines A, B (verified):
- A=0, B=0: C=0 gives F=0 and C=1 gives F=1, so I0 = **C**
- A=0, B=1: C=0 gives F=0 and C=1 gives F=1, so I1 = **C**
- A=1, B=0: C=0 gives F=0 and C=1 gives F=1, so I2 = **C**
- A=1, B=1: C=0 gives F=1 and C=1 gives F=0, so I3 = **C'**

So the final answer is **I0 = I1 = I2 = C and I3 = C'**, which is just the variable C on three inputs and its complement on the fourth.

---

## Q.4 b) What is flip flop? Explain positive edge triggered D type flip flop. [10]

### 2.5 Edge-triggered D flip-flop

The output changes **only at the clock edge** (rising or falling), not during the whole level.

| D | Q(next) |
|---|---|
| 0 | 0 |
| 1 | 1 |

**Characteristic equation:** **Q(next) = D**

This is the workhorse flip-flop of all processors and registers.

### 3.2 Clocked D flip flop, positive edge triggered (J24S Q4 b, J25M Q4 b)

#### Definition
A **D (delay or data) flip flop** copies the input **D to the output Q at the active clock edge**. It has **one data input**, so the invalid state of the SR flip flop **cannot occur**.

#### Construction
A **gated SR latch** with an **inverter between S and R**: S = D and R = D'. So S and R are always opposite.

#### Symbol and function table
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

#### Operation of the positive edge triggered D flip flop
It is made of **two latches in series (master and slave)** or by three SR latches. At the **rising edge of the clock** the value of D at that moment is **sampled and stored**, and **then the input is ignored** until the next edge. So Q changes only at the rising edge.

#### Timing diagram
```
 CLK  _|‾‾|__|‾‾|__|‾‾|__
 D    __|‾‾‾‾‾‾|__________
 Q    ____|‾‾‾‾‾‾‾‾|_______    Q follows D, but only at the rising edge
```

#### Points
1. Setup time and hold time of D around the clock edge must be met.
2. Used in registers, counters and shift registers.

*In short:* **D flip flop: Q takes D at the clock edge. Q(t+1) = D.**

---
