import os
import random
import string

# Read the VBA macro content
with open('/workspace/format_excel_macro.bas', 'r') as f:
    vba_content = f.read()

# Generate a random filename with .vba extension
def generate_random_filename():
    letters = string.ascii_lowercase
    random_part = ''.join(random.choice(letters) for i in range(10))
    return f"macro_{random_part}.vba"

# Generate random filename
random_filename = generate_random_filename()
full_path = os.path.join('/workspace', random_filename)

# Write the VBA content to the randomly named file
with open(full_path, 'w') as f:
    f.write(vba_content)

print(f"VBA macro saved to: {full_path}")