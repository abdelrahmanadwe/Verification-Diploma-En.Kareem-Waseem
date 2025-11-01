package ALU_package;
    typedef enum { Add, Sub, Not_A, ReductionOR_B} Opcode_e;
    parameter POSMAX = 7;
    parameter NEGMAX = -8;
    class ALU_class;
        rand logic  reset;
        rand Opcode_e Opcode;	// The opcode
        rand logic  signed [3:0] A;	// Input data A in 2's complement
        rand logic  signed [3:0] B;	// Input data B in 2's complement

        constraint rst_constraint{
            reset dist {0 :/ 95, 1 :/5};
        }
        constraint corner_cases{
            if ((Opcode == Add) || (Opcode == Sub)) {
                A dist {POSMAX :/ 30, [1:POSMAX-1] :/ 5, [NEGMAX+1:-1] :/ 5, NEGMAX :/ 30, 0 :/ 30};
                B dist {POSMAX :/ 30, [1:POSMAX-1] :/ 5, [NEGMAX+1:-1] :/ 5, NEGMAX :/ 30, 0 :/ 30};
            }
        }

    endclass
    
endpackage