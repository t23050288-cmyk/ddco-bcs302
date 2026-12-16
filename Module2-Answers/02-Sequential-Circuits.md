# 2. Sequential Circuits: Latches, Flip-Flops, Registers, Counters, FSM

Covers: "SR latch using NOR/NAND", "D latch and D flip-flop", "JK, T flip-flops and race around condition", "edge triggering and master slave", "characteristic table and excitation table", "registers and shift registers", "counters: ripple, synchronous, mod-N, ring, Johnson", "sequential circuit design (state diagram, state table, FSM)".

---

## 2.1 What makes a circuit sequential

A sequential circuit has **memory**. Its output depends on the present inputs **and** the present state. The state is held by flip-flops, and a clock decides when the state changes.

Two types:
- **Synchronous:** all flip-flops change together on the clock edge. Easy to design and test. Used everywhere.
- **Asynchronous:** flip-flops change one after another (ripple). Simple and cheap, but slower and harder to debug.

---

## 2.2 SR latch using NOR gates

The simplest memory element: two NOR gates cross-coupled.

```
        +-----------+
 R ---- |NOR     Q  |----+---> Q
        |           |    |
    +---|NOR     Q' |<---+    (Q' is the other output)
 S -+---|           |
    |   +-----------+
```

| S | R | Q(next) | Meaning |
|---|---|---|---|
| 0 | 0 | Q (no change) | **hold** |
| 0 | 1 | 0 | **reset** |
| 1 | 0 | 1 | **set** |
| 1 | 1 | not allowed | **race / forbidden** |

**Why S = R = 1 is forbidden:** both outputs try to become 0, so Q and Q' stop being complements. When both inputs return to 0 together, the latch settles unpredictably, depending on which gate is faster.

**Characteristic equation:** Q(next) = S + R'Q, with the condition **S.R = 0**.

---

## 2.3 SR latch using NAND gates (active low)

Two NAND gates cross-coupled. Inputs are S' and R' (called S-bar and R-bar).

| S' | R' | Q(next) | Meaning |
|---|---|---|---|
| 1 | 1 | Q | hold |
| 1 | 0 | 1 | set |
| 0 | 1 | 0 | reset |
| 0 | 0 | not allowed | forbidden |

*In short:* **NOR latch is set by 1 on S. NAND latch is set by 0 on S-bar. Both forbid the both-active case.**

---

## 2.4 D latch (gated D latch)

Add a gate so that only one input is needed. D goes directly to S, and its complement to R, through an enable (clock) input.

| E (enable) | D | Q(next) |
|---|---|---|
| 0 | X | Q (hold) |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

**Characteristic equation:** Q(next) = **D** when E = 1.

**Problem:** it is **level sensitive**. While E stays 1, any change on D passes straight to Q. That is bad for building counters, so we need edge triggering.

---

## 2.5 Edge-triggered D flip-flop

The output changes **only at the clock edge** (rising or falling), not during the whole level.

| D | Q(next) |
|---|---|
| 0 | 0 |
| 1 | 1 |

**Characteristic equation:** **Q(next) = D**

This is the workhorse flip-flop of all processors and registers.

---

## 2.6 JK flip-flop and the race around condition

JK fixes the forbidden state of SR: when J = K = 1 the output **toggles**.

**Characteristic equation:** **Q(next) = J Q' + K' Q**

| J | K | Q(next) |
|---|---|---|
| 0 | 0 | Q (hold) |
| 0 | 1 | 0 (reset) |
| 1 | 0 | 1 (set) |
| 1 | 1 | Q' (toggle) |

**Race around condition:** in a **level-triggered** JK flip-flop with J = K = 1, the output toggles again and again for as long as the clock level is high, so the final value is unpredictable.

**Two cures (write both):**
1. **Master-slave JK:** two latches in series, the master works on the high level and the slave on the low level, so the output changes only once per clock pulse.
2. **Edge triggering:** the flip-flop responds only to the clock transition, so it can toggle only once per edge.

---

## 2.7 T flip-flop

Tie J and K together to make a toggle flip-flop.

**Characteristic equation:** **Q(next) = T XOR Q**

| T | Q(next) |
|---|---|
| 0 | Q (hold) |
| 1 | Q' (toggle) |

Used in counters: a T flip-flop divides the clock frequency by 2.

---

## 2.8 Characteristic table versus excitation table (your notes skip this, it is asked)

- **Characteristic table:** given the inputs, what is the next state. It describes the flip-flop.
- **Excitation table:** given the present state and the required next state, **what inputs must be applied**. It is used in design.

**JK excitation table:**

| Q | Q(next) | J | K |
|---|---|---|---|
| 0 | 0 | 0 | X |
| 0 | 1 | 1 | X |
| 1 | 0 | X | 1 |
| 1 | 1 | X | 0 |

**SR excitation table:** 0 to 0 gives S=0, R=X; 0 to 1 gives S=1, R=0; 1 to 0 gives S=0, R=1; 1 to 1 gives S=X, R=0.

**D excitation table:** Q(next) = D, so **D is simply the next state**.

**T excitation table:** 0 to 0 gives T=0; 0 to 1 gives T=1; 1 to 0 gives T=1; 1 to 1 gives T=0, that is **T = Q XOR Q(next)**.

---

## 2.9 Register

A register is a group of flip-flops that store one word, all clocked together.

**4-bit register:** four D flip-flops, common clock, common enable. When enable = 1, all four bits load in parallel.

**Uses:** holding operands, temporary storage, processor registers.

---

## 2.10 Shift registers (four modes)

| Mode | Full form | Behaviour |
|---|---|---|
| SISO | serial in, serial out | data enters one bit at a time and leaves one bit at a time; used for delay |
| SIPO | serial in, parallel out | enters serially, all bits available at once; used to convert serial line data to a word |
| PISO | parallel in, serial out | loads a word, shifts it out bit by bit; used to send a word down a serial line |
| PIPO | parallel in, parallel out | plain register |

A **universal shift register** adds mode control lines so it can shift left, shift right, load in parallel, or hold.

**4-bit SISO timing (write this):** with input 1 0 1 1 and clock pulses, after four pulses the word 1011 sits in the register and appears at the serial output one bit per pulse.

---

## 2.11 Counters

### Asynchronous (ripple) counter
The first flip-flop is clocked by the external clock; each later flip-flop is clocked by the **Q output of the previous one**. The count ripples through the chain, so each stage adds delay.

A 3-bit ripple counter counts 000 to 111 (mod-8) and divides the clock by 8.

**Mod-N ripple counter:** use n flip-flops so that 2^n >= N, and **clear the counter as soon as the count N is reached** by decoding that state with a NAND gate into the clear inputs.

### Synchronous counter
All flip-flops get the **same clock**, so all outputs change together and there is no ripple delay. Next-state logic decides which flip-flops toggle.

### Mod-6 synchronous counter using JK flip-flops (verified worked design)

Count sequence: 000, 001, 010, 011, 100, 101, then back to 000. States 110 and 111 are unused.

| Present Q2 Q1 Q0 | Next Q2 Q1 Q0 |
|---|---|
| 0 0 0 | 0 0 1 |
| 0 0 1 | 0 1 0 |
| 0 1 0 | 0 1 1 |
| 0 1 1 | 1 0 0 |
| 1 0 0 | 1 0 1 |
| 1 0 1 | 0 0 0 |
| 1 1 0 | X X X |
| 1 1 1 | X X X |

From the excitation table, after K-map simplification with the two unused states as don't cares:

- **J2 = Q1 Q0, K2 = Q1' Q0**
- **J1 = Q2' Q0, K1 = Q0**
- **J0 = 1, K0 = 1**

Q0 toggles every clock, which is what a T flip-flop does. Verified by simulation: the sequence is 000, 001, 010, 011, 100, 101 and then back to 000. The two unused states 110 and 111 also lead back into the sequence (110 goes to 111, then to 100; 111 goes to 100), so the counter is self-correcting.

**Careful:** K2 must be **Q1'Q0**, not Q1Q0. With K2 = Q1Q0 the counter reaches 101 and then oscillates between 100 and 101 forever, because Q2 is never cleared.

### Ring counter
A shift register with the output of the last flip-flop fed back to the input, and a single 1 loaded at the start.

4-bit ring counter sequence (four states):
```
1000 -> 0100 -> 0010 -> 0001 -> 1000 ...
```
It needs no decoder to know the count, but it wastes states: 4 states from 4 flip-flops.

### Johnson counter (twisted ring)
The **complement** of the last output is fed back.

4-bit Johnson counter sequence (eight states):
```
0000 -> 1000 -> 1100 -> 1110 -> 1111 -> 0111 -> 0011 -> 0001 -> 0000 ...
```
It gives **2n states from n flip-flops**, twice the ring counter.

*In short:* **Ripple = chained clocks (slow). Synchronous = one clock (fast). Ring = n states. Johnson = 2n states.**

---

## 2.12 Sequential circuit design (the 7 steps to write)

1. **State diagram** from the word problem.
2. **State table:** present state, input, next state, output.
3. **State reduction** if two states behave identically.
4. **State assignment:** give each state a binary code.
5. **Excitation table:** write the required flip-flop inputs using the excitation table.
6. **K-map** for each flip-flop input and each output.
7. **Draw the circuit** and verify.

### Mealy versus Moore

| Point | Mealy | Moore |
|---|---|---|
| Output depends on | present state **and** input | present state only |
| Number of states | usually fewer | usually more |
| Output timing | can change with the input, same clock | changes only with the state |
| Used when | fast response needed | safe, glitch-free output needed |

### Worked example: sequence detector for 101 (overlapping), Mealy type

States: S0 = nothing matched, S1 = got 1, S2 = got 10.

| Present state | Input | Next state | Output Z |
|---|---|---|---|
| S0 | 0 | S0 | 0 |
| S0 | 1 | S1 | 0 |
| S1 | 0 | S2 | 0 |
| S1 | 1 | S1 | 0 |
| S2 | 0 | S0 | 0 |
| S2 | 1 | S1 | 1 |

The output 1 appears in state S2 when the input is 1, that is when the bits 1 0 1 have just arrived. Overlapping is handled because from S2 with input 1 we go back to S1 (that 1 can start the next 101).

---

## 2.13 Verilog for sequential circuits

**D flip-flop (edge triggered):**
```verilog
module dff(input clk, D, output reg Q);
  always @(posedge clk) Q <= D;
endmodule
```

**4-bit synchronous counter:**
```verilog
module counter4(input clk, rst, output reg [3:0] Q);
  always @(posedge clk or posedge rst)
    if (rst) Q <= 4'b0000;
    else     Q <= Q + 1'b1;
endmodule
```

**Mod-6 counter:**
```verilog
module mod6(input clk, rst, output reg [2:0] Q);
  always @(posedge clk or posedge rst)
    if (rst)         Q <= 3'b000;
    else if (Q == 3'd5) Q <= 3'b000;
    else             Q <= Q + 1'b1;
endmodule
```

**SR latch (behavioural, NAND type with active-low inputs):**
```verilog
module sr_latch_nand(input Sn, Rn, output reg Q, Qn);
  always @(*) begin
    case ({Sn, Rn})
      2'b11: begin end            // hold
      2'b10: begin Q = 1; Qn = 0; end
      2'b01: begin Q = 0; Qn = 1; end
      default: begin Q = 1; Qn = 1; end   // forbidden
    endcase
  end
endmodule
```

**Sequence detector 101 (Mealy):**
```verilog
module seq101(input clk, rst, x, output reg z);
  localparam S0 = 2'd0, S1 = 2'd1, S2 = 2'd2;
  reg [1:0] state, next;
  always @(posedge clk or posedge rst)
    if (rst) state <= S0; else state <= next;
  always @(*) begin
    z = 0;
    case (state)
      S0: next = x ? S1 : S0;
      S1: next = x ? S1 : S2;
      S2: begin next = x ? S1 : S0; z = x; end
      default: next = S0;
    endcase
  end
endmodule
```

---

## 2.14 Quick revision lines

- **SR latch:** hold, set, reset, forbidden. Equation Q+ = S + R'Q with S.R = 0.
- **D latch** is level sensitive; **D flip-flop** is edge triggered, Q+ = D.
- **JK:** hold, set, reset, toggle; Q+ = JQ' + K'Q; race around cured by master-slave or edge triggering.
- **T:** Q+ = T XOR Q, the building block of counters.
- **Excitation table** is used in design; characteristic table describes behaviour.
- **Counters:** ripple (chained clock), synchronous (common clock), mod-N (clear at N), ring (n states), Johnson (2n states).
- **Design steps:** state diagram, state table, reduce, assign, excite, K-map, draw.
