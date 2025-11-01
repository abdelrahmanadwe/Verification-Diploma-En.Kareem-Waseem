import alu_seq_pkg::*;
module alu_seq_tb;
    Transaction obj = new;

    byte operand1, operand2;
    bit clk, rst;
    opcode_e opcode;
    bit [15:0]signed out;
    bit [15:0]signed Expected_out;
    int correct_count,error_count;
    initial begin
        clk = 0;
        forever begin
             #5 clk = ~clk;
             obj.clk = clk;
        end
    end
    alu_seq DUT(operand1, operand2, clk, rst, opcode, out);
    initial begin
        assert_reset();
        repeat(10000) begin
            assert(obj.randomize());
            operand1 = obj.operand1;
            operand2 = obj.operand2;
            opcode = obj.opcode;
            check_result();
        end
        assert_reset();
        $display("Correct = %0d, Errors = %0d", correct_count, error_count);
        $stop;
    end

    task check_result();
        golden_model();
        @(negedge clk);
        if (out==Expected_out)begin
            correct_count++;
        end
        else begin
            error_count++;
        end
    endtask

    task golden_model();
        @(posedge clk);
        if (rst)
		    Expected_out <= 0;
	    else begin
	    	case (opcode)
	    		ADD: Expected_out <= operand1 + operand2;
	    		SUB: Expected_out <= operand1 - operand2;
	    		MULT:Expected_out <= operand1 * operand2; 
	    		DIV: Expected_out <= operand1 / operand2;
	    		default: Expected_out <= 0;
	    	endcase
	    end
    endtask
    task assert_reset();
        rst = 1;
        check_result();
        rst = 0;
    endtask
endmodule 