// Isabella Hottenrott
// lab2_ih.sv
// ihottenrott@g.hmc.edu
// 5/9/2025
// Top level module for E155 Lab 2


module adder(
            input logic [3:0] sw1,
            input logic [3:0] sw2,
            output logic [4:0] sum);


            assign sum = sw1+sw2;


endmodule
