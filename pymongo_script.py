#!/usr/bin/env python3
"""
A Python script using PyMongo to insert a document into MongoDB.
"""

from pymongo import MongoClient
import random
import string


def generate_random_filename():
    """Generate a random filename with .py extension."""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"


def insert_document():
    """
    Connect to MongoDB and insert a sample document.
    """
    try:
        # Connect to MongoDB (assumes MongoDB is running locally)
        client = MongoClient('mongodb://localhost:27017/')
        
        # Create/use a database
        db = client['sample_database']
        
        # Create/use a collection
        collection = db['sample_collection']
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": "2023-01-01T00:00:00Z"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except Exception as e:
        print(f"An error occurred connecting to MongoDB: {e}")
        print("Note: This is expected if MongoDB is not running locally.")
        return None


def main():
    """Main function to run the script."""
    print("Inserting document into MongoDB...")
    inserted_id = insert_document()
    
    if inserted_id:
        print("Document insertion successful!")
    else:
        print("Document insertion failed (this may be due to MongoDB not being available)!")
    
    # Generate a random filename and save the script anyway
    random_filename = generate_random_filename()
    print(f"Saving script to randomly named file: {random_filename}")
    
    # Save this script to the randomly named file
    with open(__file__, 'r') as original_file:
        script_content = original_file.read()
    
    with open(random_filename, 'w') as new_file:
        new_file.write(script_content)
    
    print(f"Script saved to {random_filename}")


if __name__ == "__main__":
    main()