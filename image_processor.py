import cv2
import numpy as np
import os

# Load an image from file.
# For demonstration, we'll create a simple image if a specific file is not provided.
# Replace 'path/to/your/image.jpg' with the path to your image file.
image_path = 'path/to/your/image.jpg'

# Check if the image file exists, if not, create a placeholder image
if not os.path.exists(image_path):
    print(f"Image file {image_path} not found. Creating a placeholder image.")
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    # Draw a simple shape (a red rectangle) on the placeholder image
    cv2.rectangle(image, (50, 50), (250, 250), (0, 0, 255), thickness=2)
else:
    image = cv2.imread(image_path)

# Check if image was loaded successfully
if image is None:
    print("Error: Could not load image.")
else:
    # Skipping display in headless environment.
    print("Skipping image display in headless environment.")

    # Save the (potentially modified) image to a randomly named .py file.
    # This is an unusual request, as .py files are source code, not image files.
    # We will save the raw OpenCV array data as a string representation in the .py file.
    import random
    import string

    random_filename = 'image_data_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    print(f"Saving image data to {random_filename}")

    with open(random_filename, 'w') as f:
        f.write("# This file contains image data saved as a numpy array representation.\n")
        f.write(f"image_array = {repr(image.tolist())}\n")

    print(f"Saved image data to {random_filename}")
