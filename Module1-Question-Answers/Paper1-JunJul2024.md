# BCS302 - June/July 2024 Exam
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.1 a) Reduce the Boolean expressions to the minimum number of literals: i) x(x'+y) ii) x+x'y iii) (x+y)(x+y') iv) xy+x'z+yz v) (x+y)(x'+z)(y+z). [10]

### 2.1 Laws and theorems (memorize this table)

| Name | AND form | OR form |
|---|---|---|
| Identity | X . 1 = X | X + 0 = X |
| Null | X . 0 = 0 | X + 1 = 1 |
| Idempotent | X . X = X | X + X = X |
| Complement | X . X' = 0 | X + X' = 1 |
| Involution | (X')' = X | |
| Commutative | XY = YX | X + Y = Y + X |
| Associative | X(YZ) = (XY)Z | X + (Y + Z) = (X + Y) + Z |
| Distributive | X(Y + Z) = XY + XZ | X + YZ = (X + Y)(X + Z) |
| Absorption | X(X + Y) = X | X + XY = X |
| De Morgan | (XY)' = X' + Y' | (X + Y)' = X'Y' |
| Consensus | (X+Y)(X'+Z)(Y+Z) = (X+Y)(X'+Z) | XY + X'Z + YZ = XY + X'Z |
| Useful rule | X(X' + Y) = XY | X + X'Y = X + Y |

**Duality:** to get the dual of an equation, change AND to OR, OR to AND, 0 to 1 and 1 to 0. A true law gives another true law.

### 2.2 Reduce to the minimum number of literals (J24 Q1a)

**Method:** open brackets, apply the laws, and stop when no law can reduce it. Every answer below was checked by a truth table.

#### (i) x(x' + y)
1. x . x' + x . y (distributive)
2. 0 + xy (complement law)
3. **= xy**

#### (ii) x + x'y
1. (x + x')(x + y) (distributive, OR form)
2. 1 . (x + y) (complement)
3. **= x + y**

#### (iii) (x + y)(x + y')
1. x + y y' (distributive, OR over AND)
2. x + 0 (complement)
3. **= x**

#### (iv) xy + x'z + yz
1. yz . (x + x') = xyz + x'yz, so yz = xyz + x'yz.
2. xy + xyz + x'z + x'yz
3. xy(1 + z) + x'z(1 + y) (take common)
4. xy + x'z (null law: 1 + z = 1)
5. **= xy + x'z** (this is the **consensus theorem**, yz is the redundant term)

#### (v) (x + y)(x' + z)(y + z)
1. This is the dual of (iv). The term (y + z) is redundant.
2. **= (x + y)(x' + z)**

| Expression | Minimum form | Literals before | Literals after |
|---|---|---|---|
| x(x'+y) | xy | 3 | 2 |
| x + x'y | x + y | 3 | 2 |
| (x+y)(x+y') | x | 4 | 1 |
| xy + x'z + yz | xy + x'z | 6 | 4 |
| (x+y)(x'+z)(y+z) | (x+y)(x'+z) | 6 | 4 |

*In short:* **Open, use complement and absorption, and remove the consensus term.**

---

## Q.1 b) Determine the minimum SOP form using Karnaugh map, F = A'B'C' + B'CD' + A'BCD' + AB'C'. [10]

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

### 3.6.13 J24 Q1b  F = A'B'C' + B'CD' + A'BCD' + AB'C'
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  1   1   0   1      (m0,m1,m3,m2)
     01 |  0   0   0   1      (m4,m5,m7,m6)
     11 |  0   0   0   0      (m12,m13,m15,m14)
     10 |  1   1   0   1      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 1, 2, 6, 8, 9, 10]   don't care: none   0s: [3, 4, 5, 7, 11, 12, 13, 14, 15]
- Prime implicants: A'CD', B'C', B'D'
- Essential prime implicants: B'D', B'C', A'CD'
- **Minimum SOP:** F = B'D' + B'C' + A'CD'
- **Minimum POS:** F = (C' + D')(B' + C)(A' + B')

---

## Q.2 a) Simplify F(w,x,y,z) = Sum(1,3,7,11,15) with don't care d(0,2,5). [10]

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

## Q.2 b) Simplify and implement F(x,y,z) = Sum(1,2,3,4,5,7) using NAND gates. [10]

### 4.1 Why NAND and NOR are universal

**Definition:** a gate is **universal** if **any** Boolean function can be built using **only that gate**. **NAND and NOR are universal gates.**

#### Building basic gates from NAND
| Gate needed | Built from NAND | Gates used |
|---|---|---|
| NOT | tie both inputs together: (A . A)' = A' | 1 |
| AND | NAND followed by NOT: ((A.B)')' | 2 |
| OR | invert both inputs then NAND: (A' . B')' = A + B | 3 |
```
 NOT:  A --+--|NAND|-- A'      AND: A --|NAND|--|NAND(tied)|-- AB
           +--|    |               B --|    |
 OR:   A --|NAND(tied)|--\
       B --|NAND(tied)|--/--|NAND|-- A+B
```

#### Building basic gates from NOR
| Gate needed | Built from NOR | Gates used |
|---|---|---|
| NOT | tie both inputs together: (A + A)' = A' | 1 |
| OR | NOR followed by NOT: ((A+B)')' | 2 |
| AND | invert both inputs then NOR: (A' + B')' = A . B | 3 |

### 4.2 SOP using NAND gates (NAND-NAND method)

#### Rule (this is the whole trick)
1. Simplify the function to **minimum SOP**.
2. Replace **every AND gate and the final OR gate by NAND gates**.
3. First level: one NAND for each product term. Second level: one NAND whose inputs are the outputs of the first level.
4. A **single literal** term (like z) passes to the second level through an **inverter** (NAND with tied inputs), if the literal is complemented in the first level.

**Why it works:** F = T1 + T2 + T3 = ((T1 + T2 + T3)')' = (T1' . T2' . T3')' = NAND(T1', T2', T3'), and T1' = NAND of the literals of T1.

### 4.2.1 J24 Q2(b): F(x, y, z) = Sum(1, 2, 3, 4, 5, 7)
**Simplified by K-map** (verified): F = z + x'y + xy'
```
        yz:  00  01  11  10
   x = 0  |   0   1   1   1        groups:  z  (m1,m3,m5,m7)
   x = 1  |   1   1   1   0                 x'y (m2,m3)      xy' (m4,m5)
```
**NAND network:**
```
 x' = NAND(x,x)    y' = NAND(y,y)    z' = NAND(z,z)         (3 inverters)
 P1 = NAND(x', y)  = (x'y)'
 P2 = NAND(x, y')  = (xy')'
 F  = NAND(z', P1, P2) = z + x'y + xy'
```
Gate count: 3 NOT + 2 NAND (2 input) + 1 NAND (3 input) = **6 gates**. Verified on all 8 rows.

---
