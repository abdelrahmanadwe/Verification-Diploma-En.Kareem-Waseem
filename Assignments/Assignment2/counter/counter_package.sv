package counter_package ;
    parameter WIDTH = 4;

    class counter_class;
        rand logic rst_n;
        rand logic load_n;
        rand logic up_down;
        rand logic ce;
        rand logic [WIDTH-1:0] data_load;

        constraint counter_constraint{
            rst_n dist {0 :/ 5, 1 :/95};
            load_n dist {0 :/ 70, 1 :/30};
            ce dist {1 :/ 70, 0 :/30};
        }
        
    endclass

endpackage