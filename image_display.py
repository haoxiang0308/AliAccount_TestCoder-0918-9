import cv2
import random
import string

# Load an image (you can change this path to your own image)
image_path = 'your_image.jpg'  # Replace with your actual image path
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image from {image_path}")
    print("Please replace 'your_image.jpg' with a valid image path.")
else:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and close the window
    print("Image displayed. Press any key to close...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    output_path = f"{random_name}.py"
    
    # Save the script content to the randomly named file
    script_content = '''import cv2

# This script was auto-generated
image_path = 'your_image.jpg'
image = cv2.imread(image_path)

if image is not None:
    cv2.imshow('Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
else:
    print("Error loading image")
'''
    
    with open(output_path, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {output_path}")
