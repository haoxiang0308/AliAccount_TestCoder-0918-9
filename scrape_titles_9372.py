#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import random
import string

def scrape_page_title(url):
    """
    Scrapes the title of a webpage from the given URL.
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if not present
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
            
        # Send a GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrapes titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
    
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
        print(f"Title: {title}\n")
    return results

def main():
    """
    Main function to demonstrate the web scraper.
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs to scrape
    example_urls = [
        "https://www.python.org",
        "https://www.wikipedia.org",
        "https://www.github.com"
    ]
    
    print("Scraping example URLs:")
    results = scrape_multiple_pages(example_urls)
    
    print("\nSummary of Results:")
    print("-" * 30)
    for url, title in results.items():
        print(f"{url}: {title}")
    
    # Allow user to input a custom URL
    print("\nWould you like to scrape a custom URL? (Enter URL or 'q' to quit):")
    while True:
        user_input = input("> ")
        if user_input.lower() == 'q':
            break
        if user_input.strip():
            title = scrape_page_title(user_input)
            print(f"Title: {title}")
        print("Enter another URL or 'q' to quit:")

if __name__ == "__main__":
    main()