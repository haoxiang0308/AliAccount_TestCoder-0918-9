import numpy as np
import random
import string

def calculate_mean_and_save(data, prefix="mean_result"):
    """
    Calculate the mean of a given array and save it to a file with a random name.
    
    Parameters:
    data: array-like, input data to calculate mean
    prefix: str, prefix for the output filename (default: "mean_result")
    
    Returns:
    str: name of the file where the mean was saved
    """
    # Calculate the mean
    mean_value = np.mean(data)
    
    # Generate a random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"{prefix}_{random_suffix}.txt"
    
    # Save the mean to the file
    with open(filename, 'w') as f:
        f.write(f"Mean: {mean_value}\n")
    
    print(f"Mean value {mean_value} saved to {filename}")
    return filename

# Example usage
if __name__ == "__main__":
    # Example data
    example_data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
    
    # Calculate mean and save to file
    saved_file = calculate_mean_and_save(example_data)
    print(f"Result saved to: {saved_file}")