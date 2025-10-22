import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)
random.seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Generate sample data for linear regression (y = 2x + 1 + noise)
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)
    
    # Create a simple model with one dense layer (linear)
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Train the model
    print("Training the model...")
    history = model.fit(X, y, epochs=50, verbose=1, validation_split=0.2)
    
    # Print final metrics
    final_loss = history.history['loss'][-1]
    final_mae = history.history['mae'][-1]
    print(f"Final Loss: {final_loss:.4f}")
    print(f"Final MAE: {final_mae:.4f}")
    
    # Test the model with a sample
    test_input = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
    predictions = model.predict(test_input)
    print(f"Test inputs: {test_input.flatten()}")
    print(f"Predictions: {predictions.flatten()}")
    print(f"Expected (y=2x+1): {2*test_input.flatten() + 1}")
    
    return model

if __name__ == "__main__":
    # Create and train the model
    model = create_linear_regression_model()
    
    # Save the model
    model.save('linear_regression_trained_model.h5')
    print("Model saved as 'linear_regression_trained_model.h5'")