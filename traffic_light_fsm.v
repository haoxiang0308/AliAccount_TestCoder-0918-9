// Traffic Light Controller using Finite State Machine
// Controls traffic lights for main road and side road
// States: Main Green (30s), Main Yellow (5s), Side Green (30s), Side Yellow (5s)

module traffic_light_fsm (
    input clk,
    input reset,
    output reg [2:0] main_light,    // Red=100, Yellow=010, Green=001
    output reg [2:0] side_light     // Red=100, Yellow=010, Green=001
);

    // Define states
    parameter MAIN_GREEN = 3'd0;     // Main road green, side road red
    parameter MAIN_YELLOW = 3'd1;    // Main road yellow, side road red
    parameter SIDE_GREEN = 3'd2;     // Main road red, side road green
    parameter SIDE_YELLOW = 3'd3;    // Main road red, side road yellow

    // Internal signals
    reg [2:0] current_state, next_state;
    reg [31:0] counter;              // Counter for timing
    parameter MAIN_GREEN_TIME = 30;  // 30 seconds for main green
    parameter YELLOW_TIME = 5;       // 5 seconds for yellow
    parameter SIDE_GREEN_TIME = 30;  // 30 seconds for side green

    // Clock divider to create 1-second pulses
    reg [25:0] clk_divider;
    wire one_second_pulse;
    
    assign one_second_pulse = (clk_divider == 25'd25000000); // Assuming 25MHz clock
    
    always @(posedge clk) begin
        if(one_second_pulse) begin
            clk_divider <= 26'd0;
        end else begin
            clk_divider <= clk_divider + 1;
        end
    end

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= MAIN_GREEN;
            counter <= 32'd0;
        end else begin
            current_state <= next_state;
            if (one_second_pulse) begin
                if (current_state == MAIN_GREEN) begin
                    if (counter < MAIN_GREEN_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                    end
                end else if (current_state == MAIN_YELLOW) begin
                    if (counter < YELLOW_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                    end
                end else if (current_state == SIDE_GREEN) begin
                    if (counter < SIDE_GREEN_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                    end
                end else if (current_state == SIDE_YELLOW) begin
                    if (counter < YELLOW_TIME - 1) begin
                        counter <= counter + 1;
                    end else begin
                        counter <= 0;
                    end
                end
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            MAIN_GREEN: begin
                if (counter >= MAIN_GREEN_TIME - 1) begin
                    next_state = MAIN_YELLOW;
                end else begin
                    next_state = MAIN_GREEN;
                end
            end
            MAIN_YELLOW: begin
                if (counter >= YELLOW_TIME - 1) begin
                    next_state = SIDE_GREEN;
                end else begin
                    next_state = MAIN_YELLOW;
                end
            end
            SIDE_GREEN: begin
                if (counter >= SIDE_GREEN_TIME - 1) begin
                    next_state = SIDE_YELLOW;
                end else begin
                    next_state = SIDE_GREEN;
                end
            end
            SIDE_YELLOW: begin
                if (counter >= YELLOW_TIME - 1) begin
                    next_state = MAIN_GREEN;
                end else begin
                    next_state = SIDE_YELLOW;
                end
            end
            default: next_state = MAIN_GREEN;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            MAIN_GREEN: begin
                main_light = 3'b001;  // Green
                side_light = 3'b100;  // Red
            end
            MAIN_YELLOW: begin
                main_light = 3'b010;  // Yellow
                side_light = 3'b100;  // Red
            end
            SIDE_GREEN: begin
                main_light = 3'b100;  // Red
                side_light = 3'b001;  // Green
            end
            SIDE_YELLOW: begin
                main_light = 3'b100;  // Red
                side_light = 3'b010;  // Yellow
            end
            default: begin
                main_light = 3'b100;  // Red
                side_light = 3'b100;  // Red
            end
        endcase
    end

endmodule