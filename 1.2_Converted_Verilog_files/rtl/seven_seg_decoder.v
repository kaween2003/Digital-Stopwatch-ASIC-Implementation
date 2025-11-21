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
