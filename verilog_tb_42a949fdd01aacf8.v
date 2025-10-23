// Тестовая плата для D-триггера
module dff_testbench;
    // Объявление сигналов
    reg clk;
    reg reset;
    reg d;
    wire q;
    wire q_not;

    // Инстанцирование тестируемого модуля (предполагается, что модуль d_flip_flop уже существует)
    d_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_not(q_not)
    );

    // Генерация тактового сигнала (период 10 единиц времени)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Инвертируем clk каждые 5 единиц времени (период 10)
    end

    // Основной процесс тестирования
    initial begin
        // Инициализация сигналов
        reset = 1;
        d = 0;
        
        // Сброс
        #15;  // Ждем несколько тактов
        reset = 0;
        
        // Тестирование различных значений на входе D
        #10;
        d = 1;
        #20;
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;
        
        // Проверка сброса
        reset = 1;
        #15;
        reset = 0;
        
        // Продолжение тестирования
        d = 1;
        #20;
        d = 0;
        #20;
        
        // Завершение симуляции
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | CLK: %b RESET: %b D: %b Q: %b Q_NOT: %b", $time, clk, reset, d, q, q_not);
    end
endmodule