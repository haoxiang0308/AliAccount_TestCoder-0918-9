# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame
filtered_data = {'Name': {1: 'Bob', 2: 'Charlie', 4: 'Eve'}, 'Age': {1: 30, 2: 35, 4: 32}, 'City': {1: 'London', 2: 'Paris', 4: 'Sydney'}, 'Salary': {1: 60000, 2: 70000, 4: 65000}}

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame:")
print(df_filtered)

# Original script content continues below (for reference):
'''
import pandas as pd
import random
import string
import os

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration"""
    data = {{
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }}
    return pd.DataFrame(data)

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria"""
    # Filter for people older than 28 and salary greater than 55000
    filtered_df = df[(df['Age'] > 28) & (df['Salary'] > 55000)]
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{{random_string}}{{extension}}"

def save_filtered_data_to_file(filtered_df, original_script_path):
    """Save the filtered DataFrame to a new Python file with random name"""
    # Read the original script
    with open(original_script_path, 'r') as file:
        script_content = file.read()
    
    # Generate a random filename
    random_filename = generate_random_filename('.py')
    
    # Create content for the new file with the filtered DataFrame
    new_content = f"""# This file was generated with filtered data
import pandas as pd

# Filtered DataFrame
filtered_data = {{filtered_df.to_dict()}}

# Convert to DataFrame
df_filtered = pd.DataFrame(filtered_data)

print("Filtered DataFrame:")
print(df_filtered)

# Original script content continues below (for reference):
'''
{{script_content.replace('{{', '{{{{').replace('}}', '}}}}')}}
'''
"""

    # Write the new content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(new_content)
    
    print(f"Filtered DataFrame saved to: {{random_filename}}")
    return random_filename

def main():
    print("Creating sample DataFrame...")
    df = create_sample_dataframe()
    
    print("Original DataFrame:")
    print(df)
    print()
    
    print("Filtering DataFrame (Age > 28 and Salary > 55000)...")
    filtered_df = filter_dataframe(df)
    
    print("Filtered DataFrame:")
    print(filtered_df)
    print()
    
    print("Saving filtered data to a randomly named Python file...")
    # Get the current script path to include its content in the generated file
    current_script_path = __file__
    random_file_path = save_filtered_data_to_file(filtered_df, current_script_path)
    
    print(f"Successfully saved filtered data to: {{random_file_path}}")

if __name__ == "__main__":
    main()
'''
