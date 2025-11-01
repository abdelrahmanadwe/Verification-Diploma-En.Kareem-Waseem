package alsu_coverage_pkg;

    import shared_pkg::*;
    import uvm_pkg::*;
    import alsu_seq_item_pkg::*;
    `include "uvm_macros.svh"

    class alsu_coverage extends uvm_component;
        `uvm_component_utils(alsu_coverage)
        
        uvm_analysis_export #(alsu_seq_item) alsu_coverage_aexport;
        uvm_tlm_analysis_fifo #(alsu_seq_item) alsu_coverage_fifo;
        alsu_seq_item alsu_coverage_seq_item;

        covergroup alsu_cvg;
            A_cp : coverpoint alsu_coverage_seq_item.A {
                bins A_data_0 = {ZERO};
                bins A_data_max = {MAXPOS};
                bins A_data_min = {MAXNEG};
                bins A_data_default = default;
                bins A_data_walkingones[] = {1, 2, -4} iff (alsu_coverage_seq_item.red_op_A);
            }
            B_cp : coverpoint alsu_coverage_seq_item.B {
                bins B_data_0 = {ZERO};
                bins B_data_max = {MAXPOS};
                bins B_data_min = {MAXNEG};
                bins B_data_default = default;
                bins B_data_walkingones[] = {1, 2, -4} iff (alsu_coverage_seq_item.red_op_B && !alsu_coverage_seq_item.red_op_A);
            }
            opcode_cp : coverpoint alsu_coverage_seq_item.opcode {
                bins Bins_shift[] = {SHIFT, ROTATE};
                bins Bins_arith[] = {ADD, MULT};
                bins Bins_bitwise[] = {OR, XOR};
                illegal_bins Bins_invalid = {INVALID_6, INVALID_7};
                bins Bins_trans = (OR => XOR => ADD => MULT => SHIFT => ROTATE);
            }
            cin_cp: coverpoint alsu_coverage_seq_item.cin{
                bins cin_data_0 = {0};
                bins cin_data_1 = {1};
            }
            direction_cp : coverpoint alsu_coverage_seq_item.direction{
                bins direction_data_0 = {0};
                bins direction_data_1 = {1}; 
            }
            serial_in_cp : coverpoint alsu_coverage_seq_item.serial_in{
                bins serial_in_data_0 = {0};
                bins serial_in_data_1 = {1};
            }
            red_op_A_cp : coverpoint alsu_coverage_seq_item.red_op_A{
                bins red_op_A_data_0 = {0};
                bins red_op_A_data_1 = {1};
            }
            red_op_B_cp : coverpoint alsu_coverage_seq_item.red_op_B{
                bins red_op_B_data_0 = {0};
                bins red_op_B_data_1 = {1};
            }
            cross_corner_AB_cp : cross A_cp, B_cp, opcode_cp{
                option.cross_auto_bin_max = 0;
                bins  A_data_0_B_data_0_add = binsof(opcode_cp)  intersect{ADD} && binsof(A_cp.A_data_0) && binsof(B_cp.B_data_0);
                bins  A_data_0_B_data_0_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_0) && binsof(B_cp.B_data_0);

                bins  A_data_0_B_data_max_add = binsof(opcode_cp.Bins_arith[ADD])   intersect{ADD} && binsof(A_cp.A_data_0) && binsof(B_cp.B_data_max);
                bins  A_data_0_B_data_max_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_0) && binsof(B_cp.B_data_max);

                bins  A_data_0_B_data_min_add = binsof(opcode_cp)   intersect{ADD} && binsof(A_cp.A_data_0) && binsof(B_cp.B_data_min);
                bins  A_data_0_B_data_min_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_0) && binsof(B_cp.B_data_min);

                bins  A_data_max_B_data_0_add = binsof(opcode_cp)   intersect{ADD} && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_0);
                bins  A_data_max_B_data_0_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_max) && binsof(B_cp.B_data_0);

                bins  A_data_max_B_data_max_add = binsof(opcode_cp)   intersect{ADD} && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_max);
                bins  A_data_max_B_data_max_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_max) && binsof(B_cp.B_data_max);

                bins  A_data_max_B_data_min_add = binsof(opcode_cp)   intersect{ADD} && binsof(A_cp.A_data_max) && binsof(B_cp.B_data_min);
                bins  A_data_max_B_data_min_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_max) && binsof(B_cp.B_data_min);

                bins  A_data_min_B_data_0_add = binsof(opcode_cp)   intersect{ADD} && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_0);
                bins  A_data_min_B_data_0_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_min) && binsof(B_cp.B_data_0);

                bins  A_data_min_B_data_max_add = binsof(opcode_cp)   intersect{ADD} && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_max);
                bins  A_data_min_B_data_max_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_min) && binsof(B_cp.B_data_max);

                bins  A_data_min_B_data_min_add = binsof(opcode_cp)   intersect{ADD} && binsof(A_cp.A_data_min) && binsof(B_cp.B_data_min);
                bins  A_data_min_B_data_min_mult= binsof(opcode_cp) intersect{MULT}&& binsof(A_cp.A_data_min) && binsof(B_cp.B_data_min);
            }
            cross_cin_cp : cross opcode_cp,cin_cp{
                option.cross_auto_bin_max = 0;
                bins cin_data_0_add = binsof(opcode_cp)  intersect{ADD} && binsof(cin_cp.cin_data_0);
                bins cin_data_1_add = binsof(opcode_cp)  intersect{ADD} && binsof(cin_cp.cin_data_1);
            }
            cross_direction_cp : cross opcode_cp,direction_cp{
                option.cross_auto_bin_max = 0;
                bins direction_data_0_shift = binsof(opcode_cp)  intersect{SHIFT} && binsof(direction_cp.direction_data_0);
                bins direction_data_1_shift = binsof(opcode_cp)  intersect{SHIFT} && binsof(direction_cp.direction_data_1);

                bins direction_data_0_rotate = binsof(opcode_cp)  intersect{ROTATE} && binsof(direction_cp.direction_data_0);
                bins direction_data_1_rotate = binsof(opcode_cp)  intersect{ROTATE} && binsof(direction_cp.direction_data_1);
            }
            cross_serial_in_cp : cross opcode_cp,serial_in_cp{
                option.cross_auto_bin_max = 0;
                bins serial_in_data_0_shift = binsof(opcode_cp)  intersect{SHIFT} && binsof(serial_in_cp.serial_in_data_0);
                bins serial_in_data_1_shift = binsof(opcode_cp)  intersect{SHIFT} && binsof(serial_in_cp.serial_in_data_1);
            }
            cross_walkingones_A_cp : cross opcode_cp,red_op_A_cp,A_cp,B_cp{
                option.cross_auto_bin_max = 0;
                bins red_op_A_B_data_0_A_001_or = binsof(opcode_cp)  intersect{OR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{1} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_010_or = binsof(opcode_cp)  intersect{OR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{2} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_100_or = binsof(opcode_cp)  intersect{OR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{-4} && binsof(B_cp.B_data_0);

                bins red_op_A_B_data_0_A_001_xor = binsof(opcode_cp)  intersect{XOR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{1} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_010_xor = binsof(opcode_cp)  intersect{XOR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{2} && binsof(B_cp.B_data_0);
                bins red_op_A_B_data_0_A_100_xor = binsof(opcode_cp)  intersect{XOR} && binsof(red_op_A_cp) intersect{1} && binsof(A_cp) intersect{-4} && binsof(B_cp.B_data_0);
            }
            cross_walkingones_B_cp : cross opcode_cp,red_op_B_cp,A_cp,B_cp{
                option.cross_auto_bin_max = 0;
                bins red_op_B_A_data_0_B_001_or = binsof(opcode_cp)  intersect{OR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{1}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_010_or = binsof(opcode_cp)  intersect{OR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{2}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_100_or = binsof(opcode_cp)  intersect{OR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{-4} && binsof(A_cp.A_data_0);

                bins red_op_B_A_data_0_B_001_xor = binsof(opcode_cp)  intersect{XOR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{1}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_010_xor = binsof(opcode_cp)  intersect{XOR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{2}  && binsof(A_cp.A_data_0);
                bins red_op_B_A_data_0_B_100_xor = binsof(opcode_cp)  intersect{XOR} && binsof(red_op_B_cp) intersect{1} && binsof(B_cp) intersect{-4} && binsof(A_cp.A_data_0);
            }
            cross_invalid_case_cp : cross opcode_cp,red_op_A_cp,red_op_B_cp{
                option.cross_auto_bin_max = 0;
                bins invalid_case = (binsof(red_op_B_cp) intersect{1} || binsof(red_op_A_cp) intersect{1}) && binsof(opcode_cp) intersect{ADD, MULT, SHIFT, ROTATE, INVALID_6, INVALID_7};
            }
        endgroup

        function new(string name, uvm_component parent);
            super.new(name, parent);
            //create the covergroups
            alsu_cvg= new();
        endfunction
        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            alsu_coverage_aexport = new("alsu_coverage_aexport",this);
            alsu_coverage_fifo    = new("alsu_coverage_fifo",this);
        endfunction

        function void connect_phase(uvm_phase phase);
            super.connect_phase(phase);
            alsu_coverage_aexport.connect(alsu_coverage_fifo.analysis_export);
        endfunction

        task run_phase(uvm_phase phase);
            forever begin
                super.run_phase(phase);
                alsu_coverage_fifo.get(alsu_coverage_seq_item);
                if(!(alsu_coverage_seq_item.rst | alsu_coverage_seq_item.bypass_A | alsu_coverage_seq_item.bypass_B))begin
                    alsu_cvg.sample();
                end
                
            end
        endtask

    endclass
endpackage