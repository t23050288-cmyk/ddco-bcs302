# BCS302 - Dec 2024/Jan 2025 Exam
## Module 2: Combinational and Sequential Logic

---

## Q.3 a) Explain the combinational circuit design procedure with code conversion example. [10]

### 1.1 Combinational versus sequential circuit

| Point | Combinational | Sequential |
|---|---|---|
| Output depends on | present inputs only | present inputs **and** past outputs (stored state) |
| Memory | no memory | memory (flip-flops) needed |
| Feedback | no | yes (state fed back) |
| Clock | not needed | needed for synchronous type |
| Examples | adder, MUX, decoder, encoder, comparator | flip-flop, register, counter, FSM |

*In short:* **Combinational = no memory, output now. Sequential = memory, output depends on history.**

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

## Q.3 b) Design a full adder circuit. Also develop data flow Verilog model for full adder. [10]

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

### 4.6 Half subtractor and full subtractor with Verilog (D25 Q3 b, J25 Q3 b)

#### Half subtractor
| A | B | Difference | Borrow |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
**Difference = A xor B, Borrow = A' B.**

#### Full subtractor (A - B - Bin)
**Difference D = A xor B xor Bin.  Borrow out Bout = A' B + A' Bin + B Bin.**

#### Verilog for full adder and full subtractor
```verilog
module full_adder(input a, b, cin, output sum, cout);
  assign sum  = a ^ b ^ cin;
  assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module full_subtractor(input a, b, bin, output diff, bout);
  assign diff = a ^ b ^ bin;
  assign bout = (~a & b) | (~a & bin) | (b & bin);
endmodule
```
(Both modules were synthesized and checked on all 8 input rows.)

#### Full subtractor using two half subtractors
HS1 takes A, B and gives D1 = A xor B and B1 = A'B. HS2 takes D1, Bin and gives **D = D1 xor Bin** and B2 = D1' Bin. **Bout = B1 + B2.**

*In short:* **Full adder: sum is a xor b xor cin. Full subtractor: diff is a xor b xor bin, borrow is a'b + a'bin + b bin.**

---

## Q.4 a) Describe 4x1 MUX with block diagram and truth table. Also develop a behavioral model Verilog code for 4x1 MUX. [10]

### 5.2 4 x 1 multiplexer with block diagram, truth table and Verilog (D24 Q4 a, J25M Q4 a)

#### Block diagram
```
        +---------+
  I0 ---|         |
  I1 ---|  4 : 1  |--- Y
  I2 ---|   MUX   |
  I3 ---|         |
        +--+---+--+
           |   |
           S1  S0   (select lines)
```
**Four data inputs, two select lines, one output.**

#### Truth table (function table)
| S1 | S0 | Y |
|---|---|---|
| 0 | 0 | I0 |
| 0 | 1 | I1 |
| 1 | 0 | I2 |
| 1 | 1 | I3 |

#### Output equation
**Y = S1' S0' I0 + S1' S0 I1 + S1 S0' I2 + S1 S0 I3**

#### Logic diagram
```
 S1 --[NOT]--> S1'        S0 --[NOT]--> S0'
 AND(I0, S1', S0') ---\
 AND(I1, S1', S0 ) ----\
                         [OR]---- Y
 AND(I2, S1 , S0') ----/
 AND(I3, S1 , S0 ) ---/
```
Four 3-input AND gates, two NOT gates, one 4-input OR gate.

#### Verilog: behavioral model (this is the one asked)
```verilog
module mux4_behav(input I0, I1, I2, I3, S1, S0, output reg Y);
  always @(I0 or I1 or I2 or I3 or S1 or S0)
    case ({S1, S0})
      2'b00 : Y = I0;
      2'b01 : Y = I1;
      2'b10 : Y = I2;
      2'b11 : Y = I3;
    endcase
endmodule
```
**Points on the code**
1. `always @(...)` runs whenever any input changes (the sensitivity list).
2. The output **Y is declared reg** because it is assigned inside an always block.
3. `{S1, S0}` joins the two select bits into a 2 bit number for the `case` statement.

#### Verilog: dataflow model (same circuit)
```verilog
module mux4_dataflow(input I0, I1, I2, I3, S1, S0, output Y);
  assign Y = S1 ? (S0 ? I3 : I2) : (S0 ? I1 : I0);
endmodule
```
#### Verilog: gate level model
```verilog
module mux4_gate(input I0, I1, I2, I3, S1, S0, output Y);
  wire S1n, S0n, w0, w1, w2, w3;
  not g1 (S1n, S1);
  not g2 (S0n, S0);
  and g3 (w0, I0, S1n, S0n);
  and g4 (w1, I1, S1n, S0);
  and g5 (w2, I2, S1,  S0n);
  and g6 (w3, I3, S1,  S0);
  or  g7 (Y, w0, w1, w2, w3);
endmodule
```
All three modules give the same output for all 64 input combinations (checked).

*In short:* **4 inputs, 2 selects, one output. Y = S1'S0'I0 + S1'S0I1 + S1S0'I2 + S1S0I3. Behavioral code uses case on {S1,S0}.**

---

## Q.4 b) What are storage elements? Explain the working of SR and D latch along with logic diagram and function table. [10]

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

### 2.3 SR latch using NAND gates (active low)

Two NAND gates cross-coupled. Inputs are S' and R' (called S-bar and R-bar).

| S' | R' | Q(next) | Meaning |
|---|---|---|---|
| 1 | 1 | Q | hold |
| 1 | 0 | 1 | set |
| 0 | 1 | 0 | reset |
| 0 | 0 | not allowed | forbidden |

*In short:* **NOR latch is set by 1 on S. NAND latch is set by 0 on S-bar. Both forbid the both-active case.**

### 2.4 D latch (gated D latch)

Add a gate so that only one input is needed. D goes directly to S, and its complement to R, through an enable (clock) input.

| E (enable) | D | Q(next) |
|---|---|---|
| 0 | X | Q (hold) |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Characteristic equation:** Q(next) = **D** when E = 1.

**Problem:** it is **level sensitive**. While E stays 1, any change on D passes straight to Q. That is bad for building counters, so we need edge triggering.

---
