// Модуль D-триггера
module dff(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Инвертируем q для получения q_bar
  assign q_bar = ~q;

  // Процесс срабатывания по фронту тактового сигнала
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Сброс в 0 при активном сигнале reset
    else
      q <= d;  // Сохраняем значение d
  end

endmodule