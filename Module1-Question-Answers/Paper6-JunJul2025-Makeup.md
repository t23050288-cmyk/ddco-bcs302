# BCS302 - June/July 2025 Makeup Exam
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.1 a) Apply the basic theorems and postulates of Boolean algebra to simplify i) xy+x'z+yz ii) x+x'y, and draw the logic diagrams. [10]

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

### 2.3 Simplify with logic diagrams (J25 Makeup Q1a)

#### (i) xy + x'z + yz  gives  xy + x'z
```
 ORIGINAL (3 AND + 1 OR + 1 NOT = 5 gates)      SIMPLIFIED (2 AND + 1 OR + 1 NOT = 4 gates)
 x --|AND|--- xy                                x --|AND|--- xy  \
 y --|   |                                      y --|   |         |OR|--- F
 x'--|AND|--- x'z   \                           x'--|AND|--- x'z /
 z --|   |           |OR|--- F                 z --|   |
 y --|AND|--- yz    /
 z --|   |
```
Saves one AND gate and one input on the OR gate.

#### (ii) x + x'y  gives  x + y
```
 ORIGINAL                         SIMPLIFIED
 x' --|AND|--- x'y  \             x --\
 y  --|   |          |OR|-- F          |OR|-- F
 x ----------------- /             y --/
 (1 NOT + 1 AND + 1 OR)           (only 1 OR gate)
```

---

## Q.1 b) Apply K-map to simplify F(w,x,y,z) = Sum(1,3,7,11,15) with d(0,2,5) and implement with NAND gate. [10]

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

### 4.2.3 J25 Makeup Q1(b): F(w, x, y, z) = Sum(1, 3, 7, 11, 15) + d(0, 2, 5)
**Simplified:** F = yz + w'x'
```
 P1 = NAND(y, z)        P2 = NAND(w', x')  with w' = NAND(w,w) and x' = NAND(x,x)
 F  = NAND(P1, P2)
```
Gate count: 2 NOT + 2 NAND + 1 NAND = **5 gates**. Verified on every non don't-care row.

---

## Q.2 a) Describe the map method for three variables. [7]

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

## Q.2 b) Explain positive and negative logic and prove that positive AND is equal to negative OR. [7]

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

## Q.2 c) Develop a Verilog gate level description of the circuit shown in Fig Q2(c). [6]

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
