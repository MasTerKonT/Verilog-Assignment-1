module five_bit_4x1_mux(In_3, In_2, In_1, In_0, Select, Out);
	input [4:0] In_3;
	input [4:0] In_2;
	input [4:0] In_1;
	input [4:0] In_0;
	input [1:0] Select;
	output [4:0] Out;

	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	wire [4:0] mid;
	wire [4:0] mid2;

	five_bit_2x1_mux I0(
		.In_0(In_0),
		.In_1(In_1),
		.Select(Select[0]),
		.Out(mid)
	);
	five_bit_2x1_mux I1(
		.In_0(In_2),
		.In_1(In_3),
		.Select(Select[0]),
		.Out(mid2)
	);
	five_bit_2x1_mux I3(
		.In_0(mid),
		.In_1(mid2),
		.Select(Select[1]),
		.Out(Out)
	);
	



endmodule
