package shift_reg_scoreboard_pkg;

    import shared_pkg::*;
    import uvm_pkg::*;
    import shift_reg_config_pkg::*;
    import shift_reg_seq_item_pkg::*;
    `include "uvm_macros.svh"
    
    class shift_reg_scoreboard extends uvm_scoreboard;
        `uvm_component_utils(shift_reg_scoreboard)

        uvm_analysis_export #(shift_reg_seq_item) shift_reg_scb_analysis_export;
        uvm_tlm_analysis_fifo #(shift_reg_seq_item) shift_reg_scb_fifo;
        shift_reg_seq_item shift_reg_seq_item_scb;
        logic [5:0] dataout_ref;

        int error_count,correct_count;

        function new(string name, uvm_component parent);
            super.new(name, parent); 
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            shift_reg_scb_analysis_export = new("shift_reg_scb_analysis_export",this);
            shift_reg_scb_fifo    = new("shift_reg_scb_fifo",this);
            shift_reg_seq_item_scb = shift_reg_seq_item::type_id::create("shift_reg_seq_item_scb");
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            shift_reg_scb_analysis_export.connect(shift_reg_scb_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                shift_reg_scb_fifo.get(shift_reg_seq_item_scb);
                ref_model(shift_reg_seq_item_scb);
                if(shift_reg_seq_item_scb.dataout != dataout_ref)begin
                    `uvm_error("run_phase", $sformatf("comparsion failed, transaction received by the DUT: %s  while the referece out : 0b%6b",shift_reg_seq_item_scb.convert2string(),dataout_ref));
                    error_count++;
                end
                else begin
                    `uvm_info("run_phase",$sformatf("correct out : %s ",shift_reg_seq_item_scb.convert2string()),UVM_HIGH);
                    correct_count++;
                end
            end
        endtask

        function void  ref_model(shift_reg_seq_item seq_item_check);
            if (seq_item_check.reset)begin
                dataout_ref = 0;
            end
            else begin
               case(seq_item_check.mode) 
                    SHIFT: begin
                        case(seq_item_check.direction)
                            RIGHT: begin
                                dataout_ref = {seq_item_check.serial_in, seq_item_check.datain[5:1]};
                            end
                            LEFT: begin
                                dataout_ref = {seq_item_check.datain[4:0], seq_item_check.serial_in};
                            end
                        endcase
                    end
                    ROTATE: begin
                        case(seq_item_check.direction)
                            RIGHT: begin
                                 dataout_ref = {seq_item_check.datain[0], seq_item_check.datain[5:1]};
                            end
                            LEFT: begin
                                dataout_ref = {seq_item_check.datain[4:0], seq_item_check.datain[5]};
                            end
                        endcase
                    end
               endcase
            end

        endfunction 

        function void report_phase(uvm_phase phase);
            super.report_phase(phase);
            `uvm_info("report_phase", $sformatf("Total successful transactions: %0d",correct_count), UVM_MEDIUM);
            `uvm_info("report_phase", $sformatf("Total failed transactions: %0d",error_count), UVM_MEDIUM);
        endfunction
    endclass
endpackage