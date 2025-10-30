// Файл с экземпляром структуры точки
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

// Экземпляр структуры точки
const myPoint = Point.init(5.5, 7.2);

// Для демонстрации, добавим ещё несколько точек
const points = [_]Point{
    Point.init(1.0, 2.0),
    Point.init(3.0, 4.0),
    Point.init(5.5, 7.2),
    Point.init(-2.3, 8.1),
};
