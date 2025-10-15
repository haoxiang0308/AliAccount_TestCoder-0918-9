// Testbench for D Flip-Flop
`timescale 1ns/1ps
module tb_d_flip_flop;
    reg clk;
    reg rst_n;
    reg d;
    wire q;

    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );

    // Clock generation: 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin
        // Initialize signals
        rst_n = 0;
        d = 0;
        #10;

        // De-assert reset
        rst_n = 1;
        #10;

        // Apply test vectors
        d = 1; #10;
        d = 0; #10;
        d = 1; #10;
        d = 1; #10; // Hold same value
        d = 0; #10;

        // Assert reset again
        rst_n = 0; #10;
        rst_n = 1; #10;

        // Apply more vectors after reset
        d = 1; #10;
        d = 0; #10;

        // Finish simulation
        #20 $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | RST_N: %b | D: %b | Q: %b", $time, rst_n, d, q);
    end

endmodule