module stopwatch(
    input  logic clk_in, rstn, start, stop, inc, display_en,         
    output logic [6:0] seg,   
    output logic [3:0] digit_en, 
    output logic dec_en 

);

    logic cen, clk;               
    logic [3:0] b0, b1, b2, b3; 

    clk_divider clk0 (
        .clk_in(clk_in),
        .rstn(rstn),
        .clk(clk)
    );

    state_machine state0 (
        .clk(clk),
        .rstn(rstn),
        .start(start),
        .stop(stop),
        .inc(inc),
        .cen(cen)
    );

    four_digit_bcd_counter counter0 (
        .clk(clk),
        .rstn(rstn),
        .cen(cen),
        .b0(b0),
        .b1(b1),
        .b2(b2),
        .b3(b3)
    );

    seven_seg_display_controller controller0 (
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
