////////////////////////////////////////////////////////////////////////////////
// Author: Kareem Waseem
// Course: Digital Verification using SV & UVM
//
// Description: Vending machine example
// 
////////////////////////////////////////////////////////////////////////////////
module vending_machine_sva(vending_machine_if.DUT v_if);
// 1. Add the modport above
// 2. Add the following 3 properties, then use assert property and cover property on each property
property P_dollar;
    @(posedge v_if.clk) v_if.D_in |-> (v_if.dispense & v_if.change);
endproperty
property P_quarter_dispense;
    @(posedge v_if.clk) $rose(v_if.Q_in) |-> ##2 v_if.dispense;
endproperty
property P_quarter_change;
    @(posedge v_if.clk) v_if.Q_in |-> !(v_if.change);
endproperty
//// First Assertion: At each positive edge of the clock, if the D_in is high then at the same clock cycle, the dispense and the change outputs are high
Dollar_assertion: assert property (P_dollar);
Dollar_cover:     cover  property (P_dollar);
//// Second Assertion: At each positive edge of the clock, If there is a rising edge for the input Q_in then after 2 clock cycles the dispense output is high
P_quarter_dispense_assertion: assert property (P_quarter_dispense);
P_quarter_dispense_cover: cover property (P_quarter_dispense);
//// Third Assertion: At each positive edge of the clock, if the Q_in is high then at the same clock cycle, the change must be low
P_quarter_change_assertion: assert property (P_quarter_change);
P_quarter_change_cover: cover property (P_quarter_change);
endmodule