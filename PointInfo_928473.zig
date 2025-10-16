// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    z: f32,
};

// Константа с информацией о точке
const point_info = Point{
    .x = 12.5,
    .y = 8.9,
    .z = 3.7,
};

// Вспомогательная функция для получения информации о точке
pub fn getPointInfo() Point {
    return point_info;
}

// Функция для вывода информации о точке
pub fn printPointInfo() void {
    const point = getPointInfo();
    std.debug.print("Point coordinates: x={d}, y={d}, z={d}\n", .{ point.x, point.y, point.z });
}

const std = @import("std");