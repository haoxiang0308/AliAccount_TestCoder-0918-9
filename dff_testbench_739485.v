// Testbench for D-Flip-Flop
module dff_testbench;
  
  // Define inputs and outputs
  reg D, CLK, RST;
  wire Q, Q_N;
  
  // Instantiate the D-Flip-Flop module
  dff uut (
    .D(D),
    .CLK(CLK),
    .RST(RST),
    .Q(Q),
    .Q_N(Q_N)
  );
  
  // Clock generation - 10 time units period
  initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;  // Toggle clock every 5 time units
  end
  
  // Test stimulus
  initial begin
    // Initialize signals
    D = 0;
    RST = 1;
    
    // Reset the flip-flop
    #10;
    RST = 0;
    
    // Test different input combinations
    #10;
    D = 1;
    #20;
    D = 0;
    #20;
    D = 1;
    #20;
    D = 0;
    
    // Test reset functionality
    #10;
    RST = 1;
    #10;
    RST = 0;
    
    // Continue with more tests
    D = 1;
    #20;
    D = 0;
    #20;
    
    // End simulation
    #20;
    $finish;
  end
  
  // Monitor output
  initial begin
    $monitor("Time=%0t, D=%b, CLK=%b, RST=%b, Q=%b, Q_N=%b", $time, D, CLK, RST, Q, Q_N);
  end
  
endmodule