#!/usr/bin/env python3

# Array of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

print("Using for loop to iterate through the array:")
for element in array:
    print(element)

print("\nUsing list comprehension to print elements:")
[print(element) for element in array]

print("\nUsing map to transform elements:")
def square_if_numeric(item):
    if isinstance(item, (int, float)):
        return item * item
    return item

squared_numbers = list(map(square_if_numeric, [item for item in array if isinstance(item, (int, float))]))
print(f"Squared numbers: {squared_numbers}")

print("\nUsing filter to get string elements:")
strings = list(filter(lambda item: isinstance(item, str), array))
print(f"String elements: {strings}")

print("\nUsing lambda functions with map and filter:")
doubled_numbers = list(map(lambda x: x * 2 if isinstance(x, (int, float)) else x, array))
print(f"Doubled numbers (if numeric): {doubled_numbers}")