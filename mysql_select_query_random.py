import mysql.connector
import random
import string

def execute_select_query():
    """
    Connects to MySQL and executes a SELECT query.
    """
    try:
        # Establish connection to MySQL
        # Note: You'll need to update these connection parameters with your actual MySQL server details
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )

        if connection.is_connected():
            print("Successfully connected to MySQL database")

            # Create cursor object
            cursor = connection.cursor()

            # Execute SELECT query
            # Replace 'your_table' with the actual table name you want to query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # LIMIT to avoid large result sets
            cursor.execute(select_query)

            # Fetch all records
            records = cursor.fetchall()

            print(f"Total number of records: {cursor.rowcount}")
            print("\nPrinting each record:")
            for row in records:
                print(row)

    except mysql.connector.Error as e:
        print(f"Error while connecting to MySQL: {e}")

    finally:
        # Close connections
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

def generate_random_filename():
    """
    Generates a random filename with .py extension.
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

if __name__ == "__main__":
    execute_select_query()