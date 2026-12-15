# 1. Binary Logic, Logic Gates, Positive and Negative Logic

Covers: "Demonstrate positive and negative logic using AND gate", "Prove positive AND = negative OR", "What is binary logic, list 4 laws", "Show NAND and NOR are commutative but not associative", "Demonstrate non-associativity of NOR".

---

## 1.1 Binary logic

### Definition
**Binary logic** deals with variables that take only **two values, 1 and 0** (true or false, high or low, on or off), and with operations that have a logical meaning. Its algebra is called **Boolean algebra**.

### Points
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

### Four laws of logic (write any four)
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

## 1.2 Logic gates and their truth tables

### Definition
A **logic gate** is an electronic circuit with one or more inputs and **one output** that performs a logical operation.

| Gate | Output Y | Y = 1 when |
|---|---|---|
| AND | A . B | all inputs are 1 |
| OR | A + B | at least one input is 1 |
| NOT | A' | input is 0 |
| NAND | (A . B)' | not all inputs are 1 |
| NOR | (A + B)' | all inputs are 0 |
| XOR | A xor B | inputs are different |
| XNOR | (A xor B)' | inputs are same |

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

**NAND and NOR are called universal gates** because any other gate can be built using only NAND or only NOR.

---

## 1.3 Positive logic and negative logic

### Definition
- **Positive logic:** the **high** voltage level (H) means logic **1** and the **low** level (L) means logic **0**.
- **Negative logic:** the **low** level (L) means logic **1** and the **high** level (H) means logic **0**.

### Points
1. A gate is built from real voltages (for example H = +5 V, L = 0 V). The same gate can be read in **either** logic.
2. Only the **meaning of the voltage** changes. The hardware stays the same.
3. **A positive logic AND gate works as a negative logic OR gate.**
4. **A positive logic OR gate works as a negative logic AND gate.**
5. Positive logic is used in almost all modern circuits.

### Demonstration using an AND gate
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

### Diagram
```
 Positive logic:                    Negative logic:
 H = 1 , L = 0                      L = 1 , H = 0

 A ----|     |                      A ----|     |
       | AND |---- Y                      | OR  |---- Y
 B ----|     |                      B ----|     |
 (same physical gate, read two ways)
```

### Proof that positive AND = negative OR (asked in June/July 2025 Makeup)
In **negative logic** every value is **complemented**, so a positive input A appears as A' and positive output Y appears as Y'.

1. Positive logic AND: Y = A . B.
2. Convert to negative logic: replace each variable by its complement, Y' = A' . B'.
3. Take the complement of both sides: Y = (A' . B')'.
4. Use **De Morgan's law**: (A' . B')' = A + B.
5. So Y = A + B, which is the **OR** operation.

**Check with the table:** in positive logic AND, the output is 1 for A = B = 1. In negative logic the same physical output is read as 0, and the inputs A = B = 1 are read as 0, 0. So the gate gives 0 only when both are 0, which is the OR rule.

*In short:* **Positive logic: H = 1. Negative logic: L = 1. Positive AND = Negative OR, and positive OR = negative AND. Prove it with De Morgan.**

---

## 1.4 NAND and NOR are commutative but NOT associative

### Definitions
- **Commutative:** swapping the inputs does not change the output. A op B = B op A.
- **Associative:** grouping does not matter. (A op B) op C = A op (B op C).

### Commutative (true for both)
NAND: (A . B)' = (B . A)'. NOR: (A + B)' = (B + A)'. Because AND and OR are commutative, **both** gates are commutative.

### Not associative: proof by truth table (verified by program)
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
