import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (if possible), and save this script with a random name.
    """
    # Try to load a sample image - if it doesn't exist, we'll create a blank image
    if os.path.exists(image_path):
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead.")
            img = create_sample_image()
    else:
        print(f"Image file {image_path} not found. Creating a sample image instead.")
        img = create_sample_image()
    
    if img is not None:
        # Try to display the image, but handle the case where no GUI is available
        try:
            # Check if we're in a headless environment by attempting to access display
            import os
            if os.environ.get('DISPLAY'):
                cv2.imshow('Loaded Image', img)
                print("Displaying image. Press any key to continue...")
                cv2.waitKey(0)
                cv2.destroyAllWindows()
            else:
                print("No display environment available. Saving image to file instead...")
                # Save the generated image to a file
                cv2.imwrite("displayed_image.jpg", img)
                print("Image saved as displayed_image.jpg")
        except Exception as e:
            print(f"Could not display image in GUI: {e}. Saving image to file instead...")
            # Save the generated image to a file
            cv2.imwrite("displayed_image.jpg", img)
            print("Image saved as displayed_image.jpg")
        
        # Save this script with a random name
        random_filename = generate_random_filename()
        save_current_script(random_filename)
        print(f"Script saved as: {random_filename}")
    else:
        print("Could not create or load an image.")

def create_sample_image():
    """Create a sample image for demonstration."""
    # Create a sample image with a rectangle and text
    img = np.zeros((400, 600, 3), dtype=np.uint8)
    img[:] = [255, 255, 255]  # White background
    
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (200, 200), (0, 255, 0), -1)  # Green filled rectangle
    
    # Draw text
    cv2.putText(img, 'Sample Image', (50, 300), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2, cv2.LINE_AA)
    
    return img

def save_current_script(filename):
    """Save the current script content to a file with the given filename."""
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (if possible), and save this script with a random name.
    """
    # Try to load a sample image - if it doesn't exist, we'll create a blank image
    if os.path.exists(image_path):
        img = cv2.imread(image_path)
        if img is None:
            print(f"Could not load image from {image_path}. Creating a sample image instead.")
            img = create_sample_image()
    else:
        print(f"Image file {image_path} not found. Creating a sample image instead.")
        img = create_sample_image()
    
    if img is not None:
        # Try to display the image, but handle the case where no GUI is available
        try:
            # Check if we're in a headless environment by attempting to access display
            import os
            if os.environ.get('DISPLAY'):
                cv2.imshow('Loaded Image', img)
                print("Displaying image. Press any key to continue...")
                cv2.waitKey(0)
                cv2.destroyAllWindows()
            else:
                print("No display environment available. Saving image to file instead...")
                # Save the generated image to a file
                cv2.imwrite("displayed_image.jpg", img)
                print("Image saved as displayed_image.jpg")
        except Exception as e:
            print(f"Could not display image in GUI: {e}. Saving image to file instead...")
            # Save the generated image to a file
            cv2.imwrite("displayed_image.jpg", img)
            print("Image saved as displayed_image.jpg")
        
        # Save this script with a random name
        random_filename = generate_random_filename()
        save_current_script(random_filename)
        print(f"Script saved as: {random_filename}")
    else:
        print("Could not create or load an image.")

def create_sample_image():
    """Create a sample image for demonstration."""
    # Create a sample image with a rectangle and text
    img = np.zeros((400, 600, 3), dtype=np.uint8)
    img[:] = [255, 255, 255]  # White background
    
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (200, 200), (0, 255, 0), -1)  # Green filled rectangle
    
    # Draw text
    cv2.putText(img, 'Sample Image', (50, 300), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2, cv2.LINE_AA)
    
    return img

def save_current_script(filename):
    """Save the current script content to a file with the given filename."""
    # This function would save the current script to the specified filename
    # For this implementation, we're using the hardcoded content above
    with open(filename, 'w') as f:
        f.write(script_content)

if __name__ == "__main__":
    # Load and display an image
    # You can change this path to load a specific image file
    image_path = "sample_image.jpg"  # Change this to your image path
    load_and_display_image(image_path)
'''
    with open(filename, 'w') as f:
        f.write(script_content)

if __name__ == "__main__":
    # Load and display an image
    # You can change this path to load a specific image file
    image_path = "sample_image.jpg"  # Change this to your image path
    load_and_display_image(image_path)