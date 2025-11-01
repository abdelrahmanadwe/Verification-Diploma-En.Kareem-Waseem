import counter_package::*;

module counter_tb();
    logic clk_tb;
    logic rst_n_tb;
    logic load_n_tb;
    logic up_down_tb;
    logic ce_tb;
    logic [WIDTH-1:0] data_load_tb;
    logic [WIDTH-1:0] count_out_tb;
    logic  max_count_tb;
    logic  zero_tb;
    logic [WIDTH-1:0] Expected_out;
    logic Expected_zero,Expected_max;

    int correct_count,error_count;

    counter_class counter_object = new;

    counter #(.WIDTH(WIDTH)) DUT(clk_tb, rst_n_tb, load_n_tb, up_down_tb, ce_tb, data_load_tb, count_out_tb, max_count_tb, zero_tb);

    // golden model 
    task golden_model();
        @(posedge clk_tb)
        if (!rst_n_tb)
            Expected_out = 0;
        else if (!load_n_tb)
            Expected_out = data_load_tb;
        else if (ce_tb)begin
            if (up_down_tb)
                Expected_out = Expected_out + 1;
            else 
                Expected_out = Expected_out - 1;
        end
        Expected_max  = (Expected_out == {WIDTH{1'b1}})? 1:0;
        Expected_zero = (Expected_out == 0)? 1:0;
    endtask


    initial begin
        clk_tb = 0;
        forever begin
            #5 clk_tb = ~clk_tb;
            counter_object.clk = clk_tb;
        end
    end

    initial begin
        assert_reset();
        for (int i=0; i<10000; ++i) begin
            assert(counter_object.randomize());
            rst_n_tb  = counter_object.rst_n;
            load_n_tb = counter_object.load_n;
            up_down_tb = counter_object.up_down;
            ce_tb = counter_object.ce;
            data_load_tb = counter_object.data_load;
            
            check_result();
        end
        $display("Correct = %0d, Errors = %0d", correct_count, error_count);
        $stop;
    end
    task assert_reset();
        rst_n_tb=0;   
        check_result();
        rst_n_tb=1;
    endtask
    task check_result();
        golden_model();
        @(negedge clk_tb);
        if((count_out_tb==Expected_out) && (Expected_zero == zero_tb) && (Expected_max == max_count_tb))begin
            correct_count++;
        end
        else begin
            error_count++;
        end
    endtask
    always @(*)begin
        counter_object.count_out = count_out_tb;
    end
endmodule