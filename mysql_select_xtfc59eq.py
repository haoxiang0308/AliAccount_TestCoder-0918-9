#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error
import os


def connect_to_mysql():
    """
    Establish connection to MySQL database.
    You can provide connection details as environment variables or modify the function.
    """
    try:
        # You can modify these connection parameters or use environment variables
        connection = mysql.connector.connect(
            host=os.getenv('MYSQL_HOST', 'localhost'),
            port=os.getenv('MYSQL_PORT', 3306),
            database=os.getenv('MYSQL_DATABASE', 'your_database'),
            user=os.getenv('MYSQL_USER', 'your_username'),
            password=os.getenv('MYSQL_PASSWORD', 'your_password')
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            return connection
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        return None


def execute_select_query(connection, query):
    """
    Execute a SELECT query and return the results.
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        # Fetch all rows from the executed query
        records = cursor.fetchall()
        
        # Get column names
        column_names = [desc[0] for desc in cursor.description]
        
        print(f"Query executed successfully. Found {len(records)} rows.")
        print("Column names:", column_names)
        
        # Print the results
        for row in records:
            print(row)
            
        return records, column_names
        
    except Error as e:
        print(f"Error while executing SELECT query: {e}")
        return None, None
    finally:
        if cursor:
            cursor.close()


def main():
    """
    Main function to connect to MySQL and execute a SELECT query.
    """
    # Connect to MySQL
    connection = connect_to_mysql()
    
    if connection:
        try:
            # Example SELECT query - modify as needed
            select_query = "SELECT * FROM your_table_name LIMIT 10;"  # Modify this query as needed
            
            # Execute the SELECT query
            results, columns = execute_select_query(connection, select_query)
            
            if results:
                print("\nQuery Results:")
                print(columns)
                for row in results:
                    print(row)
            else:
                print("No results returned from query.")
                
        except Exception as e:
            print(f"An error occurred: {e}")
        finally:
            # Close the database connection
            if connection.is_connected():
                connection.close()
                print("\nMySQL connection is closed")
    else:
        print("Failed to connect to MySQL database")


if __name__ == "__main__":
    main()