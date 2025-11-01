import ALSU_package::*;

module ALSU_tb();

    logic clk, cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in;
    opcode_e opcode;
    logic signed [2:0] A, B;
    logic [15:0] leds;
    logic signed [5:0] out;

    logic [5:0] Expected_out;
    logic [15:0] Expected_leds;

    int correct_count,error_count;

    ALSU_class ALSU_Object = new;

    ALSU #(.INPUT_PRIORITY(INPUT_PRIORITY), .FULL_ADDER(FULL_ADDER)) DUT(A, B, cin, serial_in, red_op_A, red_op_B, opcode, bypass_A, bypass_B, clk, rst, direction, leds, out);
    ALSU_golden_model #(.INPUT_PRIORITY(INPUT_PRIORITY), .FULL_ADDER(FULL_ADDER)) GM(A, B, cin, serial_in, red_op_A, red_op_B, opcode, bypass_A, bypass_B, clk, rst, direction, Expected_leds, Expected_out);

    initial begin
        clk = 0;
        forever begin
            #5 clk = ~clk;
        end
    end
    initial begin
        assert_reset();
        assert(ALSU_Object.randomize());
        rst  = 0;
        A = ALSU_Object.A;
        B = ALSU_Object.B;
        cin = ALSU_Object.cin;
        serial_in = ALSU_Object.serial_in;
        red_op_A = 1;
        red_op_B = 1;
        opcode = OR;
        bypass_A = 0;
        bypass_B = 0;
        direction = ALSU_Object.direction; 
        check_result();
        assert(ALSU_Object.randomize());
        rst  = 0;
        A = ALSU_Object.A;
        B = ALSU_Object.B;
        cin = ALSU_Object.cin;
        serial_in = ALSU_Object.serial_in;
        red_op_A = 1;
        red_op_B = 1;
        opcode = XOR;
        bypass_A = 0;
        bypass_B = 0;
        direction = ALSU_Object.direction; 
        check_result();
        for (int i=0; i<1000; ++i) begin
            assert(ALSU_Object.randomize());
            rst  = ALSU_Object.rst;
            A = ALSU_Object.A;
            B = ALSU_Object.B;
            cin = ALSU_Object.cin;
            serial_in = ALSU_Object.serial_in;
            red_op_A = ALSU_Object.red_op_A;
            red_op_B = ALSU_Object.red_op_B;
            opcode = ALSU_Object.opcode;
            bypass_A = ALSU_Object.bypass_A;
            bypass_B = ALSU_Object.bypass_B;
            direction = ALSU_Object.direction;           
            check_result();
        end
       
        $display("Correct = %0d, Errors = %0d", correct_count, error_count);
        $stop;
    end

    task check_result();
        @(negedge clk);
        if ((out==Expected_out) && (Expected_leds == leds))begin
            correct_count++;
        end
        else begin
            error_count++;
        end
    endtask

    task assert_reset();
        rst = 1;   
        check_result();
        rst = 0;
    endtask


endmodule 