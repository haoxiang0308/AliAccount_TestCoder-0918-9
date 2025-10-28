import numpy as np

# Create two random matrices
A = np.random.rand(3, 4)
B = np.random.rand(4, 2)

# Perform matrix multiplication
result = np.dot(A, B)
# Alternatively: result = A @ B

print("Matrix A (3x4):")
print(A)
print("\nMatrix B (4x2):")
print(B)
print("\nResult of A * B (3x2):")
print(result)
