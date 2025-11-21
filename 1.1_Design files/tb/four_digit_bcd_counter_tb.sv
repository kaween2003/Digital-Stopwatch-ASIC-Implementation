`timescale 10ns/1ps

module four_digit_bcd_counter_tb;

    logic clk = 0;
    logic rstn;
    logic cen;
    logic [3:0] b0, b1, b2, b3;

    four_digit_bcd_counter dut(.*);

    // Clock 
    always #1 clk = ~clk;

    
    initial begin
	 
		  $dumpfile("dump.vcd");
		  $dumpvars;
        
        rstn = 0;   
        cen  = 0;

        #10; rstn = 1; 
				 cen = 1;

        #10000;

        $finish;
    end

endmodule
