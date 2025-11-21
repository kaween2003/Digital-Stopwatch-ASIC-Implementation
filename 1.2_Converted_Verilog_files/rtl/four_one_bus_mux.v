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
