import FSM_package::*;

module FSM_010_tb;
    logic clk, rst, x;
	logic y;
	logic  [9:0] users_count;

    logic Expected_output;
    logic [9:0] Expected_users_count ;
    
    int error_count,correct_count;

    fsm_transaction fsm_object = new;

    FSM_010 DUT(clk, rst, x, y, users_count);
    FSM_010_golden_model GM(clk, rst, x, Expected_output, Expected_users_count);
    
    initial begin
        clk = 0;
        forever begin
           #5 clk = ~clk;
           fsm_object.clk = clk;
        end
    end

    initial begin
        x = 0;
        assert_reset();
        repeat(10000)begin
            assert(fsm_object.randomize());
            rst = fsm_object.rst;
            x = fsm_object.x;
            check_result();
        end

        $display("correct_count = %0d,error_count =%0d",correct_count,error_count);
        $stop;
    end

    task check_result();
        @(negedge clk);
        if ((Expected_output == y) && (Expected_users_count == Expected_users_count)) begin
           correct_count++;
        end
        else begin
           error_count++;
           $display("there is an error @time %0t @trail %0d", $time, (error_count + correct_count));
        end
    endtask
    task assert_reset();
        rst = 1;
        check_result();
        rst = 0;
    endtask

endmodule 