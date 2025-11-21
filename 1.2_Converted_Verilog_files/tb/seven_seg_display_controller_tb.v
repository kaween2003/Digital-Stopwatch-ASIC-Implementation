module seven_seg_display_controller_tb;
	reg clk = 0;
	reg rstn;
	reg display_en;
	wire dec_en;
	reg [3:0] b0;
	reg [3:0] b1;
	reg [3:0] b2;
	reg [3:0] b3;
	wire [6:0] seg;
	wire [3:0] digit_en;
	seven_seg_display_controller uut(
		.clk(clk),
		.rstn(rstn),
		.b0(b0),
		.b1(b1),
		.b2(b2),
		.b3(b3),
		.seg(seg),
		.digit_en(digit_en),
		.display_en(display_en),
		.dec_en(dec_en)
	);
	always #(5) clk = ~clk;
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars;
		rstn = 0;
		b0 = 4'd0;
		b1 = 4'd1;
		b2 = 4'd2;
		b3 = 4'd3;
		display_en = 1;
		#(20)
			;
		rstn = 1;
		#(100)
			;
		b0 = 4'd1;
		b1 = 4'd2;
		b2 = 4'd3;
		b3 = 4'd4;
		#(100)
			;
		b0 = 4'd9;
		b1 = 4'd5;
		b2 = 4'd6;
		b3 = 4'd7;
		#(100)
			;
		b0 = 4'd2;
		b1 = 4'd9;
		b2 = 4'd8;
		b3 = 4'd1;
		#(200)
			;
		$finish;
	end
endmodule
