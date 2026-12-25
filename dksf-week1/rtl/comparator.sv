// -----------------------------------------------------------------------------
// A2 comparator: compares two W-bit numbers.
// Spec: exactly one of lt, eq, gt is 1.
//   is_signed = 0: a and b are unsigned.
//   is_signed = 1: a and b are two's complement (e.g. 4'b1111 = -1 < 4'b0001).
//  write the body.
// -----------------------------------------------------------------------------
module comparator #(parameter int W = 4) (
  input  logic [W-1:0] a,
  input  logic [W-1:0] b,
  input  logic         is_signed,
  output logic         lt,
  output logic         eq,
  output logic         gt
);

  assign lt = is_signed ? ($signed(a) < $signed(b)) : (a < b);
  assign eq = (a == b); //is_signed ? ($signed(a) == $signed(b) : (a == b);
  assign gt = is_signed ? ($signed(a) > $signed(b)) : (a > b);

/*
	if(is_signed) 
	begin
	      if($signed(a) < $signed(b))
		      lt = 1'b1;	
	      else if($signed(a) == $signed(a))
		      eq = 1'b1;
	      else
		      gt = 1'b1;
      	end
	else 
	begin
		if(a<b)
			lt = 1'b1;
		else if(a == b)
			eq = 1'b1;
		else 
			gt = 1'b1;
	end

  */
  
endmodule
