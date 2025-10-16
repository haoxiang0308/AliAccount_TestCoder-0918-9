// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Простой пример использования структуры
pub fn main() void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Вывод информации о точке (для демонстрации)
    std.debug.print("Point: x={d}, y={d}\n", .{ point.x, point.y });
}

const std = @import("std");