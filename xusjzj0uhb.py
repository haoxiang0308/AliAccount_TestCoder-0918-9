import pymongo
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
            "timestamp": datetime.utcnow()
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
