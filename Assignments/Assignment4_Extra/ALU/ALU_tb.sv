import ALU_package::*;

module ALU_4_bit_tb();

    logic clk_tb,reset_tb;
    Opcode_e Opcode_tb;	
    logic signed [3:0] A_tb, B_tb;	
    logic signed [4:0] C_tb;

    int error_count,correct_count;
    ALU_class ALU_object = new;

    initial begin
        clk_tb = 0;
        forever #5 clk_tb = ~clk_tb;
    end

    ALU_4_bit dut(.clk(clk_tb),.reset(reset_tb),.Opcode(Opcode_tb),.A(A_tb),.B(B_tb),.C(C_tb));

    ////////////// assertions /////////////
    property out_add_p;
        @(posedge clk_tb)  disable iff(reset_tb) (Opcode_tb == Add) |=> C_tb == ($past(A_tb) + $past(B_tb));
    endproperty

    property out_sub_p;
        @(posedge clk_tb)  disable iff(reset_tb) (Opcode_tb == Sub) |=> C_tb == ($past(A_tb) - $past(B_tb));
    endproperty

    property out_not_A_p;
        @(posedge clk_tb)  disable iff(reset_tb) (Opcode_tb == Not_A) |=> C_tb == ~($past(A_tb));
    endproperty


    property out_ReductionOR_B_p;
        @(posedge clk_tb)  disable iff(reset_tb) (Opcode_tb == ReductionOR_B) |=> C_tb == |($past(B_tb));
    endproperty

    a_out_add : assert property (out_add_p)correct_count++; else error_count++;
    c_out_add : cover  property (out_add_p);

    a_out_sub : assert property (out_sub_p)correct_count++; else error_count++;
    c_out_sub : cover  property (out_sub_p);

    a_out_not_A : assert property (out_not_A_p)correct_count++; else error_count++;
    c_out_not_A : cover  property (out_not_A_p);

    a_out_ReductionOR_B : assert property (out_ReductionOR_B_p)correct_count++; else error_count++;
    c_out_ReductionOR_B : cover  property (out_ReductionOR_B_p);

    always_comb begin
        if(reset_tb)begin
            a_reset : assert final(C_tb == 0);
        end    
    end

    initial begin

        repeat(1000) begin
            a_randomize : assert(ALU_object.randomize());
            reset_tb = ALU_object.reset;
            A_tb = ALU_object.A;
            B_tb = ALU_object.B;
            Opcode_tb = ALU_object.Opcode;
            @(negedge clk_tb);
        end
       
        $display("correct_count = %0d,error_count =%0d",correct_count,error_count);
        $stop;
   end

    task assert_reset();
        reset_tb = 1;
        @(negedge clk_tb);
        reset_tb = 0; 
    endtask 
endmodule