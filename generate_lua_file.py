import random
import string
import os

def generate_random_filename(ext=".lua"):
    """Generate a random filename with the given extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return f"{random_name}{ext}"

def create_student_grades_lua():
    # Student data
    students = [
        {"name": "Alice", "grade": 85},
        {"name": "Bob", "grade": 92},
        {"name": "Charlie", "grade": 78},
        {"name": "Diana", "grade": 96},
        {"name": "Eve", "grade": 88}
    ]
    
    # Calculate average
    total = sum(student["grade"] for student in students)
    average = total / len(students)
    
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Create Lua file content
    lua_content = f"""-- Lua table to store student grades
local student_grades = {{
{',\n'.join([f'    {{name = "{s["name"]}", grade = {s["grade"]}}}' for s in students])}
}}

-- Calculate average grade
local total = 0
for i, student in ipairs(student_grades) do
    total = total + student.grade
end

local average = total / #student_grades

print("Student Grades:")
for i, student in ipairs(student_grades) do
    print(student.name .. ": " .. student.grade)
end

print("\\nAverage Grade: " .. string.format("%.2f", average))

return {{
    students = student_grades,
    average = average
}}
"""
    
    # Write to the random-named Lua file
    filepath = os.path.join("/workspace", random_filename)
    with open(filepath, 'w') as f:
        f.write(lua_content)
    
    print(f"Created Lua file with student grades: {filepath}")
    print(f"Student Grades:")
    for student in students:
        print(f"  {student['name']}: {student['grade']}")
    print(f"\nAverage Grade: {average:.2f}")
    
    return filepath

if __name__ == "__main__":
    created_file = create_student_grades_lua()