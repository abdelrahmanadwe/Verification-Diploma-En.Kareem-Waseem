import testing_pkg::*;


module testing_tb;
    Transaction obj = new;

    byte operand1, operand2;
    bit clk, rst;
    opcode_e opcode;
    bit[15:0]signed out;
    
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
        repeat(1000) begin
            @(negedge clk);
            void '(obj.randomize());
        end
        $stop;
    end

    task assert_reset();
        rst = 1;
        repeat (2)@(negedge clk);
        rst = 0;
    endtask

endmodule 