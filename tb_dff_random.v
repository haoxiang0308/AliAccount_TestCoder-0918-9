// Randomly named testbench for D flip-flop
module tb_dff_random;
  reg clk;
  reg rst;
  reg d;
  wire q;

  // Instantiate the D flip-flop module
  d_flip_flop dut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
  );

  // Generate clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // Test procedure
  initial begin
    // Initialize
    rst = 1;
    d = 0;
    #15;
    
    rst = 0;
    #5;
    
    // Test data changes
    d = 1; #20;
    d = 0; #20;
    d = 1; #20;
    d = 0; #20;
    
    // Test reset functionality
    rst = 1; #10;
    rst = 0; #10;
    
    // More data tests
    d = 1; #20;
    
    $finish;
  end

  // Monitor
  initial begin
    $monitor("Time=%0t, CLK=%b, RST=%b, D=%b, Q=%b", $time, clk, rst, d, q);
  end
endmodule