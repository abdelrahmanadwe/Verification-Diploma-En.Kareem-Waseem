import uvm_pkg::*;
`include "uvm_macros.svh"

import alsu_test_pkg::*;
module alsu_top();
    bit clk;
    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end

    alsu_if alsuif(clk);
    alsu dut(alsuif);

    ALSU_golden_model GM(alsuif);
            
    bind alsu alsu_sva sva(alsuif);
             

    initial begin
        uvm_config_db #(virtual alsu_if)::set(null,"uvm_test_top","ALSU_IF",alsuif);
        run_test("alsu_test");
    end

endmodule 