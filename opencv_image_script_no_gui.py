import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Since we might be in a headless environment, skip the display
    print("Created sample image in memory.")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, sample_image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image.")
    
    # Also save the script itself with a random .py filename
    script_random_name = generate_random_filename('.py')
    
    # Read the current script
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to a new file with random name
    with open(script_random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {script_random_name}")

if __name__ == "__main__":
    main()