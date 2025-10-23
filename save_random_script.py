import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_api_script_to_random_file():
    """Save the API script to a randomly named .py file"""
    
    # The content of the API script
    api_script_content = '''import requests
import json

def call_rest_api():
    """
    Calls a REST API and prints the response
    """
    try:
        # Using JSONPlaceholder as a demo API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make the GET request
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            data = response.json()
            print("API Response:")
            print(json.dumps(data, indent=2))
            return data
        else:
            print(f"Error: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(api_script_content)
    
    print(f"API script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_api_script_to_random_file()