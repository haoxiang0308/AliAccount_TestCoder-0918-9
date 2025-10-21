import sqlite3
import random
import string

def create_random_table_name():
    """Generate a random table name"""
    letters = string.ascii_lowercase
    return 'table_' + ''.join(random.choice(letters) for i in range(8))

def create_sqlite_table():
    """Create a SQLite database and table"""
    # Generate random database and table names
    db_name = 'database_' + ''.join(random.choice(string.ascii_lowercase) for i in range(10)) + '.db'
    table_name = create_random_table_name()
    
    # Connect to SQLite database (creates it if it doesn't exist)
    conn = sqlite3.connect(db_name)
    cursor = conn.cursor()
    
    # Create a sample table with id, name, and email columns
    create_table_query = f"""
    CREATE TABLE IF NOT EXISTS {table_name} (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
    """
    
    cursor.execute(create_table_query)
    print(f"Table '{table_name}' created successfully in database '{db_name}'")
    
    # Insert some sample data
    sample_data = [
        ('John Doe', 'john@example.com'),
        ('Jane Smith', 'jane@example.com'),
        ('Bob Johnson', 'bob@example.com')
    ]
    
    insert_query = f"INSERT INTO {table_name} (name, email) VALUES (?, ?)"
    cursor.executemany(insert_query, sample_data)
    
    # Commit changes and close connection
    conn.commit()
    conn.close()
    
    print(f"Sample data inserted into '{table_name}'")
    return db_name, table_name

if __name__ == "__main__":
    db_name, table_name = create_sqlite_table()
    print(f"Database: {db_name}")
    print(f"Table: {table_name}")