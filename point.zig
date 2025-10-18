// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для сериализации точки в строку
    pub fn toString(self: Point) [64]u8 {
        var buffer: [64]u8 = undefined;
        _ = std.fmt.bufPrint(&buffer, "Point(x: {}, y: {})", .{ self.x, self.y }) catch {
            return buffer;
        };
        return buffer;
    }
};

pub fn main() !void {
    // Создание экземпляра точки
    const my_point = Point{
        .x = 3.14,
        .y = 2.71,
    };
    
    // Генерация случайного имени файла
    var random_name: [16]u8 = undefined;
    var i: usize = 0;
    while (i < 16) : (i += 1) {
        // Используем простой генератор псевдослучайных чисел
        random_name[i] = @truncate('a' + @as(u8, @intCast(i * 7 % 26)));
    }
    
    // Добавляем расширение .txt
    var filename: [32]u8 = undefined;
    var len = try std.fmt.bufPrint(&filename, "point_{}.txt", .{std.fmt.fmtSliceHexLower(&random_name[0..8])});
    
    // Создаем файл и записываем информацию о точке
    const file = try std.fs.cwd().createFile(filename[0..len], .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writeAll(my_point.toString()[0..std.mem.len(my_point.toString())]);
    
    std.debug.print("Point data saved to file: {s}\n", .{filename[0..len]});
}

const std = @import("std");