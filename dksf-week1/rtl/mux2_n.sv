// -----------------------------------------------------------------------------
// A4 Gate Golf: y = s ? d1 : d0, built ONLY from nand2 instances.
// -----------------------------------------------------------------------------
module mux2_n (input logic d0, input logic d1, input logic s, output logic y);

  wire w1, w2, w3;
  nand2 g1(.a(d0),.b(w2),.y(w1));
  nand2 g2(.a(s),.b(s),.y(w2));
  nand2 g3(.a(s),.b(d1),.y(w3));
  nand2 g4(.a(w1),.b(w3),.y(y));
endmodule
