package ALSU_package;
    typedef enum {OR, XOR, ADD, MULT, SHIFT, ROTATE, INVALID_6, INVALID_7}opcode_e;
    typedef enum {MAXPOS = 3, ZERO = 0, MAXNEG = -4}corner_t;
    parameter INPUT_PRIORITY = "A";
    parameter FULL_ADDER = "ON";

    class ALSU_class;
        rand logic cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in;
        rand opcode_e opcode;
        rand logic signed [2:0] A, B;
        rand corner_t A_corner;
        rand corner_t B_corner;
        rand logic [2:0] A_not_corner;
        rand logic [2:0] B_not_corner;
        bit [2:0] walking_ones[] = {3'b100, 3'b010, 3'b001};
        rand bit [2:0] walking_ones_t, walking_ones_f;
        constraint rst_constraint{
            //constraint_1
            rst dist {0 :/ 95, 1 :/ 5};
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
                } // constarint_6, constraint_9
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
                    A dist {A_corner :/90, A_not_corner :/10};
                    B dist {B_corner :/90, B_not_corner :/10};
                }
            }
        }
        constraint opcode_constraint{
            // constraint_10
            if(red_op_B | red_op_A){
                opcode dist {[OR:XOR] :/70, [ADD:ROTATE] :/ 25, [INVALID_6:INVALID_7] :/5};
            } 
            // constraint_12
            else {
                opcode dist {[OR:ROTATE] :/ 90, [INVALID_6:INVALID_7] :/10};
            }
        }
        constraint bypass_constriant{
            //constraint_11
            bypass_A dist {0 :/ 90, 1 :/10};
            bypass_B dist {0 :/ 90, 1 :/10};
        }

    endclass
endpackage