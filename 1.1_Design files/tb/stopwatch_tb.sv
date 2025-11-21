
// for togglr count = 10 in clock divider module

`timescale 1us/1ps

module stopwatch_tb;

    logic clk_in;
    logic rstn;
    logic start;
    logic stop;
    logic inc;
    logic display_en;
	 
   
    logic [6:0] seg;
    logic [3:0] digit_en;
    logic dec_en;
	 

    stopwatch dut(.*);

    // Clock with 1 MHz (1us period)
    always #0.5 clk_in = ~clk_in; 

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars;
        
        clk_in = 0;
        rstn = 0;
        start = 0;
        stop = 0;
        inc = 0;
        display_en = 1;

        // Reset the system
        #100 rstn = 1;
  
        // Start the stopwatch
        #100 start = 1;
        #100 start = 0; 

		  #2000
        // Increment the counter
        #500 inc = 1;
        #100 inc = 0;
			
		  #2000
        // Stop the stopwatch
        #500 stop = 1;
        #100 stop = 0;

        // Turn off display and then back on
        #1000 display_en = 0;
        #200 display_en = 1;

        #1000 $finish;
    end

endmodule
