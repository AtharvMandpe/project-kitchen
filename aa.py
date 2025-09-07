import pymongo
from pymongo import MongoClient
from faker import Faker
import random

fake = Faker()
client = MongoClient("mongodb://localhost:27017")  # Use your Mongo URI if needed
db = client["test_db"]
collection = db["test_collection"]

# Clear existing data
collection.delete_many({})

# Generate and insert 23,000 fake records with 200 columns
batch_size = 1000
num_docs = 23000
num_fields = 200

print("Starting insertion...")

for _ in range(num_docs // batch_size):
    docs = []
    for _ in range(batch_size):
        doc = {
            f"field_{i}": fake.word() if i % 3 == 0 else
                         fake.name() if i % 3 == 1 else
                         fake.address()
            for i in range(num_fields)
        }
        doc["created_at"] = fake.date_time_this_decade()
        docs.append(doc)

    collection.insert_many(docs)

print("✅ Inserted 23,000 records with 200 fields each into test_collection.")
