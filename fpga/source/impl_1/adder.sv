// Isabella Hottenrott
// adder.sv
// ihottenrott@g.hmc.edu
// 9/9/2025
// Adder module for E155 Lab 2


module adder(
            input logic [3:0] sw1,
            input logic [3:0] sw2,
            output logic [4:0] sum);


            assign sum = sw1+sw2;


endmodule
