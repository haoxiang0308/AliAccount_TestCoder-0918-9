const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.getrandom(std.mem.asBytes(&seed));
        break :blk seed;
    });
    const random = prng.random();
    
    var filename_buffer: [20]u8 = undefined;
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    
    for (filename_buffer) |*byte| {
        byte.* = chars[random.intRangeAtMost(usize, 0, chars.len - 1)];
    }
    filename_buffer[19] = 0; // null terminator для C-строки
    
    // Добавляем расширение
    var filename: [24]u8 = undefined;
    @memcpy(filename[0..19], filename_buffer[0..19]);
    @memcpy(filename[19..24], ".txt\x00");
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(&filename, .{});
    defer file.close();
    
    // Записываем информацию о точке
    try file.writer().print("Point coordinates:\nx = {}\ny = {}\n", .{ point.x, point.y });
    
    std.debug.print("Point saved to file: {s}\n", .{filename[0..19] ++ ".txt"});
}

const std = @import("std");