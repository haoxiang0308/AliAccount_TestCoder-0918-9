-- Student grades data
local student_data = {
    students = {
        {name = "Alice", grade = 85},
        {name = "Bob", grade = 92},
        {name = "Charlie", grade = 78},
        {name = "Diana", grade = 96},
        {name = "Eve", grade = 88},
    },
    average = 87.80
}

-- Print the results
print("Student Grades:")
for i, student in ipairs(student_data.students) do
    print("  " .. student.name .. ": " .. student.grade)
end

print("Average Grade: " .. student_data.average)

return student_data
