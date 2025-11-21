module state_machine_tb;
	reg clk = 0;
	reg rstn;
	reg start;
	reg stop;
	reg inc;
	wire cen;
	state_machine dut(.*);
	always #(1) clk = ~clk;
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars;
		rstn = 0;
		start = 0;
		stop = 0;
		inc = 0;
		#(10)
			;
		rstn = 1;
		#(10)
			;
		start = 1;
		#(10)
			;
		start = 0;
		#(40)
			;
		stop = 1;
		#(10)
			;
		stop = 0;
		#(40)
			;
		inc = 1;
		#(10)
			;
		inc = 0;
		#(40)
			;
		start = 1;
		#(10)
			;
		start = 0;
		#(40)
			;
		rstn = 0;
		#(10)
			;
		rstn = 1;
		#(20)
			;
		$finish;
	end
endmodule
