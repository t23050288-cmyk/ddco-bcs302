# BCS302 - June/July 2024 Supplementary Exam
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.1 a) Simplify the Boolean function i) F(x,y,z) = Sum(2,3,4,5) ii) F(x,y,z) = Sum(3,4,6,7). [10]

### 3.1 What is a K-map

#### Definition
A **Karnaugh map (K-map)** is a **diagram of squares** (cells) in which **each cell stands for one minterm or maxterm** of a Boolean function. It is a **graphical method** to simplify a Boolean expression **without using algebra**.

#### Points
1. A map of **n variables** has **2^n cells**. Two variables 4 cells, three variables 8 cells, four variables 16 cells.
2. Cell numbers are written in **Gray code** (00, 01, 11, 10), so that **neighbouring cells differ in only one bit**.
3. The **first and last row** (and first and last column) are **neighbours** (the map wraps around like a cylinder).
4. Write **1** in a cell if the minterm is in the function, **0** if it is not, and **X** for a **don't care**.
5. Group the 1s to get the **simplified SOP**. Group the 0s to get the **simplified POS**.

#### Cells of the three variable map (cell number = ABC read as a binary number)
```
   A \ BC |  00   01   11   10
   --------+---------------------
      0    | m0   m1   m3   m2
      1    | m4   m5   m7   m6
```
```
Four variable map
   AB \ CD |  00   01   11   10
   --------+---------------------
     00    | m0   m1   m3   m2
     01    | m4   m5   m7   m6
     11    | m12  m13  m15  m14
     10    | m8   m9   m11  m10
```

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

### 3.6.10 J24S Q1a (i) / D24 Q1c  F(x,y,z) = Sum(2,3,4,5)
```
   x\yz | 00  01  11  10
 -------------------------
      0 |  0   0   1   1      (m0,m1,m3,m2)
      1 |  1   1   0   0      (m4,m5,m7,m6)
```
- 1s (minterms): [2, 3, 4, 5]   don't care: none   0s: [0, 1, 6, 7]
- Prime implicants: x'y, xy'
- Essential prime implicants: x'y, xy'
- **Minimum SOP:** F = x'y + xy'
- **Minimum POS:** F = (x + y)(x' + y')

### 3.6.11 J24S Q1a (ii)  F(x,y,z) = Sum(3,4,6,7)
```
   x\yz | 00  01  11  10
 -------------------------
      0 |  0   0   1   0      (m0,m1,m3,m2)
      1 |  1   0   1   1      (m4,m5,m7,m6)
```
- 1s (minterms): [3, 4, 6, 7]   don't care: none   0s: [0, 1, 2, 5]
- Prime implicants: xy, xz', yz
- Essential prime implicants: yz, xz'
- **Minimum SOP:** F = yz + xz'
- **Minimum POS:** F = (y + z')(x + z)

---

## Q.1 b) Obtain a minimum product of sums with a Karnaugh map, F(w,x,y,z) = x'z' + wyz + w'y'z' + x'y. [10]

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

## Q.2 b) Write the Verilog code and time diagram for the given circuit with propagation delay (AND 30 ns, OR 10 ns). [5]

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
