const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

pub const Point = struct {
    x: f32,
    y: f32,
    
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    pub fn toString(self: Point) [64]u8 {
        var buffer: [64]u8 = undefined;
        _ = std.fmt.bufPrint(&buffer, "Point({d}, {d})", .{ self.x, self.y }) catch |err| {
            std.log.err("Error formatting point: {}", .{err});
            return buffer;
        };
        return buffer;
    }
};

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();
    
    // Создаем точку
    var point = Point.init(3.5, 7.2);
    
    try stdout.print("Created {s}\n", .{point.toString()});
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var random = prng.random();
    
    var filename_buffer: [20]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (filename_buffer) |*char| {
        char.* = alphabet[random.uintAtMost(usize, alphabet.len - 1)];
    }
    
    // Добавляем расширение .txt
    var filename: [25]u8 = undefined;
    const filename_len = try std.fmt.bufPrint(&filename, "{s}.txt", .{filename_buffer[0..]});
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(filename[0..filename_len], .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll("Point coordinates:\n");
    try file.print("X: {d}\n", .{point.x});
    try file.print("Y: {d}\n", .{point.y});
    
    try stdout.print("Point data saved to file: {s}\n", .{filename[0..filename_len]});
}