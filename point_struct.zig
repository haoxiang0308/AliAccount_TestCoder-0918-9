const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point(x: {d}, y: {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var random_name: [16]u8 = undefined;
    for (&random_name) |*byte| {
        byte.* = 'a' + @as(u8, @intCast(std.crypto.random.intRangeAtMost(u32, 0, 25)));
    }
    
    // Добавляем расширение .txt
    var file_name = try std.fmt.allocPrint(std.heap.page_allocator, "{s}.txt", .{random_name[0..]});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(std.heap.page_allocator, "Point coordinates:\nx: {d}\ny: {d}\n", .{ point.x, point.y }));
    
    print("Point data saved to file: {s}\n", .{file_name});
}