import random
import string

def generate_random_filename():
    """Generate a random filename with 10 lowercase letters and .py extension."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

# Define the TensorFlow linear regression model script content
script_content = '''import tensorflow as tf
import numpy as np

# Create sample data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.normal(scale=0.1, size=(100, 1)).astype(np.float32)

# Build the model using the Functional API to avoid input_shape issues
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Alternative approach with explicit input layer if needed:
# inputs = tf.keras.Input(shape=(1,))
# outputs = tf.keras.layers.Dense(1)(inputs)
# model = tf.keras.Model(inputs=inputs, outputs=outputs)

# Compile the model
model.compile(
    optimizer=tf.keras.optimizers.SGD(learning_rate=0.1),
    loss='mean_squared_error'
)

# Train the model
print("Training the linear regression model...")
model.fit(X, y, epochs=50, verbose=0)

# Print model summary
print("Model summary:")
model.summary()

# Test the model
test_input = np.array([[0.5]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"Prediction for input {test_input[0][0]}: {prediction[0][0]:.4f}")

# Print the actual linear function value for comparison
actual_value = 2 * 0.5 + 1
print(f"Actual value (2*x + 1): {actual_value:.4f}")
'''

# Generate a random filename
random_filename = generate_random_filename()

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"TensorFlow linear regression script has been saved to: {random_filename}")
print("The script contains:")
print("- A simple linear regression model using TensorFlow/Keras")
print("- Sample training data following the pattern y = 2*x + 1 with some noise")
print("- Model compilation with SGD optimizer and MSE loss")
print("- Training for 50 epochs")
print("- A test prediction to verify the model works")