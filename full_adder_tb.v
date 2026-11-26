`timescale 1 ns/10 ps
module full_adder_tb;

    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    reg A;
   	reg B;
	reg Cin;
	wire S;
    wire Cout;

	full_adder test (.A(A), .B(B), .Cin(Cin), .S(S), .Cout(Cout));
	integer i, j, k;
	initial begin
      $dumpfile("full_adder.vcd");
      $dumpvars;

      for(i = 0; i < 2; i = i+1) begin
         for(j = 0; j < 2; j = j+1) begin
			for(k = 0; k < 2; k = k+1) begin
            	A = i;
            	B = j;
				Cin = k;
            #10;
			end
         end
      end
      $finish;
   end

endmodule
