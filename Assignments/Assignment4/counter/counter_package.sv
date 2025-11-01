package counter_package ;
    parameter WIDTH = 4;

    class counter_class;
        bit clk;
        rand logic rst_n;
        rand logic load_n;
        rand logic up_down;
        rand logic ce;
        rand logic [WIDTH-1:0] data_load;
        logic [WIDTH-1:0] count_out;
        constraint counter_constraint{
            rst_n dist {0 :/ 5, 1 :/95};
            load_n dist {0 :/ 70, 1 :/30};
            ce dist {1 :/ 70, 0 :/30};
        }
        covergroup counter_group @(posedge clk);
            load_data_cp : coverpoint data_load iff (!load_n && rst_n);
            count_up : coverpoint count_out iff(ce && rst_n && up_down);
            count_up_overflow : coverpoint count_out iff(ce && rst_n && up_down){
                bins up_overflow = ({WIDTH{1'b1}} => 0);
            }
            count_down : coverpoint count_out iff(ce && rst_n && !up_down);
            count_down_overflow : coverpoint count_out iff(ce && rst_n && !up_down){
                bins down_overflow = (0 => {WIDTH{1'b1}});
            }
        endgroup
        function new();
            counter_group = new();
        endfunction
        
    endclass
endpackage