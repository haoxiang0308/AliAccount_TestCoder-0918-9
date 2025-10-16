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
    Connect to a PostgreSQL database using psycopg2.
    
    Args:
        host: Database host address
        database: Name of the database
        user: Username for authentication
        password: Password for authentication
        port: Port number (default 5432)
    
    Returns:
        psycopg2 connection object or None if connection fails
    """
    try:
        # Attempt to connect to the database
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database!")
        return connection
        
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def test_connection():
    """Test the PostgreSQL connection with environment variables or defaults."""
    # You can set these environment variables for security
    host = os.getenv('POSTGRES_HOST', 'localhost')
    database = os.getenv('POSTGRES_DB', 'postgres')
    user = os.getenv('POSTGRES_USER', 'postgres')
    password = os.getenv('POSTGRES_PASSWORD', '')  # In production, use environment variables!
    port = int(os.getenv('POSTGRES_PORT', 5432))
    
    conn = connect_to_postgres(host, database, user, password, port)
    
    if conn:
        try:
            # Create a cursor to perform database operations
            cursor = conn.cursor()
            
            # Execute a simple query
            cursor.execute('SELECT version();')
            db_version = cursor.fetchone()
            print(f"PostgreSQL database version: {db_version[0]}")
            
            # Close cursor and connection
            cursor.close()
            conn.close()
            print("PostgreSQL connection closed.")
            
        except psycopg2.Error as e:
            print(f"Error executing query: {e}")
            if conn:
                conn.close()

if __name__ == "__main__":
    test_connection()