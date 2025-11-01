module adder_tb ();

   logic clk,reset;
   logic signed [3:0] A;	// Input data A in 2's complement
   logic signed [3:0] B;	// Input data B in 2's complement
   logic signed [4:0] C; // Adder output in 2's complement

   integer error_count,correct_count;
   parameter MAXPOS = 7, MAXNEG = -8;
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

   initial begin
      A = 4'b0000;
      B = 4'b0000;
      error_count = 0;
      correct_count = 0;

      //Assert_reset
      assert_reset();
      //ADDER_1
      A = MAXPOS;
      B = MAXPOS;
      check_result(14);
      //ADDER_2
      A = MAXPOS;
      B = MAXNEG;
      check_result(-1);
      //ADDER_3
      A = MAXPOS;
      B = 0;
      check_result(MAXPOS);
      //ADDER_4
      A = MAXNEG;
      B = MAXPOS;
      check_result(-1);
      //ADDER_5
      A = MAXNEG;
      B = MAXNEG;
      check_result(-16);
      //ADDER_6
      A = MAXNEG;
      B = 0;
      check_result(-8);
      //ADDER_7
      A = 0;
      B = MAXPOS;
      check_result(7);
      //ADDER_8
      A = 0;
      B = MAXNEG;
      check_result(-8);
      //ADDER_9
      A = 0;
      B = 0;
      check_result(0);
      //Assert_reset2
      assert_reset();
	  $stop;
   end


   task assert_reset();

      reset = 1;
      check_result(0);
      reset = 0;
      
   endtask 

   task check_result(input logic signed [4:0] exepected_result );

      @(negedge clk);
      if (exepected_result == C) begin
         correct_count++;
      end
      else begin
         error_count++;
      end

   endtask
endmodule
