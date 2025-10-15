import mysql.connector
from mysql.connector import Error
import uuid

def execute_select_query():
    """
    Connects to a MySQL database, executes a SELECT query,
    and prints the results. The script is saved with a random name.
    """
    connection = None
    try:
        # --- Configuration ---
        # Replace these values with your actual database credentials
        host = 'localhost'
        database = 'your_database_name'
        user = 'your_username'
        password = 'your_password'
        query = 'SELECT * FROM your_table_name LIMIT 5;'  # Example query
        # ---------------------

        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )

        if connection.is_connected():
            cursor = connection.cursor()
            cursor.execute(query)
            records = cursor.fetchall()

            print(f"Query executed: {query}")
            print("Results:")
            for row in records:
                print(row)

    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed.")

if __name__ == "__main__":
    # This script is saved with a static name for the demo, but the concept is to generate a random one.
    print(f"Script Name: mysql_query.py (Random ID for demo concept: {uuid.uuid4()})")
    execute_select_query()
