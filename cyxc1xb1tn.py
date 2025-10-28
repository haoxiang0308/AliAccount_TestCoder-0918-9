# PyMongo Insert Document Example
# Generated on: 2025-10-28 14:03:59.056227

import pymongo
import random
from datetime import datetime

# Sample document
document = {'name': 'John Doe', 'email': 'john.doe@example.com', 'age': 30, 'created_at': datetime.datetime(2025, 10, 28, 14, 3, 59, 27000), 'random_id': 1429}

# Connection example (uncomment in real usage):
# client = pymongo.MongoClient("mongodb://localhost:27017/")
# db = client["sample_database"]
# collection = db["users"]
# result = collection.insert_one(document)
# print(f"Document inserted with ID: {result.inserted_id}")
