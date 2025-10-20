import os
import random
import string
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_macro_to_random_file():
    """Copy the macro to a randomly named .vba file"""
    # Source file
    source_file = "format_excel_macro.vba"
    
    # Generate random filename
    random_filename = generate_random_vba_filename()
    
    # Copy the file with the random name
    shutil.copy(source_file, random_filename)
    
    print(f"VBA macro copied to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    random_file = copy_macro_to_random_file()
    print(f"Successfully created {random_file} with the Excel formatting macro")