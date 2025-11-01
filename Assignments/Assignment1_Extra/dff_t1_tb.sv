module dff_t1_tb() ;
    logic clk_tb, rst_tb, d_tb, en_tb, q_tb;
    int error_count,correct_count;
    logic Expected_output;

    dff #(.USE_EN(1)) dut(clk_tb, rst_tb, d_tb, q_tb, en_tb);

    initial begin
        clk_tb = 0;
        forever begin
            #5 clk_tb = ~clk_tb;
        end
    end

    always @(posedge clk_tb) begin 
        if (rst_tb)
           Expected_output <= 0;
        else
            if (en_tb)
                Expected_output <= d_tb;
    end 

    initial begin
        error_count = 0;
        correct_count = 0;

        for (int i=0; i<9; ++i) begin
            {d_tb,en_tb,rst_tb} = i;
            check_result();
        end
        $display("correct_count = %0d,error_count =%0d",correct_count,error_count);
        $stop;
    end

    task check_result();
        @(negedge clk_tb);
        if (Expected_output === q_tb) begin
           correct_count++;
        end
        else begin
           error_count++;
        end
    endtask


endmodule 