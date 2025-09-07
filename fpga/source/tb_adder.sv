
module tb_adder();

	logic clk, reset;
	logic [3:0] a, b;
	logic [4:0] sum, sumexpected;
	logic [9:0] errors, testnumber;

	localparam int in_width = 4;
	localparam int out_width = 5;
	localparam int tv_length = 256;

	always
		begin
			clk=1; #5;
			clk=0; #5;
		end

	initial begin
		a = '0;
		b = '0;
		errors = '0;
		testnumber = '0;
		reset=1; #22;
		reset=0;
	end
	
	adder dut(.sw1(a), .sw2(b), .sum(sum));
		
	always @(posedge clk) begin
		if (reset) begin
			a <= '0;
			b <= '0;
			testnumber <= '0;
		end else begin
		if (b == 15) begin
			b <= '0;
			a <= (a == 15) ? '0 : a + 1;
		end else begin
			b <= b + 1;
		end
		end
	end

	always_comb begin
			sumexpected = a + b;
			if (~reset) begin
				assert (sum == sumexpected)
			else $error("Error a=%0h b=%0h  real=%0h  expected=%0h", a, b, sum, sumexpected);
		end
	end

	always @(negedge clk) begin
			testnumber <= testnumber + 1;
			if (~reset && ~(sum == sumexpected)) begin
				errors <= errors + 1;
			end
			if (~reset && a == 15 && b == 15) begin
			$display("%0d combinations checked. With %0d errors.", testnumber, errors);
			$finish;
    		end
	end

endmodule
