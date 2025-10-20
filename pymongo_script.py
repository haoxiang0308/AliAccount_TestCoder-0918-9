import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document():
    """Connect to MongoDB and insert a sample document"""
    # Connect to MongoDB (assumes MongoDB is running locally)
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/Access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.now()
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None

def create_random_script():
    """Create a new script with random name containing the insert function"""
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Content for the new script
    script_content = '''import pymongo
from datetime import datetime

def insert_sample_document():
    """Connect to MongoDB and insert a sample document"""
    try:
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/Access database and collection
        db = client["sample_db"]
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "Jane Smith",
            "email": "jane.smith@example.com",
            "age": 25,
            "city": "San Francisco",
            "timestamp": datetime.now()
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Verify the insertion by finding the document
        inserted_doc = collection.find_one({"_id": result.inserted_id})
        print(f"Inserted document: {inserted_doc}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None

if __name__ == "__main__":
    insert_sample_document()
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created new script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    # First, insert a document using PyMongo
    inserted_id = insert_document()
    
    # Then create a new script with random name
    # Run this regardless of MongoDB connection status
    random_script_name = create_random_script()
    print(f"Successfully created {random_script_name} containing a PyMongo insert function")