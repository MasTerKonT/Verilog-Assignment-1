module multiplier (
    input [2:0] A,
    input [1:0] B,
    output [2:0] p1,
    output [4:0] p2_shifted
);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire [2:0] cable;
    
    partial_products pp(
        .A(A),
        .B(B),
        .p1(p1),
        .p2(cable)

    );

    left_shifter ls(
        .In(cable),
        .Out(p2_shifted)
    );


endmodule
