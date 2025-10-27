import cv2
import numpy as np
import os
import random
import string
import pickle

def generate_random_filename(extension=".py"):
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
    
    # Create Python code that contains the image data
    # This will create a valid Python file that stores the image as numpy array
    with open(random_filename, 'w') as f:
        f.write("# Image data saved as Python file\n")
        f.write("import numpy as np\n\n")
        f.write(f"# Image shape: {image.shape}\n")
        f.write("image_data = np.array(\n")
        f.write(f"    {repr(image.tolist())}\n")
        f.write(")\n")
    
    print(f"Image data saved successfully as Python file: {random_filename}")

if __name__ == "__main__":
    # For demonstration purposes, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image
        sample_image = np.zeros((100, 100, 3), dtype=np.uint8)  # Smaller for file size
        sample_image[:] = [255, 100, 50]  # Blue, Green, Red
        
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_image, (25, 25), (75, 75), (0, 255, 0), 2)
        cv2.circle(sample_image, (50, 50), 20, (0, 0, 255), -1)
        
        cv2.imwrite(test_image_path, sample_image)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    process_image(test_image_path)