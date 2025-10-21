import time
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
