# R script to create a scatter plot and save it with a random filename

# Generate some random data for the scatter plot
set.seed(42)  # For reproducible results
x <- rnorm(100, mean = 50, sd = 15)
y <- rnorm(100, mean = 60, sd = 10)

# Create a scatter plot
plot(x, y, 
     main = "Scatter Plot Example", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue")

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Generate a random filename for saving the plot
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Save the plot as a PNG file
png(random_name, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot Example", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue")
abline(lm(y ~ x), col = "red", lwd = 2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")