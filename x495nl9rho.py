import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def main():
    # Create a sample image (since we don't know if a specific image exists)
    # This creates a 300x300 RGB image with random colors
    height, width = 300, 300
    sample_image = np.random.randint(0, 255, (height, width, 3), dtype=np.uint8)
    
    # Print that we've created the image (displaying is skipped in headless environments)
    print("Image created successfully (display skipped in headless environment)")
    
    # Save the script as a randomly named Python file
    random_filename = generate_random_filename()
    
    # Write the current script to the randomly named file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()