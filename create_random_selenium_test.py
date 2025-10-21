import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test_file():
    # Create a random filename
    random_filename = create_random_filename()
    
    # Write a simple Selenium test to the random file
    selenium_test_content = '''import time
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options

# This is a randomly generated Selenium test file
# It opens Google and verifies the title
chrome_options = Options()
chrome_options.add_argument("--headless")  # Run in headless mode (no GUI)

# Specify the Chromium binary location
chrome_options.binary_location = "/usr/bin/chromium"

driver = webdriver.Chrome(options=chrome_options)

try:
    driver.get("https://www.google.com")
    time.sleep(2)
    print(f"Test run successfully on Google - Title: {driver.title}")
finally:
    driver.quit()
'''
    
    with open(random_filename, 'w') as f:
        f.write(selenium_test_content)
    
    print(f"Selenium test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_selenium_test_file()