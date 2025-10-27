import os
import random
import string
import shutil

# Read the original VBA macro
with open('/workspace/format_excel_macro.vba', 'r') as f:
    vba_content = f.read()

# Generate a random filename with .vba extension
def generate_random_filename():
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.vba"

# Generate unique random filename
random_filename = generate_random_filename()
random_filepath = f"/workspace/{random_filename}"

# Ensure the filename is unique in case of collision
while os.path.exists(random_filepath):
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"

# Write the VBA content to the randomly named file
with open(random_filepath, 'w') as f:
    f.write(vba_content)

print(f"VBA macro saved to randomly named file: {random_filename}")