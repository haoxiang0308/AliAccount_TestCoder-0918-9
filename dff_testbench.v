// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;

  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;

  // Instantiate the D Flip-Flop module
  d_flip_flop dut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units
  end

  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Release reset
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Test with D = 0
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Test with D = 1
    d = 1;
    @(posedge clk);
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Test with D = 0 again
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Test with reset during operation
    reset = 1;
    @(posedge clk);
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Release reset again
    reset = 0;
    @(posedge clk);
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Continue with different D values
    d = 1;
    @(posedge clk);
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, Reset: %b, D: %b, Q: %b, Q_bar: %b", $time, reset, d, q, q_bar);
    
    // Finish simulation
    #20;
    $finish;
  end

  // Monitor all signals
  initial begin
    $monitor("Time: %0t ns, CLK: %b, Reset: %b, D: %b, Q: %b, Q_bar: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule