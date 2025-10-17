import pymongo
import random
import string
from datetime import datetime

# Create a random filename
def generate_random_filename():
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Try to connect to MongoDB
try:
    client = pymongo.MongoClient("mongodb://localhost:27017/", serverSelectionTimeoutMS=2000)  # 2 second timeout
    
    # Test connection
    client.admin.command('ping')
    
    # Create/access a database
    db = client["sample_db"]
    
    # Create/access a collection
    collection = db["sample_collection"]
    
    # Document to insert
    sample_document = {
        "name": "John Doe",
        "age": 30,
        "email": "john.doe@example.com",
        "timestamp": datetime.utcnow()
    }
    
    # Insert the document
    result = collection.insert_one(sample_document)
    
    print(f"Document inserted with ID: {result.inserted_id}")
    
    # Success message
    mongo_success = True
    doc_id = result.inserted_id
    
except pymongo.errors.ServerSelectionTimeoutError:
    print("Could not connect to MongoDB. Please ensure MongoDB is running.")
    print("Creating a random file with a sample PyMongo script instead...")
    mongo_success = False
    doc_id = "connection_failed"

# Create a new Python file with random name containing a sample script
random_filename = generate_random_filename()

if mongo_success:
    script_content = f'''import pymongo

# Connect to MongoDB
client = pymongo.MongoClient("mongodb://localhost:27017/")

# Access database and collection
db = client["sample_db"]
collection = db["sample_collection"]

# Retrieve the inserted document
document = collection.find_one({{"_id": "{doc_id}"}})

if document:
    print("Retrieved document:", document)
else:
    print("Document not found or connection failed")
'''
else:
    script_content = '''import pymongo

# Sample PyMongo script to insert and retrieve a document
# This script will work when MongoDB is running

def main():
    try:
        # Connect to MongoDB (update connection string as needed)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create/access a database
        db = client["sample_db"]
        
        # Create/access a collection
        collection = db["sample_collection"]
        
        # Sample document to insert
        sample_document = {
            "name": "Sample User",
            "purpose": "Testing PyMongo",
            "created_at": "Datetime will be added here"
        }
        
        # Insert the document
        result = collection.insert_one(sample_document)
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Retrieve the document
        retrieved_doc = collection.find_one({"_id": result.inserted_id})
        print("Retrieved document:", retrieved_doc)
        
        # Close connection
        client.close()
        
    except Exception as e:
        print(f"Error: {{e}}")

if __name__ == "__main__":
    main()
'''

# Write the script to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved to randomly named file: {random_filename}")