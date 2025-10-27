import cv2
import numpy as np
import os
import random
import string

def load_and_save_image(image_path):
    """
    Load an image using OpenCV and save it with a random filename
    (Skip display functionality in headless environment)
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print("Image loaded successfully!")
    print(f"Image shape: {image.shape}")
    
    # Generate a random filename for the saved image
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"{random_filename}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_path, image)
    
    if success:
        print(f"Image saved successfully as {output_path}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # Example usage - you can replace this with any image path
    sample_image_path = "sample_image.jpg"  # This would be the input image path
    
    # For demonstration purposes, let's create a simple sample image if it doesn't exist
    if not os.path.exists(sample_image_path):
        # Create a simple colored image for demonstration
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue channel: 255, Green: 100, Red: 50
        cv2.imwrite(sample_image_path, sample_img)
        print(f"Created sample image: {sample_image_path}")
    
    load_and_save_image(sample_image_path)