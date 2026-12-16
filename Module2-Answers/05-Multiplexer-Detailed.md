# Module 2: Multiplexer (asked in almost every paper)

The 8:1 realisation was checked on all 16 rows. All four Verilog modules were synthesized and checked on every input combination.

---

## 5.1 Multiplexer and 2 to 1 line multiplexer (J24S Q2 a)

### Definition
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

### Logic diagram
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

### Working
- **S = 0:** the upper AND gate is open (S' = 1), so **Y = I0**.
- **S = 1:** the lower AND gate is open, so **Y = I1**.

### Points
1. The enable input (strobe) can be added: Y = E (S' I0 + S I1). When E = 0 the output is 0.
2. Used for data routing, parallel to serial conversion, and implementing Boolean functions.

*In short:* **MUX picks one input by the select lines. 2:1: Y = S'I0 + SI1.**

---

## 5.2 4 x 1 multiplexer with block diagram, truth table and Verilog (D24 Q4 a, J25M Q4 a)

### Block diagram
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

### Truth table (function table)
| S1 | S0 | Y |
|---|---|---|
| 0 | 0 | I0 |
| 0 | 1 | I1 |
| 1 | 0 | I2 |
| 1 | 1 | I3 |

### Output equation
**Y = S1' S0' I0 + S1' S0 I1 + S1 S0' I2 + S1 S0 I3**

### Logic diagram
```
 S1 --[NOT]--> S1'        S0 --[NOT]--> S0'
 AND(I0, S1', S0') ---\
 AND(I1, S1', S0 ) ----\
                         [OR]---- Y
 AND(I2, S1 , S0') ----/
 AND(I3, S1 , S0 ) ---/
```
Four 3-input AND gates, two NOT gates, one 4-input OR gate.

### Verilog: behavioral model (this is the one asked)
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

### Verilog: dataflow model (same circuit)
```verilog
module mux4_dataflow(input I0, I1, I2, I3, S1, S0, output Y);
  assign Y = S1 ? (S0 ? I3 : I2) : (S0 ? I1 : I0);
endmodule
```
### Verilog: gate level model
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

## 5.3 Implement F(A,B,C,D) = Sum(1,3,4,11,12,13,14,15) using an 8:1 multiplexer (asked 3 times: D25 Q4 a, J25 Q4 a and J24 Q4 b)

### Method
1. An **8:1 MUX has 3 select lines**, so connect **A, B, C to the select lines S2, S1, S0**. The fourth variable **D** is used as **data**.
2. Make a table with **one row for each pair of minterms** (2k and 2k+1). They differ only in D.
3. For each pair look at the value of F when **D = 0** and when **D = 1**:

| F when D = 0 | F when D = 1 | Connect to the data input |
|---|---|---|
| 0 | 0 | **0** |
| 1 | 1 | **1** |
| 0 | 1 | **D** |
| 1 | 0 | **D'** |

### Table (minterms 1, 3, 4, 11, 12, 13, 14, 15)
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

### Result
**I0 = D, I1 = D, I2 = D', I3 = 0, I4 = 0, I5 = D, I6 = 1, I7 = 1**

### Circuit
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

### Verified
The connections above reproduce F on **all 16 input rows** (and the Verilog version `f_mux8` was checked by synthesis).

### Verilog for this MUX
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

## 5.4 Multiplexer as a universal logic element (extra points)
1. A MUX with **n select lines can realize any function of n + 1 variables** using the method above.
2. Any function of **n variables** can be realized with a **2^n : 1 MUX** by connecting 1 or 0 to each data input.
3. Standard gates can be built with a MUX: **NOT** (I0 = 1, I1 = 0 with select = A), **AND** (I0 = 0, I1 = B, select = A), **OR** (I0 = B, I1 = 1, select = A).
4. This is why the MUX is called a **universal combinational element**.

*In short:* **A 2^n : 1 MUX can realize any n variable function. Use n select lines for n variables or n-1 select lines and one data variable.**
