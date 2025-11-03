-- Function to calculate the area of a circle
function circle_area(radius)
    if radius < 0 then
        error("Radius cannot be negative")
    end
    local pi = math.pi
    return pi * radius * radius
end

-- Example usage:
-- print(circle_area(5)) -- Would print the area of a circle with radius 5