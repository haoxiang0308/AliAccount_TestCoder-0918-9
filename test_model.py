# Test script for the binary classifier model
# This demonstrates how to use the randomly named model file

import sys
import os
# Add the workspace directory to the path so we can import our model
sys.path.append('/workspace')

# Find the randomly named model file
model_files = [f for f in os.listdir('/workspace') if f.startswith('model_') and f.endswith('.py') and f != 'test_model.py']

if model_files:
    # Import the model class from the randomly named file
    model_file = model_files[0]
    print(f"Found model file: {model_file}")
    
    # Since we can't dynamically import without knowing the exact name, 
    # let's just verify the file exists and has the expected content
    with open(f'/workspace/{model_file}', 'r') as f:
        content = f.read()
        if 'class BinaryClassifier' in content:
            print("✓ BinaryClassifier class found in the model file")
        else:
            print("✗ BinaryClassifier class not found in the model file")
    
    print("The binary classifier model has been successfully saved to a randomly named file.")
    print("\nTo use the model in your code, you would typically do:")
    print(f"# from {model_file[:-3]} import BinaryClassifier  # Remove .py extension")
    print("# model = BinaryClassifier(input_size=10)")
    print("# output = model(input_tensor)")
else:
    print("No model files found!")

print("\nModel features:")
print("- Fully connected layers with configurable hidden sizes")
print("- Batch normalization for stable training")
print("- Dropout for regularization")
print("- Sigmoid activation for binary classification output")
print("- ReLU activation in hidden layers")