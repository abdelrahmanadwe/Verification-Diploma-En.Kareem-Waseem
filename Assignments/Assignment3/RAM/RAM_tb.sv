module RAM_tb();
    localparam TESTS = 100;

    logic clk,write,read;
    logic [7:0] data_in;
    logic [15:0] address;
    logic [8:0] data_out;

    logic [15:0] address_array[];
    logic [7:0] data_to_write_array[];
    logic [8:0] data_read_expect_assoc [int];
    logic [8:0] data_read_queue[$];
    
    int correct_count,error_count;

    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end
    RAM DUT(.*);

    initial begin
        stimulus_gen();
        golden_model();
        write = 1;
        read = 0;
        for (int i=0; i<TESTS; ++i) begin  
            address = address_array[i];
            data_in = data_to_write_array[i];
            @(negedge clk);
        end
        write = 0;
        read = 1;
        for (int i=0; i<TESTS; ++i) begin
            address = address_array[i];
            check9Bits();
            data_read_queue.push_back(data_out);  
        end

        while(data_read_queue.size()) begin
            $display("data[%0d] = %9b", TESTS - data_read_queue.size(), data_read_queue.pop_front());
        end

        $display("Correct = %0d, Errors = %0d", correct_count, error_count);
        $stop;
    end
    task stimulus_gen();
        address_array = new[TESTS];
        data_to_write_array = new[TESTS];
        for (int i=0; i<TESTS; ++i) begin
            address_array[i] = $random;
            data_to_write_array[i] = $random;
        end

    endtask
    task golden_model();
        for (int i=0; i<TESTS; ++i) begin
            data_read_expect_assoc[address_array[i]] ={^ data_to_write_array[i], data_to_write_array[i]};
        end
    endtask
    task check9Bits();
        @(negedge clk);
        if (data_out==data_read_expect_assoc[address])begin
            correct_count++;
        end
        else begin
            error_count++;
        end
    endtask

endmodule 