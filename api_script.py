import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def save_script_with_random_name():
    """
    Function to save this script with a random name
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Read the current script content
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    # Write the content to a new file with random name
    with open(random_name, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved with random name: {random_name}")
    return random_name

if __name__ == "__main__":
    print("Calling REST API...")
    api_data = call_rest_api()
    
    print("\nSaving script with random name...")
    random_filename = save_script_with_random_name()