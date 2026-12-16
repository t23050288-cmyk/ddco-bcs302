module mod6(input clk, rst, output reg [2:0] Q);
  always @(posedge clk or posedge rst)
    if (rst)            Q <= 3'b000;
    else if (Q == 3'd5) Q <= 3'b000;
    else                Q <= Q + 1'b1;
endmodule
