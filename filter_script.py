import pandas as pd
import random
import string
import os

def filter_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 22, 33],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
    }
    
    df = pd.DataFrame(data)
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter the DataFrame: people older than 25
    filtered_df = df[df['Age'] > 25]
    print("Filtered DataFrame (Age > 25):")
    print(filtered_df)
    print()
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Create the content for the new file
    file_content = f'''# This file was randomly generated
import pandas as pd

# Filtered DataFrame saved as a variable
filtered_data = {filtered_df.to_dict()}

print("Filtered DataFrame loaded from randomly named file:")
df_from_file = pd.DataFrame(filtered_data)
print(df_from_file)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(file_content)
    
    print(f"DataFrame has been filtered and saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    filter_dataframe()