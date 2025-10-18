import random
import string
import os
from pathlib import Path

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_macro_to_random_vba():
    """Copy the macro from the .bas file to a randomly named .vba file"""
    # Read the macro content
    with open('/workspace/format_excel_macro.bas', 'r') as source_file:
        macro_content = source_file.read()
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the macro content to the new file
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(macro_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    copy_macro_to_random_vba()