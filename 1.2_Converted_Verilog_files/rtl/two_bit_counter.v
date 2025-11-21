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
