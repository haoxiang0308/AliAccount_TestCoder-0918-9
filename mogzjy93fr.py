import cv2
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
