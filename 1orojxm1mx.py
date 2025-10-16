import requests
import json

def call_api_and_save():
    """
    Calls a REST API and prints the response.
    This example uses JSONPlaceholder API which is a free testing API.
    """
    try:
        # Example API call to get a list of posts
        response = requests.get('https://jsonplaceholder.typicode.com/posts')
        
        # Check if the request was successful
        if response.status_code == 200:
            data = response.json()
            print(f"Successfully retrieved {len(data)} posts from the API")
            print("First post:", json.dumps(data[0], indent=2))
        else:
            print(f"API call failed with status code: {response.status_code}")
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")

if __name__ == "__main__":
    call_api_and_save()