// Testbench for D Flip-Flop
`timescale 1ns / 1ps

module dff_testbench;
    reg clk;
    reg rst;
    reg d;
    wire q;
    wire q_bar;

    // Instantiate the D Flip-Flop module
    // Assuming the DFF module is named 'dff' with inputs clk, rst, d and outputs q, q_bar
    // Modify the module name and port connections according to your actual DFF module
    dff uut (
        .clk(clk),
        .rst(rst),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clock every 5 time units
    end

    // Test stimulus
    initial begin
        // Initialize signals
        rst = 1;
        d = 0;
        #10;
        
        // Release reset
        rst = 0;
        #10;
        
        // Apply test vectors
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        d = 1;
        #20;
        
        d = 0;
        #20;
        
        // End simulation
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time=%0t ns, CLK=%b, RST=%b, D=%b, Q=%b, Q_bar=%b", $time, clk, rst, d, q, q_bar);
    end
endmodule