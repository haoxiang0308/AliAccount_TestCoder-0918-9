import random
import string

def generate_pytorch_binary_classifier():
    """
    Generate PyTorch neural network model code for binary classification
    and save it to a randomly named .py file.
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"/workspace/{random_name}.py"
    
    # Create the model code as a string
    model_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A neural network model for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        self.fc1 = nn.Linear(input_size, hidden_size1)
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)
        self.fc3 = nn.Linear(hidden_size2, 1)
        
        self.dropout = nn.Dropout(dropout_rate)
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage
if __name__ == "__main__":
    # Create model instance
    model = BinaryClassifier(input_size=10)  # Example with 10 input features
    
    # Example input tensor
    example_input = torch.randn(1, 10)
    
    # Forward pass
    output = model(example_input)
    print(f"Model output: {output.item():.4f}")
    print(f"Model prediction (rounded): {round(output.item())}")
'''
    
    with open(filename, 'w') as f:
        f.write(model_code)
    
    print(f"PyTorch binary classifier model code saved to {filename}")
    return filename

if __name__ == "__main__":
    random_file = generate_pytorch_binary_classifier()
    print(f"Model definition saved to: {random_file}")