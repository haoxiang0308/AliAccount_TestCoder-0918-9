// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32,
};

// Экземпляр структуры точки
const point = Point{
    .x = 12.3,
    .y = 45.6,
    .z = 78.9,
};

const std = @import("std");

// Функция для сохранения информации о точке в файл
pub fn savePointToFile() !void {
    // Генерация случайного имени файла
    var seed: u64 = undefined;
    try std.posix.getrandom(std.mem.asBytes(&seed));
    var prng = std.rand.DefaultPrng.init(seed);
    const random_num = prng.random().int(u32);
    const file_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{d}.txt", .{random_num});
    defer std.heap.page_allocator.free(file_name);
    
    const file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    try file.writer().print("Point coordinates:\n", .{});
    try file.writer().print("x: {d}\n", .{point.x});
    try file.writer().print("y: {d}\n", .{point.y});
    try file.writer().print("z: {d}\n", .{point.z});
    
    std.debug.print("Point data saved to file: {s}\n", .{file_name});
}