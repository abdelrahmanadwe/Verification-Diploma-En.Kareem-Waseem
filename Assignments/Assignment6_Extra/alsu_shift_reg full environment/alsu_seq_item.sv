package alsu_seq_item_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"
    import shared_pkg::*;

    class alsu_seq_item extends uvm_sequence_item;
        `uvm_object_utils(alsu_seq_item)

        rand logic cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in;
        rand opcode_e opcode;
        rand logic signed [2:0] A, B;

        logic [15:0] leds;
        logic signed [5:0] out;
        logic signed [5:0] out_golden;
        logic [15:0] leds_golden;

        function string convert2string();
            return $sformatf("%s cin =0b%0b,\n rst =0b%0b,\n red_op_A =0b%0b,\n red_op_B =0b%0b,\n bypass_A =0b%0b,\n bypass_B =0b%0b,\n direction =0b%0b,\n serial_in =0b%0b,\n 
                            opcode = %s, \n A = 0d%0d, B = 0d%0d, out = 0d%0d, out = 0h%6h,\n leds = 0b%16b",super.convert2string(),
                            cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in, opcode, A, B, out, out, leds);    
        endfunction
        function string convert2string_stimulus();
            return $sformatf("cin =0b%0b,\n rst =0b%0b,\n red_op_A =0b%0b,\n red_op_B =0b%0b,\n bypass_A =0b%0b,\n bypass_B =0b%0b,\n direction =0b%0b,\n serial_in =0b%0b,\n 
                            opcode = %s, \n A = 0d%0d, B = 0d%0d", cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in, opcode, A, B);    
        endfunction


        rand corner_t A_corner;
        rand corner_t B_corner;
        rand logic [2:0] A_not_corner;
        rand logic [2:0] B_not_corner;
        bit [2:0] walking_ones[] = {3'b001, 3'b010, 3'b100};
        rand bit [2:0] walking_ones_t, walking_ones_f;
        rand opcode_e op_array[6];
        constraint rst_constraint{
            //constraint_1
            rst dist {0 :/ 97, 1 :/ 3};
        }
        constraint A_B_constraint{
            A_not_corner != A_corner;
            B_not_corner != B_corner;
            walking_ones_t inside{walking_ones};
            walking_ones_f != walking_ones_t;
            if (((opcode == OR) || (opcode == XOR))) {
                // constraint_5, constraint_8
                if(red_op_A == 1){
                    A dist {walking_ones_t :/80, walking_ones_f :/20};
                    (B == 0);                   
                } // constraint_6, constraint_9
                else if(red_op_B == 1){
                    B dist {walking_ones_t :/80, walking_ones_f :/20};
                    (A == 0);                   
                }
            }
            else {
                red_op_A dist{ 1 :/10, 0 :/90};
                red_op_B dist{ 1 :/10, 0 :/90};
                // constraint_2 , constraint_3
                if ((opcode == ADD) || (opcode == MULT)) {
                    A dist {A_corner :/95, A_not_corner :/5};
                    B dist {B_corner :/95, B_not_corner :/5};
                }
            }
        }
        constraint opcode_constraint{
            // constraint_10
            opcode dist {[OR:ROTATE] :/ 95, [INVALID_6:INVALID_7] :/5};
        }
        constraint bypass_constriant{
            //constraint_11
            bypass_A dist {0 :/ 98, 1 :/2};
            bypass_B dist {0 :/ 98, 1 :/2};
        }
        constraint array_constraint{
            foreach (op_array[i]) {
                op_array[i] inside {[OR : ROTATE]};
            }
            unique {op_array};
        }


    endclass

endpackage