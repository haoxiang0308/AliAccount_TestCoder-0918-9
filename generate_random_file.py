import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return random_name + extension

def get_factorial_function_code():
    """Return the factorial function as a string."""
    return '''def factorial(n):
    """
    Calculate the factorial of a number.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    
    Raises:
        ValueError: If n is negative
        TypeError: If n is not an integer
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer")
    
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    
    if n == 0 or n == 1:
        return 1
    
    result = 1
    for i in range(2, n + 1):
        result *= i
    
    return result


# Example usage
if __name__ == "__main__":
    print(f"Factorial of 5 is: {factorial(5)}")
    print(f"Factorial of 0 is: {factorial(0)}")
    print(f"Factorial of 10 is: {factorial(10)}")
'''

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the factorial function code
    factorial_code = get_factorial_function_code()
    
    # Write the code to the random filename
    with open(random_filename, 'w') as f:
        f.write(factorial_code)
    
    print(f"Factorial function saved to: {random_filename}")

if __name__ == "__main__":
    main()