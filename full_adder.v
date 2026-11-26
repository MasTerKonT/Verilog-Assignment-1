module full_adder(
    input A,
    input B,
    input Cin,
    output S,
    output Cout
);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire out_1, out_2, out_3, out_4, out_5, out_6, out_7;

    nand g1(out_1, A, B);
    nand g2(out_2, out_1, A);
    nand g3(out_3, out_1, B);
    nand g4(out_4, out_2, out_3);

    nand g5(out_5, out_4, Cin);
    nand g6(out_6, out_5, out_4);
    nand g7(out_7, out_5, Cin);
    nand g8(S, out_6, out_7);
    nand g9(Cout, out_1, out_5);

endmodule
