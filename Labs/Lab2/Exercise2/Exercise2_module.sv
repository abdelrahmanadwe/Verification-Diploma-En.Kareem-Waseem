import class_pkg::*;


module exe2();
    Exercise2 obj =new;

    initial begin

        for (int i=0; i<10000; ++i) begin
            assert (obj.randomize());
            obj.print();
        end
        $stop;
    end
    
endmodule