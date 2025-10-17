import pymongo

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
