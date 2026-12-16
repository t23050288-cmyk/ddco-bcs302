# BCS302 - June/July 2024 Supplementary Exam
## Module 2: Combinational and Sequential Logic

---

## Q.2 a) Define multiplexer. Explain 2 to 1 line multiplexer. [10]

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

---

## Q.2 c) Explain implementation of full adder with logic diagram. [5]

### 1.4 Full adder

Adds three bits A, B, Cin.

| A | B | Cin | S | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

**Equations (memorize):**
- **S = A XOR B XOR Cin**
- **Cout = AB + B Cin + A Cin**

**Two half adders + one OR gate** gives a full adder: HA1 adds A, B giving S1, C1; HA2 adds S1, Cin giving S, C2; Cout = C1 OR C2.

**4-bit ripple carry adder:** four full adders in a chain, Cout of each fed to Cin of the next. Delay grows with the number of bits, which is why the carry look ahead adder exists.

---

## Q.3 a) Explain with neat diagram a 4 input priority encoder. [10]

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

## Q.3 b) Explain 2:4 line decoder with the help of logic diagram and truth table. [10]

### 4.1 Decoder: 2:4 decoder (J24S Q3 b)

#### Definition
A **decoder** is a combinational circuit that converts **n input lines into a maximum of 2^n output lines**. **Exactly one output is 1 for each input code.**

#### Truth table of the 2:4 decoder with enable
| E | A | B | Y0 | Y1 | Y2 | Y3 |
|---|---|---|---|---|---|---|
| 0 | X | X | 0 | 0 | 0 | 0 |
| 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 | 1 | 0 |
| 1 | 1 | 1 | 0 | 0 | 0 | 1 |

#### Output equations
Y0 = E A' B',  Y1 = E A' B,  Y2 = E A B',  Y3 = E A B

#### Logic diagram
```
 A --+----------[NOT]--+
     |                 |
 B --+--[NOT]--+       |
     |         |       |
     |   +-----+-------+---- AND(E, A', B') ---- Y0
     |   |     |
     +---+-----+---------- AND(E, A', B ) ---- Y1
         |
         +---------------- AND(E, A , B') ---- Y2
                         - AND(E, A , B ) ---- Y3
 E ---- goes to all four AND gates
```
(Four 3-input AND gates, two NOT gates.)

#### Working
1. **E = 0:** every AND gate is closed, **all outputs are 0**.
2. **E = 1:** the AND gate whose inputs match the code produces a 1. For A B = 10 only **Y2** is 1.

#### Applications
Memory address decoding, instruction decoding, data demultiplexing, implementing Boolean functions.

*In short:* **2 inputs, 4 outputs, one output high. Each output is one minterm.**

---

## Q.4 a) Define latch. Explain S-R flip flop based on NOR gate with neat diagram. [10]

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

---

## Q.4 b) Explain clocked D flip flop with neat diagram. [10]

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
