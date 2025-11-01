package FSM_package;

    typedef enum logic [1:0] {IDLE, ZERO, ONE, STORE}state_e;
    class fsm_transaction;
        rand logic x,rst;
        logic y_exp;
        logic [9:0] user_count_exp;
        constraint reset{
            rst dist { 0 :/ 95, 1 :/ 5};
        }
        constraint X_constraint{
            x dist { 0 :/ 67, 1 :/ 33};
        }
        
    endclass


endpackage