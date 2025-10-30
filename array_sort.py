import random
import string
import time

# Create an array with random elements
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

# Sort the array
sorted_array = sorted(array)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase, k=10))
filename = f"{random_name}.txt"

# Write the sorted array to the file
with open(filename, 'w') as f:
    f.write(', '.join(map(str, sorted_array)))

print(f"Sorted array saved to {filename}: {sorted_array}")

# Verify the file was created
try:
    with open(filename, 'r') as f:
        content = f.read()
        print(f"File contents: {content}")
except FileNotFoundError:
    print(f"File {filename} was not created")