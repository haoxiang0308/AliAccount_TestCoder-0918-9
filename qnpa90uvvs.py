# Filtered DataFrame saved to this file
import pandas as pd

filtered_data = {'Name': ['Bob', 'Charlie', 'Eve', 'Grace'], 'Age': [30, 35, 32, 31], 'City': ['London', 'Paris', 'Sydney', 'Madrid'], 'Salary': [60000, 70000, 65000, 68000]}
df = pd.DataFrame(filtered_data)
print('Filtered DataFrame:')
print(df)
