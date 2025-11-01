package pkg ;
    class MemTrans;
        logic [7:0] data_in;
        logic [3:0] address;

        function new(logic [7:0] data_in = 8'b0, logic [3:0] address = 4'b0);
            this.data_in = data_in;
            this.address = address;
        endfunction
        function void print();
            $display("data_in = %0h address = %0h", data_in,address);
        endfunction
    endclass
endpackage