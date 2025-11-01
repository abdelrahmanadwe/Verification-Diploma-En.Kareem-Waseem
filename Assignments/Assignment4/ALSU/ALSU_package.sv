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

        covergroup cvr_gp;
            A_cp : coverpoint A {
                bins A_data_0 = {ZERO};
                bins A_data_max = {MAXPOS};
                bins A_data_min = {MAXNEG};
                bins A_data_default = default;
                bins A_data_walkingones[] = {1, 2, -4} iff (red_op_A);
            }
            B_cp : coverpoint B {
                bins B_data_0 = {ZERO};
                bins B_data_max = {MAXPOS};
                bins B_data_min = {MAXNEG};
                bins B_data_default = default;
                bins B_data_walkingones[] = {1, 2, -4} iff (red_op_B && !red_op_A);
            }
            ALU_cp : coverpoint opcode {
                bins Bins_shift[] = {SHIFT, ROTATE};
                bins Bins_arith[] = {ADD, MULT};
                bins Bins_bitwise[] = {OR, XOR};
                illegal_bins Bins_invalid = {INVALID_6, INVALID_7};
                bins Bins_trans = (OR => XOR => ADD => MULT => SHIFT => ROTATE);
            }
            cin_cp: coverpoint cin{
                bins cin_data_0 = {0};
                bins cin_data_1 = {1};
                option.weight = 0;
                
            }
            direction_cp : coverpoint direction{
                bins direction_data_0 = {0};
                bins direction_data_1 = {1};
                option.weight = 0;
                
            }
            serial_in_cp : coverpoint serial_in{
                bins serial_in_data_0 = {0};
                bins serial_in_data_1 = {1};
                option.weight = 0;
                
            }
            red_op_A_cp : coverpoint red_op_A{
                bins red_op_A_data_0 = {0};
                bins red_op_A_data_1 = {1};
                option.weight = 0;
            }
            red_op_B_cp : coverpoint red_op_B{
                bins red_op_B_data_0 = {0};
                bins red_op_B_data_1 = {1};
                option.weight = 0;
            }
            cross_corner_AB_cp : cross A_cp, B_cp, ALU_cp{
                option.cross_auto_bin_max = 0;
                bins  A_data_0_B_data_0_add= binsof(ALU_cp)  intersect{ADD} && binsof(A_cp.A_data_0) && binsof(B_cp.B_data_0);
                bins  A_data_0_B_data_0_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_0) && binsof(B_cp.B_data_0);

                bins  A_data_0_B_data_max_add= binsof(ALU_cp.Bins_arith[ADD])   intersect{ADD} && binsof(A_cp.A_data_0) && binsof(B_cp.B_data_max);
                bins  A_data_0_B_data_max_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_0) && binsof(B_cp.B_data_max);

                bins  A_data_0_B_data_min_add= binsof(ALU_cp)   intersect{ADD} && binsof(A_cp.A_data_0) && binsof(B_cp.B_data_min);
                bins  A_data_0_B_data_min_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_0) && binsof(B_cp.B_data_min);

                bins  A_data_max_B_data_0_add= binsof(ALU_cp)   intersect{ADD} && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_0);
                bins  A_data_max_B_data_0_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_max) && binsof(B_cp.B_data_0);

                bins  A_data_max_B_data_max_add= binsof(ALU_cp)   intersect{ADD} && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_max);
                bins  A_data_max_B_data_max_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_max) && binsof(B_cp.B_data_max);

                bins  A_data_max_B_data_min_add= binsof(ALU_cp)   intersect{ADD} && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_min);
                bins  A_data_max_B_data_min_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_max) && binsof(B_cp.B_data_min);

                bins  A_data_min_B_data_0_add= binsof(ALU_cp)   intersect{ADD} && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_0);
                bins  A_data_min_B_data_0_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_min) && binsof(B_cp.B_data_0);

                bins  A_data_min_B_data_max_add= binsof(ALU_cp)   intersect{ADD} && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_max);
                bins  A_data_min_B_data_max_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_min) && binsof(B_cp.B_data_max);

                bins  A_data_min_B_data_min_add= binsof(ALU_cp)   intersect{ADD} && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_min);
                bins  A_data_min_B_data_min_mult= binsof(ALU_cp) intersect{MULT}&& binsof(A_cp.A_data_min) && binsof(B_cp.B_data_min);
            }
            cross_cin_cp : cross ALU_cp,cin_cp{
                option.cross_auto_bin_max = 0;
                bins cin_data_0_add = binsof(ALU_cp)  intersect{ADD} && binsof(cin_cp.cin_data_0);
                bins cin_data_1_add = binsof(ALU_cp)  intersect{ADD} && binsof(cin_cp.cin_data_1);
            }
            cross_direction_cp : cross ALU_cp,direction_cp{
                option.cross_auto_bin_max = 0;
                bins direction_data_0_shift = binsof(ALU_cp)  intersect{SHIFT} && binsof(direction_cp.direction_data_0);
                bins direction_data_1_shift = binsof(ALU_cp)  intersect{SHIFT} && binsof(direction_cp.direction_data_1);

                bins direction_data_0_rotate = binsof(ALU_cp)  intersect{ROTATE} && binsof(direction_cp.direction_data_0);
                bins direction_data_1_rotate = binsof(ALU_cp)  intersect{ROTATE} && binsof(direction_cp.direction_data_1);
            }
            cross_serial_in_cp : cross ALU_cp,serial_in_cp{
                option.cross_auto_bin_max = 0;
                bins serial_in_data_0_shift = binsof(ALU_cp)  intersect{SHIFT} && binsof(serial_in_cp.serial_in_data_0);
                bins serial_in_data_1_shift = binsof(ALU_cp)  intersect{SHIFT} && binsof(serial_in_cp.serial_in_data_1);
            }
            cross_walkingones_A_cp : cross ALU_cp,red_op_A_cp,A_cp,B_cp{
                option.cross_auto_bin_max = 0;
                bins red_op_A_B_data_0_A_001_or = binsof(ALU_cp)  intersect{OR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{1} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_010_or = binsof(ALU_cp)  intersect{OR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{2} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_100_or = binsof(ALU_cp)  intersect{OR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{-4} && binsof(B_cp.B_data_0);

                bins red_op_A_B_data_0_A_001_xor = binsof(ALU_cp)  intersect{XOR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{1} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_010_xor = binsof(ALU_cp)  intersect{XOR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{2} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_100_xor = binsof(ALU_cp)  intersect{XOR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{-4} && binsof(B_cp.B_data_0);
            }
            cross_walkingones_B_cp : cross ALU_cp,red_op_B_cp,A_cp,B_cp{
                option.cross_auto_bin_max = 0;
                bins red_op_B_A_data_0_B_001_or = binsof(ALU_cp)  intersect{OR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{1}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_010_or = binsof(ALU_cp)  intersect{OR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{2}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_100_or = binsof(ALU_cp)  intersect{OR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{-4} && binsof(A_cp.A_data_0);

                bins red_op_B_A_data_0_B_001_xor = binsof(ALU_cp)  intersect{XOR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{1}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_010_xor = binsof(ALU_cp)  intersect{XOR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{2}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_100_xor = binsof(ALU_cp)  intersect{XOR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{-4} && binsof(A_cp.A_data_0);
            }
            cross_invalid_case_cp : cross ALU_cp,red_op_A_cp,red_op_B_cp{
                option.cross_auto_bin_max = 0;
                bins invalid_case = (binsof(red_op_B_cp) intersect{1} || binsof(red_op_A_cp) intersect{1}) && binsof(ALU_cp) intersect{ADD, MULT, SHIFT, ROTATE, INVALID_6, INVALID_7};
            }

        endgroup
        function new();
           cvr_gp = new ;   
        endfunction
    endclass
endpackage