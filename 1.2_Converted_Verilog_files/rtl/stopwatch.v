module stopwatch (
	clk_in,
	rstn,
	start,
	stop,
	inc,
	display_en,
	seg,
	digit_en,
	dec_en
);
	input wire clk_in;
	input wire rstn;
	input wire start;
	input wire stop;
	input wire inc;
	input wire display_en;
	output wire [6:0] seg;
	output wire [3:0] digit_en;
	output wire dec_en;
	wire cen;
	wire clk;
	wire [3:0] b0;
	wire [3:0] b1;
	wire [3:0] b2;
	wire [3:0] b3;
	clk_divider clk0(
		.clk_in(clk_in),
		.rstn(rstn),
		.clk(clk)
	);
	state_machine state0(
		.clk(clk),
		.rstn(rstn),
		.start(start),
		.stop(stop),
		.inc(inc),
		.cen(cen)
	);
	four_digit_bcd_counter counter0(
		.clk(clk),
		.rstn(rstn),
		.cen(cen),
		.b0(b0),
		.b1(b1),
		.b2(b2),
		.b3(b3)
	);
	seven_seg_display_controller controller0(
		.clk(clk),
		.rstn(rstn),
		.display_en(display_en),
		.b0(b0),
		.b1(b1),
		.b2(b2),
		.b3(b3),
		.seg(seg),
		.digit_en(digit_en),
		.dec_en(dec_en)
	);
endmodule
