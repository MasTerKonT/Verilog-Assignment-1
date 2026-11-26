`timescale 1ns/10ps
module left_shifter_tb;

   // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
   reg [2:0] In;
   wire [4:0] Out;

   left_shifter test (.In(In), .Out(Out));
   integer i;
   initial begin
      $dumpfile("left_shifter.vcd");
      $dumpvars;

      for(i = 0; i < 8; i = i+1) begin
         In = i;
         #10;
      end
      $finish;
   end
   

endmodule
