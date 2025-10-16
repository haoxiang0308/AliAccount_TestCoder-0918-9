import random
import string
import os
from datetime import datetime

def generate_random_filename():
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    
    # Add timestamp to make it more unique
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    
    # Create the filename with .vba extension
    filename = f"macro_{random_string}_{timestamp}.vba"
    
    return filename

def copy_vba_macro_to_random_file():
    # Read the original VBA macro
    with open('/workspace/format_excel_macro.vba', 'r') as original_file:
        vba_content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the VBA macro to the new file with random name
    with open(random_filepath, 'w') as new_file:
        new_file.write(vba_content)
    
    print(f"VBA macro saved to randomly named file: {random_filename}")
    return random_filepath

if __name__ == "__main__":
    random_filepath = copy_vba_macro_to_random_file()