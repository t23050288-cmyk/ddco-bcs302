# 1. Combinational Circuits: Design, Adders, Decoders, Encoders, Multiplexers

Covers: "Combinational vs sequential, design procedure, code converter", "Half adder, full adder, BCD adder, subtractor", "Decoder 3:8 and full adder with decoder", "Encoder and priority encoder", "Multiplexer 4:1, 8:1, 16:1 and implementing Boolean functions".

---

## 1.1 Combinational versus sequential circuit

| Point | Combinational | Sequential |
|---|---|---|
| Output depends on | present inputs only | present inputs **and** past outputs (stored state) |
| Memory | no memory | memory (flip-flops) needed |
| Feedback | no | yes (state fed back) |
| Clock | not needed | needed for synchronous type |
| Examples | adder, MUX, decoder, encoder, comparator | flip-flop, register, counter, FSM |

*In short:* **Combinational = no memory, output now. Sequential = memory, output depends on history.**

---

## 1.2 Design procedure (write these 6 steps for any design question)

1. **Understand the statement** and decide how many input and output variables are needed.
2. **Assign letters** to inputs and outputs, and fix the meaning of 0 and 1.
3. **Truth table** listing every input combination and the required output.
4. **K-map** for each output and get the minimum SOP expression.
5. **Draw the logic diagram** using AND-OR-NOT, then convert to NAND only if asked.
6. **Verify** with a truth table or a timing diagram.

---

## 1.3 Half adder

Adds two bits A, B. Outputs Sum and Carry.

| A | B | S | C |
|---|---|---|---|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 1 |

**Equations:** S = A'B + AB' = **A XOR B**, C = **A.B**

**Limitation:** it has no carry input, so it cannot add the carry coming from the previous bit. A full adder is needed for multi-bit addition.

---

## 1.4 Full adder

Adds three bits A, B, Cin.

| A | B | Cin | S | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

**Equations (memorize):**
- **S = A XOR B XOR Cin**
- **Cout = AB + B Cin + A Cin**

**Two half adders + one OR gate** gives a full adder: HA1 adds A, B giving S1, C1; HA2 adds S1, Cin giving S, C2; Cout = C1 OR C2.

**4-bit ripple carry adder:** four full adders in a chain, Cout of each fed to Cin of the next. Delay grows with the number of bits, which is why the carry look ahead adder exists.

---

## 1.5 Half subtractor and full subtractor

**Half subtractor** (A, B): Difference = A XOR B, Borrow = **A'.B**

**Full subtractor** (A, B, Bin): Difference = **A XOR B XOR Bin**, Bout = **A'B + A'Bin + B Bin**

| A | B | Bin | D | Bout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 0 |
| 1 | 1 | 0 | 0 | 0 |
| 1 | 1 | 1 | 1 | 1 |

*In short:* **Difference is XOR again; the borrow looks at A' first.**

---

## 1.6 BCD adder (very common 8-mark question)

Add two BCD digits (0 to 9) plus carry in. The binary sum is correct only up to 9. If the 4-bit sum is more than 9, or if a carry out appears, we must **add 6 (0110)** to skip the six unused codes 1010 to 1111.

**Correction condition:** add 6 if **Cout = 1 OR S3S2 + S3S1 = 1** (that is sum 10 to 15).

**Block diagram:**
```
 A(4) --+
        +--> 4-bit binary adder --> S(4), Cout
 B(4) --+                         |
                                  +--> correction detect (Cout + S3S2 + S3S1)
                                  v
                           second 4-bit adder  (+0 or +0110)
                                  v
                             BCD sum, final carry
```

**Worked checks (verified):**
- 7 + 5: 0111 + 0101 = 1100 (12), Cout = 0. 12 > 9 so add 6: 1100 + 0110 = **1 0010**, that is BCD 12. Correct.
- 4 + 3: 0100 + 0011 = 0111 (7). 7 <= 9 so add 0: answer **0111**, that is 7. Correct.
- 9 + 9: 1001 + 1001 = 1 0010 with Cout = 1. Cout = 1 so add 6 to the low nibble: 0010 + 0110 = 1000, giving **1 1000**, that is BCD 18. Correct.

---

## 1.7 Magnitude comparator (2-bit)

Compare A = A1A0 with B = B1B0. Three outputs: A>B, A=B, A<B.

**A=B** when both bit pairs are equal: **(A1 XNOR B1) . (A0 XNOR B0)**

**A>B** when **A1B1' + (A1 XNOR B1) . A0B0'**

**A<B** when **A1'B1 + (A1 XNOR B1) . A0'B0**

*In short:* **Compare from the MSB down; the first bit where they differ decides.**

---

## 1.8 Decoder

A decoder has n inputs and **2^n outputs**; exactly one output is active for each input code.

**2:4 decoder equations:** D0 = A1'A0', D1 = A1'A0, D2 = A1A0', D3 = A1A0

**3:8 decoder:** eight 3-input AND gates, each fed with one minterm of A, B, C. An enable input E is ANDed with all outputs so the decoder can be switched off.

### Implementing Boolean functions with a decoder
A 3:8 decoder generates **all eight minterms**. Any function of 3 variables is the OR of the minterms where it is 1.

**Example:** F(A,B,C) = Sum(1,3,5,7) = A'B'C + A'BC + AB'C + ABC. Since the four terms cover every case where C = 1, **F = C**. Connect decoder outputs 1, 3, 5, 7 to a 4-input OR gate.

### Full adder using a 3:8 decoder
- S = Sum(1,2,4,7), so OR decoder outputs 1, 2, 4, 7
- Cout = Sum(3,5,6,7), so OR decoder outputs 3, 5, 6, 7

That is the standard 6-mark answer: one decoder plus two OR gates.

---

## 1.9 Encoder and priority encoder

An encoder is the reverse of a decoder: **2^n inputs, n outputs**. It outputs the binary code of the active input.

**Octal to binary (8:3) equations:**
A2 = D4 + D5 + D6 + D7, A1 = D2 + D3 + D6 + D7, A0 = D1 + D3 + D5 + D7

**Problem:** if two inputs are high at the same time the output is wrong. That is why a **priority encoder** is used.

**Priority encoder (4:2) with valid output:** the highest-numbered active input wins.

| D3 | D2 | D1 | D0 | A1 | A0 | V |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | X | X | 0 |
| 0 | 0 | 0 | 1 | 0 | 0 | 1 |
| 0 | 0 | 1 | X | 0 | 1 | 1 |
| 0 | 1 | X | X | 1 | 0 | 1 |
| 1 | X | X | X | 1 | 1 | 1 |

**Equations:** A1 = D2 + D3, A0 = D3 + D1D2', **V = D0 + D1 + D2 + D3**

*In short:* **Encoder gives the code of the input. Priority encoder gives the code of the highest input, plus a valid flag.**

---

## 1.10 Multiplexer

A MUX is a data selector: **2^n data inputs, n select lines, 1 output.**

**4:1 MUX equation:** Y = S1'S0'I0 + S1'S0I1 + S1S0'I2 + S1S0I3

**8:1 MUX:** three select lines S2S1S0 choose one of eight inputs.

**16:1 MUX from five 4:1 MUXes:** four 4:1 MUXes take the 16 inputs; their four outputs go to a fifth 4:1 MUX whose select lines are the two higher bits. The lowest two bits select inside each first-level MUX.

### Implementing a Boolean function with a MUX (favourite question)
A MUX with n select lines implements any function of **n+1 variables**: connect the n variables to the select lines and wire each data input to **0, 1, the leftover variable, or its complement**.

**Example:** F(A,B,C) = Sum(1,3,5,6) using a 4:1 MUX with select lines A, B (verified):
- A=0, B=0: C=0 gives F=0 and C=1 gives F=1, so I0 = **C**
- A=0, B=1: C=0 gives F=0 and C=1 gives F=1, so I1 = **C**
- A=1, B=0: C=0 gives F=0 and C=1 gives F=1, so I2 = **C**
- A=1, B=1: C=0 gives F=1 and C=1 gives F=0, so I3 = **C'**

So the final answer is **I0 = I1 = I2 = C and I3 = C'**, which is just the variable C on three inputs and its complement on the fourth.

---

## 1.11 Code converters

**BCD to excess-3** (add 3, that is 0011). For inputs 0 to 9 the outputs are w x y z; inputs 1010 to 1111 are don't cares.
- w = A + BC + BD
- x = B'C + B'D + BC'D'
- y = CD + C'D'
- z = D'

**Binary to Gray:** G3 = B3, G2 = B3 XOR B2, G1 = B2 XOR B1, G0 = B1 XOR B0
**Gray to binary:** B3 = G3, B2 = G3 XOR G2, B1 = B2 XOR G1, B0 = B1 XOR G0

---

## 1.12 Quick revision lines

- **Half adder:** S = A XOR B, C = AB. **Full adder:** S = A XOR B XOR Cin, Cout = AB + BCin + ACin.
- **Subtractor borrow:** half = A'B, full = A'B + A'Bin + BBin.
- **BCD adder:** binary add, then add 0110 if the sum is more than 9 or a carry out appears.
- **Decoder:** n inputs, 2^n outputs, one active. Use it to build any minterm-sum function.
- **Encoder:** 2^n in, n out. A priority encoder adds a valid bit.
- **MUX:** 2^n in, n select, 1 out. n select lines implement any function of n+1 variables.
- **Comparator:** decide from the MSB down.
