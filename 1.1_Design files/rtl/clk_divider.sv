

module clk_divider (
    input  logic clk_in, // 100 MHz input clock
    input  logic rstn,   
    output logic clk    // 1 kHz output clock
);

    // As 100 MHz / 1 kHz = 100,000 cycles, we need to toggle clk every 50,000 cycles
	 //localparam integer TOGGLE_COUNT = 50_000; 
	 
	 localparam integer TOGGLE_COUNT = 10; // for simulation purposes only. TOGGLE_COUNT should be 50000
	 
    logic [16:0] counter; // 17 bits to count up to 99,999
    logic clk_out;

    always_ff @(posedge clk_in or negedge rstn) begin
        if (!rstn) begin
            counter <= 0;
            clk_out <= 0;
        end else begin
            counter <= counter + 1;

            if (counter == TOGGLE_COUNT-1) begin
                counter <= 0;     
                clk_out <= ~clk_out; 
            end
        end
    end

    
    assign clk = clk_out;

    always_ff @(posedge clk_in) begin
        if (counter == 0) begin
            $display("At time %0t, Counter reset. clk_out = %b", $time, clk_out);
        end
    end

endmodule
