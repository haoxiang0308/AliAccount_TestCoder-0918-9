// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with 3 lights: Red, Yellow, Green
// States: RED (30 cycles), GREEN (20 cycles), YELLOW (5 cycles)

module traffic_light_fsm (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] lights  // Output lights: [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light FSM
    typedef enum logic [1:0] {
        RED_STATE   = 2'b00,  // Red light (30 cycles)
        GREEN_STATE = 2'b01,  // Green light (20 cycles)
        YELLOW_STATE = 2'b10  // Yellow light (5 cycles)
    } state_t;
    
    state_t current_state, next_state;
    
    // Counter for timing each state
    reg [5:0] counter;  // 6-bit counter for timing (max 63 cycles)
    
    // Timing parameters
    parameter RED_TIME = 6'd30;      // Red light duration
    parameter GREEN_TIME = 6'd20;    // Green light duration  
    parameter YELLOW_TIME = 6'd5;    // Yellow light duration
    
    // State register - updates state on clock edge
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            counter <= 6'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                // Reset counter when state changes
                counter <= 6'd0;
            end else begin
                // Increment counter in same state
                counter <= counter + 6'd1;
            end
        end
    end
    
    // Next state logic - determines what state comes next based on current state and timer
    always_comb begin
        case (current_state)
            RED_STATE: begin
                if (counter >= RED_TIME - 1) 
                    next_state = GREEN_STATE;
                else
                    next_state = RED_STATE;
            end
            GREEN_STATE: begin
                if (counter >= GREEN_TIME - 1)
                    next_state = YELLOW_STATE;
                else
                    next_state = GREEN_STATE;
            end
            YELLOW_STATE: begin
                if (counter >= YELLOW_TIME - 1)
                    next_state = RED_STATE;
                else
                    next_state = YELLOW_STATE;
            end
            default: next_state = RED_STATE;  // Safety: always default to RED
        endcase
    end
    
    // Output logic - sets the light outputs based on current state
    always_comb begin
        case (current_state)
            RED_STATE:     lights = 3'b100;  // Red only
            GREEN_STATE:   lights = 3'b001;  // Green only
            YELLOW_STATE:  lights = 3'b010;  // Yellow only
            default:       lights = 3'b100;  // Default to Red
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end
    
    // Test sequence
    initial begin
        $display("Time, State, Lights(RYG)");
        $monitor("%0t, %b, %b", $time, uut.current_state, lights);
        
        reset = 1;
        #10;
        reset = 0;
        
        // Run for 120 time units to see multiple cycles
        #1200;
        
        $finish;
    end
endmodule