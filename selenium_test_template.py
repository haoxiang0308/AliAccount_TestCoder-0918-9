import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

# Selenium test code to open Google
selenium_code = '''
from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def selenium_test_google():
    """Open Google using Selenium"""
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode
    chrome_options.add_argument("--no-sandbox")
    chrome_options.add_argument("--disable-dev-shm-usage")
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for page to load
        time.sleep(2)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        print(f"Page title: {driver.title}")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    selenium_test_google()
'''

# Generate a random filename
random_filename = generate_random_filename()

# Write the Selenium code to the randomly named file
with open(random_filename, 'w') as f:
    f.write(selenium_code)

print(f"Selenium test saved to: {random_filename}")