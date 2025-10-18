// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

// Используем стандартную библиотеку Zig
const std = @import("std");

// Функция для генерации случайного суффикса для имени файла
fn generateRandomSuffix(allocator: std.mem.Allocator, buf: []u8) ![]u8 {
    const chars = "abcdefghijklmnopqrstuvwxyz0123456789";
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(buf)));
    var rand = prng.random();
    
    for (buf) |*b| {
        b.* = chars[rand.intRangeAtMost(usize, 0, chars.len - 1)];
    }
    
    return buf;
}

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Генерируем случайное имя файла
    var random_suffix_buf: [10]u8 = undefined;
    const random_suffix = try generateRandomSuffix(allocator, &random_suffix_buf);
    
    const random_filename = try std.fmt.allocPrint(allocator, "point_{}.zig", .{random_suffix});
    defer allocator.free(random_filename);
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(random_filename, .{});
    defer file.close();
    
    // Форматируем и записываем данные точки в файл
    try file.writer().print("Point {{ .x = {:.1}, .y = {:.1} }}", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: {s}\n", .{random_filename});
    std.debug.print("Point coordinates: x = {d:.1}, y = {d:.1}\n", .{ point.x, point.y });
}