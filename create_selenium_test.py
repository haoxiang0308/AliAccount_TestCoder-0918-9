import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create a Selenium test script that opens Google"""
    selenium_test_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

# Set up Chrome options
chrome_options = Options()
chrome_options.add_argument("--headless")  # Run in background
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")

# Initialize the driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to ensure the page loads
    time.sleep(2)
    
    # Verify we're on the Google page by checking the title
    assert "Google" in driver.title
    
    print("Successfully opened Google and verified the page title")
    
finally:
    # Close the browser
    driver.quit()
'''
    return selenium_test_code

def save_test_to_random_file():
    """Create and save the Selenium test to a randomly named file"""
    # Generate random filename
    random_filename = create_random_filename()
    
    # Get the test code
    test_code = create_selenium_test()
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_code)
    
    print(f"Selenium test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_test_to_random_file()