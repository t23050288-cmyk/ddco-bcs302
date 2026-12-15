# BCS302 - Dec 2025/Jan 2026 Exam
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.1 a) Obtain the minimum expression for the POS expression F(A,B,C,D) = PiM(0,1,5,7,9,13,15) + d(3,10). [5]

### 3.5 Simplifying with POS
To get the **product of sums** group the **0s** instead of the 1s. For each group of 0s write a **sum term**: a variable that is **0 in the whole group appears plain**, a variable that is **1 appears complemented**, and a changing variable is dropped.

**Quick method:** find the minimum SOP of F' (group the 0s), then complement it using De Morgan.

### 3.6.1 D25 Q1a  F(A,B,C,D) = PiM(0,1,5,7,9,13,15) + d(3,10)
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

---

## Q.1 b) Implement Y = AB' + BC' + ABC in SOP form using NOR gates. [5]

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

### 4.3.2 D25 Q1(b): implement Y = AB' + BC' + ABC using NOR gates
1. Simplify (verified by truth table): Y = A + BC'
2. SOP using NOR: Y = (A + BC')
   - B' = NOR(B, B)
   - T = NOR(B', C) = (B' + C)' = B C'
   - Z = NOR(A, T) = (A + BC')'
   - Y = NOR(Z, Z) = A + BC'  (invert once more)
```
 B --|NOR(tied)|-- B' --\
                         |NOR|-- BC' --\
 C -------------------- /               |NOR|-- Z --|NOR(tied)|-- Y = A + BC'
 A ------------------------------------/
```
Total **4 NOR gates**. Verified on all 8 rows.

---

## Q.1 c) Identify the essential prime implicants of F(w,x,y,z) = Sum(0,1,4,5,6,7,9,11,14,15) and F(A,B,C,D) = Sum(0,2,3,5,7,8,10,11,14,15). [10]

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

### 3.6.2 D25 Q1c (i)  F(w,x,y,z) = Sum(0,1,4,5,6,7,9,11,14,15)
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

### 3.6.3 D25 Q1c (ii)  F(A,B,C,D) = Sum(0,2,3,5,7,8,10,11,14,15)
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

---

## Q.2 a) Demonstrate the positive and negative logic using AND gate. [5]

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

## Q.2 b) Simplify using K-map: i) F(P,Q,R,S) = Sum(0,2,5,7,8,10,13)+d(1,4,15) ii) F(A,B,C,D) = (A'+B+C)(A'+C'+D)(B'+C+D). [10]

### 3.4 Don't care conditions
A **don't care** (written **X** or d) is an input combination that **never occurs** or whose output **does not matter**. We may treat it as **1 or 0**, whichever gives a **larger group**.

### 3.6.4 D25 Q2b (i)  F(P,Q,R,S) = Sum(0,2,5,7,8,10,13) + d(1,4,15)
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

### 3.6.22 D25 Q2b (ii)  F(A,B,C,D) = (A'+B+C)(A'+C'+D)(B'+C+D)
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
- **Minimum SOP:** F = CDBDA'CA'B'
- **Minimum POS:** F = (C' + D')(B' + D')(A + C')(A + B)
- Note: the three sums given in the question are **not** all essential, so the minimum POS needs only three sums of the same shape.

---

## Q.2 c) Explain dataflow modeling in Verilog with an example program. [5]

### 5.3 Dataflow modeling

#### Definition
In **dataflow modeling** a circuit is described by **how data flows between signals**, using the **continuous assignment** `assign` with Boolean operators.

#### Points
1. `assign` is **always active**. When any right side signal changes, the left side is **updated automatically**.
2. Operators: `&` AND, `|` OR, `~` NOT, `^` XOR, `~&` NAND, `~|` NOR.
3. The left side must be a **wire**.
4. Several assign statements run **in parallel**, the order does not matter.
5. Delay can be added: `assign #10 Y = A & B;`

---
