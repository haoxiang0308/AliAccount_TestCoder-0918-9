// Файл с информацией о точке с использованием структуры Point
const Point = struct {
    x: f32,
    y: f32,
};

// Экземпляр структуры точки с определенными значениями
const point_data = Point{
    .x = 5.7,
    .y = 9.1,
};

// Модуль для работы с файлами
const std = @import("std");

// Функция для сохранения данных точки в файл
pub fn savePointToFile() !void {
    // Генерация случайного имени файла (в реальном приложении)
    // Здесь используем фиксированное имя для демонстрации
    const file_name = "point_output_837492.txt";
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Запись информации о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.writer().print("x: {d}\n", .{point_data.x});
    try file.writer().print("y: {d}\n", .{point_data.y});
}

// Основная функция для запуска
pub fn main() !void {
    try savePointToFile();
    std.debug.print("Point data saved to file successfully!\n", .{});
}