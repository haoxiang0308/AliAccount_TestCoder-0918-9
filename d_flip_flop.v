// D-триггер с асинхронным сбросом
`timescale 1ns / 1ps

module d_flip_flop(
    input clk,
    input reset,
    input d,
    output reg q,
    output q_bar
);

    // Прямой и инверсный выходы
    assign q_bar = ~q;

    // Срабатывание по положительному фронту тактового сигнала
    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;  // Асинхронный сброс
        else
            q <= d;  // Установка значения D на выход Q
    end

endmodule