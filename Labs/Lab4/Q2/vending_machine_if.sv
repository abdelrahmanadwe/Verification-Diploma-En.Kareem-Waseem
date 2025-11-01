////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem
// Course: Digital Verification using SV & UVM
//
// Description: Vending machine example
// 
////////////////////////////////////////////////////////////////////////////////
interface vending_machine_if(input bit clk);
// 1. Add the parameters (WAIT = 0, Q_25 = 1, Q_50 =2)
    parameter WAIT = 2'b00, Q_25 = 2'b01, Q_50 = 2'b10;
// 2. Add the clock as an input port

// 3. Add the internal signals of the interface
    logic rstn, Q_in, D_in, change, dispense;
// 4. Add the modports
    modport DUT    (input rstn, Q_in, D_in, clk, output change, dispense);
    modport TEST   (output rstn, Q_in, D_in,input clk,change, dispense);
    modport MONITOR(input rstn, Q_in, D_in, clk, change, dispense);
endinterface 