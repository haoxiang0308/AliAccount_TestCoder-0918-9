#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {e}"
    except Exception as e:
        return f"An error occurred: {e}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension.
    
    Args:
        extension (str): File extension (default is ".py")
        
    Returns:
        str: Random filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def main():
    """
    Main function to demonstrate the web scraping functionality.
    """
    print("Web Page Title Scraper")
    print("-" * 20)
    
    # Example URL - you can change this to any URL you want to scrape
    url = input("Enter the URL to scrape (or press Enter for example.com): ").strip()
    
    if not url:
        url = "https://example.com"
    
    title = scrape_page_title(url)
    print(f"\nTitle of {url}:")
    print(title)
    
    # Save the title to a file
    filename = generate_random_filename(".txt")
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(f"URL: {url}\n")
        f.write(f"Title: {title}\n")
    
    print(f"\nResults saved to: {filename}")

if __name__ == "__main__":
    main()