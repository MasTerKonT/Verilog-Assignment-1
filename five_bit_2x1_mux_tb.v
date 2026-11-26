`timescale 1ns/10ps
module five_bit_2x1_mux_tb;

   // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
   reg [4:0] In_1;
   reg [4:0] In_0;
   reg Select;
   wire [4:0] Out;

   five_bit_2x1_mux test (.In_1(In_1), .In_0(In_0), .Select(Select), .Out(Out));
   integer i, j, k;
   initial begin
      $dumpfile("five_bit_2x1_mux.vcd");
      $dumpvars;

      for(i = 0; i < 32; i = i+1) begin
         for(j = 0; j < 32; j = j+1) begin
			for(k = 0; k <2; k = k+1) begin
            	In_1 = i;
            	In_0 = j;
				Select = k;
            	#10;
			end
         end
      end
      $finish;
   end

endmodule
