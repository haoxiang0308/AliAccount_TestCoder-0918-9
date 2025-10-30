import psycopg2
from psycopg2 import sql
import os

def connect_to_postgres():
    """
    Connect to PostgreSQL database using psycopg2
    """
    try:
        # Connection parameters - these can be modified as needed
        connection = psycopg2.connect(
            host=os.getenv('DB_HOST', 'localhost'),      # Database host
            database=os.getenv('DB_NAME', 'postgres'),   # Database name
            user=os.getenv('DB_USER', 'postgres'),       # Username
            password=os.getenv('DB_PASSWORD', 'password'), # Password
            port=os.getenv('DB_PORT', '5432')            # Port
        )
        
        print("Successfully connected to PostgreSQL database!")
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL version: {db_version[0]}")
        
        # Close the cursor and connection
        cursor.close()
        connection.close()
        
        print("PostgreSQL connection closed.")
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        
        # Close connection if it was partially established
        if 'connection' in locals():
            connection.close()

if __name__ == "__main__":
    connect_to_postgres()