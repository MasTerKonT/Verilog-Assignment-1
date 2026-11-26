module main(A, B, op, Result, Zero, Neg);
    input [2:0] A;
    input [1:0] B;
    input [1:0] op;
    output [4:0] Result;
    output Zero;
    output Neg;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire [4:0] p2_shifted, X, Y, S, max_out;
    wire [2:0] p1;
    wire sel_mul, sub, op_not0, op_not1;

    not not1 (op_not0, op[0]);
    and and1 (sel_mul, op[1], op_not0);
    not not2 (op_not1, op[1]);
    and and2 (sub, op_not1, op[0]);

    multiplier m1(.A(A), .B(B), .p1(p1), .p2_shifted(p2_shifted));
    five_bit_2x1_mux mux_x(.In_1({2'b00, p1}), .In_0({2'b00, A}), .Select(sel_mul), .Out(X));
    five_bit_2x1_mux mux_y(.In_1({p2_shifted}), .In_0({3'b000, B}), .Select(sel_mul), .Out(Y));

    five_bit_addsub as1(.A(X), .B(Y), .M(op[0]), .S(S), .Cout());

    five_bit_2x1_mux mux_max(.In_1({3'b000, B}), .In_0({2'b00, A}), .Select(S[4]), .Out(max_out));
    five_bit_4x1_mux mux_out(.In_3(max_out), .In_2(S), .In_1(S), .In_0(S), .Select(op), .Out(Result));

    nor nor1 (Zero, Result[0], Result[1], Result[2], Result[3], Result[4]);
    and and3 (Neg, sub, Result[4]);


endmodule
