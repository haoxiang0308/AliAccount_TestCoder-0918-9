import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py", length=10):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(length))
    return f"{random_name}{extension}"

def create_sample_dataframe():
    """Create a sample DataFrame for demonstration."""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 40, 33, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 52000]
    }
    return pd.DataFrame(data)

def filter_dataframe(df):
    """Filter the DataFrame based on some criteria."""
    # Filter for people older than 25 and with salary greater than 50000
    filtered_df = df[(df['Age'] > 25) & (df['Salary'] > 50000)]
    return filtered_df

def save_filtered_data_to_random_file(filtered_df):
    """Save the filtered DataFrame to a randomly named Python file."""
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content for the new Python file
    file_content = f'''# This file was randomly generated
import pandas as pd

# Filtered DataFrame
data = {filtered_df.to_dict(orient="records")}

# Create DataFrame from the data
df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df)
print()
print("Summary statistics:")
print(df.describe())
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(file_content)
    
    print(f"Filtered DataFrame saved to: {random_filename}")
    return random_filename

def main():
    print("Creating sample DataFrame...")
    original_df = create_sample_dataframe()
    
    print("Original DataFrame:")
    print(original_df)
    print()
    
    print("Filtering DataFrame (Age > 25 and Salary > 50000)...")
    filtered_df = filter_dataframe(original_df)
    
    print("Filtered DataFrame:")
    print(filtered_df)
    print()
    
    print("Saving filtered DataFrame to a randomly named Python file...")
    random_file = save_filtered_data_to_random_file(filtered_df)
    
    print(f"Successfully created: {random_file}")

if __name__ == "__main__":
    main()