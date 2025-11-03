import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for _ in range(10))
    return random_name + extension

def main():
    # Load an image (you can replace this with your image path)
    # For this example, we'll create a simple test image if no image exists
    test_image_path = "test_image.jpg"
    
    # Create a test image if it doesn't exist
    if not os.path.exists(test_image_path):
        print("Creating a test image since no image was provided...")
        test_img = np.zeros((300, 300, 3), dtype=np.uint8)
        test_img[:] = [255, 100, 0]  # Blue background
        cv2.rectangle(test_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.putText(test_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(test_image_path, test_img)
        print(f"Test image created: {test_image_path}")
    
    # Load the image
    img = cv2.imread(test_image_path)
    
    if img is None:
        print("Error: Could not load image. Please check the file path.")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)  # Wait for a key press
    cv2.destroyAllWindows()  # Close the image window
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename(".jpg")
    cv2.imwrite(random_filename, img)
    print(f"Image saved with random name: {random_filename}")

if __name__ == "__main__":
    main()