// Файл для сохранения информации о точке в файл с случайным именем
const Point = struct {
    x: f32,
    y: f32,
    z: f32,
};

const std = @import("std");

// Функция для сохранения данных точки в файл
pub fn main() !void {
    // Создание точки
    const point = Point{
        .x = 15.75,
        .y = 23.40,
        .z = 8.95,
    };
    
    // Генерация случайного имени файла
    var seed: u64 = undefined;
    try std.posix.getrandom(std.mem.asBytes(&seed));
    var prng = std.rand.DefaultPrng.init(seed);
    const random_num = prng.random().int(u32);
    const file_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_output_{d}.txt", .{random_num});
    defer std.heap.page_allocator.free(file_name);
    
    // Создание и запись в файл
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    try file.writer().print("Point coordinates:\n", .{});
    try file.writer().print("x: {d}\n", .{point.x});
    try file.writer().print("y: {d}\n", .{point.y});
    try file.writer().print("z: {d}\n", .{point.z});
    
    std.debug.print("Point data saved to file: {s}\n", .{file_name});
}