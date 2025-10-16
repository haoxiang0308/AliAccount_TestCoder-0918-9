import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.jpg'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def process_image(input_path):
    # Load an image from file
    image = cv2.imread(input_path)
    
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return None
    
    # In a headless environment, we skip displaying the image
    print("Running in headless environment, skipping image display...")
    print("Image loaded successfully, proceeding to save with random name...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved as: {random_filename}")
        return random_filename
    else:
        print("Failed to save image")
        return None

# Example usage - create a sample image if one doesn't exist
if __name__ == "__main__":
    # Create a sample image for demonstration
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Fill with a color
    
    # Draw some shapes to make it more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image temporarily
    temp_filename = "temp_sample.jpg"
    cv2.imwrite(temp_filename, sample_image)
    
    # Process the sample image
    result_filename = process_image(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)