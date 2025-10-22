import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def copy_api_script_to_random_file():
    """Read the api_script.py and save it to a randomly named .py file"""
    
    # Read the original API script
    with open('/workspace/api_script.py', 'r') as original_file:
        content = original_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_file_path = f"/workspace/{random_filename}"
    
    # Write the content to the new random filename
    with open(random_file_path, 'w') as random_file:
        random_file.write(content)
    
    print(f"API script saved to randomly named file: {random_file_path}")
    return random_file_path

if __name__ == "__main__":
    copy_api_script_to_random_file()