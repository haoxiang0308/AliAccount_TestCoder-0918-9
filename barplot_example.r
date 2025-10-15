# R语言绘制柱状图示例

# 创建示例数据
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# 绘制柱状图
barplot(values, 
        names.arg = categories,
        main = "示例柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightblue",
        border = "black")

# 可以添加数值标签
# 获取柱子位置
positions <- barplot(values, names.arg = categories, plot = FALSE)
# 重新绘制并添加文本
barplot(values, 
        names.arg = categories,
        main = "带数值标签的柱状图",
        xlab = "类别",
        ylab = "数值",
        col = "lightgreen",
        border = "black")
text(x = positions, y = values, labels = values, pos = 3)

# 保存图形到文件（可选）
# png("barplot.png", width = 800, height = 600)
# barplot(values, 
#         names.arg = categories,
#         main = "示例柱状图",
#         xlab = "类别",
#         ylab = "数值",
#         col = "lightblue",
#         border = "black")
# dev.off()