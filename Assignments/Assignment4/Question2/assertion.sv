module assertion();

    assert property (@(posedge clk) a |-> ##2 b);
    assert property (@(posedge clk) a&b |-> ##[1:3] c);

    sequence s11b;
        ##2 (!b);
    endsequence 
    property decoder_3_8;
        @(posedge clk) $onehot(Y);
    endproperty 
    property encoder_4_2;
        @(posedge clk) D == 0 |-> ##1 !valid;
    endproperty

endmodule 