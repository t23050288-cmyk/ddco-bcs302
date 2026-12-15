# 6. Design Problems: Car Safety Alarm and Month with 31 Days

Covers: Model paper Q.01(b) and Q.02(b). Both were checked against the words of the question on **all 16 input rows**.

---

## 6.1 Car safety alarm circuit (Model Q.01 b)

### Problem in short
Inputs: **D** = door closed, **K** = key in, **P** = driver on seat (seat pressure), **B** = seat belt fastened. Each is **1 when the condition is true**.
The alarm **A = 1** in two cases:
1. **The door is not closed and the key is in:** D' . K
2. **The door is closed, the key is in, the driver is on the seat and the belt is not fastened:** D . K . P . B'

### Step 1: Boolean expression from the words
A = D'K + DKPB'

### Step 2: Truth table (16 rows, D K P B order)
| D | K | P | B | A | | D | K | P | B | A |
|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | | 1 | 0 | 0 | 0 | 0 |
| 0 | 0 | 0 | 1 | 0 | | 1 | 0 | 0 | 1 | 0 |
| 0 | 0 | 1 | 0 | 0 | | 1 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 | | 1 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 0 | **1** | | 1 | 1 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | **1** | | 1 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | **1** | | 1 | 1 | 1 | 0 | **1** |
| 0 | 1 | 1 | 1 | **1** | | 1 | 1 | 1 | 1 | 0 |

Minterms where A = 1: **m4, m5, m6, m7, m14**.

### Step 3: K-map
```
  DK\PB | 00  01  11  10
 -------------------------
     00 |  0   0   0   0      (m0,m1,m3,m2)
     01 |  1   1   1   1      (m4,m5,m7,m6)
     11 |  0   0   0   1      (m12,m13,m15,m14)
     10 |  0   0   0   0      (m8,m9,m11,m10)
```
Groups: **D'K** (m4, m5, m6, m7, a quad) and **K P B'** (m6, m14, a pair).

### Step 4: Simplified expression (verified)
**A = D'K + KPB'**   (the second term is KPB' because the K-map pair m6, m14 drops D)

### Step 5: Circuit using NOR gates only
**Idea:** A = K . (D' + P B'). Use De Morgan so that only NOR gates are needed.
1. (D' + P B')' = D . (P' + B)   (De Morgan)
2. A = K . (D' + P B') = [ K' + D(P' + B) ]'   = **NOR( K' , D(P' + B) )**

Build step by step:
```
 K' = NOR(K, K)                 P' = NOR(P, P)              D' = NOR(D, D)      (3 inverters)
 U  = NOR(P', B)    = P B'
 V  = NOR(D', U)    = (D' + P B')' = D (P' + B)
 A  = NOR(K', V)    = K (D' + P B')  =  D'K + KPB'
```
Total NOR gates: 3 inverters + U + V + A = **6 NOR gates**. Verified on all 16 input rows.

*In short:* **Write the alarm rule as D'K + DKPB', simplify to D'K + KPB', build with 6 NOR gates.**

---

## 6.2 Month with 31 days (Model Q.02 b)

### Problem in short
A 4 bit input ABCD gives the month: January = 0000, February = 0001, ... December = 1011. The output F = 1 if the month has **31 days**. Inputs **1100 to 1111** never occur, so they are **don't care**.

### Step 1: which months have 31 days
| Month | Code (decimal) | Days | F |
|---|---|---|---|
| January | 0 | 31 | **1** |
| February | 1 | 28 | 0 |
| March | 2 | 31 | **1** |
| April | 3 | 30 | 0 |
| May | 4 | 31 | **1** |
| June | 5 | 30 | 0 |
| July | 6 | 31 | **1** |
| August | 7 | 31 | **1** |
| September | 8 | 30 | 0 |
| October | 9 | 31 | **1** |
| November | 10 | 30 | 0 |
| December | 11 | 31 | **1** |
| not used | 12 to 15 | | X |

### Step 2 (i): expressions
**Canonical SOP:** F = Sum m(0, 2, 4, 6, 7, 9, 11) + d(12, 13, 14, 15)
**Canonical POS:** F = Pi M(1, 3, 5, 8, 10) . d(12, 13, 14, 15)

### Step 3 (ii): K-map
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  1   0   0   1      (m0,m1,m3,m2)
     01 |  1   0   1   1      (m4,m5,m7,m6)
     11 |  X   X   X   X      (m12,m13,m15,m14)
     10 |  0   1   1   0      (m8,m9,m11,m10)
```
Groups: **B C** (m6, m7, m14, m15), **A' D'** (m0, m2, m4, m6) and **A D** (m9, m11, m13, m15). Don't cares X are used to enlarge groups.

### Step 4: simplified SOP (verified for all 12 valid months)
**F = BC + A'D' + AD**

### Step 5 (iii): realize with basic gates
```
 A' , D'  from two NOT gates
 G1 = AND(B, C)
 G2 = AND(A', D')
 G3 = AND(A, D)
 F  = OR(G1, G2, G3)
```
Gates: 2 NOT + 3 AND + 1 OR (3 input) = **6 gates**.

*In short:* **List the 31 day months (0,2,4,6,7,9,11), mark 12 to 15 as X, group to get F = BC + A'D' + AD.**
