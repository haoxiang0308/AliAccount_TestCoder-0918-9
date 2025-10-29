// Testbench for D-FlipFlop
module dff_testbench;

    // D-FlipFlop inputs and outputs
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Instantiate the D-FlipFlop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Generate clock signal
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Clock period of 10 time units
    end

    // Apply test vectors
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test different input combinations
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Test with reset
        #10 reset = 1;
        #10 reset = 0;
        #10 d = 1;
        
        // End simulation
        #20 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule

// D-FlipFlop module (for reference/testing)
module d_flipflop (
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule