module sr_latch_nand(input Sn, Rn, output reg Q, Qn);
  always @(*) begin
    case ({Sn, Rn})
      2'b11: begin end
      2'b10: begin Q = 1; Qn = 0; end
      2'b01: begin Q = 0; Qn = 1; end
      default: begin Q = 1; Qn = 1; end
    endcase
  end
endmodule
