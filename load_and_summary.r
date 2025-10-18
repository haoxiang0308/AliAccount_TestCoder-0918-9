# Load a CSV file and print summary statistics

# Specify the path to your CSV file
csv_file <- "data.csv"

# Load the CSV file into a data frame
data <- read.csv(csv_file)

# Print summary statistics
print(summary(data))