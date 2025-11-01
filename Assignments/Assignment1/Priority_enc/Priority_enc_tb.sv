module priority_enc_tb();
    logic clk;
    logic rst;
    logic [3:0] D;
    logic [1:0] Y;
    logic valid;

    integer error_count,correct_count;
    logic [1:0] Y_exepected;
    logic valid_exepected;
    priority_enc dut(.clk(clk),.rst(rst),.D(D),.Y(Y),.valid(valid));

    always @(posedge clk) begin
         if(rst)
            Y_exepected <= 2'b0;
            valid_exepected <= 0;
        else begin
            casex (D)
            	4'b1000: Y_exepected <= 0;
            	4'bX100: Y_exepected <= 1;
            	4'bXX10: Y_exepected <= 2;
            	4'bXXX1: Y_exepected <= 3;
            	default: Y_exepected <= 0;
            endcase
  	        if (D==4'b0000)
                valid_exepected <= 0;
            else 
                valid_exepected <= 1;
        end

    end

    task check_result();
        @ (negedge clk);
        if ((Y_exepected===Y )&&(valid_exepected==valid))begin
            correct_count++;
        end
        else begin
            error_count++;
        end
    endtask
    task assert_reset();
        rst=1;
        check_result();
        rst=0;
    endtask

    initial begin
        clk=1'b0;
        forever #5 clk=~clk;
    end
    initial begin
        correct_count = 0;
        error_count = 0;
        D = 0;
        // Assert_reset
        assert_reset();

        //Exhaustive_verification
        for (int i=0; i<17; i++) begin
            D = i;
            check_result();
        end
        assert_reset();
        $display("correct_count = %0d,error_count =%0d",correct_count,error_count);
        $stop;
    end

endmodule