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
