# Create a matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
println(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("\nTransposed matrix:")
println(transposed_matrix)

# Alternative syntax for transpose
transposed_matrix_alt = matrix'

println("\nTransposed matrix using ' operator:")
println(transposed_matrix_alt)