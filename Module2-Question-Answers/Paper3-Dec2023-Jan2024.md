# BCS302 - Dec 2023/Jan 2024 Exam
## Module 2: Combinational and Sequential Logic

---

## Q.3 a) What is latch? With neat diagram explain S-R latch using NOR gate. Derive the characteristic equation. [10]

### 2.1 What makes a circuit sequential

A sequential circuit has **memory**. Its output depends on the present inputs **and** the present state. The state is held by flip-flops, and a clock decides when the state changes.

Two types:
- **Synchronous:** all flip-flops change together on the clock edge. Easy to design and test. Used everywhere.
- **Asynchronous:** flip-flops change one after another (ripple). Simple and cheap, but slower and harder to debug.

### 2.2 SR latch using NOR gates

The simplest memory element: two NOR gates cross-coupled.

```
        +-----------+
 R ---- |NOR     Q  |----+---> Q
        |           |    |
    +---|NOR     Q' |<---+    (Q' is the other output)
 S -+---|           |
    |   +-----------+
```

| S | R | Q(next) | Meaning |
|---|---|---|---|
| 0 | 0 | Q (no change) | **hold** |
| 0 | 1 | 0 | **reset** |
| 1 | 0 | 1 | **set** |
| 1 | 1 | not allowed | **race / forbidden** |

**Why S = R = 1 is forbidden:** both outputs try to become 0, so Q and Q' stop being complements. When both inputs return to 0 together, the latch settles unpredictably, depending on which gate is faster.

**Characteristic equation:** Q(next) = S + R'Q, with the condition **S.R = 0**.

### 3.3 SR flip flop and characteristic tables (D25 Q4 c, J25 Q4 c)

#### Clocked SR flip flop
| CLK | S | R | Q(next) | Action |
|---|---|---|---|---|
| 0 | X | X | Q | no change |
| 1 | 0 | 0 | Q | **no change** |
| 1 | 0 | 1 | 0 | **reset** |
| 1 | 1 | 0 | 1 | **set** |
| 1 | 1 | 1 | ? | **invalid (forbidden)** |

**Characteristic equation: Q(t+1) = S + R'Q  with the condition S . R = 0**

#### Characteristic table (Q, inputs and next state)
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

#### Summary of all four flip flops (characteristic equation and excitation table)
| Flip flop | Characteristic equation | Excitation table (Q to Q+: inputs needed) |
|---|---|---|
| **SR** | Q+ = S + R'Q (SR = 0) | 0 to 0: S=0, R=X  0 to 1: S=1, R=0  1 to 0: S=0, R=1  1 to 1: S=X, R=0 |
| **JK** | Q+ = JQ' + K'Q | 0 to 0: J=0, K=X  0 to 1: J=1, K=X  1 to 0: J=X, K=1  1 to 1: J=X, K=0 |
| **D** | Q+ = D | 0 to 0: D=0  0 to 1: D=1  1 to 0: D=0  1 to 1: D=1 |
| **T** | Q+ = T xor Q | 0 to 0: T=0  0 to 1: T=1  1 to 0: T=1  1 to 1: T=0 |

**Characteristic table** gives next state from present state and inputs. **Excitation table** gives the inputs needed for a wanted state change. Excitation tables are used to **design counters**.

#### FSM (state diagram) representation
**SR:** two states. State 0 goes to 1 on S = 1. State 1 goes to 0 on R = 1. Self loops: state 0 stays on S = 0, state 1 stays on R = 0.
```
        S=1                     J=1 (K=X)
   (0) -------> (1)       (0) -----------> (1)
   (0) <------- (1)       (0) <----------- (1)
        R=1                     K=1 (J=X)
```
**JK:** state 0 to 1 when J = 1, state 1 to 0 when K = 1.
**D:** state follows D. **T:** state toggles when T = 1.

#### Verification
SR, JK and T characteristic equations and the JK excitation table were checked on every input row.

*In short:* **SR: S + R'Q. JK: JQ' + K'Q. D: D. T: T xor Q. Excitation table is the reverse of the characteristic table.**

---

## Q.3 b) What is priority encoder? Design 4:2 priority encoder with necessary diagrams. [10]

### 1.9 Encoder and priority encoder

An encoder is the reverse of a decoder: **2^n inputs, n outputs**. It outputs the binary code of the active input.

**Octal to binary (8:3) equations:**
A2 = D4 + D5 + D6 + D7, A1 = D2 + D3 + D6 + D7, A0 = D1 + D3 + D5 + D7

**Problem:** if two inputs are high at the same time the output is wrong. That is why a **priority encoder** is used.

**Priority encoder (4:2) with valid output:** the highest-numbered active input wins.

| D3 | D2 | D1 | D0 | A1 | A0 | V |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | X | X | 0 |
| 0 | 0 | 0 | 1 | 0 | 0 | 1 |
| 0 | 0 | 1 | X | 0 | 1 | 1 |
| 0 | 1 | X | X | 1 | 0 | 1 |
| 1 | X | X | X | 1 | 1 | 1 |

**Equations:** A1 = D2 + D3, A0 = D3 + D1D2', **V = D0 + D1 + D2 + D3**

*In short:* **Encoder gives the code of the input. Priority encoder gives the code of the highest input, plus a valid flag.**

---

## Q.4 a) Design and explain four bit adder with carry look ahead. [10]

### 4.4 Four bit adder with carry look ahead (D25 Q3 c, D23 Q4 a, J24 Q4 a)

#### Problem with the ripple carry adder
In a ripple carry adder the carry of every stage has to travel through all the earlier stages. For n bits the carry delay is **2n gate delays** (each full adder has an AND and an OR level), so a 4 bit adder takes **8 gate delays**.

#### Idea of carry look ahead
**Compute all carries directly from the inputs A, B and C0**, without waiting for the earlier stages.

#### Two new signals for every stage
- **Carry generate: Gi = Ai . Bi.** The stage **creates a carry by itself** (both bits are 1).
- **Carry propagate: Pi = Ai xor Bi.** The stage **passes on** an incoming carry.

Then, for each stage:
- **Sum: Si = Pi xor Ci**
- **Carry: Ci+1 = Gi + Pi . Ci**

#### Carry equations (substitute step by step)
- **C1 = G0 + P0 C0**
- **C2 = G1 + P1 G0 + P1 P0 C0**
- **C3 = G2 + P2 G1 + P2 P1 G0 + P2 P1 P0 C0**
- **C4 = G3 + P3 G2 + P3 P2 G1 + P3 P2 P1 G0 + P3 P2 P1 P0 C0**

These four carries depend **only on the inputs**, so all of them are produced **at the same time**.

#### Block diagram
```
  A3 B3     A2 B2     A1 B1     A0 B0
   |  |      |  |      |  |      |  |
 [ PG ]    [ PG ]    [ PG ]    [ PG ]       one half adder each gives Pi and Gi
  P3 G3     P2 G2     P1 G1     P0 G0
    \        \        \        \
     +--------+---------+---------+---> [ 4 bit carry look ahead generator ] <--- C0
                                           C4   C3   C2   C1
   S3 = P3 xor C3    S2 = P2 xor C2    S1 = P1 xor C1    S0 = P0 xor C0
```

#### Delay comparison
- **P and G** are ready after **1 gate level**.
- Every carry is a **two level AND-OR** expression, so all carries are ready after **2 more levels**, **3 levels in all**.
- The sum needs one more XOR.
- A **4 bit ripple carry adder** needs **8 gate levels** for the last carry.

#### Advantages and disadvantages
| Advantage | Disadvantage |
|---|---|
| **Much faster** than ripple carry | **More hardware** (more gates) |
| Delay is almost **independent of the number of bits** | The AND and OR gates get **many inputs** as the width grows |
| Used in the ALU of processors | A 16 or 32 bit adder is built from several 4 bit blocks |

#### Verified
The sum S3 S2 S1 S0 and C4 from these equations equal A + B + C0 for **all 512 input combinations**.

*In short:* **G = AB makes a carry, P = A xor B passes a carry. Ci+1 = Gi + Pi Ci. Expand and all carries come together in 3 levels.**

---

## Q.4 b) What is multiplexer? Design 9:1 mux using 2:1 mux. [10]

### 5.1 Multiplexer and 2 to 1 line multiplexer (J24S Q2 a)

#### Definition
A **multiplexer (MUX)** is a combinational circuit that **selects one of many data inputs and sends it to a single output**. The input chosen is decided by the **select lines**.
With **n select lines** there are **2^n data inputs**. It is also called a **data selector**.

### 2 to 1 multiplexer
**Two data inputs I0, I1, one select line S, one output Y.**
```
        +-------+
  I0 ---|       |
        |  2:1  |--- Y
  I1 ---|  MUX  |
        +---+---+
            |
            S
```
| S | Y |
|---|---|
| 0 | I0 |
| 1 | I1 |

**Output equation: Y = S' I0 + S I1**

#### Logic diagram
```
 I0 ----------------\
                     [AND]---\
 S --[NOT]-- S' ---/          \
                               [OR]---- Y
 I1 ----------------\         /
                     [AND]---/
 S -----------------/
```
Two AND gates, one NOT gate, one OR gate.

#### Working
- **S = 0:** the upper AND gate is open (S' = 1), so **Y = I0**.
- **S = 1:** the lower AND gate is open, so **Y = I1**.

#### Points
1. The enable input (strobe) can be added: Y = E (S' I0 + S I1). When E = 0 the output is 0.
2. Used for data routing, parallel to serial conversion, and implementing Boolean functions.

*In short:* **MUX picks one input by the select lines. 2:1: Y = S'I0 + SI1.**

### 3.4 Design a 9:1 multiplexer using 2:1 multiplexers (D23 Q4 b)

#### Definition
A **multiplexer (MUX)** selects **one of many data inputs** and sends it to **one output**. With **n select lines** it has **2^n data inputs**.

#### Number of 2:1 MUX needed
An **n:1 MUX needs (n - 1) 2:1 MUXes**. For 9:1: **9 - 1 = 8 two to one multiplexers** (verified).

#### Design (select lines S3 S2 S1 S0, 4 bits because 9 > 8)
```
 Level 1 (select S0):  M1(I0,I1)  M2(I2,I3)  M3(I4,I5)  M4(I6,I7)     4 muxes
 Level 2 (select S1):  M5(M1,M2)  M6(M3,M4)                           2 muxes
 Level 3 (select S2):  M7(M5,M6)    =  8:1 multiplexer                  1 mux
 Level 4 (select S3):  M8(M7, I8)   =  9:1 multiplexer                  1 mux
```
#### Truth idea
- **S3 = 1** gives I8 (the select value is 8).
- **S3 = 0** gives the 8:1 part: select lines S2 S1 S0 pick I0 to I7.

Tested on all 512 data patterns and all 9 select values: output always equals the selected input.

*In short:* **8 two to one MUXes in a tree of 4, 2, 1 and a last one for I8.**

---
