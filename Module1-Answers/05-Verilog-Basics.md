# 5. Verilog HDL: Modeling Styles, Dataflow, Gate Level, UDP, Test Bench, Delays

Covers: "Explain dataflow modeling with example", "Verilog gate level description of the circuit", "Different modeling styles with example", "Test bench", "User defined primitives (UDP)", "Verilog code and time diagram with propagation delay".
Programs are in `programs/`. Every module was synthesized and checked on all input rows against its truth table (the UDP table was checked against its specification).

---

## 5.1 What is Verilog

### Definition
**Verilog** is a **Hardware Description Language (HDL)** used to **describe, simulate and design digital circuits** by writing text instead of drawing gates.

### Points
1. A circuit is written as a **module**.
2. A module has a **name, port list (inputs and outputs), and a body**.
3. Keywords: `module`, `endmodule`, `input`, `output`, `wire`, `reg`, `assign`, `always`.
4. Verilog is **case sensitive**. Statements end with a **semicolon**.
5. Comments start with `//`.
6. A circuit can be written in **four styles** of modeling.

### Basic module format
```verilog
module name (input A, B, output Y);
   // body : declarations and statements
endmodule
```

---

## 5.2 Four modeling styles

| Style | Idea | Keyword |
|---|---|---|
| **Gate level (structural)** | connect **gates** with wires | `and`, `or`, `not`, `nand`, `nor`, `xor` |
| **Dataflow** | describe the **equation** (flow of data) | `assign` |
| **Behavioral** | describe the **behaviour** with procedural code | `always`, `initial` |
| **Switch level** | transistors as switches | `nmos`, `pmos` |

### Same circuit Y = A.B + C' in the three main styles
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

### Differences
| Gate level | Dataflow | Behavioral |
|---|---|---|
| Shows the **gates** | Shows the **Boolean equation** | Shows the **algorithm** |
| Uses gate primitives | Uses `assign` | Uses `always`, `if`, `case` |
| Output is a `wire` | Output is a `wire` | Output must be a `reg` |
| Closest to hardware | Easy for combinational logic | Easy for large designs |

*In short:* **Gate level = connect gates. Dataflow = assign equation. Behavioral = always block.**

---

## 5.3 Dataflow modeling

### Definition
In **dataflow modeling** a circuit is described by **how data flows between signals**, using the **continuous assignment** `assign` with Boolean operators.

### Points
1. `assign` is **always active**. When any right side signal changes, the left side is **updated automatically**.
2. Operators: `&` AND, `|` OR, `~` NOT, `^` XOR, `~&` NAND, `~|` NOR.
3. The left side must be a **wire**.
4. Several assign statements run **in parallel**, the order does not matter.
5. Delay can be added: `assign #10 Y = A & B;`

## 5.3.1 Example: full adder in dataflow
```verilog
module full_adder_df(input a, b, cin, output sum, cout);
  assign sum  = a ^ b ^ cin;
  assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
```

## 5.3.2 Example 2 (D23 Q2b): Y = (AB' + A'B)(CB + AD)(AB'C + AC)
```verilog
module y_dataflow(input A, B, C, D, output Y);
  assign Y = ((A & ~B) | (~A & B)) & ((C & B) | (A & D)) & ((A & ~B & C) | (A & C));
endmodule
```
**Behavioral model of the same function:**
```verilog
module y_behavioral(input A, B, C, D, output reg Y);
  always @(A or B or C or D)
    Y = ((A & ~B) | (~A & B)) & ((C & B) | (A & D)) & ((A & ~B & C) | (A & C));
endmodule
```
(Both verified on all 16 rows. The function is 1 **only for A B C D = 1 0 1 1**, so it simplifies to Y = A B' C D.)

---

## 5.4 Gate level description of a circuit

### Rules
1. Name every **internal wire** (`wire w1;`).
2. Each gate is written as: `gate_type instance_name (output, input1, input2, ...);`
3. The **output is always the first** terminal.

### Fig Q2(c) (June/July 2025 Makeup): G1 = AND(A,B) gives w1, G2 = NOT(C) gives E, G3 = OR(w1, E) gives D
```verilog
module circuit_q2c(input A, B, C, output D, E);
  wire w1;
  and G1 (w1, A, B);
  not G2 (E, C);
  or  G3 (D, w1, E);
endmodule
```
Output equations: **E = C'** and **D = A.B + C'**. Verified on all 8 rows.

### Fig Q2(c) of Dec 2024 (G1 AND, G2 NOT, G3 OR) uses the same structure.

---

## 5.5 Propagation delay with time diagram (D23 Q2c, J24 Q2b)

### Definition
**Propagation delay** is the **time a gate takes to change its output** after its input changes. In Verilog it is written with `#`.

```verilog
// AND gate delay = 30 ns, OR gate delay = 10 ns
// F = ((A.B) + (A'.B)) . (C + D)
module delay_circuit(input A, B, C, D, output F);
  wire Abar, w1, w2, w3, w4;
  not          n1 (Abar, A);
  and #(30)    g1 (w1, A, B);
  and #(30)    g2 (w2, Abar, B);
  or  #(10)    g3 (w3, w1, w2);
  or  #(10)    g4 (w4, C, D);
  and #(30)    g5 (F, w3, w4);
endmodule
```
### Calculation of delays
| Path | Delay |
|---|---|
| A or B to F (through AND, OR, AND) | 30 + 10 + 30 = **70 ns** (longest) |
| C or D to F (through OR, AND) | 10 + 30 = **40 ns** (shortest) |

### Time diagram idea (write this in the exam)
```
 A,B change at t = 0
 w1, w2 change at t = 30 ns      (after the AND gates)
 w3     changes at t = 40 ns      (after the OR gate, 30 + 10)
 F      changes at t = 70 ns      (after the last AND, 40 + 30)

 time (ns)   0        30       40                70
 A,B     ____|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
 w1,w2   ____________|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
 w3      ____________________|‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾
 F       ______________________________|‾‾‾‾‾‾‾‾‾‾
```
The function simplifies to **F = B.(C + D)** (verified). The delays only change **when** F changes, not **what** it becomes.

---

## 5.6 Test bench

### Definition
A **test bench** is a Verilog module that **has no ports**. It **applies input values** to the circuit under test (called **DUT**, Design Under Test) and **shows the output**, so that the design can be checked **without hardware**.

### Points
1. Inputs are declared as **reg** (we change them). Outputs are **wire** (we observe them).
2. The DUT is **instantiated** inside the test bench.
3. An **initial** block gives the input values at set times using `#delay`.
4. `$monitor` prints values **whenever they change**. `$display` prints once.
5. `$finish` ends the simulation.

### Example: test bench for the full adder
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

## 5.7 User Defined Primitive (UDP)

### Definition
A **User Defined Primitive (UDP)** is a **gate that the designer defines using a truth table**, instead of using the built-in gates. It is written with `primitive ... endprimitive`.

### General rules for a UDP
1. A UDP **starts with `primitive` and ends with `endprimitive`**.
2. It has **exactly one output** (the **first port**). It can have **many inputs**.
3. **No bidirectional ports.**
4. Declaration of the output as `output`, inputs as `input`.
5. The **behaviour is given in a `table ... endtable`**.
6. Each table row is written as **inputs : output ;** with a **colon** between them.
7. Values allowed are **0, 1 and x**.
8. A UDP does **not contain** any other module or statement. It is used **like a gate** (`UDP_02467 u1 (D, A, B, C);`).
9. UDP can be **combinational** (output depends on present inputs) or **sequential** (output also depends on the previous state).

### Example UDP_02467: output is 1 for the minterms 0, 2, 4, 6, 7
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

## 5.3.3 Verilog for J25 Q2(c): the two K-map functions
**Simplified first** (K-map): i) F = Z' + Y'   ii) F = XZ + XY + WX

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
