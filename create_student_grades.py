import random
import string

# Create a dictionary to store student grades (equivalent to Lua table)
student_grades = {
    "Alice": 85,
    "Bob": 92,
    "Charlie": 78,
    "Diana": 96,
    "Eve": 88
}

def calculate_average(grades):
    """Calculate the average grade from the dictionary"""
    if len(grades) == 0:
        return 0
    return sum(grades.values()) / len(grades)

# Calculate average
average = calculate_average(student_grades)

# Print results
print("Student Grades:")
for name, grade in student_grades.items():
    print(f"{name}: {grade}")

print(f"\nAverage Grade: {average:.2f}")

# Generate a random filename
def generate_random_filename():
    """Generate a random filename with 'grades_' prefix and '.lua' extension"""
    random_chars = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"grades_{random_chars}.lua"

random_filename = generate_random_filename()

# Write the data to the randomly named Lua file
with open(random_filename, 'w') as file:
    file.write("-- Student grades data\n")
    file.write("local studentGrades = {\n")
    
    for name, grade in student_grades.items():
        file.write(f'    ["{name}"] = {grade},\n')
    
    file.write("}\n\n")
    file.write(f"local average = {average:.2f}\n\n")
    
    file.write("-- Return the data\n")
    file.write("return {\n")
    file.write("    grades = studentGrades,\n")
    file.write("    average = average\n")
    file.write("}\n")

print(f"\nData saved to: {random_filename}")