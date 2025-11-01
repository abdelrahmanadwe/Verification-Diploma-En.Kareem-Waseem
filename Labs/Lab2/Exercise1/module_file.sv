import pkg::*;

module exercise();
    MemTrans obj1;
    MemTrans obj2;
    initial begin
        obj1 = new(,.address(2));
        obj2 = new(.data_in(3),.address(4));
        obj1.print();
        obj2.print();
        $stop;
    end
endmodule