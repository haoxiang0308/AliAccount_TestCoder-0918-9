import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

# Force CPU usage to avoid CUDA-related issues
torch.set_default_tensor_type('torch.FloatTensor')

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model consists of an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)

    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))  # Apply ReLU activation after first layer
        x = self.bn1(x)  # Batch normalization
        x = F.relu(self.fc2(x))  # Apply ReLU activation after second layer
        x = self.bn2(x)  # Batch normalization
        x = self.dropout(x)  # Apply dropout
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification output
        return x

# Function to generate a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}_binary_classifier.py"

# Example usage:
if __name__ == "__main__":
    # Create an instance of the model (assuming input size of 10 features)
    model = BinaryClassifier(input_size=10)
    
    print("Binary Classifier Model Architecture:")
    print(model)
    
    # Example of how to use the model
    sample_input = torch.randn(5, 10)  # Batch of 5 samples with 10 features each
    output = model(sample_input)
    print(f"\nSample input shape: {sample_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Sample output: {output.flatten()}")
    
    # Generate a random filename and save this script with that name
    random_filename = generate_random_filename()
    import shutil
    shutil.copy(__file__, f"/workspace/{random_filename}")
    print(f"\nModel saved to: {random_filename}")