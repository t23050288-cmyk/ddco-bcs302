# 3. Karnaugh Map (K-map): Method, Prime Implicants, Don't Care, SOP and POS

Covers: "Describe map method for three variables", "K-map simplification (SOP and POS)", "Prime implicants and essential prime implicants", "Don't care conditions", "Minimum POS using K-map".
Every answer in this file was produced by a program and then checked on every row of the truth table.

---

## 3.1 What is a K-map

### Definition
A **Karnaugh map (K-map)** is a **diagram of squares** (cells) in which **each cell stands for one minterm or maxterm** of a Boolean function. It is a **graphical method** to simplify a Boolean expression **without using algebra**.

### Points
1. A map of **n variables** has **2^n cells**. Two variables 4 cells, three variables 8 cells, four variables 16 cells.
2. Cell numbers are written in **Gray code** (00, 01, 11, 10), so that **neighbouring cells differ in only one bit**.
3. The **first and last row** (and first and last column) are **neighbours** (the map wraps around like a cylinder).
4. Write **1** in a cell if the minterm is in the function, **0** if it is not, and **X** for a **don't care**.
5. Group the 1s to get the **simplified SOP**. Group the 0s to get the **simplified POS**.

### Cells of the three variable map (cell number = ABC read as a binary number)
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

## 3.2 Rules of grouping (write these in the exam)
1. Group only **1s** (for SOP) or only **0s** (for POS).
2. A group must contain **1, 2, 4, 8, 16** cells (a power of 2).
3. Cells in a group must be **adjacent** (side by side or top and bottom). **No diagonals.**
4. Make groups **as large as possible**. A bigger group gives fewer literals.
5. **Every 1 must be in at least one group.**
6. Groups **may overlap**.
7. Groups may **wrap around** the edges.
8. Use a **don't care (X)** as a 1 **only if it makes a group bigger**. Do not cover X on its own.
9. Write one **product term per group**. A variable that changes inside the group is **dropped**.

### How to read a group (SOP)
- Variable that is **1 in the whole group** gives the plain letter.
- Variable that is **0 in the whole group** gives the **complemented** letter.
- Variable that is **both 0 and 1** is **dropped**.

---

## 3.3 Terms: implicant, prime implicant, essential prime implicant
| Term | Meaning |
|---|---|
| **Implicant** | any group of 1s (a product term that covers only 1s or X) |
| **Prime implicant (PI)** | an implicant that **cannot be made larger** (cannot be combined with another) |
| **Essential prime implicant (EPI)** | a prime implicant that is the **only one covering some 1**. It **must** be in the answer |

**Steps to find them:**
1. Mark all prime implicants (largest groups).
2. Look for a 1 that is covered by **only one** group. That group is **essential**.
3. Cover the remaining 1s with the fewest extra groups.

---

## 3.4 Don't care conditions
A **don't care** (written **X** or d) is an input combination that **never occurs** or whose output **does not matter**. We may treat it as **1 or 0**, whichever gives a **larger group**.

---

## 3.5 Simplifying with POS
To get the **product of sums** group the **0s** instead of the 1s. For each group of 0s write a **sum term**: a variable that is **0 in the whole group appears plain**, a variable that is **1 appears complemented**, and a changing variable is dropped.

**Quick method:** find the minimum SOP of F' (group the 0s), then complement it using De Morgan.

---

## 3.6 Solved problems

All maps below are drawn with **gray code** (00, 01, 11, 10). Every answer was checked by program on all input rows.

## 3.6.1 D25 Q1a  F(A,B,C,D) = PiM(0,1,5,7,9,13,15) + d(3,10)
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  0   0   X   1      (m0,m1,m3,m2)
     01 |  1   0   0   1      (m4,m5,m7,m6)
     11 |  1   0   0   1      (m12,m13,m15,m14)
     10 |  1   0   1   X      (m8,m9,m11,m10)
```
- 1s (minterms): [2, 4, 6, 8, 11, 12, 14]   don't care: [3, 10]   0s: [0, 1, 5, 7, 9, 13, 15]
- Prime implicants: AD', B'C, BD', CD'
- Essential prime implicants: B'C, BD', AD'
- **Minimum SOP:** F = B'C + BD' + AD'
- **Minimum POS:** F = (C + D')(B' + D')(A + B + C)

## 3.6.2 D25 Q1c (i)  F(w,x,y,z) = Sum(0,1,4,5,6,7,9,11,14,15)
```
  wx\yz | 00  01  11  10
 -------------------------
     00 |  1   1   0   0      (m0,m1,m3,m2)
     01 |  1   1   1   1      (m4,m5,m7,m6)
     11 |  0   0   1   1      (m12,m13,m15,m14)
     10 |  0   1   1   0      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 1, 4, 5, 6, 7, 9, 11, 14, 15]   don't care: none   0s: [2, 3, 8, 10, 12, 13]
- Prime implicants: w'x, w'y', wx'z, wyz, x'y'z, xy
- Essential prime implicants: xy, w'y'
- **Minimum SOP:** F = xy + w'y' + wx'z
- **Minimum POS:** F = (w + x + y')(w' + x + z)(w' + x' + y)

## 3.6.3 D25 Q1c (ii)  F(A,B,C,D) = Sum(0,2,3,5,7,8,10,11,14,15)
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  1   0   1   1      (m0,m1,m3,m2)
     01 |  0   1   1   0      (m4,m5,m7,m6)
     11 |  0   0   1   1      (m12,m13,m15,m14)
     10 |  1   0   1   1      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 2, 3, 5, 7, 8, 10, 11, 14, 15]   don't care: none   0s: [1, 4, 6, 9, 12, 13]
- Prime implicants: A'BD, AC, B'C, B'D', CD
- Essential prime implicants: B'D', A'BD, AC
- **Minimum SOP:** F = CD + B'D' + A'BD + AC
- **Minimum POS:** F = (B + C + D')(A + B' + D)(A' + B' + C)

## 3.6.4 D25 Q2b (i)  F(P,Q,R,S) = Sum(0,2,5,7,8,10,13) + d(1,4,15)
```
  PQ\RS | 00  01  11  10
 -------------------------
     00 |  1   X   0   1      (m0,m1,m3,m2)
     01 |  X   1   1   0      (m4,m5,m7,m6)
     11 |  0   1   X   0      (m12,m13,m15,m14)
     10 |  1   0   0   1      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 2, 5, 7, 8, 10, 13]   don't care: [1, 4, 15]   0s: [3, 6, 9, 11, 12, 14]
- Prime implicants: P'R', Q'S', QS
- Essential prime implicants: Q'S', QS
- **Minimum SOP:** F = Q'S' + QS
- **Minimum POS:** F = (Q + S')(Q' + S)

## 3.6.5 J25 Q1c  F(w,x,y,z) = Sum(0,1,2,4,6,7,9,12,14)
```
  wx\yz | 00  01  11  10
 -------------------------
     00 |  1   1   0   1      (m0,m1,m3,m2)
     01 |  1   0   1   1      (m4,m5,m7,m6)
     11 |  1   0   0   1      (m12,m13,m15,m14)
     10 |  0   1   0   0      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 1, 2, 4, 6, 7, 9, 12, 14]   don't care: none   0s: [3, 5, 8, 10, 11, 13, 15]
- Prime implicants: w'x'y', w'xy, w'z', x'y'z, xz'
- Essential prime implicants: x'y'z, xz', w'z', w'xy
- **Minimum SOP:** F = x'y'z + xz' + w'z' + w'xy
- **Minimum POS:** F = (x + y' + z')(x' + y + z')(w' + x + z)(w' + x' + z')

## 3.6.6 J25 Q2b  F(A,B,C,D) = PiM(2,3,5,8,10,13,14) + d(1,6,7,11)
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  1   X   0   0      (m0,m1,m3,m2)
     01 |  1   0   X   X      (m4,m5,m7,m6)
     11 |  1   0   1   0      (m12,m13,m15,m14)
     10 |  0   1   X   0      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 4, 9, 12, 15]   don't care: [1, 6, 7, 11]   0s: [2, 3, 5, 8, 10, 13, 14]
- Prime implicants: A'B'C', A'BC, A'BD', A'C'D', AB'D, ACD, B'C'D, BC'D', BCD
- Essential prime implicants: BC'D'
- **Minimum SOP:** F = BC'D' + BCD + A'C'D' + AB'D
- **Minimum POS:** F = (C' + D)(B' + C + D')(A + C')(A' + B + D)

## 3.6.7 J25 Q2c (i)  F(X,Y,Z) = Sum(0,1,4,5,6) + d(2,3)
```
   X\YZ | 00  01  11  10
 -------------------------
      0 |  1   1   X   X      (m0,m1,m3,m2)
      1 |  1   1   0   1      (m4,m5,m7,m6)
```
- 1s (minterms): [0, 1, 4, 5, 6]   don't care: [2, 3]   0s: [7]
- Prime implicants: X', Y', Z'
- Essential prime implicants: Z', Y'
- **Minimum SOP:** F = Z' + Y'
- **Minimum POS:** F = (Y' + Z')

## 3.6.8 J25 Q2c (ii)  F(W,X,Y,Z) = Sum(5,6,7,12,14,15) + d(9,11,13)
```
  WX\YZ | 00  01  11  10
 -------------------------
     00 |  0   0   0   0      (m0,m1,m3,m2)
     01 |  0   1   1   1      (m4,m5,m7,m6)
     11 |  1   X   1   1      (m12,m13,m15,m14)
     10 |  0   X   X   0      (m8,m9,m11,m10)
```
- 1s (minterms): [5, 6, 7, 12, 14, 15]   don't care: [9, 11, 13]   0s: [0, 1, 2, 3, 4, 8, 10]
- Prime implicants: WX, WZ, XY, XZ
- Essential prime implicants: XZ, XY, WX
- **Minimum SOP:** F = XZ + XY + WX
- **Minimum POS:** F = (X)(W + Y + Z)

## 3.6.9 J25M Q1b / J24 Q2a / D24 Q2a  F(w,x,y,z) = Sum(1,3,7,11,15) + d(0,2,5)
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

## 3.6.10 J24S Q1a (i) / D24 Q1c  F(x,y,z) = Sum(2,3,4,5)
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

## 3.6.11 J24S Q1a (ii)  F(x,y,z) = Sum(3,4,6,7)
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

## 3.6.12 D24 Q1c (i)  F(x,y,z) = Sum(0,2,4,5,6)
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

## 3.6.13 J24 Q1b  F = A'B'C' + B'CD' + A'BCD' + AB'C'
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

## 3.6.14 D23 Q1a / J24S Q1b  F = x'z' + wyz + w'y'z' + x'y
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

## 3.6.15 D23 Q1b (i)  F1(a,b,c) = M0 + M2 + M5 + M6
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

## 3.6.16 D23 Q1b (ii)  F2(d,e,f) = Sum(0,1,2,4)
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

## 3.6.17 D23 Q1b (iii)  F3(r,s,t) = r t' + r's' + r's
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

## 3.6.18 D23 Q2a (i)  f(A,B,C,D) = Sum(1,3,4,5,10,11,12,13,14,15)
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

## 3.6.19 D23 Q2a (ii)  f(W,X,Y,Z) = Sum(0,1,2,5,7,8,10,15)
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

## 3.6.20 D24 Q2b  F(w,x,y,z) = Sum(0,2,4,5,6,7,8,10,13,15)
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

## 3.6.21 D24 Q1c (ii)  F(x,y,z) = x'y + yz + y'z'
```
   x\yz | 00  01  11  10
 -------------------------
      0 |  1   0   1   1      (m0,m1,m3,m2)
      1 |  1   0   1   0      (m4,m5,m7,m6)
```
- 1s (minterms): [0, 2, 3, 4, 7]   0s: [1, 5, 6]
- Prime implicants: x'y, x'z', y'z', yz
- Essential prime implicants: y'z', yz   (x'y and x'z' are two equal choices to cover m2)
- **Minimum SOP:** F = y'z' + yz + x'y   (F = y'z' + yz + x'z' is equally minimum)
- **Minimum POS:** F = (y + z')(x' + y' + z)
- Note: the given expression is already minimum (3 terms, 6 literals); the map shows it cannot be reduced further.

## 3.6.22 D25 Q2b (ii)  F(A,B,C,D) = (A'+B+C)(A'+C'+D)(B'+C+D)
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  1   1   1   1      (m0,m1,m3,m2)
     01 |  0   1   1   1      (m4,m5,m7,m6)
     11 |  0   1   1   0      (m12,m13,m15,m14)
     10 |  0   0   1   0      (m8,m9,m11,m10)
```
- 1s (minterms): [0, 1, 2, 3, 5, 6, 7, 11, 13, 15]   0s: [4, 8, 9, 10, 12, 14]
- Prime implicants: A'B', A'C, A'D, BD, CD
- Essential prime implicants: CD, BD, A'C, A'B'
- **Minimum SOP:** F = CD + BD + A'C + A'B'
- **Minimum POS:** F = (B' + C + D)(A' + D)(A' + B + C)   (same three sums the question started from, so nothing can be removed)

---

## 3.7 Quick exam method (5 steps)
1. Write the **truth table or minterms**.
2. Draw the **map** and put 1, 0 and X.
3. **Circle** the biggest groups (follow the rules above).
4. Write the **product term for each group**.
5. **OR** them to get the SOP (or take the sums for POS).

*In short:* **K-map = Gray coded squares. Biggest groups of 1 (2, 4, 8). Drop the variable that changes. Use X only to enlarge.**
