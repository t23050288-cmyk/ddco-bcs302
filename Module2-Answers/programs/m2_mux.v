// 4 x 1 multiplexer : behavioral model (case statement)
module mux4_behav(input I0, I1, I2, I3, S1, S0, output reg Y);
  always @(I0 or I1 or I2 or I3 or S1 or S0)
    case ({S1, S0})
      2'b00 : Y = I0;
      2'b01 : Y = I1;
      2'b10 : Y = I2;
      2'b11 : Y = I3;
    endcase
endmodule

// 4 x 1 multiplexer : dataflow model (conditional operator)
module mux4_dataflow(input I0, I1, I2, I3, S1, S0, output Y);
  assign Y = S1 ? (S0 ? I3 : I2) : (S0 ? I1 : I0);
endmodule

// 4 x 1 multiplexer : gate level model
module mux4_gate(input I0, I1, I2, I3, S1, S0, output Y);
  wire S1n, S0n, w0, w1, w2, w3;
  not g1 (S1n, S1);
  not g2 (S0n, S0);
  and g3 (w0, I0, S1n, S0n);
  and g4 (w1, I1, S1n, S0);
  and g5 (w2, I2, S1,  S0n);
  and g6 (w3, I3, S1,  S0);
  or  g7 (Y, w0, w1, w2, w3);
endmodule

// 8 x 1 multiplexer for F(A,B,C,D) = Sum(1,3,4,11,12,13,14,15)  (A B C select, D data)
module f_mux8(input A, B, C, D, output Y);
  wire [7:0] I;
  assign I[0] = D;      // m0 m1
  assign I[1] = D;      // m2 m3
  assign I[2] = ~D;     // m4 m5
  assign I[3] = 1'b0;   // m6 m7
  assign I[4] = 1'b0;   // m8 m9
  assign I[5] = D;      // m10 m11
  assign I[6] = 1'b1;   // m12 m13
  assign I[7] = 1'b1;   // m14 m15
  assign Y = I[{A, B, C}];
endmodule
