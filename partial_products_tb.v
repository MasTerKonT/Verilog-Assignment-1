`timescale 1ns/10ps
module partial_products_tb;

   // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
   reg [2:0] A;
   reg [1:0] B;
   wire [2:0] p1;
   wire [2:0] p2;

   partial_products test (.A(A), .B(B), .p1(p1), .p2(p2));
   integer i, j;
   initial begin
      $dumpfile("partial_products.vcd");
      $dumpvars;

      for(i = 0; i < 8; i = i+1) begin
         for(j = 0; j < 4; j = j+1) begin
            A = i;
            B = j;
            #10;
         end
      end
      $finish;
   end

endmodule
