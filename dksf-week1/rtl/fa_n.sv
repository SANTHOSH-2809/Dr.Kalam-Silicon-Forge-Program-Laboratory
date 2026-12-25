// -----------------------------------------------------------------------------
// A4 Gate Golf: full adder, {cout, sum} = a + b + cin, ONLY nand2 instances.
// Instantiate nand2 directly (not xor_n), so the gate count is honest.
// -----------------------------------------------------------------------------
module fa_n (input logic a, input logic b, input logic cin, output logic sum, output logic cout);
 
 	wire [6:0]w;
	nand2 g1(.y(w[0]),.a(a),.b(b));
	nand2 g2(.y(w[1]),.a(a),.b(w[0]));
	nand2 g3(.y(w[2]),.a(w[0]),.b(b));
	nand2 g4(.y(w[3]),.a(w[1]),.b(w[2]));
	nand2 g5(.y(w[4]),.a(w[3]),.b(cin));
	nand2 g6(.y(w[5]),.a(w[3]),.b(w[4]));
	nand2 g7(.y(w[6]),.a(w[4]),.b(cin));
	nand2 g8(.y(sum),.a(w[5]),.b(w[6]));
	nand2 g9(.y(cout),.a(w[4]),.b(w[0]));
endmodule
