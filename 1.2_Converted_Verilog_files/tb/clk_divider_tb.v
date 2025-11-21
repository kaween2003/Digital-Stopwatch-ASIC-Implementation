module clk_divider_tb;
	reg clk_in;
	reg rstn;
	wire clk;
	clk_divider uut(
		.clk_in(clk_in),
		.rstn(rstn),
		.clk(clk)
	);
	always #(0.5) clk_in = ~clk_in;
	initial begin
		$dumpfile("clk_divider_dump.vcd");
		$dumpvars;
		clk_in = 0;
		rstn = 0;
		#(20) rstn = 1;
		#(2000)
			;
		$finish;
	end
endmodule
