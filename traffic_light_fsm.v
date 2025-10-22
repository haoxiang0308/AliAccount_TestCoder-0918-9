// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - Red (for main road)
// - Red + Yellow (transition from red to green)
// - Green (for main road)
// - Yellow (transition from green to red)

module traffic_light_fsm (
    input wire clk,          // System clock
    input wire reset,        // Reset signal
    output reg [2:0] main_light,    // Main road light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] side_light     // Side road light: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states
    parameter RED_STATE      = 3'b000;
    parameter RED_YELLOW_STATE = 3'b001;
    parameter GREEN_STATE    = 3'b010;
    parameter YELLOW_STATE   = 3'b011;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for state duration
    reg [21:0] counter;  // 22-bit counter for timing
    parameter RED_TIME = 22'h17D7840;      // 25 seconds at 100MHz clock (250000000 cycles)
    parameter GREEN_TIME = 22'h17D7840;    // 25 seconds 
    parameter YELLOW_TIME = 22'h989680;    // 10 seconds (100000000 cycles)
    parameter RED_YELLOW_TIME = 22'h2DC6C0; // 3 seconds (30000000 cycles)
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 22'b0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 22'b0;  // Reset counter when changing states
            end else begin
                counter <= counter + 1;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                if (counter >= RED_TIME)
                    next_state = RED_YELLOW_STATE;
                else
                    next_state = RED_STATE;
            end
            
            RED_YELLOW_STATE: begin
                if (counter >= RED_YELLOW_TIME)
                    next_state = GREEN_STATE;
                else
                    next_state = RED_YELLOW_STATE;
            end
            
            GREEN_STATE: begin
                if (counter >= GREEN_TIME)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            
            YELLOW_STATE: begin
                if (counter >= YELLOW_TIME)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            
            default: next_state = RED_STATE;
        endcase
    end
    
    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            RED_STATE: begin
                // Main road red, side road green
                main_light = 3'b100;  // Red
                side_light = 3'b001;  // Green
            end
            
            RED_YELLOW_STATE: begin
                // Main road red+yellow (transition), side road red
                main_light = 3'b110;  // Red + Yellow
                side_light = 3'b100;  // Red
            end
            
            GREEN_STATE: begin
                // Main road green, side road red
                main_light = 3'b001;  // Green
                side_light = 3'b100;  // Red
            end
            
            YELLOW_STATE: begin
                // Main road yellow (transition), side road red
                main_light = 3'b010;  // Yellow
                side_light = 3'b100;  // Red
            end
            
            default: begin
                main_light = 3'b100;  // Red
                side_light = 3'b100;  // Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk, reset;
    wire [2:0] main_light, side_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end
    
    // Initialize and run simulation
    initial begin
        reset = 1;
        #100;
        reset = 0;
        
        // Run for 100 seconds of simulation time
        #100000000000;
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns | Main: R=%b Y=%b G=%b | Side: R=%b Y=%b G=%b | State: %s", 
                 $time,
                 main_light[2], main_light[1], main_light[0],
                 side_light[2], side_light[1], side_light[0],
                 current_state_string(uut.current_state));
    end
    
    // Helper function to convert state to string
    function [15:0] current_state_string;
        input [2:0] state;
        begin
            case (state)
                3'b000: current_state_string = "RED       ";
                3'b001: current_state_string = "RED_YELLOW";
                3'b010: current_state_string = "GREEN     ";
                3'b011: current_state_string = "YELLOW    ";
                default: current_state_string = "UNKNOWN   ";
            endcase
        end
    endfunction

endmodule