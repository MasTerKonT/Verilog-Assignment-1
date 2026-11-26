`timescale 1 ns/10 ps
module five_bit_addsub_tb;

  // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
  reg [4:0] A;
  reg [4:0] B;
  reg M;
  wire [4:0] S;
  wire Cout;

  five_bit_addsub test (.A(A), .B(B), .M(M), .S(S), .Cout(Cout));
   integer i, j, k;
   initial begin
      $dumpfile("five_bit_addsub.vcd");
      $dumpvars;

      for(i = 0; i < 32; i = i+1) begin
         for(j = 0; j < 32; j = j+1) begin
			for(k = 0; k <2; k = k+1) begin
            	A = i;
            	B = j;
				      M = k;
            	#10;
			      end
         end
      end
      $finish;
   end

endmodule
