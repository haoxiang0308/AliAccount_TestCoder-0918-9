import pandas as pd
import random
import string
import os

# Create a sample DataFrame for demonstration
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 32, 27],
    'City': ['New York', 'Los Angeles', 'Chicago', 'New York', 'Chicago', 'Boston'],
    'Salary': [50000, 60000, 70000, 55000, 65000, 52000]
}

df = pd.DataFrame(data)

# Filter the DataFrame - example: people older than 28 in New York or Chicago
filtered_df = df[(df['Age'] > 28) & (df['City'].isin(['New York', 'Chicago']))]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame:")
print(filtered_df)

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named .py file
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n")
    f.write("import pandas as pd\n\n")
    f.write("# Data from filtered DataFrame\n")
    f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
    f.write("# Convert back to DataFrame\n")
    f.write("df_filtered = pd.DataFrame(filtered_data)\n")
    f.write("print('Filtered DataFrame:')\n")
    f.write("print(df_filtered)\n")

print(f"\nFiltered DataFrame saved to: {random_filename}")