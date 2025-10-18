// Это пример структуры точки на языке Zig
// Поскольку установка Zig в текущей среде затруднена, 
// я создаю файл с кодом Zig, который можно использовать в будущем

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Пример использования структуры
pub fn main() void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
    
    // Сохраняем точку в файл (упрощенный пример)
    const file = std.fs.cwd().createFile("random_point_data_12345.zig", .{}) catch unreachable;
    defer file.close();
    
    // Записываем координаты точки в файл
    file.writeAll("Point { .x = ") catch unreachable;
    // Замечание: для полной реализации потребуется сериализация
    // Это упрощенный пример для демонстрации структуры
    
    const std = @import("std");
}

// Альтернативная реализация с использованием стандартной библиотеки для работы с файлами
const std = @import("std");

pub fn savePointToFile(point: Point, filename: []const u8) !void {
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    var buf: [100]u8 = undefined;
    const content = try std.fmt.bufPrint(&buf, "Point {{ .x = {}, .y = {} }}", .{ point.x, point.y });
    try file.writeAll(content);
}