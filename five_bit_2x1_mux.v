module five_bit_2x1_mux(In_1, In_0, Select, Out);
	input [4:0] In_1;
	input [4:0] In_0;
	input Select;
	output [4:0] Out;

	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	one_bit_2x1_mux I0(
		.In_1(In_1[0]),
		.In_0(In_0[0]),
		.Select(Select),
		.Out(Out[0])
	);
	one_bit_2x1_mux I1(
		.In_1(In_1[1]),
		.In_0(In_0[1]),
		.Select(Select),
		.Out(Out[1])
	);
	one_bit_2x1_mux I2(
		.In_1(In_1[2]),
		.In_0(In_0[2]),
		.Select(Select),
		.Out(Out[2])
	);
	one_bit_2x1_mux I3(
		.In_1(In_1[3]),
		.In_0(In_0[3]),
		.Select(Select),
		.Out(Out[3])
	);
	one_bit_2x1_mux I4(
		.In_1(In_1[4]),
		.In_0(In_0[4]),
		.Select(Select),
		.Out(Out[4])
	);
	

endmodule
