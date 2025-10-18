# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
sum_result = sum(arr)
println("Sum of array elements: ", sum_result)

# Calculate the mean of the array
mean_result = mean(arr)
println("Mean of array elements: ", mean_result)

# Additional operations
println("Length of array: ", length(arr))
println("Maximum value: ", maximum(arr))
println("Minimum value: ", minimum(arr))

# Create another array for more examples
arr2 = [2.5, 4.7, 1.3, 8.9, 5.1]

println("\nSecond array: ", arr2)
println("Sum of second array: ", sum(arr2))
println("Mean of second array: ", mean(arr2))

# Function to calculate sum and mean
function calculate_sum_and_mean(array)
    return sum(array), mean(array)
end

# Using the function
s, m = calculate_sum_and_mean(arr)
println("\nUsing function - Sum: ", s, ", Mean: ", m)
