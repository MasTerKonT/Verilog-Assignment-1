module left_shifter (
    input [2:0] In,
    output [4:0] Out
);

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    assign Out = {1'b0, In, 1'b0};

endmodule
