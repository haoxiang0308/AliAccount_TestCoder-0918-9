# Filtered DataFrame saved to this file
import pandas as pd

# Data as a dictionary
filtered_data = [{'Name': 'David', 'Age': 28, 'City': 'Tokyo', 'Salary': 55000}, {'Name': 'Henry', 'Age': 27, 'City': 'Rome', 'Salary': 52000}]

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print('Filtered DataFrame:')
print(df_filtered)
