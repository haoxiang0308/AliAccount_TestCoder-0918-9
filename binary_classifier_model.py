import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def save_model_to_random_file(input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
    """
    Creates a model and saves the model definition to a randomly named Python file.
    """
    # Create the model
    model = BinaryClassifier(input_size, hidden_size1, hidden_size2, dropout_rate)
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Model definition as a string
    model_code = f'''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1={hidden_size1}, hidden_size2={hidden_size2}, dropout_rate={dropout_rate}):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer for binary classification
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage:
# model = BinaryClassifier(input_size={input_size})
# print(model)
'''
    
    with open(random_name, 'w') as f:
        f.write(model_code)
    
    print(f"Model saved to {random_name}")
    return random_name

# Example usage of the model
if __name__ == "__main__":
    # Create a model for binary classification with input size of 10
    input_features = 10
    model = BinaryClassifier(input_size=input_features)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Test with a random input tensor
    test_input = torch.randn(5, input_features)  # Batch of 5 samples
    output = model(test_input)
    print(f"\\nInput shape: {test_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (first 5): {output.flatten()[:5]}")
    
    # Save model definition to a randomly named file
    random_filename = save_model_to_random_file(input_size=input_features)
    print(f"\\nModel definition saved to: {random_filename}")