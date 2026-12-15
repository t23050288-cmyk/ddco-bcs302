# BCS302 - June/July 2025 Exam
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.1 a) Demonstrate the positive and negative logic using AND gate. [5]

### 1.3 Positive logic and negative logic

#### Definition
- **Positive logic:** the **high** voltage level (H) means logic **1** and the **low** level (L) means logic **0**.
- **Negative logic:** the **low** level (L) means logic **1** and the **high** level (H) means logic **0**.

#### Points
1. A gate is built from real voltages (for example H = +5 V, L = 0 V). The same gate can be read in **either** logic.
2. Only the **meaning of the voltage** changes. The hardware stays the same.
3. **A positive logic AND gate works as a negative logic OR gate.**
4. **A positive logic OR gate works as a negative logic AND gate.**
5. Positive logic is used in almost all modern circuits.

#### Demonstration using an AND gate
Take one AND gate with the **voltage table** below.

| Input A (volt) | Input B (volt) | Output Y (volt) |
|---|---|---|
| L | L | L |
| L | H | L |
| H | L | L |
| H | H | H |

**Read it in positive logic (H = 1, L = 0):**

| A | B | Y |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

This is the truth table of an **AND** gate. Y = A . B.

**Read the same table in negative logic (L = 1, H = 0):**

| A | B | Y |
|---|---|---|
| 1 | 1 | 1 |
| 1 | 0 | 1 |
| 0 | 1 | 1 |
| 0 | 0 | 0 |

This is the truth table of an **OR** gate. Y = A + B.

**Conclusion:** the same gate is an AND in positive logic and an OR in negative logic.

#### Diagram
```
 Positive logic:                    Negative logic:
 H = 1 , L = 0                      L = 1 , H = 0

 A ----|     |                      A ----|     |
       | AND |---- Y                      | OR  |---- Y
 B ----|     |                      B ----|     |
 (same physical gate, read two ways)
```

#### Proof that positive AND = negative OR (asked in June/July 2025 Makeup)
In **negative logic** every value is **complemented**, so a positive input A appears as A' and positive output Y appears as Y'.

1. Positive logic AND: Y = A . B.
2. Convert to negative logic: replace each variable by its complement, Y' = A' . B'.
3. Take the complement of both sides: Y = (A' . B')'.
4. Use **De Morgan's law**: (A' . B')' = A + B.
5. So Y = A + B, which is the **OR** operation.

**Check with the table:** in positive logic AND, the output is 1 for A = B = 1. In negative logic the same physical output is read as 0, and the inputs A = B = 1 are read as 0, 0. So the gate gives 0 only when both are 0, which is the OR rule.

*In short:* **Positive logic: H = 1. Negative logic: L = 1. Positive AND = Negative OR, and positive OR = negative AND. Prove it with De Morgan.**

---

## Q.1 b) Show that NAND and NOR functions are commutative but not associative. [5]

### 1.4 NAND and NOR are commutative but NOT associative

#### Definitions
- **Commutative:** swapping the inputs does not change the output. A op B = B op A.
- **Associative:** grouping does not matter. (A op B) op C = A op (B op C).

#### Commutative (true for both)
NAND: (A . B)' = (B . A)'. NOR: (A + B)' = (B + A)'. Because AND and OR are commutative, **both** gates are commutative.

#### Not associative: proof by truth table (verified by program)
Let X = (A NAND B) NAND C and Y = A NAND (B NAND C).

| A | B | C | A NAND B | (A NAND B) NAND C = X | B NAND C | A NAND (B NAND C) = Y | Equal? |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 1 | 1 | 1 | yes |
| 0 | 0 | 1 | 1 | **0** | 1 | **1** | **no** |
| 0 | 1 | 0 | 1 | 1 | 1 | 1 | yes |
| 0 | 1 | 1 | 1 | **0** | 0 | **1** | **no** |
| 1 | 0 | 0 | 1 | **1** | 1 | **0** | **no** |
| 1 | 0 | 1 | 1 | 0 | 1 | 0 | yes |
| 1 | 1 | 0 | 0 | **1** | 1 | **0** | **no** |
| 1 | 1 | 1 | 0 | 1 | 0 | 1 | yes |

X and Y are **different in four rows** (001, 011, 100, 110). So **NAND is not associative**.

**NOR** behaves the same way. Let X = (A NOR B) NOR C and Y = A NOR (B NOR C).

| A | B | C | A NOR B | X | B NOR C | Y | Equal? |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 1 | 0 | 1 | 0 | yes |
| 0 | 0 | 1 | 1 | **0** | 0 | **1** | **no** |
| 0 | 1 | 0 | 0 | 1 | 0 | 1 | yes |
| 0 | 1 | 1 | 0 | **0** | 0 | **1** | **no** |
| 1 | 0 | 0 | 0 | **1** | 1 | **0** | **no** |
| 1 | 0 | 1 | 0 | 0 | 0 | 0 | yes |
| 1 | 1 | 0 | 0 | **1** | 0 | **0** | **no** |
| 1 | 1 | 1 | 0 | 0 | 0 | 0 | yes |

X and Y are different in the same four rows (001, 011, 100, 110). So **NOR is not associative**.

**Reason in words:** (A NAND B) NAND C = A.B + C', but A NAND (B NAND C) = A' + B.C. These two expressions are different, so the gate is not associative. Because of this, a **3-input NAND is not made by cascading two 2-input NANDs**. It is made as NAND of an AND: (A . B . C)'.

*In short:* **NAND and NOR: commutative yes, associative no. Prove with a 3-variable truth table that differs in 4 rows.**

---

## Q.1 c) Simplify F(w,x,y,z) = Sum(0,1,2,4,6,7,9,12,14) using K-map and implement using NAND gates. [10]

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

### 3.6.5 J25 Q1c  F(w,x,y,z) = Sum(0,1,2,4,6,7,9,12,14)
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

### 4.2.2 J25 Q1(c): F(w, x, y, z) = Sum(0, 1, 2, 4, 6, 7, 9, 12, 14)
**Simplified by K-map** (verified, all four groups are essential):
F = x'y'z + xz' + w'z' + w'xy
```
 NAND level 1:  A1 = NAND(x', y', z)    A2 = NAND(x, z')    A3 = NAND(w', z')    A4 = NAND(w', x, y)
 NAND level 2:  F  = NAND(A1, A2, A3, A4)
```
Inverters needed for x', y', z', w' = 4. Total **4 NOT + 4 NAND + 1 NAND = 9 gates**. Verified on all 16 rows.

---

## Q.2 a) What is binary logic? List out any 4 laws of logic. [5]

### 1.1 Binary logic

#### Definition
**Binary logic** deals with variables that take only **two values, 1 and 0** (true or false, high or low, on or off), and with operations that have a logical meaning. Its algebra is called **Boolean algebra**.

#### Points
1. Variables are written with letters such as A, B, C, X, Y.
2. Each variable has only two values: **0 or 1**.
3. There are **three basic operations**: AND, OR and NOT.
4. Each operation gives **one binary result**.
5. A digital circuit that implements these operations is called a **logic gate**.

| Operation | Symbol | Expression | Rule |
|---|---|---|---|
| AND | dot | Z = X . Y | 1 only when **both** are 1 |
| OR | plus | Z = X + Y | 1 when **any one** is 1 |
| NOT | prime or bar | Z = X' | **complement** (opposite) |

#### Four laws of logic (write any four)
| Law | AND form | OR form |
|---|---|---|
| **Identity** | A . 1 = A | A + 0 = A |
| **Null (domination)** | A . 0 = 0 | A + 1 = 1 |
| **Idempotent** | A . A = A | A + A = A |
| **Complement** | A . A' = 0 | A + A' = 1 |
| **Commutative** | A . B = B . A | A + B = B + A |
| **Associative** | (A.B).C = A.(B.C) | (A+B)+C = A+(B+C) |
| **Distributive** | A.(B+C) = A.B + A.C | A + (B.C) = (A+B).(A+C) |
| **Absorption** | A.(A+B) = A | A + A.B = A |
| **De Morgan** | (A.B)' = A' + B' | (A+B)' = A' . B' |

*In short:* **Binary logic has two values, three operations (AND, OR, NOT), and laws like identity, null, idempotent, complement.**

---

## Q.2 b) Find the POS for F(A,B,C,D) = PiM(2,3,5,8,10,13,14) + d(1,6,7,11) and realize using NOR gates. [5]

### 3.5 Simplifying with POS
To get the **product of sums** group the **0s** instead of the 1s. For each group of 0s write a **sum term**: a variable that is **0 in the whole group appears plain**, a variable that is **1 appears complemented**, and a changing variable is dropped.

**Quick method:** find the minimum SOP of F' (group the 0s), then complement it using De Morgan.

### 3.6.6 J25 Q2b  F(A,B,C,D) = PiM(2,3,5,8,10,13,14) + d(1,6,7,11)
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

### 4.3.1 J25 Q2(b): F(A,B,C,D) = PiM(2,3,5,8,10,13,14) + d(1,6,7,11)
**Minimum POS (K-map, verified):** F = (C' + D)(B' + C + D')(A + C')(A' + B + D)
```
 Level 1 (one NOR per sum):   S1 = NOR(C', D)   S2 = NOR(B', C, D')   S3 = NOR(A, C')   S4 = NOR(A', B, D)
 Level 2:                      F  = NOR(S1, S2, S3, S4)
```
Inverters needed for the complemented literals A', B', C', D' = 4. So the circuit uses **4 NOT + 4 NOR + 1 NOR = 9 NOR gates**. Verified on every non don't-care row.

---

## Q.2 c) Simplify using K-map and write the Verilog program: i) F(X,Y,Z) = Sum(0,1,4,5,6)+d(2,3) ii) F(W,X,Y,Z) = Sum(5,6,7,12,14,15)+d(9,11,13). [10]

### 3.4 Don't care conditions
A **don't care** (written **X** or d) is an input combination that **never occurs** or whose output **does not matter**. We may treat it as **1 or 0**, whichever gives a **larger group**.

### 3.6.7 J25 Q2c (i)  F(X,Y,Z) = Sum(0,1,4,5,6) + d(2,3)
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

### 3.6.8 J25 Q2c (ii)  F(W,X,Y,Z) = Sum(5,6,7,12,14,15) + d(9,11,13)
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

### 5.3.3 Verilog for J25 Q2(c): the two K-map functions
**Simplified first** (K-map): i) F = Z'Y'   ii) F = XZXYWX

**i) F(X,Y,Z) = Sum(0,1,4,5,6) + d(2,3)**
```verilog
module j25_q2c_i(input X, Y, Z, output F);   // F = Y' + Z'
  assign F = ~Y | ~Z;
endmodule
```
**ii) F(W,X,Y,Z) = Sum(5,6,7,12,14,15) + d(9,11,13)**
```verilog
module j25_q2c_ii(input W, X, Y, Z, output F); // F = XZ + XY + WX
  assign F = (X & Z) | (X & Y) | (W & X);
endmodule
```
Both modules were elaborated and checked against their truth tables (don't care rows excluded). Verified: `programs/m1_gates.v`.

---
