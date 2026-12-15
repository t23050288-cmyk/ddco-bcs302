// ---- Module 1 Verilog examples ----

// 1) Dataflow model: F = A.B + C'
module df_example(input A, B, C, output F);
  assign F = (A & B) | ~C;
endmodule

// 2) Gate level description of Fig Q2(c) (June/July 2025 makeup):
//    G1 = AND(A,B) -> w1 ; G2 = NOT(C) -> E ; G3 = OR(w1, E) -> D
module circuit_q2c(input A, B, C, output D, E);
  wire w1;
  and G1 (w1, A, B);
  not G2 (E, C);
  or  G3 (D, w1, E);
endmodule

// 3) D23 Q2b : Y = (AB' + A'B)(CB + AD)(AB'C + AC)  dataflow
module y_dataflow(input A, B, C, D, output Y);
  assign Y = ((A & ~B) | (~A & B)) & ((C & B) | (A & D)) & ((A & ~B & C) | (A & C));
endmodule

// 4) D23 Q2b : same function, behavioral model
module y_behavioral(input A, B, C, D, output reg Y);
  always @(A or B or C or D)
    Y = ((A & ~B) | (~A & B)) & ((C & B) | (A & D)) & ((A & ~B & C) | (A & C));
endmodule

// 5) Car alarm (Model Q1b) : A = K.P.B' + D'.K
module car_alarm(input D, K, P, B, output A);
  assign A = (K & P & ~B) | (~D & K);
endmodule

// 6) Month with 31 days (Model Q2b) : F = BC + A'D' + AD
module month31(input A, B, C, D, output F);
  assign F = (B & C) | (~A & ~D) | (A & D);
endmodule

// 7) K-map results used in J25 Q2c (Verilog for minimized expressions)
module j25_q2c_i(input X, Y, Z, output F);   // F = Y' + Z'
  assign F = ~Y | ~Z;
endmodule
module j25_q2c_ii(input W, X, Y, Z, output F); // F = XZ + XY + WX
  assign F = (X & Z) | (X & Y) | (W & X);
endmodule
