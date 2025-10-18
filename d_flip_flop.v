// Модуль D-триггера
`timescale 1ns / 1ps

module d_flip_flop(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Инвертированный выход
  assign q_bar = ~q;

  // Процесс срабатывания по фронту тактового сигнала
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Сброс в 0 при активном сигнале reset
    else
      q <= d;  // Запоминание значения D на фронте тактового сигнала
  end

endmodule