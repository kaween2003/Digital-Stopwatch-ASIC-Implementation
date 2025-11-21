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
