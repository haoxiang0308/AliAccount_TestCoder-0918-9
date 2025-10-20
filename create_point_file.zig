const std = @import("std");

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        std.debug.print("Point(x: {d}, y: {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    var point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var random_name: [16]u8 = undefined;
    const letters = "abcdefghijklmnopqrstuvwxyz";
    for (&random_name) |*byte| {
        byte.* = letters[@as(usize, @intCast(std.crypto.random.intRangeAtMost(u32, 0, letters.len - 1)))];
    }
    
    // Добавляем расширение .txt
    var file_name = try std.fmt.allocPrint(allocator, "{s}.txt", .{random_name[0..]});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(try std.fmt.allocPrint(allocator, "Point coordinates:\nx: {d}\ny: {d}\n", .{ point.x, point.y }));
    
    std.debug.print("Point data saved to file: {s}\n", .{file_name});
}