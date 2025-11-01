////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem
// Course: Digital Verification using SV & UVM
//
// Description: Vending machine example
// 
////////////////////////////////////////////////////////////////////////////////
module vending_machine_monitor(vending_machine_if.MONITOR v_if);
// 1. Add the modport above
// 2. Add the monitor statement in an initial block
initial begin
    $monitor("@ time : %t rstn = %0b, Q_in = %0b, D_in = %0b, change = %0b, dispense = %0b", $time, v_if.rstn, v_if.Q_in, v_if.D_in, v_if.change, v_if.dispense);
end

endmodule