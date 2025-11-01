package shift_reg_rest_seq_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import shared_pkg::*;
    import shift_reg_seq_item_pkg::*;

    class shift_reg_rest_seq extends uvm_sequence #(shift_reg_seq_item);
        `uvm_object_utils(shift_reg_rest_seq)
        shift_reg_seq_item reset_seq_item;
        function new(string name = "shift_reg_rest_seq");
            super.new(name);
        endfunction

        task body();
            reset_seq_item = shift_reg_seq_item::type_id::create("reset_seq_item");
            start_item(reset_seq_item);
            reset_seq_item.reset = 1;
            reset_seq_item.serial_in = 0; 
            reset_seq_item.direction = direction_e '(0); 
            reset_seq_item.mode = SHIFT;
            reset_seq_item.datain=6'b010101;
            finish_item(reset_seq_item);
        endtask
    endclass
endpackage