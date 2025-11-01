package testing_pkg;
    parameter MAXPOS = 127;
    parameter MAXNEG = -128;
    
    typedef enum {ADD, SUB, MULT, DIV} opcode_e;
    class Transaction;
        rand opcode_e opcode;
        rand byte operand1;
        rand byte operand2;
        bit clk;

        constraint corner_cases_c{
            if(opcode == ADD || opcode == SUB){
                operand1 dist {MAXNEG :/30, [MAXNEG+1 : -1] :/5, 0 :/30, [1 : MAXPOS-1] :/5, MAXPOS :/30};
                operand2 dist {MAXNEG :/30, [MAXNEG+1 : -1] :/5, 0 :/30, [1 : MAXPOS-1] :/5, MAXPOS :/30};
            }
        }
        covergroup g1 @(posedge clk);
            opcode_cp : coverpoint opcode {
                bins add_or_sub = {[ADD:SUB]};
                bins add_sub = (ADD => SUB);
                illegal_bins not_div = {DIV};
                bins others = default;
            }
            operand1_cp : coverpoint operand1{
                bins conrner_cases[] = {MAXPOS, MAXNEG, 0};
                bins others = default;
            }
            cross_cp : cross opcode_cp, operand1_cp{
                option.cross_auto_bin_max = 0;
                option.weight = 5;
                bins corner_case_neg = binsof(operand1_cp) intersect{MAXNEG} && binsof(opcode_cp.add_or_sub);
                bins corner_case_pos = binsof(operand1_cp) intersect{MAXPOS} && binsof(opcode_cp.add_or_sub);
            }

        endgroup

        function new();
            g1 = new;
        endfunction

    endclass
endpackage