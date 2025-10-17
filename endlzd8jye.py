import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
random.seed(42)
np.random.seed(42)
tf.random.set_seed(42)

def create_linear_regression_model():
    """
    Creates a simple linear regression model using TensorFlow
    """
    # Generate synthetic data for linear regression: y = 2x + 1 + noise
    num_samples = 1000
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    
    # Create a simple model: single dense layer with no activation (linear)
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    # Print model summary
    print("Model Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(X, y, epochs=50, verbose=0, validation_split=0.2)
    
    # Evaluate the model
    loss, mae = model.evaluate(X, y, verbose=0)
    print(f"\nModel evaluation - Loss: {loss:.4f}, MAE: {mae:.4f}")
    
    # Make a prediction with the model
    sample_input = np.array([[1.0]], dtype=np.float32)
    prediction = model.predict(sample_input, verbose=0)
    print(f"\nPrediction for input {sample_input[0][0]}: {prediction[0][0]:.4f}")
    print(f"Expected value (2*x+1): {2*sample_input[0][0]+1:.4f}")
    
    return model

if __name__ == "__main__":
    model = create_linear_regression_model()
    
    # Save the model
    print("\nSaving the model...")
    model.save('linear_regression_model.h5')
    print("Model saved as 'linear_regression_model.h5'")