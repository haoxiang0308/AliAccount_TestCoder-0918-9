import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.py'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

# Create the OpenCV script content that loads, displays, and saves an image
opencv_script = '''import cv2
import numpy as np

# Load an image
image = cv2.imread('input_image.jpg')

if image is not None:
    print("Image loaded successfully!")
    
    # Display the image (in non-headless environment)
    cv2.imshow('Loaded Image', image)
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image with a new name
    cv2.imwrite('output_image.jpg', image)
    print("Image saved as output_image.jpg")
else:
    print("Could not load image")
'''

# Generate a random Python filename
random_py_filename = generate_random_filename('.py')

# Write the OpenCV script to the randomly named file
with open(random_py_filename, 'w') as f:
    f.write(opencv_script)

print(f"OpenCV script created with random name: {random_py_filename}")
print("The script loads an image, displays it, and saves it.")