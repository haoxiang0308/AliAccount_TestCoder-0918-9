import cv2
import numpy as np
import os
from datetime import datetime

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it, and save it with a random name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        # Create a sample image if the file doesn't exist
        print("Creating a sample image instead...")
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        # Draw some shapes to make it interesting
        cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.putText(img, "Sample Image", (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Skip displaying in headless environment
    print("Skipping display in headless environment...")
    
    # Generate a random filename with timestamp
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S_%f")
    random_filename = f"output_image_{timestamp}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error: Could not save the image")
    
    return random_filename

if __name__ == "__main__":
    # Try to load a sample image, or create one if it doesn't exist
    output_filename = load_display_save_image()
    print(f"Script completed. Output file: {output_filename}")