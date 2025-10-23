#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script can take URLs as input and extract their titles, saving results to a file.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse


def generate_random_filename(extension=".txt"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}{extension}"


def scrape_page_title(url):
    """Scrape the title from a given URL."""
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            title = title_tag.get_text().strip()
        else:
            title = "No title found"
            
        return title
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None


def scrape_multiple_pages(urls):
    """Scrape titles from multiple URLs."""
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        if title:
            results[url] = title
    return results


def save_results_to_file(results, filename=None):
    """Save the scraped titles to a file."""
    if not filename:
        filename = generate_random_filename(".txt")
    
    with open(filename, 'w', encoding='utf-8') as f:
        for url, title in results.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {filename}")
    return filename


def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # A simple example page
        "https://httpbin.org/robots.txt"  # This might not have a title
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls)
    
    if results:
        filename = save_results_to_file(results)
        print(f"Scraping completed. Results saved to {filename}")
    else:
        print("No titles were successfully scraped.")


if __name__ == "__main__":
    main()