# R语言绘制柱状图
# 随机生成数据示例

# 创建示例数据
data <- data.frame(
  category = c("类别A", "类别B", "类别C", "类别D", "类别E"),
  value = c(34, 67, 23, 89, 45)
)

# 绘制柱状图
barplot(data$value, 
        names.arg = data$category,
        main = "柱状图示例",
        xlab = "类别",
        ylab = "数值",
        col = rainbow(length(data$category)),  # 使用彩虹色
        border = "black")

# 添加数值标签
midpoints <- barplot(data$value, names.arg = data$category, plot = FALSE)
text(x = midpoints, y = data$value, label = data$value, pos = 3, cex = 0.8)

# 另一种柱状图样式
# 使用ggplot2包（如果已安装）
if(require(ggplot2, quietly = TRUE)) {
  p <- ggplot(data, aes(x = category, y = value)) +
    geom_bar(stat = "identity", fill = "steelblue", color = "black") +
    geom_text(aes(label = value), vjust = -0.3, size = 3.5) +
    labs(title = "使用ggplot2的柱状图",
         x = "类别",
         y = "数值") +
    theme_minimal()
  
  print(p)
} else {
  cat("提示: ggplot2包未安装，跳过ggplot2示例\n")
}