package alsu_driver_pkg;

    import uvm_pkg::*;
    `include"uvm_macros.svh"
    import alsu_seq_item_pkg::*;

    class alsu_driver extends uvm_driver #(alsu_seq_item);
        `uvm_component_utils(alsu_driver)

        virtual alsu_if alsu_driver_vif;
        alsu_seq_item alsu_driver_seq_item;
        
        function new (string name, uvm_component parent);
            super.new(name, parent);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                 @(negedge alsu_driver_vif.clk);
                alsu_driver_seq_item = alsu_seq_item::type_id::create("alsu_driver_seq_item");
                seq_item_port.get_next_item(alsu_driver_seq_item);
                alsu_driver_vif.cin       = alsu_driver_seq_item.cin       ; 
                alsu_driver_vif.rst       = alsu_driver_seq_item.rst       ;
                alsu_driver_vif.red_op_A  = alsu_driver_seq_item.red_op_A  ;
                alsu_driver_vif.red_op_B  = alsu_driver_seq_item.red_op_B  ;
                alsu_driver_vif.bypass_A  = alsu_driver_seq_item.bypass_A  ;
                alsu_driver_vif.bypass_B  = alsu_driver_seq_item.bypass_B  ;
                alsu_driver_vif.direction = alsu_driver_seq_item.direction ;
                alsu_driver_vif.serial_in = alsu_driver_seq_item.serial_in ;
                alsu_driver_vif.opcode    = alsu_driver_seq_item.opcode    ;
                alsu_driver_vif.A         = alsu_driver_seq_item.A         ;
                alsu_driver_vif.B         = alsu_driver_seq_item.B         ;
            
               
                seq_item_port.item_done();
                `uvm_info("run_phase",alsu_driver_seq_item.convert2string_stimulus(), UVM_DEBUG);
            end
            
        endtask
    endclass
endpackage