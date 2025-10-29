// Traffic Light Controller using Finite State Machine
// Controls traffic lights for a simple intersection
// States: Red (30s), Green (25s), Yellow (5s)

module traffic_light_controller (
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    output reg [2:0] ns_lights,  // North-South lights (Red, Yellow, Green)
    output reg [2:0] ew_lights   // East-West lights (Red, Yellow, Green)
);

    // Define states
    parameter IDLE = 3'b000;
    parameter NS_RED = 3'b001;      // NS red, EW red
    parameter NS_GREEN = 3'b010;    // NS green, EW red
    parameter NS_YELLOW = 3'b011;   // NS yellow, EW red
    parameter EW_GREEN = 3'b100;    // NS red, EW green
    parameter EW_YELLOW = 3'b101;   // NS red, EW yellow
    
    // Internal signals
    reg [2:0] current_state, next_state;
    reg [25:0] counter;             // 26-bit counter for timing (max ~67M counts)
    reg [25:0] counter_next;
    
    // Timing constants (assuming 1Hz clock for easy simulation, adjust as needed)
    // In a real system, these would be scaled for the actual clock frequency
    parameter T_RED = 26'd30;       // 30 seconds red
    parameter T_GREEN = 26'd25;     // 25 seconds green
    parameter T_YELLOW = 26'd5;     // 5 seconds yellow
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 0;
        end else begin
            current_state <= next_state;
            counter <= counter_next;
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (reset) next_state = IDLE;
                else next_state = NS_RED;
            
            NS_RED: 
                if (counter >= T_RED - 1) 
                    next_state = NS_GREEN;
                else 
                    next_state = NS_RED;
            
            NS_GREEN:
                if (counter >= T_GREEN - 1) 
                    next_state = NS_YELLOW;
                else 
                    next_state = NS_GREEN;
            
            NS_YELLOW:
                if (counter >= T_YELLOW - 1) 
                    next_state = EW_GREEN;
                else 
                    next_state = NS_YELLOW;
            
            EW_GREEN:
                if (counter >= T_GREEN - 1) 
                    next_state = EW_YELLOW;
                else 
                    next_state = EW_GREEN;
            
            EW_YELLOW:
                if (counter >= T_YELLOW - 1) 
                    next_state = NS_GREEN;  // Back to NS green
                else 
                    next_state = EW_YELLOW;
            
            default: next_state = IDLE;
        endcase
    end
    
    // Counter logic
    always @(*) begin
        case (current_state)
            IDLE: counter_next = 0;
            NS_RED: 
                if (counter >= T_RED - 1) counter_next = 0;
                else counter_next = counter + 1;
            NS_GREEN: 
                if (counter >= T_GREEN - 1) counter_next = 0;
                else counter_next = counter + 1;
            NS_YELLOW: 
                if (counter >= T_YELLOW - 1) counter_next = 0;
                else counter_next = counter + 1;
            EW_GREEN: 
                if (counter >= T_GREEN - 1) counter_next = 0;
                else counter_next = counter + 1;
            EW_YELLOW: 
                if (counter >= T_YELLOW - 1) counter_next = 0;
                else counter_next = counter + 1;
            default: counter_next = counter;
        endcase
    end
    
    // Output logic - set traffic lights based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_lights = 3'b100;  // NS: Red
                ew_lights = 3'b100;  // EW: Red
            end
            NS_RED: begin
                ns_lights = 3'b100;  // NS: Red
                ew_lights = 3'b100;  // EW: Red (during transition)
            end
            NS_GREEN: begin
                ns_lights = 3'b001;  // NS: Green
                ew_lights = 3'b100;  // EW: Red
            end
            NS_YELLOW: begin
                ns_lights = 3'b010;  // NS: Yellow
                ew_lights = 3'b100;  // EW: Red
            end
            EW_GREEN: begin
                ns_lights = 3'b100;  // NS: Red
                ew_lights = 3'b001;  // EW: Green
            end
            EW_YELLOW: begin
                ns_lights = 3'b100;  // NS: Red
                ew_lights = 3'b010;  // EW: Yellow
            end
            default: begin
                ns_lights = 3'b100;  // NS: Red
                ew_lights = 3'b100;  // EW: Red
            end
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] ns_lights;
    wire [2:0] ew_lights;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_lights(ns_lights),
        .ew_lights(ew_lights)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1KHz clock (for simulation purposes)
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #1000;
        reset = 0;
        
        // Run simulation for several cycles
        #1000000;  // Run for 1000 seconds of simulated time
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns | NS Lights: %b | EW Lights: %b | State: %d", 
                 $time, ns_lights, ew_lights, uut.current_state);
    end
    
endmodule