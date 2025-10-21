// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller for an intersection
// with North-South and East-West traffic flow

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    output reg [2:0] ns_light,  // North-South lights: [2]=RED, [1]=YELLOW, [0]=GREEN
    output reg [2:0] ew_light   // East-West lights: [2]=RED, [1]=YELLOW, [0]=GREEN
);

    // State definitions
    typedef enum reg [2:0] {
        STATE_IDLE = 3'b000,
        STATE_NS_GREEN = 3'b001,      // North-South has green light
        STATE_NS_YELLOW = 3'b010,     // North-South has yellow light
        STATE_EW_GREEN = 3'b011,      // East-West has green light
        STATE_EW_YELLOW = 3'b100      // East-West has yellow light
    } state_t;

    state_t current_state, next_state;

    // Timer for controlling state duration
    reg [23:0] counter;
    parameter NS_GREEN_TIME = 24'd5000000;  // NS Green duration
    parameter NS_YELLOW_TIME = 24'd1000000; // NS Yellow duration
    parameter EW_GREEN_TIME = 24'd5000000;  // EW Green duration
    parameter EW_YELLOW_TIME = 24'd1000000; // EW Yellow duration

    // State register - updates on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= STATE_IDLE;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            // Reset counter when changing states
            if (next_state != current_state) begin
                counter <= 24'd0;
            end else begin
                counter <= counter + 24'd1;
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            STATE_IDLE:
                next_state = reset ? STATE_IDLE : STATE_NS_GREEN;

            STATE_NS_GREEN:
                next_state = (counter >= NS_GREEN_TIME) ? STATE_NS_YELLOW : STATE_NS_GREEN;

            STATE_NS_YELLOW:
                next_state = (counter >= NS_YELLOW_TIME) ? STATE_EW_GREEN : STATE_NS_YELLOW;

            STATE_EW_GREEN:
                next_state = (counter >= EW_GREEN_TIME) ? STATE_EW_YELLOW : STATE_EW_GREEN;

            STATE_EW_YELLOW:
                next_state = (counter >= EW_YELLOW_TIME) ? STATE_NS_GREEN : STATE_EW_YELLOW;

            default:
                next_state = STATE_IDLE;
        endcase
    end

    // Output logic - set light states based on current state
    always_comb begin
        case (current_state)
            STATE_IDLE: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b100;  // EW: Red
            end

            STATE_NS_GREEN: begin
                ns_light = 3'b001;  // NS: Green
                ew_light = 3'b100;  // EW: Red
            end

            STATE_NS_YELLOW: begin
                ns_light = 3'b010;  // NS: Yellow
                ew_light = 3'b100;  // EW: Red
            end

            STATE_EW_GREEN: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b001;  // EW: Green
            end

            STATE_EW_YELLOW: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b010;  // EW: Yellow
            end

            default: begin
                ns_light = 3'b100;  // NS: Red (safe state)
                ew_light = 3'b100;  // EW: Red (safe state)
            end
        endcase
    end

endmodule

// Testbench module
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #25;
        reset = 0;

        // Run for multiple cycles
        #120000000;

        $finish;
    end

    // Monitor the outputs
    initial begin
        $monitor("Time: %0t | State: %s | NS: R=%b Y=%b G=%b | EW: R=%b Y=%b G=%b",
                 $time, current_state.name,
                 ns_light[2], ns_light[1], ns_light[0],
                 ew_light[2], ew_light[1], ew_light[0]);
    end

endmodule