import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test code"""
    test_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def test_open_google():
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
        
        # Verify that the page loaded correctly by checking the title
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title")
        
        # Wait a bit to see the page
        time.sleep(2)
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    test_open_google()
'''
    return test_code.strip()

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the Selenium test code
    test_code = create_selenium_test()
    
    # Write the test code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_code)
    
    print(f"Selenium test saved to: {random_filename}")
    
    # Don't run the test as it requires a browser

if __name__ == "__main__":
    main()