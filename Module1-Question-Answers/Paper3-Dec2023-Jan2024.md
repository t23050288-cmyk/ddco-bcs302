# BCS302 - Dec 2023/Jan 2024 Exam
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.1 a) Obtain a minimum product of sums with a Karnaugh map, F(w,x,y,z) = x'z' + wyz + w'y'z' + x'y. [10]

### 3.5 Simplifying with POS
To get the **product of sums** group the **0s** instead of the 1s. For each group of 0s write a **sum term**: a variable that is **0 in the whole group appears plain**, a variable that is **1 appears complemented**, and a changing variable is dropped.

**Quick method:** find the minimum SOP of F' (group the 0s), then complement it using De Morgan.

### 3.6.14 D23 Q1a / J24S Q1b  F = x'z' + wyz + w'y'z' + x'y
```
  wx\yz | 00  01  11  10
 -------------------------
     00 |  1   0   1   1      (m0,m1,m3,m2)
     01 |  1   0   0   0      (m4,m5,m7,m6)
     11 |  0   0   1   0      (m12,m13,m15,m14)
     10 |  1   0   1   1      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 2, 3, 4, 8, 10, 11, 15]   don't care: none   0s: [1, 5, 6, 7, 9, 12, 13, 14]
- Prime implicants: w'y'z', wyz, x'y, x'z'
- Essential prime implicants: x'z', x'y, w'y'z', wyz
- **Minimum SOP:** F = x'z' + x'y + w'y'z' + wyz
- **Minimum POS:** F = (y + z')(w + x' + y')(w' + x' + z)

---

## Q.1 b) Find the minimum sum of products using a Karnaugh map: i) F1(a,b,c) = M0+M2+M5+M6 ii) F2(d,e,f) = Sum(0,1,2,4) iii) F3(r,s,t) = rt'+r's'+r's. [10]

### 3.2 Rules of grouping (write these in the exam)
1. Group only **1s** (for SOP) or only **0s** (for POS).
2. A group must contain **1, 2, 4, 8, 16** cells (a power of 2).
3. Cells in a group must be **adjacent** (side by side or top and bottom). **No diagonals.**
4. Make groups **as large as possible**. A bigger group gives fewer literals.
5. **Every 1 must be in at least one group.**
6. Groups **may overlap**.
7. Groups may **wrap around** the edges.
8. Use a **don't care (X)** as a 1 **only if it makes a group bigger**. Do not cover X on its own.
9. Write one **product term per group**. A variable that changes inside the group is **dropped**.

#### How to read a group (SOP)
- Variable that is **1 in the whole group** gives the plain letter.
- Variable that is **0 in the whole group** gives the **complemented** letter.
- Variable that is **both 0 and 1** is **dropped**.

### 3.6.15 D23 Q1b (i)  F1(a,b,c) = M0 + M2 + M5 + M6
```
   a\bc | 00  01  11  10
 -------------------------
      0 |  0   1   1   0      (m0,m1,m3,m2)
      1 |  1   0   1   0      (m4,m5,m7,m6)
```
- 1s (minterms): [1, 3, 4, 7]   don't care: none   0s: [0, 2, 5, 6]
- Prime implicants: a'c, ab'c', bc
- Essential prime implicants: bc, a'c, ab'c'
- **Minimum SOP:** F = bc + a'c + ab'c'
- **Minimum POS:** F = (b' + c)(a + c)(a' + b + c')

### 3.6.16 D23 Q1b (ii)  F2(d,e,f) = Sum(0,1,2,4)
```
   d\ef | 00  01  11  10
 -------------------------
      0 |  1   1   0   1      (m0,m1,m3,m2)
      1 |  1   0   0   0      (m4,m5,m7,m6)
```
- 1s (minterms): [0, 1, 2, 4]   don't care: none   0s: [3, 5, 6, 7]
- Prime implicants: d'e', d'f', e'f'
- Essential prime implicants: e'f', d'f', d'e'
- **Minimum SOP:** F = e'f' + d'f' + d'e'
- **Minimum POS:** F = (e' + f')(d' + f')(d' + e')

### 3.6.17 D23 Q1b (iii)  F3(r,s,t) = r t' + r's' + r's
```
   r\st | 00  01  11  10
 -------------------------
      0 |  1   1   1   1      (m0,m1,m3,m2)
      1 |  1   0   0   1      (m4,m5,m7,m6)
```
- 1s (minterms): [0, 1, 2, 3, 4, 6]   don't care: none   0s: [5, 7]
- Prime implicants: r', t'
- Essential prime implicants: t', r'
- **Minimum SOP:** F = t' + r'
- **Minimum POS:** F = (r' + t')

---

## Q.2 a) Identify the prime implicants and essential prime implicants of i) f(A,B,C,D) = Sum(1,3,4,5,10,11,12,13,14,15) ii) f(W,X,Y,Z) = Sum(0,1,2,5,7,8,10,15). [10]

### 3.3 Terms: implicant, prime implicant, essential prime implicant
| Term | Meaning |
|---|---|
| **Implicant** | any group of 1s (a product term that covers only 1s or X) |
| **Prime implicant (PI)** | an implicant that **cannot be made larger** (cannot be combined with another) |
| **Essential prime implicant (EPI)** | a prime implicant that is the **only one covering some 1**. It **must** be in the answer |

**Steps to find them:**
1. Mark all prime implicants (largest groups).
2. Look for a 1 that is covered by **only one** group. That group is **essential**.
3. Cover the remaining 1s with the fewest extra groups.

### 3.6.18 D23 Q2a (i)  f(A,B,C,D) = Sum(1,3,4,5,10,11,12,13,14,15)
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  0   1   1   0      (m0,m1,m3,m2)
     01 |  1   1   0   0      (m4,m5,m7,m6)
     11 |  1   1   1   1      (m12,m13,m15,m14)
     10 |  0   0   1   1      (m8,m9,m11,m10)
```
- 1s (minterms): [1, 3, 4, 5, 10, 11, 12, 13, 14, 15]   don't care: none   0s: [0, 2, 6, 7, 8, 9]
- Prime implicants: A'B'D, A'C'D, AB, AC, B'CD, BC'
- Essential prime implicants: BC', AC
- **Minimum SOP:** F = BC' + A'B'D + AC
- **Minimum POS:** F = (A + B + D)(A + B' + C')(A' + B + C)

### 3.6.19 D23 Q2a (ii)  f(W,X,Y,Z) = Sum(0,1,2,5,7,8,10,15)
```
  WX\YZ | 00  01  11  10
 -------------------------
     00 |  1   1   0   1      (m0,m1,m3,m2)
     01 |  0   1   1   0      (m4,m5,m7,m6)
     11 |  0   0   1   0      (m12,m13,m15,m14)
     10 |  1   0   0   1      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 1, 2, 5, 7, 8, 10, 15]   don't care: none   0s: [3, 4, 6, 9, 11, 12, 13, 14]
- Prime implicants: W'X'Y', W'XZ, W'Y'Z, X'Z', XYZ
- Essential prime implicants: X'Z', XYZ
- **Minimum SOP:** F = X'Z' + XYZ + W'Y'Z
- **Minimum POS:** F = (X + Y' + Z')(X' + Z)(W' + Y + Z')

---

## Q.2 b) Write the Verilog code for Y = (AB'+A'B)(CB+AD)(AB'C+AC) using dataflow and behavioral model. [5]

### 5.2 Four modeling styles

| Style | Idea | Keyword |
|---|---|---|
| **Gate level (structural)** | connect **gates** with wires | `and`, `or`, `not`, `nand`, `nor`, `xor` |
| **Dataflow** | describe the **equation** (flow of data) | `assign` |
| **Behavioral** | describe the **behaviour** with procedural code | `always`, `initial` |
| **Switch level** | transistors as switches | `nmos`, `pmos` |

#### Same circuit Y = A.B + C' in the three main styles
```verilog
// DATAFLOW : continuous assignment
module model_dataflow(input A, B, C, output Y);
  assign Y = (A & B) | ~C;
endmodule

// GATE LEVEL : instantiate gates
module model_gate(input A, B, C, output Y);
  wire w1, w2;
  and g1 (w1, A, B);
  not g2 (w2, C);
  or  g3 (Y, w1, w2);
endmodule

// BEHAVIORAL : always block
module model_behav(input A, B, C, output reg Y);
  always @(A or B or C)
    Y = (A & B) | ~C;
endmodule
```
All three give the same truth table (verified for all 8 rows).

#### Differences
| Gate level | Dataflow | Behavioral |
|---|---|---|
| Shows the **gates** | Shows the **Boolean equation** | Shows the **algorithm** |
| Uses gate primitives | Uses `assign` | Uses `always`, `if`, `case` |
| Output is a `wire` | Output is a `wire` | Output must be a `reg` |
| Closest to hardware | Easy for combinational logic | Easy for large designs |

*In short:* **Gate level = connect gates. Dataflow = assign equation. Behavioral = always block.**

### 5.3.2 Example 2 (D23 Q2b): Y = (AB' + A'B)(CB + AD)(AB'C + AC)
```verilog
module y_dataflow(input A, B, C, D, output Y);
  assign Y = ((A & ~B) | (~A & B)) & ((C & B) | (A & D)) & ((A & ~B & C) | (A & C));
endmodule
```
**Behavioral model of the same function:**
```verilog
module y_behavioral(input A, B, C, D, output reg Y);
  always @(A or B or C or D)
    Y = ((A & ~B) | (~A & B)) & ((C & B) | (A & D)) & ((A & ~B & C) | (A & C));
endmodule
```
(Both verified on all 16 rows. The function is 1 **only for A B C D = 1 0 1 1**, so it simplifies to Y = A B' C D.)

---

## Q.2 c) Write the Verilog code and time diagram for the given circuit with propagation delay (AND 30 ns, OR 10 ns). [5]

### 5.5 Propagation delay with time diagram (D23 Q2c, J24 Q2b)

#### Definition
**Propagation delay** is the **time a gate takes to change its output** after its input changes. In Verilog it is written with `#`.

```verilog
// AND gate delay = 30 ns, OR gate delay = 10 ns
// F = ((A.B) + (A'.B)) . (C + D)
module delay_circuit(input A, B, C, D, output F);
  wire Abar, w1, w2, w3, w4;
  not          n1 (Abar, A);
  and #(30)    g1 (w1, A, B);
  and #(30)    g2 (w2, Abar, B);
  or  #(10)    g3 (w3, w1, w2);
  or  #(10)    g4 (w4, C, D);
  and #(30)    g5 (F, w3, w4);
endmodule
```
#### Calculation of delays
| Path | Delay |
|---|---|
| A or B to F (through AND, OR, AND) | 30 + 10 + 30 = **70 ns** (longest) |
| C or D to F (through OR, AND) | 10 + 30 = **40 ns** (shortest) |

#### Time diagram idea (write this in the exam)
```
 A,B change at t = 0
 w1, w2 change at t = 30 ns      (after the AND gates)
 w3     changes at t = 40 ns      (after the OR gate, 30 + 10)
 F      changes at t = 70 ns      (after the last AND, 40 + 30)

 time (ns)   0        30       40                70
 A,B     ____|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
 w1,w2   ____________|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
 w3      ____________________|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
 F       ______________________________|‾‾‾‾‾‾‾‾‾‾
```
The function simplifies to **F = B.(C + D)** (verified). The delays only change **when** F changes, not **what** it becomes.

---
