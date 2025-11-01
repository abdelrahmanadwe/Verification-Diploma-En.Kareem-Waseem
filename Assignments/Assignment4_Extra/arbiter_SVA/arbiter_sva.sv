module arbiter_sva(input clk, reset, req, frame, irdy, output grant);

    property request_p;
        @(posedge clk) $rose(req) |-> ##[2:5] $rose(grant);
    endproperty

    property acknowledge_p;
        @(posedge clk) $rose(grant) |-> ( $fell(frame) && $fell(irdy));
    endproperty

    property complete_p;
        @(posedge clk) ( $rose(frame) && $rose(irdy)) |-> ##1 $fell(grant);
    endproperty


    a_request : assert property(request_p);
    c_request : cover  property (request_p);

    a_acknowledge : assert property(acknowledge_p);
    c_acknowledge : cover  property(acknowledge_p);

    a_complete : assert property(complete_p);
    c_complete : cover  property(complete_p);



endmodule 