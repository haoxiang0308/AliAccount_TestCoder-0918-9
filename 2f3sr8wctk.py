# Filtered DataFrame saved to this file
import pandas as pd

# Data from filtered DataFrame
filtered_data = [{'Name': 'Charlie', 'Age': 35, 'City': 'Chicago', 'Salary': 70000}, {'Name': 'Eve', 'Age': 32, 'City': 'Chicago', 'Salary': 65000}]

# Convert back to DataFrame
df_filtered = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df_filtered)
