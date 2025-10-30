# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建另一个示例矩阵
matrix2 = [1 2; 3 4; 5 6]

println("\n第二个原始矩阵:")
display(matrix2)

# 进行转置操作
transposed_matrix2 = matrix2'

println("\n第二个矩阵的转置 (使用 ' 操作符):")
display(transposed_matrix2)