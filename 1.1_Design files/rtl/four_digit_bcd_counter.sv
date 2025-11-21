module four_digit_bcd_counter (
    input  logic clk,
    input  logic rstn,
    input  logic cen,
    output logic [3:0] b0,b1,b2,b3 
);

    logic tc0, tc1, tc2, tc3; // terminal counts

    bcd_counter c0 (
        .clk(clk),
        .rstn(rstn),
        .cen(cen),
        .b(b0),
        .tc(tc0)
    );

    bcd_counter c1 (
        .clk(clk),
        .rstn(rstn),
        .cen(tc0),
        .b(b1),
        .tc(tc1)
    );

    bcd_counter c2 (
        .clk(clk),
        .rstn(rstn),
        .cen(tc1),
        .b(b2),
        .tc(tc2)
    );

    bcd_counter c3 (
        .clk(clk),
        .rstn(rstn),
        .cen(tc2),
        .b(b3),
        .tc(tc3) 
    );

endmodule
