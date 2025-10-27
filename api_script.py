#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API and save data.
This script fetches data from a public API and saves the response to a file.
"""

import requests
import json
import random
import string
from pathlib import Path


def generate_random_filename(extension=".json"):
    """Generate a random filename with the specified extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}{extension}"


def fetch_and_save_api_data():
    """Fetch data from a REST API and save it to a randomly named file."""
    # Using JSONPlaceholder API for demonstration
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        print("Making API request to:", api_url)
        response = requests.get(api_url)
        
        # Raise an exception for bad status codes
        response.raise_for_status()
        
        # Get the JSON data from the response
        data = response.json()
        
        # Generate a random filename
        random_filename = generate_random_filename(".json")
        
        # Save the data to the randomly named file
        with open(random_filename, 'w', encoding='utf-8') as file:
            json.dump(data, file, indent=2)
        
        print(f"Data successfully saved to {random_filename}")
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return random_filename
    
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None


if __name__ == "__main__":
    fetch_and_save_api_data()