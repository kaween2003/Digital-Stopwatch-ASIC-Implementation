module four_digit_bcd_counter (
	clk,
	rstn,
	cen,
	b0,
	b1,
	b2,
	b3
);
	input wire clk;
	input wire rstn;
	input wire cen;
	output wire [3:0] b0;
	output wire [3:0] b1;
	output wire [3:0] b2;
	output wire [3:0] b3;
	wire tc0;
	wire tc1;
	wire tc2;
	wire tc3;
	bcd_counter c0(
		.clk(clk),
		.rstn(rstn),
		.cen(cen),
		.b(b0),
		.tc(tc0)
	);
	bcd_counter c1(
		.clk(clk),
		.rstn(rstn),
		.cen(tc0),
		.b(b1),
		.tc(tc1)
	);
	bcd_counter c2(
		.clk(clk),
		.rstn(rstn),
		.cen(tc1),
		.b(b2),
		.tc(tc2)
	);
	bcd_counter c3(
		.clk(clk),
		.rstn(rstn),
		.cen(tc2),
		.b(b3),
		.tc(tc3)
	);
endmodule
