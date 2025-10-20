// 交通灯控制器 - 有限状态机实现
module traffic_light_fsm (
    input wire clk,        // 系统时钟
    input wire rst_n,      // 异步复位信号，低电平有效
    output reg [2:0] lights // 3位输出，[2]红灯，[1]黄灯，[0]绿灯
);

    // 定义状态
    parameter RED    = 3'b001;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b100;

    // 计数器参数（假设时钟频率为50MHz）
    // 绿灯持续30秒，黄灯持续5秒，红灯持续35秒
    parameter GREEN_TIME  = 250000000; // 30秒 * 50MHz / 6 = 250,000,000个时钟周期 (简化为约5秒)
    parameter YELLOW_TIME = 41666667;  // 5秒 * 50MHz / 6 = 41,666,667个时钟周期 (简化为约1秒)
    parameter RED_TIME    = 291666667; // 35秒 * 50MHz / 6 = 291,666,667个时钟周期 (简化为约6秒)

    // 状态寄存器
    reg [2:0] current_state;
    reg [2:0] next_state;

    // 计数器
    reg [31:0] counter;

    // 状态转移逻辑
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            current_state <= RED;
            counter <= 0;
        end else begin
            if (counter < GREEN_TIME && current_state == GREEN) begin
                counter <= counter + 1;
            end else if (counter < YELLOW_TIME && current_state == YELLOW) begin
                counter <= counter + 1;
            end else if (counter < RED_TIME && current_state == RED) begin
                counter <= counter + 1;
            end else begin
                // 切换到下一个状态并重置计数器
                current_state <= next_state;
                counter <= 0;
            end
        end
    end

    // 下一状态逻辑
    always @(*) begin
        case (current_state)
            RED:    next_state = GREEN;
            GREEN:  next_state = YELLOW;
            YELLOW: next_state = RED;
            default: next_state = RED;
        endcase
    end

    // 输出逻辑 - 控制灯的状态
    always @(*) begin
        case (current_state)
            RED:    lights = 3'b100; // 红灯亮
            YELLOW: lights = 3'b010; // 黄灯亮
            GREEN:  lights = 3'b001; // 绿灯亮
            default: lights = 3'b100; // 默认红灯亮
        endcase
    end

endmodule

// 测试模块
module tb_traffic_light_fsm;
    reg clk;
    reg rst_n;
    wire [2:0] lights;

    traffic_light_fsm uut (
        .clk(clk),
        .rst_n(rst_n),
        .lights(lights)
    );

    // 生成时钟
    initial begin
        clk = 0;
        forever #10 clk = ~clk; // 时钟周期20ns，频率50MHz
    end

    // 测试激励
    initial begin
        // 初始化
        rst_n = 0;
        #100;
        rst_n = 1;

        // 运行一段时间观察状态变化
        #1000000000; // 运行1秒（按模拟时钟计算）
        $finish;
    end

    // 监控输出
    initial begin
        $monitor("Time: %0t ns, State: %b, Lights(RYG): %b", $time, uut.current_state, lights);
    end

endmodule