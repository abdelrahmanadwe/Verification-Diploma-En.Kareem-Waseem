
import shared_pkg::*;
interface alsu_if(clk);
    input bit clk;
    logic cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in;
    opcode_e opcode;
    logic signed [2:0] A, B;
    logic [15:0] leds;
    logic signed [5:0] out;
    logic signed [5:0] out_golden;
    logic [15:0] leds_golden;

    modport DUT (
        input clk, cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in,opcode,A,B,
        output out,leds
    );

    modport GOLDEN_MODEL (
        input clk, cin, rst, red_op_A, red_op_B, bypass_A, bypass_B, direction, serial_in,opcode,A,B,
        output out_golden,leds_golden
    );

endinterface