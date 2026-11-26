module one_bit_2x1_mux(In_1, In_0, Select, Out);
	input In_1;
	input In_0;
	input Select;
	output Out;

	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	wire out_1, out_2, select_not;
	and a1 (out_1, Select, In_1);
	not n1 (select_not, Select);
	and a2 (out_2, select_not, In_0);
	or o1 (Out, out_1, out_2);


endmodule
