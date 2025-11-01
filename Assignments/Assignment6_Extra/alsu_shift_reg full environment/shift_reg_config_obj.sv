package shift_reg_config_pkg;
import uvm_pkg::*;
`include "uvm_macros.svh"

class shift_reg_config_obj extends uvm_object;
    `uvm_object_utils(shift_reg_config_obj)
    virtual shift_reg_if shift_reg_cfg_vif;
    uvm_active_passive_enum is_active;
   
    function new(string name = "shift_reg_cfg");
        super.new(name);
    endfunction 
    
endclass //shift_reg_config_obj extends superClass

endpackage