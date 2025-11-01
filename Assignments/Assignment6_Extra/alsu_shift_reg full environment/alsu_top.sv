import uvm_pkg::*;
`include "uvm_macros.svh"

import alsu_test_pkg::*;
module alsu_top();
    bit clk;
    initial begin
        clk = 0;
        forever begin
            #1 clk = ~clk;
        end
    end

    alsu_if alsuif(clk);
    shift_reg_if shift_regif();
    alsu dut(alsuif);

    assign shift_regif.serial_in = dut.serial_in_reg;
    assign shift_regif.direction = dut.direction_reg;
    assign shift_regif.mode      = dut.opcode_reg[0];
    assign shift_regif.datain    = alsuif.out;
    assign shift_regif.dataout   = dut.out_shift_reg;

    ALSU_golden_model GM(alsuif);
            
    bind alsu alsu_sva sva(alsuif);
             

    initial begin
        uvm_config_db #(virtual alsu_if)::set(null,"uvm_test_top","ALSU_IF",alsuif);
        uvm_config_db #(virtual shift_reg_if)::set(null,"uvm_test_top","REG_IF",shift_regif);
        run_test("alsu_test");
    end

endmodule 