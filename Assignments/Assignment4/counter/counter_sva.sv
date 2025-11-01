module counter_sva(counter_if.DUT counterif);
    property p_load;
        @(posedge counterif.clk) disable iff(!counterif.rst_n) 
            !counterif.load_n |=> counterif.count_out == $past(counterif.data_load);
    endproperty
    property p_stable;
        @(posedge counterif.clk) disable iff(!counterif.rst_n) 
            (counterif.load_n & !counterif.ce) |=> $stable(counterif.count_out);
    endproperty
    property p_increment;
        @(posedge counterif.clk) disable iff(!counterif.rst_n) 
            (counterif.load_n & counterif.ce & counterif.up_down) |=> counterif.count_out == $past(counterif.count_out) + 1'b1;
    endproperty
    property p_decrement;
        @(posedge counterif.clk) disable iff(!counterif.rst_n) 
            (counterif.load_n & counterif.ce & !counterif.up_down) |=> counterif.count_out == $past(counterif.count_out) - 1'b1;
    endproperty
    property p_max;
        @(posedge counterif.clk)
            counterif.count_out == 4'hf |-> counterif.max_count;
    endproperty
    property p_zero;
        @(posedge counterif.clk)
            counterif.count_out == 4'h0 |-> counterif.zero;
    endproperty
    a_load : assert property (p_load);
    c_load : cover property (p_load);

    a_stable : assert property (p_stable);
    c_stable : cover property (p_stable);

    a_increment : assert property (p_increment);
    c_increment : cover property (p_increment);
    
    a_decrement : assert property (p_decrement);
    c_decrement : cover property (p_decrement);

    a_max : assert property (p_max);
    c_max : cover property (p_max);

    a_zero : assert property (p_zero);
    c_zero : cover property (p_zero);
    always_comb begin
        if(!counterif.rst_n)begin
            a_reset : assert final(counterif.count_out == 0);
        end
    end
endmodule 