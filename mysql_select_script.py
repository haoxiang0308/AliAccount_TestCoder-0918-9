import mysql.connector
import random
import string

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query.
    Note: You'll need to update the connection parameters and query as needed.
    """
    try:
        # Establish connection to MySQL
        connection = mysql.connector.connect(
            host='localhost',  # Update with your MySQL host
            database='your_database',  # Update with your database name
            user='your_username',  # Update with your MySQL username
            password='your_password'  # Update with your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute SELECT query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Update with your table name
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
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

if __name__ == "__main__":
    execute_mysql_select()