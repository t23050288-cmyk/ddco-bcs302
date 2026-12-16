module dff(input clk, D, output reg Q);
  always @(posedge clk) Q <= D;
endmodule
