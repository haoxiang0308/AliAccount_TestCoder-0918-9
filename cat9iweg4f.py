# Filtered DataFrame
import pandas as pd

# Data filtered where Age > 30
filtered_data = [{'Name': 'Bob', 'Age': 32, 'City': 'London', 'Salary': 60000}, {'Name': 'David', 'Age': 47, 'City': 'Tokyo', 'Salary': 80000}, {'Name': 'Frank', 'Age': 38, 'City': 'Berlin', 'Salary': 70000}, {'Name': 'Henry', 'Age': 51, 'City': 'Rome', 'Salary': 90000}]

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df_filtered)
