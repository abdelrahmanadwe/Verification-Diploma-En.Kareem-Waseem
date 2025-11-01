////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem
// Course: Digital Verification using SV & UVM
//
// Description: UVM Example
// 
////////////////////////////////////////////////////////////////////////////////
package shift_reg_env_pkg;
  import uvm_pkg::*;
  `include "uvm_macros.svh"
  import shift_reg_driver_pkg::*;
  import shift_reg_agent_pkg::*;
  import shift_reg_coverage_pkg::*;
  import shift_reg_scoreboard_pkg::*;
  
  class shift_reg_env extends uvm_env;
    `uvm_component_utils(shift_reg_env)

    shift_reg_agent agent;
    shift_reg_coverage coverage;
    shift_reg_scoreboard scoreboard;

    function new(string name,uvm_component parent);
      super.new(name,parent);
    endfunction
  
  
    function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      agent = shift_reg_agent::type_id::create("agent", this);
      coverage = shift_reg_coverage::type_id::create("coverage", this);
      scoreboard = shift_reg_scoreboard::type_id::create("scoreboard", this);
    endfunction : build_phase

    function void connect_phase(uvm_phase phase);
      super.connect_phase(phase);
      agent.shift_reg_agn_ap.connect(scoreboard.shift_reg_scb_analysis_export);
      agent.shift_reg_agn_ap.connect(coverage.shift_reg_coverage_analysis_export);
    endfunction
  endclass
endpackage