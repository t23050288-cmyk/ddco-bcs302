module counter4(input clk, rst, output reg [3:0] Q);
  always @(posedge clk or posedge rst)
    if (rst) Q <= 4'b0000;
    else     Q <= Q + 1'b1;
endmodule
