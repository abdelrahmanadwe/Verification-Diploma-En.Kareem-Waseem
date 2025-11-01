package shift_reg_monitor_pkg;

    import shared_pkg::*;
    import uvm_pkg::*;
    import shift_reg_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class shift_reg_monitor extends uvm_monitor;
        `uvm_component_utils(shift_reg_monitor)

        shift_reg_seq_item rsp_seq_item;
        virtual shift_reg_if shift_reg_mon_vif;
        uvm_analysis_port #(shift_reg_seq_item) shift_reg_mon_aport;

        function new(string name, uvm_component parent);
            super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            shift_reg_mon_aport = new("shift_reg_mon_aport", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                rsp_seq_item = shift_reg_seq_item::type_id::create("rsp_seq_item");
                @(negedge shift_reg_mon_vif.clk);
                rsp_seq_item.reset     = shift_reg_mon_vif.reset;  
                rsp_seq_item.serial_in = shift_reg_mon_vif.serial_in;
                rsp_seq_item.direction = shift_reg_mon_vif.direction;
                rsp_seq_item.mode      = shift_reg_mon_vif.mode;
                rsp_seq_item.datain    = shift_reg_mon_vif.datain;
                rsp_seq_item.dataout   = shift_reg_mon_vif.dataout;
                shift_reg_mon_aport.write(rsp_seq_item);
            end
        endtask

    endclass

endpackage