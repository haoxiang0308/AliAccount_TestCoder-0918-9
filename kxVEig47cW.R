# R script to create a bar chart

# Create sample data
categories <- c("A", "B", "C", "D", "E")
values <- c(23, 45, 56, 78, 32)

# Create the bar chart
png("barchart.png", width = 800, height = 600)  # Save as PNG file
barplot(values, 
        names.arg = categories,
        main = "Sample Bar Chart",
        xlab = "Categories",
        ylab = "Values",
        col = "lightblue",
        border = "black")

# Add value labels on top of bars
text(x = seq(0.7, by = 1.2, length.out = length(values)), 
     y = values + 2, 
     labels = values, 
     pos = 3)

dev.off()  # Close the PNG device

# Also display the plot if running interactively
# barplot(values, names.arg = categories, main = "Sample Bar Chart", xlab = "Categories", ylab = "Values", col = "lightblue", border = "black")