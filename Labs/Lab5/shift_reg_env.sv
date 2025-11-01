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

class shift_reg_env extends uvm_env;
  // Example 1
  // Do the essentials (factory register & Constructor)
  `uvm_component_utils(shift_reg_env)
  function new(string name,uvm_component parent);
    super.new(name,parent);
  endfunction

  shift_reg_driver driver;
  // Example 2
  // Build the driver in the build phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    driver = shift_reg_driver::type_id::create("driver",this);
  endfunction : build_phase
endclass
endpackage