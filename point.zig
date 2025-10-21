const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var buf: [16]u8 = undefined;
    _ = std.crypto.random.bytes(buf[0..8]);
    const filename = try std.fmt.bufPrint(&buf, "point_{}.dat", .{std.fmt.fmtSliceHexLower(buf[0..8])});
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Точка сохранена в файл: {s}\n", .{filename});
}