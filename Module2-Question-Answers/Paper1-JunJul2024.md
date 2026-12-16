# BCS302 - June/July 2024 Exam
## Module 2: Combinational and Sequential Logic

---

## Q.3 a) Implement the design of combinational circuit BCD and excess 3 code converter. [10]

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

## Q.3 b) Implement full adder circuit using 3:8 decoders. [10]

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

## Q.4 a) With truth table and K-map simplification, implement the full adder with basic gates and using two half adders and an OR gate. [10]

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

## Q.4 b) Realize the Boolean function using 8:1 multiplexer F(A,B,C,D) = Sum(1,3,4,11,12,13,14,15). [10]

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
