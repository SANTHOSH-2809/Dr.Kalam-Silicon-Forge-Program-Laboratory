// -----------------------------------------------------------------------------
// A4 Gate Golf: y = a ^ b, built ONLY from nand2 instances (lib/nand2.sv).
// No assign, no always, no operators. Fewest gates wins the leaderboard.
// -----------------------------------------------------------------------------
module xor_n (input logic a, input logic b, output logic y);
  
  	wire n1,n2,n3,n4;
	nand2 g1(.a(a),.b(a),.y(n1));
	nand2 g2(.a(b),.b(b),.y(n2));
	nand2 g3(.a(n1),.b(b),.y(n3));
	nand2 g4(.a(n2),.b(a),.y(n4));
	nand2 g5(.a(n3),.b(n4),.y(y));
endmodule
