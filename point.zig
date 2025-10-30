// Структура точки в 2D пространстве
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d:.2}, {d:.2})\n", .{ self.x, self.y });
    }
};

const std = @import("std");
const testing = std.testing;

// Пример использования структуры
pub fn main() void {
    const point = Point.init(3.0, 4.0);
    point.print();
    std.debug.print("Distance from origin: {d:.2}\n", .{point.distanceFromOrigin()});
}

// Тесты
test "create point and calculate distance" {
    const point = Point.init(3.0, 4.0);
    try testing.expectEqual(@as(f32, 5.0), point.distanceFromOrigin());
}