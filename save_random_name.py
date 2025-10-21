#!/usr/bin/env python3
"""
Script to save the API call script to a randomly named .py file
"""
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_api_script_to_random_file():
    # The content of our API call script
    api_script_content = '''#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""
import requests
import json

def call_rest_api():
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API call
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(api_script_content)
    
    print(f"API script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_api_script_to_random_file()