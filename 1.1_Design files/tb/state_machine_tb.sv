`timescale 10ns/1ps

module state_machine_tb;

    logic clk = 0;
    logic rstn;
    logic start;
    logic stop;
    logic inc;
    logic cen;

    state_machine dut(.*);

    // Clock: 10ns period
    always #1 clk = ~clk;

    
    initial begin
	 
		  $dumpfile("dump.vcd");
		  $dumpvars;
		 
        
        rstn = 0;
        start = 0;
        stop = 0;
        inc = 0;

        #10; rstn = 1;
        
        // Start
        #10;start = 1;
        #10;start = 0;
        
        // Stop 
        #40; stop = 1;
        #10; stop = 0;
        
        // Increment
        #40; inc = 1;
        #10; inc = 0;
       
        // Start 
        #40; start = 1;
        #10; start = 0;
        
        // Reset
        #40; rstn = 0;
        #10; rstn = 1;
        
		  #20;
        $finish();
    end

endmodule
