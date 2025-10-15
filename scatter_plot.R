# R script to create a scatter plot and save it with a random filename

# Generate some sample data
set.seed(123)  # for reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)  # y is roughly 2 times x plus some noise

# Create a data frame
df <- data.frame(x = x, y = y)

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)  # Save as PNG with random name
plot(df$x, df$y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # size of points

# Add a regression line
abline(lm(y ~ x, data = df), col = "red", lwd = 2)

# Close the graphics device to save the file
dev.off()

cat("Scatter plot saved as:", random_name, "\n")