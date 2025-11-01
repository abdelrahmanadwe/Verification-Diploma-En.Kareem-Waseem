module DSP_tb();
    logic [17:0] A_tb,B_tb,D_tb;
    logic [47:0] C_tb;
    logic clk,rst_n;
    logic [47:0] p_tb;
    logic [47:0] p_expected;

    int correct_count,error_count;
    
    DSP dut(.A(A_tb),.B(B_tb),.C(C_tb),.D(D_tb),.clk(clk),.rst_n(rst_n),.P(p_tb));
    //golden model
    assign p_expected = rst_n ? ((D_tb + B_tb ) * A_tb) + C_tb : 0;

    task assert_reset();
        rst_n=0;   
        check_result();
        rst_n=1;
    endtask
    task check_result();
        repeat (4) @(negedge clk);
        if(p_tb==p_expected)begin
            correct_count++;
        end
        else begin
            error_count++;
        end
    endtask

    initial begin
        clk=1'b0;
        forever #5 clk=~clk;
    end

    initial begin
        correct_count = 0;
        error_count   = 0;
        A_tb = 0; B_tb = 0; C_tb = 0; D_tb = 0;

        //Assert_reset
        assert_reset();
        //normal operation
        for(int i = 0 ;i<10000 ; i++)begin
            A_tb = $random;   // 18-bit
            B_tb = $random;   // 18-bit
            D_tb = $random;   // 18-bit
            C_tb = $random;   // 48-bit
            check_result();
        end
        assert_reset();
        $display("Correct = %0d, Errors = %0d", correct_count, error_count);
        $stop;
    end
endmodule