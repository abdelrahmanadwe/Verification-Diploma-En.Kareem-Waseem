import adder_package::*;

module adder_tb ();

   logic clk,reset;
   logic signed [3:0] A;
   logic signed [3:0] B;
   logic signed [4:0] C; 

   logic signed [4:0] exepected_result;
   int error_count,correct_count;
   
   adder_class adder_object = new;

   adder dut(
     .clk(clk),
     .reset(reset),
      .A(A),	
      .B(B),	
      .C(C) 
	);

   initial begin
      clk = 0;
      forever begin
         #5 clk = ~clk;
      end
   end
   always @(posedge clk)begin
      adder_object.Covgrp_A.sample();
      adder_object.Covgrp_B.sample();
   end
   initial begin
      assert_reset();
      for (int i=0; i<1000; ++i) begin
         assert(adder_object.randomize());
         A = adder_object.A;
         B = adder_object.B;
         reset = adder_object.reset;
         check_result();
      end
      $display("Correct_count = %0d, Errors = %0d", correct_count, error_count);
	   $stop;
   end

   task assert_reset();
      reset = 1;
      check_result();
      reset = 0;
   endtask 

   task check_result();
      @(negedge clk);
      if (exepected_result == C) begin
         correct_count++;
      end
      else begin
         error_count++;
      end
   endtask
   //golden_model
   always @(posedge clk or posedge reset) begin
      if (reset)
	     exepected_result <= 5'b0;
      else
	     exepected_result <= A + B;
   end

endmodule
