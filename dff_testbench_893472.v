// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module
    // Assuming the DFF module is named 'dff' with inputs clk, rst_n, d and output q
    dff uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Generate clock signal
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (200MHz clock)
    end

    // Test stimulus
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        
        // Reset the DFF
        #15;
        rst_n = 1;
        
        // Apply test vectors
        #10 d = 1;      // Set D to 1
        #20 d = 0;      // Set D to 0
        #20 d = 1;      // Set D to 1
        #20 d = 0;      // Set D to 0
        #20 d = 1;      // Set D to 1
        
        // Finish simulation
        #20 $finish;
    end

    // Monitor signals
    initial begin
        $monitor("Time: %0t | CLK: %b | RST_N: %b | D: %b | Q: %b", $time, clk, rst_n, d, q);
    end

endmodule