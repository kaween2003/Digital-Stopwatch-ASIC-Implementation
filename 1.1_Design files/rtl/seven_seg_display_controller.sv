module seven_seg_display_controller(
    input  logic clk, rstn, display_en,
    input  logic [3:0] b0, b1, b2, b3,
    output logic [6:0] seg,
    output logic [3:0] digit_en,
	 output logic dec_en
);

    logic [1:0] two_bit_counter_out;
    logic [3:0] mux_out;

    two_bit_counter counter0 (
        .clk(clk),
        .rstn(rstn),
        .cen(display_en),
        .b(two_bit_counter_out),
        .tc()
    );

    two_four_decoder decoder0 (
        .en(display_en),
        .in(two_bit_counter_out),
        .out(digit_en)
    );

    four_one_bus_mux mux0 (
        .b0(b0),
        .b1(b1),
        .b2(b2),
        .b3(b3),
        .sel(two_bit_counter_out),
        .out(mux_out)
    );

    seven_seg_decoder decoder1 (
        .bcd(mux_out),
        .seg(seg)
    );
	 
	 assign dec_en = ~digit_en[0];

endmodule


// ======================= Submodules =======================

module two_bit_counter(
    input  logic clk,
    input  logic rstn,
    input  logic cen,
    output logic [1:0] b,
    output logic tc
);

    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn)
            b <= 2'd0;
        else if (cen) begin
            if (b == 2'd3)
                b <= 2'd0;
            else
                b <= b + 2'd1;
        end
    end

    assign tc = (b == 2'd3) && cen;

endmodule


module two_four_decoder(
    input logic en,
    input logic [1:0] in,
    output logic [3:0] out
);

    always_comb begin
        if (en) begin
            case (in)
                2'b00: out = 4'b1110;
                2'b01: out = 4'b1101;
                2'b10: out = 4'b1011;
                2'b11: out = 4'b0111;
                default: out = 4'b1111;
            endcase
        end else begin
            out = 4'b0000;
        end
    end

endmodule


module four_one_bus_mux(
    input  logic [3:0] b0,
    input  logic [3:0] b1,
    input  logic [3:0] b2,
    input  logic [3:0] b3,
    input  logic [1:0] sel,
    output logic [3:0] out
);

    always_comb begin
        case (sel)
            2'b00: out = b0;
            2'b01: out = b1;
            2'b10: out = b2;
            2'b11: out = b3;
            default: out = 4'd0;
        endcase
    end

endmodule


module seven_seg_decoder(
    input  logic [3:0] bcd,
    output logic [6:0] seg
);

    always_comb begin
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

endmodule
