import random
import string
import os
import shutil

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_string}.vba"

def copy_macro_to_random_file():
    """Copy the existing macro to a randomly named .vba file"""
    source_file = "/workspace/format_excel_macro.vba"
    
    # Check if the source file exists
    if not os.path.exists(source_file):
        print(f"Source file {source_file} does not exist!")
        return
    
    # Generate a random filename
    random_filename = generate_random_vba_filename()
    destination_path = f"/workspace/{random_filename}"
    
    # Copy the file to the new random name
    shutil.copy2(source_file, destination_path)
    
    print(f"VBA macro copied to: {destination_path}")
    return destination_path

if __name__ == "__main__":
    copy_macro_to_random_file()