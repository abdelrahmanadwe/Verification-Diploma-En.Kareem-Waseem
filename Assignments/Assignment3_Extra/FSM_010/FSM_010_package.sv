package FSM_package;

    typedef enum logic [1:0] {IDLE, ZERO, ONE, STORE}state_e;
    class fsm_transaction;
        rand logic x,rst;
        bit clk;
        constraint reset{
            rst dist { 0 :/ 95, 1 :/ 5};
        }
        constraint X_constraint{
            x dist { 0 :/ 67, 1 :/ 33};
        }
        covergroup Cvrg @(posedge clk);
            required_pattern_cp : coverpoint x{
                bins trn_010 = ( 0 => 1 => 0);
            }
        endgroup
        function new();
            Cvrg = new;
        endfunction
        
    endclass
endpackage