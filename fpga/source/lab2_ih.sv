// Isabella Hottenrott
// lab2_ih.sv
// ihottenrott@g.hmc.edu
// 5/9/2025
// Top level module for E155 Lab 2


module lab2_ih(
            input logic reset,
            input logic [3:0] sw1,
            input logic [3:0] sw2,
            output logic [4:0] led,
            output logic [6:0] segs,
			output logic [1:0] bottomLEDs,
            output logic anodeOne, anodeTwo);
			
		//logic tenth_hz, int_osc;
		logic int_osc, hf_clk;
        logic [3:0] s;
        logic [4:0] sum;	
		
		HSOSC #(.CLKHF_DIV(2'b00))
			hf_osc (.CLKHFPU(1'b1), .CLKHFEN(1'b1), .CLKHF(hf_clk));
        clock_div CLOCK_DIV(.hf_clk(hf_clk), .int_osc(int_osc));
        adder ADDER (.sw1(sw1), .sw2(sw2), .sum(led));
		segments SEGMENTS (.digit(s), .segs(segs));
		anodeselect ANODESELECT (.int_osc(int_osc), .reset(reset), .sw1(sw1), .sw2(sw2), .s(s), .anodeOne(anodeOne), .anodeTwo(anodeTwo));
		assign bottomLED = 2'b00;
		


		
endmodule