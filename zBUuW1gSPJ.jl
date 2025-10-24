# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array: ", array_mean)

# Demonstrate with another array
arr2 = [2.5, 5.0, 7.5, 10.0]
println("\nSecond array: ", arr2)

# Sum and mean for the second array
sum2 = sum(arr2)
mean2 = mean(arr2)
println("Sum of second array: ", sum2)
println("Mean of second array: ", mean2)

# Function to calculate sum and mean for any array
function calculate_sum_and_mean(input_array)
    s = sum(input_array)
    m = mean(input_array)
    println("\nFor array ", input_array)
    println("Sum: ", s)
    println("Mean: ", m)
    return s, m
end

# Test the function
test_array = [15, 25, 35, 45, 55]
calculate_sum_and_mean(test_array)