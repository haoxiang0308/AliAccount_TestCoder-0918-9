# Create a matrix
matrix = [1 2 3; 4 5 6; 7 8 9]

println("Original matrix:")
display(matrix)

# Perform transpose operation
transposed_matrix = transpose(matrix)

println("\nTransposed matrix:")
display(transposed_matrix)

# Alternative syntax for transpose
transposed_matrix_alt = matrix'

println("\nTransposed matrix using ' operator:")
display(transposed_matrix_alt)

# Create another example with a non-square matrix
println("\nAnother example with a 2x3 matrix:")
matrix2 = [1 2 3; 4 5 6]
println("Original 2x3 matrix:")
display(matrix2)

println("\nTransposed to 3x2 matrix:")
display(transpose(matrix2))