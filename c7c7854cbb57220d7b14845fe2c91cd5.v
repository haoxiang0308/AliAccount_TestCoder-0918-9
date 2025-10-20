// Тестовая плата для D-триггера
`timescale 1ns / 1ps

module dff_testbench;
    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Инстанцирование тестируемого модуля (предполагается, что модуль d_flip_flop уже существует)
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Генерация тактового сигнала
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10 нс
    end

    // Основной процесс тестирования
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #10;
        reset = 0;
        
        // Тестирование различных значений D
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        d = 1;
        #10;
        d = 0;
        #10;
        
        // Проверка сброса
        reset = 1;
        #10;
        reset = 0;
        #10;
        
        // Еще несколько тестов
        d = 1;
        #10;
        d = 0;
        #20;
        
        // Завершение симуляции
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | CLK: %b RESET: %b D: %b Q: %b Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end
endmodule