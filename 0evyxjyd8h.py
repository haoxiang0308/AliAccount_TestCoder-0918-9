import numpy as np

def perform_matrix_multiplication():
    """
    This function performs matrix multiplication using NumPy
    """
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)
    matrix_b = np.random.rand(4, 2)
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of matrix multiplication (A * B):")
    print(result)
    print(f"\nResult shape: {result.shape}")
    
    return result

if __name__ == "__main__":
    print("Performing matrix multiplication using NumPy")
    print("="*50)
    result_matrix = perform_matrix_multiplication()