// Circuit with propagation delay: AND gate = 30 ns, OR gate = 10 ns
// F = ((A.B) + (A'.B)) . (C + D)
module delay_circuit(input A, B, C, D, output F);
  wire Abar, w1, w2, w3, w4;
  not          n1 (Abar, A);
  and #(30)    g1 (w1, A, B);
  and #(30)    g2 (w2, Abar, B);
  or  #(10)    g3 (w3, w1, w2);
  or  #(10)    g4 (w4, C, D);
  and #(30)    g5 (F, w3, w4);
endmodule

// Test bench for the circuit
module delay_tb;
  reg A, B, C, D; wire F;
  delay_circuit dut (A, B, C, D, F);
  initial begin
    $monitor("%0t  A=%b B=%b C=%b D=%b  F=%b", $time, A, B, C, D, F);
    A = 0; B = 0; C = 0; D = 0;
    #100 A = 1; B = 1;
    #100 C = 1;
    #100 A = 0;
    #100 $finish;
  end
endmodule
