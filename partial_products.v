module partial_products (
    input [2:0] A,
    input [1:0] B,
    output [2:0] p1,
    output [2:0] p2
);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    assign p1 = A & {3{B[0]}};
    assign p2 = A & {3{B[1]}};

endmodule
