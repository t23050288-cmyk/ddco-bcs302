module seq101(input clk, rst, x, output reg z);
  localparam S0 = 2'd0, S1 = 2'd1, S2 = 2'd2;
  reg [1:0] state, next;
  always @(posedge clk or posedge rst)
    if (rst) state <= S0; else state <= next;
  always @(*) begin
    z = 1'b0;
    case (state)
      S0: next = x ? S1 : S0;
      S1: next = x ? S1 : S2;
      S2: begin next = x ? S1 : S0; z = x; end
      default: next = S0;
    endcase
  end
endmodule
