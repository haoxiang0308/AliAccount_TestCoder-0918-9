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