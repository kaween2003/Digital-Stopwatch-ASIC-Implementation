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
