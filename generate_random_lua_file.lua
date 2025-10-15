-- Function to generate a random string for the filename
local function random_string(length)
    local result = ""
    math.randomseed(os.time()) -- Seed the random number generator
    
    for i = 1, length do
        -- Generate a random character (a-z, A-Z, 0-9)
        local rand_val = math.random(1, 62)
        if rand_val <= 26 then
            -- Lowercase letters a-z
            result = result .. string.char(96 + rand_val)
        elseif rand_val <= 52 then
            -- Uppercase letters A-Z
            result = result .. string.char(64 + rand_val - 26)
        else
            -- Digits 0-9
            result = result .. string.char(48 + rand_val - 52)
        end
    end
    
    return result
end

-- Student grades data
local student_grades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
local function calculate_average(grades)
    local total = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        total = total + student.grade
        count = count + 1
    end
    
    if count > 0 then
        return total / count
    else
        return 0
    end
end

-- Calculate the average
local average_grade = calculate_average(student_grades)

-- Generate a random filename
local random_filename = random_string(10) .. ".lua"

-- Open file for writing
local file = io.open(random_filename, "w")

if file then
    -- Write the Lua table to the file
    file:write("-- Student grades data\n")
    file:write("local student_data = {\n")
    file:write("    students = {\n")
    
    for i, student in ipairs(student_grades) do
        file:write("        {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n")
    end
    
    file:write("    },\n")
    file:write("    average = " .. string.format("%.2f", average_grade) .. "\n")
    file:write("}\n\n")
    
    file:write("-- Print the results\n")
    file:write("print(\"Student Grades:\")\n")
    file:write("for i, student in ipairs(student_data.students) do\n")
    file:write("    print(\"  \" .. student.name .. \": \" .. student.grade)\n")
    file:write("end\n\n")
    
    file:write("print(\"Average Grade: \" .. student_data.average)\n\n")
    
    file:write("return student_data\n")
    
    -- Close the file
    file:close()
    
    print("Data saved to: " .. random_filename)
else
    print("Error: Could not create file " .. random_filename)
end