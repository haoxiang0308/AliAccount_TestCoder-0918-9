import os
import random
import string

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.vba"

def copy_vba_macro():
    """Copy the VBA macro to a randomly named .vba file"""
    # Read the original VBA macro
    with open('/workspace/format_excel_macro.vba', 'r') as source_file:
        vba_content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    random_filepath = f'/workspace/{random_filename}'
    
    # Write the VBA content to the new file
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(vba_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    copy_vba_macro()