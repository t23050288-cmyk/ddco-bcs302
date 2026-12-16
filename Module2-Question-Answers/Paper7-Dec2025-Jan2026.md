# BCS302 - Dec 2025/Jan 2026 Exam
## Module 2: Combinational and Sequential Logic

---

## Q.3 a) Explain the difference between combinational and sequential circuits with their block diagrams and examples. [5]

### 4.5 Sequential circuit and combinational circuit differences (D25 Q3 a)

| Combinational circuit | Sequential circuit |
|---|---|
| Output depends **only on the present inputs** | Output depends on **present inputs and the past (stored state)** |
| **No memory** | **Has memory** (latches or flip flops) |
| **No clock** needed | Usually works with a **clock** |
| **Faster**, simpler | Slower, more complex |
| Example: adder, decoder, MUX, encoder | Example: counter, register, flip flop |
| Block: inputs go to **logic gates** and give outputs | Block: inputs and the **fed back state** go to logic, and a **memory element** stores the next state |

#### Block diagrams
```
 COMBINATIONAL:   inputs --> [ combinational logic ] --> outputs

 SEQUENTIAL:      inputs --> [ combinational logic ] --> outputs
                                  ^            |
                       present    |            |  next state
                         state    +--[ memory (flip flops) ]<--+
                                         ^ clock
```
*In short:* **Combinational has no memory. Sequential has memory and feedback of the state.**

---

## Q.3 b) Write the Verilog program to implement full adder and full subtractor circuits. [7]

### 4.6 Half subtractor and full subtractor with Verilog (D25 Q3 b, J25 Q3 b)

#### Half subtractor
| A | B | Difference | Borrow |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
**Difference = A xor B, Borrow = A' B.**

#### Full subtractor (A - B - Bin)
**Difference D = A xor B xor Bin.  Borrow out Bout = A' B + A' Bin + B Bin.**

#### Verilog for full adder and full subtractor
```verilog
module full_adder(input a, b, cin, output sum, cout);
  assign sum  = a ^ b ^ cin;
  assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module full_subtractor(input a, b, bin, output diff, bout);
  assign diff = a ^ b ^ bin;
  assign bout = (~a & b) | (~a & bin) | (b & bin);
endmodule
```
(Both modules were synthesized and checked on all 8 input rows.)

#### Full subtractor using two half subtractors
HS1 takes A, B and gives D1 = A xor B and B1 = A'B. HS2 takes D1, Bin and gives **D = D1 xor Bin** and B2 = D1' Bin. **Bout = B1 + B2.**

*In short:* **Full adder: sum is a xor b xor cin. Full subtractor: diff is a xor b xor bin, borrow is a'b + a'bin + b bin.**

---

## Q.3 c) Describe and explain 4 bit adder with carry look ahead. [8]

### 4.4 Four bit adder with carry look ahead (D25 Q3 c, D23 Q4 a, J24 Q4 a)

#### Problem with the ripple carry adder
In a ripple carry adder the carry of every stage has to travel through all the earlier stages. For n bits the carry delay is **2n gate delays** (each full adder has an AND and an OR level), so a 4 bit adder takes **8 gate delays**.

#### Idea of carry look ahead
**Compute all carries directly from the inputs A, B and C0**, without waiting for the earlier stages.

#### Two new signals for every stage
- **Carry generate: Gi = Ai . Bi.** The stage **creates a carry by itself** (both bits are 1).
- **Carry propagate: Pi = Ai xor Bi.** The stage **passes on** an incoming carry.

Then, for each stage:
- **Sum: Si = Pi xor Ci**
- **Carry: Ci+1 = Gi + Pi . Ci**

#### Carry equations (substitute step by step)
- **C1 = G0 + P0 C0**
- **C2 = G1 + P1 G0 + P1 P0 C0**
- **C3 = G2 + P2 G1 + P2 P1 G0 + P2 P1 P0 C0**
- **C4 = G3 + P3 G2 + P3 P2 G1 + P3 P2 P1 G0 + P3 P2 P1 P0 C0**

These four carries depend **only on the inputs**, so all of them are produced **at the same time**.

#### Block diagram
```
  A3 B3     A2 B2     A1 B1     A0 B0
   |  |      |  |      |  |      |  |
 [ PG ]    [ PG ]    [ PG ]    [ PG ]       one half adder each gives Pi and Gi
  P3 G3     P2 G2     P1 G1     P0 G0
    \        \        \        \
     +--------+---------+---------+---> [ 4 bit carry look ahead generator ] <--- C0
                                           C4   C3   C2   C1
   S3 = P3 xor C3    S2 = P2 xor C2    S1 = P1 xor C1    S0 = P0 xor C0
```

#### Delay comparison
- **P and G** are ready after **1 gate level**.
- Every carry is a **two level AND-OR** expression, so all carries are ready after **2 more levels**, **3 levels in all**.
- The sum needs one more XOR.
- A **4 bit ripple carry adder** needs **8 gate levels** for the last carry.

#### Advantages and disadvantages
| Advantage | Disadvantage |
|---|---|
| **Much faster** than ripple carry | **More hardware** (more gates) |
| Delay is almost **independent of the number of bits** | The AND and OR gates get **many inputs** as the width grows |
| Used in the ALU of processors | A 16 or 32 bit adder is built from several 4 bit blocks |

#### Verified
The sum S3 S2 S1 S0 and C4 from these equations equal A + B + C0 for **all 512 input combinations**.

*In short:* **G = AB makes a carry, P = A xor B passes a carry. Ci+1 = Gi + Pi Ci. Expand and all carries come together in 3 levels.**

---

## Q.4 a) Implement F(A,B,C,D) = Sum(1,3,4,11,12,13,14,15) using 8:1 MUX. [5]

### 5.3 Implement F(A,B,C,D) = Sum(1,3,4,11,12,13,14,15) using an 8:1 multiplexer (asked 3 times: D25 Q4 a, J25 Q4 a and J24 Q4 b)

#### Method
1. An **8:1 MUX has 3 select lines**, so connect **A, B, C to the select lines S2, S1, S0**. The fourth variable **D** is used as **data**.
2. Make a table with **one row for each pair of minterms** (2k and 2k+1). They differ only in D.
3. For each pair look at the value of F when **D = 0** and when **D = 1**:

| F when D = 0 | F when D = 1 | Connect to the data input |
|---|---|---|
| 0 | 0 | **0** |
| 1 | 1 | **1** |
| 0 | 1 | **D** |
| 1 | 0 | **D'** |

#### Table (minterms 1, 3, 4, 11, 12, 13, 14, 15)
| ABC (select) | Minterms | F at D=0 | F at D=1 | Input |
|---|---|---|---|---|
| 000 | m0, m1 | 0 | 1 | **I0 = D** |
| 001 | m2, m3 | 0 | 1 | **I1 = D** |
| 010 | m4, m5 | 1 | 0 | **I2 = D'** |
| 011 | m6, m7 | 0 | 0 | **I3 = 0** |
| 100 | m8, m9 | 0 | 0 | **I4 = 0** |
| 101 | m10, m11 | 0 | 1 | **I5 = D** |
| 110 | m12, m13 | 1 | 1 | **I6 = 1** |
| 111 | m14, m15 | 1 | 1 | **I7 = 1** |

#### Result
**I0 = D, I1 = D, I2 = D', I3 = 0, I4 = 0, I5 = D, I6 = 1, I7 = 1**

#### Circuit
```
 D  ---------------- I0
 D  ---------------- I1
 D' (NOT D) -------- I2
 0  ---------------- I3
 0  ---------------- I4        +--------+
 D  ---------------- I5   ---> | 8 : 1  |---- F
 1  ---------------- I6        |  MUX   |
 1  ---------------- I7        +-+--+--++
                                 |  |  |
                                 A  B  C   (select lines S2 S1 S0)
```
**Hardware needed:** one 8:1 MUX and one NOT gate.

#### Verified
The connections above reproduce F on **all 16 input rows** (and the Verilog version `f_mux8` was checked by synthesis).

#### Verilog for this MUX
```verilog
module f_mux8(input A, B, C, D, output Y);
  wire [7:0] I;
  assign I[0] = D;     assign I[1] = D;     assign I[2] = ~D;    assign I[3] = 1'b0;
  assign I[4] = 1'b0;  assign I[5] = D;     assign I[6] = 1'b1;  assign I[7] = 1'b1;
  assign Y = I[{A, B, C}];
endmodule
```

*In short:* **A B C on the select lines, D as data. Pair the minterms, write 0, 1, D or D' on each input.**

---

## Q.4 b) What is encoder? Design 8:3 encoder circuits with logic diagram and truth table and also list its applications. [7]

### 4.3 Encoder and octal to binary (8:3) encoder (D25 Q4 b, J25 Q3 c)

#### Definition
An **encoder** is a combinational circuit that converts **2^n input lines into n output lines**, giving the **binary code of the active input**. It is the **reverse of a decoder**.

#### Truth table of the 8:3 (octal to binary) encoder (exactly one input is 1)
| D7 | D6 | D5 | D4 | D3 | D2 | D1 | D0 | A2 | A1 | A0 |
|---|---|---|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 |
| 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 |
| 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 1 |
| 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 1 |
| 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |

#### Output equations (read the 1s of each output column)
- **A2 = D4 + D5 + D6 + D7**
- **A1 = D2 + D3 + D6 + D7**
- **A0 = D1 + D3 + D5 + D7**

#### Logic diagram
```
 D4, D5, D6, D7 ----[OR]---- A2
 D2, D3, D6, D7 ----[OR]---- A1
 D1, D3, D5, D7 ----[OR]---- A0
 (D0 is not connected: output 000 means D0 is active, or no input is active)
```
**Three 4-input OR gates** are enough.

#### Drawbacks
1. If **two inputs are high at once** the output is wrong (for example D3 and D5 together give 111).
2. The output **000** is the same for D0 and for **no input**, so it is ambiguous.
**Cure:** a **priority encoder** with a **valid output V**.

#### Applications
1. **Keyboard encoding** (key pressed to binary code).
2. **Interrupt priority** encoding in a processor.
3. **Digital to binary** conversion in measuring systems.
4. Converting **octal to binary**.
5. Data compression and **address generation**.

*In short:* **Encoder gives the binary number of the active input. 8:3 needs three OR gates. Use a priority encoder for multiple inputs.**

---

## Q.4 c) What is latch? Demonstrate the working of SR flip flop and D flip flop and write the characteristic table and equations. [8]

### 2.1 What makes a circuit sequential

A sequential circuit has **memory**. Its output depends on the present inputs **and** the present state. The state is held by flip-flops, and a clock decides when the state changes.

Two types:
- **Synchronous:** all flip-flops change together on the clock edge. Easy to design and test. Used everywhere.
- **Asynchronous:** flip-flops change one after another (ripple). Simple and cheap, but slower and harder to debug.

### 3.3 SR flip flop and characteristic tables (D25 Q4 c, J25 Q4 c)

#### Clocked SR flip flop
| CLK | S | R | Q(next) | Action |
|---|---|---|---|---|
| 0 | X | X | Q | no change |
| 1 | 0 | 0 | Q | **no change** |
| 1 | 0 | 1 | 0 | **reset** |
| 1 | 1 | 0 | 1 | **set** |
| 1 | 1 | 1 | ? | **invalid (forbidden)** |

**Characteristic equation: Q(t+1) = S + R'Q  with the condition S . R = 0**

#### Characteristic table (Q, inputs and next state)
| Q | S | R | Q(t+1) |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 0 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | X |
| 1 | 0 | 0 | 1 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | X |

#### Summary of all four flip flops (characteristic equation and excitation table)
| Flip flop | Characteristic equation | Excitation table (Q to Q+: inputs needed) |
|---|---|---|
| **SR** | Q+ = S + R'Q (SR = 0) | 0 to 0: S=0, R=X  0 to 1: S=1, R=0  1 to 0: S=0, R=1  1 to 1: S=X, R=0 |
| **JK** | Q+ = JQ' + K'Q | 0 to 0: J=0, K=X  0 to 1: J=1, K=X  1 to 0: J=X, K=1  1 to 1: J=X, K=0 |
| **D** | Q+ = D | 0 to 0: D=0  0 to 1: D=1  1 to 0: D=0  1 to 1: D=1 |
| **T** | Q+ = T xor Q | 0 to 0: T=0  0 to 1: T=1  1 to 0: T=1  1 to 1: T=0 |

**Characteristic table** gives next state from present state and inputs. **Excitation table** gives the inputs needed for a wanted state change. Excitation tables are used to **design counters**.

#### FSM (state diagram) representation
**SR:** two states. State 0 goes to 1 on S = 1. State 1 goes to 0 on R = 1. Self loops: state 0 stays on S = 0, state 1 stays on R = 0.
```
        S=1                     J=1 (K=X)
   (0) -------> (1)       (0) -----------> (1)
   (0) <------- (1)       (0) <----------- (1)
        R=1                     K=1 (J=X)
```
**JK:** state 0 to 1 when J = 1, state 1 to 0 when K = 1.
**D:** state follows D. **T:** state toggles when T = 1.

#### Verification
SR, JK and T characteristic equations and the JK excitation table were checked on every input row.

*In short:* **SR: S + R'Q. JK: JQ' + K'Q. D: D. T: T xor Q. Excitation table is the reverse of the characteristic table.**

### 3.2 Clocked D flip flop, positive edge triggered (J24S Q4 b, J25M Q4 b)

#### Definition
A **D (delay or data) flip flop** copies the input **D to the output Q at the active clock edge**. It has **one data input**, so the invalid state of the SR flip flop **cannot occur**.

#### Construction
A **gated SR latch** with an **inverter between S and R**: S = D and R = D'. So S and R are always opposite.

#### Symbol and function table
```
        +-----+
   D ---| D  Q|--- Q
 CLK -->|>  Q'|--- Q'
        +-----+
```
| CLK | D | Q(next) | Action |
|---|---|---|---|
| 0, 1 or falling | X | Q | **no change** |
| rising edge | 0 | **0** | reset |
| rising edge | 1 | **1** | set |

**Characteristic equation: Q(t+1) = D**

#### Operation of the positive edge triggered D flip flop
It is made of **two latches in series (master and slave)** or by three SR latches. At the **rising edge of the clock** the value of D at that moment is **sampled and stored**, and **then the input is ignored** until the next edge. So Q changes only at the rising edge.

#### Timing diagram
```
 CLK  _|‾‾|__|‾‾|__|‾‾|__
 D    __|‾‾‾‾‾‾|__________
 Q    ____|‾‾‾‾‾‾‾‾|_______    Q follows D, but only at the rising edge
```

#### Points
1. Setup time and hold time of D around the clock edge must be met.
2. Used in registers, counters and shift registers.

*In short:* **D flip flop: Q takes D at the clock edge. Q(t+1) = D.**

---
