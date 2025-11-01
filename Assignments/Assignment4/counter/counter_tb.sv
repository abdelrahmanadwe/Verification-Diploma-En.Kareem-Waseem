import counter_package::*;

module counter_tb(counter_if.TEST counterif);

    counter_class counter_object = new;

    always_comb begin
        counter_object.clk = counterif.clk;
    end
    initial begin
        assert_reset();
        for (int i=0; i<10000; ++i) begin
            assert(counter_object.randomize());
            counterif.rst_n  = counter_object.rst_n;
            counterif.load_n = counter_object.load_n;
            counterif.up_down = counter_object.up_down;
            counterif.ce = counter_object.ce;
            counterif.data_load = counter_object.data_load;
            @(negedge counterif.clk);
        end
        $stop;
    end
    task assert_reset();
        counterif.rst_n=0;   
        @(negedge counterif.clk);
        counterif.rst_n=1;
    endtask

    always_comb begin
        counter_object.count_out = counterif.count_out;
    end
endmodule