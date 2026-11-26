module five_bit_addsub(
    input [4:0] A,
    input [4:0] B,
    input M,
    output [4:0] S,
    output Cout
);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire out_0, out_1, out_2, out_3, out_4;
    wire [3:0] c;

    xor x0(out_0, B[0], M);
    xor x1(out_1, B[1], M);
    xor x2(out_2, B[2], M);
    xor x3(out_3, B[3], M);
    xor x4(out_4, B[4], M);

    full_adder f0(.A(A[0]), .B(out_0), .Cin(M), .S(S[0]), .Cout(c[0]));
    full_adder f1(.A(A[1]), .B(out_1), .Cin(c[0]), .S(S[1]), .Cout(c[1]));
    full_adder f2(.A(A[2]), .B(out_2), .Cin(c[1]), .S(S[2]), .Cout(c[2]));
    full_adder f3(.A(A[3]), .B(out_3), .Cin(c[2]), .S(S[3]), .Cout(c[3]));
    full_adder f4(.A(A[4]), .B(out_4), .Cin(c[3]), .S(S[4]), .Cout(Cout));


endmodule
