package my_pkg;

    parameter HEIGHT = 10  ;
    parameter WIDTH = 10  ;
    parameter PERCENT_WHITE = 20  ;
    typedef enum { WHITE, BLACK} coloers_t;

    class screen;
        rand coloers_t pixels [HEIGHT][WIDTH];
        
        constraint colers_c{
            foreach (pixels[i,j]) {
                pixels[i][j] dist { WHITE :/PERCENT_WHITE, BLACK :/ 100-PERCENT_WHITE };
            }
        }

        function void print_screen ();
            foreach (pixels[i,]) begin
                $display(" pixels[%0d] = %0p",i,pixels[i]);
                
            end

        endfunction 

    endclass


endpackage