-- Script to generate a random named .lua file with student grades and average

-- Function to generate a random string
local function randomString(length)
    local result = {}
    for i = 1, length do
        -- Generate random character (a-z, A-Z, 0-9)
        local r = math.random(1, 62)
        if r <= 26 then
            result[i] = string.char(96 + r) -- a-z
        elseif r <= 52 then
            result[i] = string.char(64 + r - 26) -- A-Z
        else
            result[i] = string.char(48 + r - 52) -- 0-9
        end
    end
    return table.concat(result)
end

-- Student grades table
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculateAverage(grades)
    local sum = 0
    local count = 0
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Calculate the average grade
local averageGrade = calculateAverage(studentGrades)

-- Generate a random filename
local randomName = randomString(10) .. ".lua"
print("Generated random filename: " .. randomName)

-- Create and write to the random named file
local file = io.open(randomName, "w")
if file then
    file:write("-- Student grades and average calculated on " .. os.date() .. "\n")
    file:write("local studentGrades = {\n")
    for i, student in ipairs(studentGrades) do
        file:write("    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    file:write("}\n\n")
    file:write("-- Average grade: " .. string.format("%.2f", averageGrade) .. "\n")
    file:write("local averageGrade = " .. string.format("%.2f", averageGrade) .. "\n\n")
    file:write("return {\n")
    file:write("    grades = studentGrades,\n")
    file:write("    average = averageGrade\n")
    file:write("}\n")
    file:close()
    print("Successfully wrote student grades and average to " .. randomName)
else
    print("Error: Could not create file " .. randomName)
end