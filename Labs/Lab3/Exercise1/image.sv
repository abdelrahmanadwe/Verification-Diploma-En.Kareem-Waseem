import my_pkg::*;

module image;

    screen screen_obj = new;
    initial begin
        screen_obj.randomize();
        screen_obj.print_screen();
        $stop;
    end


endmodule 