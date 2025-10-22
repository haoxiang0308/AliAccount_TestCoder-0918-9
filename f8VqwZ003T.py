#!/usr/bin/env python3
"""
MySQL SELECT Query Script
This script connects to a MySQL database and executes a SELECT query.
"""

import mysql.connector
from mysql.connector import Error

def connect_and_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    connection = None
    try:
        # Database connection parameters
        # Note: Update these values according to your MySQL setup
        connection = mysql.connector.connect(
            host='localhost',        # Replace with your MySQL host
            database='your_database', # Replace with your database name
            user='your_username',    # Replace with your MySQL username
            password='your_password' # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            # Create cursor object
            cursor = connection.cursor()
            
            # Execute SELECT query
            # Replace 'your_table' with the actual table name you want to query
            select_query = "SELECT * FROM your_table LIMIT 10;"
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            # Print column names
            column_names = [i[0] for i in cursor.description]
            print("Column names:", column_names)
            
            # Print records
            print("Total number of rows:", cursor.rowcount)
            print("\nRecords:")
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Close connections
        if connection and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed")

if __name__ == "__main__":
    connect_and_query()