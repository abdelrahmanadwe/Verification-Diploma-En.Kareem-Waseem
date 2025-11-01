package ALU_package;
    typedef enum { Add, Sub, Not_A, ReductionOR_B} Opcode_e;
    typedef enum {POSMAX = 7, NEGMAX = -8, ZERO = 0}corner_cases_e;

    class ALU_class;
        rand logic  reset;
        rand Opcode_e Opcode;	// The opcode
        rand logic  signed [3:0] A;	// Input data A in 2's complement
        rand logic  signed [3:0] B;	// Input data B in 2's complement
        rand corner_cases_e corner_cases_v;
        rand logic signed [3:0] not_corner_cases_v;
        logic [3:0] walkingones[] = {4'b0001, 4'b0010, 4'b0100, 4'b1000};
        rand logic [3:0] walkingones_v;
        rand logic [3:0]not_walkingones_v;
        constraint rst_constraint{
            reset dist {0 :/ 98, 1 :/2};
        }
        constraint corner_cases{
            not_corner_cases_v != corner_cases_v;
            walkingones_v inside{walkingones};
            not_walkingones_v != walkingones_v;
            if ((Opcode == Add) || (Opcode == Sub)) {
                A dist {corner_cases_v :/ 90, not_corner_cases_v :/ 10};
                B dist {corner_cases_v :/ 90, not_corner_cases_v :/ 10};
            }
            else if((Opcode == ReductionOR_B) ){
                B dist {walkingones_v :/90, not_walkingones_v :/10};
                A == 0;
            }
        }

    endclass
    
endpackage