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
