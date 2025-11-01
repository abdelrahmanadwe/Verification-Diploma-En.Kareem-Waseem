module counter_top();

    bit clk;
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    counter_if counterif(clk);

    counter_tb test(counterif);
    counter  dut(counterif);

    bind counter counter_sva counter_sva_bind(counterif);

endmodule 