module seven_seg_display_controller (
	clk,
	rstn,
	display_en,
	b0,
	b1,
	b2,
	b3,
	seg,
	digit_en,
	dec_en
);
	input wire clk;
	input wire rstn;
	input wire display_en;
	input wire [3:0] b0;
	input wire [3:0] b1;
	input wire [3:0] b2;
	input wire [3:0] b3;
	output wire [6:0] seg;
	output wire [3:0] digit_en;
	output wire dec_en;
	wire [1:0] two_bit_counter_out;
	wire [3:0] mux_out;
	two_bit_counter counter0(
		.clk(clk),
		.rstn(rstn),
		.cen(display_en),
		.b(two_bit_counter_out),
		.tc()
	);
	two_four_decoder decoder0(
		.en(display_en),
		.in(two_bit_counter_out),
		.out(digit_en)
	);
	four_one_bus_mux mux0(
		.b0(b0),
		.b1(b1),
		.b2(b2),
		.b3(b3),
		.sel(two_bit_counter_out),
		.out(mux_out)
	);
	seven_seg_decoder decoder1(
		.bcd(mux_out),
		.seg(seg)
	);
	assign dec_en = ~digit_en[0];
endmodule
