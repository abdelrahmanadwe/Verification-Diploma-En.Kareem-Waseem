package alsu_test_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import alsu_env_pkg::*;
    import shift_reg_env_pkg::*;
    import alsu_config_obj_pkg::*;
    import shift_reg_config_pkg::*;
    import alsu_sequence_pkg::*;

    class alsu_test extends uvm_test;
        `uvm_component_utils(alsu_test)
        alsu_env env;
        shift_reg_env reg_env;
        alsu_config_obj alsu_test_config_obj;
        shift_reg_config_obj shift_reg_test_config_obj; 
        alsu_reset_seq reset_seq;
        alsu_main1_seq main1_seq;
        alsu_main2_seq main2_seq;
        alsu_shift_seq shift_seq;

        function new(string name, uvm_component parent);
            super.new(name, parent);
        endfunction

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            env = alsu_env::type_id::create("env",this);
            reg_env = shift_reg_env::type_id::create("reg_env",this);
            alsu_test_config_obj = alsu_config_obj::type_id::create("alsu_test_config_obj");
            shift_reg_test_config_obj = shift_reg_config_obj::type_id::create("shift_reg_test_config_obj");

            reset_seq = alsu_reset_seq::type_id::create("reset_seq");
            main1_seq  = alsu_main1_seq::type_id::create("main1_seq");
            main2_seq  = alsu_main2_seq::type_id::create("main2_seq");
            shift_seq = alsu_shift_seq::type_id::create("shift_seq");
            if(!( uvm_config_db #(virtual alsu_if)::get(this,"","ALSU_IF",alsu_test_config_obj.alsu_vif)))begin
                `uvm_fatal("build_phase","alsu Test - Unable to get the virtual interface");
            end
            if(!( uvm_config_db #(virtual shift_reg_if)::get(this,"","REG_IF",shift_reg_test_config_obj.shift_reg_cfg_vif)))begin
                `uvm_fatal("build_phase","shift reg Test - Unable to get the virtual interface");
            end
            alsu_test_config_obj.is_active = UVM_ACTIVE;
            uvm_config_db #(alsu_config_obj)::set(this,"env.*","ALSU_CONFIG",alsu_test_config_obj);

            shift_reg_test_config_obj.is_active = UVM_PASSIVE;
            uvm_config_db #(shift_reg_config_obj)::set(this,"*","REG_GONFIG",shift_reg_test_config_obj);

        endfunction

        task run_phase(uvm_phase phase);
            super.run_phase(phase);
            phase.raise_objection(this);

            //reset sequence 
            `uvm_info("run_phase", "Reset asserted", UVM_LOW);
            reset_seq.start(env.agent.sequencer);
            `uvm_info("run_phase", "Reset deasserted", UVM_LOW);
        
            //main1 sequence 
            `uvm_info("run_phase", "main1 sequence started", UVM_LOW);
            main1_seq.start(env.agent.sequencer);
            `uvm_info("run_phase", "main1 sequence ended", UVM_LOW);
            
            //main2 sequence 
            `uvm_info("run_phase", "main2 sequence started", UVM_LOW);
            main2_seq.start(env.agent.sequencer);
            `uvm_info("run_phase", "main2 sequence ended", UVM_LOW);

            //shift sequence 
            `uvm_info("run_phase", "main2 sequence started", UVM_LOW);
            shift_seq.start(env.agent.sequencer);
            `uvm_info("run_phase", "main2 sequence ended", UVM_LOW);
            phase.drop_objection(this);
        endtask

    endclass
endpackage