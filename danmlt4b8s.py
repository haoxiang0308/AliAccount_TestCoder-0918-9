# Generated DataFrame filtering script
import pandas as pd

# Original data
data = {'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'], 'Age': [25, 30, 35, 28, 32, 27], 'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'], 'Salary': [50000, 60000, 70000, 55000, 65000, 58000]}

df = pd.DataFrame(data)

# Filtered data (Age > 28)
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)
