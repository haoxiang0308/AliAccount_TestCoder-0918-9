import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_sqlite_script():
    """Create the content for the SQLite script"""
    script_content = '''import sqlite3
import random
import string

def create_table():
    # Create a connection to SQLite database
    conn = sqlite3.connect('example.db')
    
    # Create a cursor object
    cursor = conn.cursor()
    
    # Create a sample table
    cursor.execute("""
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT UNIQUE NOT NULL,
            age INTEGER,
            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        )
    """)
    
    # Commit the changes and close the connection
    conn.commit()
    conn.close()
    
    print("Table 'users' created successfully!")

if __name__ == "__main__":
    create_table()
'''
    return script_content

def main():
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Get the script content
    script_content = create_sqlite_script()
    
    # Write the content to the randomly named file
    filepath = os.path.join('/workspace', random_filename)
    with open(filepath, 'w') as f:
        f.write(script_content)
    
    print(f"SQLite creation script saved to: {filepath}")

if __name__ == "__main__":
    main()