import requests
import json
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_api_script_content():
    """Return the content of the API script as a string"""
    return '''import requests
import json

def make_api_call():
    """
    Makes a GET request to a REST API and prints the response
    """
    # Example API - JSONPlaceholder (a fake online REST API)
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an exception for bad status codes
        
        print("API call successful!")
        print("Status code:", response.status_code)
        print("Response data:")
        print(json.dumps(response.json(), indent=2))
        
        return response.json()
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    data = make_api_call()
'''

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    full_path = os.path.join("/workspace", random_filename)
    
    # Get the API script content
    script_content = create_api_script_content()
    
    # Write the content to the randomly named file
    with open(full_path, 'w') as f:
        f.write(script_content)
    
    print(f"API script saved to: {full_path}")
    return full_path

if __name__ == "__main__":
    main()