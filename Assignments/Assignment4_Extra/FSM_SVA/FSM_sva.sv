module FSM_sva(input clk, input get_data);

    logic [WIDTH-1 : 0] cs;
    property cs_p;
        @(posedge clk) $onehot(cs);
    endproperty

    property cs_idle_p;
        @(posedge clk) (cs == IDLE) && ($rose(get_data)) |-> ##1 (cs == GEN_BLK_ADDR) ##64 (cs == WAITO);
    endproperty


    a_cs : assert property(cs_p);
    c_cs : cover  property(cs_p);

    a_cs_idle : assert property(cs_idle_p);
    c_cs_idle : cover  property(cs_idle_p);
endmodule 