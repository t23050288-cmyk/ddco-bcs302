// UDP: combinational user defined primitive. Output D = 1 for minterms 0,2,4,6,7 of (A,B,C)
primitive UDP_02467 (D, A, B, C);
  output D;
  input A, B, C;
  table
    // A B C : D
       0 0 0 : 1;
       0 0 1 : 0;
       0 1 0 : 1;
       0 1 1 : 0;
       1 0 0 : 1;
       1 0 1 : 0;
       1 1 0 : 1;
       1 1 1 : 1;
  endtable
endprimitive

