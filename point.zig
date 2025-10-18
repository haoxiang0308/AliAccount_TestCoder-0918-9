// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Используем стандартную библиотеку Zig
const std = @import("std");

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    // В реальной реализации на Zig для генерации случайных имен потребуется
    // более сложная логика или внешняя библиотека, но для демонстрации
    // используем фиксированное случайное имя
    const random_filename = "point_data_abc123xyz.zig";
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(random_filename, .{});
    defer file.close();
    
    // Форматируем и записываем данные точки в файл
    try file.writer().print("Point {{ .x = {:.1}, .y = {:.1} }}", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: {s}\n", .{random_filename});
    std.debug.print("Point coordinates: x = {d:.1}, y = {d:.1}\n", .{ point.x, point.y });
}