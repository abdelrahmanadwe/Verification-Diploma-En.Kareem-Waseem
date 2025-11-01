import ALU_package::*;

module ALU_4_bit_tb();

    logic clk_tb,reset_tb;
    Opcode_e Opcode_tb;	
    logic signed [3:0] A_tb, B_tb;	
    logic signed [4:0] C_tb,Expected_output; 

    int error_count,correct_count;
    ALU_class ALU_object = new;

    initial begin
        clk_tb = 0;
        forever #5 clk_tb = ~clk_tb;
    end

    ALU_4_bit dut(.clk(clk_tb),.reset(reset_tb),.Opcode(Opcode_tb),.A(A_tb),.B(B_tb),.C(C_tb));

     // golden model
   always @(posedge clk_tb or posedge reset_tb) begin
        if (reset_tb)
	        Expected_output <= 5'b0;
        else begin
            case (Opcode_tb)
      	        Add:            Expected_output = A_tb + B_tb;
      	        Sub:            Expected_output = A_tb - B_tb;
      	        Not_A:          Expected_output = ~A_tb;
      	        ReductionOR_B:  Expected_output = |B_tb;
                default:        Expected_output = 5'b0;
            endcase
        end
   end

    initial begin

        repeat(1000) begin
            assert(ALU_object.randomize());
            reset_tb = ALU_object.reset;
            A_tb = ALU_object.A;
            B_tb = ALU_object.B;
            Opcode_tb = ALU_object.Opcode;
            check_result();
        end
       
        $display("correct_count = %0d,error_count =%0d",correct_count,error_count);
        $stop;
   end

    task assert_reset();
        reset_tb = 1;
        check_result();
        reset_tb = 0; 
    endtask 

    task check_result();
        @(negedge clk_tb);
        if (Expected_output == C_tb) begin
           correct_count++;
        end
        else begin
           error_count++;
           $display("there is an error @time %0t @trail %0d", $time, (error_count + correct_count));
        end
    endtask
endmodule