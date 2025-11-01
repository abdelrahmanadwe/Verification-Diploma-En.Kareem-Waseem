package shift_reg_agent_pkg;

    import shared_pkg::*;
    import uvm_pkg::*;
    import shift_reg_config_pkg::*;
    import shift_reg_seq_item_pkg::*;
    import shift_reg_driver_pkg::*;
    import shift_reg_monitor_pkg::*;
    import shift_reg_sequencer_pkg::*;

    `include "uvm_macros.svh"

    class shift_reg_agent extends uvm_agent;
        `uvm_component_utils(shift_reg_agent)

        shift_reg_driver driver;
        shift_reg_monitor monitor;
        shift_reg_sequencer sequencer;
        shift_reg_config_obj reg_agent_cfg_obj;
        uvm_analysis_port #(shift_reg_seq_item) shift_reg_agn_ap;

        function new(string name, uvm_component parent);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if(!(uvm_config_db #(shift_reg_config_obj)::get(this,"","REG_GONFIG",reg_agent_cfg_obj)))begin
                `uvm_fatal("build_phase","shift reg agent - Unable to get the configuration object")
            end
            if((reg_agent_cfg_obj.is_active == UVM_ACTIVE))begin
                driver    = shift_reg_driver::type_id::create("driver", this);
                sequencer = shift_reg_sequencer::type_id::create("sequencer", this);
            end
           
            monitor   = shift_reg_monitor::type_id::create("monitor", this);
            shift_reg_agn_ap = new("shift_reg_agn_ap", this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if((reg_agent_cfg_obj.is_active == UVM_ACTIVE))begin
                driver.shift_reg_driver_vif = reg_agent_cfg_obj.shift_reg_cfg_vif;
                driver.seq_item_port.connect(sequencer.seq_item_export);
            end
            
            monitor.shift_reg_mon_vif   = reg_agent_cfg_obj.shift_reg_cfg_vif;
            monitor.shift_reg_mon_aport.connect(shift_reg_agn_ap);
        endfunction

    endclass
endpackage