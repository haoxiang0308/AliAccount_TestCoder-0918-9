# This file was randomly generated
import pandas as pd

# Filtered DataFrame
data = [{'Name': 'Bob', 'Age': 30, 'City': 'London', 'Salary': 60000}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris', 'Salary': 70000}, {'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Frank', 'Age': 40, 'City': 'Berlin', 'Salary': 80000}, {'Name': 'Grace', 'Age': 33, 'City': 'Madrid', 'Salary': 65000}, {'Name': 'Henry', 'Age': 27, 'City': 'Rome', 'Salary': 52000}]

# Create DataFrame from the data
df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df)
print()
print("Summary statistics:")
print(df.describe())
