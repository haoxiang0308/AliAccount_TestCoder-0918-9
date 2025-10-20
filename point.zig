// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

const std = @import("std");

pub fn main() void {
    // Создаем экземпляр структуры точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Выводим информацию о точке
    point.display();
    
    // Сохраняем точку в файл со случайным именем
    const random_name = generateRandomFileName();
    const file = std.fs.cwd().createFile(random_name, .{}) catch |err| {
        std.debug.print("Error creating file: {any}\n", .{err});
        return;
    };
    defer file.close();
    
    // Записываем данные точки в файл
    const writer = file.writer();
    writer.print("Point coordinates: x={d}, y={d}\n", .{ point.x, point.y }) catch |err| {
        std.debug.print("Error writing to file: {any}\n", .{err});
        return;
    };
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}

// Функция для генерации случайного имени файла
fn generateRandomFileName() []const u8 {
    const allocator = std.heap.page_allocator;
    var buf: [16]u8 = undefined;
    var i: usize = 0;
    while (i < buf.len) : (i += 1) {
        buf[i] = std.ascii.lowercase[@as(usize, @intFromFloat(@mod(std.math.sin(@as(f32, @floatFromInt(i + 1)) * 10000), 1) * 26))];
    }
    buf[buf.len - 1] = 0; // null terminator для C-строки
    
    // Возвращаем имя файла с расширением .txt
    const filename = std.fmt.allocPrint(allocator, "point_data_{}.txt", .{std.mem.span(&buf)}) catch {
        return "point_data.txt"; // fallback имя
    };
    
    return filename;
}