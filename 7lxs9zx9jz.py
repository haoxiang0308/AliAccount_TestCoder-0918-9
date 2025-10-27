import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(8,)),  # Input shape of 8, 10 neurons in the dense layer
    layers.Dense(1, activation='sigmoid')  # Output layer with 1 neuron
])

# Display model summary
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='binary_crossentropy',
              metrics=['accuracy'])

print('Keras model with one dense layer created successfully!')
