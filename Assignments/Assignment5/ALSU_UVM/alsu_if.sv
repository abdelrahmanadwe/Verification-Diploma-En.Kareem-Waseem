interface alsu_if(clk);
    typedef enum reg [2:0]{OR, XOR, ADD, MULT, SHIFT, ROTATE, INVALID_6, INVALID_7}opcode_e;
    input bit clk;
    logic cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in;
    opcode_e opcode;
    logic signed [2:0] A, B;
    logic [15:0] leds;
    logic signed [5:0] out;
endinterface