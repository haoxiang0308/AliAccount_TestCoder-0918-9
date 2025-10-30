#!/usr/bin/env python3
"""
Script to save the API script to a randomly named .py file
"""

import random
import string
import os

# The API script content
api_script_content = '''#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def call_rest_api():
    # Example API - JSONPlaceholder (a fake REST API for testing)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print("API call successful!")
            print(f"Status Code: {response.status_code}")
            
            # Parse the JSON response
            data = response.json()
            print(f"Response data: {json.dumps(data, indent=2)}")
            
            # Generate a random filename
            random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".json"
            print(f"Saving response to: {random_filename}")
            
            # Save the response data to a file
            with open(random_filename, 'w') as file:
                json.dump(data, file, indent=2)
            
            print(f"Data saved successfully to {random_filename}")
            return data
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None
    except json.JSONDecodeError as e:
        print(f"An error occurred while parsing the JSON response: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + ".py"

# Write the script to the randomly named file
with open(random_filename, 'w') as file:
    file.write(api_script_content)

print(f"API script saved to randomly named file: {random_filename}")