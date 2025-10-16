import tensorflow as tf
import numpy as np
import random
import string
import os

# Set environment variables to handle threading issues
os.environ['TF_NUM_INTEROP_THREADS'] = '1'
os.environ['TF_NUM_INTRAOP_THREADS'] = '1'

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # Linear relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Generate training data
X_train, y_train = generate_data(100)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd',  # Using sgd instead of adam to reduce complexity
              loss='mean_squared_error',
              metrics=['mae'])

# Train the model with fewer epochs
print("Training the model...")
history = model.fit(X_train, y_train, epochs=10, verbose=1)

# Print final loss
print(f"Final loss: {history.history['loss'][-1]:.4f}")

# Test the model
X_test, y_test = generate_data(5)
predictions = model.predict(X_test)

print("\nSample predictions vs actual values:")
for i in range(min(5, len(X_test))):
    print(f"Input: {X_test[i][0]:.2f}, Predicted: {predictions[i][0]:.2f}, Actual: {y_test[i][0]:.2f}")

# Generate a random filename for this script format
random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
random_filename = f'tf_linear_model_{random_suffix}.py'
print(f"\nThis script demonstrates a simple linear regression model using TensorFlow.")
print(f"A random filename based on this format would be: {random_filename}")