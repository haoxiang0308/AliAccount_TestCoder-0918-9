from selenium import webdriver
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
