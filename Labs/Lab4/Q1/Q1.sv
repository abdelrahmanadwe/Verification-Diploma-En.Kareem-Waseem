module sva(input clk, signal_a, signal_b, valid, wr_ack, req, ack);

    s1: assert property (@(posedge clk) $rose(signal_a) |-> ##1 $fell(signal_b) [->1]);
    s2: assert property ( @(posedge clk) valid |-> ##1 (wr_ack throughout (done[->1]) ));
    s3: assert property ( @(posedge clk) $rose(req) |-> ##1 ack [->1] ##1 !ack);

endmodule 