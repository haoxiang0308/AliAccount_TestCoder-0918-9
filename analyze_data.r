# Load CSV file and print summary statistics

# Load the CSV file
data <- read.csv("data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional information
print("Data Structure:")
str(data)

print("First few rows:")
head(data)