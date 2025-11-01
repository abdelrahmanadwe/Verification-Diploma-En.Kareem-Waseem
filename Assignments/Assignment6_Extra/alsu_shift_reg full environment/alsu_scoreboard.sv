package alsu_scoreboard_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import alsu_config_obj_pkg::*;
    import alsu_seq_item_pkg::*;
    import shared_pkg::*;
    
    
    class alsu_scoreboard extends uvm_scoreboard;
        `uvm_component_utils(alsu_scoreboard)

        uvm_analysis_export #(alsu_seq_item) alsu_scoreboard_aexport;
        uvm_tlm_analysis_fifo #(alsu_seq_item) alsu_scoreboard_fifo;
        alsu_seq_item alsu_scoreboard_seq_item;

        int error_count,correct_count;

        function new(string name, uvm_component parent);
            super.new(name, parent); 
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            alsu_scoreboard_aexport = new("alsu_scoreboard_aexport",this);
            alsu_scoreboard_fifo     = new("alsu_scoreboard_fifo",this);
            alsu_scoreboard_seq_item = alsu_seq_item::type_id::create("alsu_scoreboard_seq_item");
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            alsu_scoreboard_aexport.connect(alsu_scoreboard_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                alsu_scoreboard_fifo.get(alsu_scoreboard_seq_item);
                
                if((alsu_scoreboard_seq_item.out != alsu_scoreboard_seq_item.out_golden) || (alsu_scoreboard_seq_item.leds != alsu_scoreboard_seq_item.leds_golden))begin
                    `uvm_error("run_phase", $sformatf("comparsion failed, transaction received by the DUT: %s  while the referece out : 0b%6b",alsu_scoreboard_seq_item.convert2string(),alsu_scoreboard_seq_item.out_golden));
                    error_count++;
                end
                else begin
                    `uvm_info("run_phase",$sformatf("correct out : %s ",alsu_scoreboard_seq_item.convert2string()),UVM_HIGH);
                    correct_count++;
                end
            end
        endtask

        

        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase", $sformatf("Total successful transactions: %0d",correct_count), UVM_MEDIUM);
            `uvm_info("report_phase", $sformatf("Total failed transactions: %0d",error_count), UVM_MEDIUM);
        endfunction
    endclass
endpackage