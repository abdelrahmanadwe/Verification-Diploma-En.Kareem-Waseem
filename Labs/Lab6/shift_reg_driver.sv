package shift_reg_driver_pkg;

import shared_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh"
import shift_reg_seq_item_pkg::*;
class shift_reg_driver extends uvm_driver #(shift_reg_seq_item);
    `uvm_component_utils(shift_reg_driver)
    shift_reg_seq_item shift_reg_driver_seq_item;
    virtual shift_reg_if shift_reg_driver_vif;

    function new(string name, uvm_component parent);
        super.new(name,parent);
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        forever begin
            shift_reg_driver_seq_item = shift_reg_seq_item::type_id::create("shift_reg_driver_seq_item");
            seq_item_port.get_next_item(shift_reg_driver_seq_item);
            shift_reg_driver_vif.reset     = shift_reg_driver_seq_item.reset;
            shift_reg_driver_vif.serial_in = shift_reg_driver_seq_item.serial_in; 
            shift_reg_driver_vif.direction = shift_reg_driver_seq_item.direction; 
            shift_reg_driver_vif.mode      = shift_reg_driver_seq_item.mode;
            shift_reg_driver_vif.datain    = shift_reg_driver_seq_item.datain;
            @(negedge shift_reg_driver_vif.clk);
            seq_item_port.item_done();
            `uvm_info("run_phase",shift_reg_driver_seq_item.convert2string_stimulus(), UVM_DEBUG);
        end
    endtask
endclass

endpackage