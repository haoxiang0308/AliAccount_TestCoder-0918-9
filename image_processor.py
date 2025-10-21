import cv2
import numpy as np
import random
import string
import os

def load_process_and_save_image(image_path):
    """
    Load an image, process it, and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image loaded from {image_path} and saved as: {output_filename}")
        return output_filename
    else:
        print("Failed to save image")
        return None

# Example usage
if __name__ == "__main__":
    # For this example, we'll create a simple image if no image exists
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make it interesting
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    
    # Save the sample image temporarily
    temp_filename = "temp_sample_image.jpg"
    cv2.imwrite(temp_filename, sample_img)
    
    # Process the image
    result_filename = load_process_and_save_image(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)
    
    # Also clean up the randomly named output file if it was created
    if result_filename and os.path.exists(result_filename):
        print(f"Created and saved random file: {result_filename}")