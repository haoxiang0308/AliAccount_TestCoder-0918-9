// D Flip-Flop Module
module d_flip_flop(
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

// Testbench for D Flip-Flop
module dff_testbench;
  reg clk, reset, d;
  wire q, q_bar;
  
  // Instantiate the D flip-flop module
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Generate clock
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10 time units period
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    #10;
    
    // Release reset
    reset = 0;
    #10;
    
    // Test different input values
    d = 1; #10;
    d = 0; #10;
    d = 1; #10;
    d = 0; #10;
    
    // Test with reset
    reset = 1; #10;
    reset = 0; #10;
    
    // Continue testing
    d = 1; #10;
    d = 0; #10;
    
    $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time=%0t, CLK=%b, RESET=%b, D=%b, Q=%b, Q_BAR=%b", 
             $time, clk, reset, d, q, q_bar);
  end
endmodule