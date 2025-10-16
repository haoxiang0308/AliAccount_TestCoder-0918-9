import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_script_to_random_file():
    """Read the API script and save it to a randomly named file"""
    # Read the original API script
    with open('/workspace/api_call_script.py', 'r') as source_file:
        script_content = source_file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = os.path.join('/workspace', random_filename)
    
    # Write the content to the new file
    with open(random_filepath, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Script saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    save_script_to_random_file()