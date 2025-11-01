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
import shift_reg_driver_pkg::*;
import uvm_pkg::*;
`include "uvm_macros.svh"


class shift_reg_test extends uvm_test;
  // Example 1
  // Do the essentials (factory register & Constructor)
  `uvm_component_utils(shift_reg_test)

  function new(string name = "shift_reg_test", uvm_component parent = null);
    super.new(name,parent);
  endfunction
  // Build the enviornment in the build phase
  shift_reg_env env;
  shift_reg_config shift_reg_cfg;
  // Run in the test in the run phase, raise objection, add #100 delay then display a message using `uvm_info, then drop the objection
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = shift_reg_env::type_id::create("env",this);
    shift_reg_cfg = shift_reg_config::type_id::create("shift_reg_cfg");
    if(!(uvm_config_db #(virtual shift_reg_if)::get(this,"","SHIFT_REG_IF",shift_reg_cfg.shift_reg_vif)))
      `uvm_fatal("build_phase_test","Test - Unable to get the virtual interface")

    uvm_config_db #(shift_reg_config)::set(this,"*","SHIFT_REG_GONFIG",shift_reg_cfg);

  endfunction 
  // Example 2
  // Build the config object in the build phase
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    phase.raise_objection(this);

  #100 `uvm_info("run_phase","welcome to the UVM Env.",UVM_MEDIUM);

    phase.drop_objection(this);

  endtask 
  // get the virtual interface and assign it to the virtual interface of the config object
  // set the config obj in the config db
endclass: shift_reg_test
endpackage