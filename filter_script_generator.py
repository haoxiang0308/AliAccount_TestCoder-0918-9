import pandas as pd
import random
import string
import os

def create_filtered_dataframe_script():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame: People older than 28
    filtered_df = df[df['Age'] > 28]
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Create the content for the new Python file
    script_content = f'''# Generated DataFrame filtering script
import pandas as pd

# Original data
data = {data}

df = pd.DataFrame(data)

# Filtered data (Age > 28)
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age > 28):")
print(filtered_df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created filtered DataFrame and saved to '{random_filename}'")
    print(f"Filtered data (people older than 28):")
    print(filtered_df)
    
    return random_filename

if __name__ == "__main__":
    created_file = create_filtered_dataframe_script()
    print(f"\\nThe script has been saved to: {created_file}")