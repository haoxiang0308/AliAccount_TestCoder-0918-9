// D Flip-Flop module
`timescale 1ns/1ps

module d_flip_flop (
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Q_bar is just the inverse of Q
  assign q_bar = ~q;

  // Main functionality: positive edge triggered D flip-flop with async reset
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset Q to 0
    else
      q <= d;  // Store D value at positive clock edge
  end

endmodule