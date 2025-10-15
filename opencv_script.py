import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_display_save_image(image_path=None):
    """
    Load an image, display it (if possible), and save this script with a random name.
    If no image is provided, create a simple test image.
    """
    # If no image path is provided, create a simple test image
    if image_path is None or not os.path.exists(image_path):
        print("No image provided, creating a test image...")
        # Create a simple test image (blue rectangle on white background)
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 255, 255]  # White background
        cv2.rectangle(img, (50, 50), (250, 250), (255, 0, 0), -1)  # Blue rectangle
        image_path = "test_image.png"
        cv2.imwrite(image_path, img)
        print(f"Test image created: {image_path}")
    else:
        # Load the image
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}")
            return
    
    # Try to display the image, but handle the case where no display is available
    try:
        # Check if we can access a display
        import os
        display_available = os.getenv('DISPLAY') is not None or os.name == 'nt'
        
        if display_available:
            # Display the image
            cv2.imshow('Image', img)
            print("Displaying image. Press any key to continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        else:
            print("Display not available in this environment. Image loaded successfully but not displayed.")
            print("Image shape:", img.shape)
    except cv2.error as e:
        print(f"Could not display image: {e}")
        print("Image shape:", img.shape)
    
    # Read the content of this script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename with .py extension
    random_filename = generate_random_filename('.py')
    
    # Save the script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    # You can specify an image path here, or leave it as None to create a test image
    load_display_save_image()  # Pass an image path if you have one, e.g., "my_image.jpg"