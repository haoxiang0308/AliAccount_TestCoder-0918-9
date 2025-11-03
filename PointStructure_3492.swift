import Foundation

/// A structure representing a point with x and y coordinates
struct Point {
    var x: Double
    var y: Double
    
    /// Initializes a point with the given x and y coordinates
    init(x: Double = 0.0, y: Double = 0.0) {
        self.x = x
        self.y = y
    }
    
    /// Calculates the distance from this point to another point
    func distance(to other: Point) -> Double {
        let dx = self.x - other.x
        let dy = self.y - other.y
        return sqrt(dx * dx + dy * dy)
    }
    
    /// Returns a new point moved by the given offsets
    func offset(byX: Double, byY: Double) -> Point {
        return Point(x: x + byX, y: y + byY)
    }
}

// Example usage:
let origin = Point(x: 0, y: 0)
let pointA = Point(x: 3, y: 4)
print("Point A: (\(pointA.x), \(pointA.y))")
print("Distance from origin: \(pointA.distance(to: origin))")

let movedPoint = pointA.offset(byX: 2, byY: 3)
print("Moved point: (\(movedPoint.x), \(movedPoint.y))")