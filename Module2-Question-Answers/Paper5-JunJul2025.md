# BCS302 - June/July 2025 Exam
## Module 2: Combinational and Sequential Logic

---

## Q.3 a) Define decoder. Implement F1(A,B,C) = Sum(1,3,4,7) and F2(A,B,C) = Sum(0,2,3,6) using a decoder. [6]

### 1.8 Decoder

A decoder has n inputs and **2^n outputs**; exactly one output is active for each input code.

**2:4 decoder equations:** D0 = A1'A0', D1 = A1'A0, D2 = A1A0', D3 = A1A0

**3:8 decoder:** eight 3-input AND gates, each fed with one minterm of A, B, C. An enable input E is ANDed with all outputs so the decoder can be switched off.

#### Implementing Boolean functions with a decoder
A 3:8 decoder generates **all eight minterms**. Any function of 3 variables is the OR of the minterms where it is 1.

**Example:** F(A,B,C) = Sum(1,3,5,7) = A'B'C + A'BC + AB'C + ABC. Since the four terms cover every case where C = 1, **F = C**. Connect decoder outputs 1, 3, 5, 7 to a 4-input OR gate.

#### Full adder using a 3:8 decoder
- S = Sum(1,2,4,7), so OR decoder outputs 1, 2, 4, 7
- Cout = Sum(3,5,6,7), so OR decoder outputs 3, 5, 6, 7

That is the standard 6-mark answer: one decoder plus two OR gates.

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

## Q.3 b) Write the Verilog program to implement full adder and full subtractor circuits. [6]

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

## Q.3 c) Design an octal to binary encoder. [8]

### 4.3 Encoder and octal to binary (8:3) encoder (D25 Q4 b, J25 Q3 c)

#### Definition
An **encoder** is a combinational circuit that converts **2^n input lines into n output lines**, giving the **binary code of the active input**. It is the **reverse of a decoder**.

#### Truth table of the 8:3 (octal to binary) encoder (exactly one input is 1)
| D7 | D6 | D5 | D4 | D3 | D2 | D1 | D0 | A2 | A1 | A0 |
|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 |
| 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 1 |
| 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 1 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |

#### Output equations (read the 1s of each output column)
- **A2 = D4 + D5 + D6 + D7**
- **A1 = D2 + D3 + D6 + D7**
- **A0 = D1 + D3 + D5 + D7**

#### Logic diagram
```
 D4, D5, D6, D7 ----[OR]---- A2
 D2, D3, D6, D7 ----[OR]---- A1
 D1, D3, D5, D7 ----[OR]---- A0
 (D0 is not connected: output 000 means D0 is active, or no input is active)
```
**Three 4-input OR gates** are enough.

#### Drawbacks
1. If **two inputs are high at once** the output is wrong (for example D3 and D5 together give 111).
2. The output **000** is the same for D0 and for **no input**, so it is ambiguous.
**Cure:** a **priority encoder** with a **valid output V**.

#### Applications
1. **Keyboard encoding** (key pressed to binary code).
2. **Interrupt priority** encoding in a processor.
3. **Digital to binary** conversion in measuring systems.
4. Converting **octal to binary**.
5. Data compression and **address generation**.

*In short:* **Encoder gives the binary number of the active input. 8:3 needs three OR gates. Use a priority encoder for multiple inputs.**

---

## Q.4 a) Define multiplexer. Implement F(A,B,C,D) = Sum(1,3,4,11,12,13,14,15) with 8:1 multiplexer. [6]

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

### 5.3 Implement F(A,B,C,D) = Sum(1,3,4,11,12,13,14,15) using an 8:1 multiplexer (asked 3 times: D25 Q4 a, J25 Q4 a and J24 Q4 b)

#### Method
1. An **8:1 MUX has 3 select lines**, so connect **A, B, C to the select lines S2, S1, S0**. The fourth variable **D** is used as **data**.
2. Make a table with **one row for each pair of minterms** (2k and 2k+1). They differ only in D.
3. For each pair look at the value of F when **D = 0** and when **D = 1**:

| F when D = 0 | F when D = 1 | Connect to the data input |
|---|---|---|
| 0 | 0 | **0** |
| 1 | 1 | **1** |
| 0 | 1 | **D** |
| 1 | 0 | **D'** |

#### Table (minterms 1, 3, 4, 11, 12, 13, 14, 15)
| ABC (select) | Minterms | F at D=0 | F at D=1 | Input |
|---|---|---|---|---|
| 000 | m0, m1 | 0 | 1 | **I0 = D** |
| 001 | m2, m3 | 0 | 1 | **I1 = D** |
| 010 | m4, m5 | 1 | 0 | **I2 = D'** |
| 011 | m6, m7 | 0 | 0 | **I3 = 0** |
| 100 | m8, m9 | 0 | 0 | **I4 = 0** |
| 101 | m10, m11 | 0 | 1 | **I5 = D** |
| 110 | m12, m13 | 1 | 1 | **I6 = 1** |
| 111 | m14, m15 | 1 | 1 | **I7 = 1** |

#### Result
**I0 = D, I1 = D, I2 = D', I3 = 0, I4 = 0, I5 = D, I6 = 1, I7 = 1**

#### Circuit
```
 D  ---------------- I0
 D  ---------------- I1
 D' (NOT D) -------- I2
 0  ---------------- I3
 0  ---------------- I4        +--------+
 D  ---------------- I5   ---> | 8 : 1  |---- F
 1  ---------------- I6        |  MUX   |
 1  ---------------- I7        +-+--+--++
                                 |  |  |
                                 A  B  C   (select lines S2 S1 S0)
```
**Hardware needed:** one 8:1 MUX and one NOT gate.

#### Verified
The connections above reproduce F on **all 16 input rows** (and the Verilog version `f_mux8` was checked by synthesis).

#### Verilog for this MUX
```verilog
module f_mux8(input A, B, C, D, output Y);
  wire [7:0] I;
  assign I[0] = D;     assign I[1] = D;     assign I[2] = ~D;    assign I[3] = 1'b0;
  assign I[4] = 1'b0;  assign I[5] = D;     assign I[6] = 1'b1;  assign I[7] = 1'b1;
  assign Y = I[{A, B, C}];
endmodule
```

*In short:* **A B C on the select lines, D as data. Pair the minterms, write 0, 1, D or D' on each input.**

---

## Q.4 b) Explain the working of 4 bit adder using 4 full adders. [6]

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

## Q.4 c) Write the characteristic equation, excitation table and FSM representations for SR, JK and D flip flops. [8]

### 2.8 Characteristic table versus excitation table (your notes skip this, it is asked)

- **Characteristic table:** given the inputs, what is the next state. It describes the flip-flop.
- **Excitation table:** given the present state and the required next state, **what inputs must be applied**. It is used in design.

**JK excitation table:**

| Q | Q(next) | J | K |
|---|---|---|---|
| 0 | 0 | 0 | X |
| 0 | 1 | 1 | X |
| 1 | 0 | X | 1 |
| 1 | 1 | X | 0 |

**SR excitation table:** 0 to 0 gives S=0, R=X; 0 to 1 gives S=1, R=0; 1 to 0 gives S=0, R=1; 1 to 1 gives S=X, R=0.

**D excitation table:** Q(next) = D, so **D is simply the next state**.

**T excitation table:** 0 to 0 gives T=0; 0 to 1 gives T=1; 1 to 0 gives T=1; 1 to 1 gives T=0, that is **T = Q XOR Q(next)**.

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
