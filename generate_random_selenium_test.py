import random
import string
import os

def generate_random_filename():
    # Generate a random string of 10 characters
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_selenium_test_file():
    # Selenium test code
    selenium_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

def run_selenium_test():
    # Initialize the Chrome driver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for a few seconds to see the page
        time.sleep(3)
        
        # You can add more interactions here if needed
        print("Successfully opened Google")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()
'''

    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Write the code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(selenium_code)
    
    print(f"Selenium test saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_selenium_test_file()