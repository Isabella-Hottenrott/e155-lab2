// Isabella Hottenrott
// tb_lab2_ih.sv
// ihottenrott@g.hmc.edu
// 9/9/2025
// Testbench for Top level module of E155 Lab 2


module tb_lab2_ih();
    logic clk, reset;
    logic anodeOne, anodeTwo, int_osc;
    logic [3:0] sw1, sw2;
    logic [4:0] led;
    logic [6:0] segs;
    logic anodeOneExp, anodeTwoExp;
    logic [4:0] ledexpected;
    logic [6:0] segsexpected;
    logic [1:0] bottomLEDs;
    logic [9:0] errors;
    logic [4:0] vectornum;


    
    lab2_ih dut(.hf_clk(clk), .reset(reset), .sw1(sw1), .sw2(sw2), .led(led), .segs(segs), 
                .bottomLEDs(bottomLEDs), .anodeOne(anodeOne), .anodeTwo(anodeTwo));


    always
        begin
            clk=1; #1;
            clk=0; #1;
        end
        
    initial begin
            vectornum=5'd0; int_osc=0; sw1=0; sw2=0; ledexpected=0; segsexpected=0; anodeOneExp=0; anodeTwoExp=0; errors=0; reset=1; #22; reset=0;
			
			// SW1 = 0000, SW2 = 1111, should illuminate anodeTwo
			wait(anodeOne==1 && anodeTwo==0);
            vectornum=5'd1; int_osc=1'b1; sw1=4'b0000; sw2=4'b1111; ledexpected=5'b01111; segsexpected=7'b011_1000; anodeOneExp=1; anodeTwoExp=0; #10;
			
            // SW1 = 0000, SW2 = 1111, should illuminate anodeOne
			wait(anodeOne==0 && anodeTwo==1);
            vectornum=5'd2; int_osc=1'b0; sw1=4'b0000; sw2=4'b1111; ledexpected=5'b01111; segsexpected=7'b000_0001; anodeOneExp=0; anodeTwoExp=1; #10;

			// SW1 = 1111, SW2 = 0000, should illuminate anodeTwo
			wait(anodeOne==1 && anodeTwo==0); 
            vectornum=5'd3; int_osc=1'b1; sw1=4'b1111; sw2=4'b0000; ledexpected=5'b01111; segsexpected=7'b000_0001; anodeOneExp=1; anodeTwoExp=0; #10;

            // SW1 = 1111, SW2 = 0000, should illuminate anodeOne
			wait(anodeOne==0 && anodeTwo==1); 
            vectornum=5'd4; int_osc=1'b0; sw1=4'b1111; sw2=4'b0000; ledexpected=5'b01111; segsexpected=7'b011_1000; anodeOneExp=0; anodeTwoExp=1; #5;
			
			
			// SW1 = 1111, SW2 = 0001, should illuminate anodeTwo
			wait(anodeOne==1 && anodeTwo==0);
            vectornum=5'd5; int_osc=1'b0; sw1=4'b1111; sw2=4'b0001; ledexpected=5'b10000; segsexpected=7'b100_1111; anodeOneExp=1; anodeTwoExp=0; #10;

            // SW1 = 1111, SW2 = 0001, should illuminate anodeOne
			wait(anodeOne==0 && anodeTwo==1); 
            vectornum=5'd6; int_osc=1'b1; sw1=4'b1111; sw2=4'b0001; ledexpected=5'b10000; segsexpected=7'b011_1000; anodeOneExp=0; anodeTwoExp=1; #10;
			
			// SW1 = 0001, SW2 = 1111, should illuminate anodeTwo
			wait(anodeOne==1 && anodeTwo==0);
            vectornum=5'd7; int_osc=1'b0; sw1=4'b0001; sw2=4'b1111; ledexpected=5'b10000; segsexpected=7'b011_1000; anodeOneExp=1; anodeTwoExp=0; #10;
			
            // SW1 = 0001, SW2 = 1111, should illuminate anodeOne
			wait(anodeOne==0 && anodeTwo==1);
            vectornum=5'd8; int_osc=1'b1; sw1=4'b0001; sw2=4'b1111; ledexpected=5'b10000; segsexpected=7'b100_1111; anodeOneExp=0; anodeTwoExp=1; #10;



			// SW1 = 1111, SW2 = 1111, should illuminate anodeTwo
			wait(anodeOne==1 && anodeTwo==0); 
            vectornum=5'd9; int_osc=1'b0; sw1=4'b1111; sw2=4'b1111; ledexpected=5'b11110; segsexpected=7'b011_1000; anodeOneExp=1; anodeTwoExp=0; #10;

            // SW1 = 1111, SW2 = 1111, should illuminate anodeOne
			wait(anodeOne==0 && anodeTwo==1);
            vectornum=5'd10; int_osc=1'b1; sw1=4'b1111; sw2=4'b1111; ledexpected=5'b11110; segsexpected=7'b011_1000; anodeOneExp=0; anodeTwoExp=1; #10;
           
			#20; $display("completed with %d errors", errors);
            $stop;
        end
        
	always @(posedge clk)
		if (reset) begin
			vectornum=5'd0; int_osc=0; sw1=0; sw2=0; ledexpected=0; segsexpected=0; anodeOneExp=0; anodeTwoExp=0; 
			end
			
			
    always @(negedge clk)
        if (~reset) begin
            if (bottomLEDs !== 2'b0) begin
                $display("Error: inputs: bottomLEDs = %b", bottomLEDs);
                $display(" on test = %d ", vectornum);
                errors = errors + 1;
            end if ((led !== ledexpected) || (segs !== segsexpected) || (anodeOne !== anodeOneExp) || (anodeTwo !== anodeTwoExp)) begin
                $display("Error: on vector %d", vectornum);
                $display(" input: clk = %b , reset = %b , sw1= %b , sw2 = %b", clk, reset, sw1, sw2);
                $display(" output: led = %b , segs = %b , anodeOne = %b , anodeTwo = %b", led, segs, anodeOne, anodeTwo);
                $display(" expected output: led = %b , segs = %b , anodeOne = %b , anodeTwo = %b", ledexpected, segsexpected, anodeOneExp, anodeTwoExp);
                errors = errors + 1;
            end


end 
endmodule
