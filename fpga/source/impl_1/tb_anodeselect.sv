// Isabella Hottenrott
// tb_anodeselect.sv
// ihottenrott@g.hmc.edu
// 9/9/2025
// Testbench for the Anodeselect module for E155 Lab 2


module tb_anodeselect();
	logic clk, reset;
    logic int_osc, anodeOne, anodeTwo;
    logic [3:0] sw1, sw2, s, sexpected;
    logic anodeOneExp, anodeTwoExp;
    logic [4:0] errors, vectornum;
	
	anodeselect dut(.int_osc(int_osc), .reset(reset), .sw1(sw1), .sw2(sw2),
    .s(s), .anodeOne(anodeOne), .anodeTwo(anodeTwo));


	always
		begin
			clk=1; #5;
			clk=0; #5;
		end
		
	initial begin
			vectornum=5'd1; errors=0; reset=1; #22; reset=0;
			vectornum=5'd2; int_osc=1'b1; sw1=4'b0000; sw2=4'b1111; sexpected=4'b0000; anodeOneExp=0; anodeTwoExp=1; #10;
            vectornum=5'd3; int_osc=1'b0; sw1=4'b0000; sw2=4'b1111; sexpected=4'b1111; anodeOneExp=1; anodeTwoExp=0; #10;
			vectornum=5'd4; int_osc=1'b1; sw1=4'b0001; sw2=4'b0011; sexpected=4'b0001; anodeOneExp=0; anodeTwoExp=1; #10;
			vectornum=5'd5; int_osc=1'b0; sw1=4'b0001; sw2=4'b0011; sexpected=4'b0011; anodeOneExp=1; anodeTwoExp=0; #10;
			vectornum=5'd6; int_osc=1'b1; sw1=4'b1111; sw2=4'b0001; sexpected=4'b1111; anodeOneExp=0; anodeTwoExp=1; #10;
			vectornum=5'd7; int_osc=1'b0; sw1=4'b1111; sw2=4'b0001; sexpected=4'b0001; anodeOneExp=1; anodeTwoExp=0; #10;
			vectornum=5'd8; int_osc=1'b1; sw1=4'b1100; sw2=4'b0011; sexpected=4'b1100; anodeOneExp=0; anodeTwoExp=1; #10;
			vectornum=5'd9; int_osc=1'b0; sw1=4'b1100; sw2=4'b0011; sexpected=4'b0011; anodeOneExp=1; anodeTwoExp=0; #10;
            vectornum=5'd10; int_osc=1'b1; sw1=4'b0110; sw2=4'b1001; sexpected=4'b0110; anodeOneExp=0; anodeTwoExp=1; #10;
            vectornum=5'd11; int_osc=1'b0; sw1=4'b0110; sw2=4'b1001; sexpected=4'b1001; anodeOneExp=1; anodeTwoExp=0; #10;
			vectornum=5'd12; int_osc=1'b1; sw1=4'b1001; sw2=4'b0110; sexpected=4'b1001; anodeOneExp=0; anodeTwoExp=1; #10;
            vectornum=5'd13; int_osc=1'b0; sw1=4'b1001; sw2=4'b0110; sexpected=4'b0110; anodeOneExp=1; anodeTwoExp=0; #10;
            $stop;
		end
		

	always @(negedge clk)
		if (~reset) begin
			if ((s !== sexpected) || (anodeOne !== anodeOneExp) || (anodeTwo !== anodeTwoExp)) begin
				$display("Error: inputs: int_osc=%b, sw1=%b, sw2=%b", int_osc, sw1, sw2);
				$display(" output: s= %b (%b expected), anodeOne= %b (%b expected), anodeTwo= %b (%b expected), ", s, sexpected, anodeOne, anodeOneExp, anodeTwo, anodeTwoExp);
				$display(" on test = %d ", vectornum);
				errors = errors + 1;
			end

end 
endmodule
