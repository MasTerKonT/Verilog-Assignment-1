`timescale 1ns/10ps
module five_bit_4x1_mux_tb;

	// Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
	reg [4:0] In_3;
	reg [4:0] In_2;
	reg [4:0] In_1;
	reg [4:0] In_0;
	reg [1:0] Select;
	wire [4:0] Out;

	five_bit_4x1_mux test (.In_3(In_3), .In_2(In_2), .In_1(In_1), .In_0(In_0), .Select(Select), .Out(Out));
    integer m;
    initial begin
    $dumpfile("five_bit_4x1_mux.vcd");
    $dumpvars;
	
	for(m = 0; m < 4; m = m+1) begin
    	In_3 = 5'b00001;
		In_2 = 5'b00010;
     	In_1 = 5'b00100;
		In_0 = 5'b01000;
		Select = m;
        #10;
		end
      
   for(m = 0; m < 4; m = m+1) begin
    	In_3 = 5'b00000;
		In_2 = 5'b01010;
     	In_1 = 5'b10101;
		In_0 = 5'b11111;
		Select = m;
        #10;
		end
	$finish;
   end
   

endmodule
