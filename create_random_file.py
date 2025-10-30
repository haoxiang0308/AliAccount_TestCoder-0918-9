import os
import random
import string
import shutil

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def copy_to_random_file(source_file, destination_dir="."):
    """Copy the source file to a randomly named file in the destination directory"""
    random_filename = create_random_filename()
    destination_path = os.path.join(destination_dir, random_filename)
    
    # Copy the file
    shutil.copy2(source_file, destination_path)
    print(f"File copied to: {destination_path}")
    return destination_path

if __name__ == "__main__":
    source_file = "api_script.py"
    if os.path.exists(source_file):
        random_file_path = copy_to_random_file(source_file)
        print(f"Successfully created {random_file_path} with the API script content.")
    else:
        print(f"Source file {source_file} does not exist.")