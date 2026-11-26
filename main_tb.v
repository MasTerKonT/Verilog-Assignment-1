`timescale 1ns/1ps
module main_tb;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    reg [2:0] A;
    reg [1:0] B;
    reg [1:0] op;
    wire [4:0] Result;
    wire Zero;
    wire Neg;

    main test (.A(A), .B(B), .op(op), .Result(Result), .Zero(Zero), .Neg(Neg));
    integer i, j, k;
    initial begin
      $dumpfile("main.vcd");
      $dumpvars;

      for(i = 0; i < 8; i = i+1) begin
         for(j = 0; j < 4; j = j+1) begin
			for(k = 0; k < 4; k = k+1) begin
            	A = i;
            	B = j;
				op = k;
            	#10;
			end
         end
      end
      $finish;
    end

endmodule
