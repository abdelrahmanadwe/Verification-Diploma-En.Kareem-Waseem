package shift_reg_coverage_pkg;

    import shared_pkg::*;
    import uvm_pkg::*;
    import shift_reg_config_pkg::*;
    import shift_reg_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class shift_reg_coverage extends uvm_component;
        `uvm_component_utils(shift_reg_coverage)
        
        uvm_analysis_export #(shift_reg_seq_item) shift_reg_coverage_analysis_export;
        uvm_tlm_analysis_fifo #(shift_reg_seq_item) shift_reg_coverage_fifo;
        shift_reg_seq_item shift_reg_seq_item_coverage;

        covergroup shift_reg_cvg;
            reset_cp    : coverpoint shift_reg_seq_item_coverage.reset;
            serial_in_cp: coverpoint shift_reg_seq_item_coverage.serial_in;
            direction_cp: coverpoint shift_reg_seq_item_coverage.direction;
            mode_cp     : coverpoint shift_reg_seq_item_coverage.mode;
            datain_cp   : coverpoint shift_reg_seq_item_coverage.datain;
            dataout_cp  : coverpoint shift_reg_seq_item_coverage.dataout;
        endgroup

        function new(string name, uvm_component parent);
            super.new(name, parent);
            //create the covergroups
            shift_reg_cvg = new();
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            shift_reg_coverage_analysis_export = new("shift_reg_coverage_analysis_export",this);
            shift_reg_coverage_fifo    = new("shift_reg_coverage_fifo",this);
            shift_reg_seq_item_coverage = shift_reg_seq_item::type_id::create("shift_reg_seq_item_coverage");
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            shift_reg_coverage_analysis_export.connect(shift_reg_coverage_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            forever begin
                shift_reg_coverage_fifo.get(shift_reg_seq_item_coverage);
                shift_reg_cvg.sample();
            end
        endtask

    endclass
endpackage