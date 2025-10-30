# This file was randomly generated
import pandas as pd

# Filtered DataFrame saved as a variable
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 3: 'David', 5: 'Frank'}, 'Age': {1: 30, 2: 35, 3: 28, 5: 33}, 'City': {1: 'London', 2: 'Paris', 3: 'Tokyo', 5: 'Berlin'}, 'Salary': {1: 60000, 2: 70000, 3: 55000, 5: 65000}}

print("Filtered DataFrame loaded from randomly named file:")
df_from_file = pd.DataFrame(filtered_data)
print(df_from_file)
