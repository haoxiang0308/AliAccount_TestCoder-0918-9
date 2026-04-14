import cv2
import sys

def main():
    # Load an image
    # You can replace 'image.jpg' with your image path or pass it as command line argument
    image_path = sys.argv[1] if len(sys.argv) > 1 else 'image.jpg'
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from '{image_path}'")
        print("Please provide a valid image path as a command line argument.")
        sys.exit(1)
    
    # Display image information
    print(f"Image loaded successfully!")
    print(f"Image shape: {image.shape}")
    print(f"Image dtype: {image.dtype}")
    
    # Create a window to display the image
    window_name = 'Image Display'
    cv2.namedWindow(window_name, cv2.WINDOW_NORMAL)
    
    # Display the image
    cv2.imshow(window_name, image)
    
    print("Press any key to close the window...")
    
    # Wait for a key press (0 means wait indefinitely)
    cv2.waitKey(0)
    
    # Close all OpenCV windows
    cv2.destroyAllWindows()
    
    print("Window closed.")

if __name__ == "__main__":
    main()
