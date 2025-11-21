module state_machine(
    input  logic clk,
    input  logic rstn,
    input  logic start,  
    input  logic stop,   
    input  logic inc,   
    output logic cen    
);

    typedef enum logic [1:0] {
        IDLE,       // Waiting until start
        RUN,        // Counting occurs
        PAUSE,      // Paused 
        INCREMENT   // Incrementing
    } state_t;

    state_t current_state, next_state;

    // State Sequencer 
    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Next State Decoder
    always_comb begin
        next_state = current_state;

        case (current_state)
            IDLE: begin
                if (start)
                    next_state = RUN;
            end

            RUN: begin
                if (stop)
                    next_state = PAUSE;
            end

            PAUSE: begin
                if (start)
                    next_state = RUN;
                else if (inc)
                    next_state = INCREMENT;
            end

            INCREMENT: begin
                next_state = PAUSE;
            end

            default: next_state = IDLE;
        endcase
    end

    // Output Decoder
    always_comb begin
        case (current_state)
            IDLE: cen = 0;
            RUN: cen = 1;
            PAUSE: cen = 0;
            INCREMENT: cen = 1;    
            default: cen = 0;
        endcase
    end

endmodule
