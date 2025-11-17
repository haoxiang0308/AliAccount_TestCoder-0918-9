const std = @import("std");

// Define a structure to store point information
const Point = struct {
    x: f64,
    y: f64,
    z: f64 = 0.0, // Optional z coordinate, default to 0

    // Function to create a new point
    pub fn init(x: f64, y: f64) Point {
        return Point{ .x = x, .y = y };
    }

    // Function to create a 3D point
    pub fn init3D(x: f64, y: f64, z: f64) Point {
        return Point{ .x = x, .y = y, .z = z };
    }

    // Function to calculate distance from origin
    pub fn distanceFromOrigin(self: Point) f64 {
        return @sqrt(self.x * self.x + self.y * self.y + self.z * self.z);
    }

    // Function to print point information
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d}, {d})\n", .{ self.x, self.y, self.z });
    }
};

// Main function to demonstrate the Point structure
pub fn main() !void {
    // Create a few points
    var point1 = Point.init(3.0, 4.0);
    var point2 = Point.init3D(1.0, 2.0, 3.0);
    
    // Print the points
    point1.print();
    point2.print();
    
    // Calculate distances
    std.debug.print("Distance of point1 from origin: {d}\n", .{point1.distanceFromOrigin()});
    std.debug.print("Distance of point2 from origin: {d}\n", .{point2.distanceFromOrigin()});
    
    // Write point data to a file with random name
    // Using a simple random approach by using current time as seed
    var prng = std.rand.DefaultPrng.init(@as(u64, @truncate(@as(u128, @intCast(std.time.milliTimestamp())))));
    const random_number = prng.random().intRangeAtMost(u32, 1000, 9999);
    const random_name = try std.fmt.allocPrint(std.heap.page_allocator, "point_data_{}.txt", .{random_number});
    
    var file = try std.fs.cwd().createFile(random_name, .{});
    defer file.close();
    
    try file.writeAll("Point Data:\n");
    try file.print("Point 1: x={d}, y={d}, z={d}\n", .{ point1.x, point1.y, point1.z });
    try file.print("Point 2: x={d}, y={d}, z={d}\n", .{ point2.x, point2.y, point2.z });
    try file.print("Distances from origin: {d}, {d}\n", .{ point1.distanceFromOrigin(), point2.distanceFromOrigin() });
    
    std.debug.print("Point data saved to file: {s}\n", .{random_name});
}