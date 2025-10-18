const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.14, .y = 2.71 };
    
    // Открываем файл для записи с случайным именем
    const random_name = "point_data_12345.txt"; // В реальном приложении имя должно быть действительно случайным
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point coordinates: x = {}, y = {}", .{ point.x, point.y });
    
    std.debug.print("Point data saved to {s}\n", .{random_name});
}