# BCS302 - Model Question Paper I (2023-24 CBCS Scheme)
## Module 1: Boolean Algebra, Logic Gates, K-map, NAND/NOR, Verilog

---

## Q.01 a) Demonstrate the non-associativity of the NOR gate. [5]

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

## Q.01 b) Design a car safety alarm circuit with inputs door, key, seat pressure and seat belt: truth table, K-map, NOR only circuit. [8]

### 6.1 Car safety alarm circuit (Model Q.01 b)

#### Problem in short
Inputs: **D** = door closed, **K** = key in, **P** = driver on seat (seat pressure), **B** = seat belt fastened. Each is **1 when the condition is true**.
The alarm **A = 1** in two cases:
1. **The door is not closed and the key is in:** D' . K
2. **The door is closed, the key is in, the driver is on the seat and the belt is not fastened:** D . K . P . B'

#### Step 1: Boolean expression from the words
A = D'K + DKPB'

#### Step 2: Truth table (16 rows, D K P B order)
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

#### Step 3: K-map
```
  DK\PB | 00  01  11  10
 -------------------------
     00 |  0   0   0   0      (m0,m1,m3,m2)
     01 |  1   1   1   1      (m4,m5,m7,m6)
     11 |  0   0   0   1      (m12,m13,m15,m14)
     10 |  0   0   0   0      (m8,m9,m11,m10)
```
Groups: **D'K** (m4, m5, m6, m7, a quad) and **K P B'** (m6, m14, a pair).

#### Step 4: Simplified expression (verified)
**A = D'K + KPB'**   (the second term is KPB' because the K-map pair m6, m14 drops D)

#### Step 5: Circuit using NOR gates only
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

## Q.01 c) With an example explain the working of Test Bench in Verilog. [7]

### 5.6 Test bench

#### Definition
A **test bench** is a Verilog module that **has no ports**. It **applies input values** to the circuit under test (called **DUT**, Design Under Test) and **shows the output**, so that the design can be checked **without hardware**.

#### Points
1. Inputs are declared as **reg** (we change them). Outputs are **wire** (we observe them).
2. The DUT is **instantiated** inside the test bench.
3. An **initial** block gives the input values at set times using `#delay`.
4. `$monitor` prints values **whenever they change**. `$display` prints once.
5. `$finish` ends the simulation.

#### Example: test bench for the full adder
```verilog
module fa_tb;
  reg a, b, cin;
  wire sum, cout;
  full_adder_df dut (a, b, cin, sum, cout);   // instantiate DUT
  initial begin
    $monitor("%0t  a=%b b=%b cin=%b  sum=%b cout=%b", $time, a, b, cin, sum, cout);
    a = 0; b = 0; cin = 0;
    #10 a = 0; b = 0; cin = 1;
    #10 a = 0; b = 1; cin = 0;
    #10 a = 0; b = 1; cin = 1;
    #10 a = 1; b = 0; cin = 0;
    #10 a = 1; b = 0; cin = 1;
    #10 a = 1; b = 1; cin = 0;
    #10 a = 1; b = 1; cin = 1;
    #10 $finish;
  end
endmodule
```
Expected output: sum = a xor b xor cin, cout = majority of the three inputs.

*In short:* **Test bench = module without ports. reg for inputs, wire for outputs, instantiate DUT, apply values with delays, print with $monitor.**

---

## Q.02 a) Demonstrate the positive and negative logic signal. [5]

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

## Q.02 b) Month of the year given in four bit form, output 1 for 31 day months: truth table, SOP and POS, K-map, basic gates. [8]

### 6.2 Month with 31 days (Model Q.02 b)

#### Problem in short
A 4 bit input ABCD gives the month: January = 0000, February = 0001, ... December = 1011. The output F = 1 if the month has **31 days**. Inputs **1100 to 1111** never occur, so they are **don't care**.

#### Step 1: which months have 31 days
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

#### Step 2 (i): expressions
**Canonical SOP:** F = Sum m(0, 2, 4, 6, 7, 9, 11) + d(12, 13, 14, 15)
**Canonical POS:** F = Pi M(1, 3, 5, 8, 10) . d(12, 13, 14, 15)

#### Step 3 (ii): K-map
```
  AB\CD | 00  01  11  10
 -------------------------
     00 |  1   0   0   1      (m0,m1,m3,m2)
     01 |  1   0   1   1      (m4,m5,m7,m6)
     11 |  X   X   X   X      (m12,m13,m15,m14)
     10 |  0   1   1   0      (m8,m9,m11,m10)
```
Groups: **B C** (m6, m7, m14, m15), **A' D'** (m0, m2, m4, m6) and **A D** (m9, m11, m13, m15). Don't cares X are used to enlarge groups.

#### Step 4: simplified SOP (verified for all 12 valid months)
**F = BC + A'D' + AD**

#### Step 5 (iii): realize with basic gates
```
 A' , D'  from two NOT gates
 G1 = AND(B, C)
 G2 = AND(A', D')
 G3 = AND(A, D)
 F  = OR(G1, G2, G3)
```
Gates: 2 NOT + 3 AND + 1 OR (3 input) = **6 gates**.

*In short:* **List the 31 day months (0,2,4,6,7,9,11), mark 12 to 15 as X, group to get F = BC + A'D' + AD.**

---

## Q.02 c) What is a User Defined Primitive in Verilog? General rules for UDP, example, schematic for UDP_02467. [7]

### 5.7 User Defined Primitive (UDP)

#### Definition
A **User Defined Primitive (UDP)** is a **gate that the designer defines using a truth table**, instead of using the built-in gates. It is written with `primitive ... endprimitive`.

#### General rules for a UDP
1. A UDP **starts with `primitive` and ends with `endprimitive`**.
2. It has **exactly one output** (the **first port**). It can have **many inputs**.
3. **No bidirectional ports.**
4. Declaration of the output as `output`, inputs as `input`.
5. The **behaviour is given in a `table ... endtable`**.
6. Each table row is written as **inputs : output ;** with a **colon** between them.
7. Values allowed are **0, 1 and x**.
8. A UDP does **not contain** any other module or statement. It is used **like a gate** (`UDP_02467 u1 (D, A, B, C);`).
9. UDP can be **combinational** (output depends on present inputs) or **sequential** (output also depends on the previous state).

#### Example UDP_02467: output is 1 for the minterms 0, 2, 4, 6, 7
```verilog
primitive UDP_02467 (D, A, B, C);
  output D;
  input A, B, C;
  table
    // A B C : D
       0 0 0 : 1;
       0 0 1 : 0;
       0 1 0 : 1;
       0 1 1 : 0;
       1 0 0 : 1;
       1 0 1 : 0;
       1 1 0 : 1;
       1 1 1 : 1;
  endtable
endprimitive
```
**Simplified function (K-map, verified):** D = C' + AB
```
        BC:   00   01   11   10
   A = 0  |    1    0    0    1       groups: C' (m0,m2,m4,m6)  and  AB (m6,m7)
   A = 1  |    1    0    1    1
```
**Schematic of the circuit with UDP_02467:** one AND gate (A, B), one NOT gate (C), one OR gate.
```
 A --\
      |AND|--- AB --\
 B --/               |OR|--- D = C' + AB
 C --|NOT|--- C' ---/
```
Using the UDP in a module:
```verilog
module use_udp(input A, B, C, output D);
  UDP_02467 u1 (D, A, B, C);
endmodule
```

*In short:* **UDP = a gate defined by a truth table, one output first, inputs next, table of rows.**

---

## Q.04 a) Explain different modeling styles used to write code in Verilog with an example. [5]

### 5.1 What is Verilog

#### Definition
**Verilog** is a **Hardware Description Language (HDL)** used to **describe, simulate and design digital circuits** by writing text instead of drawing gates.

#### Points
1. A circuit is written as a **module**.
2. A module has a **name, port list (inputs and outputs), and a body**.
3. Keywords: `module`, `endmodule`, `input`, `output`, `wire`, `reg`, `assign`, `always`.
4. Verilog is **case sensitive**. Statements end with a **semicolon**.
5. Comments start with `//`.
6. A circuit can be written in **four styles** of modeling.

#### Basic module format
```verilog
module name (input A, B, output Y);
   // body : declarations and statements
endmodule
```

### 5.2 Four modeling styles

| Style | Idea | Keyword |
|---|---|---|
| **Gate level (structural)** | connect **gates** with wires | `and`, `or`, `not`, `nand`, `nor`, `xor` |
| **Dataflow** | describe the **equation** (flow of data) | `assign` |
| **Behavioral** | describe the **behaviour** with procedural code | `always`, `initial` |
| **Switch level** | transistors as switches | `nmos`, `pmos` |

#### Same circuit Y = A.B + C' in the three main styles
```verilog
// DATAFLOW : continuous assignment
module model_dataflow(input A, B, C, output Y);
  assign Y = (A & B) | ~C;
endmodule

// GATE LEVEL : instantiate gates
module model_gate(input A, B, C, output Y);
  wire w1, w2;
  and g1 (w1, A, B);
  not g2 (w2, C);
  or  g3 (Y, w1, w2);
endmodule

// BEHAVIORAL : always block
module model_behav(input A, B, C, output reg Y);
  always @(A or B or C)
    Y = (A & B) | ~C;
endmodule
```
All three give the same truth table (verified for all 8 rows).

#### Differences
| Gate level | Dataflow | Behavioral |
|---|---|---|
| Shows the **gates** | Shows the **Boolean equation** | Shows the **algorithm** |
| Uses gate primitives | Uses `assign` | Uses `always`, `if`, `case` |
| Output is a `wire` | Output is a `wire` | Output must be a `reg` |
| Closest to hardware | Easy for combinational logic | Easy for large designs |

*In short:* **Gate level = connect gates. Dataflow = assign equation. Behavioral = always block.**

---
