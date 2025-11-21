`timescale 10ns/1ps

module seven_seg_display_controller_tb;

    logic clk = 0 , rstn, display_en, dec_en;
    logic [3:0] b0, b1, b2, b3;

    logic [6:0] seg;
    logic [3:0] digit_en;


    seven_seg_display_controller uut(
		  .clk(clk),
        .rstn(rstn),
        .b0(b0),
        .b1(b1),
        .b2(b2),
        .b3(b3),
        .seg(seg),
        .digit_en(digit_en),
		  .display_en(display_en),
		  .dec_en(dec_en)
	 );

    //clock
    always #5 clk = ~clk; 

    
    initial begin
		  $dumpfile("dump.vcd");
		  $dumpvars;
        
        rstn = 0;
        b0 = 4'd0;
        b1 = 4'd1;
        b2 = 4'd2;
        b3 = 4'd3;
		  display_en = 1;

        
        #20; rstn = 1;  

        #100;
		  
        b0 = 4'd1;
        b1 = 4'd2;
        b2 = 4'd3;
        b3 = 4'd4;

        #100;
		  
		  b0 = 4'd9;
        b1 = 4'd5;
        b2 = 4'd6;
        b3 = 4'd7;

        
        #100;
		  
        b0 = 4'd2;
        b1 = 4'd9;
        b2 = 4'd8;
        b3 = 4'd1;

        #200;

        $finish;
    end


endmodule
