package shift_reg_main_seq_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import shared_pkg::*;
    import shift_reg_seq_item_pkg::*;

    class shift_reg_main_seq extends uvm_sequence #(shift_reg_seq_item);
        `uvm_object_utils(shift_reg_main_seq)
        shift_reg_seq_item main_seq_item;

        function new(string name = "shift_reg_main_seq");
            super.new(name);    
        endfunction

        task body();
            repeat(2000)begin
                main_seq_item = shift_reg_seq_item::type_id::create("main_seq_item");
                start_item(main_seq_item);
                assert(main_seq_item.randomize());
                finish_item(main_seq_item);
            end
        endtask
    endclass
endpackage