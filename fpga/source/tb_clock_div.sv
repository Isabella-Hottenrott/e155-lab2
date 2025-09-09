module tb_clock_div();
	logic clk, reset, test_int_osc, int_osc;
	logic [31:0] fastvectornum, slowvectornum, errors;
	
	
	clock_div dut(.hf_clk(clk), .int_osc(int_osc));
    // you need a reset in your actual clock_div.sv for sure


	always
		begin
			clk=1; #1;
			clk=0; #1;
			fastvectornum=fastvectornum+1;
		end
		
	initial begin
			fastvectornum=32'd0; slowvectornum=32'd0; test_int_osc=0; errors=0; reset=1; #20; reset=0;
            #400000; test_int_osc=1; 
            #400000; slowvectornum=slowvectornum+1; test_int_osc=0;
            #400000; test_int_osc=1; 
            #400000; slowvectornum=slowvectornum+1; test_int_osc=0; 
            #400000; test_int_osc=1;
            #400000; slowvectornum=slowvectornum+1; test_int_osc=0;
            #400000; test_int_osc=1; 
            #400000; slowvectornum=slowvectornum+1; test_int_osc=0; 
            #400000; test_int_osc=1;
            $finish;
		end
		
	always @(posedge clk)
		if (reset) begin
			fastvectornum=32'd0;
            slowvectornum=32'd0;
		end
		
			
	always @(negedge clk)
		if (~reset) begin
			if (test_int_osc!==int_osc) begin
                $display("fastclkvector = %b , slowclkvector = %b", fastvectornum, slowvectornum);
				$display(" output = %b (%b expected)", int_osc, test_int_osc);
				errors = errors + 1;
			end

end 
endmodule