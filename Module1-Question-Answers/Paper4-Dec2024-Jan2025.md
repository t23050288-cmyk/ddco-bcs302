# BCS302 - Dec 2024/Jan 2025 Exam
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.1 a) Determine the complement of i) F = xy'+x'y ii) F = x'yz'+x'y'z. [6]

### 2.4 Complement of a function (D24 Q1a)

**Method (De Morgan):** complement every variable, change AND to OR and OR to AND, then complement the whole.

#### (i) F = xy' + x'y  (this is the XOR)
1. F' = (xy' + x'y)'
2. = (xy')' . (x'y)'  (De Morgan)
3. = (x' + y)(x + y')  (De Morgan again)
4. Multiply: x'x + x'y' + yx + yy' = 0 + x'y' + xy + 0
5. **F' = xy + x'y'**  (this is the XNOR)

#### (ii) F = x'yz' + x'y'z
1. F' = (x'yz')' . (x'y'z)'
2. **F' = (x + y' + z)(x + y + z')**

**Check:** (x + y' + z) is 0 only for x = 0, y = 1, z = 0 and (x + y + z') is 0 only for x = 0, y = 0, z = 1. These are exactly the two rows where F = 1, so F' is 0 on them. Correct.

**Shortcut:** to complement quickly, **swap 0 and 1 in the truth table output**, or use the dual and complement each literal.

*In short:* **Complement = De Morgan on every term. XOR complement is XNOR.**

---

## Q.1 b) Describe the map method for three variables. [4]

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

---

## Q.1 c) Apply K map technique to simplify i) F(x,y,z) = Sum(0,2,4,5,6) ii) F(x,y,z) = x'y+yz+y'z'. [10]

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

### 3.6.12 D24 Q1c (i)  F(x,y,z) = Sum(0,2,4,5,6)
```
   x\yz | 00  01  11  10
 -------------------------
      0 |  1   0   0   1      (m0,m1,m3,m2)
      1 |  1   1   0   1      (m4,m5,m7,m6)
```
- 1s (minterms): [0, 2, 4, 5, 6]   don't care: none   0s: [1, 3, 7]
- Prime implicants: xy', z'
- Essential prime implicants: z', xy'
- **Minimum SOP:** F = z' + xy'
- **Minimum POS:** F = (y' + z')(x + z')

### 3.6.21 D24 Q1c (ii)  F(x,y,z) = x'y + yz + y'z'
```
   x\yz | 00  01  11  10
 -------------------------
      0 |  1   0   1   1      (m0,m1,m3,m2)
      1 |  1   0   1   0      (m4,m5,m7,m6)
```
- 1s (minterms): [0, 2, 3, 4, 7]   0s: [1, 5, 6]
- Prime implicants: x'y, x'z', y'z', yz
- Essential prime implicants: y'z', yz   (x'y and x'z' are two equal choices to cover m2)
- **Minimum SOP:** F = y'z' + yz + x'y   (also F = y'z' + yz + x'z', same number of literals)
- **Minimum POS:** F = (y + z')(x' + y' + z)
- Note: the given expression is **already minimum** (3 terms, 6 literals). The map shows that it cannot be reduced further.

---

## Q.2 a) Apply K map technique to simplify F(w,x,y,z) = Sum(1,3,7,11,15) and d(w,x,y,z) = Sum(0,2,5). [6]

### 3.4 Don't care conditions
A **don't care** (written **X** or d) is an input combination that **never occurs** or whose output **does not matter**. We may treat it as **1 or 0**, whichever gives a **larger group**.

### 3.6.9 J25M Q1b / J24 Q2a / D24 Q2a  F(w,x,y,z) = Sum(1,3,7,11,15) + d(0,2,5)
```
  wx\yz | 00  01  11  10
 -------------------------
     00 |  X   1   1   X      (m0,m1,m3,m2)
     01 |  0   X   1   0      (m4,m5,m7,m6)
     11 |  0   0   1   0      (m12,m13,m15,m14)
     10 |  0   0   1   0      (m8,m9,m11,m10)
```
- 1s (minterms): [1, 3, 7, 11, 15]   don't care: [0, 2, 5]   0s: [4, 6, 8, 9, 10, 12, 13, 14]
- Prime implicants: w'x', w'z, yz
- Essential prime implicants: yz
- **Minimum SOP:** F = yz + w'x'
- **Minimum POS:** F = (z)(w' + y)

---

## Q.2 b) Determine all the prime implicants for F(w,x,y,z) = Sum(0,2,4,5,6,7,8,10,13,15) and which are essential. [10]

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

### 3.6.20 D24 Q2b  F(w,x,y,z) = Sum(0,2,4,5,6,7,8,10,13,15)
```
  wx\yz | 00  01  11  10
 -------------------------
     00 |  1   0   0   1      (m0,m1,m3,m2)
     01 |  1   1   1   1      (m4,m5,m7,m6)
     11 |  0   1   1   0      (m12,m13,m15,m14)
     10 |  1   0   0   1      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 2, 4, 5, 6, 7, 8, 10, 13, 15]   don't care: none   0s: [1, 3, 9, 11, 12, 14]
- Prime implicants: w'x, w'z', x'z', xz
- Essential prime implicants: x'z', xz
- **Minimum SOP:** F = x'z' + xz + w'z'
- **Minimum POS:** F = (x + z')(w' + x' + z)

---

## Q.2 c) Develop a Verilog gate level description of the circuit shown in Fig Q2(c). [4]

### 5.4 Gate level description of a circuit

#### Rules
1. Name every **internal wire** (`wire w1;`).
2. Each gate is written as: `gate_type instance_name (output, input1, input2, ...);`
3. The **output is always the first** terminal.

#### Fig Q2(c) (June/July 2025 Makeup): G1 = AND(A,B) gives w1, G2 = NOT(C) gives E, G3 = OR(w1, E) gives D
```verilog
module circuit_q2c(input A, B, C, output D, E);
  wire w1;
  and G1 (w1, A, B);
  not G2 (E, C);
  or  G3 (D, w1, E);
endmodule
```
Output equations: **E = C'** and **D = A.B + C'**. Verified on all 8 rows.

#### Fig Q2(c) of Dec 2024 (G1 AND, G2 NOT, G3 OR) uses the same structure.

---
