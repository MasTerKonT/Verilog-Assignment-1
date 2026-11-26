`timescale 1ns/10ps
module one_bit_2x1_mux_tb;

	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	reg In_1;
   	reg In_0;
	reg Select;
	wire Out;

	one_bit_2x1_mux test (.In_1(In_1), .In_0(In_0), .Select(Select), .Out(Out));
	integer i, j, k;
	initial begin
      $dumpfile("one_bit_2x1_mux.vcd");
      $dumpvars;

      for(i = 0; i < 2; i = i+1) begin
         for(j = 0; j < 2; j = j+1) begin
			for(k = 0; k < 2; k = k+1) begin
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
