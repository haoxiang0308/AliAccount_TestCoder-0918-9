import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Define a Keras model with one dense layer
def create_model():
    """
    Creates a Keras model with one dense layer.
    The model takes input of shape (8,) and has a dense layer with 10 units and ReLU activation.
    """
    model = keras.Sequential([
        layers.Input(shape=(8,)),  # Input layer specifying the shape
        layers.Dense(10, activation='relu')  # Dense layer with 10 units and ReLU activation
    ])
    
    # Compile the model
    model.compile(optimizer='adam',
                  loss='sparse_categorical_crossentropy',
                  metrics=['accuracy'])
    
    return model

# Example usage (commented out to avoid initialization during import)
# model = create_model()
# print("Keras model with one dense layer created successfully!")

print("Keras model with one dense layer defined successfully!")
print("To create the model, call the create_model() function.")