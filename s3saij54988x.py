import cv2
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
