import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_titles(urls):
    """
    Scrape page titles from a list of URLs
    """
    titles = []
    
    for url in urls:
        try:
            # Add protocol if missing
            if not url.startswith(('http://', 'https://')):
                url = 'https://' + url
            
            response = requests.get(url, timeout=10)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Find the title tag
            title_tag = soup.find('title')
            if title_tag:
                title = title_tag.get_text().strip()
            else:
                title = "No title found"
            
            titles.append({
                'url': url,
                'title': title
            })
            
            print(f"Scraped: {url} -> {title}")
            
        except requests.RequestException as e:
            print(f"Error fetching {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
        except Exception as e:
            print(f"Error parsing {url}: {e}")
            titles.append({
                'url': url,
                'title': f"Error: {e}"
            })
    
    return titles

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def save_titles_to_file(titles, filename='scraped_titles.txt'):
    """Save the scraped titles to a text file"""
    with open(filename, 'w', encoding='utf-8') as f:
        for item in titles:
            f.write(f"URL: {item['url']}\n")
            f.write(f"Title: {item['title']}\n")
            f.write("-" * 50 + "\n")
    print(f"Titles saved to {filename}")

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',  # Test page
        'https://example.com',
        'https://httpbin.org/robots.txt'  # This will likely not have a title
    ]
    
    print("Starting to scrape page titles...")
    scraped_titles = scrape_page_titles(urls)
    
    print("\nScraped Titles:")
    for item in scraped_titles:
        print(f"URL: {item['url']}")
        print(f"Title: {item['title']}")
        print("-" * 50)
    
    # Save results to a file
    save_titles_to_file(scraped_titles, 'scraped_titles.txt')
    
    # Generate a random filename and save this script with that name
    random_script_name = generate_random_filename('.py')
    print(f"\nThis script would be saved with a random name like: {random_script_name}")