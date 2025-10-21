// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with RED, YELLOW, GREEN lights
// for both North-South and East-West directions

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // Reset signal (active high)
    output reg [2:0] ns_light,  // North-South light: [2]=RED, [1]=YELLOW, [0]=GREEN
    output reg [2:0] ew_light   // East-West light: [2]=RED, [1]=YELLOW, [0]=GREEN
);

    // Define states for the traffic light controller
    parameter IDLE = 3'b000;
    parameter NS_GREEN = 3'b001;      // North-South Green, East-West Red
    parameter NS_YELLOW = 3'b010;     // North-South Yellow, East-West Red
    parameter EW_GREEN = 3'b011;      // East-West Green, North-South Red
    parameter EW_YELLOW = 3'b100;     // East-West Yellow, North-South Red
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling light durations
    reg [23:0] timer;  // 24-bit timer for longer delays
    parameter NS_GREEN_TIME = 24'd5000000;  // Time for NS Green (adjust as needed)
    parameter NS_YELLOW_TIME = 24'd1000000; // Time for NS Yellow
    parameter EW_GREEN_TIME = 24'd5000000;  // Time for EW Green
    parameter EW_YELLOW_TIME = 24'd1000000; // Time for EW Yellow
    
    // State register: Update state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            // Update timer based on state
            if (next_state != current_state) begin
                timer <= 24'd0;  // Reset timer when state changes
            end else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end
    
    // Next state logic: Determine next state based on current state and timer
    always @(*) begin
        case (current_state)
            IDLE: 
                if (!reset) 
                    next_state = NS_GREEN;
                else 
                    next_state = IDLE;
                    
            NS_GREEN:
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
                    
            default: 
                next_state = IDLE;
        endcase
    end
    
    // Output logic: Set light values based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // NS: RED
                ew_light = 3'b100;  // EW: RED
            end
            
            NS_GREEN: begin
                ns_light = 3'b001;  // NS: GREEN
                ew_light = 3'b100;  // EW: RED
            end
            
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS: YELLOW
                ew_light = 3'b100;  // EW: RED
            end
            
            EW_GREEN: begin
                ns_light = 3'b100;  // NS: RED
                ew_light = 3'b001;  // EW: GREEN
            end
            
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS: RED
                ew_light = 3'b010;  // EW: YELLOW
            end
            
            default: begin
                ns_light = 3'b100;  // NS: RED (safe state)
                ew_light = 3'b100;  // EW: RED (safe state)
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #150000000;  // Run for a long time to see multiple cycles
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Light: %b (R=%b Y=%b G=%b) | EW Light: %b (R=%b Y=%b G=%b)", 
                 $time, 
                 ns_light, ns_light[2], ns_light[1], ns_light[0],
                 ew_light, ew_light[2], ew_light[1], ew_light[0]);
    end
    
endmodule