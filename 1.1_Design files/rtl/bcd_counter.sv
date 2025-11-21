module bcd_counter (
    input  logic clk,
    input  logic rstn,
    input  logic cen,      
    output logic [3:0] b,
    output logic tc       // terminal count
);

    always_ff @(posedge clk or negedge rstn) begin
	 
        if (!rstn)
				b <= 4'd0;
				
        else if (cen) begin
		  
            if (b == 4'd9)
                b <= 4'd0;
					 
            else
                b <= b + 4'd1;
        end
    end

    assign tc = (b == 4'd9) && cen;
	 
endmodule