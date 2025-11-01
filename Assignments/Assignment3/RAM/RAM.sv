module RAM(
    input clk,write,read,
    input [7:0] data_in,
    input [15:0] address,
    output reg [8:0] data_out
);
    logic [8:0] mem_array [int];
    always @(posedge clk) begin
        if(write)begin
            mem_array[address] = {^data_in,data_in};
            data_out = 0;
        end
        else if(read)begin
            data_out = mem_array[address];
        end
        else begin
            data_out = 0;
        end
    end

endmodule 