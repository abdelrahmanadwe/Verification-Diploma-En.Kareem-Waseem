package alsu_monitor_pkg;

    import shared_pkg::*;
    import uvm_pkg::*;
    import alsu_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class alsu_monitor extends uvm_monitor;
        `uvm_component_utils(alsu_monitor)

        alsu_seq_item alsu_monitor_seq_item;
        virtual alsu_if alsu_monitor_vif;
        uvm_analysis_port #(alsu_seq_item) alsu_monitor_aport;

        function new(string name, uvm_component parent);
            super.new(name,parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            alsu_monitor_aport = new("alsu_monitor_aport", this);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                alsu_monitor_seq_item = alsu_seq_item::type_id::create("alsu_monitor_seq_item");
                @(negedge alsu_monitor_vif.clk);

                alsu_monitor_seq_item.cin         = alsu_monitor_vif.cin               ; 
                alsu_monitor_seq_item.rst         = alsu_monitor_vif.rst               ;
                alsu_monitor_seq_item.red_op_A    = alsu_monitor_vif.red_op_A          ;
                alsu_monitor_seq_item.red_op_B    = alsu_monitor_vif.red_op_B          ;
                alsu_monitor_seq_item.bypass_A    = alsu_monitor_vif.bypass_A          ;
                alsu_monitor_seq_item.bypass_B    = alsu_monitor_vif.bypass_B          ;
                alsu_monitor_seq_item.direction   = alsu_monitor_vif.direction         ;
                alsu_monitor_seq_item.serial_in   = alsu_monitor_vif.serial_in         ;
                alsu_monitor_seq_item.opcode      = opcode_e '(alsu_monitor_vif.opcode);
                alsu_monitor_seq_item.A           = alsu_monitor_vif.A                 ;
                alsu_monitor_seq_item.B           = alsu_monitor_vif.B                 ;
                alsu_monitor_seq_item.out         = alsu_monitor_vif.out               ;
                alsu_monitor_seq_item.leds        = alsu_monitor_vif.leds              ;
                alsu_monitor_seq_item.out_golden  = alsu_monitor_vif.out_golden        ;
                alsu_monitor_seq_item.leds_golden = alsu_monitor_vif.leds_golden       ;

                alsu_monitor_aport.write(alsu_monitor_seq_item);
            end
        endtask

    endclass

endpackage