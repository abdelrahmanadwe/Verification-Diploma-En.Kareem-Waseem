module ALU_4_bit_tb();

    logic clk_tb,reset_tb;
    logic        [1:0] Opcode_tb;	
    logic signed [3:0] A_tb, B_tb;	
    logic signed [4:0] C_tb,Expected_output; 

    integer error_count,correct_count;
    localparam MAXPOS = 7, MAXNEG = -8;
    localparam 		    Add	           = 2'b00; // A + B
    localparam 		    Sub	           = 2'b01; // A - B
    localparam 		    Not_A	         = 2'b10; // ~A
    localparam 		    ReductionOR_B  = 2'b11; // |B

    initial begin
        clk_tb = 0;
        forever #5 clk_tb = ~clk_tb;
    end
    


    ALU_4_bit dut(
        .clk(clk_tb),
        .reset(reset_tb),
        .Opcode(Opcode_tb),	
        .A(A_tb),	
        .B(B_tb),	

        .C(C_tb) 
	);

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
        A_tb = 4'b0000;
        B_tb = 4'b0000;
        Opcode_tb = 2'b00;
        reset_tb = 0;
        error_count = 0;
        correct_count = 0;  

        // check reset
        assert_reset();

        // boundary cases for addition
        Opcode_tb = Add;
        //ADDER_1
        A_tb = MAXPOS;
        B_tb = MAXPOS;
        check_result();

        //ADDER_2
        A_tb = MAXPOS;
        B_tb = MAXNEG;
        check_result();
        //ADDER_3
        A_tb = MAXPOS;
        B_tb = 0;
        check_result();
        //ADDER_4
        A_tb = MAXNEG;
        B_tb = MAXPOS;
        check_result();
        //ADDER_5
        A_tb = MAXNEG;
        B_tb = MAXNEG;
        check_result();
        //ADDER_6
        A_tb = MAXNEG;
        B_tb = 0;
        check_result();
        //ADDER_7
        A_tb = 0;
        B_tb = MAXPOS;
        check_result();
        //ADDER_8
        A_tb = 0;
        B_tb = MAXNEG;
        check_result();
        //ADDER_9
        A_tb = 0;
        B_tb = 0;
        check_result();

        // boundary cases for subtraction
        Opcode_tb = Sub;

        //SUB_1
        A_tb = MAXPOS;
        B_tb = MAXPOS;
        check_result();
        //SUB_2
        A_tb = MAXPOS;
        B_tb = MAXNEG;
        check_result();
        //SUB_3
        A_tb = MAXPOS;
        B_tb = 0;
        check_result();
        //SUB_4
        A_tb = MAXNEG;
        B_tb = MAXPOS;
        check_result();
        //SUB_5
        A_tb = MAXNEG;
        B_tb = MAXNEG;
        check_result();
        //SUB_6
        A_tb = MAXNEG;
        B_tb = 0;
        check_result();
        //SUB_7
        A_tb = 0;
        B_tb = MAXPOS;
        check_result();
        //SUB_8
        A_tb = 0;
        B_tb = MAXNEG;
        check_result();
        //SUB_9
        A_tb = 0;
        B_tb = 0;
        check_result();

        // All opcodes
        Opcode_tb = Not_A;
        A_tb = $random;
        B_tb = $random;
        check_result();
        Opcode_tb = ReductionOR_B;
        A_tb = $random;
        B_tb = $random;
        check_result();


        A_tb = $random;
        B_tb = $random;

        Opcode_tb = Add;
        check_result();

        Opcode_tb = Sub;
        check_result();

        Opcode_tb = Not_A;
        check_result();

        Opcode_tb = ReductionOR_B;
        check_result();

        assert_reset();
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
        end
    endtask
endmodule