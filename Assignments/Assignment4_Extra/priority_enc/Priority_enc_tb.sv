module priority_enc_tb();
    logic clk;
    logic rst;
    logic [3:0] D;
    logic [1:0] Y;
    logic valid;

    int error_count,correct_count;
    priority_enc dut(.clk(clk),.rst(rst),.D(D),.Y(Y),.valid(valid));

    ////////////// assertions /////////////
    property valid_0_p;
        @(posedge clk) disable iff(rst)(D == 0) |=> !valid;
    endproperty
    property valid_1_p;
        @(posedge clk) disable iff(rst) D > 0 |=> valid;
    endproperty

    property Y_0_p;
        @(posedge clk) disable iff(rst) D == 4'b1000 |=> (Y == 0);
    endproperty
    property Y_1_p;
        @(posedge clk) disable iff(rst) (D[2]) && (D[1:0] == 2'b00) |=> (Y == 1);
    endproperty

    property Y_2_p;
        @(posedge clk) disable iff(rst) (D[1] && (!D[0])) |=> (Y == 2);
    endproperty
    property Y_3_p;
        @(posedge clk) disable iff(rst) D[0] |=> (Y == 3);
    endproperty


    property reset_p;
        @(posedge clk) rst |=> !(valid && Y);
    endproperty
    a_valid_0 : assert property (valid_0_p)correct_count++; else error_count++;
    c_valid_0 : cover  property (valid_0_p);

    a_valid_1 : assert property (valid_1_p)correct_count++; else error_count++;
    c_valid_1 : cover  property (valid_1_p);

    a_Y_0 : assert property (Y_0_p)correct_count++; else error_count++;
    c_Y_0 : cover  property (Y_0_p);

    a_Y_1 : assert property (Y_1_p)correct_count++; else error_count++;
    c_Y_1 : cover  property (Y_1_p);

    a_Y_2 : assert property (Y_2_p)correct_count++; else error_count++;
    c_Y_2 : cover  property (Y_2_p);

    a_Y_3 : assert property (Y_3_p)correct_count++; else error_count++;
    c_Y_3 : cover  property (Y_3_p);

    a_reset : assert property (reset_p)correct_count++; else error_count++;
    c_reset : cover property (reset_p);

    task assert_reset();
        rst=1;
        @(negedge clk);
        rst=0;
    endtask

    initial begin
        clk=1'b0;
        forever #5 clk=~clk;
    end
    initial begin
        D = 0;
        // Assert_reset
        assert_reset();

        //Exhaustive_verification
        for (int i=0; i<17; i++) begin
            D = i;
            @(negedge clk);
        end
        assert_reset();
        @(negedge clk);
        $display("error_count =%0d, correct_count = %0d", error_count, correct_count);
        $stop;
    end

endmodule