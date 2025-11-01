package class_pkg;

    class Exercise2;
       rand logic [7:0]data;
       rand logic [3:0]address;
        constraint data_constraint{
            (data == 8'd5);
        }
        constraint address_constraint{
            address dist {4'd0 :/10, [1:14] :/80, 4'd15 :/10};
        }
        
        function void print();
            $display("data = %0d address = %0d", data, address);
        endfunction
    endclass
endpackage