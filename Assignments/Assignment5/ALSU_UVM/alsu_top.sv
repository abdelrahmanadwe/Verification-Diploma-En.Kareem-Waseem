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
    alsu DUT(alsuif.A, 
             alsuif.B, 
             alsuif.cin, 
             alsuif.serial_in, 
             alsuif.red_op_A, 
             alsuif.red_op_B, 
             alsuif.opcode, 
             alsuif.bypass_A, 
             alsuif.bypass_B, 
             clk, alsuif.rst, 
             alsuif.direction, 
             alsuif.leds, 
             alsuif.out);

    initial begin
        uvm_config_db #(virtual alsu_if)::set(null,"uvm_test_top","ALSU_IF",alsuif);
        run_test("alsu_test");
    end

endmodule 