# 4. NAND and NOR Implementation (Universal Gates)

Covers: "Implement SOP using NAND gates", "Implement POS using NOR gates", "Simplify and implement using NAND", "Realization of AND, OR, NOT using NAND/NOR".
Every circuit below was simulated on all input rows and matches the function.

---

## 4.1 Why NAND and NOR are universal

**Definition:** a gate is **universal** if **any** Boolean function can be built using **only that gate**. **NAND and NOR are universal gates.**

### Building basic gates from NAND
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

### Building basic gates from NOR
| Gate needed | Built from NOR | Gates used |
|---|---|---|
| NOT | tie both inputs together: (A + A)' = A' | 1 |
| OR | NOR followed by NOT: ((A+B)')' | 2 |
| AND | invert both inputs then NOR: (A' + B')' = A . B | 3 |

---

## 4.2 SOP using NAND gates (NAND-NAND method)

### Rule (this is the whole trick)
1. Simplify the function to **minimum SOP**.
2. Replace **every AND gate and the final OR gate by NAND gates**.
3. First level: one NAND for each product term. Second level: one NAND whose inputs are the outputs of the first level.
4. A **single literal** term (like z) passes to the second level through an **inverter** (NAND with tied inputs), if the literal is complemented in the first level.

**Why it works:** F = T1 + T2 + T3 = ((T1 + T2 + T3)')' = (T1' . T2' . T3')' = NAND(T1', T2', T3'), and T1' = NAND of the literals of T1.


## 4.2.1 J24 Q2(b): F(x, y, z) = Sum(1, 2, 3, 4, 5, 7)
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

## 4.2.2 J25 Q1(c): F(w, x, y, z) = Sum(0, 1, 2, 4, 6, 7, 9, 12, 14)
**Simplified by K-map** (verified, all four groups are essential):
F = x'y'z + xz' + w'z' + w'xy
```
 NAND level 1:  A1 = NAND(x', y', z)    A2 = NAND(x, z')    A3 = NAND(w', z')    A4 = NAND(w', x, y)
 NAND level 2:  F  = NAND(A1, A2, A3, A4)
```
Inverters needed for x', y', z', w' = 4. Total **4 NOT + 4 NAND + 1 NAND = 9 gates**. Verified on all 16 rows.

## 4.2.3 J25 Makeup Q1(b): F(w, x, y, z) = Sum(1, 3, 7, 11, 15) + d(0, 2, 5)
**Simplified:** F = yz + w'x'
```
 P1 = NAND(y, z)        P2 = NAND(w', x')  with w' = NAND(w,w) and x' = NAND(x,x)
 F  = NAND(P1, P2)
```
Gate count: 2 NOT + 2 NAND + 1 NAND = **5 gates**. Verified on every non don't-care row.

## 4.3 POS using NOR gates (NOR-NOR method)

### Rule
1. Simplify to **minimum POS** (group the 0s).
2. Replace **every OR gate and the final AND gate by NOR gates**.
3. First level: one NOR for each **sum term**. Second level: one NOR of those outputs.

**Why it works:** F = S1 . S2 . S3 = (S1' + S2' + S3')' = NOR(S1', S2', S3') and S1' = NOR of the literals of S1.

## 4.3.1 J25 Q2(b): F(A,B,C,D) = PiM(2,3,5,8,10,13,14) + d(1,6,7,11)
**Minimum POS (K-map, verified):** F = (C' + D)(B' + C + D')(A + C')(A' + B + D)
```
 Level 1 (one NOR per sum):   S1 = NOR(C', D)   S2 = NOR(B', C, D')   S3 = NOR(A, C')   S4 = NOR(A', B, D)
 Level 2:                      F  = NOR(S1, S2, S3, S4)
```
Inverters needed for the complemented literals A', B', C', D' = 4. So the circuit uses **4 NOT + 4 NOR + 1 NOR = 9 NOR gates**. Verified on every non don't-care row.

## 4.3.2 D25 Q1(b): implement Y = AB' + BC' + ABC using NOR gates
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

## 4.4 Comparison
| NAND-NAND | NOR-NOR |
|---|---|
| Used for **SOP** | Used for **POS** |
| AND-OR becomes NAND-NAND | OR-AND becomes NOR-NOR |
| Simplify by grouping **1s** | Simplify by grouping **0s** |
| Needs inverters for complemented literals | Needs inverters for complemented literals |

*In short:* **SOP + NAND-NAND. POS + NOR-NOR. Replace every gate by the universal gate, add inverters for complemented literals.**
