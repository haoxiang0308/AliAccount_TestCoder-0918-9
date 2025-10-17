import cv2
import numpy as np
import os
import sys
from datetime import datetime
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def main():
    # Generate a random filename for the script
    random_script_name = generate_random_filename()
    
    # For this example, we'll use a sample image
    # In a real scenario, you would load an actual image file
    print("OpenCV Image Processing Script")
    print(f"This script would be saved as: {random_script_name}")
    
    # Example: Create a simple image programmatically to demonstrate OpenCV functionality
    # Create a blank image (black background)
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    
    # Draw a simple shape (rectangle)
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
    
    # Check if we're in a headless environment before attempting to display
    import os
    if os.getenv('DISPLAY'):
        cv2.imshow('Generated Image', image)
        print("Displaying generated image. Press any key to continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Headless environment detected. Skipping image display...")
        print("Image was created successfully in memory.")
    
    # Save the generated image (not the script) to a file
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    output_image_name = f"output_image_{timestamp}.jpg"
    cv2.imwrite(output_image_name, image)
    print(f"Image saved as: {output_image_name}")
    
    # Now, save this script with a random name
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to a new file with random name
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_script_name}")

if __name__ == "__main__":
    main()
