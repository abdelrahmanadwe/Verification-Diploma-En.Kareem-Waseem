package alsu_agent_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import alsu_driver_pkg::*;
    import alsu_monitor_pkg::*;
    import alsu_sequencer_pkg::*;
    import alsu_seq_item_pkg::*;
    import alsu_config_obj_pkg::*;

    class alsu_agent extends uvm_agent;
        `uvm_component_utils(alsu_agent)

        alsu_driver driver;
        alsu_monitor monitor;
        alsu_sequencer sequencer;
        alsu_config_obj alsu_agent_config_obj;
        uvm_analysis_port #(alsu_seq_item) alsu_agent_aport;
        
        function new(string name, uvm_component parent);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            if(!(uvm_config_db #(alsu_config_obj)::get(this,"","ALSU_CONFIG",alsu_agent_config_obj)))begin
                `uvm_fatal("build_phase","alsu agent - Unable to get the configuration object")
            end 
            if((alsu_agent_config_obj.is_active == UVM_ACTIVE))begin
                driver = alsu_driver::type_id::create("driver", this);
                sequencer = alsu_sequencer::type_id::create("sequencer", this);
            end
            
            monitor = alsu_monitor::type_id::create("monitor", this);
            alsu_agent_aport = new("alsu_agent_aport", this);

        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            if((alsu_agent_config_obj.is_active == UVM_ACTIVE))begin
                driver.alsu_driver_vif = alsu_agent_config_obj.alsu_vif;
                driver.seq_item_port.connect(sequencer.seq_item_export);
            end
            
            monitor.alsu_monitor_vif = alsu_agent_config_obj.alsu_vif;
            monitor.alsu_monitor_aport.connect(alsu_agent_aport);
        endfunction

    endclass
endpackage