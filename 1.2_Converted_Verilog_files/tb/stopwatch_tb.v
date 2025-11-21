module stopwatch_tb;
	reg clk_in;
	reg rstn;
	reg start;
	reg stop;
	reg inc;
	reg display_en;
	wire [6:0] seg;
	wire [3:0] digit_en;
	wire dec_en;
	stopwatch dut(.*);
	always #(0.5) clk_in = ~clk_in;
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars;
		clk_in = 0;
		rstn = 0;
		start = 0;
		stop = 0;
		inc = 0;
		display_en = 1;
		#(100) rstn = 1;
		#(100) start = 1;
		#(100) start = 0;
		#(2000)
			#(500) inc = 1;
		#(100) inc = 0;
		#(2000)
			#(500) stop = 1;
		#(100) stop = 0;
		#(1000) display_en = 0;
		#(200) display_en = 1;
		#(1000)
			$finish;
	end
endmodule
