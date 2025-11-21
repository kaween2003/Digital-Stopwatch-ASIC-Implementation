// I have done the simulation for toggle count = 10



`timescale 1us/1ps

module clk_divider_tb;

    logic clk_in;
    logic rstn;
    logic clk;  // 1 kHz output clock


    clk_divider uut (
        .clk_in(clk_in),
        .rstn(rstn),
        .clk(clk)
    );

    // Clock with 100 MHz (10 ns period)
    always #0.5 clk_in = ~clk_in; 

    initial begin
        
        $dumpfile("clk_divider_dump.vcd");
        $dumpvars;

        clk_in = 0;
        rstn = 0;

  
        #20 rstn = 1;
        
        
        #2000;  
      
        $finish;
    end


endmodule
