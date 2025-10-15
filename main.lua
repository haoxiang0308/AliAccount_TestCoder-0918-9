-- Function to generate a random filename
local function generateRandomFilename()
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local filename = "grades_"
    
    for i = 1, 8 do
        local index = math.random(1, #chars)
        filename = filename .. chars:sub(index, index)
    end
    
    filename = filename .. ".lua"
    return filename
end

-- Lua table to store student grades
local studentGrades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Calculate average
local average = calculateAverage(studentGrades)

-- Print results
print("Student Grades:")
for name, grade in pairs(studentGrades) do
    print(name .. ": " .. grade)
end

print("\nAverage Grade: " .. string.format("%.2f", average))

-- Generate random filename
local randomFilename = generateRandomFilename()

-- Save the data to the randomly named file
local file = io.open(randomFilename, "w")
if file then
    file:write("-- Student grades data\n")
    file:write("local studentGrades = {\n")
    
    for name, grade in pairs(studentGrades) do
        file:write(string.format("    [\"%s\"] = %d,\n", name, grade))
    end
    
    file:write("}\n\n")
    file:write(string.format("local average = %.2f\n\n", average))
    
    file:write("-- Return the data\n")
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = average\n")
    file:write("}\n")
    
    file:close()
    
    print("\nData saved to: " .. randomFilename)
else
    print("Error: Could not create file " .. randomFilename)
end