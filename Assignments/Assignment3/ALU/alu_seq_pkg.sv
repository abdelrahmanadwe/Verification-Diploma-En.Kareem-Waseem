package alu_seq_pkg;
    //parameter MAXPOS = 127;
    //parameter MAXNEG = -128;
    typedef enum {MAXPOS = 127, ZERO = 0, MAXNEG = -128}corner_t;
    typedef enum {ADD, SUB, MULT, DIV} opcode_e;
    class Transaction;
        rand opcode_e opcode;
        rand byte operand1;
        rand byte operand2;
        bit clk;

        constraint corner_cases_c{
            operand1 dist {MAXNEG :/35, [MAXNEG+1 : -1] :/4, ZERO :/27,[1 : MAXPOS-1] :/4, MAXPOS :/30};
            operand2 dist {MAXNEG :/30, [MAXNEG+1 : -1] :/5, ZERO :/25,[1 : MAXPOS-1] :/5, MAXPOS :/35};
        }
        covergroup g1 @(posedge clk);
            opcode_cp : coverpoint opcode {
                bins add_sub = {ADD, SUB};
                bins mult_div = {MULT, DIV};
                bins add_then_subt_then_mult_then_div = (ADD => SUB => MULT => DIV);
                bins others = default;
            }
            operand1_cp : coverpoint operand1{
                bins max_neg = {MAXNEG};
                bins max_pos = {MAXPOS};
                bins zero = {ZERO};
                bins others = default;
            }
            operand2_cp : coverpoint operand2{
                bins max_neg = {MAXNEG};
                bins max_pos = {MAXPOS};
                bins zero = {ZERO};
                bins others = default;
            }
            cross_cp : cross opcode_cp, operand1_cp, operand2_cp{
                option.weight = 5;
                ignore_bins bin1 = binsof(opcode_cp.add_then_subt_then_mult_then_div);
           
            }

        endgroup

        function new();
            g1 = new;
        endfunction

    endclass
endpackage