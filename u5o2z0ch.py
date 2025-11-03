import cv2
import numpy as np
import random
import string
import os

def main():
    # Load an image
    image_path = 'test_image.jpg'  # Using the test image we created
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Generate a random filename for saving
    random_filename = 'processed_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=6)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()