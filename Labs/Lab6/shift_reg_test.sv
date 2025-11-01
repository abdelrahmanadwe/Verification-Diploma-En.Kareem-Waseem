////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem
// Course: Digital Verification using SV & UVM
//
// Description: UVM Example
// 
////////////////////////////////////////////////////////////////////////////////
package shift_reg_test_pkg;
import shift_reg_env_pkg::*;
import shift_reg_config_pkg::*;
import shift_reg_main_seq_pkg::*;
import shift_reg_rest_seq_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh"


class shift_reg_test extends uvm_test;
  // Example 1
  // Do the essentials (factory register & Constructor)
  `uvm_component_utils(shift_reg_test)

  shift_reg_env env;
  shift_reg_config shift_reg_cfg;
  shift_reg_rest_seq reset_seq;
  shift_reg_main_seq main_seq;

  function new(string name = "shift_reg_test", uvm_component parent = null);
    super.new(name,parent);
  endfunction

  // Run in the test in the run phase, raise objection, add `uvm_info, then drop the objection
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = shift_reg_env::type_id::create("env",this);
    shift_reg_cfg = shift_reg_config::type_id::create("shift_reg_cfg");
    reset_seq = shift_reg_rest_seq::type_id::create("reset_seq");
    main_seq = shift_reg_main_seq::type_id::create("main_seq");

    if(!(uvm_config_db #(virtual shift_reg_if)::get(this,"","SHIFT_REG_IF",shift_reg_cfg.shift_reg_cfg_vif)))
      `uvm_fatal("build_phase_test","Test - Unable to get the virtual interface")

    uvm_config_db #(shift_reg_config)::set(this,"env.*","SHIFT_REG_GONFIG",shift_reg_cfg);

  endfunction 
  // Example 2
  // Build the config object in the build phase
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    phase.raise_objection(this);

    //reset sequence 
    `uvm_info("run_phase", "Reset asserted", UVM_LOW);
    reset_seq.start(env.agent.sequencer);
    `uvm_info("run_phase", "Reset deasserted", UVM_LOW);

    //main sequence 
    `uvm_info("run_phase", "stimulus generation started", UVM_LOW);
    main_seq.start(env.agent.sequencer);
    `uvm_info("run_phase", "stimulus generation ended", UVM_LOW);

    phase.drop_objection(this);

  endtask 

endclass: shift_reg_test
endpackage