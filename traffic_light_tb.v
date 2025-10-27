// Testbench for Traffic Light Controller
`timescale 1ns/1ps

module traffic_light_tb();

    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] side_light;

    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );

    // Generate clock (25MHz)
    initial begin
        clk = 0;
        forever #20 clk = ~clk;  // 20ns period = 50MHz, but toggling gives 25MHz
    end

    // Test sequence
    initial begin
        $display("Time\tMain Light\tSide Light");
        $display("----\t----------\t----------");
        
        reset = 1;
        #100;
        reset = 0;
        
        // Run for 100 seconds worth of simulation
        #2000000;  // Run for a while to see state transitions
        
        // Display the state at various times
        @(posedge clk);
        $display("%0t\t%b\t\t%b", $time, main_light, side_light);
        
        repeat(1000) begin
            @(posedge clk);
            if(one_second_pulse()) begin
                $display("%0t\t%b\t\t%b", $time, main_light, side_light);
            end
        end
        
        #1000;
        $finish;
    end
    
    // Helper function to detect when one second has passed in simulation
    function one_second_pulse;
        input [63:0] time;
        begin
            one_second_pulse = ($time % 25000000 == 0) ? 1 : 0;
        end
    endfunction

endmodule