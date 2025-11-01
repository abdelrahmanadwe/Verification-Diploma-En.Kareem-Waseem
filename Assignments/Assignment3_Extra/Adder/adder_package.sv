package adder_package;
    typedef enum {MAXPOS = 7, ZERO = 0, MAXNEG = -8}corner_t;

    class adder_class;
        rand logic reset;
        rand logic signed [3:0] A;	
        rand logic signed [3:0] B;	

        constraint rst_constraint{
            //constraint_1
            reset dist {0 :/ 98, 1 :/ 2};
        }
        constraint A_B_constraint{
            A dist {MAXNEG :/35, [MAXNEG+1 : -1] :/4, ZERO :/27,[1 : MAXPOS-1] :/4, MAXPOS :/30};
            B dist {MAXNEG :/30, [MAXNEG+1 : -1] :/5, ZERO :/25,[1 : MAXPOS-1] :/5, MAXPOS :/35};
        }
        covergroup Covgrp_A;
            A_cp : coverpoint A iff (!reset){
                bins A_data_0 = {ZERO};
                bins A_data_max = {MAXPOS};
                bins A_data_min = {MAXNEG};
                bins A_data_default = default;
            }
            A_cp_tr : coverpoint A iff(!reset){
                bins A_data_0_max =   (ZERO => MAXPOS);
                bins A_data_max_min = (MAXPOS => MAXNEG);
                bins A_data_min_max = (MAXNEG => MAXPOS);
            }
        endgroup

        covergroup Covgrp_B;
            B_cp : coverpoint B iff (!reset){
                bins B_data_0 = {ZERO};
                bins B_data_max = {MAXPOS};
                bins B_data_min = {MAXNEG};
                bins B_data_default = default;
            }
            B_cp_tr : coverpoint B iff(!reset){
                bins B_data_0_max   =(ZERO => MAXPOS);
                bins B_data_max_min =(MAXPOS => MAXNEG);
                bins B_data_min_max =(MAXNEG => MAXPOS);
            }
        endgroup

        function new();
            Covgrp_A = new;
            Covgrp_B = new;
        endfunction

    endclass

endpackage