// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light, // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light  // East-West lights: [2]Red, [1]Yellow, [0]Green
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,   // North-South Green, East-West Red
          NS_YELLOW = 3'b010,  // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,   // North-South Red, East-West Green
          EW_YELLOW = 3'b100;  // North-South Red, East-West Yellow

// Internal signals
reg [2:0] current_state, next_state;
reg [23:0] counter;  // 24-bit counter for timing delays
parameter NS_GREEN_TIME = 24'd5000000;  // 5M cycles (5 seconds at 1MHz)
parameter YELLOW_TIME = 24'd1000000;   // 1M cycles (1 second at 1MHz)
parameter EW_GREEN_TIME = 24'd5000000;  // 5M cycles (5 seconds at 1MHz)

// State register
always @(posedge clk or posedge reset) begin
    if (reset)
        current_state <= IDLE;
    else
        current_state <= next_state;
end

// Counter for timing delays
always @(posedge clk or posedge reset) begin
    if (reset)
        counter <= 24'd0;
    else if (current_state == next_state)  // Stay in same state
        counter <= counter + 1'b1;
    else  // State changed, reset counter
        counter <= 24'd0;
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: next_state = NS_GREEN;
        NS_GREEN: 
            if (counter >= NS_GREEN_TIME)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
        NS_YELLOW:
            if (counter >= YELLOW_TIME)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
        EW_GREEN:
            if (counter >= EW_GREEN_TIME)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
        EW_YELLOW:
            if (counter >= YELLOW_TIME)
                next_state = NS_GREEN;
            else
                next_state = EW_YELLOW;
        default: next_state = IDLE;
    endcase
end

// Output logic - set light values based on current state
always @(*) begin
    case (current_state)
        IDLE: begin
            ns_light = 3'b100;  // NS Red
            ew_light = 3'b100;  // EW Red
        end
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
            ns_light = 3'b100;  // NS Red
            ew_light = 3'b100;  // EW Red
        end
    endcase
end

endmodule

// Testbench for Traffic Light Controller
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
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (100MHz for simulation)
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light, NS_State, EW_State");
        $monitor("%0t, %b, %b, %s, %s", 
                 $time, 
                 ns_light, 
                 ew_light,
                 ns_light[2] ? "Red" : ns_light[1] ? "Yellow" : "Green",
                 ew_light[2] ? "Red" : ew_light[1] ? "Yellow" : "Green");
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see the state transitions
        #150000000;  // Run for ~150M time units
        
        $finish;
    end
endmodule