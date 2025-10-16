import cv2
import numpy as np

# Create a sample image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 50]  # Fill with a color
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 3)
cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)

print('Image created and loaded successfully!')

# In headless environment, we'll skip display
print('Running in headless environment, skipping image display...')

# Save the image
cv2.imwrite('sample_output.jpg', image)
print('Image saved as sample_output.jpg')
