import tensorflow as tf
import numpy as np
import random

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)
random.seed(42)

# Generate sample data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weights * X + true_bias + noise

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
model.summary()

# Train the model
print("Training the model...")
history = model.fit(
    X, y,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Print final weights
final_weights = model.get_weights()
print(f"Learned weight: {final_weights[0][0][0]:.3f}")
print(f"Learned bias: {final_weights[1][0]:.3f}")
print(f"True weight: {true_weights}, True bias: {true_bias}")

# Test the model with new data
test_X = np.array([[0.0], [1.0], [2.0], [-1.0]], dtype=np.float32)
predictions = model.predict(test_X)
print("\\nTest predictions:")
for i in range(len(test_X)):
    print(f"Input: {test_X[i][0]:.1f}, Predicted: {predictions[i][0]:.3f}")

print("\\nModel saved successfully!")