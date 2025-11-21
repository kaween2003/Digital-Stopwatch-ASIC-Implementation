module four_digit_bcd_counter_tb;
	reg clk = 0;
	reg rstn;
	reg cen;
	wire [3:0] b0;
	wire [3:0] b1;
	wire [3:0] b2;
	wire [3:0] b3;
	four_digit_bcd_counter dut(.*);
	always #(1) clk = ~clk;
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars;
		rstn = 0;
		cen = 0;
		#(10)
			;
		rstn = 1;
		cen = 1;
		#(10000)
			;
		$finish;
	end
endmodule
