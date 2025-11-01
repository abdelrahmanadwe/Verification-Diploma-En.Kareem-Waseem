package alsu_sequence_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import alsu_seq_item_pkg::*;

    class alsu_reset_seq extends uvm_sequence #(alsu_seq_item);
        `uvm_object_utils(alsu_reset_seq)
        alsu_seq_item seq_item;

        function new(string name = "alsu_reset_seq");
            super.new(name);
        endfunction 

        task body;
            seq_item = alsu_seq_item::type_id::create("seq_item");
            start_item(seq_item);
            seq_item.rst = 1;
            finish_item (seq_item);
        endtask
    endclass 

    class alsu_main1_seq extends uvm_sequence #(alsu_seq_item);
        `uvm_object_utils(alsu_main1_seq)
        alsu_seq_item seq_item;

        function new(string name = "alsu_main1_seq");
            super.new(name);
        endfunction 
        task body;
            seq_item = alsu_seq_item::type_id::create("seq_item");
            seq_item.array_constraint.constraint_mode(0);
            repeat (2000) begin 
                start_item(seq_item);
                assert (seq_item.randomize());
                finish_item (seq_item);
            end
        endtask
    endclass 


    class alsu_main2_seq extends uvm_sequence #(alsu_seq_item);
        `uvm_object_utils(alsu_main2_seq)
        alsu_seq_item seq_item;

        function new(string name = "alsu_main2_seq");
            super.new(name);
        endfunction 
        task body;
            seq_item = alsu_seq_item::type_id::create("seq_item");
            seq_item.constraint_mode(0);
            seq_item.array_constraint.constraint_mode(1);
            seq_item.rst = 0;
            seq_item.bypass_A = 0;
            seq_item.bypass_B = 0;
            seq_item.red_op_A = 0;
            seq_item.red_op_B = 0;
            repeat (2000) begin 
                assert (seq_item.randomize());
                foreach(seq_item.op_array[i])begin
                    start_item(seq_item);
                    seq_item.opcode = seq_item.op_array[i];
                    finish_item (seq_item);
                end  
 
            end
           
        endtask
    endclass

endpackage