import pymongo
import random
import string
import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document_example():
    """Example function to insert a document using PyMongo"""
    try:
        # Connect to MongoDB (assumes MongoDB is running locally on default port)
        client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # Create or connect to a database
        db = client["example_db"]
        
        # Create or connect to a collection
        collection = db["example_collection"]
        
        # Create a sample document to insert
        document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "city": "New York",
            "timestamp": datetime.datetime.utcnow()
        }
        
        # Insert the document
        result = collection.insert_one(document)
        
        print(f"Document inserted with ID: {result.inserted_id}")
        
        # Close the connection
        client.close()
        
        return result.inserted_id
        
    except pymongo.errors.ConnectionFailure:
        print("Could not connect to MongoDB. Please ensure MongoDB is running.")
        return None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    # Insert a document
    inserted_id = insert_document_example()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Random filename generated: {random_filename}")
    
    # Create the random file with some content
    with open(random_filename, 'w') as f:
        f.write(f'''# Random Python file generated on {datetime.datetime.now()}

# This file was created after inserting a document with ID: {inserted_id}

def example_function():
    print("This is an example function in the randomly named file.")
    return "Success"

if __name__ == "__main__":
    result = example_function()
    print(result)
''')
    
    print(f"Random Python file '{random_filename}' has been created successfully!")