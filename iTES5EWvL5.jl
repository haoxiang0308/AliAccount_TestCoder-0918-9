# 创建一个矩阵
matrix = [1 2 3; 4 5 6; 7 8 9]

println("原始矩阵:")
display(matrix)

# 进行转置操作
transposed_matrix = transpose(matrix)

println("\n转置后的矩阵:")
display(transposed_matrix)

# 创建另一个随机矩阵进行演示
random_matrix = rand(3, 4)
println("\n随机矩阵:")
display(random_matrix)

# 对随机矩阵进行转置
random_transposed = transpose(random_matrix)
println("\n随机矩阵的转置:")
display(random_transposed)