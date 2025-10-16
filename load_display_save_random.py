import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.jpg'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

# Create a sample image for demonstration
sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
sample_image[:] = [255, 100, 50]  # Fill with a color

# Draw some shapes to make it more interesting
cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 3)
cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)

# Save the sample image temporarily
temp_filename = "temp_sample.jpg"
cv2.imwrite(temp_filename, sample_image)

# Load an image from file
image = cv2.imread(temp_filename)

if image is not None:
    print("Image loaded successfully!")
    
    # In a headless environment, we skip displaying the image
    print("Running in headless environment, skipping image display...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Failed to save image")
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)
else:
    print("Could not load image")