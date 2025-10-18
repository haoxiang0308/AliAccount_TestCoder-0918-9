#!/usr/bin/env python3
"""
A Python script that uses Requests to call a REST API
"""

import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api():
    """Call a REST API and return the response"""
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        print(f"Status Code: {response.status_code}")
        print(f"Response: {response.json()}")
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_to_random_file(content):
    """Save content to a randomly named .py file"""
    random_filename = generate_random_filename()
    
    with open(random_filename, 'w') as f:
        f.write("#!/usr/bin/env python3\n")
        f.write('"""\n')
        f.write("This file was generated with random content from a REST API call\n")
        f.write('"""\n\n')
        f.write("api_response = ")
        f.write(json.dumps(content, indent=2))
        f.write("\n\n")
        f.write("print('API Response saved to this file')\n")
        f.write("print(api_response)\n")
    
    print(f"Content saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # Call the REST API
    api_data = call_rest_api()
    
    if api_data:
        # Save the API response to a randomly named file
        random_file = save_to_random_file(api_data)
        print(f"Successfully saved API response to {random_file}")
    else:
        print("Failed to retrieve API data")