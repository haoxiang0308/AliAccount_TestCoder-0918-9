struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
}

// Example usage:
let point = Point(x: 10.5, y: 20.3)
print("Point coordinates: (\(point.x), \(point.y))")