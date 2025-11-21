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

module two_bit_counter (
	clk,
	rstn,
	cen,
	b,
	tc
);
	input wire clk;
	input wire rstn;
	input wire cen;
	output reg [1:0] b;
	output wire tc;
	always @(posedge clk or negedge rstn)
		if (!rstn)
			b <= 2'd0;
		else if (cen) begin
			if (b == 2'd3)
				b <= 2'd0;
			else
				b <= b + 2'd1;
		end
	assign tc = (b == 2'd3) && cen;
endmodule

module two_four_decoder (
	en,
	in,
	out
);
	reg _sv2v_0;
	input wire en;
	input wire [1:0] in;
	output reg [3:0] out;
	always @(*) begin
		if (_sv2v_0)
			;
		if (en)
			case (in)
				2'b00: out = 4'b1110;
				2'b01: out = 4'b1101;
				2'b10: out = 4'b1011;
				2'b11: out = 4'b0111;
				default: out = 4'b1111;
			endcase
		else
			out = 4'b0000;
	end
	initial _sv2v_0 = 0;
endmodule

module bcd_counter (
	clk,
	rstn,
	cen,
	b,
	tc
);
	input wire clk;
	input wire rstn;
	input wire cen;
	output reg [3:0] b;
	output wire tc;
	always @(posedge clk or negedge rstn)
		if (!rstn)
			b <= 4'd0;
		else if (cen) begin
			if (b == 4'd9)
				b <= 4'd0;
			else
				b <= b + 4'd1;
		end
	assign tc = (b == 4'd9) && cen;
endmodule

module clk_divider (
	clk_in,
	rstn,
	clk
);
	input wire clk_in;
	input wire rstn;
	output wire clk;
	localparam integer TOGGLE_COUNT = 10;
	reg [16:0] counter;
	reg clk_out;
	always @(posedge clk_in or negedge rstn)
		if (!rstn) begin
			counter <= 0;
			clk_out <= 0;
		end
		else begin
			counter <= counter + 1;
			if (counter == (TOGGLE_COUNT - 1)) begin
				counter <= 0;
				clk_out <= ~clk_out;
			end
		end
	assign clk = clk_out;
	always @(posedge clk_in)
		if (counter == 0)
			$display("At time %0t, Counter reset. clk_out = %b", $time, clk_out);
endmodule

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

module four_one_bus_mux (
	b0,
	b1,
	b2,
	b3,
	sel,
	out
);
	reg _sv2v_0;
	input wire [3:0] b0;
	input wire [3:0] b1;
	input wire [3:0] b2;
	input wire [3:0] b3;
	input wire [1:0] sel;
	output reg [3:0] out;
	always @(*) begin
		if (_sv2v_0)
			;
		case (sel)
			2'b00: out = b0;
			2'b01: out = b1;
			2'b10: out = b2;
			2'b11: out = b3;
			default: out = 4'd0;
		endcase
	end
	initial _sv2v_0 = 0;
endmodule

module seven_seg_decoder (
	bcd,
	seg
);
	reg _sv2v_0;
	input wire [3:0] bcd;
	output reg [6:0] seg;
	always @(*) begin
		if (_sv2v_0)
			;
		case (bcd)
			4'd0: seg = 7'b1111110;
			4'd1: seg = 7'b0110000;
			4'd2: seg = 7'b1101101;
			4'd3: seg = 7'b1111001;
			4'd4: seg = 7'b0110011;
			4'd5: seg = 7'b1011011;
			4'd6: seg = 7'b1011111;
			4'd7: seg = 7'b1110000;
			4'd8: seg = 7'b1111111;
			4'd9: seg = 7'b1111011;
			default: seg = 7'b0000000;
		endcase
	end
	initial _sv2v_0 = 0;
endmodule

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

module state_machine (
	clk,
	rstn,
	start,
	stop,
	inc,
	cen
);
	reg _sv2v_0;
	input wire clk;
	input wire rstn;
	input wire start;
	input wire stop;
	input wire inc;
	output reg cen;
	reg [1:0] current_state;
	reg [1:0] next_state;
	always @(posedge clk or negedge rstn)
		if (!rstn)
			current_state <= 2'd0;
		else
			current_state <= next_state;
	always @(*) begin
		if (_sv2v_0)
			;
		next_state = current_state;
		case (current_state)
			2'd0:
				if (start)
					next_state = 2'd1;
			2'd1:
				if (stop)
					next_state = 2'd2;
			2'd2:
				if (start)
					next_state = 2'd1;
				else if (inc)
					next_state = 2'd3;
			2'd3: next_state = 2'd2;
			default: next_state = 2'd0;
		endcase
	end
	always @(*) begin
		if (_sv2v_0)
			;
		case (current_state)
			2'd0: cen = 0;
			2'd1: cen = 1;
			2'd2: cen = 0;
			2'd3: cen = 1;
			default: cen = 0;
		endcase
	end
	initial _sv2v_0 = 0;
endmodule
