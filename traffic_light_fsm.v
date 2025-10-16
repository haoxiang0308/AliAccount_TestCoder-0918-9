// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with 3 states:
// - RED (for one direction)
// - GREEN (for the other direction) 
// - YELLOW (transition state)

module traffic_light_fsm (
    input wire clk,          // System clock
    input wire reset,        // Reset signal (active high)
    output reg [2:0] ns_light, // North-South traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
    output reg [2:0] ew_light  // East-West traffic light (Red=3'b100, Yellow=3'b010, Green=3'b001)
);

    // Define states for the FSM
    typedef enum reg [2:0] {
        NS_GREEN  = 3'b000,  // North-South Green, East-West Red
        NS_YELLOW = 3'b001,  // North-South Yellow, East-West Red
        EW_GREEN  = 3'b010,  // North-South Red, East-West Green
        EW_YELLOW = 3'b011   // North-South Red, East-West Yellow
    } state_t;
    
    state_t current_state, next_state;
    
    // Counter for timing - assuming 1 second intervals with appropriate clock
    reg [23:0] counter;  // 24-bit counter for longer timing periods
    
    // Timing constants (in clock cycles)
    parameter NS_GREEN_TIME = 25'd50000000;  // 50 seconds for NS Green (assuming 1Hz effective rate)
    parameter NS_YELLOW_TIME = 25'd5000000;  // 5 seconds for NS Yellow
    parameter EW_GREEN_TIME = 25'd50000000;  // 50 seconds for EW Green
    parameter EW_YELLOW_TIME = 25'd5000000;  // 5 seconds for EW Yellow
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_GREEN;
            counter <= 24'd0;
        end else begin
            if (counter >= get_max_count(current_state)) begin
                current_state <= next_state;
                counter <= 24'd0;
            end else begin
                counter <= counter + 1;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            NS_GREEN:  next_state = NS_YELLOW;
            NS_YELLOW: next_state = EW_GREEN;
            EW_GREEN:  next_state = EW_YELLOW;
            EW_YELLOW: next_state = NS_GREEN;
            default:   next_state = NS_GREEN;
        endcase
    end
    
    // Output logic - determine light states based on current state
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // NS Green
                ew_light = 3'b100;  // EW Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS Yellow
                ew_light = 3'b100;  // EW Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b001;  // EW Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS Red
                ew_light = 3'b010;  // EW Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS Red (safe state)
                ew_light = 3'b100;  // EW Red (safe state)
            end
        endcase
    end
    
    // Function to get max count for each state
    function [23:0] get_max_count;
        input state_t state;
        begin
            case (state)
                NS_GREEN:  get_max_count = NS_GREEN_TIME[23:0] - 1;
                NS_YELLOW: get_max_count = NS_YELLOW_TIME[23:0] - 1;
                EW_GREEN:  get_max_count = EW_GREEN_TIME[23:0] - 1;
                EW_YELLOW: get_max_count = EW_YELLOW_TIME[23:0] - 1;
                default:   get_max_count = NS_GREEN_TIME[23:0] - 1;
            endcase
        end
    endfunction

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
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
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #1000;
        
        // Finish simulation
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Light: %b | EW Light: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 uut.current_state == uut.NS_GREEN  ? "NS_GREEN" :
                 uut.current_state == uut.NS_YELLOW ? "NS_YELLOW" :
                 uut.current_state == uut.EW_GREEN  ? "EW_GREEN" :
                 uut.current_state == uut.EW_YELLOW ? "EW_YELLOW" : "UNKNOWN");
    end
endmodule