#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(url):
    """
    Scrape page titles from a given URL
    
    Args:
        url (str): The URL to scrape titles from
    
    Returns:
        list: A list of page titles found on the page
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find all title tags
        titles = []
        title_tag = soup.find('title')
        if title_tag:
            titles.append(title_tag.get_text().strip())
        
        # Also find h1, h2, h3 tags which are often page titles/headers
        for tag_name in ['h1', 'h2', 'h3']:
            tags = soup.find_all(tag_name)
            for tag in tags:
                title_text = tag.get_text().strip()
                if title_text:
                    titles.append(title_text)
        
        return titles
        
    except requests.RequestException as e:
        print(f"Error fetching the URL: {e}")
        return []
    except Exception as e:
        print(f"An error occurred: {e}")
        return []

def generate_random_filename():
    """Generate a random Python filename"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

def main():
    # Example URL to scrape (you can change this)
    url = input("Enter the URL to scrape page titles from (or press Enter for example.com): ").strip()
    if not url:
        url = "https://example.com"
    
    print(f"Scraping page titles from: {url}")
    titles = scrape_page_titles(url)
    
    if titles:
        print(f"\nFound {len(titles)} title(s):")
        for i, title in enumerate(titles, 1):
            print(f"{i}. {title}")
    else:
        print("No titles found or error occurred.")
    
    # Save results to a file
    save_to_file = input("\nDo you want to save the results to a file? (y/n): ").lower().strip()
    if save_to_file == 'y':
        filename = generate_random_filename()
        with open(filename, 'w', encoding='utf-8') as f:
            f.write(f"# Page titles scraped from {url}\n\n")
            f.write("page_titles = [\n")
            for title in titles:
                f.write(f"    \"{title}\",\n")
            f.write("]\n")
        print(f"Results saved to {filename}")

if __name__ == "__main__":
    main()