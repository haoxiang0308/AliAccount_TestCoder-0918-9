import os
import random
import string
import shutil

def generate_random_vba_filename():
    # Generate a random name with 10 random characters
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}.vba"

# Copy the VBA macro file with a random name
source_file = "format_macro.bas"
random_filename = generate_random_vba_filename()

# Copy the file with the new random name
shutil.copy(source_file, random_filename)

print(f"VBA macro saved to: {random_filename}")