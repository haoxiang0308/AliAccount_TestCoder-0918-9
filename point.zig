const std = @import("std");
const print = std.debug.print;
const File = std.fs.File;

// Define a structure to store point information
const Point = struct {
    x: f32,
    y: f32,
    
    // Method to create a new point
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Method to display point information
    pub fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Create a point instance
    var point = Point.init(3.5, 7.2);
    point.display();
    
    // Generate a random filename
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Create random filename
    var seed: u64 = @intCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var rand = prng.random();
    
    var random_filename = try std.fmt.allocPrint(allocator, "point_data_{d}.dat", .{rand.int(u32)});
    defer allocator.free(random_filename);
    
    // Write point data to file
    var file = try std.fs.cwd().createFile(random_filename, .{ .read = true });
    defer file.close();
    
    // Write the point data as binary
    try file.writeAll(std.mem.asBytes(&point));
    
    print("Point data saved to file: {s}\n", .{random_filename});
    
    // Verify by reading the data back
    var read_file = try std.fs.cwd().openFile(random_filename, .{});
    defer read_file.close();
    
    var read_point: Point = undefined;
    _ = try read_file.readAll(std.mem.asBytes(&read_point));
    
    print("Read back from file - ", .{});
    read_point.display();
}