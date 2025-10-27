import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(10))
    return f"{random_string}{extension}"

def process_image(input_path):
    # Load an image from file
    image = cv2.imread(input_path)
    
    if image is None:
        print(f"Error: Could not load image from {input_path}")
        return
    
    # In a headless environment, we skip displaying the image
    # but still process it as requested
    print(f"Successfully loaded image with shape: {image.shape}")
    
    # Generate a random filename for saving as a .py file
    random_filename = generate_random_filename(".py")
    
    # Save the image with the random filename as a .py file
    # This will save the actual image data to a file with .py extension
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_image[:] = [255, 100, 50]  # Blue, Green, Red
        
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
        
        cv2.imwrite(test_image_path, sample_image)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    process_image(test_image_path)