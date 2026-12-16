# Module 2: Question Coverage Index

Where every Module 2 PYQ of the 8 papers is answered.

| File | Topics |
|---|---|
| [01-Combinational-Circuits.md](01-Combinational-Circuits.md) | combinational vs sequential, design procedure, half/full adder and subtractor, BCD adder, magnitude comparator, decoder (2:4, 3:8, full adder with decoder), encoder and priority encoder, MUX (4:1, 8:1, 16:1, function implementation), code converters |
| [02-Sequential-Circuits.md](02-Sequential-Circuits.md) | SR latch NOR/NAND, D latch, D/JK/T flip-flops, race around, edge and master-slave triggering, characteristic and excitation tables, registers, shift registers, ripple/synchronous/mod-N/ring/Johnson counters, FSM design, Mealy vs Moore, 101 detector |
| [programs/](programs/) | Verilog: dff, counter4, mod6, sr_latch_nand, seq101 (all elaborated with Yosys) |

## PYQ list for this module

- **2.1 Combinational vs sequential, design procedure, code converter**
- [D25 Q3a] Difference between combinational and sequential circuits with block diagrams [5]**
- [D24 Q3a] Combinational circuit design procedure with code conversion example [10]**
- [J25M Q3a] Design BCD to Excess-3 code converter [10]**
- [MODEL Q4b] Design BCD to excess-3 converter [8]**
- [J24 Q3a] Implement BCD to excess-3 converter [10]**
- **2.2 Adders and subtractors**
- [D25 Q3b, J25 Q3b] Verilog for full adder and full subtractor [7 / 6]**
- [D24 Q3b] Design full adder, develop dataflow Verilog [10]**
- [J24 Q4a, J24S Q2c] Full adder with truth table, K-map; using two half adders and OR [10 / 5]**
- [D25 Q3c] 4 bit adder with carry look ahead [8]**
- [D23 Q4a] Design and explain 4 bit adder with carry look ahead [10]**
- [J25 Q4b] 4-bit adder using 4 full adders [6]**
- [MODEL Q3b] Four-bit adder using 4 full adders [8]**
- **2.3 Decoders (3:8, full adder using decoder, Boolean functions)**
- [J24 Q3b] Implement full adder using 3:8 decoder [10]**
- [J25M Q3b] Design 3:8 decoder, full adder using it [10]**
- [J25 Q3a] Define decoder, implement F1=Sum(1,3,4,7), F2=Sum(0,2,3,6) [6]**
- [MODEL Q4c] Decoder, 3:8 decoder with enable, F1=Sum(1,3,7), F2=Sum(2,3,5) [7]**
- [J24S Q3b] 2:4 decoder with logic diagram and truth table [10]**
- **2.4 Encoders and priority encoders**
- [D25 Q4b] Encoder, 8:3 encoder with diagram, truth table, applications [7]**
- [J25 Q3c] Design octal to binary encoder [8]**
- [J24S Q3a] 4 input priority encoder [10]**
- [D23 Q3b] Priority encoder, design 4:2 priority encoder [10]**
- **2.5 Multiplexers**
- [D25 Q4a, J25 Q4a] Implement F = Sum(1,3,4,11,12,13,14,15) using 8:1 MUX [5 / 6]**
- [J24 Q4b] Realize F = Sum(1,3,4,11,12,13,14,15) using 8:1 MUX [10]**
- [D24 Q4a] 4x1 MUX block diagram, truth table, behavioral Verilog [10]**
- [J25M Q4a] 4x1 MUX with block diagram, truth table, behavioral Verilog [10]**
- [J24S Q2a] Define multiplexer, 2 to 1 line multiplexer [10]**
- [D23 Q4b] Multiplexer, design 9:1 mux using 2:1 mux [10]**
- [MODEL Q3c] Y = Sum(0,1,6,7,8,9,10,11,12,14) using 16:1 and 8:1 MUX [7]**
- **2.6 Storage elements: latches, flip-flops**
- [D25 Q4c] Latch, working of SR and D flip flop, characteristic table and equations [8]**
- [J25 Q4c] Characteristic equation, excitation table, FSM for SR, JK, D [8]**
- [D24 Q4b] Storage elements, SR and D latch with logic diagram and function table [10]**
- [D23 Q3a] Latch, SR latch using NOR, characteristic equation [10]**
- [J24S Q4a] Define latch, SR flip flop based on NOR [10]**
- [J24S Q4b] Clocked D flip flop with diagram [10]**
- [J25M Q4b] Flip flop, positive edge triggered D flip flop [10]**
- [MODEL Q3a] Differentiate latches and flip-flops [5]**
**
