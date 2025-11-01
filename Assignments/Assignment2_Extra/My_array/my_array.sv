
module My_array();
    bit [11:0] my_array [0:3];
    initial begin
        my_array[0] = 12'h012;
        my_array[1] = 12'h345;
        my_array[2] = 12'h678;
        my_array[3] = 12'h9AB;
        for (int i=0; i<4; ++i) begin
            $display("for     : my_array[%0d][5:4] = %b",i,my_array[i][5:4]);
        end
        foreach(my_array[i])begin
            $display("foreach : my_array[%0d][5:4] = %b",i,my_array[i][5:4]);
        end
        $stop;
    end
endmodule