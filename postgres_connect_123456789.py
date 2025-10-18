import psycopg2
from psycopg2 import sql
import os
from typing import Optional

def connect_to_postgres(
    host: str = "localhost",
    database: str = "postgres",
    user: str = "postgres",
    password: str = "",
    port: int = 5432
) -> Optional[psycopg2.extensions.connection]:
    """
    Connect to PostgreSQL database using psycopg2
    
    Args:
        host: Database host address
        database: Name of the database
        user: Database user
        password: User password
        port: Database port
    
    Returns:
        Connection object if successful, None otherwise
    """
    try:
        # Attempt to establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Test the connection with a simple query
        cursor = connection.cursor()
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        return connection
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return None

def main():
    """
    Main function to demonstrate PostgreSQL connection
    """
    print("Attempting to connect to PostgreSQL...")
    
    # You can set these as environment variables for security
    host = os.getenv("DB_HOST", "localhost")
    database = os.getenv("DB_NAME", "postgres")
    user = os.getenv("DB_USER", "postgres")
    password = os.getenv("DB_PASSWORD", "")  # Consider using environment variables for password
    port = int(os.getenv("DB_PORT", "5432"))
    
    # Connect to the database
    conn = connect_to_postgres(host, database, user, password, port)
    
    if conn:
        print("Connection established. You can now perform database operations.")
        
        # Close the connection when done
        conn.close()
        print("Connection closed.")
    else:
        print("Failed to connect to the database.")

if __name__ == "__main__":
    main()