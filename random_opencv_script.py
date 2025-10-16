import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(ext='.py'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12))
    return f"{random_name}{ext}"

# Create a sample OpenCV script content
opencv_script_content = '''import cv2
import numpy as np

# Load an image
image = cv2.imread('sample.jpg')

if image is not None:
    # Display the image
    cv2.imshow('Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image with a new name
    cv2.imwrite('output.jpg', image)
    print("Image processed successfully!")
else:
    print("Could not load image")
'''

# Generate a random Python filename
random_py_filename = generate_random_filename('.py')

# Write the OpenCV script to the randomly named file
with open(random_py_filename, 'w') as f:
    f.write(opencv_script_content)

print(f"OpenCV script saved to: {random_py_filename}")