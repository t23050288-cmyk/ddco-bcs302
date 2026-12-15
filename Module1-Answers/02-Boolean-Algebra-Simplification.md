# 2. Boolean Algebra: Laws, Simplification and Complement

Covers: "Reduce to minimum literals" (J24 Q1a), "Apply theorems and postulates to simplify, draw logic diagram" (J25M Q1a), "Complement of the function" (D24 Q1a).

---

## 2.1 Laws and theorems (memorize this table)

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

---

## 2.2 Reduce to the minimum number of literals (J24 Q1a)

**Method:** open brackets, apply the laws, and stop when no law can reduce it. Every answer below was checked by a truth table.

### (i) x(x' + y)
1. x . x' + x . y (distributive)
2. 0 + xy (complement law)
3. **= xy**

### (ii) x + x'y
1. (x + x')(x + y) (distributive, OR form)
2. 1 . (x + y) (complement)
3. **= x + y**

### (iii) (x + y)(x + y')
1. x + y y' (distributive, OR over AND)
2. x + 0 (complement)
3. **= x**

### (iv) xy + x'z + yz
1. yz . (x + x') = xyz + x'yz, so yz = xyz + x'yz.
2. xy + xyz + x'z + x'yz
3. xy(1 + z) + x'z(1 + y) (take common)
4. xy + x'z (null law: 1 + z = 1)
5. **= xy + x'z** (this is the **consensus theorem**, yz is the redundant term)

### (v) (x + y)(x' + z)(y + z)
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

## 2.3 Simplify with logic diagrams (J25 Makeup Q1a)

### (i) xy + x'z + yz  gives  xy + x'z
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

### (ii) x + x'y  gives  x + y
```
 ORIGINAL                         SIMPLIFIED
 x' --|AND|--- x'y  \             x --\
 y  --|   |          |OR|-- F          |OR|-- F
 x ----------------- /             y --/
 (1 NOT + 1 AND + 1 OR)           (only 1 OR gate)
```

---

## 2.4 Complement of a function (D24 Q1a)

**Method (De Morgan):** complement every variable, change AND to OR and OR to AND, then complement the whole.

### (i) F = xy' + x'y  (this is the XOR)
1. F' = (xy' + x'y)'
2. = (xy')' . (x'y)'  (De Morgan)
3. = (x' + y)(x + y')  (De Morgan again)
4. Multiply: x'x + x'y' + yx + yy' = 0 + x'y' + xy + 0
5. **F' = xy + x'y'**  (this is the XNOR)

### (ii) F = x'yz' + x'y'z
1. F' = (x'yz')' . (x'y'z)'
2. **F' = (x + y' + z)(x + y + z')**

**Check:** (x + y' + z) is 0 only for x = 0, y = 1, z = 0 and (x + y + z') is 0 only for x = 0, y = 0, z = 1. These are exactly the two rows where F = 1, so F' is 0 on them. Correct.

**Shortcut:** to complement quickly, **swap 0 and 1 in the truth table output**, or use the dual and complement each literal.

*In short:* **Complement = De Morgan on every term. XOR complement is XNOR.**
