// Three modeling styles for the SAME function Y = A.B + C'
module model_dataflow(input A, B, C, output Y);
  assign Y = (A & B) | ~C;
endmodule

module model_gate(input A, B, C, output Y);
  wire w1, w2;
  and g1 (w1, A, B);
  not g2 (w2, C);
  or  g3 (Y, w1, w2);
endmodule

module model_behav(input A, B, C, output reg Y);
  always @(A or B or C)
    Y = (A & B) | ~C;
endmodule
