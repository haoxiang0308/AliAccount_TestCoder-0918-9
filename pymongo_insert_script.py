import pymongo
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def insert_document_example():
    """Example function to insert a document using PyMongo"""
    try:
        # For this example, we'll use a mock connection
        # In a real scenario, you would connect to your MongoDB instance
        # client = pymongo.MongoClient("mongodb://localhost:27017/")
        
        # For demonstration purposes, we'll show the code that would be used
        print("This script demonstrates how to insert a document with PyMongo")
        
        # Create a sample document
        sample_document = {
            "name": "John Doe",
            "email": "john.doe@example.com",
            "age": 30,
            "created_at": datetime.now(),
            "random_id": random.randint(1000, 9999)
        }
        
        print("Sample document to insert:")
        print(sample_document)
        
        # In a real scenario, you would do:
        # db = client["sample_database"]
        # collection = db["users"]
        # result = collection.insert_one(sample_document)
        # print(f"Document inserted with ID: {result.inserted_id}")
        
        # Generate a random filename and save this script to it
        random_filename = generate_random_filename()
        with open(random_filename, 'w') as f:
            f.write('# PyMongo Insert Document Example\n')
            f.write('# Generated on: ' + str(datetime.now()) + '\n\n')
            f.write('import pymongo\n')
            f.write('import random\n')
            f.write('from datetime import datetime\n\n')
            f.write('# Sample document\n')
            f.write(f'document = {sample_document}\n\n')
            f.write('# Connection example (uncomment in real usage):\n')
            f.write('# client = pymongo.MongoClient("mongodb://localhost:27017/")\n')
            f.write('# db = client["sample_database"]\n')
            f.write('# collection = db["users"]\n')
            f.write('# result = collection.insert_one(document)\n')
            f.write('# print(f"Document inserted with ID: {result.inserted_id}")\n')
        
        print(f"\nScript saved to randomly named file: {random_filename}")
        
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    insert_document_example()