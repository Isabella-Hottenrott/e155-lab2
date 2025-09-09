// Isabella Hottenrott
// anodeselect.sv
// ihottenrott@g.hmc.edu
// 9/9/2025
// Anode and switch selecting modules for E155 Lab 2


module anodeselect(
            input logic int_osc, reset,
            input logic [3:0] sw1,
            input logic [3:0] sw2,
            output logic [3:0] s,
            output logic anodeOne, anodeTwo);


        assign s = int_osc ? sw1 : sw2;
        assign anodeOne = ~int_osc;
        assign anodeTwo = int_osc;

		
endmodule