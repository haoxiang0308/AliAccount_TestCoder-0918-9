# R script to load a CSV file and print summary statistics

# Load required library (if needed for additional functionality)
# library(readr)  # Alternative CSV loading library

# Function to load CSV and print summary statistics
analyze_csv <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, header = TRUE, stringsAsFactors = FALSE)
  
  # Print basic information about the dataset
  cat("Dataset Dimensions:", dim(data), "\n")
  cat("Column Names:", names(data), "\n\n")
  
  # Print summary statistics
  cat("Summary Statistics:\n")
  print(summary(data))
  
  # Print structure of the dataset
  cat("\nDataset Structure:\n")
  str(data)
  
  # If there are numeric columns, calculate additional statistics
  numeric_cols <- sapply(data, is.numeric)
  if(any(numeric_cols)) {
    cat("\nAdditional Statistics for Numeric Columns:\n")
    numeric_data <- data[numeric_cols]
    print(sapply(numeric_data, function(x) c(
      Mean = mean(x, na.rm = TRUE),
      Median = median(x, na.rm = TRUE),
      StdDev = sd(x, na.rm = TRUE),
      Min = min(x, na.rm = TRUE),
      Max = max(x, na.rm = TRUE)
    )))
  }
  
  return(data)
}

# Example usage (uncomment and modify the file path as needed)
# my_data <- analyze_csv("your_file.csv")