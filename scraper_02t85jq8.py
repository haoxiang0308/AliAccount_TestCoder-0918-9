#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    
    Args:
        urls (list): List of URLs to scrape titles from
    
    Returns:
        list: List of tuples containing (URL, title)
    """
    results = []
    
    for url in urls:
        try:
            print(f"Scraping: {url}")
            
            # Add headers to avoid being blocked by some websites
            headers = {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
            }
            
            response = requests.get(url, headers=headers, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            title = title_tag.get_text().strip() if title_tag else "No title found"
            
            results.append((url, title))
            
            # Be respectful and don't hammer the server
            time.sleep(1)
            
        except requests.exceptions.RequestException as e:
            print(f"Error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
        except Exception as e:
            print(f"Unexpected error scraping {url}: {str(e)}")
            results.append((url, f"Error: {str(e)}"))
    
    return results

def save_results_to_file(results, filename="scraped_titles.txt"):
    """
    Save the scraping results to a text file
    
    Args:
        results (list): List of tuples containing (URL, title)
        filename (str): Name of the file to save results to
    """
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("="*50 + "\n")
        for url, title in results:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Results saved to {filename}")

def main():
    # Example URLs to scrape - you can modify this list
    urls_to_scrape = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",       # Another test page
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_page_titles(urls_to_scrape)
    
    print("\nScraping completed. Results:")
    print("="*50)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to a file
    save_results_to_file(results, "scraped_titles.txt")
    
    print("\nScript completed successfully!")

if __name__ == "__main__":
    main()