import requests
import json
import random
import string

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