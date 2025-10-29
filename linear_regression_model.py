import tensorflow as tf
import numpy as np
import random
import string

# Generate random filename
def generate_random_filename():
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

# Create sample data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.normal(scale=0.1, size=(100, 1)).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the linear regression model...")
model.fit(X, y, epochs=100, verbose=0)

# Print model summary
print("Model summary:")
model.summary()

# Test the model
test_input = np.array([[0.5]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"Prediction for input {test_input[0][0]}: {prediction[0][0]}")

# Save this script to a randomly named .py file
random_filename = generate_random_filename()
with open(random_filename, 'w') as f:
    f.write('''import tensorflow as tf
import numpy as np

# Create sample data for linear regression
X = np.random.rand(100, 1).astype(np.float32)
y = 2 * X + 1 + np.random.normal(scale=0.1, size=(100, 1)).astype(np.float32)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(optimizer=''sgd'', loss=''mean_squared_error'')

# Train the model
print("Training the linear regression model...")
model.fit(X, y, epochs=100, verbose=0)

# Print model summary
print("Model summary:")
model.summary()

# Test the model
test_input = np.array([[0.5]], dtype=np.float32)
prediction = model.predict(test_input)
print(f"Prediction for input {test_input[0][0]}: {prediction[0][0]}")
''')

print(f"TensorFlow linear regression script saved to: {random_filename}")