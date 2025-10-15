// Traffic Light Controller using Finite State Machine
// Controls traffic lights for main road and side road
// States: Main Green (30s), Main Yellow (5s), Side Green (30s), Side Yellow (5s)

module traffic_light_fsm (
    input clk,
    input reset,
    output reg [2:0] main_light,    // 3-bit: Red, Yellow, Green
    output reg [2:0] side_light     // 3-bit: Red, Yellow, Green
);

// State definitions
parameter MAIN_GREEN = 3'b001;
parameter MAIN_YELLOW = 3'b010;
parameter SIDE_GREEN = 3'b100;
parameter SIDE_YELLOW = 3'b101;

// Internal signals
reg [2:0] current_state, next_state;
reg [25:0] counter;  // Counter for timing (assuming 1Hz clock or prescaled)

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= MAIN_GREEN;
        counter <= 26'd0;
    end else begin
        if (counter < 26'd30) begin  // Stay in current state for time duration
            counter <= counter + 1;
        end else begin
            current_state <= next_state;
            counter <= 26'd0;
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        MAIN_GREEN: 
            if (counter == 26'd29)  // 30 clock cycles (30 seconds if 1Hz)
                next_state = MAIN_YELLOW;
            else
                next_state = MAIN_GREEN;
                
        MAIN_YELLOW:
            if (counter == 26'd4)   // 5 clock cycles (5 seconds if 1Hz)
                next_state = SIDE_GREEN;
            else
                next_state = MAIN_YELLOW;
                
        SIDE_GREEN:
            if (counter == 26'd29)  // 30 clock cycles (30 seconds if 1Hz)
                next_state = SIDE_YELLOW;
            else
                next_state = SIDE_GREEN;
                
        SIDE_YELLOW:
            if (counter == 26'd4)   // 5 clock cycles (5 seconds if 1Hz)
                next_state = MAIN_GREEN;
            else
                next_state = SIDE_YELLOW;
                
        default: next_state = MAIN_GREEN;
    endcase
end

// Output logic
always @(*) begin
    case (current_state)
        MAIN_GREEN: begin
            main_light = 3'b001;  // Green on
            side_light = 3'b100;  // Red on
        end
        MAIN_YELLOW: begin
            main_light = 3'b010;  // Yellow on
            side_light = 3'b100;  // Red on
        end
        SIDE_GREEN: begin
            main_light = 3'b100;  // Red on
            side_light = 3'b001;  // Green on
        end
        SIDE_YELLOW: begin
            main_light = 3'b100;  // Red on
            side_light = 3'b010;  // Yellow on
        end
        default: begin
            main_light = 3'b100;  // Red on
            side_light = 3'b100;  // Red on
        end
    endcase
end

endmodule