// Testbench для D-триггера
// Модуль: d_flip_flop_tb

`timescale 1ns/1ps

module d_flip_flop_tb;

    // Сигналы
    reg clk;
    reg rst_n;
    reg d;
    wire q;
    wire q_n;

    // Экземпляр тестируемого модуля (предполагается наличие модуля d_flip_flop)
    d_flip_flop uut (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q),
        .q_n(q_n)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // Период 10нс
    end

    // Тестовая последовательность
    initial begin
        // Инициализация
        rst_n = 0;
        d = 0;
        
        #12;
        
        // Сброс
        rst_n = 1;
        
        // Тест 1: D = 0
        d = 0;
        #10;
        
        // Тест 2: D = 1
        d = 1;
        #10;
        
        // Тест 3: D = 0
        d = 0;
        #10;
        
        // Тест 4: D = 1
        d = 1;
        #10;
        
        // Тест с сбросом
        rst_n = 0;
        #10;
        
        rst_n = 1;
        d = 1;
        #10;
        
        // Завершение симуляции
        $display("Тестирование завершено");
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time=%0t | rst_n=%b | clk=%b | d=%b | q=%b | q_n=%b", 
                 $time, rst_n, clk, d, q, q_n);
    end

endmodule

// Модуль D-триггера (для полноты теста)
module d_flip_flop(
    input wire clk,
    input wire rst_n,
    input wire d,
    output reg q,
    output wire q_n
);

    assign q_n = ~q;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule
