# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print the structure of the dataset
print("Dataset Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)

# Print dimensions of the dataset
print(paste("Dataset Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print first 6 rows
print("First 6 rows:")
head(data)

# Print basic statistics for numeric columns
print("Numeric columns statistics:")
sapply(data[sapply(data, is.numeric)], summary)