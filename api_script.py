import requests
import json

def fetch_data_from_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an exception for bad status codes
        
        # Print the response
        print("Status Code:", response.status_code)
        print("Response JSON:", json.dumps(response.json(), indent=2))
        
        return response.json()
    
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    data = fetch_data_from_api()